package com.google.ims;

import android.app.PendingIntent;
import android.content.BroadcastReceiver;
import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.database.Cursor;
import android.net.Uri;
import android.os.Binder;
import android.os.IBinder;
import android.os.Message;
import android.os.RemoteException;
import android.os.ServiceManager;
import android.provider.Settings;
import android.telephony.PhoneNumberUtils;
import android.telephony.ServiceState;
import android.telephony.SmsManager;
import android.telephony.SubscriptionManager;
import android.telephony.TelephonyManager;
import android.telephony.ims.ImsCallProfile;
import android.telephony.ims.ImsReasonInfo;
import android.telephony.ims.ImsService;
import android.telephony.ims.ImsStreamMediaProfile;
import android.telephony.ims.feature.CapabilityChangeRequest;
import android.telephony.ims.feature.ImsFeature;
import android.telephony.ims.feature.MmTelFeature;
import android.telephony.ims.stub.ImsConfigImplBase;
import android.telephony.ims.stub.ImsEcbmImplBase;
import android.telephony.ims.stub.ImsFeatureConfiguration;
import android.telephony.ims.stub.ImsMultiEndpointImplBase;
import android.telephony.ims.stub.ImsRegistrationImplBase;
import android.telephony.ims.stub.ImsSmsImplBase;
import android.telephony.ims.stub.ImsUtImplBase;
import android.util.Log;

import com.android.ims.ImsConfigListener;
import com.android.ims.internal.IImsCallSession;
import com.android.ims.internal.IImsCallSessionListener;
import com.android.ims.internal.IImsConfig;
import com.android.ims.internal.IImsEcbm;
import com.android.ims.internal.IImsMultiEndpoint;
import com.android.ims.internal.IImsRegistrationListener;
import com.android.ims.internal.IImsService;
import com.android.ims.internal.IImsUt;
import com.android.ims.internal.IImsVideoCallProvider;

import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;

/**
 * Modern AOSP ImsService bridge for Samsung's IImsService ("ims6")
 * supporting MMTel (VoLTE) and SMS over IMS (ImsSmsImplBase) on LineageOS 17.1+
 * without any AOSP framework edits.
 */
public class SecCompatImsService extends ImsService {
    private static final String TAG = "SecCompatImsService";
    private static final String IMS6_SERVICE = "ims6";
    private static final String INCOMING_CALL_ACTION_PREFIX = "com.google.ims.IMS_INCOMING_CALL_";
    private static final Uri CARRIERS_URI = Uri.parse("content://telephony/carriers");
    private static final int MAX_SLOTS = 2;

    private static final int FEATURE_TYPE_UNKNOWN = -1;
    private static final int FEATURE_TYPE_VOICE_OVER_LTE = 0;
    private static final int FEATURE_TYPE_VIDEO_OVER_LTE = 1;
    private static final int FEATURE_TYPE_VOICE_OVER_WIFI = 2;
    private static final int FEATURE_TYPE_VIDEO_OVER_WIFI = 3;
    private static final int FEATURE_TYPE_UT_OVER_LTE = 4;
    private static final int FEATURE_TYPE_UT_OVER_WIFI = 5;
    private static final int FEATURE_TYPE_SMS_OVER_LTE = 6;
    private static final int FEATURE_TYPE_SMS_OVER_WIFI = 7;

    private static final int FEATURE_DISABLED = 0;
    private static final int FEATURE_ENABLED = 1;

    private BroadcastReceiver mSimReceiver;
    private final Object mLock = new Object();
    private final SecMmTelFeature[] mMmTelFeatures = new SecMmTelFeature[MAX_SLOTS];
    private final SecImsRegistration[] mRegistrations = new SecImsRegistration[MAX_SLOTS];
    private final SecImsConfig[] mConfigs = new SecImsConfig[MAX_SLOTS];

    @Override
    public void onCreate() {
        super.onCreate();
        IntentFilter filter = new IntentFilter("android.intent.action.SIM_STATE_CHANGED");
        mSimReceiver = new BroadcastReceiver() {
            @Override
            public void onReceive(Context context, Intent intent) {
                if ("LOADED".equals(intent.getStringExtra("ss"))) {
                    int slotId = intent.getIntExtra("phone", 0);
                    ensureImsApnAsync(context.getApplicationContext(), slotId);
                }
            }
        };
        registerReceiver(mSimReceiver, filter);
    }

    @Override
    public void onDestroy() {
        if (mSimReceiver != null) {
            unregisterReceiver(mSimReceiver);
            mSimReceiver = null;
        }
        super.onDestroy();
    }

    static void ensureImsApnAsync(Context context, int slotId) {
        new Thread(() -> ensureImsApnForSlot(context, slotId), "ImsApnEnsure-" + slotId).start();
    }

