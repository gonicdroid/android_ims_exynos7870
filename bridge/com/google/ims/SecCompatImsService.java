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
import android.telephony.ServiceState;
import android.telephony.SubscriptionManager;
import android.telephony.TelephonyManager;
import android.telephony.ims.ImsCallProfile;
import android.telephony.ims.ImsReasonInfo;
import android.telephony.ims.compat.ImsService;
import android.telephony.ims.compat.feature.ImsFeature;
import android.telephony.ims.compat.feature.MMTelFeature;
import android.telephony.ims.stub.ImsEcbmImplBase;
import android.telephony.ims.stub.ImsMultiEndpointImplBase;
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

import java.util.concurrent.CopyOnWriteArrayList;

/**
 * Standard AOSP compat ImsService bridge for Samsung's IImsService ("ims6")
 * so LineageOS 17.1's ImsResolver binds com.sec.imsservice without AOSP edits.
 */
public class SecCompatImsService extends ImsService {
    private static final String TAG = "SecCompatImsService";
    private static final String IMS6_SERVICE = "ims6";
    private static final Uri CARRIERS_URI = Uri.parse("content://telephony/carriers");
    private BroadcastReceiver mSimReceiver;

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

    @Override
    public MMTelFeature onCreateMMTelImsFeature(int slotId) {
        Log.i(TAG, "onCreateMMTelImsFeature slot=" + slotId);
        return new SecMMTelFeature(this, slotId);
    }

    @Override
    public MMTelFeature onCreateEmergencyMMTelImsFeature(int slotId) {
        Log.i(TAG, "onCreateEmergencyMMTelImsFeature slot=" + slotId);
        return new SecMMTelFeature(this, slotId);
    }

    private interface RemoteCall<T> {
        T run(IImsService svc) throws RemoteException;
    }

    private interface RemoteAction {
        void run(IImsService svc) throws RemoteException;
    }

    private static final class SecMMTelFeature extends MMTelFeature {
        private final Context mContext;
        private final int mSlotId;
        private int mSessionId = ImsFeature.MMTEL;
        private final CopyOnWriteArrayList<IImsRegistrationListener> mRegListeners =
                new CopyOnWriteArrayList<>();
        private volatile int mLastRegTech = -1;
        private volatile Uri[] mLastAssocUris = null;
        private volatile int[] mLastEnabledFeatures = null;
        private volatile int[] mLastDisabledFeatures = null;

        private static int toRilRadioTech(int tech) {
            if (tech == 0) return ServiceState.RIL_RADIO_TECHNOLOGY_LTE;
            if (tech == 1) return ServiceState.RIL_RADIO_TECHNOLOGY_IWLAN;
            return tech;
        }

        private void addRegListenerIfAbsent(IImsRegistrationListener listener) {
            if (listener == null) return;
            IBinder binder = listener.asBinder();
            for (IImsRegistrationListener existing : mRegListeners) {
                if (existing.asBinder() == binder) return;
            }
            mRegListeners.add(listener);
        }

        private interface ListenerCallback {
            void call(IImsRegistrationListener listener) throws RemoteException;
        }

        private void notifyRegListeners(ListenerCallback fn) {
            for (IImsRegistrationListener l : mRegListeners) {
                try {
                    fn.call(l);
                } catch (RemoteException e) {
                    Log.w(TAG, "reg listener callback failed", e);
                }
            }
        }

