package com.google.ims;

import android.app.PendingIntent;
import android.os.Binder;
import android.os.IBinder;
import android.os.Message;
import android.os.RemoteException;
import android.os.ServiceManager;
import android.telephony.ims.ImsCallProfile;
import android.telephony.ims.compat.ImsService;
import android.telephony.ims.compat.feature.ImsFeature;
import android.telephony.ims.compat.feature.MMTelFeature;
import android.telephony.ims.stub.ImsEcbmImplBase;
import android.telephony.ims.stub.ImsMultiEndpointImplBase;
import android.telephony.ims.stub.ImsUtImplBase;
import android.util.Log;

import com.android.ims.internal.IImsCallSession;
import com.android.ims.internal.IImsCallSessionListener;
import com.android.ims.internal.IImsConfig;
import com.android.ims.internal.IImsEcbm;
import com.android.ims.internal.IImsMultiEndpoint;
import com.android.ims.internal.IImsRegistrationListener;
import com.android.ims.internal.IImsService;
import com.android.ims.internal.IImsUt;

/**
 * Standard AOSP compat ImsService bridge for Samsung's IImsService ("ims6")
 * so LineageOS 17.1's ImsResolver binds com.sec.imsservice without AOSP edits.
 */
public class SecCompatImsService extends ImsService {
    private static final String TAG = "SecCompatImsService";
    private static final String IMS6_SERVICE = "ims6";

    @Override
    public MMTelFeature onCreateMMTelImsFeature(int slotId) {
        Log.i(TAG, "onCreateMMTelImsFeature slot=" + slotId);
        return new SecMMTelFeature(slotId);
    }

    @Override
    public MMTelFeature onCreateEmergencyMMTelImsFeature(int slotId) {
        Log.i(TAG, "onCreateEmergencyMMTelImsFeature slot=" + slotId);
        return new SecMMTelFeature(slotId);
    }

    private interface RemoteCall<T> {
        T run(IImsService svc) throws RemoteException;
    }

    private interface RemoteAction {
        void run(IImsService svc) throws RemoteException;
    }

    private static final class SecMMTelFeature extends MMTelFeature {
        private final int mSlotId;
        private int mSessionId = ImsFeature.MMTEL;

        SecMMTelFeature(int slotId) {
            mSlotId = slotId;
            setFeatureState(ImsFeature.STATE_READY);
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
            int sid = callIms("startSession", 0,
                    svc -> svc.open(mSlotId, ImsFeature.MMTEL, incomingCallIntent, listener));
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
            runIms("addRegistrationListener",
                    svc -> svc.addRegistrationListener(mSlotId, ImsFeature.MMTEL, listener));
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
            return callIms("getConfigInterface", null, svc -> svc.getConfigInterface(mSlotId));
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