    static synchronized void ensureImsApnForSlot(Context context, int slotId) {
        long token = Binder.clearCallingIdentity();
        try {
            TelephonyManager tm = context.getSystemService(TelephonyManager.class);
            if (tm == null) return;
            int[] subIds = SubscriptionManager.getSubId(slotId);
            if (subIds != null && subIds.length > 0
                    && SubscriptionManager.isValidSubscriptionId(subIds[0])) {
                tm = tm.createForSubscriptionId(subIds[0]);
            }
            String numeric = tm.getSimOperator();
            if (numeric == null || numeric.length() < 5) {
                return;
            }
            ContentResolver cr = context.getContentResolver();
            try (Cursor c = cr.query(CARRIERS_URI, new String[]{"_id"},
                    "numeric=? AND type LIKE ?", new String[]{numeric, "%ims%"}, null)) {
                if (c != null && c.getCount() > 0) {
                    return;
                }
            }
            ContentValues cv = new ContentValues();
            cv.put("name", "IMS");
            cv.put("numeric", numeric);
            cv.put("mcc", numeric.substring(0, 3));
            cv.put("mnc", numeric.substring(3));
            cv.put("apn", "ims");
            cv.put("type", "ims");
            cv.put("protocol", "IPV4V6");
            cv.put("roaming_protocol", "IPV4V6");
            cv.put("carrier_enabled", 1);
            cv.put("current", 1);
            cr.insert(CARRIERS_URI, cv);
            Log.i(TAG, "Inserted fallback GSMA IR.92 IMS APN for " + numeric);
        } catch (Throwable t) {
            Log.w(TAG, "ensureImsApnForSlot failed slot=" + slotId, t);
        } finally {
            Binder.restoreCallingIdentity(token);
        }
    }

    private interface RemoteCall<T> {
        T run(IImsService svc) throws RemoteException;
    }

    private interface RemoteAction {
        void run(IImsService svc) throws RemoteException;
    }

    private static IImsService getIms() {
        IBinder b = ServiceManager.checkService(IMS6_SERVICE);
        return b != null ? IImsService.Stub.asInterface(b) : null;
    }

    private static <T> T callIms(String op, T fallback, RemoteCall<T> fn) {
        IImsService svc = getIms();
        if (svc == null) return fallback;
        long token = Binder.clearCallingIdentity();
        try {
            return fn.run(svc);
        } catch (RemoteException e) {
            Log.e(TAG, op + " failed", e);
            return fallback;
        } finally {
            Binder.restoreCallingIdentity(token);
        }
    }

    private static void runIms(String op, RemoteAction fn) {
        IImsService svc = getIms();
        if (svc == null) return;
        long token = Binder.clearCallingIdentity();
        try {
            fn.run(svc);
        } catch (RemoteException e) {
            Log.e(TAG, op + " failed", e);
        } finally {
            Binder.restoreCallingIdentity(token);
        }
    }

    private int getClampedPhoneCount() {
        TelephonyManager tm = getSystemService(TelephonyManager.class);
        int count = tm != null ? tm.getPhoneCount() : 1;
        return Math.max(1, Math.min(MAX_SLOTS, count));
    }

    private boolean isValidSlot(int slotId) {
        return slotId >= 0 && slotId < MAX_SLOTS;
    }

    private SecImsRegistration getOrCreateRegistration(int slotId) {
        synchronized (mLock) {
            if (mRegistrations[slotId] == null) {
                mRegistrations[slotId] = new SecImsRegistration();
            }
            return mRegistrations[slotId];
        }
    }

    @Override
    public ImsFeatureConfiguration querySupportedImsFeatures() {
        ImsFeatureConfiguration.Builder builder = new ImsFeatureConfiguration.Builder();
        int count = getClampedPhoneCount();
        for (int slot = 0; slot < count; slot++) {
            builder.addFeature(slot, ImsFeature.FEATURE_MMTEL);
            builder.addFeature(slot, ImsFeature.FEATURE_EMERGENCY_MMTEL);
        }
        ImsFeatureConfiguration config = builder.build();
        Log.i(TAG, "querySupportedImsFeatures count=" + count);
        return config;
    }

    @Override
    public MmTelFeature createMmTelFeature(int slotId) {
        Log.i(TAG, "createMmTelFeature slot=" + slotId);
        if (!isValidSlot(slotId)) {
            return null;
        }
        synchronized (mLock) {
            SecImsRegistration reg = getOrCreateRegistration(slotId);
            SecMmTelFeature feature = new SecMmTelFeature(this, slotId, reg);
            mMmTelFeatures[slotId] = feature;
            return feature;
        }
    }

    @Override
    public ImsRegistrationImplBase getRegistration(int slotId) {
        if (!isValidSlot(slotId)) {
            return super.getRegistration(slotId);
        }
        return getOrCreateRegistration(slotId);
    }

    @Override
    public ImsConfigImplBase getConfig(int slotId) {
        if (!isValidSlot(slotId)) {
            return super.getConfig(slotId);
        }
        synchronized (mLock) {
            if (mConfigs[slotId] == null) {
                mConfigs[slotId] = new SecImsConfig(slotId);
            }
            return mConfigs[slotId];
        }
    }

    @Override
    public void enableIms(int slotId) {
        Log.i(TAG, "enableIms slot=" + slotId);
        runIms("enableIms", svc -> svc.turnOnIms(slotId));
    }

    @Override
    public void disableIms(int slotId) {
        Log.i(TAG, "disableIms slot=" + slotId);
        runIms("disableIms", svc -> svc.turnOffIms(slotId));
    }

    private static final class SecImsRegistration extends ImsRegistrationImplBase {
    }

    private static final class SecImsConfig extends ImsConfigImplBase {
        private final int mSlotId;

        SecImsConfig(int slotId) {
            super();
            mSlotId = slotId;
        }

        @Override
        public int getConfigInt(int item) {
            return callIms("getConfigInt", CONFIG_RESULT_UNKNOWN, svc -> {
                IImsConfig cfg = svc.getConfigInterface(mSlotId);
                return cfg != null ? cfg.getProvisionedValue(item) : CONFIG_RESULT_UNKNOWN;
            });
        }

        @Override
        public String getConfigString(int item) {
            return callIms("getConfigString", null, svc -> {
                IImsConfig cfg = svc.getConfigInterface(mSlotId);
                return cfg != null ? cfg.getProvisionedStringValue(item) : null;
            });
        }