        private final IImsRegistrationListener mFanoutListener =
                new IImsRegistrationListener.Stub() {
                    @Override
                    public void registrationConnected() {
                        mLastRegTech = ServiceState.RIL_RADIO_TECHNOLOGY_LTE;
                        notifyRegListeners(IImsRegistrationListener::registrationConnected);
                    }

                    @Override
                    public void registrationProgressing() {
                        notifyRegListeners(IImsRegistrationListener::registrationProgressing);
                    }

                    @Override
                    public void registrationConnectedWithRadioTech(int tech) {
                        int rilTech = toRilRadioTech(tech);
                        mLastRegTech = rilTech;
                        Log.i(TAG, "registrationConnectedWithRadioTech raw=" + tech
                                + " ril=" + rilTech + " listeners=" + mRegListeners.size());
                        notifyRegListeners(l -> l.registrationConnectedWithRadioTech(rilTech));
                    }

                    @Override
                    public void registrationProgressingWithRadioTech(int tech) {
                        int rilTech = toRilRadioTech(tech);
                        notifyRegListeners(l -> l.registrationProgressingWithRadioTech(rilTech));
                    }

                    @Override
                    public void registrationDisconnected(ImsReasonInfo info) {
                        mLastRegTech = -1;
                        Log.i(TAG, "registrationDisconnected: " + info);
                        notifyRegListeners(l -> l.registrationDisconnected(info));
                    }

                    @Override
                    public void registrationResumed() {
                        notifyRegListeners(IImsRegistrationListener::registrationResumed);
                    }

                    @Override
                    public void registrationSuspended() {
                        notifyRegListeners(IImsRegistrationListener::registrationSuspended);
                    }

                    @Override
                    public void registrationServiceCapabilityChanged(int serviceClass, int event) {
                        notifyRegListeners(
                                l -> l.registrationServiceCapabilityChanged(serviceClass, event));
                    }

                    @Override
                    public void registrationFeatureCapabilityChanged(
                            int serviceClass, int[] enabled, int[] disabled) {
                        mLastEnabledFeatures = enabled;
                        mLastDisabledFeatures = disabled;
                        Log.i(TAG, "registrationFeatureCapabilityChanged class=" + serviceClass
                                + " listeners=" + mRegListeners.size());
                        notifyRegListeners(l -> l.registrationFeatureCapabilityChanged(
                                serviceClass, enabled, disabled));
                    }

                    @Override
                    public void voiceMessageCountUpdate(int count) {
                        notifyRegListeners(l -> l.voiceMessageCountUpdate(count));
                    }

                    @Override
                    public void registrationAssociatedUriChanged(Uri[] uris) {
                        mLastAssocUris = uris;
                        notifyRegListeners(l -> l.registrationAssociatedUriChanged(uris));
                    }

                    @Override
                    public void registrationChangeFailed(int targetAccessTech, ImsReasonInfo info) {
                        int rilTech = toRilRadioTech(targetAccessTech);
                        notifyRegListeners(l -> l.registrationChangeFailed(rilTech, info));
                    }
                };

        SecMMTelFeature(Context context, int slotId) {
            mContext = context.getApplicationContext();
            mSlotId = slotId;
            setFeatureState(ImsFeature.STATE_READY);
            ensureImsApnAsync(mContext, mSlotId);
        }

        private IImsService getIms() {
            IBinder b = ServiceManager.checkService(IMS6_SERVICE);
            return b != null ? IImsService.Stub.asInterface(b) : null;
        }

