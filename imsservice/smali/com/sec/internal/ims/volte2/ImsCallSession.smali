.class public Lcom/sec/internal/ims/volte2/ImsCallSession;
.super Lcom/sec/ims/volte2/IImsCallSession$Stub;
.source "ImsCallSession.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;,
        Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;,
        Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;,
        Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;
    }
.end annotation


# static fields
.field protected static final EVT_IMS_CALL_EVENT:I = 0x1

.field protected static final EVT_IMS_MEDIA_EVENT:I = 0x2

.field protected static final EVT_REFER_STATUS:I = 0x5

.field protected static final EVT_RRC_CONNECTION_EVENT:I = 0x3

.field protected static final EVT_USSD_EVENT:I = 0x4

.field private static final FEATURE_FAST_ACCEPT:Z = false

.field private static final SOFTPHONE_E911_LOCATION_UPDATE_TIMEOUT:I = 0x2710

.field private static final TMO_POOR_VIDEO_TIMEOUT:I = 0x4e20

.field private static final VZW_TTY_REINVITE_TIMEOUT:I = 0x7d0


# instance fields
.field private LOG_TAG:Ljava/lang/String;

.field protected mAm:Lcom/sec/internal/ims/util/PreciseAlarmManager;

.field private mCallDulation:J

.field protected mCallId:I

.field private mCallInitEPDG:Z

.field private mCallInitTime:J

.field protected mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

.field private mCallTypeHistory:Ljava/lang/String;

.field private mCameraUsedAtOtherApp:Z

.field private mCmcCallEstablishTime:J

.field protected mConfCallAdded:Z

.field protected mContext:Landroid/content/Context;

.field private mDtmfCode:I

.field protected mDummyDnsTimeoutMessage:Landroid/os/Message;

.field private mEndReason:I

.field private mEndType:I

.field protected mHeldProfile:Lcom/sec/ims/volte2/data/CallProfile;

.field private mHoldBeforeTransfer:Z

.field protected mHoldingProfile:Lcom/sec/ims/volte2/data/CallProfile;

.field private mIsBigDataEndReason:Z

.field private mIsCameraStartByAPP:Z

.field private mIsCheckVideoDBR:Z

.field private mIsDRBLost:Z

.field protected mIsEstablished:Z

.field private mIsPendingCall:Z

.field private mIsSentJKreport:Z

.field private mIsSentMobileCareEvt:Z

.field private mIsStartCameraSuccess:Z

.field private mIsUsingCamera:Z

.field private mIsWPSCall:Z

.field protected mKaSender:Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;

.field private mLastUsedCamera:I

.field protected final mListeners:Landroid/os/RemoteCallbackList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/RemoteCallbackList<",
            "Lcom/sec/ims/volte2/IImsCallSessionEventListener;",
            ">;"
        }
    .end annotation
.end field

.field private mLocalHoldTone:Z

.field private mLocalSIPId:Ljava/lang/String;

.field private mLocalVideoRtcpPort:I

.field private mLocalVideoRtpPort:I

.field protected final mLooper:Landroid/os/Looper;

.field protected mMdecType:I

.field protected mMediaController:Lcom/sec/internal/ims/volte2/util/IImsMediaController;

.field protected mMno:Lcom/sec/internal/ims/util/Mno;

.field protected mModifyRequestedProfile:Lcom/sec/ims/volte2/data/CallProfile;

.field protected mModifyingProfile:Lcom/sec/ims/volte2/data/CallProfile;

.field protected mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

.field private mNeedToLateEndedNotify:Z

.field private mNeedToWaitEndcall:Z

.field protected mNetworkStatsOnPortHandler:Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;

.field protected mNetworkStatsOnPortThread:Landroid/os/HandlerThread;

.field private mOldLocalHoldTone:Z

.field private mOnErrorDelayed:Z

.field protected mPhoneId:I

.field protected mPoorVideoTimeoutMessage:Landroid/os/Message;

.field protected mPreAlerting:Z

.field private mPrevUsedCamera:I

.field protected mRegistration:Lcom/sec/ims/ImsRegistration;

.field protected mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

.field protected mReinvite:Z

.field protected mReinviteTimeoutMessage:Landroid/os/Message;

.field protected mRemoteHeld:Z

.field private mRemoteVideoRtcpPort:I

.field private mRemoteVideoRtpPort:I

.field private mReportingNetworkStatsOnPort:Z

.field private mResumeCallRetriggerTimer:I

.field protected mRetriggerTimeoutMessage:Landroid/os/Message;

.field protected mRetryInprogress:Z

.field protected mRingTimeoutMessage:Landroid/os/Message;

.field protected mRttBearerState:I

.field protected mRttDedicatedBearerTimeoutMessage:Landroid/os/Message;

.field private mSIPFlowInfo:Ljava/lang/String;

.field private mSIPRemoteInfo:Ljava/lang/String;

.field protected mSessionId:I

.field private mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

.field protected mTransferRequested:Z

.field private mUserAnswered:Z

.field private mUserCameraOff:Z

.field protected mUssdStackEventHandler:Landroid/os/Handler;

.field protected mVideoBearerState:I

.field protected mVideoNGbrBearerState:I

.field private mVideoRTPtimeout:Z

.field protected mVoiceBearerState:I

.field protected mVolteStackEventHandler:Landroid/os/Handler;

.field protected mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

.field protected smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;