        @Override
        public int setConfig(int item, int value) {
            return callIms("setConfigInt", CONFIG_RESULT_FAILED, svc -> {
                IImsConfig cfg = svc.getConfigInterface(mSlotId);
                return cfg != null ? cfg.setProvisionedValue(item, value) : CONFIG_RESULT_FAILED;
            });
        }

        @Override
        public int setConfig(int item, String value) {
            return callIms("setConfigString", CONFIG_RESULT_FAILED, svc -> {
                IImsConfig cfg = svc.getConfigInterface(mSlotId);
                return cfg != null
                        ? cfg.setProvisionedStringValue(item, value)
                        : CONFIG_RESULT_FAILED;
            });
        }
    }

    private static class ConfigListener extends ImsConfigListener.Stub {
        private final int mCapability;
        private final int mNetwork;
        private final CountDownLatch mLatch;

        ConfigListener(int capability, int network, CountDownLatch latch) {
            mCapability = capability;
            mNetwork = network;
            mLatch = latch;
        }

        @Override
        public void onGetFeatureResponse(int feature, int network, int value, int status) {
            if (feature == mCapability && network == mNetwork) {
                getFeatureValueReceived(value);
                mLatch.countDown();
            }
        }

        @Override
        public void onSetFeatureResponse(int feature, int network, int value, int status) {
            if (feature == mCapability && network == mNetwork) {
                setFeatureValueReceived(value);
                mLatch.countDown();
            }
        }

        @Override
        public void onGetVideoQuality(int status, int quality) {
        }

        @Override
        public void onSetVideoQuality(int status) {
        }

        public void getFeatureValueReceived(int value) {
        }

        public void setFeatureValueReceived(int value) {
        }
    }

    private static final class SecImsSmsImpl extends ImsSmsImplBase {
        private final Context mContext;
        private final int mSlotId;
        private Object mTarget;
        private Method mSendSms;
        private Method mSetRetryCount;
        private Method mAckSms;
        private Method mAckSmsReport;
        private Method mGetSmsFormat;
        private Method mGetSmsOverIp;
        private Method mGetMnoName;

        SecImsSmsImpl(Context context, int slotId) {
            mContext = context.getApplicationContext();
            mSlotId = slotId;
        }

        private synchronized Object ensureTarget() {
            if (mTarget != null) {
                return mTarget;
            }
            long idToken = Binder.clearCallingIdentity();
            try {
                Class<?> cls = Class.forName("com.google.ims.ImsSmsImpl");
                Constructor<?> ctor = cls.getConstructor(
                        Context.class, int.class, ImsSmsImplBase.class);
                Object target = ctor.newInstance(mContext, mSlotId, this);
                mSendSms = cls.getMethod("sendSms",
                        int.class, int.class, int.class, String.class, String.class, byte[].class);
                mSetRetryCount = cls.getMethod("setRetryCount", int.class, int.class, int.class);
                mAckSms = cls.getMethod("acknowledgeSms",
                        int.class, int.class, int.class, int.class);
                mAckSmsReport = cls.getMethod("acknowledgeSmsReport",
                        int.class, int.class, int.class, int.class);
                mGetSmsFormat = cls.getMethod("getSmsFormat", int.class);
                mGetSmsOverIp = cls.getMethod("getSmsOverIp", int.class);
                mGetMnoName = cls.getMethod("getMnoName");
                mTarget = target;
                Log.i(TAG, "Instantiated ImsSmsImpl slot=" + mSlotId);
            } catch (Throwable t) {
                Log.e(TAG, "Failed to instantiate ImsSmsImpl slot=" + mSlotId, t);
            } finally {
                Binder.restoreCallingIdentity(idToken);
            }
            return mTarget;
        }

        @Override
        public void onReady() {
            ensureTarget();
            Log.i(TAG, "SecImsSmsImpl ready slot=" + mSlotId);
        }

        private String resolveSimSmscHex() {
            try {
                int[] subIds = SubscriptionManager.getSubId(mSlotId);
                SmsManager smsMgr = (subIds != null && subIds.length > 0
                        && SubscriptionManager.isValidSubscriptionId(subIds[0]))
                        ? SmsManager.getSmsManagerForSubscriptionId(subIds[0])
                        : SmsManager.getDefault();
                if (smsMgr == null) return null;
                Method getSmsc = SmsManager.class.getMethod("getSmscAddress");
                Object rawObj = getSmsc.invoke(smsMgr);
                if (!(rawObj instanceof String)) return null;
                String raw = ((String) rawObj).trim();
                if (raw.isEmpty()) return null;
                int comma = raw.indexOf(',');
                if (comma > 0) {
                    raw = raw.substring(0, comma);
                }
                raw = raw.replace("\"", "").trim();
                if (raw.isEmpty()) return null;
                byte[] bcd = PhoneNumberUtils.networkPortionToCalledPartyBCDWithLength(raw);
                if (bcd == null || bcd.length <= 1) return null;
                StringBuilder sb = new StringBuilder(bcd.length * 2);
                for (byte b : bcd) {
                    sb.append(Character.forDigit((b >> 4) & 0xF, 16));
                    sb.append(Character.forDigit(b & 0xF, 16));
                }
                Log.i(TAG, "Resolved SIM SMSC slot=" + mSlotId + " hexLen=" + bcd.length);
                return sb.toString();
            } catch (NoSuchMethodException e) {
                return null;
            } catch (Throwable t) {
                Log.w(TAG, "resolveSimSmscHex failed slot=" + mSlotId, t);
                return null;
            }
        }

