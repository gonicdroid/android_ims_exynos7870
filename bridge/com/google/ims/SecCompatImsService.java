package com.google.ims;

import android.app.PendingIntent;
import android.os.IBinder;
import android.os.Message;
import android.os.RemoteException;
import android.os.ServiceManager;
import android.telephony.ims.ImsCallProfile;
import android.telephony.ims.compat.ImsService;
import android.telephony.ims.compat.feature.ImsFeature;
import android.telephony.ims.compat.feature.MMTelFeature;
import android.util.Log;

import com.android.ims.internal.IImsCallSession;
import com.android.ims.internal.IImsCallSessionListener;
import com.android.ims.internal.IImsConfig;
import com.android.ims.internal.IImsRegistrationListener;
import com.android.ims.internal.IImsService;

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

    private static final class SecMMTelFeature extends MMTelFeature {
        private final int mSlotId;

        SecMMTelFeature(int slotId) {
            mSlotId = slotId;
            setFeatureState(ImsFeature.STATE_READY);
        }

        private IImsService getIms() {
            IBinder b = ServiceManager.checkService(IMS6_SERVICE);
            return b != null ? IImsService.Stub.asInterface(b) : null;
        }

        @Override
        public int startSession(PendingIntent incomingCallIntent, IImsRegistrationListener listener) {
            IImsService svc = getIms();
            if (svc == null) return 0;
            try {
                return svc.open(mSlotId, ImsFeature.MMTEL, incomingCallIntent, listener);
            } catch (RemoteException e) {
                Log.e(TAG, "startSession failed", e);
                return 0;
            }
        }

        @Override
        public void endSession(int sessionId) {
            IImsService svc = getIms();
            if (svc == null) return;
            try {
                svc.close(sessionId);
            } catch (RemoteException e) {
                Log.e(TAG, "endSession failed", e);
            }
        }

        @Override
        public boolean isConnected(int callSessionType, int callType) {
            IImsService svc = getIms();
            if (svc == null) return false;
            try {
                return svc.isConnected(ImsFeature.MMTEL, callSessionType, callType);
            } catch (RemoteException e) {
                Log.e(TAG, "isConnected failed", e);
                return false;
            }
        }

        @Override
        public boolean isOpened() {
            IImsService svc = getIms();
            if (svc == null) return false;
            try {
                return svc.isOpened(ImsFeature.MMTEL);
            } catch (RemoteException e) {
                Log.e(TAG, "isOpened failed", e);
                return false;
            }
        }

        @Override
        public void addRegistrationListener(IImsRegistrationListener listener) {
            IImsService svc = getIms();
            if (svc == null) return;
            try {
                svc.addRegistrationListener(mSlotId, ImsFeature.MMTEL, listener);
            } catch (RemoteException e) {
                Log.e(TAG, "addRegistrationListener failed", e);
            }
        }

        @Override
        public ImsCallProfile createCallProfile(int sessionId, int callSessionType, int callType) {
            IImsService svc = getIms();
            if (svc == null) return null;
            try {
                return svc.createCallProfile(sessionId, callSessionType, callType);
            } catch (RemoteException e) {
                Log.e(TAG, "createCallProfile failed", e);
                return null;
            }
        }

        @Override
        public IImsCallSession createCallSession(int sessionId, ImsCallProfile profile,
                IImsCallSessionListener listener) {
            IImsService svc = getIms();
            if (svc == null) return null;
            try {
                return svc.createCallSession(sessionId, profile, listener);
            } catch (RemoteException e) {
                Log.e(TAG, "createCallSession failed", e);
                return null;
            }
        }

        @Override
        public IImsCallSession getPendingCallSession(int sessionId, String callId) {
            IImsService svc = getIms();
            if (svc == null) return null;
            try {
                return svc.getPendingCallSession(sessionId, callId);
            } catch (RemoteException e) {
                Log.e(TAG, "getPendingCallSession failed", e);
                return null;
            }
        }

        @Override
        public IImsConfig getConfigInterface() {
            IImsService svc = getIms();
            if (svc == null) return null;
            try {
                return svc.getConfigInterface(mSlotId);
            } catch (RemoteException e) {
                Log.e(TAG, "getConfigInterface failed", e);
                return null;
            }
        }

        @Override
        public void turnOnIms() {
            IImsService svc = getIms();
            if (svc == null) return;
            try {
                svc.turnOnIms(mSlotId);
            } catch (RemoteException e) {
                Log.e(TAG, "turnOnIms failed", e);
            }
        }

        @Override
        public void turnOffIms() {
            IImsService svc = getIms();
            if (svc == null) return;
            try {
                svc.turnOffIms(mSlotId);
            } catch (RemoteException e) {
                Log.e(TAG, "turnOffIms failed", e);
            }
        }

        @Override
        public void setUiTTYMode(int uiTtyMode, Message onComplete) {
            IImsService svc = getIms();
            if (svc == null) return;
            try {
                svc.setUiTTYMode(ImsFeature.MMTEL, uiTtyMode, onComplete);
            } catch (RemoteException e) {
                Log.e(TAG, "setUiTTYMode failed", e);
            }
        }
    }
}