# direct methods
.method private static synthetic $closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    .locals 1
    .param p0, "x0"    # Ljava/lang/Throwable;
    .param p1, "x1"    # Ljava/lang/AutoCloseable;

    .line 7898
    if-eqz p0, :cond_0

    :try_start_0
    invoke-interface {p1}, Ljava/lang/AutoCloseable;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Ljava/lang/AutoCloseable;->close()V

    :goto_0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/sec/ims/volte2/data/CallProfile;Lcom/sec/ims/ImsRegistration;Landroid/os/Looper;Lcom/sec/internal/ims/volte2/IVolteServiceModule;)V
    .locals 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "profile"    # Lcom/sec/ims/volte2/data/CallProfile;
    .param p3, "reg"    # Lcom/sec/ims/ImsRegistration;
    .param p4, "looper"    # Landroid/os/Looper;
    .param p5, "module"    # Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    .line 5813
    invoke-direct {p0}, Lcom/sec/ims/volte2/IImsCallSession$Stub;-><init>()V

    .line 149
    const-string v0, "ImsCallSession"

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    .line 157
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mContext:Landroid/content/Context;

    .line 158
    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    .line 159
    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    .line 160
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->DEFAULT:Lcom/sec/internal/ims/util/Mno;

    iput-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    .line 162
    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    .line 163
    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteStackEventHandler:Landroid/os/Handler;

    .line 164
    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mUssdStackEventHandler:Landroid/os/Handler;

    .line 166
    new-instance v1, Landroid/os/RemoteCallbackList;

    invoke-direct {v1}, Landroid/os/RemoteCallbackList;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    .line 169
    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMediaController:Lcom/sec/internal/ims/volte2/util/IImsMediaController;

    .line 171
    const/4 v1, -0x1

    iput v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallId:I

    .line 172
    iput v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mSessionId:I

    .line 173
    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 174
    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModifyRequestedProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 175
    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModifyingProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 176
    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mHoldingProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 177
    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mHeldProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 182
    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    .line 184
    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mKaSender:Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;

    .line 186
    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mNetworkStatsOnPortThread:Landroid/os/HandlerThread;

    .line 187
    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mNetworkStatsOnPortHandler:Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;

    .line 189
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mConfCallAdded:Z

    .line 190
    iput-boolean v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRetryInprogress:Z

    .line 191
    iput-boolean v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRemoteHeld:Z

    .line 192
    iput-boolean v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mTransferRequested:Z

    .line 193
    iput-boolean v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mReinvite:Z

    .line 194
    iput-boolean v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mIsEstablished:Z

    .line 198
    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mAm:Lcom/sec/internal/ims/util/PreciseAlarmManager;

    .line 199
    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRetriggerTimeoutMessage:Landroid/os/Message;

    .line 200
    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRingTimeoutMessage:Landroid/os/Message;

    .line 201
    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mReinviteTimeoutMessage:Landroid/os/Message;

    .line 202
    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPoorVideoTimeoutMessage:Landroid/os/Message;

    .line 203
    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mDummyDnsTimeoutMessage:Landroid/os/Message;

    .line 204
    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRttDedicatedBearerTimeoutMessage:Landroid/os/Message;

    .line 206
    iput v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mResumeCallRetriggerTimer:I

    .line 208
    iput v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mLocalVideoRtpPort:I

    .line 209
    iput v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mLocalVideoRtcpPort:I

    .line 210
    iput v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRemoteVideoRtpPort:I

    .line 211
    iput v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRemoteVideoRtcpPort:I

    .line 213
    iput-boolean v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mReportingNetworkStatsOnPort:Z

    .line 214
    iput-boolean v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mIsUsingCamera:Z

    .line 215
    iput v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPrevUsedCamera:I

    .line 216
    iput v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mLastUsedCamera:I

    .line 217
    iput-boolean v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCameraUsedAtOtherApp:Z

    .line 218
    iput-boolean v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mUserAnswered:Z

    .line 219
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mLocalHoldTone:Z

    .line 220
    iput-boolean v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mOldLocalHoldTone:Z

    .line 224
    const/4 v3, 0x3

    iput v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVoiceBearerState:I

    .line 225
    iput v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVideoBearerState:I

    .line 226
    iput v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVideoNGbrBearerState:I

    .line 227
    iput v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRttBearerState:I

    .line 229
    iput v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mEndType:I

    .line 230
    iput v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mEndReason:I

    .line 231
    iput-boolean v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mIsStartCameraSuccess:Z

    .line 232
    iput-boolean v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mIsSentMobileCareEvt:Z

    .line 233
    iput-boolean v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mIsSentJKreport:Z

    .line 234
    iput-boolean v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mIsBigDataEndReason:Z

    .line 235
    iput-boolean v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mIsWPSCall:Z

    .line 236
    iput-boolean v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mNeedToWaitEndcall:Z

    .line 237
    iput-boolean v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mOnErrorDelayed:Z

    .line 238
    iput-boolean v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mUserCameraOff:Z

    .line 239
    iput-boolean v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mIsDRBLost:Z

    .line 240
    iput-boolean v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mNeedToLateEndedNotify:Z

    .line 241
    iput-boolean v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mHoldBeforeTransfer:Z

    .line 242
    iput-boolean v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mIsCameraStartByAPP:Z

    .line 243
    iput-boolean v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mIsPendingCall:Z

    .line 244
    iput-boolean v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mIsCheckVideoDBR:Z

    .line 248
    iput v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    .line 249
    iput v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mDtmfCode:I

    .line 250
    iput v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMdecType:I

    .line 251
    const-wide/16 v3, 0x0

    iput-wide v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCmcCallEstablishTime:J

    .line 254
    iput-wide v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallInitTime:J

    .line 255
    iput-wide v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallDulation:J

    .line 256
    const-string v3, ""

    iput-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mSIPFlowInfo:Ljava/lang/String;

    .line 257
    iput-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mSIPRemoteInfo:Ljava/lang/String;

    .line 258
    iput-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mLocalSIPId:Ljava/lang/String;

    .line 259
    iput-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallTypeHistory:Ljava/lang/String;

    .line 260
    iput-boolean v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallInitEPDG:Z

    .line 261
    iput-boolean v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVideoRTPtimeout:Z

    .line 391
    iput-boolean v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPreAlerting:Z

    .line 5810
    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    .line 5814
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mContext:Landroid/content/Context;

    .line 5815
    iput-object p5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    .line 5816
    iput-object p2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 5817
    iput-object p3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    .line 5818
    iput-object p4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mLooper:Landroid/os/Looper;

    .line 5819
    invoke-static {p1}, Lcom/sec/internal/ims/util/PreciseAlarmManager;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/util/PreciseAlarmManager;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mAm:Lcom/sec/internal/ims/util/PreciseAlarmManager;

    .line 5820
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v3}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallTypeHistory:Ljava/lang/String;

    .line 5821
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsCallSession$1;

    invoke-direct {v0, p0, p4}, Lcom/sec/internal/ims/volte2/ImsCallSession$1;-><init>(Lcom/sec/internal/ims/volte2/ImsCallSession;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteStackEventHandler:Landroid/os/Handler;

    .line 5861
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsCallSession$2;

    invoke-direct {v0, p0, p4}, Lcom/sec/internal/ims/volte2/ImsCallSession$2;-><init>(Lcom/sec/internal/ims/volte2/ImsCallSession;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mUssdStackEventHandler:Landroid/os/Handler;

    .line 5878
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    invoke-interface {v0}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getImsMediaController()Lcom/sec/internal/ims/volte2/util/IImsMediaController;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMediaController:Lcom/sec/internal/ims/volte2/util/IImsMediaController;

    .line 5880
    iput-boolean v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mConfCallAdded:Z

    .line 5881
    iput-boolean v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRetryInprogress:Z

    .line 5883
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/sec/internal/ims/util/os/TelephonyManagerWrapper;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/util/os/ITelephonyManager;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    .line 5884
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->setPhoneId(Lcom/sec/ims/ImsRegistration;)I

    .line 5886
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMediaController:Lcom/sec/internal/ims/volte2/util/IImsMediaController;

    invoke-interface {v0}, Lcom/sec/internal/ims/volte2/util/IImsMediaController;->isSupportingCameraMotor()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 5887
    iput-boolean v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mIsCameraStartByAPP:Z

    .line 5889
    :cond_0
    return-void
.end method

.method static synthetic access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 148
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 148
    iget-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mIsStartCameraSuccess:Z

    return v0
.end method

.method static synthetic access$102(Lcom/sec/internal/ims/volte2/ImsCallSession;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;
    .param p1, "x1"    # Z

    .line 148
    iput-boolean p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mIsStartCameraSuccess:Z

    return p1
.end method

.method static synthetic access$13200(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 148
    iget-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mIsBigDataEndReason:Z

    return v0
.end method

.method static synthetic access$13202(Lcom/sec/internal/ims/volte2/ImsCallSession;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;
    .param p1, "x1"    # Z

    .line 148
    iput-boolean p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mIsBigDataEndReason:Z

    return p1
.end method

.method static synthetic access$13300(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 148
    iget-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mIsDRBLost:Z

    return v0
.end method

.method static synthetic access$13302(Lcom/sec/internal/ims/volte2/ImsCallSession;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;
    .param p1, "x1"    # Z

    .line 148
    iput-boolean p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mIsDRBLost:Z

    return p1
.end method

.method static synthetic access$13700(Lcom/sec/internal/ims/volte2/ImsCallSession;Ljava/lang/String;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 148
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->isCallForkingReason(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method static synthetic access$13800(Lcom/sec/internal/ims/volte2/ImsCallSession;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 148
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->notifyOnEpdgStateChanged()V

    return-void
.end method

.method static synthetic access$13900(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 148
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallTypeHistory:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$13984(Lcom/sec/internal/ims/volte2/ImsCallSession;Ljava/lang/Object;)Ljava/lang/String;
    .locals 2
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;
    .param p1, "x1"    # Ljava/lang/Object;

    .line 148
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallTypeHistory:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallTypeHistory:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$14000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 148
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mSIPFlowInfo:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$14002(Lcom/sec/internal/ims/volte2/ImsCallSession;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 148
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mSIPFlowInfo:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$14100(Lcom/sec/internal/ims/volte2/ImsCallSession;)J
    .locals 2
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 148
    iget-wide v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallDulation:J

    return-wide v0
.end method

.method static synthetic access$14102(Lcom/sec/internal/ims/volte2/ImsCallSession;J)J
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;
    .param p1, "x1"    # J

    .line 148
    iput-wide p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallDulation:J

    return-wide p1
.end method

.method static synthetic access$14200(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 148
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mSIPRemoteInfo:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$14202(Lcom/sec/internal/ims/volte2/ImsCallSession;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 148
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mSIPRemoteInfo:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$14300(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 148
    iget-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallInitEPDG:Z

    return v0
.end method

.method static synthetic access$14402(Lcom/sec/internal/ims/volte2/ImsCallSession;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;
    .param p1, "x1"    # Z

    .line 148
    iput-boolean p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mNeedToLateEndedNotify:Z

    return p1
.end method

.method static synthetic access$14500(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 148
    iget-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mIsSentMobileCareEvt:Z

    return v0
.end method

.method static synthetic access$14502(Lcom/sec/internal/ims/volte2/ImsCallSession;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;
    .param p1, "x1"    # Z

    .line 148
    iput-boolean p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mIsSentMobileCareEvt:Z

    return p1
.end method

.method static synthetic access$14600(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 148
    iget-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mLocalHoldTone:Z

    return v0
.end method

.method static synthetic access$14700(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 148
    iget-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mOldLocalHoldTone:Z

    return v0
.end method

.method static synthetic access$14800(Lcom/sec/internal/ims/volte2/ImsCallSession;Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;
    .param p1, "x1"    # Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;

    .line 148
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->onImsMediaEvent(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;)V

    return-void
.end method

.method static synthetic access$14900(Lcom/sec/internal/ims/volte2/ImsCallSession;Lcom/sec/internal/ims/util/AsyncResult;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/AsyncResult;

    .line 148
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->onReferStatus(Lcom/sec/internal/ims/util/AsyncResult;)V

    return-void
.end method

.method static synthetic access$15200(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 148
    iget-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mReportingNetworkStatsOnPort:Z

    return v0
.end method

.method static synthetic access$15202(Lcom/sec/internal/ims/volte2/ImsCallSession;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;
    .param p1, "x1"    # Z

    .line 148
    iput-boolean p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mReportingNetworkStatsOnPort:Z

    return p1
.end method

.method static synthetic access$1600(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 148
    iget-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mIsCameraStartByAPP:Z

    return v0
.end method

.method static synthetic access$1700(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 148
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->isTPhoneMode()Z

    move-result v0

    return v0
.end method

.method static synthetic access$1800(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 148
    iget-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCameraUsedAtOtherApp:Z

    return v0
.end method

.method static synthetic access$1802(Lcom/sec/internal/ims/volte2/ImsCallSession;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;
    .param p1, "x1"    # Z

    .line 148
    iput-boolean p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCameraUsedAtOtherApp:Z

    return p1
.end method

.method static synthetic access$1900(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 148
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->isTPhoneRelaxMode()Z

    move-result v0

    return v0
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/volte2/ImsCallSession;)J
    .locals 2
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 148
    iget-wide v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallInitTime:J

    return-wide v0
.end method

.method static synthetic access$202(Lcom/sec/internal/ims/volte2/ImsCallSession;J)J
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;
    .param p1, "x1"    # J

    .line 148
    iput-wide p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallInitTime:J

    return-wide p1
.end method

.method static synthetic access$2100(Lcom/sec/internal/ims/volte2/ImsCallSession;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 148
    iget v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mLastUsedCamera:I

    return v0
.end method

.method static synthetic access$2102(Lcom/sec/internal/ims/volte2/ImsCallSession;I)I
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;
    .param p1, "x1"    # I

    .line 148
    iput p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mLastUsedCamera:I

    return p1
.end method

.method static synthetic access$2200(Lcom/sec/internal/ims/volte2/ImsCallSession;Lcom/sec/internal/ims/volte2/ImsCallSession;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;
    .param p1, "x1"    # Lcom/sec/internal/ims/volte2/ImsCallSession;
    .param p2, "x2"    # Ljava/lang/String;

    .line 148
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->calculateCmcCallTime(Lcom/sec/internal/ims/volte2/ImsCallSession;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$2300(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 148
    iget-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mUserAnswered:Z

    return v0
.end method

.method static synthetic access$2302(Lcom/sec/internal/ims/volte2/ImsCallSession;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;
    .param p1, "x1"    # Z

    .line 148
    iput-boolean p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mUserAnswered:Z

    return p1
.end method

.method static synthetic access$2800(Lcom/sec/internal/ims/volte2/ImsCallSession;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 148
    iget v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mEndType:I

    return v0
.end method

.method static synthetic access$2802(Lcom/sec/internal/ims/volte2/ImsCallSession;I)I
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;
    .param p1, "x1"    # I

    .line 148
    iput p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mEndType:I

    return p1
.end method

.method static synthetic access$2900(Lcom/sec/internal/ims/volte2/ImsCallSession;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 148
    iget v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mEndReason:I

    return v0
.end method

.method static synthetic access$2902(Lcom/sec/internal/ims/volte2/ImsCallSession;I)I
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;
    .param p1, "x1"    # I

    .line 148
    iput p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mEndReason:I

    return p1
.end method

.method static synthetic access$3900(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 148
    iget-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mIsWPSCall:Z

    return v0
.end method

.method static synthetic access$3902(Lcom/sec/internal/ims/volte2/ImsCallSession;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;
    .param p1, "x1"    # Z

    .line 148
    iput-boolean p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mIsWPSCall:Z

    return p1
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 148
    iget-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mIsPendingCall:Z

    return v0
.end method

.method static synthetic access$500(Lcom/sec/internal/ims/volte2/ImsCallSession;I)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;
    .param p1, "x1"    # I

    .line 148
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->isCsfbRequired(I)Z

    move-result v0

    return v0
.end method

.method static synthetic access$5100(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 148
    iget-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mNeedToWaitEndcall:Z

    return v0
.end method

.method static synthetic access$5102(Lcom/sec/internal/ims/volte2/ImsCallSession;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;
    .param p1, "x1"    # Z

    .line 148
    iput-boolean p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mNeedToWaitEndcall:Z

    return p1
.end method

.method static synthetic access$5200(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 148
    iget-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mOnErrorDelayed:Z

    return v0
.end method

.method static synthetic access$5202(Lcom/sec/internal/ims/volte2/ImsCallSession;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;
    .param p1, "x1"    # Z

    .line 148
    iput-boolean p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mOnErrorDelayed:Z

    return p1
.end method

.method static synthetic access$5300(Lcom/sec/internal/ims/volte2/ImsCallSession;)Lcom/sec/internal/ims/util/os/ITelephonyManager;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 148
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    return-object v0
.end method

.method static synthetic access$6500(Lcom/sec/internal/ims/volte2/ImsCallSession;)J
    .locals 2
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 148
    iget-wide v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCmcCallEstablishTime:J

    return-wide v0
.end method

.method static synthetic access$6502(Lcom/sec/internal/ims/volte2/ImsCallSession;J)J
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;
    .param p1, "x1"    # J

    .line 148
    iput-wide p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCmcCallEstablishTime:J

    return-wide p1
.end method

.method static synthetic access$6600(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 148
    iget-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mIsUsingCamera:Z

    return v0
.end method

.method static synthetic access$6700(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 148
    iget-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mIsCheckVideoDBR:Z

    return v0
.end method

.method static synthetic access$6702(Lcom/sec/internal/ims/volte2/ImsCallSession;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;
    .param p1, "x1"    # Z

    .line 148
    iput-boolean p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mIsCheckVideoDBR:Z

    return p1
.end method

.method static synthetic access$6800(Lcom/sec/internal/ims/volte2/ImsCallSession;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 148
    iget v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPrevUsedCamera:I

    return v0
.end method

.method static synthetic access$6802(Lcom/sec/internal/ims/volte2/ImsCallSession;I)I
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;
    .param p1, "x1"    # I

    .line 148
    iput p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPrevUsedCamera:I

    return p1
.end method

.method static synthetic access$6900(Lcom/sec/internal/ims/volte2/ImsCallSession;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 148
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->notifyCallDowngraded()V

    return-void
.end method

.method static synthetic access$7100(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 148
    iget-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mIsSentJKreport:Z

    return v0
.end method

.method static synthetic access$7102(Lcom/sec/internal/ims/volte2/ImsCallSession;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;
    .param p1, "x1"    # Z

    .line 148
    iput-boolean p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mIsSentJKreport:Z

    return p1
.end method

.method static synthetic access$7400(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 148
    iget-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVideoRTPtimeout:Z

    return v0
.end method

.method static synthetic access$7402(Lcom/sec/internal/ims/volte2/ImsCallSession;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;
    .param p1, "x1"    # Z

    .line 148
    iput-boolean p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVideoRTPtimeout:Z

    return p1
.end method

.method static synthetic access$800(Lcom/sec/internal/ims/volte2/ImsCallSession;Lcom/sec/ims/ImsRegistration;)Lcom/sec/ims/util/ImsUri;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;
    .param p1, "x1"    # Lcom/sec/ims/ImsRegistration;

    .line 148
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSecondImpu(Lcom/sec/ims/ImsRegistration;)Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$8000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 148
    iget-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mHoldBeforeTransfer:Z

    return v0
.end method

.method static synthetic access$8002(Lcom/sec/internal/ims/volte2/ImsCallSession;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;
    .param p1, "x1"    # Z

    .line 148
    iput-boolean p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mHoldBeforeTransfer:Z

    return p1
.end method

.method static synthetic access$9600(Lcom/sec/internal/ims/volte2/ImsCallSession;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 148
    iget v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mResumeCallRetriggerTimer:I

    return v0
.end method

.method private calculateCmcCallTime(Lcom/sec/internal/ims/volte2/ImsCallSession;Ljava/lang/String;)Ljava/lang/String;
    .locals 9
    .param p1, "boundedSession"    # Lcom/sec/internal/ims/volte2/ImsCallSession;
    .param p2, "CallId"    # Ljava/lang/String;

    .line 8344
    const-wide/16 v0, 0x0

    .line 8345
    .local v0, "callEstablishTime":J
    const-wide/16 v2, 0x0

    .line 8350
    .local v2, "cmcCallTime":J
    if-eqz p1, :cond_0

    .line 8351
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCmcCallEstablishTime()J

    move-result-wide v0

    .line 8352
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "PS callEstablishTime : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 8354
    :cond_0
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    invoke-interface {v4, p2}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getCmcCallEstablishTime(Ljava/lang/String;)J

    move-result-wide v0

    .line 8355
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "CS callEstablishTime : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 8358
    :goto_0
    const-wide/16 v4, 0x0

    cmp-long v4, v0, v4

    if-lez v4, :cond_1

    .line 8359
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 8360
    .local v4, "currentTime":J
    sub-long v2, v4, v0

    .line 8361
    iget-object v6, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "callEstablishTime : "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v8, ", currentTime : "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v8, ", cmcCallTime : "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 8365
    .end local v4    # "currentTime":J
    :cond_1
    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v4

    return-object v4
.end method

.method private getPreferredImpu(Lcom/sec/ims/ImsRegistration;)Lcom/sec/ims/util/ImsUri;
    .locals 5
    .param p1, "reg"    # Lcom/sec/ims/ImsRegistration;

    .line 7379
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPreferredImpu()Lcom/sec/ims/util/NameAddr;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/util/NameAddr;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    .line 7382
    .local v0, "ou":Lcom/sec/ims/util/ImsUri;
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    if-eq v1, v2, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->SMARTFREN:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v2, :cond_2

    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getGcfPref()Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_2

    .line 7383
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getImpuList()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 7384
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getImpuList()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/util/NameAddr;

    .line 7385
    .local v2, "addr":Lcom/sec/ims/util/NameAddr;
    invoke-virtual {v2}, Lcom/sec/ims/util/NameAddr;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/util/ImsUri;->getUriType()Lcom/sec/ims/util/ImsUri$UriType;

    move-result-object v3

    sget-object v4, Lcom/sec/ims/util/ImsUri$UriType;->TEL_URI:Lcom/sec/ims/util/ImsUri$UriType;

    invoke-virtual {v3, v4}, Lcom/sec/ims/util/ImsUri$UriType;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 7386
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string v3, "getPreferredImpu: Found TEL URI"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7387
    invoke-virtual {v2}, Lcom/sec/ims/util/NameAddr;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    .line 7388
    goto :goto_1

    .line 7390
    .end local v2    # "addr":Lcom/sec/ims/util/NameAddr;
    :cond_1
    goto :goto_0

    .line 7394
    :cond_2
    :goto_1
    return-object v0
.end method

.method private getSecondImpu(Lcom/sec/ims/ImsRegistration;)Lcom/sec/ims/util/ImsUri;
    .locals 4
    .param p1, "reg"    # Lcom/sec/ims/ImsRegistration;

    .line 7398
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPreferredImpu()Lcom/sec/ims/util/NameAddr;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/util/NameAddr;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    .line 7400
    .local v0, "ou":Lcom/sec/ims/util/ImsUri;
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->LGU:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v2, :cond_1

    .line 7401
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getImpuList()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 7402
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getImpuList()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/util/NameAddr;

    .line 7403
    .local v2, "addr":Lcom/sec/ims/util/NameAddr;
    invoke-virtual {v2}, Lcom/sec/ims/util/NameAddr;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    if-eq v3, v0, :cond_0

    .line 7404
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string v3, "getSecondImpu: Found Second Number"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7405
    invoke-virtual {v2}, Lcom/sec/ims/util/NameAddr;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    .line 7406
    goto :goto_1

    .line 7408
    .end local v2    # "addr":Lcom/sec/ims/util/NameAddr;
    :cond_0
    goto :goto_0

    .line 7412
    :cond_1
    :goto_1
    return-object v0
.end method

.method private isCallForkingReason(Ljava/lang/String;)Z
    .locals 2
    .param p1, "errorMessage"    # Ljava/lang/String;

    .line 5983
    const-string v0, "call completed elsewhere"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 5984
    const-string v1, "busy everywhere"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 5985
    const-string v1, "declined"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 5986
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 5983
    :goto_1
    return v0
.end method

.method private isCsfbRequired(I)Z
    .locals 11
    .param p1, "phoneId"    # I

    .line 8288
    const/4 v0, 0x0

    .line 8289
    .local v0, "gov":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    sget-object v2, Lcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;->VOLTE:Lcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;

    invoke-interface {v1, p1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getImsProfile(ILcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;)Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    .line 8290
    .local v1, "profile":Lcom/sec/ims/settings/ImsProfile;
    const/4 v2, 0x1

    if-nez v1, :cond_0

    .line 8291
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string v4, "isCsfbRequired : profile null"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 8292
    return v2

    .line 8294
    :cond_0
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-virtual {v1}, Lcom/sec/ims/settings/ImsProfile;->getId()I

    move-result v4

    invoke-interface {v3, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getRegistrationGovernorByProfileId(I)Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    move-result-object v0

    .line 8295
    if-nez v0, :cond_1

    .line 8296
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string v4, "isCsfbRequired : RegiGov null"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 8297
    return v2

    .line 8301
    :cond_1
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getPdnController()Lcom/sec/internal/ims/imsservice/PdnController;

    move-result-object v3

    .line 8302
    .local v3, "pc":Lcom/sec/internal/ims/imsservice/PdnController;
    if-nez v3, :cond_2

    .line 8303
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string v5, "isCsfbRequired : PdnController null"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 8304
    return v2

    .line 8306
    :cond_2
    invoke-virtual {v3, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getVopsIndication(I)Lcom/sec/internal/ims/util/VoPsIndication;

    move-result-object v4

    .line 8307
    .local v4, "vops":Lcom/sec/internal/ims/util/VoPsIndication;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->getThrottleState()Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;

    move-result-object v5

    .line 8308
    .local v5, "throttleState":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;
    iget-object v6, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v6, p1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->isSelfActivationRequired(I)Z

    move-result v6

    .line 8309
    .local v6, "isSelfActivationReq":Z
    iget-object v7, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    invoke-interface {v7, p1}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getLastRegiErrorCode(I)I

    move-result v7

    .line 8310
    .local v7, "lastErrCode":I
    iget-object v8, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "isCsfbRequired : VoPS["

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v10, "], ThrottleState["

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v10, "], PCO 5 ["

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v10, "], Last error ["

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, "]"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 8313
    sget-object v8, Lcom/sec/internal/ims/util/VoPsIndication;->SUPPORTED:Lcom/sec/internal/ims/util/VoPsIndication;

    if-ne v4, v8, :cond_4

    sget-object v8, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;->PERMANENTLY_STOPPED:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;

    if-eq v5, v8, :cond_4

    if-nez v6, :cond_3

    sget-object v8, Lcom/sec/internal/ims/util/SipErrorBase;->FORBIDDEN:Lcom/sec/ims/util/SipError;

    .line 8315
    invoke-virtual {v8}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v8

    if-eq v7, v8, :cond_3

    sget-object v8, Lcom/sec/internal/ims/util/SipErrorBase;->NOT_FOUND:Lcom/sec/ims/util/SipError;

    .line 8316
    invoke-virtual {v8}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v8

    if-ne v7, v8, :cond_4

    .line 8317
    :cond_3
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string v8, "isCsfbRequired : Wait for registration"

    invoke-static {v2, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 8318
    const/4 v2, 0x0

    return v2

    .line 8322
    .end local v4    # "vops":Lcom/sec/internal/ims/util/VoPsIndication;
    .end local v5    # "throttleState":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;
    .end local v6    # "isSelfActivationReq":Z
    .end local v7    # "lastErrCode":I
    :cond_4
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string v5, "isCsfbRequired : CSFB"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 8323
    return v2
.end method

.method private isSrvccAvailable()Z
    .locals 5

    .line 8200
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->isEpdgCall()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 8201
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string v2, "SRVCC during EPDG connected, ignore"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 8202
    return v1

    .line 8205
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-interface {v0, v2}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getSrvccVersion(I)I

    move-result v0

    .line 8206
    .local v0, "srvccVersion":I
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "SRVCC ver = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 8207
    if-nez v0, :cond_1

    .line 8208
    return v1

    .line 8211
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/Mno;->isEur()Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_8

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/Mno;->isMea()Z

    move-result v2

    if-nez v2, :cond_8

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/Mno;->isSea()Z

    move-result v2

    if-nez v2, :cond_8

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/Mno;->isOce()Z

    move-result v2

    if-nez v2, :cond_8

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/Mno;->isSwa()Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_3

    .line 8215
    :cond_2
    const/16 v2, 0x8

    if-eq v0, v2, :cond_5

    const/16 v2, 0x9

    if-ne v0, v2, :cond_3

    goto :goto_0

    .line 8219
    :cond_3
    const/16 v2, 0xa

    if-ne v0, v2, :cond_4

    .line 8220
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v2

    sget-object v4, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->OutGoingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-ne v2, v4, :cond_6

    .line 8221
    return v1

    .line 8223
    :cond_4
    goto :goto_1

    .line 8216
    :cond_5
    :goto_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v2

    sget-object v4, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->InCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-ne v2, v4, :cond_7

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->isConferenceCall()Z

    move-result v2

    if-eqz v2, :cond_6

    goto :goto_2

    .line 8227
    :cond_6
    :goto_1
    return v3

    .line 8217
    :cond_7
    :goto_2
    return v1

    .line 8212
    :cond_8
    :goto_3
    return v3
.end method

.method private isTPhoneMode()Z
    .locals 3

    .line 7877
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mContext:Landroid/content/Context;

    const-string/jumbo v1, "telecom"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telecom/TelecomManager;

    .line 7878
    .local v0, "telecomManager":Landroid/telecom/TelecomManager;
    invoke-virtual {v0}, Landroid/telecom/TelecomManager;->getDefaultDialerPackage()Ljava/lang/String;

    move-result-object v1

    .line 7879
    .local v1, "defaultDialerPackage":Ljava/lang/String;
    const-string v2, "com.skt.prod.dialer"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 7880
    const/4 v2, 0x1

    return v2

    .line 7882
    :cond_0
    const/4 v2, 0x0

    return v2
.end method

.method private isTPhoneRelaxMode()Z
    .locals 13

    .line 7887
    const-string v0, "content://com.skt.prod.dialer.sktincallscreen.provider"

    .line 7888
    .local v0, "AUTHORITY_TPHONE":Ljava/lang/String;
    const-string v1, "get_relaxation"

    .line 7889
    .local v1, "PATH_GET_RELAXTION":Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getDialingNumber()Ljava/lang/String;

    move-result-object v2

    .line 7890
    .local v2, "dialingNumber":Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    .line 7891
    .local v3, "uri":Landroid/net/Uri;
    const/4 v10, 0x0

    .line 7893
    .local v10, "result":I
    const/4 v11, 0x1

    new-array v8, v11, [Ljava/lang/String;

    const/4 v12, 0x0

    aput-object v2, v8, v12

    .line 7894
    .local v8, "args":[Ljava/lang/String;
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x0

    move-object v5, v3

    invoke-virtual/range {v4 .. v9}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4

    .line 7895
    .local v4, "cursor":Landroid/database/Cursor;
    if-eqz v4, :cond_0

    :try_start_0
    invoke-interface {v4}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 7896
    invoke-interface {v4, v12}, Landroid/database/Cursor;->getInt(I)I

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move v10, v5

    goto :goto_0

    .line 7894
    :catchall_0
    move-exception v5

    .end local v0    # "AUTHORITY_TPHONE":Ljava/lang/String;
    .end local v1    # "PATH_GET_RELAXTION":Ljava/lang/String;
    .end local v2    # "dialingNumber":Ljava/lang/String;
    .end local v3    # "uri":Landroid/net/Uri;
    .end local v4    # "cursor":Landroid/database/Cursor;
    .end local v8    # "args":[Ljava/lang/String;
    .end local v10    # "result":I
    .end local p0    # "this":Lcom/sec/internal/ims/volte2/ImsCallSession;
    :try_start_1
    throw v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 7898
    .restart local v0    # "AUTHORITY_TPHONE":Ljava/lang/String;
    .restart local v1    # "PATH_GET_RELAXTION":Ljava/lang/String;
    .restart local v2    # "dialingNumber":Ljava/lang/String;
    .restart local v3    # "uri":Landroid/net/Uri;
    .restart local v4    # "cursor":Landroid/database/Cursor;
    .restart local v8    # "args":[Ljava/lang/String;
    .restart local v10    # "result":I
    .restart local p0    # "this":Lcom/sec/internal/ims/volte2/ImsCallSession;
    :catchall_1
    move-exception v6

    invoke-static {v5, v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v6

    :cond_0
    :goto_0
    if-eqz v4, :cond_1

    const/4 v5, 0x0

    invoke-static {v5, v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 7900
    .end local v4    # "cursor":Landroid/database/Cursor;
    :cond_1
    if-ne v10, v11, :cond_2

    .line 7901
    return v11

    .line 7903
    :cond_2
    return v12
.end method

.method private modifyCallTypeForPull()I
    .locals 11

    .line 8327
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string v1, "modifyCallType for SD to SD pull"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 8328
    const-string v0, ""

    .line 8329
    .local v0, "cmcCallTime":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v1}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v1

    .line 8330
    .local v1, "currentCallType":I
    const/4 v8, -0x1

    .line 8332
    .local v8, "ret":I
    const/4 v2, 0x0

    .line 8333
    .local v2, "boundedSession":Lcom/sec/internal/ims/volte2/ImsCallSession;
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v3}, Lcom/sec/ims/volte2/data/CallProfile;->getMdecBoundSessionId()I

    move-result v9

    .line 8334
    .local v9, "boundSessionId":I
    if-lez v9, :cond_0

    .line 8335
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    invoke-interface {v3, v9}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getSession(I)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v2

    move-object v10, v2

    goto :goto_0

    .line 8334
    :cond_0
    move-object v10, v2

    .line 8337
    .end local v2    # "boundedSession":Lcom/sec/internal/ims/volte2/ImsCallSession;
    .local v10, "boundedSession":Lcom/sec/internal/ims/volte2/ImsCallSession;
    :goto_0
    const/4 v2, 0x0

    invoke-direct {p0, v10, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->calculateCmcCallTime(Lcom/sec/internal/ims/volte2/ImsCallSession;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 8338
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v3

    move v4, v1

    move v5, v1

    move v6, v1

    move-object v7, v0

    invoke-interface/range {v2 .. v7}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->replyModifyCallType(IIIILjava/lang/String;)I

    move-result v2

    .line 8340
    .end local v8    # "ret":I
    .local v2, "ret":I
    return v2
.end method

.method private notifyCallDowngraded()V
    .locals 2

    .line 7336
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;

    invoke-direct {v0}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;-><init>()V

    .line 7337
    .local v0, "event":Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;
    iget v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mSessionId:I

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setSessionID(I)V

    .line 7338
    iget v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setPhoneId(I)V

    .line 7339
    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CALL_DOWNGRADED:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 7340
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMediaController:Lcom/sec/internal/ims/volte2/util/IImsMediaController;

    invoke-interface {v1, v0}, Lcom/sec/internal/ims/volte2/util/IImsMediaController;->onCallDowngraded(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;)V

    .line 7341
    return-void
.end method

.method private notifyOnEpdgStateChanged()V
    .locals 4

    .line 5778
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 5780
    .local v0, "length":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 5781
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/volte2/IImsCallSessionEventListener;

    .line 5784
    .local v2, "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    :try_start_0
    invoke-interface {v2}, Lcom/sec/ims/volte2/IImsCallSessionEventListener;->onEpdgStateChanged()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 5787
    goto :goto_1

    .line 5785
    :catch_0
    move-exception v3

    .line 5786
    .local v3, "e":Landroid/os/RemoteException;
    invoke-virtual {v3}, Landroid/os/RemoteException;->printStackTrace()V

    .line 5780
    .end local v2    # "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 5790
    .end local v1    # "i":I
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 5791
    return-void
.end method

.method private onConvertSipErrorReason(Lcom/sec/internal/ims/volte2/data/CallStateEvent;)Lcom/sec/ims/util/SipError;
    .locals 7
    .param p1, "event"    # Lcom/sec/internal/ims/volte2/data/CallStateEvent;

    .line 7202
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onConvertSipErrorReason"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7204
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getErrorCode()Lcom/sec/ims/util/SipError;

    move-result-object v0

    .line 7211
    .local v0, "error":Lcom/sec/ims/util/SipError;
    sget-object v1, Lcom/sec/internal/ims/util/SipErrorBase;->ALTERNATIVE_SERVICE:Lcom/sec/ims/util/SipError;

    invoke-virtual {v1, v0}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getGcfPref()Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 7212
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getAlternativeServiceType()Ljava/lang/String;

    move-result-object v1

    .line 7213
    .local v1, "type":Ljava/lang/String;
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getAlternativeServiceReason()Ljava/lang/String;

    move-result-object v2

    .line 7214
    .local v2, "reason":Ljava/lang/String;
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getAlternativeServiceUrn()Ljava/lang/String;

    move-result-object v3

    .line 7216
    .local v3, "serviceUrn":Ljava/lang/String;
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "type : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ", reason : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ", serviceUrn : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7218
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_3

    const-string v4, "emergency"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 7219
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 7220
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v5, "serviceUrn is Empty"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7221
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getAlternativeService()Lcom/sec/internal/ims/volte2/data/CallStateEvent$ALTERNATIVE_SERVICE;

    move-result-object v4

    sget-object v5, Lcom/sec/internal/ims/volte2/data/CallStateEvent$ALTERNATIVE_SERVICE;->EMERGENCY_REGISTRATION:Lcom/sec/internal/ims/volte2/data/CallStateEvent$ALTERNATIVE_SERVICE;

    if-ne v4, v5, :cond_0

    .line 7223
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->ALTERNATIVE_SERVICE_EMERGENCY:Lcom/sec/ims/util/SipError;

    .line 7224
    const-string/jumbo v4, "urn:service:sos"

    invoke-virtual {v0, v4}, Lcom/sec/ims/util/SipError;->setReason(Ljava/lang/String;)V

    goto :goto_0

    .line 7226
    :cond_0
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string v5, "action is Empty"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 7228
    :cond_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getAlternativeService()Lcom/sec/internal/ims/volte2/data/CallStateEvent$ALTERNATIVE_SERVICE;

    move-result-object v4

    sget-object v5, Lcom/sec/internal/ims/volte2/data/CallStateEvent$ALTERNATIVE_SERVICE;->EMERGENCY:Lcom/sec/internal/ims/volte2/data/CallStateEvent$ALTERNATIVE_SERVICE;

    if-ne v4, v5, :cond_2

    .line 7230
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->ALTERNATIVE_SERVICE_EMERGENCY_CSFB:Lcom/sec/ims/util/SipError;

    .line 7231
    invoke-virtual {v0, v3}, Lcom/sec/ims/util/SipError;->setReason(Ljava/lang/String;)V

    goto :goto_0

    .line 7233
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->ALTERNATIVE_SERVICE_EMERGENCY:Lcom/sec/ims/util/SipError;

    .line 7234
    invoke-virtual {v0, v3}, Lcom/sec/ims/util/SipError;->setReason(Ljava/lang/String;)V

    .line 7238
    .end local v1    # "type":Ljava/lang/String;
    .end local v2    # "reason":Ljava/lang/String;
    .end local v3    # "serviceUrn":Ljava/lang/String;
    :cond_3
    :goto_0
    return-object v0
.end method

.method private onDedicatedBearerLost(I)V
    .locals 7
    .param p1, "qci"    # I

    .line 264
    const/4 v0, 0x1

    const/16 v1, 0x63

    if-eq p1, v1, :cond_0

    if-ne p1, v0, :cond_1

    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v3, :cond_a

    :cond_1
    if-eq p1, v1, :cond_2

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v3, :cond_a

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    .line 265
    invoke-virtual {v2}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v2

    if-nez v2, :cond_a

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->TELENOR_NORWAY:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v3, :cond_a

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->SFR:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v3, :cond_a

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->TELE2NL:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v3, :cond_a

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->SWISSCOM:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v3, :cond_a

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->CLARO_PERU:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v3, :cond_a

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->ENTEL_PERU:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v3, :cond_a

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->SMARTFREN:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v3, :cond_a

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->CABLE_PANAMA:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v3, :cond_2

    goto/16 :goto_1

    .line 276
    :cond_2
    iget v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v2

    .line 277
    .local v2, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    const-string v3, ", qci:"

    if-eqz v2, :cond_5

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/SimManager;->isSimAvailable()Z

    move-result v4

    if-eqz v4, :cond_5

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    .line 278
    invoke-interface {v4, v5}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->isVoWiFiSupported(I)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 279
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    invoke-interface {v4}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getEpdgManager()Lcom/sec/epdg/EpdgManager;

    move-result-object v4

    .line 280
    .local v4, "epdgManager":Lcom/sec/epdg/EpdgManager;
    if-eqz v4, :cond_3

    iget v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-virtual {v4, v5}, Lcom/sec/epdg/EpdgManager;->isDuringHandoverForIMSBySim(I)Z

    move-result v5

    if-nez v5, :cond_4

    .line 281
    :cond_3
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->isEpdgCall()Z

    move-result v5

    if-eqz v5, :cond_5

    .line 282
    :cond_4
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onDedicatedBearerLost: ignore Dedicated Bearer Lost due to EPDG for mno:"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 285
    return-void

    .line 289
    .end local v4    # "epdgManager":Lcom/sec/epdg/EpdgManager;
    :cond_5
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->KDDI:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v5, :cond_6

    .line 291
    iget-boolean v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mConfCallAdded:Z

    if-eqz v4, :cond_6

    .line 292
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onDedicatedBearerLost: igonre dedicated Bearer Lost mno:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " after ending 3way conference call"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 294
    return-void

    .line 298
    :cond_6
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onDedicatedBearerLost: Dedicated Bearer Lost mno:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 299
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v3}, Lcom/sec/internal/ims/util/Mno;->isChn()Z

    move-result v3

    const/16 v4, 0x1388

    if-eqz v3, :cond_8

    .line 300
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v1

    sget-object v3, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->InCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-ne v1, v3, :cond_7

    .line 301
    iput-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mIsDRBLost:Z

    .line 302
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const-wide/16 v5, 0x14

    invoke-virtual {v0, v4, p1, v5, v6}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessageDelayed(IIJ)V

    goto :goto_0

    .line 304
    :cond_7
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v0, v4, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(II)V

    goto :goto_0

    .line 307
    :cond_8
    if-ne p1, v1, :cond_9

    .line 308
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v1, 0xd2

    .line 309
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRttDedicatedBearerTimeoutMessage:Landroid/os/Message;

    .line 310
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRttDedicatedBearerTimeoutMessage:Landroid/os/Message;

    const-wide/16 v3, 0x1f4

    invoke-virtual {v0, v1, v3, v4}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessageDelayed(Landroid/os/Message;J)V

    goto :goto_0

    .line 312
    :cond_9
    iput-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mIsDRBLost:Z

    .line 313
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const-wide/16 v5, 0x3e8

    invoke-virtual {v0, v4, p1, v5, v6}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessageDelayed(IIJ)V

    .line 316
    :goto_0
    return-void

    .line 270
    .end local v2    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    :cond_a
    :goto_1
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onDedicatedBearerLost: ignore DBR lost for mno:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " qci:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 272
    return-void
.end method

.method private onImsMediaEvent(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;)V
    .locals 5
    .param p1, "event"    # Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;

    .line 7258
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v0

    .line 7259
    .local v0, "callType":I
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getSessionID()I

    move-result v1

    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v2

    if-eq v1, v2, :cond_1

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->SKT:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v2, :cond_0

    const/4 v1, 0x6

    if-eq v0, v1, :cond_1

    .line 7261
    :cond_0
    return-void

    .line 7264
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onImsMediaEvent: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getState()Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " phoneId: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getPhoneId()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7266
    sget-object v1, Lcom/sec/internal/ims/volte2/ImsCallSession$3;->$SwitchMap$com$sec$internal$ims$volte2$data$IMSMediaEvent$MEDIA_STATE:[I

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getState()Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/16 v2, 0x2bc

    const/4 v3, 0x0

    const/4 v4, 0x1

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_0

    .line 7324
    :pswitch_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v1}, Lcom/sec/ims/volte2/data/CallProfile;->getRecordState()I

    move-result v1

    if-ne v1, v4, :cond_3

    .line 7325
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(II)V

    .line 7326
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMediaController:Lcom/sec/internal/ims/volte2/util/IImsMediaController;

    invoke-interface {v1}, Lcom/sec/internal/ims/volte2/util/IImsMediaController;->stopRecord()V

    goto/16 :goto_0

    .line 7321
    :pswitch_1
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(II)V

    .line 7322
    goto/16 :goto_0

    .line 7315
    :pswitch_2
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v1, v2, v4}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(II)V

    .line 7316
    goto/16 :goto_0

    .line 7312
    :pswitch_3
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v2, 0xcf

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(I)V

    .line 7313
    goto/16 :goto_0

    .line 7309
    :pswitch_4
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v2, 0x55

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(I)V

    .line 7310
    goto/16 :goto_0

    .line 7306
    :pswitch_5
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v2, 0x54

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(I)V

    .line 7307
    goto/16 :goto_0

    .line 7301
    :pswitch_6
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v2, :cond_3

    .line 7302
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->stopPoorVideoTimer()V

    goto :goto_0

    .line 7294
    :pswitch_7
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v2, :cond_3

    .line 7295
    const-wide/16 v1, 0x4e20

    invoke-virtual {p0, v1, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->startPoorVideoTimer(J)V

    goto :goto_0

    .line 7284
    :pswitch_8
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    if-eq v1, v2, :cond_2

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-eq v1, v2, :cond_2

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->CTC:Lcom/sec/internal/ims/util/Mno;

    if-eq v1, v2, :cond_2

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->CTCMO:Lcom/sec/internal/ims/util/Mno;

    if-eq v1, v2, :cond_2

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->DIGI:Lcom/sec/internal/ims/util/Mno;

    if-eq v1, v2, :cond_2

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->RJIL:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v2, :cond_3

    .line 7290
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v2, 0xce

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(I)V

    goto :goto_0

    .line 7281
    :pswitch_9
    goto :goto_0

    .line 7279
    :pswitch_a
    goto :goto_0

    .line 7275
    :pswitch_b
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v1}, Lcom/sec/ims/volte2/data/CallProfile;->getMediaProfile()Lcom/sec/ims/volte2/data/MediaProfile;

    move-result-object v1

    invoke-virtual {v1, v3}, Lcom/sec/ims/volte2/data/MediaProfile;->setVideoPause(Z)V

    .line 7276
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v2, 0x53

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(I)V

    .line 7277
    goto :goto_0

    .line 7268
    :pswitch_c
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v1}, Lcom/sec/ims/volte2/data/CallProfile;->getMediaProfile()Lcom/sec/ims/volte2/data/MediaProfile;

    move-result-object v1

    invoke-virtual {v1, v4}, Lcom/sec/ims/volte2/data/MediaProfile;->setVideoPause(Z)V

    .line 7269
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v2, 0x52

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(I)V

    .line 7270
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v2, :cond_3

    .line 7271
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->stopPoorVideoTimer()V

    .line 7332
    :cond_3
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    invoke-interface {v1, p1}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->notifyMediaEvent(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;)V

    .line 7333
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private onReferStatus(Lcom/sec/internal/ims/util/AsyncResult;)V
    .locals 6
    .param p1, "result"    # Lcom/sec/internal/ims/util/AsyncResult;

    .line 7242
    iget-object v0, p1, Lcom/sec/internal/ims/util/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 7243
    .local v0, "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    iget-object v1, p1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/volte2/data/ReferStatus;

    .line 7245
    .local v1, "rs":Lcom/sec/internal/ims/volte2/data/ReferStatus;
    iget v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mSessionId:I

    iget v3, v1, Lcom/sec/internal/ims/volte2/data/ReferStatus;->mSessionId:I

    if-eq v2, v3, :cond_0

    .line 7246
    return-void

    .line 7249
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onReferStatus: respCode="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v1, Lcom/sec/internal/ims/volte2/data/ReferStatus;->mRespCode:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7250
    iget v2, v1, Lcom/sec/internal/ims/volte2/data/ReferStatus;->mRespCode:I

    const/16 v3, 0xc8

    if-ge v2, v3, :cond_1

    .line 7252
    return-void

    .line 7254
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v3, 0x4b

    iget v4, v1, Lcom/sec/internal/ims/volte2/data/ReferStatus;->mRespCode:I

    const/4 v5, -0x1

    invoke-virtual {v2, v3, v4, v5}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(III)V

    .line 7255
    return-void
.end method


# virtual methods
.method public accept(Lcom/sec/ims/volte2/data/CallProfile;)V
    .locals 2
    .param p1, "profile"    # Lcom/sec/ims/volte2/data/CallProfile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6179
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v1, 0x16

    invoke-virtual {v0, v1, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(ILjava/lang/Object;)V

    .line 6180
    return-void
.end method

.method public acceptECTRequest()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6387
    const/4 v0, -0x1

    return v0
.end method

.method protected buildUri(Ljava/lang/String;Ljava/lang/String;I)Lcom/sec/ims/util/ImsUri;
    .locals 4
    .param p1, "number"    # Ljava/lang/String;
    .param p2, "deviceId"    # Ljava/lang/String;
    .param p3, "callType"    # I
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "DefaultLocale"
        }
    .end annotation

    .line 7346
    invoke-static {}, Lcom/sec/internal/ims/util/UriGeneratorFactory;->getInstance()Lcom/sec/internal/ims/util/UriGeneratorFactory;

    move-result-object v0

    .line 7347
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getOriginatingUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->VOLTE_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    .line 7346
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/UriGeneratorFactory;->get(Lcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;)Lcom/sec/internal/ims/util/UriGenerator;

    move-result-object v0

    .line 7349
    .local v0, "generator":Lcom/sec/internal/ims/util/UriGenerator;
    const/16 v1, 0xc

    if-ne p3, v1, :cond_0

    .line 7350
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/UriGenerator;->getUssdRuri(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    .local v1, "uri":Lcom/sec/ims/util/ImsUri;
    goto :goto_0

    .line 7351
    .end local v1    # "uri":Lcom/sec/ims/util/ImsUri;
    :cond_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "urn"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 7353
    invoke-static {p1}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    .restart local v1    # "uri":Lcom/sec/ims/util/ImsUri;
    goto :goto_0

    .line 7355
    .end local v1    # "uri":Lcom/sec/ims/util/ImsUri;
    :cond_1
    iget v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMdecType:I

    if-lez v1, :cond_2

    .line 7356
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "@"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 7357
    const/4 v2, 0x0

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 7358
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "number = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7360
    :cond_2
    sget-object v1, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->VOLTE_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    invoke-virtual {v0, v1, p1, p2}, Lcom/sec/internal/ims/util/UriGenerator;->getNetworkPreferredUri(Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;Ljava/lang/String;Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    .line 7362
    .restart local v1    # "uri":Lcom/sec/ims/util/ImsUri;
    :goto_0
    return-object v1
.end method

.method public cancelTransfer()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6260
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string v1, "cancelTransfer:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6262
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v1, 0x3c

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(I)V

    .line 6263
    return-void
.end method

.method public extendToConference([Ljava/lang/String;)V
    .locals 2
    .param p1, "participants"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6370
    if-eqz p1, :cond_0

    .line 6374
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v1, 0x49

    invoke-virtual {v0, v1, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(ILjava/lang/Object;)V

    .line 6376
    return-void

    .line 6371
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string v1, "extendToConference(): there is no participants"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 6372
    new-instance v0, Landroid/os/RemoteException;

    const-string v1, "Cannot extendToConference : participants is null"

    invoke-direct {v0, v1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public forceNotifyCurrentCodec()V
    .locals 2

    .line 6714
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(I)V

    .line 6715
    return-void
.end method

.method public getCallId()I
    .locals 1

    .line 5995
    iget v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallId:I

    return v0
.end method

.method public getCallProfile()Lcom/sec/ims/volte2/data/CallProfile;
    .locals 1

    .line 6034
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    return-object v0
.end method

.method public getCallState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;
    .locals 1

    .line 6019
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->getState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v0

    return-object v0
.end method

.method public getCallStateOrdinal()I
    .locals 1

    .line 6024
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->getState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->ordinal()I

    move-result v0

    return v0
.end method

.method public getCmcCallEstablishTime()J
    .locals 2

    .line 8190
    iget-wide v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCmcCallEstablishTime:J

    return-wide v0
.end method

.method protected getConfReferUriAsserted(Lcom/sec/ims/settings/ImsProfile;)Ljava/lang/String;
    .locals 1
    .param p1, "profile"    # Lcom/sec/ims/settings/ImsProfile;

    .line 7489
    if-nez p1, :cond_0

    .line 7490
    const/4 v0, 0x0

    return-object v0

    .line 7492
    :cond_0
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getConferenceReferUriAsserted()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected getConfReferUriType(Lcom/sec/ims/settings/ImsProfile;)Ljava/lang/String;
    .locals 1
    .param p1, "profile"    # Lcom/sec/ims/settings/ImsProfile;

    .line 7475
    if-nez p1, :cond_0

    .line 7476
    const/4 v0, 0x0

    return-object v0

    .line 7478
    :cond_0
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getConferenceReferUriType()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected getConfRemoveReferUriType(Lcom/sec/ims/settings/ImsProfile;)Ljava/lang/String;
    .locals 1
    .param p1, "profile"    # Lcom/sec/ims/settings/ImsProfile;

    .line 7482
    if-nez p1, :cond_0

    .line 7483
    const/4 v0, 0x0

    return-object v0

    .line 7485
    :cond_0
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getConferenceRemoveReferUriType()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected getConfSubscribeDialogType(Lcom/sec/ims/settings/ImsProfile;)Ljava/lang/String;
    .locals 1
    .param p1, "profile"    # Lcom/sec/ims/settings/ImsProfile;

    .line 7468
    if-nez p1, :cond_0

    .line 7469
    const/4 v0, 0x0

    return-object v0

    .line 7471
    :cond_0
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getConferenceDialogType()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected getConfSubscribeEnabled(Lcom/sec/ims/settings/ImsProfile;)Ljava/lang/String;
    .locals 1
    .param p1, "profile"    # Lcom/sec/ims/settings/ImsProfile;

    .line 7461
    if-nez p1, :cond_0

    .line 7462
    const/4 v0, 0x0

    return-object v0

    .line 7464
    :cond_0
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getConferenceSubscribe()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected getConfSupportPrematureEnd(Lcom/sec/ims/settings/ImsProfile;)Z
    .locals 1
    .param p1, "profile"    # Lcom/sec/ims/settings/ImsProfile;

    .line 7503
    if-nez p1, :cond_0

    .line 7504
    const/4 v0, 0x0

    return v0

    .line 7506
    :cond_0
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getConferenceSupportPrematureEnd()Z

    move-result v0

    return v0
.end method

.method protected getConfUseAnonymousUpdate(Lcom/sec/ims/settings/ImsProfile;)Ljava/lang/String;
    .locals 1
    .param p1, "profile"    # Lcom/sec/ims/settings/ImsProfile;

    .line 7496
    if-nez p1, :cond_0

    .line 7497
    const/4 v0, 0x0

    return-object v0

    .line 7499
    :cond_0
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getConferenceUseAnonymousUpdate()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected getConferenceUri(Lcom/sec/ims/settings/ImsProfile;)Ljava/lang/String;
    .locals 10
    .param p1, "profile"    # Lcom/sec/ims/settings/ImsProfile;

    .line 7416
    iget v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 7417
    .local v0, "simManager":Lcom/sec/internal/ims/imsservice/SimManager;
    if-eqz p1, :cond_a

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 7420
    :cond_0
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimOperator()Ljava/lang/String;

    move-result-object v1

    .line 7421
    .local v1, "operator":Ljava/lang/String;
    const-string v2, ""

    .line 7422
    .local v2, "mcc":Ljava/lang/String;
    const-string v3, ""

    .line 7424
    .local v3, "mnc":Ljava/lang/String;
    const/4 v4, 0x0

    const/4 v5, 0x3

    :try_start_0
    invoke-virtual {v1, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    move-object v2, v4

    .line 7425
    invoke-virtual {v1, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v3, v4

    .line 7428
    goto :goto_0

    .line 7426
    :catch_0
    move-exception v4

    .line 7427
    .local v4, "e":Ljava/lang/NumberFormatException;
    invoke-virtual {v4}, Ljava/lang/NumberFormatException;->printStackTrace()V

    .line 7429
    .end local v4    # "e":Ljava/lang/NumberFormatException;
    :goto_0
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getConferenceUri()Ljava/lang/String;

    move-result-object v4

    .line 7430
    .local v4, "confUri":Ljava/lang/String;
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSubscriptionId()I

    move-result v6

    invoke-interface {v5, v6}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getIsimDomain(I)Ljava/lang/String;

    move-result-object v5

    .line 7431
    .local v5, "domain":Ljava/lang/String;
    iget-object v6, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "getConferenceUri, confUri="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ", mcc="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ", mnc="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ", sim="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7434
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->GetConferenceUriMccmncType()I

    move-result v6

    .line 7435
    .local v6, "confUriType":I
    const-string v7, "ims.mncXXX.mccXXX.3gppnetwork.org"

    invoke-virtual {v4, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_5

    .line 7436
    if-eqz v6, :cond_1

    const/4 v7, 0x1

    if-ne v6, v7, :cond_2

    .line 7438
    :cond_1
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getMnc()Ljava/lang/String;

    move-result-object v3

    .line 7439
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getMcc()Ljava/lang/String;

    move-result-object v2

    .line 7441
    :cond_2
    const/4 v7, 0x2

    if-eqz v6, :cond_3

    if-ne v6, v7, :cond_4

    .line 7442
    :cond_3
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v8

    if-ne v8, v7, :cond_4

    .line 7443
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "0"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 7445
    :cond_4
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "mnc"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v8, "mncXXX"

    invoke-virtual {v4, v8, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    .line 7446
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "mcc"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v8, "mccXXX"

    invoke-virtual {v4, v8, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    .line 7447
    :cond_5
    iget-object v7, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v8, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    if-ne v7, v8, :cond_9

    .line 7448
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_8

    .line 7449
    const-string v7, "313"

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6

    const-string v7, "100"

    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_7

    :cond_6
    const-string v7, "312"

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_9

    const-string v7, "670"

    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_9

    .line 7450
    :cond_7
    const-string/jumbo v4, "sip:n-way_voice@firstnet.com"

    goto :goto_1

    .line 7453
    :cond_8
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "sip:n-way_voice@"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 7454
    iget-object v7, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "ATT confUri="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7457
    :cond_9
    :goto_1
    return-object v4

    .line 7418
    .end local v1    # "operator":Ljava/lang/String;
    .end local v2    # "mcc":Ljava/lang/String;
    .end local v3    # "mnc":Ljava/lang/String;
    .end local v4    # "confUri":Ljava/lang/String;
    .end local v5    # "domain":Ljava/lang/String;
    .end local v6    # "confUriType":I
    :cond_a
    :goto_2
    const/4 v1, 0x0

    return-object v1
.end method

.method public getDedicatedBearerState(I)I
    .locals 4
    .param p1, "qci"    # I

    .line 361
    const/4 v0, 0x3

    .line 362
    .local v0, "state":I
    const/4 v1, 0x1

    if-eq p1, v1, :cond_3

    const/4 v1, 0x2

    if-eq p1, v1, :cond_2

    const/4 v1, 0x3

    if-eq p1, v1, :cond_2

    const/4 v1, 0x7

    if-eq p1, v1, :cond_1

    const/16 v1, 0x8

    if-eq p1, v1, :cond_1

    const/16 v1, 0x9

    if-eq p1, v1, :cond_1

    const/16 v1, 0x63

    if-eq p1, v1, :cond_0

    .line 383
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "unknown qci:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 373
    :cond_0
    iget v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRttBearerState:I

    .line 374
    goto :goto_0

    .line 379
    :cond_1
    iget v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVideoNGbrBearerState:I

    .line 380
    goto :goto_0

    .line 369
    :cond_2
    iget v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVideoBearerState:I

    .line 370
    goto :goto_0

    .line 364
    :cond_3
    iget v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVoiceBearerState:I

    .line 365
    nop

    .line 386
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "qci:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", state:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 387
    return v0
.end method

.method public getEndReason()I
    .locals 1

    .line 7783
    iget v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mEndReason:I

    return v0
.end method

.method public getEndType()I
    .locals 1

    .line 7779
    iget v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mEndType:I

    return v0
.end method

.method public getErrorCode()I
    .locals 1

    .line 7759
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sipError:Lcom/sec/ims/util/SipError;

    if-eqz v0, :cond_0

    .line 7760
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sipError:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v0

    return v0

    .line 7761
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sipReason:Lcom/sec/internal/ims/util/SipReason;

    if-eqz v0, :cond_1

    .line 7762
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sipReason:Lcom/sec/internal/ims/util/SipReason;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/SipReason;->getCause()I

    move-result v0

    return v0

    .line 7765
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    return v0
.end method

.method public getErrorMessage()Ljava/lang/String;
    .locals 1

    .line 7769
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sipError:Lcom/sec/ims/util/SipError;

    if-eqz v0, :cond_0

    .line 7770
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sipError:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0}, Lcom/sec/ims/util/SipError;->getReason()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 7771
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sipReason:Lcom/sec/internal/ims/util/SipReason;

    if-eqz v0, :cond_1

    .line 7772
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sipReason:Lcom/sec/internal/ims/util/SipReason;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/SipReason;->getText()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 7775
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    return-object v0
.end method

.method public getIncomingInviteRawSip()Ljava/lang/String;
    .locals 1

    .line 6559
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getSipInviteMsg()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getMdecType()I
    .locals 1

    .line 6015
    iget v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMdecType:I

    return v0
.end method

.method public getMediaCallProvider()Lcom/sec/ims/volte2/IImsMediaCallProvider;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6549
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMediaController:Lcom/sec/internal/ims/volte2/util/IImsMediaController;

    check-cast v0, Lcom/sec/ims/volte2/IImsMediaCallProvider;

    return-object v0
.end method

.method public getModifyRequestedProfile()Lcom/sec/ims/volte2/data/CallProfile;
    .locals 1

    .line 6039
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModifyRequestedProfile:Lcom/sec/ims/volte2/data/CallProfile;

    return-object v0
.end method

.method protected getOriginatingUri()Lcom/sec/ims/util/ImsUri;
    .locals 2

    .line 7366
    const/4 v0, 0x0

    .line 7369
    .local v0, "origUri":Lcom/sec/ims/util/ImsUri;
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v1}, Lcom/sec/ims/volte2/data/CallProfile;->getOriginatingUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 7370
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v1}, Lcom/sec/ims/volte2/data/CallProfile;->getOriginatingUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    goto :goto_0

    .line 7372
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getPreferredImpu(Lcom/sec/ims/ImsRegistration;)Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    .line 7375
    :goto_0
    return-object v0
.end method

.method protected getPEmergencyInfoOfAtt(Ljava/lang/String;)Ljava/lang/String;
    .locals 23
    .param p1, "impi"    # Ljava/lang/String;

    .line 8231
    move-object/from16 v1, p0

    const-string v2, "0000:0000:0000:0000"

    .line 8232
    .local v2, "e911Aid":Ljava/lang/String;
    const-string v3, "IEEE-802.11;i-wlan-node-id="

    .line 8233
    .local v3, "e911AidPrefix":Ljava/lang/String;
    const-string v0, ""

    .line 8234
    .local v0, "countryCode":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getGeolocationController()Lcom/sec/internal/ims/imsservice/GeolocationController;

    move-result-object v4

    .line 8235
    .local v4, "geolocationCon":Lcom/sec/internal/ims/imsservice/GeolocationController;
    if-eqz v4, :cond_0

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/GeolocationController;->getGeolocation()Lcom/sec/internal/ims/gls/LocationInfo;

    move-result-object v5

    if-eqz v5, :cond_0

    .line 8236
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/GeolocationController;->getGeolocation()Lcom/sec/internal/ims/gls/LocationInfo;

    move-result-object v5

    iget-object v0, v5, Lcom/sec/internal/ims/gls/LocationInfo;->mCountry:Ljava/lang/String;

    move-object v5, v0

    goto :goto_0

    .line 8239
    :cond_0
    move-object v5, v0

    .end local v0    # "countryCode":Ljava/lang/String;
    .local v5, "countryCode":Ljava/lang/String;
    :goto_0
    invoke-static {}, Lcom/sec/internal/ims/util/os/ImsCscFeature;->getInstance()Lcom/sec/internal/ims/util/os/ImsCscFeature;

    move-result-object v0

    iget v6, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    const-string v7, "CscFeature_IMS_ConfigMdmnType"

    invoke-virtual {v0, v6, v7}, Lcom/sec/internal/ims/util/os/ImsCscFeature;->getString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v6, "Softphone"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    const/4 v6, 0x0

    if-eqz v0, :cond_4

    .line 8242
    invoke-static/range {p1 .. p1}, Lcom/sec/vsim/contracts/SoftphoneContract$SoftphoneAddress;->buildGetCurrentAddressUriByImpi(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v13

    .line 8243
    .local v13, "uri":Landroid/net/Uri;
    iget-object v0, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v7

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object v8, v13

    invoke-virtual/range {v7 .. v12}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v7

    .line 8244
    .local v7, "cursor":Landroid/database/Cursor;
    if-eqz v7, :cond_1

    .line 8245
    :try_start_0
    invoke-interface {v7}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 8246
    const-string v0, "E911AID"

    invoke-interface {v7, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v7, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    move-object v2, v0

    .line 8247
    iget-object v0, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "current address e911aid:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 8243
    :catchall_0
    move-exception v0

    move-object v6, v2

    move-object v2, v0

    .end local v2    # "e911Aid":Ljava/lang/String;
    .end local v3    # "e911AidPrefix":Ljava/lang/String;
    .end local v4    # "geolocationCon":Lcom/sec/internal/ims/imsservice/GeolocationController;
    .end local v5    # "countryCode":Ljava/lang/String;
    .end local v7    # "cursor":Landroid/database/Cursor;
    .end local v13    # "uri":Landroid/net/Uri;
    .end local p0    # "this":Lcom/sec/internal/ims/volte2/ImsCallSession;
    .end local p1    # "impi":Ljava/lang/String;
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 8250
    .restart local v3    # "e911AidPrefix":Ljava/lang/String;
    .restart local v4    # "geolocationCon":Lcom/sec/internal/ims/imsservice/GeolocationController;
    .restart local v5    # "countryCode":Ljava/lang/String;
    .local v6, "e911Aid":Ljava/lang/String;
    .restart local v7    # "cursor":Landroid/database/Cursor;
    .restart local v13    # "uri":Landroid/net/Uri;
    .restart local p0    # "this":Lcom/sec/internal/ims/volte2/ImsCallSession;
    .restart local p1    # "impi":Ljava/lang/String;
    :catchall_1
    move-exception v0

    move-object v8, v0

    invoke-static {v2, v7}, Lcom/sec/internal/ims/volte2/ImsCallSession;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v8

    .end local v6    # "e911Aid":Ljava/lang/String;
    .restart local v2    # "e911Aid":Ljava/lang/String;
    :cond_1
    :goto_1
    if-eqz v7, :cond_2

    invoke-static {v6, v7}, Lcom/sec/internal/ims/volte2/ImsCallSession;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 8252
    .end local v7    # "cursor":Landroid/database/Cursor;
    :cond_2
    if-eqz v2, :cond_3

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 8254
    const-string v0, "0000000000000000"

    move-object v2, v0

    .line 8256
    .end local v13    # "uri":Landroid/net/Uri;
    :cond_3
    goto/16 :goto_3

    .line 8257
    :cond_4
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 8258
    const-string v13, "is_native = ?"

    .line 8259
    .local v13, "selection":Ljava/lang/String;
    const-string v0, "1"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v11

    .line 8260
    .local v11, "selectionArgs":[Ljava/lang/String;
    const-string v14, "_id"

    const-string v15, "msisdn"

    const-string v16, "location_status"

    const-string/jumbo v17, "tc_status"

    const-string v18, "e911_address_id"

    const-string v19, "e911_aid_expiration"

    const-string v20, "e911_server_data"

    const-string v21, "e911_server_url"

    const-string/jumbo v22, "type"

    filled-new-array/range {v14 .. v22}, [Ljava/lang/String;

    move-result-object v9

    .line 8264
    .local v9, "projection":[Ljava/lang/String;
    iget-object v0, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v7

    sget-object v8, Lcom/sec/internal/ims/imsservice/ImsConstants$Uris;->LINES_CONTENT_URI:Landroid/net/Uri;

    const/4 v12, 0x0

    move-object v10, v13

    invoke-virtual/range {v7 .. v12}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v7

    .line 8266
    .restart local v7    # "cursor":Landroid/database/Cursor;
    if-eqz v7, :cond_6

    :try_start_2
    invoke-interface {v7}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 8267
    const/4 v0, 0x4

    invoke-interface {v7, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 8268
    .local v0, "temp":Ljava/lang/String;
    iget-object v8, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v12, "temp e911Aid = "

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v8, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 8269
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_5

    const-string v8, "null"

    invoke-virtual {v8, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_5

    .line 8270
    move-object v2, v0

    .line 8272
    :cond_5
    iget-object v8, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "final e911Aid = "

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v8, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 8273
    nop

    .end local v0    # "temp":Ljava/lang/String;
    goto :goto_2

    .line 8274
    :cond_6
    iget-object v0, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string v8, "invalid cursor"

    invoke-static {v0, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 8276
    :goto_2
    if-eqz v7, :cond_8

    invoke-static {v6, v7}, Lcom/sec/internal/ims/volte2/ImsCallSession;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    goto :goto_3

    .line 8264
    :catchall_2
    move-exception v0

    move-object v6, v2

    move-object v2, v0

    .end local v2    # "e911Aid":Ljava/lang/String;
    .end local v3    # "e911AidPrefix":Ljava/lang/String;
    .end local v4    # "geolocationCon":Lcom/sec/internal/ims/imsservice/GeolocationController;
    .end local v5    # "countryCode":Ljava/lang/String;
    .end local v7    # "cursor":Landroid/database/Cursor;
    .end local v9    # "projection":[Ljava/lang/String;
    .end local v11    # "selectionArgs":[Ljava/lang/String;
    .end local v13    # "selection":Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/volte2/ImsCallSession;
    .end local p1    # "impi":Ljava/lang/String;
    :try_start_3
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 8276
    .restart local v3    # "e911AidPrefix":Ljava/lang/String;
    .restart local v4    # "geolocationCon":Lcom/sec/internal/ims/imsservice/GeolocationController;
    .restart local v5    # "countryCode":Ljava/lang/String;
    .restart local v6    # "e911Aid":Ljava/lang/String;
    .restart local v7    # "cursor":Landroid/database/Cursor;
    .restart local v9    # "projection":[Ljava/lang/String;
    .restart local v11    # "selectionArgs":[Ljava/lang/String;
    .restart local v13    # "selection":Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/volte2/ImsCallSession;
    .restart local p1    # "impi":Ljava/lang/String;
    :catchall_3
    move-exception v0

    move-object v8, v0

    if-eqz v7, :cond_7

    invoke-static {v2, v7}, Lcom/sec/internal/ims/volte2/ImsCallSession;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_7
    throw v8

    .line 8280
    .end local v6    # "e911Aid":Ljava/lang/String;
    .end local v7    # "cursor":Landroid/database/Cursor;
    .end local v9    # "projection":[Ljava/lang/String;
    .end local v11    # "selectionArgs":[Ljava/lang/String;
    .end local v13    # "selection":Ljava/lang/String;
    .restart local v2    # "e911Aid":Ljava/lang/String;
    :cond_8
    :goto_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPhoneId()I
    .locals 1

    .line 8187
    iget v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    return v0
.end method

.method public getPreAlerting()Z
    .locals 1

    .line 398
    iget-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPreAlerting:Z

    return v0
.end method

.method public getPrevCallStateOrdinal()I
    .locals 2

    .line 6029
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->getPreviousState()Lcom/sec/internal/ims/util/State;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/State;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->getPreviousStateByName(Ljava/lang/String;)Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->ordinal()I

    move-result v0

    return v0
.end method

.method public getRegistration()Lcom/sec/ims/ImsRegistration;
    .locals 1

    .line 6283
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    return-object v0
.end method

.method public getSessionId()I
    .locals 1

    .line 6006
    iget v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mSessionId:I

    return v0
.end method

.method protected getSipErrorFromUserReason(I)Lcom/sec/ims/util/SipError;
    .locals 3
    .param p1, "reason"    # I

    .line 7510
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getSipErrorFromUserReason: reason "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7514
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_0

    .line 7515
    new-instance v0, Lcom/sec/internal/ims/util/SipErrorVzw;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/SipErrorVzw;-><init>()V

    .local v0, "response":Lcom/sec/ims/util/SipError;
    goto/16 :goto_1

    .line 7516
    .end local v0    # "response":Lcom/sec/ims/util/SipError;
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 7517
    new-instance v0, Lcom/sec/internal/ims/util/SipErrorKor;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/SipErrorKor;-><init>()V

    .restart local v0    # "response":Lcom/sec/ims/util/SipError;
    goto/16 :goto_1

    .line 7518
    .end local v0    # "response":Lcom/sec/ims/util/SipError;
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_2

    .line 7519
    new-instance v0, Lcom/sec/internal/ims/util/SipErrorCmcc;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/SipErrorCmcc;-><init>()V

    .restart local v0    # "response":Lcom/sec/ims/util/SipError;
    goto/16 :goto_1

    .line 7520
    .end local v0    # "response":Lcom/sec/ims/util/SipError;
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CTC:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_c

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CTCMO:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_3

    goto/16 :goto_0

    .line 7522
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->KDDI:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_4

    .line 7523
    new-instance v0, Lcom/sec/internal/ims/util/SipErrorKdi;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/SipErrorKdi;-><init>()V

    .restart local v0    # "response":Lcom/sec/ims/util/SipError;
    goto :goto_1

    .line 7524
    .end local v0    # "response":Lcom/sec/ims/util/SipError;
    :cond_4
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->DOCOMO:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_5

    .line 7525
    new-instance v0, Lcom/sec/internal/ims/util/SipErrorDcm;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/SipErrorDcm;-><init>()V

    .restart local v0    # "response":Lcom/sec/ims/util/SipError;
    goto :goto_1

    .line 7526
    .end local v0    # "response":Lcom/sec/ims/util/SipError;
    :cond_5
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->SOFTBANK:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_6

    .line 7527
    new-instance v0, Lcom/sec/internal/ims/util/SipErrorSbm;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/SipErrorSbm;-><init>()V

    .restart local v0    # "response":Lcom/sec/ims/util/SipError;
    goto :goto_1

    .line 7528
    .end local v0    # "response":Lcom/sec/ims/util/SipError;
    :cond_6
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->USCC:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_7

    .line 7529
    new-instance v0, Lcom/sec/internal/ims/util/SipErrorUscc;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/SipErrorUscc;-><init>()V

    .restart local v0    # "response":Lcom/sec/ims/util/SipError;
    goto :goto_1

    .line 7530
    .end local v0    # "response":Lcom/sec/ims/util/SipError;
    :cond_7
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->GLOBE_PH:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_8

    .line 7531
    new-instance v0, Lcom/sec/internal/ims/util/SipErrorGlobe;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/SipErrorGlobe;-><init>()V

    .restart local v0    # "response":Lcom/sec/ims/util/SipError;
    goto :goto_1

    .line 7532
    .end local v0    # "response":Lcom/sec/ims/util/SipError;
    :cond_8
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->MDMN:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_9

    .line 7533
    new-instance v0, Lcom/sec/internal/ims/util/SipErrorMdmn;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/SipErrorMdmn;-><init>()V

    .restart local v0    # "response":Lcom/sec/ims/util/SipError;
    goto :goto_1

    .line 7534
    .end local v0    # "response":Lcom/sec/ims/util/SipError;
    :cond_9
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->NOVA_IS:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_a

    .line 7535
    new-instance v0, Lcom/sec/internal/ims/util/SipErrorNovaIs;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/SipErrorNovaIs;-><init>()V

    .restart local v0    # "response":Lcom/sec/ims/util/SipError;
    goto :goto_1

    .line 7536
    .end local v0    # "response":Lcom/sec/ims/util/SipError;
    :cond_a
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->SPRINT:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_b

    .line 7537
    new-instance v0, Lcom/sec/internal/ims/util/SipErrorSprint;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/SipErrorSprint;-><init>()V

    .restart local v0    # "response":Lcom/sec/ims/util/SipError;
    goto :goto_1

    .line 7539
    .end local v0    # "response":Lcom/sec/ims/util/SipError;
    :cond_b
    new-instance v0, Lcom/sec/internal/ims/util/SipErrorBase;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/SipErrorBase;-><init>()V

    .restart local v0    # "response":Lcom/sec/ims/util/SipError;
    goto :goto_1

    .line 7521
    .end local v0    # "response":Lcom/sec/ims/util/SipError;
    :cond_c
    :goto_0
    new-instance v0, Lcom/sec/internal/ims/util/SipErrorCTC;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/SipErrorCTC;-><init>()V

    .line 7542
    .restart local v0    # "response":Lcom/sec/ims/util/SipError;
    :goto_1
    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->getFromRejectReason(I)Lcom/sec/ims/util/SipError;

    move-result-object v1

    return-object v1
.end method

.method protected getSipReasonFromUserReason(I)Lcom/sec/internal/ims/util/SipReason;
    .locals 17
    .param p1, "reason"    # I

    .line 7546
    move-object/from16 v0, p0

    move/from16 v1, p1

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getSipReasonFromUserReason: reason "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7549
    const-string v2, "SIP"

    const/4 v3, 0x0

    const/16 v4, 0x8

    if-ne v1, v4, :cond_0

    .line 7550
    new-instance v4, Lcom/sec/internal/ims/util/SipReason;

    new-array v5, v3, [Ljava/lang/String;

    const-string v6, "SRVCC"

    invoke-direct {v4, v2, v3, v6, v5}, Lcom/sec/internal/ims/util/SipReason;-><init>(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    return-object v4

    .line 7551
    :cond_0
    const/16 v4, 0xb

    if-ne v1, v4, :cond_4

    .line 7552
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->TELSTRA:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v5, :cond_1

    .line 7553
    new-instance v2, Lcom/sec/internal/ims/util/SipReason;

    const/4 v8, 0x0

    const/4 v10, 0x1

    new-array v11, v3, [Ljava/lang/String;

    const-string v7, "SIP"

    const-string v9, "DEDICATED BEARER LOST"

    move-object v6, v2

    invoke-direct/range {v6 .. v11}, Lcom/sec/internal/ims/util/SipReason;-><init>(Ljava/lang/String;ILjava/lang/String;Z[Ljava/lang/String;)V

    return-object v2

    .line 7554
    :cond_1
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v5, :cond_2

    goto/16 :goto_0

    .line 7556
    :cond_2
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    const-string v6, "DEDICATED BEARER LOST"

    if-ne v4, v5, :cond_3

    .line 7557
    new-instance v4, Lcom/sec/internal/ims/util/SipReason;

    const/16 v5, 0xc8

    new-array v3, v3, [Ljava/lang/String;

    invoke-direct {v4, v2, v5, v6, v3}, Lcom/sec/internal/ims/util/SipReason;-><init>(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    return-object v4

    .line 7559
    :cond_3
    new-instance v4, Lcom/sec/internal/ims/util/SipReason;

    new-array v5, v3, [Ljava/lang/String;

    invoke-direct {v4, v2, v3, v6, v5}, Lcom/sec/internal/ims/util/SipReason;-><init>(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    return-object v4

    .line 7561
    :cond_4
    const/16 v4, 0xd

    if-ne v1, v4, :cond_5

    .line 7562
    new-instance v2, Lcom/sec/internal/ims/util/SipReason;

    const/4 v7, 0x0

    const/4 v9, 0x1

    new-array v10, v3, [Ljava/lang/String;

    const-string v6, ""

    const-string v8, "PS BARRING"

    move-object v5, v2

    invoke-direct/range {v5 .. v10}, Lcom/sec/internal/ims/util/SipReason;-><init>(Ljava/lang/String;ILjava/lang/String;Z[Ljava/lang/String;)V

    return-object v2

    .line 7563
    :cond_5
    const/16 v4, 0xe

    if-ne v1, v4, :cond_7

    .line 7564
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->RJIL:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v4, :cond_6

    .line 7565
    new-instance v2, Lcom/sec/internal/ims/util/SipReason;

    const/4 v7, 0x0

    const/4 v9, 0x1

    new-array v10, v3, [Ljava/lang/String;

    const-string v6, "SIP"

    const-string v8, "DEREGISTERED"

    move-object v5, v2

    invoke-direct/range {v5 .. v10}, Lcom/sec/internal/ims/util/SipReason;-><init>(Ljava/lang/String;ILjava/lang/String;Z[Ljava/lang/String;)V

    return-object v2

    .line 7567
    :cond_6
    new-instance v2, Lcom/sec/internal/ims/util/SipReason;

    const/4 v13, 0x0

    const/4 v15, 0x1

    new-array v3, v3, [Ljava/lang/String;

    const-string v12, ""

    const-string v14, ""

    move-object v11, v2

    move-object/from16 v16, v3

    invoke-direct/range {v11 .. v16}, Lcom/sec/internal/ims/util/SipReason;-><init>(Ljava/lang/String;ILjava/lang/String;Z[Ljava/lang/String;)V

    return-object v2

    .line 7569
    :cond_7
    const/16 v4, 0x17

    if-ne v1, v4, :cond_a

    .line 7570
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v4, :cond_8

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v2}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->isNetworkRoaming()Z

    move-result v2

    if-nez v2, :cond_9

    iget v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-static {v2}, Lcom/sec/internal/ims/config/ImsUtil;->isCdmalessEnabled(I)Z

    move-result v2

    if-nez v2, :cond_9

    :cond_8
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->DOCOMO:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v4, :cond_e

    .line 7571
    :cond_9
    new-instance v2, Lcom/sec/internal/ims/util/SipReason;

    const/4 v7, 0x0

    const/4 v9, 0x1

    new-array v10, v3, [Ljava/lang/String;

    const-string v6, ""

    const-string v8, "RRC CONNECTION REJECT"

    move-object v5, v2

    invoke-direct/range {v5 .. v10}, Lcom/sec/internal/ims/util/SipReason;-><init>(Ljava/lang/String;ILjava/lang/String;Z[Ljava/lang/String;)V

    return-object v2

    .line 7573
    :cond_a
    const/16 v4, 0x11

    if-ne v1, v4, :cond_c

    .line 7574
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->ORANGE:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v4, :cond_b

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->FET:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v4, :cond_e

    .line 7575
    :cond_b
    new-instance v2, Lcom/sec/internal/ims/util/SipReason;

    const/4 v7, 0x0

    const/4 v9, 0x1

    new-array v10, v3, [Ljava/lang/String;

    const-string v6, ""

    const-string v8, "SESSIONPROGRESS TIMEOUT"

    move-object v5, v2

    invoke-direct/range {v5 .. v10}, Lcom/sec/internal/ims/util/SipReason;-><init>(Ljava/lang/String;ILjava/lang/String;Z[Ljava/lang/String;)V

    return-object v2

    .line 7577
    :cond_c
    const/16 v4, 0x19

    if-ne v1, v4, :cond_d

    .line 7578
    new-instance v4, Lcom/sec/internal/ims/util/SipReason;

    new-array v5, v3, [Ljava/lang/String;

    const-string v6, "INVITE FLUSH"

    invoke-direct {v4, v2, v3, v6, v5}, Lcom/sec/internal/ims/util/SipReason;-><init>(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    return-object v4

    .line 7579
    :cond_d
    const/16 v2, 0x14

    if-ne v1, v2, :cond_e

    .line 7580
    new-instance v2, Lcom/sec/internal/ims/util/SipReason;

    const/16 v4, 0x1777

    new-array v3, v3, [Ljava/lang/String;

    const-string v5, ""

    const-string v6, "MDMN_PULL_BY_PRIMARY"

    invoke-direct {v2, v5, v4, v6, v3}, Lcom/sec/internal/ims/util/SipReason;-><init>(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    return-object v2

    .line 7584
    :cond_e
    :goto_0
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v2

    if-eqz v2, :cond_f

    .line 7585
    new-instance v2, Lcom/sec/internal/ims/util/SipReasonKor;

    invoke-direct {v2}, Lcom/sec/internal/ims/util/SipReasonKor;-><init>()V

    .local v2, "sr":Lcom/sec/internal/ims/util/SipReason;
    goto :goto_2

    .line 7586
    .end local v2    # "sr":Lcom/sec/internal/ims/util/SipReason;
    :cond_f
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v3, :cond_10

    .line 7587
    new-instance v2, Lcom/sec/internal/ims/util/SipReasonVzw;

    invoke-direct {v2}, Lcom/sec/internal/ims/util/SipReasonVzw;-><init>()V

    .restart local v2    # "sr":Lcom/sec/internal/ims/util/SipReason;
    goto :goto_2

    .line 7588
    .end local v2    # "sr":Lcom/sec/internal/ims/util/SipReason;
    :cond_10
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->BELL:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v3, :cond_11

    .line 7589
    new-instance v2, Lcom/sec/internal/ims/util/SipReasonBmc;

    invoke-direct {v2}, Lcom/sec/internal/ims/util/SipReasonBmc;-><init>()V

    .restart local v2    # "sr":Lcom/sec/internal/ims/util/SipReason;
    goto :goto_2

    .line 7590
    .end local v2    # "sr":Lcom/sec/internal/ims/util/SipReason;
    :cond_11
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->USCC:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v3, :cond_12

    .line 7591
    new-instance v2, Lcom/sec/internal/ims/util/SipReasonUscc;

    invoke-direct {v2}, Lcom/sec/internal/ims/util/SipReasonUscc;-><init>()V

    .restart local v2    # "sr":Lcom/sec/internal/ims/util/SipReason;
    goto :goto_2

    .line 7592
    .end local v2    # "sr":Lcom/sec/internal/ims/util/SipReason;
    :cond_12
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->RJIL:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v3, :cond_16

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->TELEFONICA_UK:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v3, :cond_13

    goto :goto_1

    .line 7594
    :cond_13
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->OPTUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v3, :cond_14

    .line 7595
    new-instance v2, Lcom/sec/internal/ims/util/SipReasonOptus;

    invoke-direct {v2}, Lcom/sec/internal/ims/util/SipReasonOptus;-><init>()V

    .restart local v2    # "sr":Lcom/sec/internal/ims/util/SipReason;
    goto :goto_2

    .line 7596
    .end local v2    # "sr":Lcom/sec/internal/ims/util/SipReason;
    :cond_14
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v3, :cond_15

    .line 7597
    new-instance v2, Lcom/sec/internal/ims/util/SipReasonTmoUs;

    invoke-direct {v2}, Lcom/sec/internal/ims/util/SipReasonTmoUs;-><init>()V

    .restart local v2    # "sr":Lcom/sec/internal/ims/util/SipReason;
    goto :goto_2

    .line 7599
    .end local v2    # "sr":Lcom/sec/internal/ims/util/SipReason;
    :cond_15
    new-instance v2, Lcom/sec/internal/ims/util/SipReason;

    invoke-direct {v2}, Lcom/sec/internal/ims/util/SipReason;-><init>()V

    .restart local v2    # "sr":Lcom/sec/internal/ims/util/SipReason;
    goto :goto_2

    .line 7593
    .end local v2    # "sr":Lcom/sec/internal/ims/util/SipReason;
    :cond_16
    :goto_1
    new-instance v2, Lcom/sec/internal/ims/util/SipReasonRjil;

    invoke-direct {v2}, Lcom/sec/internal/ims/util/SipReasonRjil;-><init>()V

    .line 7601
    .restart local v2    # "sr":Lcom/sec/internal/ims/util/SipReason;
    :goto_2
    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/util/SipReason;->getFromUserReason(I)Lcom/sec/internal/ims/util/SipReason;

    move-result-object v3

    return-object v3
.end method

.method protected getTimerVzw()I
    .locals 3

    .line 7755
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mContext:Landroid/content/Context;

    const/4 v1, 0x6

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string/jumbo v2, "timer_vzw"

    invoke-static {v0, v2, v1}, Lcom/sec/internal/ims/config/DmConfigHelper;->readInt(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    mul-int/lit16 v0, v0, 0x3e8

    return v0
.end method

.method public declared-synchronized getUsingCamera()Z
    .locals 1

    monitor-enter p0

    .line 6043
    :try_start_0
    iget-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mIsUsingCamera:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    .end local p0    # "this":Lcom/sec/internal/ims/volte2/ImsCallSession;
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public handleRegistrationDone(Lcom/sec/ims/ImsRegistration;)V
    .locals 3
    .param p1, "regInfo"    # Lcom/sec/ims/ImsRegistration;

    .line 7854
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleRegistrationDone"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7855
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    .line 7856
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mIsPendingCall:Z

    .line 7858
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v0

    const/16 v1, 0xb

    if-eqz v0, :cond_0

    .line 7859
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(I)V

    goto :goto_0

    .line 7860
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v2, :cond_2

    .line 7861
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    const-string v2, "mmtel"

    invoke-virtual {v0, v2}, Lcom/sec/ims/ImsRegistration;->hasService(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 7862
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(I)V

    goto :goto_0

    .line 7864
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v1, 0xd3

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(I)V

    .line 7867
    :cond_2
    :goto_0
    return-void
.end method

.method public handleRegistrationFailed()V
    .locals 2

    .line 7870
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleRegistrationFailed"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7871
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    .line 7872
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mIsPendingCall:Z

    .line 7873
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v1, 0xd3

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(I)V

    .line 7874
    return-void
.end method

.method public hold(Lcom/sec/ims/volte2/data/MediaProfile;)V
    .locals 2
    .param p1, "media"    # Lcom/sec/ims/volte2/data/MediaProfile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6214
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v1, 0x33

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(I)V

    .line 6215
    return-void
.end method

.method public holdVideo()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6398
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v1, 0x50

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(I)V

    .line 6399
    return-void
.end method

.method public info(ILjava/lang/String;)V
    .locals 3
    .param p1, "type"    # I
    .param p2, "request"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6524
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "info: request="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6525
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 6526
    .local v0, "bundle":Landroid/os/Bundle;
    const-string/jumbo v1, "type"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 6527
    const-string v1, "info"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 6528
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v2, 0x65

    invoke-virtual {v1, v2, v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(ILjava/lang/Object;)V

    .line 6529
    return-void
.end method

.method public init(Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;Lcom/sec/internal/ims/imsservice/IRegistrationManager;)V
    .locals 5
    .param p1, "stackIf"    # Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;
    .param p2, "rm"    # Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    .line 5892
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    .line 5893
    iput-object p2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    .line 5895
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mLooper:Landroid/os/Looper;

    const-string v2, "CallStateMachine"

    invoke-direct {v0, p0, v2, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;-><init>(Lcom/sec/internal/ims/volte2/ImsCallSession;Ljava/lang/String;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    .line 5896
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->init()V

    .line 5898
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start CallStatMachine"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5900
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->start()V

    .line 5902
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteStackEventHandler:Landroid/os/Handler;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-interface {v0, v1, v3, v2}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->registerForCallStateEvent(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 5903
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteStackEventHandler:Landroid/os/Handler;

    const/4 v4, 0x3

    invoke-interface {v0, v1, v4, v2}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->registerForRrcConnectionEvent(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 5905
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mUssdStackEventHandler:Landroid/os/Handler;

    const/4 v4, 0x4

    invoke-interface {v0, v1, v4, v2}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->registerForUssdEvent(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 5906
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteStackEventHandler:Landroid/os/Handler;

    const/4 v2, 0x5

    invoke-interface {v0, v1, v2, p0}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->registerForReferStatus(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 5907
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMediaController:Lcom/sec/internal/ims/volte2/util/IImsMediaController;

    invoke-interface {v0, p0}, Lcom/sec/internal/ims/volte2/util/IImsMediaController;->registerForMediaEvent(Lcom/sec/internal/ims/volte2/ImsCallSession;)V

    .line 5909
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    if-eqz v0, :cond_1

    .line 5910
    invoke-virtual {v0}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->isSamsungMdmnEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 5911
    sget-object v0, Lcom/sec/internal/ims/util/Mno;->MDMN:Lcom/sec/internal/ims/util/Mno;

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    .line 5912
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string v1, "init(): this is MDMN call"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5913
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0, v3}, Lcom/sec/ims/volte2/data/CallProfile;->setSamsungMdmnCall(Z)V

    .line 5914
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "sip:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v2}, Lcom/sec/ims/ImsRegistration;->getImpi()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/ims/volte2/data/CallProfile;->setOriginatingUri(Lcom/sec/ims/util/ImsUri;)V

    goto :goto_0

    .line 5916
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v0}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getMnoName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    .line 5918
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v0}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getMdecType()I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMdecType:I

    goto :goto_1

    .line 5920
    :cond_1
    iget v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    .line 5923
    :goto_1
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_2

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_2

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VIVA_BAHRAIN:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_2

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->ETISALAT_UAE:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_3

    .line 5924
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    if-eqz v0, :cond_3

    .line 5925
    const/16 v1, 0x13c4

    .line 5927
    .local v1, "port":I
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    .line 5928
    invoke-virtual {v0}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v0

    invoke-interface {v2, v0}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getCurrentPcscf(I)[Ljava/lang/String;

    move-result-object v0

    .line 5929
    .local v0, "pcscfInfo":[Ljava/lang/String;
    if-eqz v0, :cond_3

    .line 5931
    :try_start_0
    aget-object v2, v0, v3

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    move v1, v2

    .line 5934
    goto :goto_2

    .line 5932
    :catch_0
    move-exception v2

    .line 5933
    .local v2, "e":Ljava/lang/NumberFormatException;
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v4, "use default port 5060"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5936
    .end local v2    # "e":Ljava/lang/NumberFormatException;
    :goto_2
    new-instance v2, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;

    const/4 v3, 0x0

    aget-object v3, v0, v3

    invoke-direct {v2, p0, v3, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;-><init>(Lcom/sec/internal/ims/volte2/ImsCallSession;Ljava/lang/String;I)V

    iput-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mKaSender:Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;

    .line 5937
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v3, :cond_3

    .line 5938
    const/16 v2, 0x5dc

    iput v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mResumeCallRetriggerTimer:I

    .line 5944
    .end local v0    # "pcscfInfo":[Ljava/lang/String;
    .end local v1    # "port":I
    :cond_3
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "NetworkStat"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mNetworkStatsOnPortThread:Landroid/os/HandlerThread;

    .line 5945
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mNetworkStatsOnPortThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 5946
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mNetworkStatsOnPortThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;-><init>(Lcom/sec/internal/ims/volte2/ImsCallSession;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mNetworkStatsOnPortHandler:Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;

    .line 5948
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->isEpdgCall()Z

    move-result v0

    iput-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallInitEPDG:Z

    .line 5949
    return-void
.end method

.method public inviteGroupParticipant(Ljava/lang/String;)V
    .locals 2
    .param p1, "participant"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6360
    new-instance v0, Landroid/os/RemoteException;

    const-string v1, "Invalid IMS session."

    invoke-direct {v0, v1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public inviteParticipants(I)V
    .locals 2
    .param p1, "participantId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6350
    new-instance v0, Landroid/os/RemoteException;

    const-string v1, "Invalid IMS session."

    invoke-direct {v0, v1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public isE911Call()Z
    .locals 1

    .line 8284
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v0

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isE911Call(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isEpdgCall()Z
    .locals 6

    .line 5956
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getPdnController()Lcom/sec/internal/ims/imsservice/PdnController;

    move-result-object v0

    .line 5957
    .local v0, "pc":Lcom/sec/internal/ims/imsservice/PdnController;
    iget v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/PdnController;->isEpdgConnected(I)Z

    move-result v1

    .line 5959
    .local v1, "isEpdgCall":Z
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v2

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isE911Call(I)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 5960
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mContext:Landroid/content/Context;

    iget v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    const/4 v4, 0x0

    .line 5961
    const-string v5, "e911_pdn_selection_vowifi"

    invoke-static {v2, v3, v5, v4}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getInt(Landroid/content/Context;ILjava/lang/String;I)I

    move-result v2

    .line 5963
    .local v2, "emergencyPdnPolicy":I
    if-eqz v2, :cond_1

    const/4 v3, 0x1

    if-eq v2, v3, :cond_0

    .line 5974
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v4, "use isEpdgConnected for Default"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 5969
    :cond_0
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v4, "use EmergemcyRat for IPC_RAT_EPDG"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5970
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v3}, Lcom/sec/ims/volte2/data/CallProfile;->getEmergemcyRat()Ljava/lang/String;

    move-result-object v3

    const-string v4, "VoWIFI"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    .line 5971
    goto :goto_0

    .line 5965
    :cond_1
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v4, "use isEmergencyEpdgConnected for EPDN"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5966
    iget v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/imsservice/PdnController;->isEmergencyEpdgConnected(I)Z

    move-result v1

    .line 5979
    .end local v2    # "emergencyPdnPolicy":I
    :cond_2
    :goto_0
    return v1
.end method

.method public isLocalHold()Z
    .locals 2

    .line 8193
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->HeldCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-ne v0, v1, :cond_0

    iget-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRemoteHeld:Z

    if-nez v0, :cond_0

    .line 8194
    const/4 v0, 0x1

    return v0

    .line 8196
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public merge(II)V
    .locals 2
    .param p1, "heldsessionId"    # I
    .param p2, "activesessionId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6340
    new-instance v0, Landroid/os/RemoteException;

    const-string v1, "Invalid IMS session."

    invoke-direct {v0, v1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public notifyCmcDtmfEvent(I)V
    .locals 3
    .param p1, "dtmfKey"    # I

    .line 6543
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "notifyCmcDtmfEvent, dtmfKey: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6544
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v1, 0x56

    const/4 v2, -0x1

    invoke-virtual {v0, v1, p1, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(III)V

    .line 6545
    return-void
.end method

.method public notifyImsMediaEvent(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;)V
    .locals 4
    .param p1, "event"    # Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;

    .line 6532
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "notifyImsMediaEvent: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getState()Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6533
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->ResumingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    const/4 v2, 0x2

    if-ne v0, v1, :cond_0

    .line 6534
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteStackEventHandler:Landroid/os/Handler;

    invoke-virtual {v0, v2, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_0

    .line 6537
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteStackEventHandler:Landroid/os/Handler;

    invoke-virtual {v0, v2, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 6540
    :goto_0
    return-void
.end method

.method protected notifySessionChanged(I)V
    .locals 6
    .param p1, "callId"    # I

    .line 5794
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 5796
    .local v0, "length":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 5797
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/volte2/IImsCallSessionEventListener;

    .line 5800
    .local v2, "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    :try_start_0
    invoke-interface {v2, p1}, Lcom/sec/ims/volte2/IImsCallSessionEventListener;->onSessionChanged(I)V

    .line 5801
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onSessionChanged callId="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 5804
    goto :goto_1

    .line 5802
    :catch_0
    move-exception v3

    .line 5803
    .local v3, "e":Landroid/os/RemoteException;
    invoke-virtual {v3}, Landroid/os/RemoteException;->printStackTrace()V

    .line 5796
    .end local v2    # "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 5807
    .end local v1    # "i":I
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 5808
    return-void
.end method

.method protected onImsCallEvent(Lcom/sec/internal/ims/volte2/data/CallStateEvent;)V
    .locals 13
    .param p1, "event"    # Lcom/sec/internal/ims/volte2/data/CallStateEvent;

    .line 6748
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getSessionID()I

    move-result v0

    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v1

    if-eq v0, v1, :cond_0

    .line 6750
    return-void

    .line 6754
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onImsCallEvent, "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    .line 6756
    goto :goto_0

    .line 6755
    :catch_0
    move-exception v0

    .line 6757
    :goto_0
    sget-object v0, Lcom/sec/internal/ims/volte2/ImsCallSession$3;->$SwitchMap$com$sec$internal$ims$volte2$data$CallStateEvent$CALL_STATE:[I

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getState()Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, -0x1

    const-string/jumbo v2, "videoCrbtType : "

    const-string v3, ", HdIcon: "

    const-string v4, "forceNotifyCurrentCodec, Codec ="

    const/4 v5, 0x2

    const-string v6, "mmtel"

    const-string v7, "isVideoCRBT : "

    const/4 v8, 0x0

    const/4 v9, 0x1

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_11

    .line 7187
    :pswitch_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getErrorCode()Lcom/sec/ims/util/SipError;

    move-result-object v0

    .line 7188
    .local v0, "error":Lcom/sec/ims/util/SipError;
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 7189
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getRemoteVideoCapa()Z

    move-result v2

    invoke-virtual {v1, v2}, Lcom/sec/ims/volte2/data/CallProfile;->setRemoteVideoCapa(Z)V

    .line 7191
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v2, 0x4a

    .line 7192
    invoke-virtual {v0}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v3

    .line 7193
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getCallType()I

    move-result v4

    .line 7191
    invoke-virtual {v1, v2, v3, v4}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(III)V

    .line 7194
    goto/16 :goto_11

    .line 7182
    .end local v0    # "error":Lcom/sec/ims/util/SipError;
    :pswitch_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getParams()Lcom/sec/internal/ims/volte2/data/CallParams;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->updateCallProfile(Lcom/sec/internal/ims/volte2/data/CallParams;)V

    .line 7183
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v1, 0x24

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(I)V

    .line 7184
    goto/16 :goto_11

    .line 7177
    :pswitch_2
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getParams()Lcom/sec/internal/ims/volte2/data/CallParams;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->updateCallProfile(Lcom/sec/internal/ims/volte2/data/CallParams;)V

    .line 7178
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v1, 0x23

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(I)V

    .line 7179
    goto/16 :goto_11

    .line 7030
    :pswitch_3
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getErrorCode()Lcom/sec/ims/util/SipError;

    move-result-object v0

    .line 7031
    .restart local v0    # "error":Lcom/sec/ims/util/SipError;
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getRetryAfter()I

    move-result v2

    .line 7033
    .local v2, "retryAfter":I
    const/4 v3, 0x0

    .line 7034
    .local v3, "callEvent":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getAlternativeService()Lcom/sec/internal/ims/volte2/data/CallStateEvent$ALTERNATIVE_SERVICE;

    move-result-object v4

    sget-object v5, Lcom/sec/internal/ims/volte2/data/CallStateEvent$ALTERNATIVE_SERVICE;->INITIAL_REGISTRATION:Lcom/sec/internal/ims/volte2/data/CallStateEvent$ALTERNATIVE_SERVICE;

    if-ne v4, v5, :cond_2

    .line 7036
    sget-object v3, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;->EVENT_CALL_ALT_SERVICE_INITIAL_REGI:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;

    goto :goto_1

    .line 7037
    :cond_2
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getAlternativeService()Lcom/sec/internal/ims/volte2/data/CallStateEvent$ALTERNATIVE_SERVICE;

    move-result-object v4

    sget-object v5, Lcom/sec/internal/ims/volte2/data/CallStateEvent$ALTERNATIVE_SERVICE;->EMERGENCY_REGISTRATION:Lcom/sec/internal/ims/volte2/data/CallStateEvent$ALTERNATIVE_SERVICE;

    if-ne v4, v5, :cond_3

    .line 7039
    sget-object v3, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;->EVENT_CALL_ALT_SERVICE_EMERGENCY_REGI:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;

    goto :goto_1

    .line 7041
    :cond_3
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getAlternativeService()Lcom/sec/internal/ims/volte2/data/CallStateEvent$ALTERNATIVE_SERVICE;

    move-result-object v4

    sget-object v5, Lcom/sec/internal/ims/volte2/data/CallStateEvent$ALTERNATIVE_SERVICE;->EMERGENCY:Lcom/sec/internal/ims/volte2/data/CallStateEvent$ALTERNATIVE_SERVICE;

    if-ne v4, v5, :cond_4

    .line 7043
    sget-object v3, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;->EVENT_CALL_ALT_SERVICE_EMERGENCY:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;

    .line 7046
    :cond_4
    :goto_1
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v4}, Lcom/sec/internal/ims/util/Mno;->isChn()Z

    move-result v4

    if-nez v4, :cond_5

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->DTAC:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v5, :cond_6

    .line 7047
    :cond_5
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v4, v8}, Lcom/sec/ims/volte2/data/CallProfile;->setVideoCRBT(Z)V

    .line 7048
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v7}, Lcom/sec/ims/volte2/data/CallProfile;->isVideoCRBT()Z

    move-result v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7050
    :cond_6
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    const-string v7, ""

    if-ne v4, v5, :cond_d

    .line 7051
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    if-eqz v4, :cond_1c

    .line 7052
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    .line 7053
    invoke-virtual {v4}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v4

    invoke-interface {v5, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getRegistrationGovernor(I)Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    move-result-object v4

    .line 7054
    .local v4, "governor":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
    if-eqz v4, :cond_c

    .line 7055
    if-eqz v3, :cond_b

    .line 7057
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v5}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v5

    invoke-virtual {v4, v3, v0, v5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->onCallStatus(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;Lcom/sec/ims/util/SipError;I)V

    .line 7060
    sget-object v5, Lcom/sec/internal/ims/util/SipErrorBase;->ALTERNATIVE_SERVICE:Lcom/sec/ims/util/SipError;

    invoke-virtual {v5, v0}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_c

    .line 7061
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getAlternativeServiceType()Ljava/lang/String;

    move-result-object v5

    .line 7062
    .local v5, "type":Ljava/lang/String;
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getAlternativeServiceReason()Ljava/lang/String;

    move-result-object v6

    .line 7063
    .local v6, "reason":Ljava/lang/String;
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getAlternativeServiceUrn()Ljava/lang/String;

    move-result-object v8

    .line 7065
    .local v8, "serviceUrn":Ljava/lang/String;
    iget-object v10, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v12, "type : "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, ", reason : "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, ", serviceUrn : "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7068
    iget-object v10, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v12, "phoenId : "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v12, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, ", callEvent : "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7070
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v10

    invoke-virtual {v10}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getPdnController()Lcom/sec/internal/ims/imsservice/PdnController;

    move-result-object v10

    iget v11, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-virtual {v10, v11}, Lcom/sec/internal/ims/imsservice/PdnController;->getEmcBsIndication(I)Lcom/sec/internal/ims/util/EmcBsIndication;

    move-result-object v10

    sget-object v11, Lcom/sec/internal/ims/util/EmcBsIndication;->SUPPORTED:Lcom/sec/internal/ims/util/EmcBsIndication;

    if-ne v10, v11, :cond_8

    sget-object v10, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;->EVENT_CALL_ALT_SERVICE_EMERGENCY_REGI:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;

    if-ne v3, v10, :cond_8

    .line 7072
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->ALTERNATIVE_SERVICE_EMERGENCY:Lcom/sec/ims/util/SipError;

    .line 7074
    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_7

    .line 7075
    const-string/jumbo v7, "urn:service:sos"

    invoke-virtual {v0, v7}, Lcom/sec/ims/util/SipError;->setReason(Ljava/lang/String;)V

    goto :goto_2

    .line 7077
    :cond_7
    invoke-virtual {v0, v8}, Lcom/sec/ims/util/SipError;->setReason(Ljava/lang/String;)V

    goto :goto_2

    .line 7080
    :cond_8
    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_9

    .line 7081
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->ALTERNATIVE_SERVICE:Lcom/sec/ims/util/SipError;

    .line 7082
    invoke-virtual {v0, v7}, Lcom/sec/ims/util/SipError;->setReason(Ljava/lang/String;)V

    goto :goto_2

    .line 7083
    :cond_9
    iget-object v7, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    invoke-interface {v7, v8}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->convertUrnToEccCat(Ljava/lang/String;)I

    move-result v7

    const/16 v10, 0xfe

    if-ne v7, v10, :cond_a

    .line 7084
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->ALTERNATIVE_SERVICE:Lcom/sec/ims/util/SipError;

    .line 7085
    invoke-virtual {v0, v8}, Lcom/sec/ims/util/SipError;->setReason(Ljava/lang/String;)V

    goto :goto_2

    .line 7087
    :cond_a
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->ALTERNATIVE_SERVICE_EMERGENCY_CSFB:Lcom/sec/ims/util/SipError;

    .line 7088
    invoke-virtual {v0, v8}, Lcom/sec/ims/util/SipError;->setReason(Ljava/lang/String;)V

    .line 7091
    .end local v5    # "type":Ljava/lang/String;
    .end local v6    # "reason":Ljava/lang/String;
    .end local v8    # "serviceUrn":Ljava/lang/String;
    :goto_2
    goto :goto_3

    .line 7093
    :cond_b
    invoke-virtual {v4, v6, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->onSipError(Ljava/lang/String;Lcom/sec/ims/util/SipError;)Lcom/sec/ims/util/SipError;

    move-result-object v0

    .line 7096
    .end local v4    # "governor":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
    :cond_c
    :goto_3
    goto/16 :goto_a

    .line 7098
    :cond_d
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    if-eqz v4, :cond_13

    .line 7099
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    .line 7100
    invoke-virtual {v4}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v4

    invoke-interface {v5, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getRegistrationGovernor(I)Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    move-result-object v4

    .line 7101
    .restart local v4    # "governor":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
    if-eqz v4, :cond_13

    .line 7102
    if-eqz v3, :cond_e

    .line 7104
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v5}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v5

    invoke-virtual {v4, v3, v0, v5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->onCallStatus(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;Lcom/sec/ims/util/SipError;I)V

    .line 7105
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->onConvertSipErrorReason(Lcom/sec/internal/ims/volte2/data/CallStateEvent;)Lcom/sec/ims/util/SipError;

    move-result-object v0

    goto :goto_4

    .line 7107
    :cond_e
    iget-boolean v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mReinvite:Z

    if-nez v5, :cond_f

    iget-boolean v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mConfCallAdded:Z

    if-eqz v5, :cond_10

    :cond_f
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v10, Lcom/sec/internal/ims/util/Mno;->KDDI:Lcom/sec/internal/ims/util/Mno;

    if-ne v5, v10, :cond_10

    .line 7111
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string v6, "Don\'t send Register for reINVITE\'s transaction timeout"

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4

    .line 7114
    :cond_10
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v10, Lcom/sec/internal/ims/util/Mno;->USCC:Lcom/sec/internal/ims/util/Mno;

    if-ne v5, v10, :cond_12

    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v5

    sget-object v10, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->AlertingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-eq v5, v10, :cond_11

    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v5

    sget-object v10, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->EndingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-ne v5, v10, :cond_12

    :cond_11
    invoke-virtual {v0}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v5

    const/16 v10, 0x198

    if-ne v5, v10, :cond_12

    .line 7115
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string v6, "USCC - Don\'t re-REGISTER for 408 if it is received after 180"

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4

    .line 7118
    :cond_12
    invoke-virtual {v4, v6, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->onSipError(Ljava/lang/String;Lcom/sec/ims/util/SipError;)Lcom/sec/ims/util/SipError;

    move-result-object v0

    .line 7128
    .end local v4    # "governor":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
    :cond_13
    :goto_4
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->KDDI:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v5, :cond_14

    if-lez v2, :cond_14

    .line 7129
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "KDDI : INVITE retry should happen after "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " seconds"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 7131
    iput-boolean v9, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRetryInprogress:Z

    .line 7134
    :cond_14
    if-eqz v3, :cond_1c

    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getGcfPref()Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-nez v4, :cond_1c

    .line 7135
    sget-object v4, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;->EVENT_CALL_ALT_SERVICE_EMERGENCY_REGI:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;

    const-string v5, " "

    const-string v6, "convert error "

    const/16 v10, 0x17d

    if-ne v3, v4, :cond_1a

    .line 7136
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v8, Lcom/sec/internal/ims/util/Mno;->STARHUB:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v8, :cond_17

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v8, Lcom/sec/internal/ims/util/Mno;->CU:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v8, :cond_15

    goto :goto_5

    .line 7139
    :cond_15
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v8, Lcom/sec/internal/ims/util/Mno;->SPRINT:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v8, :cond_16

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getAlternativeServiceReason()Ljava/lang/String;

    move-result-object v4

    const-string v8, "VoIP emergency not available!"

    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_16

    .line 7141
    const/16 v4, 0x17e

    invoke-virtual {v0, v4}, Lcom/sec/ims/util/SipError;->setCode(I)V

    goto :goto_6

    .line 7144
    :cond_16
    invoke-virtual {v0, v10}, Lcom/sec/ims/util/SipError;->setCode(I)V

    goto :goto_6

    .line 7138
    :cond_17
    :goto_5
    const/16 v4, 0x17c

    invoke-virtual {v0, v4}, Lcom/sec/ims/util/SipError;->setCode(I)V

    .line 7146
    :goto_6
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v8, Lcom/sec/internal/ims/util/Mno;->DOCOMO:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v8, :cond_19

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v8, Lcom/sec/internal/ims/util/Mno;->KDDI:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v8, :cond_19

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    .line 7147
    invoke-virtual {v4}, Lcom/sec/internal/ims/util/Mno;->isEur()Z

    move-result v4

    if-nez v4, :cond_19

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v8, Lcom/sec/internal/ims/util/Mno;->MOBILEONE:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v8, :cond_18

    goto :goto_7

    .line 7151
    :cond_18
    invoke-virtual {v0, v7}, Lcom/sec/ims/util/SipError;->setReason(Ljava/lang/String;)V

    goto :goto_8

    .line 7148
    :cond_19
    :goto_7
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string v7, "need to carry service urn info for e911"

    invoke-static {v4, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7149
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getAlternativeServiceUrn()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/sec/ims/util/SipError;->setReason(Ljava/lang/String;)V

    .line 7154
    :goto_8
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/sec/ims/util/SipError;->getReason()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_a

    .line 7155
    :cond_1a
    sget-object v4, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;->EVENT_CALL_ALT_SERVICE_EMERGENCY:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;

    if-ne v3, v4, :cond_1c

    .line 7156
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    if-eqz v4, :cond_1b

    .line 7157
    invoke-virtual {v4}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/ims/settings/ImsProfile;->getEcallCsfbWithoutActionTag()Z

    move-result v4

    if-eqz v4, :cond_1b

    .line 7158
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getAlternativeServiceUrn()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1b

    move v8, v9

    goto :goto_9

    :cond_1b
    nop

    :goto_9
    move v4, v8

    .line 7160
    .local v4, "actionTagMissingIn380Message":Z
    if-eqz v4, :cond_1c

    .line 7161
    invoke-virtual {v0, v10}, Lcom/sec/ims/util/SipError;->setCode(I)V

    .line 7162
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getAlternativeServiceUrn()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Lcom/sec/ims/util/SipError;->setReason(Ljava/lang/String;)V

    .line 7163
    iget-object v7, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v6

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/sec/ims/util/SipError;->getReason()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v7, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7169
    .end local v4    # "actionTagMissingIn380Message":Z
    :cond_1c
    :goto_a
    iget v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMdecType:I

    if-ne v4, v9, :cond_1d

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getCmcDeviceId()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_1d

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getCmcDeviceId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1d

    .line 7170
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getCmcDeviceId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/sec/ims/volte2/data/CallProfile;->setCmcDeviceId(Ljava/lang/String;)V

    .line 7173
    :cond_1d
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/4 v5, 0x4

    invoke-virtual {v4, v5, v2, v1, v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 7174
    goto/16 :goto_11

    .line 7009
    .end local v0    # "error":Lcom/sec/ims/util/SipError;
    .end local v2    # "retryAfter":I
    .end local v3    # "callEvent":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;
    :pswitch_4
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getParams()Lcom/sec/internal/ims/volte2/data/CallParams;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->updateCallProfile(Lcom/sec/internal/ims/volte2/data/CallParams;)V

    .line 7012
    const/4 v0, 0x0

    .line 7013
    .local v0, "isVideoCrbt":Z
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getRemoteVideoCapa()Z

    move-result v3

    invoke-virtual {v1, v3}, Lcom/sec/ims/volte2/data/CallProfile;->setRemoteVideoCapa(Z)V

    .line 7015
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getParams()Lcom/sec/internal/ims/volte2/data/CallParams;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getVideoCrbtType()I

    move-result v1

    .line 7016
    .local v1, "videoCrbtType":I
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7017
    if-lez v1, :cond_1e

    .line 7018
    const/4 v0, 0x1

    .line 7019
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v2, v9}, Lcom/sec/ims/volte2/data/CallProfile;->setVideoCrbtValid(Z)V

    goto :goto_b

    .line 7021
    :cond_1e
    const/4 v0, 0x0

    .line 7024
    :goto_b
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v2, v0}, Lcom/sec/ims/volte2/data/CallProfile;->setVideoCRBT(Z)V

    .line 7025
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v4}, Lcom/sec/ims/volte2/data/CallProfile;->isVideoCRBT()Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7026
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v3, 0x20

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getErrorCode()Lcom/sec/ims/util/SipError;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(II)V

    .line 7027
    goto/16 :goto_11

    .line 6989
    .end local v0    # "isVideoCrbt":Z
    .end local v1    # "videoCrbtType":I
    :pswitch_5
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getCallType()I

    move-result v0

    .line 6990
    .local v0, "eventCallType":I
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getIsSdToSdPull()Z

    move-result v1

    .line 6991
    .local v1, "isSdToSdPull":Z
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->hasRemoteVideoCapa()Z

    move-result v2

    if-nez v2, :cond_1f

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    .line 6992
    const-string v4, "mmtel-video"

    invoke-interface {v2, v3, v4}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->isCallServiceAvailable(ILjava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1f

    .line 6993
    invoke-static {v0}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isVideoCall(I)Z

    move-result v2

    if-eqz v2, :cond_1f

    .line 6994
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v2, v9}, Lcom/sec/ims/volte2/data/CallProfile;->setRemoteVideoCapa(Z)V

    .line 6995
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->forceNotifyCurrentCodec()V

    .line 6996
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v6, 0x37

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-wide/16 v10, 0x64

    move v7, v0

    invoke-virtual/range {v5 .. v11}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessageDelayed(IIILjava/lang/Object;J)V

    goto/16 :goto_11

    .line 6999
    :cond_1f
    iget v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMdecType:I

    if-ne v2, v9, :cond_20

    if-eqz v1, :cond_20

    .line 7000
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->modifyCallTypeForPull()I

    goto/16 :goto_11

    .line 7002
    :cond_20
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v3, 0x37

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v0, v8, v4}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 7006
    goto/16 :goto_11

    .line 6958
    .end local v0    # "eventCallType":I
    .end local v1    # "isSdToSdPull":Z
    :pswitch_6
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isChn()Z

    move-result v0

    if-nez v0, :cond_21

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->DTAC:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v2, :cond_22

    .line 6959
    :cond_21
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0, v8}, Lcom/sec/ims/volte2/data/CallProfile;->setVideoCRBT(Z)V

    .line 6960
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v3}, Lcom/sec/ims/volte2/data/CallProfile;->isVideoCRBT()Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6962
    :cond_22
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getErrorCode()Lcom/sec/ims/util/SipError;

    move-result-object v0

    .line 6963
    .local v0, "error":Lcom/sec/ims/util/SipError;
    const/4 v2, 0x3

    if-nez v0, :cond_23

    .line 6964
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(I)V

    goto/16 :goto_11

    .line 6966
    :cond_23
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getMdecType()I

    move-result v3

    if-ne v3, v5, :cond_24

    .line 6967
    invoke-virtual {v0}, Lcom/sec/ims/util/SipError;->getReason()Ljava/lang/String;

    move-result-object v3

    const-string v4, "MDMN_PULL_BY_PRIMARY"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_24

    .line 6969
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getMdecAccountManager()Lcom/sec/internal/ims/mdec/MdecAccountManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->getCurrentLineOwnerDeviceId()Ljava/lang/String;

    move-result-object v1

    .line 6970
    .local v1, "lineOwnerId":Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v3, v1}, Lcom/sec/ims/volte2/data/CallProfile;->setCmcDeviceId(Ljava/lang/String;)V

    .line 6972
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    .line 6973
    invoke-virtual {v0}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v4

    const/16 v6, 0x1777

    .line 6975
    invoke-virtual {v0}, Lcom/sec/ims/util/SipError;->getReason()Ljava/lang/String;

    move-result-object v7

    .line 6972
    invoke-virtual {v3, v2, v4, v6, v7}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 6976
    .end local v1    # "lineOwnerId":Ljava/lang/String;
    goto :goto_c

    .line 6977
    :cond_24
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    .line 6978
    invoke-virtual {v0}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v4

    invoke-virtual {v0}, Lcom/sec/ims/util/SipError;->getReason()Ljava/lang/String;

    move-result-object v6

    .line 6977
    invoke-virtual {v3, v2, v4, v1, v6}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 6981
    :goto_c
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getMdecType()I

    move-result v1

    if-ne v1, v5, :cond_42

    .line 6982
    invoke-virtual {v0}, Lcom/sec/ims/util/SipError;->getReason()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MDMN_PULL_BY_SECONDARY"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_42

    .line 6983
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getCmcDeviceId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/ims/volte2/data/CallProfile;->setCmcDeviceId(Ljava/lang/String;)V

    goto/16 :goto_11

    .line 6948
    .end local v0    # "error":Lcom/sec/ims/util/SipError;
    :pswitch_7
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isChn()Z

    move-result v0

    if-nez v0, :cond_25

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isHkMo()Z

    move-result v0

    if-nez v0, :cond_25

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v0

    if-nez v0, :cond_25

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isJpn()Z

    move-result v0

    if-nez v0, :cond_25

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->RJIL:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_25

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TELSTRA:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_26

    .line 6950
    :cond_25
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getRemoteVideoCapa()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/ims/volte2/data/CallProfile;->setRemoteVideoCapa(Z)V

    .line 6952
    :cond_26
    iget-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mLocalHoldTone:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mOldLocalHoldTone:Z

    .line 6953
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getParams()Lcom/sec/internal/ims/volte2/data/CallParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/data/CallParams;->getLocalHoldTone()Z

    move-result v0

    iput-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mLocalHoldTone:Z

    .line 6954
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v1, 0x3f

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(I)V

    .line 6955
    goto/16 :goto_11

    .line 6926
    :pswitch_8
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isChn()Z

    move-result v0

    if-nez v0, :cond_27

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isHkMo()Z

    move-result v0

    if-nez v0, :cond_27

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v0

    if-nez v0, :cond_27

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isJpn()Z

    move-result v0

    if-nez v0, :cond_27

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_27

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->RJIL:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_27

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TELSTRA:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_28

    .line 6928
    :cond_27
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getRemoteVideoCapa()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/ims/volte2/data/CallProfile;->setRemoteVideoCapa(Z)V

    .line 6931
    :cond_28
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->MOVISTAR_PERU:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_29

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TWM:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_2a

    .line 6932
    :cond_29
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getMediaProfile()Lcom/sec/ims/volte2/data/MediaProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/MediaProfile;->getAudioCodec()Lcom/sec/ims/volte2/data/VolteConstants$AudioCodecType;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/VolteConstants$AudioCodecType;->toString()Ljava/lang/String;

    move-result-object v0

    .line 6933
    .local v0, "prevCodec":Ljava/lang/String;
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getParams()Lcom/sec/internal/ims/volte2/data/CallParams;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->updateCallProfile(Lcom/sec/internal/ims/volte2/data/CallParams;)V

    .line 6934
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v1}, Lcom/sec/ims/volte2/data/CallProfile;->getMediaProfile()Lcom/sec/ims/volte2/data/MediaProfile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/volte2/data/MediaProfile;->getAudioCodec()Lcom/sec/ims/volte2/data/VolteConstants$AudioCodecType;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/volte2/data/VolteConstants$AudioCodecType;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2a

    .line 6936
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 6937
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getParams()Lcom/sec/internal/ims/volte2/data/CallParams;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/volte2/data/CallParams;->getAudioCodec()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 6938
    invoke-virtual {v3}, Lcom/sec/ims/volte2/data/CallProfile;->getHDIcon()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 6936
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6939
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->forceNotifyCurrentCodec()V

    .line 6942
    .end local v0    # "prevCodec":Ljava/lang/String;
    :cond_2a
    iget-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mLocalHoldTone:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mOldLocalHoldTone:Z

    .line 6943
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getParams()Lcom/sec/internal/ims/volte2/data/CallParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/data/CallParams;->getLocalHoldTone()Z

    move-result v0

    iput-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mLocalHoldTone:Z

    .line 6944
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v1, 0x3e

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(I)V

    .line 6945
    goto/16 :goto_11

    .line 6909
    :pswitch_9
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getMediaProfile()Lcom/sec/ims/volte2/data/MediaProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/MediaProfile;->getAudioCodec()Lcom/sec/ims/volte2/data/VolteConstants$AudioCodecType;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/VolteConstants$AudioCodecType;->toString()Ljava/lang/String;

    move-result-object v0

    .line 6910
    .restart local v0    # "prevCodec":Ljava/lang/String;
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getParams()Lcom/sec/internal/ims/volte2/data/CallParams;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->updateCallProfile(Lcom/sec/internal/ims/volte2/data/CallParams;)V

    .line 6911
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/Mno;->isChn()Z

    move-result v1

    if-nez v1, :cond_2b

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/Mno;->isHkMo()Z

    move-result v1

    if-nez v1, :cond_2b

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v1

    if-nez v1, :cond_2b

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/Mno;->isJpn()Z

    move-result v1

    if-nez v1, :cond_2b

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->RJIL:Lcom/sec/internal/ims/util/Mno;

    if-eq v1, v2, :cond_2b

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->TELSTRA:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v2, :cond_2c

    .line 6913
    :cond_2b
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getRemoteVideoCapa()Z

    move-result v2

    invoke-virtual {v1, v2}, Lcom/sec/ims/volte2/data/CallProfile;->setRemoteVideoCapa(Z)V

    .line 6915
    :cond_2c
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->DOCOMO:Lcom/sec/internal/ims/util/Mno;

    if-eq v1, v2, :cond_2d

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->TWM:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v2, :cond_2e

    :cond_2d
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v1}, Lcom/sec/ims/volte2/data/CallProfile;->getMediaProfile()Lcom/sec/ims/volte2/data/MediaProfile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/volte2/data/MediaProfile;->getAudioCodec()Lcom/sec/ims/volte2/data/VolteConstants$AudioCodecType;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/volte2/data/VolteConstants$AudioCodecType;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2e

    .line 6917
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 6918
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getParams()Lcom/sec/internal/ims/volte2/data/CallParams;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/volte2/data/CallParams;->getAudioCodec()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 6919
    invoke-virtual {v3}, Lcom/sec/ims/volte2/data/CallProfile;->getHDIcon()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 6917
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6920
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->forceNotifyCurrentCodec()V

    .line 6922
    :cond_2e
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v2, 0x3d

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(I)V

    .line 6923
    goto/16 :goto_11

    .line 6868
    .end local v0    # "prevCodec":Ljava/lang/String;
    :pswitch_a
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getParams()Lcom/sec/internal/ims/volte2/data/CallParams;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->updateCallProfile(Lcom/sec/internal/ims/volte2/data/CallParams;)V

    .line 6869
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModifyRequestedProfile:Lcom/sec/ims/volte2/data/CallProfile;

    if-eqz v0, :cond_30

    .line 6870
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getErrorCode()Lcom/sec/ims/util/SipError;

    move-result-object v0

    if-eqz v0, :cond_2f

    .line 6871
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getErrorCode()Lcom/sec/ims/util/SipError;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/util/SipErrorBase;->OK:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, v1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    .line 6873
    :cond_2f
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Change calltype from "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getCallType()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModifyRequestedProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 6874
    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 6873
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6875
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModifyRequestedProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->setCallType(I)V

    goto :goto_d

    .line 6878
    :cond_30
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "unexpected ImsCallEvent"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6881
    :cond_31
    :goto_d
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getRemoteVideoCapa()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/ims/volte2/data/CallProfile;->setRemoteVideoCapa(Z)V

    .line 6882
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v0

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isVideoCall(I)Z

    move-result v0

    if-eqz v0, :cond_32

    .line 6883
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getCallType()I

    move-result v0

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isVideoCall(I)Z

    move-result v0

    if-nez v0, :cond_32

    .line 6884
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Call is downgrade"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6885
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->stopCamera()V

    .line 6886
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->stopNetworkStatsOnPorts()V

    .line 6887
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0, v9}, Lcom/sec/ims/volte2/data/CallProfile;->setDowngradedVideoCall(Z)V

    .line 6888
    invoke-virtual {p0, v8}, Lcom/sec/internal/ims/volte2/ImsCallSession;->setUserCameraOff(Z)V

    goto :goto_e

    .line 6889
    :cond_32
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v0

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isVideoCall(I)Z

    move-result v0

    if-nez v0, :cond_33

    .line 6890
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getCallType()I

    move-result v0

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isVideoCall(I)Z

    move-result v0

    if-eqz v0, :cond_33

    .line 6891
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Call is upgrade"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6892
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0, v8}, Lcom/sec/ims/volte2/data/CallProfile;->setDowngradedVideoCall(Z)V

    .line 6895
    :cond_33
    :goto_e
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0, v8}, Lcom/sec/ims/volte2/data/CallProfile;->setDowngradedAtEstablish(Z)V

    .line 6897
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v0

    .line 6898
    .local v0, "orgCallType":I
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getCallType()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/sec/ims/volte2/data/CallProfile;->setCallType(I)V

    .line 6900
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getParams()Lcom/sec/internal/ims/volte2/data/CallParams;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getLocalVideoRTPPort()I

    move-result v1

    iput v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mLocalVideoRtpPort:I

    .line 6901
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getParams()Lcom/sec/internal/ims/volte2/data/CallParams;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getLocalVideoRTCPPort()I

    move-result v1

    iput v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mLocalVideoRtcpPort:I

    .line 6902
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getParams()Lcom/sec/internal/ims/volte2/data/CallParams;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getRemoteVideoRTPPort()I

    move-result v1

    iput v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRemoteVideoRtpPort:I

    .line 6903
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getParams()Lcom/sec/internal/ims/volte2/data/CallParams;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getRemoteVideoRTCPPort()I

    move-result v1

    iput v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRemoteVideoRtcpPort:I

    .line 6904
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v2, 0x5b

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getCallType()I

    move-result v3

    invoke-virtual {v1, v2, v3, v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(III)V

    .line 6906
    goto/16 :goto_11

    .line 6862
    .end local v0    # "orgCallType":I
    :pswitch_b
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isChn()Z

    move-result v0

    if-eqz v0, :cond_34

    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->IncomingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-eq v0, v1, :cond_42

    .line 6863
    :cond_34
    iput-boolean v9, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mConfCallAdded:Z

    goto/16 :goto_11

    .line 6849
    :pswitch_c
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getErrorCode()Lcom/sec/ims/util/SipError;

    move-result-object v0

    .line 6850
    .local v0, "error":Lcom/sec/ims/util/SipError;
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "REFRESHFAIL "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/sec/ims/util/SipError;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6852
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    if-eqz v1, :cond_42

    .line 6853
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    .line 6854
    invoke-virtual {v1}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v1

    invoke-interface {v2, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getRegistrationGovernor(I)Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    move-result-object v1

    .line 6855
    .local v1, "governor":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
    if-eqz v1, :cond_35

    .line 6856
    invoke-virtual {v1, v6, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->onSipError(Ljava/lang/String;Lcom/sec/ims/util/SipError;)Lcom/sec/ims/util/SipError;

    move-result-object v0

    .line 6858
    .end local v1    # "governor":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
    :cond_35
    goto/16 :goto_11

    .line 6783
    .end local v0    # "error":Lcom/sec/ims/util/SipError;
    :pswitch_d
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getMediaProfile()Lcom/sec/ims/volte2/data/MediaProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/MediaProfile;->getAudioCodec()Lcom/sec/ims/volte2/data/VolteConstants$AudioCodecType;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/VolteConstants$AudioCodecType;->toString()Ljava/lang/String;

    move-result-object v0

    .line 6784
    .local v0, "prevCodec":Ljava/lang/String;
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getParams()Lcom/sec/internal/ims/volte2/data/CallParams;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getAudioRxTrackId()I

    move-result v1

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getAudioRxTrackId()I

    move-result v2

    if-eq v1, v2, :cond_36

    move v1, v9

    goto :goto_f

    :cond_36
    move v1, v8

    .line 6785
    .local v1, "bNeedtoNotifyAudioRxId":Z
    :goto_f
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getParams()Lcom/sec/internal/ims/volte2/data/CallParams;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->updateCallProfile(Lcom/sec/internal/ims/volte2/data/CallParams;)V

    .line 6786
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    if-eqz v2, :cond_37

    invoke-virtual {v2}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    if-eqz v2, :cond_37

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    .line 6787
    invoke-virtual {v2}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->getNotifyCodecOnEstablished()Z

    move-result v2

    if-eqz v2, :cond_37

    .line 6788
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getMediaProfile()Lcom/sec/ims/volte2/data/MediaProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/MediaProfile;->getAudioCodec()Lcom/sec/ims/volte2/data/VolteConstants$AudioCodecType;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/VolteConstants$AudioCodecType;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_37

    .line 6789
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v2

    sget-object v6, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->InCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-ne v2, v6, :cond_37

    .line 6790
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 6791
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getParams()Lcom/sec/internal/ims/volte2/data/CallParams;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/volte2/data/CallParams;->getAudioCodec()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 6792
    invoke-virtual {v3}, Lcom/sec/ims/volte2/data/CallProfile;->getHDIcon()I

    move-result v3

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 6790
    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6793
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->forceNotifyCurrentCodec()V

    .line 6796
    :cond_37
    if-eqz v1, :cond_38

    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v2

    sget-object v3, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->InCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-ne v2, v3, :cond_38

    .line 6797
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->forceNotifyCurrentCodec()V

    .line 6798
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string v3, "notified audiorxtrackid"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6800
    :cond_38
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v2

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isVideoCall(I)Z

    move-result v2

    if-eqz v2, :cond_3a

    .line 6801
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getCallType()I

    move-result v2

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isVideoCall(I)Z

    move-result v2

    if-nez v2, :cond_3a

    .line 6802
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v2, v9}, Lcom/sec/ims/volte2/data/CallProfile;->setDowngradedVideoCall(Z)V

    .line 6803
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v2, v9}, Lcom/sec/ims/volte2/data/CallProfile;->setDowngradedAtEstablish(Z)V

    .line 6804
    invoke-virtual {p0, v8}, Lcom/sec/internal/ims/volte2/ImsCallSession;->setUserCameraOff(Z)V

    .line 6805
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/Mno;->isChn()Z

    move-result v2

    if-nez v2, :cond_39

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v3, :cond_3a

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getRemoteVideoCapa()Z

    move-result v2

    if-nez v2, :cond_3a

    :cond_39
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 6806
    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->isMOCall()Z

    move-result v2

    if-eqz v2, :cond_3a

    .line 6807
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->notifyCallDowngraded()V

    .line 6811
    :cond_3a
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    if-eqz v2, :cond_3b

    .line 6812
    invoke-virtual {v2}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->isSoftphoneEnabled()Z

    move-result v2

    if-eqz v2, :cond_3b

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 6814
    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v2

    const/16 v3, 0xd

    if-ne v2, v3, :cond_3b

    .line 6817
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ATT Softphone : not change FROM  callType = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 6819
    invoke-virtual {v4}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "TO  calltype ="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 6820
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getCallType()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 6817
    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_10

    .line 6822
    :cond_3b
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getCallType()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/sec/ims/volte2/data/CallProfile;->setCallType(I)V

    .line 6823
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getCallType()I

    move-result v2

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isRttCall(I)Z

    move-result v2

    if-eqz v2, :cond_3c

    .line 6824
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getMediaProfile()Lcom/sec/ims/volte2/data/MediaProfile;

    move-result-object v2

    invoke-virtual {v2, v9}, Lcom/sec/ims/volte2/data/MediaProfile;->setRttMode(I)V

    goto :goto_10

    .line 6826
    :cond_3c
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getMediaProfile()Lcom/sec/ims/volte2/data/MediaProfile;

    move-result-object v2

    invoke-virtual {v2, v8}, Lcom/sec/ims/volte2/data/MediaProfile;->setRttMode(I)V

    .line 6830
    :goto_10
    iget v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMdecType:I

    if-ne v2, v9, :cond_3d

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getCmcDeviceId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3d

    .line 6831
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getCmcDeviceId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/sec/ims/volte2/data/CallProfile;->setCmcDeviceId(Ljava/lang/String;)V

    .line 6834
    :cond_3d
    iget v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMdecType:I

    if-ne v2, v5, :cond_3e

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getCmcCallTime()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3e

    .line 6835
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getCmcCallTime()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/sec/ims/volte2/data/CallProfile;->setCmcCallTime(Ljava/lang/String;)V

    .line 6838
    :cond_3e
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getRemoteVideoCapa()Z

    move-result v3

    invoke-virtual {v2, v3}, Lcom/sec/ims/volte2/data/CallProfile;->setRemoteVideoCapa(Z)V

    .line 6839
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getParams()Lcom/sec/internal/ims/volte2/data/CallParams;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/data/CallParams;->getLocalVideoRTPPort()I

    move-result v2

    iput v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mLocalVideoRtpPort:I

    .line 6840
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getParams()Lcom/sec/internal/ims/volte2/data/CallParams;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/data/CallParams;->getLocalVideoRTCPPort()I

    move-result v2

    iput v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mLocalVideoRtcpPort:I

    .line 6841
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getParams()Lcom/sec/internal/ims/volte2/data/CallParams;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/data/CallParams;->getRemoteVideoRTPPort()I

    move-result v2

    iput v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRemoteVideoRtpPort:I

    .line 6842
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getParams()Lcom/sec/internal/ims/volte2/data/CallParams;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/data/CallParams;->getRemoteVideoRTCPPort()I

    move-result v2

    iput v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRemoteVideoRtcpPort:I

    .line 6843
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v3, 0x29

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getParams()Lcom/sec/internal/ims/volte2/data/CallParams;

    move-result-object v4

    .line 6844
    invoke-virtual {v4}, Lcom/sec/internal/ims/volte2/data/CallParams;->getIndicationFlag()I

    move-result v4

    .line 6843
    invoke-virtual {v2, v3, v4}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(II)V

    .line 6846
    goto :goto_11

    .line 6779
    .end local v0    # "prevCodec":Ljava/lang/String;
    .end local v1    # "bNeedtoNotifyAudioRxId":Z
    :pswitch_e
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v1, 0x1f

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(I)V

    .line 6780
    goto :goto_11

    .line 6774
    :pswitch_f
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getParams()Lcom/sec/internal/ims/volte2/data/CallParams;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->updateCallProfile(Lcom/sec/internal/ims/volte2/data/CallParams;)V

    .line 6775
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v1, 0x21

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(I)V

    .line 6776
    goto :goto_11

    .line 6759
    :pswitch_10
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getParams()Lcom/sec/internal/ims/volte2/data/CallParams;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->updateCallProfile(Lcom/sec/internal/ims/volte2/data/CallParams;)V

    .line 6761
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isChn()Z

    move-result v0

    if-nez v0, :cond_3f

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->DTAC:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_41

    .line 6763
    :cond_3f
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getParams()Lcom/sec/internal/ims/volte2/data/CallParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/data/CallParams;->getVideoCrbtType()I

    move-result v0

    .line 6764
    .local v0, "videoCrbtType":I
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6765
    if-nez v0, :cond_40

    .line 6766
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v1, v8}, Lcom/sec/ims/volte2/data/CallProfile;->setVideoCRBT(Z)V

    .line 6768
    :cond_40
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v3}, Lcom/sec/ims/volte2/data/CallProfile;->isVideoCRBT()Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6770
    .end local v0    # "videoCrbtType":I
    :cond_41
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v1, 0x22

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(I)V

    .line 6771
    nop

    .line 7199
    :cond_42
    :goto_11
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onReceiveSIPMSG(Ljava/lang/String;Z)V
    .locals 10
    .param p1, "sipMessage"    # Ljava/lang/String;
    .param p2, "isRequest"    # Z

    .line 402
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 404
    :cond_0
    const-string v0, "\r\n"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 405
    .local v0, "lines":[Ljava/lang/String;
    array-length v1, v0

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-le v1, v2, :cond_3

    aget-object v1, v0, v3

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0xb

    if-le v1, v2, :cond_3

    .line 406
    aget-object v1, v0, v3

    const-string v2, "SIP"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    aget-object v1, v0, v3

    const/16 v2, 0x8

    const/16 v4, 0xa

    invoke-virtual {v1, v2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_1
    aget-object v1, v0, v3

    const/4 v2, 0x2

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 407
    .local v1, "frontChar":Ljava/lang/String;
    :goto_0
    if-eqz p2, :cond_2

    .line 408
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mSIPFlowInfo:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v4, "s"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mSIPFlowInfo:Ljava/lang/String;

    goto :goto_1

    .line 410
    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mSIPFlowInfo:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v4, "r"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mSIPFlowInfo:Ljava/lang/String;

    .line 412
    .end local v1    # "frontChar":Ljava/lang/String;
    :goto_1
    goto :goto_2

    .line 413
    :cond_3
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string v2, "onReceiveSIPMSG : No front Char"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 416
    :goto_2
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mSIPRemoteInfo:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_b

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v1}, Lcom/sec/ims/volte2/data/CallProfile;->isMOCall()Z

    move-result v1

    if-eqz v1, :cond_b

    .line 417
    const-string v1, ""

    .line 418
    .local v1, "tmpUA":Ljava/lang/String;
    aget-object v2, v0, v3

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_4

    const-string v2, ""

    goto :goto_3

    :cond_4
    aget-object v2, v0, v3

    .line 419
    .local v2, "uaCheck":Ljava/lang/String;
    :goto_3
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 420
    .local v4, "sb":Ljava/lang/StringBuilder;
    const-string v5, ""

    .line 421
    .local v5, "sipIdCheck":Ljava/lang/String;
    array-length v6, v0

    :goto_4
    if-ge v3, v6, :cond_9

    aget-object v7, v0, v3

    .line 422
    .local v7, "line":Ljava/lang/String;
    invoke-virtual {v7}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v8

    const-string v9, "cseq"

    invoke-virtual {v8, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_5

    .line 423
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, " ["

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "]"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_5

    .line 424
    :cond_5
    invoke-virtual {v7}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v8

    const-string/jumbo v9, "user-agent"

    invoke-virtual {v8, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_6

    .line 425
    move-object v1, v7

    goto :goto_5

    .line 426
    :cond_6
    invoke-virtual {v7}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v8

    const-string v9, "call-id"

    invoke-virtual {v8, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_8

    .line 427
    iget-object v8, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mLocalSIPId:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_7

    .line 428
    iput-object v7, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mLocalSIPId:Ljava/lang/String;

    .line 430
    :cond_7
    move-object v5, v7

    .line 421
    .end local v7    # "line":Ljava/lang/String;
    :cond_8
    :goto_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    .line 434
    :cond_9
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 436
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mLocalSIPId:Ljava/lang/String;

    invoke-virtual {v5, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_b

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    const-string v6, "invite"

    invoke-virtual {v3, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_b

    .line 437
    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    const-string v6, "180"

    invoke-virtual {v3, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_a

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    const-string v6, "200"

    invoke-virtual {v3, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_b

    .line 438
    :cond_a
    iput-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mSIPRemoteInfo:Ljava/lang/String;

    .line 441
    .end local v1    # "tmpUA":Ljava/lang/String;
    .end local v2    # "uaCheck":Ljava/lang/String;
    .end local v4    # "sb":Ljava/lang/StringBuilder;
    .end local v5    # "sipIdCheck":Ljava/lang/String;
    :cond_b
    return-void
.end method

.method public onSwitchCamera()V
    .locals 2

    .line 7840
    iget v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mLastUsedCamera:I

    iput v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPrevUsedCamera:I

    .line 7841
    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 7842
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mLastUsedCamera:I

    goto :goto_0

    .line 7844
    :cond_0
    iput v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mLastUsedCamera:I

    .line 7846
    :goto_0
    return-void
.end method

.method public onUpdateGeolocation()V
    .locals 2

    .line 7849
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "onUpdateGeolocation: ON_LOCATION_ACQUIRING_SUCCESS"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7850
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v1, 0x1f5

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(I)V

    .line 7851
    return-void
.end method

.method protected onUssdEvent(Lcom/sec/internal/ims/volte2/data/UssdEvent;)V
    .locals 4
    .param p1, "event"    # Lcom/sec/internal/ims/volte2/data/UssdEvent;

    .line 6718
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/UssdEvent;->getSessionID()I

    move-result v0

    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v1

    if-eq v0, v1, :cond_0

    .line 6720
    return-void

    .line 6723
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/volte2/ImsCallSession$3;->$SwitchMap$com$sec$internal$ims$volte2$data$UssdEvent$USSD_STATE:[I

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/UssdEvent;->getState()Lcom/sec/internal/ims/volte2/data/UssdEvent$USSD_STATE;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/data/UssdEvent$USSD_STATE;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    goto :goto_0

    .line 6738
    :cond_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/UssdEvent;->getErrorCode()Lcom/sec/ims/util/SipError;

    move-result-object v0

    .line 6739
    .local v0, "error":Lcom/sec/ims/util/SipError;
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/4 v2, 0x4

    const/4 v3, -0x1

    invoke-virtual {v1, v2, v3, v3, v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 6740
    goto :goto_0

    .line 6730
    .end local v0    # "error":Lcom/sec/ims/util/SipError;
    :cond_2
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 6731
    .local v0, "bundle":Landroid/os/Bundle;
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/UssdEvent;->getStatus()I

    move-result v1

    const-string/jumbo v2, "status"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 6732
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/UssdEvent;->getDCS()I

    move-result v1

    const-string v2, "dcs"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 6733
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/UssdEvent;->getData()[B

    move-result-object v1

    const-string v2, "data"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    .line 6734
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v2, 0x5e

    invoke-virtual {v1, v2, v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(ILjava/lang/Object;)V

    .line 6735
    goto :goto_0

    .line 6725
    .end local v0    # "bundle":Landroid/os/Bundle;
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v1, 0x5d

    .line 6726
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/UssdEvent;->getErrorCode()Lcom/sec/ims/util/SipError;

    move-result-object v2

    .line 6725
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(ILjava/lang/Object;)V

    .line 6727
    nop

    .line 6745
    :goto_0
    return-void
.end method

.method public pullEstablished()V
    .locals 2

    .line 6276
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "pullEstablished"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6277
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallProfile()Lcom/sec/ims/volte2/data/CallProfile;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/sec/ims/volte2/data/CallProfile;->setPullCall(Z)V

    .line 6278
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v1, 0x258

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(I)V

    .line 6279
    return-void
.end method

.method public pulling(Ljava/lang/String;Lcom/sec/ims/Dialog;)I
    .locals 6
    .param p1, "msisdn"    # Ljava/lang/String;
    .param p2, "targetDialog"    # Lcom/sec/ims/Dialog;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6308
    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    .line 6313
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {p2}, Lcom/sec/ims/Dialog;->getRemoteNumber()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/ims/volte2/data/CallProfile;->setDialingNumber(Ljava/lang/String;)V

    .line 6314
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/sec/ims/volte2/data/CallProfile;->setConferenceCall(I)V

    .line 6316
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 6317
    .local v0, "bundle":Landroid/os/Bundle;
    const-string v1, "msisdn"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 6318
    const-string/jumbo v1, "targetDialog"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 6320
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 6321
    .local v1, "tfItem":Landroid/content/ContentValues;
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    const-string v3, "MDTC"

    const/4 v4, 0x1

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->isSoftphoneEnabled()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 6322
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v5, "pulling for Softphone"

    invoke-static {v2, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6323
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 6324
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "MDSF"

    invoke-virtual {v1, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_0

    .line 6326
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v5, "pulling for mdService MEP"

    invoke-static {v2, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6327
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 6328
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "MDMP"

    invoke-virtual {v1, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 6331
    :goto_0
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string/jumbo v3, "overwrite_mode"

    invoke-virtual {v1, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 6332
    iget v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mContext:Landroid/content/Context;

    const-string v4, "DRPT"

    invoke-static {v2, v3, v4, v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->storeLogToAgent(ILandroid/content/Context;Ljava/lang/String;Landroid/content/ContentValues;)V

    .line 6334
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v3, 0xc

    invoke-virtual {v2, v3, v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(ILjava/lang/Object;)V

    .line 6335
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallId()I

    move-result v2

    return v2

    .line 6309
    .end local v0    # "bundle":Landroid/os/Bundle;
    .end local v1    # "tfItem":Landroid/content/ContentValues;
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "transfer(): target is NULL"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 6310
    new-instance v0, Landroid/os/RemoteException;

    const-string v1, "Cannot transfer call: target is empty"

    invoke-direct {v0, v1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public pushCall(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "msisdn"    # Ljava/lang/String;
    .param p2, "deviceId"    # Ljava/lang/String;

    .line 6266
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "transfer: msisdn="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " deviceId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 6267
    invoke-static {p2}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 6266
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6269
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v2, 0x1

    aput-object p2, v1, v2

    const/16 v2, 0x3b

    invoke-virtual {v0, v2, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(ILjava/lang/Object;)V

    .line 6272
    return-void
.end method

.method public recording(ILjava/lang/String;)V
    .locals 0
    .param p1, "cmd"    # I
    .param p2, "path"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6251
    return-void
.end method

.method public registerSessionEventListener(Lcom/sec/ims/volte2/IImsCallSessionEventListener;)V
    .locals 3
    .param p1, "listener"    # Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6062
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "registerListener"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6063
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    .line 6065
    iget-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mNeedToLateEndedNotify:Z

    if-eqz v0, :cond_2

    .line 6067
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->getState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v0

    .line 6069
    .local v0, "callState":Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;
    sget-object v1, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->EndingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-eq v0, v1, :cond_0

    sget-object v1, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->EndedCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-ne v0, v1, :cond_1

    .line 6070
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string v2, "notify the ended call for a late registered session."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 6071
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getErrorCode()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnEnded(I)V
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    .line 6074
    .end local v0    # "callState":Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;
    :cond_1
    goto :goto_0

    .line 6073
    :catch_0
    move-exception v0

    .line 6076
    :cond_2
    :goto_0
    return-void
.end method

.method public reinvite()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6244
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v1, 0x1f6

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(I)V

    .line 6245
    return-void
.end method

.method public reject(I)V
    .locals 2
    .param p1, "reason"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6184
    const/4 v0, 0x2

    iput v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mEndType:I

    .line 6185
    iput p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mEndReason:I

    .line 6186
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v1, 0x17

    invoke-virtual {v0, v1, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(II)V

    .line 6187
    return-void
.end method

.method public rejectECTRequest()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6393
    const/4 v0, -0x1

    return v0
.end method

.method public removeGroupParticipant(Ljava/lang/String;)V
    .locals 2
    .param p1, "participant"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6365
    new-instance v0, Landroid/os/RemoteException;

    const-string v1, "Invalid IMS session."

    invoke-direct {v0, v1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public removeParticipants(I)V
    .locals 2
    .param p1, "participantId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6355
    new-instance v0, Landroid/os/RemoteException;

    const-string v1, "Invalid IMS session."

    invoke-direct {v0, v1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public replaceSessionEventListener(Lcom/sec/internal/ims/volte2/ImsCallSession;)V
    .locals 4
    .param p1, "origSession"    # Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 6086
    iget-object v0, p1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 6088
    .local v0, "length":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 6089
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    iget-object v3, p1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v3, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v3

    check-cast v3, Lcom/sec/ims/volte2/IImsCallSessionEventListener;

    invoke-virtual {v2, v3}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    .line 6088
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 6092
    .end local v1    # "i":I
    :cond_0
    iget-object v1, p1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 6093
    return-void
.end method

.method public resume()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6219
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v1, 0x47

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(I)V

    .line 6220
    return-void
.end method

.method public resumeVideo()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6403
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v1, 0x51

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(I)V

    .line 6404
    return-void
.end method

.method public sendDtmf(IILandroid/os/Message;)V
    .locals 3
    .param p1, "code"    # I
    .param p2, "duration"    # I
    .param p3, "result"    # Landroid/os/Message;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6450
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 6451
    .local v0, "dtmfData":Landroid/os/Bundle;
    const-string v1, "code"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 6452
    const-string v1, "mode"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 6453
    const-string/jumbo v1, "operation"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 6454
    const-string/jumbo v1, "result"

    invoke-virtual {v0, v1, p3}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 6455
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v2, 0x38

    invoke-virtual {v1, v2, v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(ILjava/lang/Object;)V

    .line 6456
    return-void
.end method

.method public sendText(Ljava/lang/String;I)V
    .locals 3
    .param p1, "text"    # Ljava/lang/String;
    .param p2, "len"    # I

    .line 6460
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 6461
    .local v0, "bundle":Landroid/os/Bundle;
    const-string v1, "len"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 6462
    const-string/jumbo v1, "text"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 6463
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v2, 0x40

    invoke-virtual {v1, v2, v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(ILjava/lang/Object;)V

    .line 6464
    return-void
.end method

.method public setCallId(I)V
    .locals 0
    .param p1, "callId"    # I

    .line 5990
    iput p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallId:I

    .line 5991
    return-void
.end method

.method public setDedicatedBearerState(II)V
    .locals 3
    .param p1, "qci"    # I
    .param p2, "state"    # I

    .line 319
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "qci:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", state:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 320
    const/4 v0, 0x1

    const/4 v1, 0x3

    if-eq p1, v0, :cond_7

    const/4 v2, 0x2

    if-eq p1, v2, :cond_4

    if-eq p1, v1, :cond_4

    const/4 v2, 0x7

    if-eq p1, v2, :cond_3

    const/16 v2, 0x8

    if-eq p1, v2, :cond_3

    const/16 v2, 0x9

    if-eq p1, v2, :cond_3

    const/16 v2, 0x63

    if-eq p1, v2, :cond_0

    goto :goto_1

    .line 346
    :cond_0
    iget v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRttBearerState:I

    if-ne v2, v1, :cond_1

    if-ne p2, v0, :cond_1

    .line 348
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->stopRttDedicatedBearerTimer()V

    goto :goto_0

    .line 349
    :cond_1
    iget v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRttBearerState:I

    if-ne v2, v0, :cond_2

    if-ne p2, v1, :cond_2

    .line 351
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->onDedicatedBearerLost(I)V

    .line 353
    :cond_2
    :goto_0
    iput p2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRttBearerState:I

    .line 354
    goto :goto_1

    .line 343
    :cond_3
    iput p2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVideoNGbrBearerState:I

    .line 344
    goto :goto_1

    .line 331
    :cond_4
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->CTC:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v2, :cond_5

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->CU:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v2, :cond_5

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->CTCMO:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v2, :cond_6

    :cond_5
    iget v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVideoBearerState:I

    if-eq v0, v1, :cond_6

    if-ne p2, v1, :cond_6

    .line 335
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->onDedicatedBearerLost(I)V

    .line 337
    :cond_6
    iput p2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVideoBearerState:I

    .line 338
    goto :goto_1

    .line 322
    :cond_7
    iget v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVoiceBearerState:I

    if-eq v0, v1, :cond_8

    if-ne p2, v1, :cond_8

    .line 324
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->onDedicatedBearerLost(I)V

    .line 326
    :cond_8
    iput p2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVoiceBearerState:I

    .line 327
    nop

    .line 358
    :goto_1
    return-void
.end method

.method public setEpdgState(Z)V
    .locals 2
    .param p1, "connected"    # Z

    .line 6288
    if-eqz p1, :cond_0

    .line 6289
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    const/16 v1, 0x12

    invoke-virtual {v0, v1}, Lcom/sec/ims/volte2/data/CallProfile;->setRadioTech(I)V

    goto :goto_0

    .line 6291
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    const/16 v1, 0xe

    invoke-virtual {v0, v1}, Lcom/sec/ims/volte2/data/CallProfile;->setRadioTech(I)V

    .line 6293
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v1, 0x190

    invoke-virtual {v0, v1, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(II)V

    .line 6294
    return-void
.end method

.method public setEpdgStateNoNotify(Z)V
    .locals 3
    .param p1, "connected"    # Z

    .line 6298
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setEpdgStateNoNotify: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6299
    if-eqz p1, :cond_0

    .line 6300
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    const/16 v1, 0x12

    invoke-virtual {v0, v1}, Lcom/sec/ims/volte2/data/CallProfile;->setRadioTech(I)V

    goto :goto_0

    .line 6302
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    const/16 v1, 0xe

    invoke-virtual {v0, v1}, Lcom/sec/ims/volte2/data/CallProfile;->setRadioTech(I)V

    .line 6304
    :goto_0
    return-void
.end method

.method public setHoldBeforeTransfer(Z)V
    .locals 0
    .param p1, "value"    # Z

    .line 6056
    iput-boolean p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mHoldBeforeTransfer:Z

    .line 6057
    return-void
.end method

.method public setMdecType(I)V
    .locals 0
    .param p1, "mdecType"    # I

    .line 6010
    iput p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMdecType:I

    .line 6011
    return-void
.end method

.method public setMute(Z)V
    .locals 0
    .param p1, "muted"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6240
    return-void
.end method

.method public setPendingCall(Z)V
    .locals 0
    .param p1, "isPending"    # Z

    .line 5952
    iput-boolean p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mIsPendingCall:Z

    .line 5953
    return-void
.end method

.method protected setPhoneId(Lcom/sec/ims/ImsRegistration;)I
    .locals 1
    .param p1, "registration"    # Lcom/sec/ims/ImsRegistration;

    .line 8178
    if-eqz p1, :cond_0

    .line 8179
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    goto :goto_0

    .line 8181
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    invoke-interface {v0}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getDefaultPhoneId()I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    .line 8183
    :goto_0
    iget v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    return v0
.end method

.method public setPreAlerting()V
    .locals 1

    .line 394
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPreAlerting:Z

    .line 395
    return-void
.end method

.method public setPreviewResolution(II)V
    .locals 3
    .param p1, "width"    # I
    .param p2, "height"    # I

    .line 7787
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setPreviewResolution width : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " height : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7788
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMediaController:Lcom/sec/internal/ims/volte2/util/IImsMediaController;

    invoke-interface {v0, p1, p2}, Lcom/sec/internal/ims/volte2/util/IImsMediaController;->setPreviewResolution(II)V

    .line 7789
    return-void
.end method

.method public setSessionId(I)V
    .locals 3
    .param p1, "sessionId"    # I

    .line 5999
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    .line 6000
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Session ID : ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6001
    iput p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mSessionId:I

    .line 6002
    return-void
.end method

.method public setStartCameraState(Z)V
    .locals 0
    .param p1, "isStartCameraSuccess"    # Z

    .line 7836
    iput-boolean p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mIsStartCameraSuccess:Z

    .line 7837
    return-void
.end method

.method public setTtyMode(I)V
    .locals 6
    .param p1, "ttyMode"    # I

    .line 6489
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setTtyMode: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6491
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/16 v3, 0x9

    if-eq v0, v3, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 6492
    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v0

    const/16 v4, 0xb

    if-eq v0, v4, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 6493
    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v0

    const/16 v4, 0xa

    if-eq v0, v4, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 6494
    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v0

    const/16 v4, 0xe

    if-eq v0, v4, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 6495
    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v0

    const/16 v4, 0xf

    if-ne v0, v4, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v2

    .line 6496
    .local v0, "curTty":Z
    :goto_1
    sget v4, Lcom/sec/ims/extensions/Extensions$TelecomManager;->TTY_MODE_OFF:I

    if-eq p1, v4, :cond_2

    sget v4, Lcom/sec/ims/extensions/Extensions$TelecomManager;->RTT_MODE:I

    if-eq p1, v4, :cond_2

    move v1, v2

    .line 6499
    .local v1, "desTty":Z
    :cond_2
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "setTtyMode: curTty "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, " desTty "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6509
    if-nez v0, :cond_3

    if-eqz v1, :cond_3

    .line 6510
    new-instance v2, Lcom/sec/ims/volte2/data/CallProfile;

    invoke-direct {v2}, Lcom/sec/ims/volte2/data/CallProfile;-><init>()V

    .line 6511
    .local v2, "profile":Lcom/sec/ims/volte2/data/CallProfile;
    invoke-virtual {v2, v3}, Lcom/sec/ims/volte2/data/CallProfile;->setCallType(I)V

    .line 6512
    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getMediaProfile()Lcom/sec/ims/volte2/data/MediaProfile;

    move-result-object v3

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 6513
    invoke-virtual {v4}, Lcom/sec/ims/volte2/data/CallProfile;->getMediaProfile()Lcom/sec/ims/volte2/data/MediaProfile;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/ims/volte2/data/MediaProfile;->getVideoQuality()I

    move-result v4

    .line 6512
    invoke-virtual {v3, v4}, Lcom/sec/ims/volte2/data/MediaProfile;->setVideoQuality(I)V

    .line 6515
    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    .line 6516
    .local v3, "bundle":Landroid/os/Bundle;
    const-string/jumbo v4, "profile"

    invoke-virtual {v3, v4, v2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 6518
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v5, 0x34

    invoke-virtual {v4, v5, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(ILjava/lang/Object;)V

    .line 6520
    .end local v2    # "profile":Lcom/sec/ims/volte2/data/CallProfile;
    .end local v3    # "bundle":Landroid/os/Bundle;
    :cond_3
    return-void
.end method

.method public setUserCameraOff(Z)V
    .locals 3
    .param p1, "value"    # Z

    .line 6051
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setUserCameraOff : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6052
    iput-boolean p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mUserCameraOff:Z

    .line 6053
    return-void
.end method

.method public declared-synchronized setUsingCamera(Z)V
    .locals 0
    .param p1, "use"    # Z

    monitor-enter p0

    .line 6047
    :try_start_0
    iput-boolean p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mIsUsingCamera:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 6048
    monitor-exit p0

    return-void

    .line 6046
    .end local p0    # "this":Lcom/sec/internal/ims/volte2/ImsCallSession;
    .end local p1    # "use":Z
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public start(Ljava/lang/String;Lcom/sec/ims/volte2/data/CallProfile;)I
    .locals 9
    .param p1, "target"    # Ljava/lang/String;
    .param p2, "profile"    # Lcom/sec/ims/volte2/data/CallProfile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6097
    sget-object v0, Lcom/sec/internal/ims/util/IMSLog$LAZER_TYPE;->CALL:Lcom/sec/internal/ims/util/IMSLog$LAZER_TYPE;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " - START OUTGOING"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->lazer(Lcom/sec/internal/ims/util/IMSLog$LAZER_TYPE;Ljava/lang/String;)V

    .line 6098
    if-eqz p1, :cond_9

    .line 6104
    const/4 v0, 0x0

    .line 6105
    .local v0, "deviceId":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v1}, Lcom/sec/ims/volte2/data/CallProfile;->isSamsungMdmnCall()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 6106
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v1}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/settings/ImsProfile;->getMdecType()I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_0

    .line 6107
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v1, p1}, Lcom/sec/ims/volte2/data/CallProfile;->setLetteringText(Ljava/lang/String;)V

    .line 6108
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v1}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/settings/ImsProfile;->getPriDeviceIdWithURN()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 6110
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v1}, Lcom/sec/ims/volte2/data/CallProfile;->getDialingDevice()Ljava/lang/String;

    move-result-object v0

    .line 6112
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v1}, Lcom/sec/ims/ImsRegistration;->getImpi()Ljava/lang/String;

    move-result-object p1

    .line 6113
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v1, p1}, Lcom/sec/ims/volte2/data/CallProfile;->setDialingNumber(Ljava/lang/String;)V

    .line 6114
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "start(): this is MDMN call / target="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " / Lettering="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 6115
    invoke-virtual {v3}, Lcom/sec/ims/volte2/data/CallProfile;->getLetteringText()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 6114
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6120
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    const-string v3, "*67*"

    const-string v4, "*67"

    const-string v5, "*82"

    const/4 v6, 0x3

    if-ne v1, v2, :cond_3

    .line 6121
    invoke-virtual {p1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {p1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 6122
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v1, v4}, Lcom/sec/ims/volte2/data/CallProfile;->setCLI(Ljava/lang/String;)V

    .line 6123
    invoke-virtual {p1, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 6124
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Start(): *67 Call : cli=*67 target="

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 6125
    :cond_2
    invoke-virtual {p1, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 6126
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v1, v5}, Lcom/sec/ims/volte2/data/CallProfile;->setCLI(Ljava/lang/String;)V

    .line 6127
    invoke-virtual {p1, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 6128
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Start(): *82 Call : cli=*82 target="

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6132
    :cond_3
    :goto_1
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v1}, Lcom/sec/ims/volte2/data/CallProfile;->getDialingNumber()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 6133
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v1, p1}, Lcom/sec/ims/volte2/data/CallProfile;->setDialingNumber(Ljava/lang/String;)V

    .line 6136
    :cond_4
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v1}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v1

    invoke-static {v1}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isE911Call(I)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 6137
    iget v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-static {v1}, Lcom/sec/internal/ims/config/ImsUtil;->isSimMobilityActivated(I)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 6138
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget v7, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-virtual {v1}, Lcom/sec/ims/volte2/data/CallProfile;->getDialingNumber()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v2, v7, v8}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->updateEccUrn(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/ims/volte2/data/CallProfile;->setUrn(Ljava/lang/String;)V

    .line 6139
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "UpdateECCUrn : "

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v7}, Lcom/sec/ims/volte2/data/CallProfile;->getUrn()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6149
    :cond_5
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    if-eqz v1, :cond_8

    .line 6150
    invoke-virtual {v1}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/settings/ImsProfile;->isSoftphoneEnabled()Z

    move-result v1

    if-eqz v1, :cond_8

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 6152
    invoke-virtual {v1}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v1

    const/16 v2, 0xd

    if-ne v1, v2, :cond_8

    .line 6155
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    const-string v7, "*31#"

    invoke-virtual {v1, v7}, Lcom/sec/ims/volte2/data/CallProfile;->setCLI(Ljava/lang/String;)V

    .line 6157
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-le v1, v6, :cond_7

    invoke-virtual {p1, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_6

    .line 6158
    invoke-virtual {p1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_7

    invoke-virtual {p1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 6159
    :cond_6
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string v3, "Remove CLI code for Softphone E911 call"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6160
    invoke-virtual {p1, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 6161
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v1, p1}, Lcom/sec/ims/volte2/data/CallProfile;->setDialingNumber(Ljava/lang/String;)V

    .line 6164
    :cond_7
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(I)V

    goto :goto_2

    .line 6166
    :cond_8
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v2, 0xb

    .line 6167
    invoke-virtual {v1, v2, v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    .line 6166
    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(Landroid/os/Message;)V

    .line 6170
    :goto_2
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallId()I

    move-result v1

    return v1

    .line 6099
    .end local v0    # "deviceId":Ljava/lang/String;
    :cond_9
    sget-object v0, Lcom/sec/internal/ims/util/IMSLog$LAZER_TYPE;->CALL:Lcom/sec/internal/ims/util/IMSLog$LAZER_TYPE;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " - OUTGOING FAIL by target is empty"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->lazer(Lcom/sec/internal/ims/util/IMSLog$LAZER_TYPE;Ljava/lang/String;)V

    .line 6100
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start(): target is NULL"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 6101
    new-instance v0, Landroid/os/RemoteException;

    const-string v1, "Cannot make call: target URI is null"

    invoke-direct {v0, v1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public startCamera(I)V
    .locals 5
    .param p1, "cameraId"    # I

    .line 7792
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->DOCOMO:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    iget-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mUserCameraOff:Z

    if-eqz v0, :cond_1

    .line 7793
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Camera is Off by user"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7794
    return-void

    .line 7797
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "startCamera "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7799
    iget v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mLastUsedCamera:I

    iput v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPrevUsedCamera:I

    .line 7800
    if-ltz p1, :cond_3

    const/4 v0, 0x2

    if-ne p1, v0, :cond_2

    goto :goto_0

    .line 7806
    :cond_2
    iput p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mLastUsedCamera:I

    goto :goto_1

    .line 7801
    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMediaController:Lcom/sec/internal/ims/volte2/util/IImsMediaController;

    invoke-interface {v0}, Lcom/sec/internal/ims/volte2/util/IImsMediaController;->getDefaultCameraId()I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mLastUsedCamera:I

    .line 7802
    iget v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mLastUsedCamera:I

    if-gez v0, :cond_4

    .line 7803
    const/4 v0, 0x1

    iput v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mLastUsedCamera:I

    .line 7808
    :cond_4
    :goto_1
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mLastUsedCamera "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mLastUsedCamera:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7810
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 7812
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getNetwork(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v0

    .line 7813
    .local v0, "ne":Lcom/sec/internal/ims/net/NetworkEvent;
    const/16 v1, 0x90

    const/16 v2, 0xb0

    if-eqz v0, :cond_5

    iget v3, v0, Lcom/sec/internal/ims/net/NetworkEvent;->network:I

    const/16 v4, 0xd

    if-ne v3, v4, :cond_6

    :cond_5
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 7814
    invoke-virtual {v3}, Lcom/sec/ims/volte2/data/CallProfile;->getMediaProfile()Lcom/sec/ims/volte2/data/MediaProfile;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/volte2/data/MediaProfile;->getWidth()I

    move-result v3

    if-ne v3, v2, :cond_7

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 7815
    invoke-virtual {v3}, Lcom/sec/ims/volte2/data/CallProfile;->getMediaProfile()Lcom/sec/ims/volte2/data/MediaProfile;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/volte2/data/MediaProfile;->getHeight()I

    move-result v3

    if-ne v3, v1, :cond_7

    .line 7816
    :cond_6
    invoke-virtual {p0, v2, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->setPreviewResolution(II)V

    .line 7819
    .end local v0    # "ne":Lcom/sec/internal/ims/net/NetworkEvent;
    :cond_7
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMediaController:Lcom/sec/internal/ims/volte2/util/IImsMediaController;

    iget v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mSessionId:I

    iget v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mLastUsedCamera:I

    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/volte2/util/IImsMediaController;->startCamera(II)V

    .line 7820
    return-void
.end method

.method public startCameraForProvider(I)V
    .locals 4
    .param p1, "cameraId"    # I

    .line 6408
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mIsCameraStartByAPP:Z

    if-nez v0, :cond_2

    .line 6409
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->isTPhoneRelaxMode()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->IncomingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-eq v0, v1, :cond_1

    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->ReadyToCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-ne v0, v1, :cond_2

    .line 6410
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string v1, "do not trigger startCamera"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6411
    return-void

    .line 6414
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->DOCOMO:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_5

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v0

    if-nez v0, :cond_5

    iget-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mIsCameraStartByAPP:Z

    const/4 v1, -0x1

    if-eqz v0, :cond_3

    if-eq p1, v1, :cond_3

    goto :goto_1

    .line 6422
    :cond_3
    if-ne p1, v1, :cond_4

    .line 6423
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "startCamera called with dummy type"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6424
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->startLastUsedCamera()V

    goto :goto_4

    .line 6422
    :cond_4
    :goto_0
    goto :goto_4

    .line 6415
    :cond_5
    :goto_1
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "startCamera called for DCM or KOR"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6416
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallProfile()Lcom/sec/ims/volte2/data/CallProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v0

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isVideoCall(I)Z

    move-result v0

    .line 6417
    .local v0, "isVideoCall":Z
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->ModifyingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    const/4 v3, 0x0

    if-eq v1, v2, :cond_7

    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->ModifyRequested:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-ne v1, v2, :cond_6

    goto :goto_2

    :cond_6
    move v1, v3

    goto :goto_3

    :cond_7
    :goto_2
    const/4 v1, 0x1

    .line 6418
    .local v1, "isModifyOngoing":Z
    :goto_3
    if-nez v0, :cond_8

    if-nez v0, :cond_4

    if-eqz v1, :cond_4

    .line 6419
    :cond_8
    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->setUserCameraOff(Z)V

    .line 6420
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->startCamera(I)V

    goto :goto_0

    .line 6426
    .end local v0    # "isVideoCall":Z
    .end local v1    # "isModifyOngoing":Z
    :goto_4
    return-void
.end method

.method public startConference([Ljava/lang/String;Lcom/sec/ims/volte2/data/CallProfile;)V
    .locals 2
    .param p1, "participants"    # [Ljava/lang/String;
    .param p2, "profile"    # Lcom/sec/ims/volte2/data/CallProfile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6345
    new-instance v0, Landroid/os/RemoteException;

    const-string v1, "Invalid IMS session."

    invoke-direct {v0, v1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public startDtmf(I)V
    .locals 3
    .param p1, "code"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6468
    iput p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mDtmfCode:I

    .line 6470
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 6471
    .local v0, "dtmfData":Landroid/os/Bundle;
    const-string v1, "code"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 6472
    const/4 v1, 0x1

    const-string v2, "mode"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 6473
    const-string/jumbo v2, "operation"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 6474
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v2, 0x38

    invoke-virtual {v1, v2, v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(ILjava/lang/Object;)V

    .line 6475
    return-void
.end method

.method protected startDummyDnsTimer()V
    .locals 5

    .line 7644
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->stopDummyDnsTimer()V

    .line 7645
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "startDummyDnsTimer"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7646
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    .line 7647
    const/16 v1, 0x131

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mDummyDnsTimeoutMessage:Landroid/os/Message;

    .line 7648
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mAm:Lcom/sec/internal/ims/util/PreciseAlarmManager;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mDummyDnsTimeoutMessage:Landroid/os/Message;

    const-wide/16 v3, 0x1f40

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/sec/internal/ims/util/PreciseAlarmManager;->sendMessageDelayed(Ljava/lang/String;Landroid/os/Message;J)V

    .line 7649
    return-void
.end method

.method public startECT(ILjava/lang/String;)I
    .locals 1
    .param p1, "type"    # I
    .param p2, "targetUri"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6381
    const/4 v0, -0x1

    return v0
.end method

.method public startIncoming()V
    .locals 2

    .line 6174
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v1, 0x15

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(I)V

    .line 6175
    return-void
.end method

.method public startLastUsedCamera()V
    .locals 2

    .line 7823
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "startLastUsedCamera"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7824
    iget v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mLastUsedCamera:I

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->startCamera(I)V

    .line 7825
    return-void
.end method

.method protected startNetworkStatsOnPorts()V
    .locals 5

    .line 7740
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "startNetworkStatsOnPorts"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7741
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mNetworkStatsOnPortHandler:Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;

    if-eqz v0, :cond_0

    .line 7742
    iget v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mLocalVideoRtpPort:I

    iget v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRemoteVideoRtpPort:I

    iget v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mLocalVideoRtcpPort:I

    iget v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRemoteVideoRtcpPort:I

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->setVideoPort(IIII)V

    .line 7743
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mNetworkStatsOnPortHandler:Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->sendMessage(Landroid/os/Message;)Z

    .line 7745
    :cond_0
    return-void
.end method

.method protected startPoorVideoTimer(J)V
    .locals 3
    .param p1, "millis"    # J

    .line 7722
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "startPoorVideoTimer: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7723
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->stopPoorVideoTimer()V

    .line 7724
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    .line 7725
    const/16 v1, 0xcd

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPoorVideoTimeoutMessage:Landroid/os/Message;

    .line 7726
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mAm:Lcom/sec/internal/ims/util/PreciseAlarmManager;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPoorVideoTimeoutMessage:Landroid/os/Message;

    invoke-virtual {v0, v1, v2, p1, p2}, Lcom/sec/internal/ims/util/PreciseAlarmManager;->sendMessageDelayed(Ljava/lang/String;Landroid/os/Message;J)V

    .line 7727
    return-void
.end method

.method protected startReinviteTimer(J)V
    .locals 3
    .param p1, "millis"    # J

    .line 7662
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "startReinviteTimer: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7663
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->stopReinviteTimer()V

    .line 7664
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    .line 7665
    const/16 v1, 0x12e

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mReinviteTimeoutMessage:Landroid/os/Message;

    .line 7666
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mAm:Lcom/sec/internal/ims/util/PreciseAlarmManager;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mReinviteTimeoutMessage:Landroid/os/Message;

    invoke-virtual {v0, v1, v2, p1, p2}, Lcom/sec/internal/ims/util/PreciseAlarmManager;->sendMessageDelayed(Ljava/lang/String;Landroid/os/Message;J)V

    .line 7667
    return-void
.end method

.method protected startRetriggerTimer(J)V
    .locals 3
    .param p1, "millis"    # J

    .line 7605
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "startRetriggerTimer: millis "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7606
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->stopRetriggerTimer()V

    .line 7608
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    .line 7609
    const/16 v1, 0xca

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRetriggerTimeoutMessage:Landroid/os/Message;

    .line 7610
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mAm:Lcom/sec/internal/ims/util/PreciseAlarmManager;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRetriggerTimeoutMessage:Landroid/os/Message;

    invoke-virtual {v0, v1, v2, p1, p2}, Lcom/sec/internal/ims/util/PreciseAlarmManager;->sendMessageDelayed(Ljava/lang/String;Landroid/os/Message;J)V

    .line 7611
    return-void
.end method

.method protected startRingTimer(J)V
    .locals 3
    .param p1, "millis"    # J

    .line 7624
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "startRingTimer: millis "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7625
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->stopRingTimer()V

    .line 7626
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-lez v0, :cond_0

    .line 7627
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v1, 0xcc

    .line 7628
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRingTimeoutMessage:Landroid/os/Message;

    .line 7629
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mAm:Lcom/sec/internal/ims/util/PreciseAlarmManager;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRingTimeoutMessage:Landroid/os/Message;

    invoke-virtual {v0, v1, v2, p1, p2}, Lcom/sec/internal/ims/util/PreciseAlarmManager;->sendMessageDelayed(Ljava/lang/String;Landroid/os/Message;J)V

    .line 7631
    :cond_0
    return-void
.end method

.method protected startRttDedicatedBearerTimer(J)V
    .locals 3
    .param p1, "millis"    # J

    .line 7670
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-gtz v0, :cond_0

    .line 7671
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "startRttDedicatedBearerTimer: Not start RttDedicatedBearerTimer : millis = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7672
    return-void

    .line 7673
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_1

    .line 7674
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "startRttDedicatedBearerTimer: Not start RttDedicatedBearerTimer for ATT"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7675
    return-void

    .line 7678
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 7679
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v0}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getUsePrecondition()I

    move-result v0

    if-nez v0, :cond_2

    .line 7680
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "startRttDedicatedBearerTimer: Not start RttDedicatedBearerTimer"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7681
    return-void

    .line 7685
    :cond_2
    iget v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRttBearerState:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_3

    .line 7686
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string v1, "RTT Dedicated Bearer opened"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7687
    return-void

    .line 7689
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRttDedicatedBearerTimeoutMessage:Landroid/os/Message;

    if-eqz v0, :cond_4

    .line 7690
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string v1, "RTT Dedicated Bearer Timer already has been started"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7691
    return-void

    .line 7694
    :cond_4
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "startRttDedicatedBearerTimer: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7695
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->stopRttDedicatedBearerTimer()V

    .line 7696
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v1, 0xd1

    .line 7697
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRttDedicatedBearerTimeoutMessage:Landroid/os/Message;

    .line 7698
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mAm:Lcom/sec/internal/ims/util/PreciseAlarmManager;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRttDedicatedBearerTimeoutMessage:Landroid/os/Message;

    invoke-virtual {v0, v1, v2, p1, p2}, Lcom/sec/internal/ims/util/PreciseAlarmManager;->sendMessageDelayed(Ljava/lang/String;Landroid/os/Message;J)V

    .line 7699
    return-void
.end method

.method public stopCamera()V
    .locals 2

    .line 7828
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "stopCamera"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7830
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMediaController:Lcom/sec/internal/ims/volte2/util/IImsMediaController;

    iget v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mSessionId:I

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/volte2/util/IImsMediaController;->stopCamera(I)V

    .line 7831
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mIsUsingCamera:Z

    .line 7833
    return-void
.end method

.method public stopCameraForProvider(Z)V
    .locals 4
    .param p1, "isDummyCam"    # Z

    .line 6430
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->DOCOMO:Lcom/sec/internal/ims/util/Mno;

    const/4 v2, 0x1

    if-eq v0, v1, :cond_2

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 6440
    :cond_0
    if-eqz p1, :cond_1

    .line 6441
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->setUserCameraOff(Z)V

    .line 6442
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getUsingCamera()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 6443
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->stopCamera()V

    goto :goto_4

    .line 6440
    :cond_1
    :goto_0
    goto :goto_4

    .line 6431
    :cond_2
    :goto_1
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "stopCamera called for DCM or KOR"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6432
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallProfile()Lcom/sec/ims/volte2/data/CallProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v0

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isVideoCall(I)Z

    move-result v0

    .line 6433
    .local v0, "isVideoCall":Z
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v1

    sget-object v3, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->ModifyingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-eq v1, v3, :cond_4

    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v1

    sget-object v3, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->ModifyRequested:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-ne v1, v3, :cond_3

    goto :goto_2

    :cond_3
    const/4 v1, 0x0

    goto :goto_3

    :cond_4
    :goto_2
    move v1, v2

    .line 6434
    .local v1, "isModifyOngoing":Z
    :goto_3
    if-nez v0, :cond_5

    if-nez v0, :cond_1

    if-eqz v1, :cond_1

    .line 6435
    :cond_5
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->setUserCameraOff(Z)V

    .line 6436
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getUsingCamera()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 6437
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->stopCamera()V

    goto :goto_0

    .line 6446
    .end local v0    # "isVideoCall":Z
    .end local v1    # "isModifyOngoing":Z
    :cond_6
    :goto_4
    return-void
.end method

.method public stopDtmf()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6479
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 6480
    .local v0, "dtmfData":Landroid/os/Bundle;
    iget v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mDtmfCode:I

    const-string v2, "code"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 6481
    const-string v1, "mode"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 6482
    const-string/jumbo v1, "operation"

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 6483
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v2, 0x38

    invoke-virtual {v1, v2, v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(ILjava/lang/Object;)V

    .line 6485
    const/4 v1, 0x0

    iput v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mDtmfCode:I

    .line 6486
    return-void
.end method

.method protected stopDummyDnsTimer()V
    .locals 2

    .line 7652
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mDummyDnsTimeoutMessage:Landroid/os/Message;

    if-nez v0, :cond_0

    .line 7653
    return-void

    .line 7655
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "stopDummyDnsTimer"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7657
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mAm:Lcom/sec/internal/ims/util/PreciseAlarmManager;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mDummyDnsTimeoutMessage:Landroid/os/Message;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/PreciseAlarmManager;->removeMessage(Landroid/os/Message;)V

    .line 7658
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mDummyDnsTimeoutMessage:Landroid/os/Message;

    .line 7659
    return-void
.end method

.method protected stopNetworkStatsOnPorts()V
    .locals 2

    .line 7748
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "stopNetworkStatsOnPorts"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7749
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mNetworkStatsOnPortHandler:Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;

    if-eqz v0, :cond_0

    .line 7750
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->sendMessage(Landroid/os/Message;)Z

    .line 7752
    :cond_0
    return-void
.end method

.method protected stopPoorVideoTimer()V
    .locals 2

    .line 7730
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPoorVideoTimeoutMessage:Landroid/os/Message;

    if-nez v0, :cond_0

    .line 7731
    return-void

    .line 7733
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "stopPoorVidoeTimer"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7735
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mAm:Lcom/sec/internal/ims/util/PreciseAlarmManager;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPoorVideoTimeoutMessage:Landroid/os/Message;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/PreciseAlarmManager;->removeMessage(Landroid/os/Message;)V

    .line 7736
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPoorVideoTimeoutMessage:Landroid/os/Message;

    .line 7737
    return-void
.end method

.method protected stopReinviteTimer()V
    .locals 2

    .line 7712
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mReinviteTimeoutMessage:Landroid/os/Message;

    if-nez v0, :cond_0

    .line 7713
    return-void

    .line 7715
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "stopReinviteTimer"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7717
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mAm:Lcom/sec/internal/ims/util/PreciseAlarmManager;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mReinviteTimeoutMessage:Landroid/os/Message;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/PreciseAlarmManager;->removeMessage(Landroid/os/Message;)V

    .line 7718
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mReinviteTimeoutMessage:Landroid/os/Message;

    .line 7719
    return-void
.end method

.method protected stopRetriggerTimer()V
    .locals 2

    .line 7614
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRetriggerTimeoutMessage:Landroid/os/Message;

    if-nez v0, :cond_0

    .line 7615
    return-void

    .line 7617
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "stopRetriggerTimer"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7619
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mAm:Lcom/sec/internal/ims/util/PreciseAlarmManager;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRetriggerTimeoutMessage:Landroid/os/Message;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/PreciseAlarmManager;->removeMessage(Landroid/os/Message;)V

    .line 7620
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRetriggerTimeoutMessage:Landroid/os/Message;

    .line 7621
    return-void
.end method

.method protected stopRingTimer()V
    .locals 2

    .line 7634
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRingTimeoutMessage:Landroid/os/Message;

    if-nez v0, :cond_0

    .line 7635
    return-void

    .line 7637
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "stopRingTimer"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7639
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mAm:Lcom/sec/internal/ims/util/PreciseAlarmManager;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRingTimeoutMessage:Landroid/os/Message;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/PreciseAlarmManager;->removeMessage(Landroid/os/Message;)V

    .line 7640
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRingTimeoutMessage:Landroid/os/Message;

    .line 7641
    return-void
.end method

.method protected stopRttDedicatedBearerTimer()V
    .locals 2

    .line 7702
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRttDedicatedBearerTimeoutMessage:Landroid/os/Message;

    if-nez v0, :cond_0

    .line 7703
    return-void

    .line 7705
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "stopRttDedicatedBearerTimer: "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7707
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mAm:Lcom/sec/internal/ims/util/PreciseAlarmManager;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRttDedicatedBearerTimeoutMessage:Landroid/os/Message;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/PreciseAlarmManager;->removeMessage(Landroid/os/Message;)V

    .line 7708
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRttDedicatedBearerTimeoutMessage:Landroid/os/Message;

    .line 7709
    return-void
.end method

.method public terminate(I)V
    .locals 1
    .param p1, "reason"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6191
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->terminate(IZ)V

    .line 6192
    return-void
.end method

.method public terminate(IZ)V
    .locals 3
    .param p1, "reason"    # I
    .param p2, "localRelease"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6195
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->isEpdgCall()Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x8

    if-ne p1, v0, :cond_0

    .line 6196
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string v1, "SRVCC Completed. But already switched to epdg, don\'t terminate call"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6197
    return-void

    .line 6200
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Local Release ? "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6201
    const/4 v0, 0x1

    if-eqz p2, :cond_1

    const/4 v1, 0x3

    goto :goto_0

    .line 6202
    :cond_1
    move v1, v0

    :goto_0
    iput v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mEndType:I

    .line 6203
    iput p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mEndReason:I

    .line 6205
    const/16 v1, 0x16

    if-ne p1, v1, :cond_2

    .line 6206
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v1, 0x132

    iget v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mEndType:I

    invoke-virtual {v0, v1, p1, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(III)V

    goto :goto_1

    .line 6208
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mEndType:I

    invoke-virtual {v1, v0, p1, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(III)V

    .line 6210
    :goto_1
    return-void
.end method

.method public transfer(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "msisdn"    # Ljava/lang/String;
    .param p2, "deviceId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6255
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mSessionId:I

    invoke-interface {v0, v1, p1, p2}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->transfer(ILjava/lang/String;Ljava/lang/String;)V

    .line 6256
    return-void
.end method

.method public unregisterSessionEventListener(Lcom/sec/ims/volte2/IImsCallSessionEventListener;)V
    .locals 2
    .param p1, "listener"    # Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6081
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string v1, "deregisterListener"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6082
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    .line 6083
    return-void
.end method

.method public update(Lcom/sec/ims/volte2/data/CallProfile;ILjava/lang/String;)V
    .locals 3
    .param p1, "profile"    # Lcom/sec/ims/volte2/data/CallProfile;
    .param p2, "cause"    # I
    .param p3, "reasonText"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6224
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 6225
    .local v0, "bundle":Landroid/os/Bundle;
    const-string/jumbo v1, "profile"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 6226
    const-string v1, "cause"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 6227
    const-string/jumbo v1, "reasonText"

    invoke-virtual {v0, v1, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 6229
    if-nez p1, :cond_0

    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->isSrvccAvailable()Z

    move-result v1

    if-nez v1, :cond_0

    .line 6230
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string v2, "SRVCC isn\'t available"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6231
    return-void

    .line 6233
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v2, 0x34

    invoke-virtual {v1, v2, v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(ILjava/lang/Object;)V

    .line 6234
    return-void
.end method

.method public updateCallProfile(Lcom/sec/internal/ims/volte2/data/CallParams;)V
    .locals 6
    .param p1, "param"    # Lcom/sec/internal/ims/volte2/data/CallParams;

    .line 6563
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updateCallProfile: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6565
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getPLettering()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 6566
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getPLettering()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/ims/volte2/data/CallProfile;->setLetteringText(Ljava/lang/String;)V

    .line 6569
    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getttyType()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 6570
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getttyType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/ims/volte2/data/CallProfile;->setTTYType(Ljava/lang/String;)V

    .line 6573
    :cond_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getHistoryInfo()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 6574
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getHistoryInfo()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/ims/volte2/data/CallProfile;->setHistoryInfo(Ljava/lang/String;)V

    .line 6577
    :cond_2
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getAlertInfo()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 6578
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getAlertInfo()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/ims/volte2/data/CallProfile;->setAlertInfo(Ljava/lang/String;)V

    .line 6581
    :cond_3
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getPhotoRing()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 6582
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getPhotoRing()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/ims/volte2/data/CallProfile;->setPhotoRing(Ljava/lang/String;)V

    .line 6585
    :cond_4
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getNumberPlus()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 6586
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getNumberPlus()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/ims/volte2/data/CallProfile;->setNumberPlus(Ljava/lang/String;)V

    .line 6589
    :cond_5
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getModifyHeader()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 6590
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getModifyHeader()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/ims/volte2/data/CallProfile;->setModifyHeader(Ljava/lang/String;)V

    .line 6593
    :cond_6
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getConferenceSupported()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 6594
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getConferenceSupported()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/ims/volte2/data/CallProfile;->setConferenceSupported(Ljava/lang/String;)V

    .line 6597
    :cond_7
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getIsFocus()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_8

    .line 6598
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getIsFocus()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/ims/volte2/data/CallProfile;->setIsFocus(Ljava/lang/String;)V

    .line 6601
    :cond_8
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getisHDIcon()I

    move-result v0

    if-lez v0, :cond_9

    .line 6602
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getisHDIcon()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/ims/volte2/data/CallProfile;->setHDIcon(I)V

    .line 6605
    :cond_9
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getRetryAfter()I

    move-result v0

    if-lez v0, :cond_a

    .line 6606
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getRetryAfter()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/ims/volte2/data/CallProfile;->setRetryAfterTime(I)V

    .line 6609
    :cond_a
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getAudioRxTrackId()I

    move-result v0

    if-lez v0, :cond_b

    .line 6610
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getAudioRxTrackId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/ims/volte2/data/CallProfile;->setAudioRxTrackId(I)V

    .line 6613
    :cond_b
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getFeatureCaps()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_c

    .line 6614
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getFeatureCaps()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/ims/volte2/data/CallProfile;->setFeatureCaps(Ljava/lang/String;)V

    .line 6617
    :cond_c
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getAudioEarlyMediaDir()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/ims/volte2/data/CallProfile;->setAudioEarlyMediaDir(I)V

    .line 6619
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getAudioCodec()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_15

    .line 6620
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getAudioCodec()Ljava/lang/String;

    move-result-object v0

    .line 6621
    .local v0, "codec":Ljava/lang/String;
    const/4 v1, 0x0

    .line 6622
    .local v1, "codecType":Lcom/sec/ims/volte2/data/VolteConstants$AudioCodecType;
    if-nez v0, :cond_d

    .line 6623
    sget-object v1, Lcom/sec/ims/volte2/data/VolteConstants$AudioCodecType;->AUDIO_CODEC_NONE:Lcom/sec/ims/volte2/data/VolteConstants$AudioCodecType;

    goto :goto_0

    .line 6624
    :cond_d
    const-string v2, "AMR-WB"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_e

    .line 6625
    sget-object v1, Lcom/sec/ims/volte2/data/VolteConstants$AudioCodecType;->AUDIO_CODEC_AMRWB:Lcom/sec/ims/volte2/data/VolteConstants$AudioCodecType;

    goto :goto_0

    .line 6626
    :cond_e
    const-string v2, "AMR-NB"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f

    .line 6627
    sget-object v1, Lcom/sec/ims/volte2/data/VolteConstants$AudioCodecType;->AUDIO_CODEC_AMRNB:Lcom/sec/ims/volte2/data/VolteConstants$AudioCodecType;

    goto :goto_0

    .line 6628
    :cond_f
    const-string v2, "EVS-FB"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_10

    .line 6629
    sget-object v1, Lcom/sec/ims/volte2/data/VolteConstants$AudioCodecType;->AUDIO_CODEC_EVSFB:Lcom/sec/ims/volte2/data/VolteConstants$AudioCodecType;

    goto :goto_0

    .line 6630
    :cond_10
    const-string v2, "EVS-SWB"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_11

    .line 6631
    sget-object v1, Lcom/sec/ims/volte2/data/VolteConstants$AudioCodecType;->AUDIO_CODEC_EVSSWB:Lcom/sec/ims/volte2/data/VolteConstants$AudioCodecType;

    goto :goto_0

    .line 6632
    :cond_11
    const-string v2, "EVS-WB"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_12

    .line 6633
    sget-object v1, Lcom/sec/ims/volte2/data/VolteConstants$AudioCodecType;->AUDIO_CODEC_EVSWB:Lcom/sec/ims/volte2/data/VolteConstants$AudioCodecType;

    goto :goto_0

    .line 6634
    :cond_12
    const-string v2, "EVS-NB"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_13

    .line 6635
    sget-object v1, Lcom/sec/ims/volte2/data/VolteConstants$AudioCodecType;->AUDIO_CODEC_EVSNB:Lcom/sec/ims/volte2/data/VolteConstants$AudioCodecType;

    goto :goto_0

    .line 6636
    :cond_13
    const-string v2, "EVS"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14

    .line 6637
    sget-object v1, Lcom/sec/ims/volte2/data/VolteConstants$AudioCodecType;->AUDIO_CODEC_EVS:Lcom/sec/ims/volte2/data/VolteConstants$AudioCodecType;

    goto :goto_0

    .line 6639
    :cond_14
    sget-object v1, Lcom/sec/ims/volte2/data/VolteConstants$AudioCodecType;->AUDIO_CODEC_NONE:Lcom/sec/ims/volte2/data/VolteConstants$AudioCodecType;

    .line 6641
    :goto_0
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getMediaProfile()Lcom/sec/ims/volte2/data/MediaProfile;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/sec/ims/volte2/data/MediaProfile;->setAudioCodec(Lcom/sec/ims/volte2/data/VolteConstants$AudioCodecType;)V

    .line 6644
    .end local v0    # "codec":Ljava/lang/String;
    .end local v1    # "codecType":Lcom/sec/ims/volte2/data/VolteConstants$AudioCodecType;
    :cond_15
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getMediaProfile()Lcom/sec/ims/volte2/data/MediaProfile;

    move-result-object v0

    if-eqz v0, :cond_17

    .line 6645
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getMediaProfile()Lcom/sec/ims/volte2/data/MediaProfile;

    move-result-object v0

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getVideoOrientation()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/ims/volte2/data/MediaProfile;->setVideoOrientation(I)V

    .line 6647
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getMediaProfile()Lcom/sec/ims/volte2/data/MediaProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/MediaProfile;->getVideoSize()Ljava/lang/String;

    move-result-object v0

    .line 6648
    .local v0, "oldVideoSize":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v1}, Lcom/sec/ims/volte2/data/CallProfile;->getMediaProfile()Lcom/sec/ims/volte2/data/MediaProfile;

    move-result-object v1

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getVideoWidth()I

    move-result v2

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getVideoHeight()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lcom/sec/ims/volte2/data/MediaProfile;->setVideoSize(II)V

    .line 6649
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v1}, Lcom/sec/ims/volte2/data/CallProfile;->getMediaProfile()Lcom/sec/ims/volte2/data/MediaProfile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/volte2/data/MediaProfile;->getVideoSize()Ljava/lang/String;

    move-result-object v1

    .line 6651
    .local v1, "newVideoSize":Ljava/lang/String;
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_17

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_17

    .line 6652
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getVideoCrbtType()I

    move-result v2

    if-nez v2, :cond_17

    .line 6653
    const-string v2, "LAND"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_16

    const-string v2, "QCIF"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_16

    .line 6654
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMediaController:Lcom/sec/internal/ims/volte2/util/IImsMediaController;

    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v3

    .line 6655
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getVideoHeight()I

    move-result v4

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getVideoWidth()I

    move-result v5

    .line 6654
    invoke-interface {v2, v3, v4, v5}, Lcom/sec/internal/ims/volte2/util/IImsMediaController;->changeCameraCapabilities(III)V

    goto :goto_1

    .line 6657
    :cond_16
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMediaController:Lcom/sec/internal/ims/volte2/util/IImsMediaController;

    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v3

    .line 6658
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getVideoWidth()I

    move-result v4

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getVideoHeight()I

    move-result v5

    .line 6657
    invoke-interface {v2, v3, v4, v5}, Lcom/sec/internal/ims/volte2/util/IImsMediaController;->changeCameraCapabilities(III)V

    .line 6663
    .end local v0    # "oldVideoSize":Ljava/lang/String;
    .end local v1    # "newVideoSize":Ljava/lang/String;
    :cond_17
    :goto_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getSipCallId()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_18

    .line 6664
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getSipCallId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/ims/volte2/data/CallProfile;->setSipCallId(Ljava/lang/String;)V

    .line 6672
    :cond_18
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getSipInviteMsg()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_19

    .line 6673
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getSipInviteMsg()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/ims/volte2/data/CallProfile;->setSipInviteMsg(Ljava/lang/String;)V

    .line 6676
    :cond_19
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getTerminatingId()Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    if-eqz v0, :cond_1b

    .line 6677
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getTerminatingId()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/ims/volte2/data/CallProfile;->setOriginatingUri(Lcom/sec/ims/util/ImsUri;)V

    .line 6678
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getTerminatingId()Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/util/UriUtil;->getMsisdnNumber(Lcom/sec/ims/util/ImsUri;)Ljava/lang/String;

    move-result-object v0

    .line 6679
    .local v0, "msisdn":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    if-nez v0, :cond_1a

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getTerminatingId()Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_2

    .line 6680
    :cond_1a
    move-object v2, v0

    .line 6679
    :goto_2
    invoke-virtual {v1, v2}, Lcom/sec/ims/volte2/data/CallProfile;->setLineMsisdn(Ljava/lang/String;)V

    .line 6683
    .end local v0    # "msisdn":Ljava/lang/String;
    :cond_1b
    invoke-static {}, Lcom/sec/internal/ims/util/os/ImsCscFeature;->getInstance()Lcom/sec/internal/ims/util/os/ImsCscFeature;

    move-result-object v0

    iget v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    const-string v2, "CscFeature_IMS_ConfigMdmnType"

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/os/ImsCscFeature;->getString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 6684
    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    .line 6685
    const-string v1, "Jansky"

    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v1

    .line 6684
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 6686
    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getLineMsisdn()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 6687
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Setting linemsisdn with native line"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6689
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v0}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getJanskyAccountManager()Lcom/sec/internal/ims/imsservice/JanskyAccountManager;

    move-result-object v0

    .line 6690
    .local v0, "jam":Lcom/sec/internal/ims/imsservice/JanskyAccountManager;
    if-eqz v0, :cond_1c

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->getNativeLine()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    goto :goto_3

    :cond_1c
    const/4 v1, 0x0

    .line 6692
    .local v1, "nativeLine":Lcom/sec/ims/util/ImsUri;
    :goto_3
    if-eqz v1, :cond_1d

    .line 6693
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/sec/ims/volte2/data/CallProfile;->setLineMsisdn(Ljava/lang/String;)V

    .line 6694
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->sendJanskyLoginReport()V

    .line 6698
    .end local v0    # "jam":Lcom/sec/internal/ims/imsservice/JanskyAccountManager;
    .end local v1    # "nativeLine":Lcom/sec/ims/util/ImsUri;
    :cond_1d
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getVerstat()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_20

    .line 6699
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallParams;->getVerstat()Ljava/lang/String;

    move-result-object v0

    const-string v1, "[<>:;@]"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 6700
    .local v0, "params":[Ljava/lang/String;
    const-string v1, ""

    .line 6701
    .local v1, "verstat":Ljava/lang/String;
    array-length v2, v0

    const/4 v3, 0x0

    :goto_4
    if-ge v3, v2, :cond_1f

    aget-object v4, v0, v3

    .line 6702
    .local v4, "p":Ljava/lang/String;
    const-string/jumbo v5, "verstat"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1e

    .line 6703
    const-string v2, "="

    invoke-virtual {v4, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v4, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 6704
    goto :goto_5

    .line 6701
    .end local v4    # "p":Ljava/lang/String;
    :cond_1e
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    .line 6707
    :cond_1f
    :goto_5
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "verstat "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6709
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v2, v1}, Lcom/sec/ims/volte2/data/CallProfile;->setVerstat(Ljava/lang/String;)V

    .line 6711
    .end local v0    # "params":[Ljava/lang/String;
    .end local v1    # "verstat":Ljava/lang/String;
    :cond_20
    return-void
.end method