        @Override
        public void sendSms(int token, int messageRef, String format, String smsc,
                boolean isRetry, byte[] pdu) {
            Object target = ensureTarget();
            if (target == null) {
                onSendSmsResult(token, messageRef, SEND_STATUS_ERROR_FALLBACK,
                        SmsManager.RESULT_ERROR_GENERIC_FAILURE);
                return;
            }
            long idToken = Binder.clearCallingIdentity();
            try {
                if (isRetry) {
                    mSetRetryCount.invoke(target, mSlotId, token, 1);
                }
                String effectiveSmsc = smsc;
                if (effectiveSmsc == null || effectiveSmsc.isEmpty()) {
                    if ("3gpp2".equals(format)) {
                        effectiveSmsc = "";
                    } else {
                        effectiveSmsc = resolveSimSmscHex();
                        if (effectiveSmsc == null || effectiveSmsc.isEmpty()) {
                            String mno = (String) mGetMnoName.invoke(target);
                            if (mno != null && (mno.startsWith("RJIL") || mno.startsWith("CTC"))) {
                                effectiveSmsc = "00";
                            } else {
                                Log.i(TAG, "No SIM SMSC for mno=" + mno
                                        + "; falling back to CS/SGs");
                                onSendSmsResult(token, messageRef, SEND_STATUS_ERROR_FALLBACK,
                                        SmsManager.RESULT_ERROR_GENERIC_FAILURE);
                                return;
                            }
                        }
                    }
                }
                mSendSms.invoke(target, mSlotId, token, messageRef, format, effectiveSmsc, pdu);
            } catch (Throwable t) {
                Log.e(TAG, "sendSms failed slot=" + mSlotId, t);
                try {
                    onSendSmsResult(token, messageRef, SEND_STATUS_ERROR_FALLBACK,
                            SmsManager.RESULT_ERROR_GENERIC_FAILURE);
                } catch (RuntimeException ignored) {
                }
            } finally {
                Binder.restoreCallingIdentity(idToken);
            }
        }

        @Override
        public void acknowledgeSms(int token, int messageRef, int result) {
            Object target = ensureTarget();
            if (target == null) return;
            long idToken = Binder.clearCallingIdentity();
            try {
                int ref = (messageRef != 0) ? messageRef : token;
                mAckSms.invoke(target, mSlotId, token, ref, result);
            } catch (Throwable t) {
                Log.e(TAG, "acknowledgeSms failed slot=" + mSlotId, t);
            } finally {
                Binder.restoreCallingIdentity(idToken);
            }
        }

        @Override
        public void acknowledgeSmsReport(int token, int messageRef, int result) {
            Object target = ensureTarget();
            if (target == null) return;
            long idToken = Binder.clearCallingIdentity();
            try {
                mAckSmsReport.invoke(target, mSlotId, token, messageRef, result);
            } catch (Throwable t) {
                Log.e(TAG, "acknowledgeSmsReport failed slot=" + mSlotId, t);
            } finally {
                Binder.restoreCallingIdentity(idToken);
            }
        }

        @Override
        public String getSmsFormat() {
            Object target = ensureTarget();
            if (target == null) return super.getSmsFormat();
            long idToken = Binder.clearCallingIdentity();
            try {
                Object fmt = mGetSmsFormat.invoke(target, mSlotId);
                return fmt instanceof String ? (String) fmt : super.getSmsFormat();
            } catch (Throwable t) {
                Log.w(TAG, "getSmsFormat failed slot=" + mSlotId, t);
                return super.getSmsFormat();
            } finally {
                Binder.restoreCallingIdentity(idToken);
            }
        }

        boolean isSmsOverIpEnabled() {
            Object target = ensureTarget();
            if (target == null) return false;
            long idToken = Binder.clearCallingIdentity();
            try {
                Object res = mGetSmsOverIp.invoke(target, mSlotId);
                return res instanceof Boolean && (Boolean) res;
            } catch (Throwable t) {
                Log.w(TAG, "getSmsOverIp failed slot=" + mSlotId, t);
                return false;
            } finally {
                Binder.restoreCallingIdentity(idToken);
            }
        }
    }

    private static final class SecMmTelFeature extends MmTelFeature {
        private final Context mContext;
        private final int mSlotId;
        private final SecImsRegistration mReg;
        private final String mIncomingAction;
        private final Object mSmsLock = new Object();
        private SecImsSmsImpl mSmsImpl;
        private volatile int mSessionId = ImsFeature.FEATURE_MMTEL;
        private volatile boolean mRemoved = false;
        private volatile boolean mSessionOpened = false;
        private boolean mReceiverRegistered = false;

        private final BroadcastReceiver mIncomingReceiver = new BroadcastReceiver() {
            @Override
            public void onReceive(Context context, Intent intent) {
                if (!mIncomingAction.equals(intent.getAction())) {
                    return;
                }
                String callId = intent.getStringExtra("android:imsCallID");
                Log.i(TAG, "Incoming call broadcast slot=" + mSlotId + " callId=" + callId);
                IImsCallSession session = wrapCallSession(callIms("getPendingCallSession", null,
                        svc -> svc.getPendingCallSession(mSessionId, callId)));
                if (session != null) {
                    notifyIncomingCallSession(session, intent.getExtras());
                } else {
                    Log.w(TAG, "Couldn't get pending call session callId=" + callId);
                }
            }
        };