        private <T> T callIms(String op, T fallback, RemoteCall<T> fn) {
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

        private void runIms(String op, RemoteAction fn) {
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

        @Override
        public int startSession(PendingIntent incomingCallIntent, IImsRegistrationListener listener) {
            ensureImsApnAsync(mContext, mSlotId);
            addRegListenerIfAbsent(listener);
            int sid = callIms("startSession", 0,
                    svc -> svc.open(mSlotId, ImsFeature.MMTEL, incomingCallIntent,
                            mFanoutListener));
            if (sid > 0) {
                mSessionId = sid;
            }
            return sid;
        }

        @Override
        public void endSession(int sessionId) {
            runIms("endSession", svc -> svc.close(sessionId));
        }

        @Override
        public boolean isConnected(int callSessionType, int callType) {
            return callIms("isConnected", false,
                    svc -> svc.isConnected(mSessionId, callSessionType, callType));
        }

        @Override
        public boolean isOpened() {
            return callIms("isOpened", false, svc -> svc.isOpened(mSessionId));
        }

        @Override
        public void addRegistrationListener(IImsRegistrationListener listener) {
            addRegListenerIfAbsent(listener);
            if (listener != null) {
                try {
                    if (mLastRegTech >= 0) {
                        listener.registrationConnectedWithRadioTech(mLastRegTech);
                    }
                    if (mLastAssocUris != null) {
                        listener.registrationAssociatedUriChanged(mLastAssocUris);
                    }
                    if (mLastEnabledFeatures != null) {
                        listener.registrationFeatureCapabilityChanged(
                                ImsFeature.MMTEL, mLastEnabledFeatures, mLastDisabledFeatures);
                    }
                } catch (RemoteException e) {
                    Log.w(TAG, "replay reg state failed", e);
                }
            }
            runIms("addRegistrationListener",
                    svc -> svc.addRegistrationListener(mSlotId, ImsFeature.MMTEL, mFanoutListener));
        }

        @Override
        public ImsCallProfile createCallProfile(int sessionId, int callSessionType, int callType) {
            return callIms("createCallProfile", null,
                    svc -> svc.createCallProfile(sessionId, callSessionType, callType));
        }

        @Override
        public IImsCallSession createCallSession(int sessionId, ImsCallProfile profile,
                IImsCallSessionListener listener) {
            return callIms("createCallSession", null,
                    svc -> svc.createCallSession(sessionId, profile, listener));
        }

        @Override
        public IImsCallSession getPendingCallSession(int sessionId, String callId) {
            return callIms("getPendingCallSession", null,
                    svc -> svc.getPendingCallSession(sessionId, callId));
        }

        @Override
        public ImsUtImplBase getUtInterface() {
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
        public IImsConfig getConfigInterface() {
            final IImsConfig base = callIms("getConfigInterface", null,
                    svc -> svc.getConfigInterface(mSlotId));
            if (base == null) {
                return null;
            }
            return new IImsConfig.Stub() {
                @Override
                public int getProvisionedValue(int item) throws RemoteException {
                    long token = Binder.clearCallingIdentity();
                    try {
                        return base.getProvisionedValue(item);
                    } finally {
                        Binder.restoreCallingIdentity(token);
                    }
                }

                @Override
                public String getProvisionedStringValue(int item) throws RemoteException {
                    long token = Binder.clearCallingIdentity();
                    try {
                        return base.getProvisionedStringValue(item);
                    } finally {
                        Binder.restoreCallingIdentity(token);
                    }
                }

                @Override
                public int setProvisionedValue(int item, int value) throws RemoteException {
                    long token = Binder.clearCallingIdentity();
                    try {
                        return base.setProvisionedValue(item, value);
                    } finally {
                        Binder.restoreCallingIdentity(token);
                    }
                }

                @Override
                public int setProvisionedStringValue(int item, String value)
                        throws RemoteException {
                    long token = Binder.clearCallingIdentity();
                    try {
                        return base.setProvisionedStringValue(item, value);
                    } finally {
                        Binder.restoreCallingIdentity(token);
                    }
                }

                @Override
                public void getFeatureValue(int feature, int network, ImsConfigListener listener)
                        throws RemoteException {
                    long token = Binder.clearCallingIdentity();
                    try {
                        base.getFeatureValue(feature, network, listener);
                    } finally {
                        Binder.restoreCallingIdentity(token);
                    }
                }

                @Override
                public void setFeatureValue(int feature, int network, int value,
                        ImsConfigListener listener) throws RemoteException {
                    long token = Binder.clearCallingIdentity();
                    try {
                        base.setFeatureValue(feature, network, value, listener);
                        if (feature == 0) {
                            String key = mSlotId == 0 ? "voicecall_type" : "voicecall_type2";
                            int voiceType = (value == 1) ? 0 : 1;
                            Settings.System.putInt(mContext.getContentResolver(), key, voiceType);
                            Log.i(TAG, "setFeatureValue VoLTE slot=" + mSlotId
                                    + " val=" + value + " -> voicecall_type=" + voiceType);
                        }
                    } finally {
                        Binder.restoreCallingIdentity(token);
                    }
                    if (listener != null) {
                        listener.onSetFeatureResponse(feature, network, value, 0);
                    }
                }

                @Override
                public boolean getVolteProvisioned() throws RemoteException {
                    long token = Binder.clearCallingIdentity();
                    try {
                        return base.getVolteProvisioned();
                    } finally {
                        Binder.restoreCallingIdentity(token);
                    }
                }

                @Override
                public void getVideoQuality(ImsConfigListener listener) throws RemoteException {
                    long token = Binder.clearCallingIdentity();
                    try {
                        base.getVideoQuality(listener);
                    } finally {
                        Binder.restoreCallingIdentity(token);
                    }
                }

                @Override
                public void setVideoQuality(int quality, ImsConfigListener listener)
                        throws RemoteException {
                    long token = Binder.clearCallingIdentity();
                    try {
                        base.setVideoQuality(quality, listener);
                    } finally {
                        Binder.restoreCallingIdentity(token);
                    }
                }
            };
        }

        @Override
        public void turnOnIms() {
            runIms("turnOnIms", svc -> svc.turnOnIms(mSlotId));
        }

        @Override
        public void turnOffIms() {
            runIms("turnOffIms", svc -> svc.turnOffIms(mSlotId));
        }

        @Override
        public ImsEcbmImplBase getEcbmInterface() {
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
        public void setUiTTYMode(int uiTtyMode, Message onComplete) {
            runIms("setUiTTYMode", svc -> svc.setUiTTYMode(mSessionId, uiTtyMode, onComplete));
        }

        @Override
        public ImsMultiEndpointImplBase getMultiEndpointInterface() {
            final IImsMultiEndpoint mep = callIms("getMultiEndpointInterface", null,
                    svc -> svc.getMultiEndpointInterface(mSessionId));
            return new ImsMultiEndpointImplBase() {
                @Override
                public IImsMultiEndpoint getIImsMultiEndpoint() {
                    return mep != null ? mep : super.getIImsMultiEndpoint();
                }
            };
        }
    }
}