        private final IImsRegistrationListener mFanoutListener =
                new IImsRegistrationListener.Stub() {
                    @Override
                    public void registrationConnected() {
                        mReg.onRegistered(ImsRegistrationImplBase.REGISTRATION_TECH_LTE);
                    }

                    @Override
                    public void registrationProgressing() {
                        mReg.onRegistering(ImsRegistrationImplBase.REGISTRATION_TECH_LTE);
                    }

                    @Override
                    public void registrationConnectedWithRadioTech(int tech) {
                        int regTech = toImsRegTech(tech);
                        Log.i(TAG, "registrationConnectedWithRadioTech slot=" + mSlotId
                                + " raw=" + tech + " regTech=" + regTech);
                        if (regTech != ImsRegistrationImplBase.REGISTRATION_TECH_NONE) {
                            mReg.onRegistered(regTech);
                        }
                    }

                    @Override
                    public void registrationProgressingWithRadioTech(int tech) {
                        int regTech = toImsRegTech(tech);
                        if (regTech != ImsRegistrationImplBase.REGISTRATION_TECH_NONE) {
                            mReg.onRegistering(regTech);
                        }
                    }

                    @Override
                    public void registrationDisconnected(ImsReasonInfo info) {
                        Log.i(TAG, "registrationDisconnected slot=" + mSlotId + " info=" + info);
                        notifyCapabilitiesStatusChanged(new MmTelCapabilities());
                        mReg.onDeregistered(info);
                    }

                    @Override
                    public void registrationResumed() {
                    }

                    @Override
                    public void registrationSuspended() {
                    }

                    @Override
                    public void registrationServiceCapabilityChanged(int serviceClass, int event) {
                    }

                    @Override
                    public void registrationFeatureCapabilityChanged(
                            int serviceClass, int[] enabled, int[] disabled) {
                        MmTelCapabilities caps = convertCapabilities(enabled);
                        Log.i(TAG, "registrationFeatureCapabilityChanged slot=" + mSlotId
                                + " class=" + serviceClass + " caps=" + caps);
                        notifyCapabilitiesStatusChanged(caps);
                    }

                    @Override
                    public void voiceMessageCountUpdate(int count) {
                        notifyVoiceMessageCountUpdate(count);
                    }

                    @Override
                    public void registrationAssociatedUriChanged(Uri[] uris) {
                        mReg.onSubscriberAssociatedUriChanged(uris);
                    }

                    @Override
                    public void registrationChangeFailed(int targetAccessTech, ImsReasonInfo info) {
                        int regTech = toImsRegTech(targetAccessTech);
                        mReg.onTechnologyChangeFailed(regTech, info);
                    }
                };

        SecMmTelFeature(Context context, int slotId, SecImsRegistration reg) {
            mContext = context.getApplicationContext();
            mSlotId = slotId;
            mReg = reg;
            mIncomingAction = INCOMING_CALL_ACTION_PREFIX + slotId;
            setFeatureState(ImsFeature.STATE_READY);
            ensureImsApnAsync(mContext, mSlotId);
        }

        private static int toImsRegTech(int tech) {
            if (tech == 0 || tech == ServiceState.RIL_RADIO_TECHNOLOGY_LTE) {
                return ImsRegistrationImplBase.REGISTRATION_TECH_LTE;
            }
            if (tech == 1 || tech == ServiceState.RIL_RADIO_TECHNOLOGY_IWLAN) {
                return ImsRegistrationImplBase.REGISTRATION_TECH_IWLAN;
            }
            return ImsRegistrationImplBase.REGISTRATION_TECH_NONE;
        }

        private static int toNetworkType(int regTech) {
            if (regTech == ImsRegistrationImplBase.REGISTRATION_TECH_LTE) {
                return TelephonyManager.NETWORK_TYPE_LTE;
            }
            if (regTech == ImsRegistrationImplBase.REGISTRATION_TECH_IWLAN) {
                return TelephonyManager.NETWORK_TYPE_IWLAN;
            }
            return TelephonyManager.NETWORK_TYPE_UNKNOWN;
        }

        private static MmTelCapabilities convertCapabilities(int[] enabledFeatures) {
            MmTelCapabilities capabilities = new MmTelCapabilities();
            if (enabledFeatures == null) {
                return capabilities;
            }
            boolean[] on = new boolean[8];
            for (int i = 0; i < on.length && i < enabledFeatures.length; i++) {
                on[i] = (enabledFeatures[i] == i);
            }
            if (on[FEATURE_TYPE_VOICE_OVER_LTE] || on[FEATURE_TYPE_VOICE_OVER_WIFI]) {
                capabilities.addCapabilities(MmTelCapabilities.CAPABILITY_TYPE_VOICE);
            }
            if (on[FEATURE_TYPE_VIDEO_OVER_LTE] || on[FEATURE_TYPE_VIDEO_OVER_WIFI]) {
                capabilities.addCapabilities(MmTelCapabilities.CAPABILITY_TYPE_VIDEO);
            }
            if (on[FEATURE_TYPE_UT_OVER_LTE] || on[FEATURE_TYPE_UT_OVER_WIFI]) {
                capabilities.addCapabilities(MmTelCapabilities.CAPABILITY_TYPE_UT);
            }
            if (on[FEATURE_TYPE_SMS_OVER_LTE] || on[FEATURE_TYPE_SMS_OVER_WIFI]) {
                capabilities.addCapabilities(MmTelCapabilities.CAPABILITY_TYPE_SMS);
            }
            return capabilities;
        }

        private static int convertCapability(int capability, int radioTech) {
            if (radioTech == ImsRegistrationImplBase.REGISTRATION_TECH_LTE) {
                switch (capability) {
                    case MmTelCapabilities.CAPABILITY_TYPE_VOICE:
                        return FEATURE_TYPE_VOICE_OVER_LTE;
                    case MmTelCapabilities.CAPABILITY_TYPE_VIDEO:
                        return FEATURE_TYPE_VIDEO_OVER_LTE;
                    case MmTelCapabilities.CAPABILITY_TYPE_UT:
                        return FEATURE_TYPE_UT_OVER_LTE;
                    case MmTelCapabilities.CAPABILITY_TYPE_SMS:
                        return FEATURE_TYPE_SMS_OVER_LTE;
                }
            } else if (radioTech == ImsRegistrationImplBase.REGISTRATION_TECH_IWLAN) {
                switch (capability) {
                    case MmTelCapabilities.CAPABILITY_TYPE_VOICE:
                        return FEATURE_TYPE_VOICE_OVER_WIFI;
                    case MmTelCapabilities.CAPABILITY_TYPE_VIDEO:
                        return FEATURE_TYPE_VIDEO_OVER_WIFI;
                    case MmTelCapabilities.CAPABILITY_TYPE_UT:
                        return FEATURE_TYPE_UT_OVER_WIFI;
                    case MmTelCapabilities.CAPABILITY_TYPE_SMS:
                        return FEATURE_TYPE_SMS_OVER_WIFI;
                }
            }
            return FEATURE_TYPE_UNKNOWN;
        }

        private PendingIntent createIncomingCallPendingIntent() {
            Intent intent = new Intent(mIncomingAction);
            intent.setPackage(mContext.getPackageName());
            return PendingIntent.getBroadcast(mContext, mSlotId, intent,
                    PendingIntent.FLAG_UPDATE_CURRENT);
        }

        private boolean tryOpenSession(PendingIntent pi) {
            IImsService svc = getIms();
            if (svc == null || mRemoved) {
                return false;
            }
            long token = Binder.clearCallingIdentity();
            try {
                int sid = svc.open(mSlotId, ImsFeature.FEATURE_MMTEL, pi, mFanoutListener);
                if (sid > 0) {
                    mSessionId = sid;
                }
                svc.addRegistrationListener(mSlotId, ImsFeature.FEATURE_MMTEL, mFanoutListener);
                mSessionOpened = true;
                Log.i(TAG, "Opened ims6 session slot=" + mSlotId + " sid=" + mSessionId);
                return true;
            } catch (RemoteException e) {
                Log.e(TAG, "open/addRegistrationListener failed slot=" + mSlotId, e);
                return false;
            } finally {
                Binder.restoreCallingIdentity(token);
            }
        }

        @Override
        public void onFeatureReady() {
            Log.i(TAG, "onFeatureReady slot=" + mSlotId);
            ensureImsApnAsync(mContext, mSlotId);
            if (!mReceiverRegistered) {
                mContext.registerReceiver(mIncomingReceiver, new IntentFilter(mIncomingAction));
                mReceiverRegistered = true;
            }
            final PendingIntent pi = createIncomingCallPendingIntent();
            if (!tryOpenSession(pi)) {
                new Thread(() -> {
                    for (int i = 0; i < 15 && !mRemoved && !mSessionOpened; i++) {
                        try {
                            Thread.sleep(500);
                        } catch (InterruptedException ignored) {
                            break;
                        }
                        if (tryOpenSession(pi)) {
                            break;
                        }
                    }
                }, "ImsOpen-" + mSlotId).start();
            }
        }

        @Override
        public void onFeatureRemoved() {
            Log.i(TAG, "onFeatureRemoved slot=" + mSlotId);
            mRemoved = true;
            if (mReceiverRegistered) {
                try {
                    mContext.unregisterReceiver(mIncomingReceiver);
                } catch (IllegalArgumentException ignored) {
                }
                mReceiverRegistered = false;
            }
            if (mSessionOpened) {
                final int sid = mSessionId;
                runIms("onFeatureRemoved", svc -> svc.close(sid));
                mSessionOpened = false;
            }
        }

        private SecImsSmsImpl getSmsImplInstance() {
            synchronized (mSmsLock) {
                if (mSmsImpl == null) {
                    mSmsImpl = new SecImsSmsImpl(mContext, mSlotId);
                }
                return mSmsImpl;
            }
        }

        @Override
        public ImsSmsImplBase getSmsImplementation() {
            return getSmsImplInstance();
        }

        @Override
        public boolean queryCapabilityConfiguration(int capability, int radioTech) {
            if (capability == MmTelCapabilities.CAPABILITY_TYPE_SMS) {
                return getSmsImplInstance().isSmsOverIpEnabled();
            }
            int capConverted = convertCapability(capability, radioTech);
            int netType = toNetworkType(radioTech);
            if (capConverted == FEATURE_TYPE_UNKNOWN || netType == TelephonyManager.NETWORK_TYPE_UNKNOWN) {
                return false;
            }
            IImsService svc = getIms();
            if (svc == null) return false;
            CountDownLatch latch = new CountDownLatch(1);
            final int[] result = new int[]{-1};
            long token = Binder.clearCallingIdentity();
            try {
                IImsConfig cfg = svc.getConfigInterface(mSlotId);
                if (cfg == null) return false;
                cfg.getFeatureValue(capConverted, netType,
                        new ConfigListener(capConverted, netType, latch) {
                            @Override
                            public void getFeatureValueReceived(int value) {
                                result[0] = value;
                            }
                        });
            } catch (RemoteException e) {
                Log.w(TAG, "queryCapabilityConfiguration failed", e);
                return false;
            } finally {
                Binder.restoreCallingIdentity(token);
            }
            try {
                latch.await(2000, TimeUnit.MILLISECONDS);
            } catch (InterruptedException ignored) {
            }
            return result[0] == FEATURE_ENABLED;
        }

        @Override
        public void changeEnabledCapabilities(CapabilityChangeRequest request,
                CapabilityCallbackProxy c) {
            if (request == null) return;
            IImsService svc = getIms();
            if (svc == null) return;
            long token = Binder.clearCallingIdentity();
            try {
                IImsConfig cfg = svc.getConfigInterface(mSlotId);
                if (cfg == null) return;
                for (CapabilityChangeRequest.CapabilityPair cap :
                        request.getCapabilitiesToDisable()) {
                    setSingleCapability(cfg, cap, FEATURE_DISABLED, c);
                }
                for (CapabilityChangeRequest.CapabilityPair cap :
                        request.getCapabilitiesToEnable()) {
                    setSingleCapability(cfg, cap, FEATURE_ENABLED, c);
                }
            } catch (RemoteException | InterruptedException e) {
                Log.w(TAG, "changeEnabledCapabilities failed", e);
            } finally {
                Binder.restoreCallingIdentity(token);
            }
        }

        private void setSingleCapability(IImsConfig cfg,
                CapabilityChangeRequest.CapabilityPair cap, int value,
                CapabilityCallbackProxy c) throws RemoteException, InterruptedException {
            int capConverted = convertCapability(cap.getCapability(), cap.getRadioTech());
            int netType = toNetworkType(cap.getRadioTech());
            if (capConverted == FEATURE_TYPE_UNKNOWN
                    || netType == TelephonyManager.NETWORK_TYPE_UNKNOWN) {
                return;
            }
            if (cap.getCapability() == MmTelCapabilities.CAPABILITY_TYPE_VOICE
                    && cap.getRadioTech() == ImsRegistrationImplBase.REGISTRATION_TECH_LTE) {
                String key = mSlotId == 0 ? "voicecall_type" : "voicecall_type2";
                int voiceType = (value == FEATURE_ENABLED) ? 0 : 1;
                Settings.System.putInt(mContext.getContentResolver(), key, voiceType);
                Log.i(TAG, "changeEnabledCapabilities VoLTE slot=" + mSlotId
                        + " val=" + value + " -> " + key + "=" + voiceType);
            }
            CountDownLatch latch = new CountDownLatch(1);
            cfg.setFeatureValue(capConverted, netType, value,
                    new ConfigListener(capConverted, netType, latch) {
                        @Override
                        public void setFeatureValueReceived(int recv) {
                            if (recv != value && c != null) {
                                c.onChangeCapabilityConfigurationError(
                                        cap.getCapability(), cap.getRadioTech(),
                                        CAPABILITY_ERROR_GENERIC);
                            }
                        }
                    });
            latch.await(150, TimeUnit.MILLISECONDS);
        }

        @Override
        public ImsCallProfile createCallProfile(int callSessionType, int callType) {
            return callIms("createCallProfile", null,
                    svc -> svc.createCallProfile(mSessionId, callSessionType, callType));
        }

        @Override
        public IImsCallSession createCallSessionInterface(ImsCallProfile profile) {
            return wrapCallSession(callIms("createCallSession", null,
                    svc -> svc.createCallSession(mSessionId, profile, null)));
        }

        @Override
        public ImsUtImplBase getUt() {
            final IImsUt ut = callIms("getUtInterface", null,
                    svc -> svc.getUtInterface(mSessionId));
            return new ImsUtImplBase() {
                @Override
                public IImsUt getInterface() {
                    return ut != null ? ut : super.getInterface();
                }
            };
        }

        @Override
        public ImsEcbmImplBase getEcbm() {
            final IImsEcbm ecbm = callIms("getEcbmInterface", null,
                    svc -> svc.getEcbmInterface(mSessionId));
            return new ImsEcbmImplBase() {
                @Override
                public IImsEcbm getImsEcbm() {
                    return ecbm != null ? ecbm : super.getImsEcbm();
                }
            };
        }

        @Override
        public ImsMultiEndpointImplBase getMultiEndpoint() {
            final IImsMultiEndpoint mep = callIms("getMultiEndpointInterface", null,
                    svc -> svc.getMultiEndpointInterface(mSessionId));
            return new ImsMultiEndpointImplBase() {
                @Override
                public IImsMultiEndpoint getIImsMultiEndpoint() {
                    return mep != null ? mep : super.getIImsMultiEndpoint();
                }
            };
        }

        @Override
        public void setUiTtyMode(int mode, Message onCompleteMessage) {
            runIms("setUiTtyMode", svc -> svc.setUiTTYMode(mSessionId, mode, onCompleteMessage));
        }

        private interface SessionCall<T> {
            T run() throws RemoteException;
        }

        private interface SessionAction {
            void run() throws RemoteException;
        }

        private static <T> T withClearedIdentity(SessionCall<T> fn) throws RemoteException {
            long token = Binder.clearCallingIdentity();
            try {
                return fn.run();
            } finally {
                Binder.restoreCallingIdentity(token);
            }
        }

        private static void runWithClearedIdentity(SessionAction fn) throws RemoteException {
            long token = Binder.clearCallingIdentity();
            try {
                fn.run();
            } finally {
                Binder.restoreCallingIdentity(token);
            }
        }

        private static IImsCallSession wrapCallSession(final IImsCallSession base) {
            if (base == null) {
                return null;
            }
            return new IImsCallSession.Stub() {
                @Override
                public void close() throws RemoteException {
                    runWithClearedIdentity(base::close);
                }

                @Override
                public String getCallId() throws RemoteException {
                    return withClearedIdentity(base::getCallId);
                }

                @Override
                public ImsCallProfile getCallProfile() throws RemoteException {
                    return withClearedIdentity(base::getCallProfile);
                }

                @Override
                public ImsCallProfile getLocalCallProfile() throws RemoteException {
                    return withClearedIdentity(base::getLocalCallProfile);
                }

                @Override
                public ImsCallProfile getRemoteCallProfile() throws RemoteException {
                    return withClearedIdentity(base::getRemoteCallProfile);
                }

                @Override
                public String getProperty(String name) throws RemoteException {
                    return withClearedIdentity(() -> base.getProperty(name));
                }

                @Override
                public int getState() throws RemoteException {
                    return withClearedIdentity(base::getState);
                }

                @Override
                public boolean isInCall() throws RemoteException {
                    return withClearedIdentity(base::isInCall);
                }

                @Override
                public void setListener(
                        android.telephony.ims.aidl.IImsCallSessionListener listener)
                        throws RemoteException {
                    runWithClearedIdentity(() -> base.setListener(listener));
                }

                @Override
                public void setMute(boolean muted) throws RemoteException {
                    runWithClearedIdentity(() -> base.setMute(muted));
                }

                @Override
                public void start(String callee, ImsCallProfile profile) throws RemoteException {
                    runWithClearedIdentity(() -> base.start(callee, profile));
                }

                @Override
                public void startConference(String[] participants, ImsCallProfile profile)
                        throws RemoteException {
                    runWithClearedIdentity(() -> base.startConference(participants, profile));
                }

                @Override
                public void accept(int callType, ImsStreamMediaProfile profile)
                        throws RemoteException {
                    runWithClearedIdentity(() -> base.accept(callType, profile));
                }

                @Override
                public void deflect(String deflectNumber) throws RemoteException {
                    runWithClearedIdentity(() -> base.deflect(deflectNumber));
                }

                @Override
                public void reject(int reason) throws RemoteException {
                    runWithClearedIdentity(() -> base.reject(reason));
                }

                @Override
                public void terminate(int reason) throws RemoteException {
                    runWithClearedIdentity(() -> base.terminate(reason));
                }

                @Override
                public void hold(ImsStreamMediaProfile profile) throws RemoteException {
                    runWithClearedIdentity(() -> base.hold(profile));
                }

                @Override
                public void resume(ImsStreamMediaProfile profile) throws RemoteException {
                    runWithClearedIdentity(() -> base.resume(profile));
                }

                @Override
                public void merge() throws RemoteException {
                    runWithClearedIdentity(base::merge);
                }

                @Override
                public void update(int callType, ImsStreamMediaProfile profile)
                        throws RemoteException {
                    runWithClearedIdentity(() -> base.update(callType, profile));
                }

                @Override
                public void extendToConference(String[] participants) throws RemoteException {
                    runWithClearedIdentity(() -> base.extendToConference(participants));
                }

                @Override
                public void inviteParticipants(String[] participants) throws RemoteException {
                    runWithClearedIdentity(() -> base.inviteParticipants(participants));
                }

                @Override
                public void removeParticipants(String[] participants) throws RemoteException {
                    runWithClearedIdentity(() -> base.removeParticipants(participants));
                }

                @Override
                public void sendDtmf(char c, Message result) throws RemoteException {
                    runWithClearedIdentity(() -> base.sendDtmf(c, result));
                }

                @Override
                public void startDtmf(char c) throws RemoteException {
                    runWithClearedIdentity(() -> base.startDtmf(c));
                }

                @Override
                public void stopDtmf() throws RemoteException {
                    runWithClearedIdentity(base::stopDtmf);
                }

                @Override
                public void sendUssd(String ussdMessage) throws RemoteException {
                    runWithClearedIdentity(() -> base.sendUssd(ussdMessage));
                }

                @Override
                public IImsVideoCallProvider getVideoCallProvider() throws RemoteException {
                    return withClearedIdentity(base::getVideoCallProvider);
                }

                @Override
                public boolean isMultiparty() throws RemoteException {
                    return withClearedIdentity(base::isMultiparty);
                }

                @Override
                public void sendRttModifyRequest(ImsCallProfile toProfile)
                        throws RemoteException {
                    runWithClearedIdentity(() -> base.sendRttModifyRequest(toProfile));
                }

                @Override
                public void sendRttModifyResponse(boolean status) throws RemoteException {
                    runWithClearedIdentity(() -> base.sendRttModifyResponse(status));
                }

                @Override
                public void sendRttMessage(String rttMessage) throws RemoteException {
                    runWithClearedIdentity(() -> base.sendRttMessage(rttMessage));
                }
            };
        }
    }

    public static void preloadProfileCacheAsync(final Object cache) {
        if (cache == null) return;
        final CountDownLatch started = new CountDownLatch(1);
        Thread t = new Thread(() -> {
            synchronized (cache) {
                started.countDown();
                try {
                    cache.getClass().getMethod("load").invoke(cache);
                } catch (Throwable e) {
                    Log.e(TAG, "preloadProfileCacheAsync failed", e);
                }
            }
        }, "ImsProfilePreload");
        t.start();
        try {
            started.await(50, TimeUnit.MILLISECONDS);
        } catch (InterruptedException ignored) {
        }
    }
}
