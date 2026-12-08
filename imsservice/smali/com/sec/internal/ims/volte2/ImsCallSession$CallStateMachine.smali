.class public Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
.super Lcom/sec/internal/ims/util/StateMachine;
.source "ImsCallSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/volte2/ImsCallSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "CallStateMachine"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$EndingCall;,
        Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingVideo;,
        Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$VideoHeld;,
        Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HoldingVideo;,
        Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;,
        Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyingCall;,
        Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;,
        Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;,
        Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HoldingCall;,
        Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$InCall;,
        Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;,
        Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;,
        Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;,
        Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;
    }
.end annotation


# static fields
.field public static final ACCEPT:I = 0x16

.field public static final ADD_PARTICIPANT:I = 0x35

.field public static final CANCEL_TRANSFER:I = 0x3c

.field public static final CHECK_VIDEO_DBR:I = 0x19

.field public static final DELAYED_CAMSTART:I = 0x18

.field public static final EMERGENCY_INVITE:I = 0xe

.field public static final EXTENDS_CONFERENCE:I = 0x49

.field public static final FORCE_NOTIFY_CURRENT_CODEC:I = 0x64

.field public static final HANDLE_DTMF:I = 0x38

.field public static final HOLD:I = 0x33

.field public static final HOLD_VIDEO:I = 0x50

.field public static final INCOMING:I = 0x15

.field public static final INFO:I = 0x65

.field public static final LOCATION_ACQUIRING:I = 0xd

.field public static final MERGE:I = 0x48

.field public static final NOTIFY_ERROR:I = 0x1a

.field public static final ON_100_TRYING_TIMEOUT:I = 0xd0

.field public static final ON_BUSY:I = 0x2a

.field public static final ON_CALLING:I = 0x21

.field public static final ON_CAMERA_START_FAILED:I = 0xcf

.field public static final ON_CMC_DTMF_EVENT:I = 0x56

.field public static final ON_DEDICATED_BEARER_LOST:I = 0x1388

.field public static final ON_DUMMY_DNS_TIMER_EXPIRED:I = 0x131

.field public static final ON_E911_INVITE_TILL_180_TIMER_FAIL:I = 0x133

.field public static final ON_EARLYMEDIA:I = 0x20

.field public static final ON_ENDED:I = 0x3

.field public static final ON_EPDG_CONNECTION_CHANGED:I = 0x190

.field public static final ON_EPDN_SETUP_FAIL:I = 0x132

.field public static final ON_ERROR:I = 0x4

.field public static final ON_ESTABLISHED:I = 0x29

.field public static final ON_EXTEND_TO_CONFERENCE:I = 0x4a

.field public static final ON_FORCE_ESTABLISHED:I = 0x258

.field public static final ON_FORWARDED:I = 0x24

.field public static final ON_HELD_BOTH:I = 0x3f

.field public static final ON_HELD_LOCAL:I = 0x3d

.field public static final ON_HELD_REMOTE:I = 0x3e

.field public static final ON_LOCATION_ACQUIRING_SUCCESS:I = 0x1f5

.field public static final ON_LOCATION_ACQUIRING_TIMEOUT:I = 0x1f4

.field public static final ON_LTE_911_FAIL:I = 0x12f

.field public static final ON_LTE_911_FAIL_AFTER_DELAY:I = 0x130

.field public static final ON_MODIFIED:I = 0x5b

.field public static final ON_NEXT_PCSCF_CHANGED:I = 0x192

.field public static final ON_OUTGOING_CALL_REG_TIMEOUT:I = 0xd3

.field public static final ON_POOR_VIDEO_TIMER_EXPIRED:I = 0xcd

.field public static final ON_RECORD_EVENT:I = 0x2bc

.field public static final ON_REFER_STATUS:I = 0x4b

.field public static final ON_REINVITE_TIMER_EXPIRED:I = 0x12e

.field public static final ON_RESUME_CALL_RETRY_TIMEOUT:I = 0xca

.field public static final ON_RINGINGBACK:I = 0x22

.field public static final ON_RING_TIMEOUT:I = 0xcc

.field public static final ON_RRC_RELEASED:I = 0x191

.field public static final ON_RTT_DEDICATED_BEARER_LOST:I = 0xd2

.field public static final ON_RTT_DEDICATED_BEARER_TIMER_EXPIRED:I = 0xd1

.field public static final ON_SESSIONPROGRESS:I = 0x23

.field public static final ON_SESSIONPROGRESS_TIMEOUT:I = 0xcb

.field public static final ON_SWITCH_REQUEST:I = 0x37

.field public static final ON_TIMER_VZW_EXPIRED:I = 0x12d

.field public static final ON_TRYING:I = 0x1f

.field public static final ON_USSD_INDICATION:I = 0x5e

.field public static final ON_USSD_RESPONSE:I = 0x5d

.field public static final ON_VIDEO_HELD:I = 0x52

.field public static final ON_VIDEO_HOLD_FAILED:I = 0x54

.field public static final ON_VIDEO_RESUMED:I = 0x53

.field public static final ON_VIDEO_RESUME_FAILED:I = 0x55

.field public static final ON_VIDEO_RTP_RTCP_TIMEOUT:I = 0xce

.field public static final PULLING:I = 0xc

.field public static final REJECT:I = 0x17

.field public static final REMOVE_PARTICIPANT:I = 0x36

.field public static final RESUME:I = 0x47

.field public static final RESUME_VIDEO:I = 0x51

.field public static final RE_INVITE:I = 0x1f6

.field public static final SEND_TEXT:I = 0x40

.field public static final START:I = 0xb

.field public static final TERMINATE:I = 0x1

.field public static final TERMINATED:I = 0x2

.field public static final TRANSFER_REQUEST:I = 0x3b

.field public static final UPDATE:I = 0x34


# instance fields
.field callType:I

.field errorCode:I

.field errorMessage:Ljava/lang/String;

.field isDeferedVideoResume:Z

.field isLocationAcquiringTriggered:Z

.field isRequestTtyFull:Z

.field lazerErrorCode:I

.field lazerErrorMessage:Ljava/lang/String;

.field protected mAlertingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;

.field protected mEndingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$EndingCall;

.field protected mHeldCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;

.field protected mHoldingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HoldingCall;

.field protected mHoldingVideo:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HoldingVideo;

.field protected mInCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$InCall;

.field protected mIncomingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;

.field protected mModifyRequested:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;

.field protected mModifyingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyingCall;

.field protected mOutgoingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;

.field protected mPrevState:Lcom/sec/internal/ims/util/State;

.field protected mReadyToCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;

.field mRequestLocation:Z

.field protected mResumingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;

.field protected mResumingVideo:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingVideo;

.field protected mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

.field mTryingReceived:Z

.field protected mVideoHeld:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$VideoHeld;

.field quit:Z

.field sipError:Lcom/sec/ims/util/SipError;

.field sipReason:Lcom/sec/internal/ims/util/SipReason;

.field srvccStarted:Z

.field final synthetic this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;


# direct methods
.method protected constructor <init>(Lcom/sec/internal/ims/volte2/ImsCallSession;Ljava/lang/String;Landroid/os/Looper;)V
    .locals 3
    .param p1, "this$0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "looper"    # Landroid/os/Looper;

    .line 593
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 594
    invoke-direct {p0, p2, p3}, Lcom/sec/internal/ims/util/StateMachine;-><init>(Ljava/lang/String;Landroid/os/Looper;)V

    .line 466
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mReadyToCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;

    .line 467
    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mIncomingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;

    .line 468
    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mOutgoingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;

    .line 469
    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mAlertingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;

    .line 470
    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mInCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$InCall;

    .line 471
    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mHoldingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HoldingCall;

    .line 472
    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mHeldCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;

    .line 473
    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mResumingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;

    .line 474
    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mModifyingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyingCall;

    .line 475
    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mModifyRequested:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;

    .line 476
    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mHoldingVideo:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HoldingVideo;

    .line 477
    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mVideoHeld:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$VideoHeld;

    .line 478
    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mResumingVideo:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingVideo;

    .line 479
    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mEndingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$EndingCall;

    .line 576
    const/4 v1, 0x0

    iput v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    .line 577
    const/4 v2, -0x1

    iput v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    .line 578
    iput v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->lazerErrorCode:I

    .line 579
    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sipError:Lcom/sec/ims/util/SipError;

    .line 580
    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sipReason:Lcom/sec/internal/ims/util/SipReason;

    .line 581
    iput-boolean v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->srvccStarted:Z

    .line 582
    const-string v0, ""

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    .line 583
    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->lazerErrorMessage:Ljava/lang/String;

    .line 585
    iput-boolean v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mTryingReceived:Z

    .line 586
    iput-boolean v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->isDeferedVideoResume:Z

    .line 587
    iput-boolean v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->isLocationAcquiringTriggered:Z

    .line 588
    iput-boolean v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->isRequestTtyFull:Z

    .line 590
    iput-boolean v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->quit:Z

    .line 591
    iput-boolean v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mRequestLocation:Z

    .line 595
    iput-object p0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    .line 597
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;-><init>(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;)V

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mReadyToCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;

    .line 598
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;-><init>(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;)V

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mIncomingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;

    .line 599
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;-><init>(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;)V

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mOutgoingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;

    .line 600
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;-><init>(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;)V

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mAlertingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;

    .line 601
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$InCall;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$InCall;-><init>(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;)V

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mInCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$InCall;

    .line 602
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HoldingCall;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HoldingCall;-><init>(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;)V

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mHoldingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HoldingCall;

    .line 603
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;-><init>(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;)V

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mHeldCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;

    .line 604
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;-><init>(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;)V

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mResumingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;

    .line 605
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyingCall;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyingCall;-><init>(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;)V

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mModifyingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyingCall;

    .line 606
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;-><init>(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;)V

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mModifyRequested:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;

    .line 607
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HoldingVideo;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HoldingVideo;-><init>(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;)V

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mHoldingVideo:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HoldingVideo;

    .line 608
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$VideoHeld;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$VideoHeld;-><init>(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;)V

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mVideoHeld:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$VideoHeld;

    .line 609
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingVideo;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingVideo;-><init>(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;)V

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mResumingVideo:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingVideo;

    .line 610
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$EndingCall;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$EndingCall;-><init>(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;)V

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mEndingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$EndingCall;

    .line 611
    return-void
.end method

.method static synthetic access$1000(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$10000(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Landroid/os/Message;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$10100(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$10200(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$10300(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$10400(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$10500(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Landroid/os/Message;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$10600(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Landroid/os/Message;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$10700(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Landroid/os/Message;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$10800(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Landroid/os/Message;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$10900(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$1100(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$11000(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$11100(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Landroid/os/Message;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$11200(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Landroid/os/Message;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$11300(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Landroid/os/Message;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$11400(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Landroid/os/Message;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$11500(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Landroid/os/Message;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$11600(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Landroid/os/Message;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$11700(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$11800(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Landroid/os/Message;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$11900(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Landroid/os/Message;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$1200(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Landroid/os/Message;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$12000(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Landroid/os/Message;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$12100(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Landroid/os/Message;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$12200(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$12300(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$12400(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$12500(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$12600(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Landroid/os/Message;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$12700(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Landroid/os/Message;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$12800(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Landroid/os/Message;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$12900(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Landroid/os/Message;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$1300(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$13000(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Landroid/os/Message;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$13100(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$13400(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # I

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$13500(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    .line 462
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->quit()V

    return-void
.end method

.method static synthetic access$13600(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    .line 462
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->quit()V

    return-void
.end method

.method static synthetic access$1400(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # I

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$1500(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$2000(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # I

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$2400(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Landroid/os/Message;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$2500(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # I

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$2600(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$2700(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;I)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # I

    .line 462
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->convertEventtoString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$3000(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$3100(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$3200(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Landroid/os/Message;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$3300(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Landroid/os/Message;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$3400(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Landroid/os/Message;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$3500(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Landroid/os/Message;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$3600(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Landroid/os/Message;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$3700(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Landroid/os/Message;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$3800(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # I

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$4000(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # I

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$4100(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # I

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$4200(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$4300(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$4400(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # I

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$4500(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # I

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$4600(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # I

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$4700(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$4800(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$4900(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$5000(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$5400(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Landroid/os/Message;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$5500(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$5600(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Landroid/os/Message;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$5700(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # I

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$5800(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # I

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$5900(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # I

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$600(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;I)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # I

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->hasMessages(I)Z

    move-result v0

    return v0
.end method

.method static synthetic access$6000(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$6100(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$6200(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Landroid/os/Message;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$6300(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Landroid/os/Message;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$6400(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$700(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # I

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$7000(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$7200(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$7300(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$7500(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$7600(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$7700(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$7800(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$7900(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$8100(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$8200(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$8300(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$8400(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$8500(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$8600(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$8700(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$8800(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$8900(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$900(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$9000(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Landroid/os/Message;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$9100(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$9200(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$9300(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$9400(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$9500(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$9700(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$9800(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Landroid/os/Message;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$9900(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 462
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method private convertEventtoString(I)Ljava/lang/String;
    .locals 1
    .param p1, "event"    # I

    .line 636
    const/4 v0, 0x1

    if-eq p1, v0, :cond_7

    const/4 v0, 0x2

    if-eq p1, v0, :cond_6

    const/4 v0, 0x3

    if-eq p1, v0, :cond_5

    const/4 v0, 0x4

    if-eq p1, v0, :cond_4

    const/16 v0, 0x29

    if-eq p1, v0, :cond_3

    const/16 v0, 0x2a

    if-eq p1, v0, :cond_2

    const/16 v0, 0x5d

    if-eq p1, v0, :cond_1

    const/16 v0, 0x5e

    if-eq p1, v0, :cond_0

    packed-switch p1, :pswitch_data_0

    packed-switch p1, :pswitch_data_1

    packed-switch p1, :pswitch_data_2

    packed-switch p1, :pswitch_data_3

    packed-switch p1, :pswitch_data_4

    packed-switch p1, :pswitch_data_5

    sparse-switch p1, :sswitch_data_0

    .line 792
    const-string v0, "UNKNOWN_EVENT"

    return-object v0

    .line 788
    :sswitch_0
    const-string v0, "ON_DEDICATED_BEARER_LOST"

    return-object v0

    .line 790
    :sswitch_1
    const-string v0, "ON_RECORD_EVENT"

    return-object v0

    .line 786
    :sswitch_2
    const-string v0, "ON_FORCE_ESTABLISHED"

    return-object v0

    .line 784
    :sswitch_3
    const-string v0, "RE_INVITE"

    return-object v0

    .line 782
    :sswitch_4
    const-string v0, "ON_LOCATION_ACQUIRING_SUCCESS"

    return-object v0

    .line 780
    :sswitch_5
    const-string v0, "ON_LOCATION_ACQUIRING_TIMEOUT"

    return-object v0

    .line 778
    :sswitch_6
    const-string v0, "ON_NEXT_PCSCF_CHANGED"

    return-object v0

    .line 776
    :sswitch_7
    const-string v0, "ON_RRC_RELEASED"

    return-object v0

    .line 774
    :sswitch_8
    const-string v0, "ON_EPDG_CONNECTION_CHANGED"

    return-object v0

    .line 772
    :sswitch_9
    const-string v0, "ON_E911_INVITE_TILL_180_TIMER_FAIL"

    return-object v0

    .line 770
    :sswitch_a
    const-string v0, "ON_EPDN_SETUP_FAIL"

    return-object v0

    .line 768
    :sswitch_b
    const-string v0, "ON_DUMMY_DNS_TIMER_EXPIRED"

    return-object v0

    .line 766
    :sswitch_c
    const-string v0, "ON_LTE_911_FAIL_AFTER_DELAY"

    return-object v0

    .line 764
    :sswitch_d
    const-string v0, "ON_LTE_911_FAIL"

    return-object v0

    .line 762
    :sswitch_e
    const-string v0, "ON_REINVITE_TIMER_EXPIRED"

    return-object v0

    .line 760
    :sswitch_f
    const-string v0, "ON_TIMER_VZW_EXPIRED"

    return-object v0

    .line 758
    :sswitch_10
    const-string v0, "ON_OUTGOING_CALL_REG_TIMEOUT"

    return-object v0

    .line 756
    :sswitch_11
    const-string v0, "ON_RTT_DEDICATED_BEARER_LOST"

    return-object v0

    .line 754
    :sswitch_12
    const-string v0, "ON_RTT_DEDICATED_BEARER_TIMER_EXPIRED"

    return-object v0

    .line 752
    :sswitch_13
    const-string v0, "ON_100_TRYING_TIMEOUT"

    return-object v0

    .line 750
    :sswitch_14
    const-string v0, "ON_CAMERA_START_FAILED"

    return-object v0

    .line 748
    :sswitch_15
    const-string v0, "ON_VIDEO_RTP_RTCP_TIMEOUT"

    return-object v0

    .line 746
    :sswitch_16
    const-string v0, "ON_POOR_VIDEO_TIMER_EXPIRED"

    return-object v0

    .line 744
    :sswitch_17
    const-string v0, "ON_RING_TIMEOUT"

    return-object v0

    .line 742
    :sswitch_18
    const-string v0, "ON_SESSIONPROGRESS_TIMEOUT"

    return-object v0

    .line 740
    :sswitch_19
    const-string v0, "ON_RESUME_CALL_RETRY_TIMEOUT"

    return-object v0

    .line 738
    :sswitch_1a
    const-string v0, "INFO"

    return-object v0

    .line 736
    :sswitch_1b
    const-string v0, "FORCE_NOTIFY_CURRENT_CODEC"

    return-object v0

    .line 730
    :sswitch_1c
    const-string v0, "ON_MODIFIED"

    return-object v0

    .line 728
    :sswitch_1d
    const-string v0, "ON_CMC_DTMF_EVENT"

    return-object v0

    .line 726
    :sswitch_1e
    const-string v0, "ON_VIDEO_RESUME_FAILED"

    return-object v0

    .line 724
    :sswitch_1f
    const-string v0, "ON_VIDEO_HOLD_FAILED"

    return-object v0

    .line 722
    :sswitch_20
    const-string v0, "ON_VIDEO_RESUMED"

    return-object v0

    .line 720
    :sswitch_21
    const-string v0, "ON_VIDEO_HELD"

    return-object v0

    .line 718
    :sswitch_22
    const-string v0, "RESUME_VIDEO"

    return-object v0

    .line 716
    :sswitch_23
    const-string v0, "HOLD_VIDEO"

    return-object v0

    .line 714
    :pswitch_0
    const-string v0, "ON_REFER_STATUS"

    return-object v0

    .line 712
    :pswitch_1
    const-string v0, "ON_EXTEND_TO_CONFERENCE"

    return-object v0

    .line 710
    :pswitch_2
    const-string v0, "EXTENDS_CONFERENCE"

    return-object v0

    .line 708
    :pswitch_3
    const-string v0, "MERGE"

    return-object v0

    .line 706
    :pswitch_4
    const-string v0, "RESUME"

    return-object v0

    .line 704
    :pswitch_5
    const-string v0, "SEND_TEXT"

    return-object v0

    .line 702
    :pswitch_6
    const-string v0, "ON_HELD_BOTH"

    return-object v0

    .line 700
    :pswitch_7
    const-string v0, "ON_HELD_REMOTE"

    return-object v0

    .line 698
    :pswitch_8
    const-string v0, "ON_HELD_LOCAL"

    return-object v0

    .line 696
    :pswitch_9
    const-string v0, "CANCEL_TRANSFER"

    return-object v0

    .line 694
    :pswitch_a
    const-string v0, "TRANSFER_REQUEST"

    return-object v0

    .line 692
    :pswitch_b
    const-string v0, "HANDLE_DTMF"

    return-object v0

    .line 690
    :pswitch_c
    const-string v0, "ON_SWITCH_REQUEST"

    return-object v0

    .line 688
    :pswitch_d
    const-string v0, "REMOVE_PARTICIPANT"

    return-object v0

    .line 686
    :pswitch_e
    const-string v0, "ADD_PARTICIPANT"

    return-object v0

    .line 684
    :pswitch_f
    const-string v0, "UPDATE"

    return-object v0

    .line 682
    :pswitch_10
    const-string v0, "HOLD"

    return-object v0

    .line 676
    :pswitch_11
    const-string v0, "ON_FORWARDED"

    return-object v0

    .line 674
    :pswitch_12
    const-string v0, "ON_SESSIONPROGRESS"

    return-object v0

    .line 672
    :pswitch_13
    const-string v0, "ON_RINGINGBACK"

    return-object v0

    .line 670
    :pswitch_14
    const-string v0, "ON_CALLING"

    return-object v0

    .line 668
    :pswitch_15
    const-string v0, "ON_EARLYMEDIA"

    return-object v0

    .line 666
    :pswitch_16
    const-string v0, "ON_TRYING"

    return-object v0

    .line 664
    :pswitch_17
    const-string v0, "NOTIFY_ERROR"

    return-object v0

    .line 662
    :pswitch_18
    const-string v0, "CHECK_VIDEO_DBR"

    return-object v0

    .line 660
    :pswitch_19
    const-string v0, "DELAYED_CAMSTART"

    return-object v0

    .line 658
    :pswitch_1a
    const-string v0, "REJECT"

    return-object v0

    .line 656
    :pswitch_1b
    const-string v0, "ACCEPT"

    return-object v0

    .line 654
    :pswitch_1c
    const-string v0, "INCOMING"

    return-object v0

    .line 652
    :pswitch_1d
    const-string v0, "EMERGENCY_INVITE"

    return-object v0

    .line 650
    :pswitch_1e
    const-string v0, "LOCATION_ACQUIRING"

    return-object v0

    .line 648
    :pswitch_1f
    const-string v0, "PULLING"

    return-object v0

    .line 646
    :pswitch_20
    const-string v0, "START"

    return-object v0

    .line 734
    :cond_0
    const-string v0, "ON_USSD_INDICATION"

    return-object v0

    .line 732
    :cond_1
    const-string v0, "ON_USSD_RESPONSE"

    return-object v0

    .line 680
    :cond_2
    const-string v0, "ON_BUSY"

    return-object v0

    .line 678
    :cond_3
    const-string v0, "ON_ESTABLISHED"

    return-object v0

    .line 644
    :cond_4
    const-string v0, "ON_ERROR"

    return-object v0

    .line 642
    :cond_5
    const-string v0, "ON_ENDED"

    return-object v0

    .line 640
    :cond_6
    const-string v0, "TERMINATED"

    return-object v0

    .line 638
    :cond_7
    const-string v0, "TERMINATE"

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0xb
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x15
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x1f
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x33
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
    .end packed-switch

    :pswitch_data_4
    .packed-switch 0x3b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
    .end packed-switch

    :pswitch_data_5
    .packed-switch 0x47
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :sswitch_data_0
    .sparse-switch
        0x50 -> :sswitch_23
        0x51 -> :sswitch_22
        0x52 -> :sswitch_21
        0x53 -> :sswitch_20
        0x54 -> :sswitch_1f
        0x55 -> :sswitch_1e
        0x56 -> :sswitch_1d
        0x5b -> :sswitch_1c
        0x64 -> :sswitch_1b
        0x65 -> :sswitch_1a
        0xca -> :sswitch_19
        0xcb -> :sswitch_18
        0xcc -> :sswitch_17
        0xcd -> :sswitch_16
        0xce -> :sswitch_15
        0xcf -> :sswitch_14
        0xd0 -> :sswitch_13
        0xd1 -> :sswitch_12
        0xd2 -> :sswitch_11
        0xd3 -> :sswitch_10
        0x12d -> :sswitch_f
        0x12e -> :sswitch_e
        0x12f -> :sswitch_d
        0x130 -> :sswitch_c
        0x131 -> :sswitch_b
        0x132 -> :sswitch_a
        0x133 -> :sswitch_9
        0x190 -> :sswitch_8
        0x191 -> :sswitch_7
        0x192 -> :sswitch_6
        0x1f4 -> :sswitch_5
        0x1f5 -> :sswitch_4
        0x1f6 -> :sswitch_3
        0x258 -> :sswitch_2
        0x2bc -> :sswitch_1
        0x1388 -> :sswitch_0
    .end sparse-switch
.end method


# virtual methods
.method protected determineCamera(IZ)I
    .locals 4
    .param p1, "calltype"    # I
    .param p2, "isForSwitchRcved"    # Z

    .line 2246
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "determineCamera: calltype "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2248
    const/4 v0, -0x1

    .line 2249
    .local v0, "camera":I
    const/4 v1, 0x2

    if-eq p1, v1, :cond_5

    const/16 v2, 0x8

    if-eq p1, v2, :cond_5

    const/16 v2, 0x13

    if-ne p1, v2, :cond_0

    goto :goto_1

    .line 2253
    :cond_0
    const/4 v2, 0x6

    if-ne p1, v2, :cond_2

    .line 2255
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    .line 2256
    invoke-interface {v2, v1}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getSessionByCallType(I)Ljava/util/List;

    move-result-object v1

    .line 2257
    .local v1, "sessions":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/volte2/ImsCallSession;>;"
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    .line 2259
    const/4 v0, 0x2

    goto :goto_0

    .line 2261
    :cond_1
    const/4 v0, 0x1

    .line 2263
    .end local v1    # "sessions":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/volte2/ImsCallSession;>;"
    :goto_0
    goto :goto_2

    :cond_2
    const/4 v1, 0x3

    if-ne p1, v1, :cond_4

    .line 2264
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v2, :cond_3

    .line 2265
    const/4 v0, 0x0

    goto :goto_2

    .line 2267
    :cond_3
    const/4 v0, 0x1

    goto :goto_2

    .line 2269
    :cond_4
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-eq v1, v2, :cond_6

    if-eqz p2, :cond_6

    const/4 v1, 0x4

    if-ne p1, v1, :cond_6

    .line 2274
    const/4 v0, 0x1

    goto :goto_2

    .line 2252
    :cond_5
    :goto_1
    const/4 v0, 0x1

    .line 2277
    :cond_6
    :goto_2
    if-ltz v0, :cond_7

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$2100(Lcom/sec/internal/ims/volte2/ImsCallSession;)I

    move-result v1

    if-ltz v1, :cond_7

    .line 2278
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Using last used camera "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$2100(Lcom/sec/internal/ims/volte2/ImsCallSession;)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2279
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$2100(Lcom/sec/internal/ims/volte2/ImsCallSession;)I

    move-result v0

    .line 2282
    :cond_7
    return v0
.end method

.method protected downgradeVideoToVoiceRequest()Z
    .locals 2

    .line 5765
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 5766
    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 5773
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 5768
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "downgradeVideoToVoiceRequest() trigger downgrade"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 5769
    new-instance v0, Lcom/sec/ims/volte2/data/CallProfile;

    invoke-direct {v0}, Lcom/sec/ims/volte2/data/CallProfile;-><init>()V

    .line 5770
    .local v0, "profile":Lcom/sec/ims/volte2/data/CallProfile;
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/sec/ims/volte2/data/CallProfile;->setCallType(I)V

    .line 5771
    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->modifyCallType(Lcom/sec/ims/volte2/data/CallProfile;Z)Z

    move-result v1

    return v1
.end method

.method protected forceNotifyCurrentCodec()V
    .locals 6

    .line 5626
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 5628
    .local v0, "length":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_1

    .line 5629
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/volte2/IImsCallSessionEventListener;

    .line 5630
    .local v2, "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    invoke-interface {v3}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getNetwork()Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v3

    .line 5632
    .local v3, "ne":Lcom/sec/internal/ims/net/NetworkEvent;
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v5, :cond_0

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mContext:Landroid/content/Context;

    invoke-static {v4}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isMobileDataOn(Landroid/content/Context;)Z

    move-result v4

    if-nez v4, :cond_0

    iget v4, v3, Lcom/sec/internal/ims/net/NetworkEvent;->network:I

    const/16 v5, 0x12

    if-eq v4, v5, :cond_0

    .line 5634
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Lcom/sec/ims/volte2/data/CallProfile;->setRemoteVideoCapa(Z)V

    .line 5638
    :cond_0
    :try_start_0
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v4}, Lcom/sec/ims/volte2/data/CallProfile;->getMediaProfile()Lcom/sec/ims/volte2/data/MediaProfile;

    move-result-object v4

    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 5639
    invoke-virtual {v5}, Lcom/sec/ims/volte2/data/CallProfile;->getMediaProfile()Lcom/sec/ims/volte2/data/MediaProfile;

    move-result-object v5

    .line 5638
    invoke-interface {v2, v4, v5}, Lcom/sec/ims/volte2/IImsCallSessionEventListener;->onProfileUpdated(Lcom/sec/ims/volte2/data/MediaProfile;Lcom/sec/ims/volte2/data/MediaProfile;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 5642
    goto :goto_1

    .line 5640
    :catch_0
    move-exception v4

    .line 5641
    .local v4, "e":Landroid/os/RemoteException;
    invoke-virtual {v4}, Landroid/os/RemoteException;->printStackTrace()V

    .line 5628
    .end local v2    # "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    .end local v3    # "ne":Lcom/sec/internal/ims/net/NetworkEvent;
    .end local v4    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 5645
    .end local v1    # "i":I
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 5646
    return-void
.end method

.method protected getPreviousState()Lcom/sec/internal/ims/util/State;
    .locals 1

    .line 4841
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mPrevState:Lcom/sec/internal/ims/util/State;

    return-object v0
.end method

.method public getPreviousStateByName(Ljava/lang/String;)Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;
    .locals 1
    .param p1, "name"    # Ljava/lang/String;

    .line 4845
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->ReadyToCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    return-object v0

    .line 4847
    :cond_0
    const-string v0, "ReadyToCall"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 4848
    sget-object v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->ReadyToCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    return-object v0

    .line 4849
    :cond_1
    const-string v0, "IncomingCall"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 4850
    sget-object v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->IncomingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    return-object v0

    .line 4851
    :cond_2
    const-string v0, "OutGoingCall"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 4852
    sget-object v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->OutGoingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    return-object v0

    .line 4853
    :cond_3
    const-string v0, "AlertingCall"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 4854
    sget-object v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->AlertingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    return-object v0

    .line 4855
    :cond_4
    const-string v0, "InCall"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 4856
    sget-object v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->InCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    return-object v0

    .line 4857
    :cond_5
    const-string v0, "HoldingCall"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 4858
    sget-object v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->HoldingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    return-object v0

    .line 4859
    :cond_6
    const-string v0, "HeldCall"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 4860
    sget-object v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->HeldCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    return-object v0

    .line 4861
    :cond_7
    const-string v0, "ResumingCall"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 4862
    sget-object v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->ResumingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    return-object v0

    .line 4863
    :cond_8
    const-string v0, "ModifyingCall"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 4864
    sget-object v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->ModifyingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    return-object v0

    .line 4865
    :cond_9
    const-string v0, "HoldingVideo"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 4866
    sget-object v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->HoldingVideo:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    return-object v0

    .line 4867
    :cond_a
    const-string v0, "VideoHeld"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 4868
    sget-object v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->VideoHeld:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    return-object v0

    .line 4869
    :cond_b
    const-string v0, "ResumingVideo"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 4870
    sget-object v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->ResumingVideo:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    return-object v0

    .line 4871
    :cond_c
    const-string v0, "EndingCall"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 4872
    sget-object v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->EndingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    return-object v0

    .line 4873
    :cond_d
    const-string v0, "ModifyRequested"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 4874
    sget-object v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->ModifyRequested:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    return-object v0

    .line 4877
    :cond_e
    sget-object v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->Idle:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    return-object v0
.end method

.method public getState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;
    .locals 2

    .line 4798
    iget-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->quit:Z

    if-eqz v0, :cond_0

    .line 4799
    sget-object v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->EndedCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    return-object v0

    .line 4802
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->getCurrentState()Lcom/sec/internal/ims/util/IState;

    move-result-object v0

    .line 4803
    .local v0, "state":Lcom/sec/internal/ims/util/IState;
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mReadyToCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;

    if-ne v0, v1, :cond_1

    .line 4804
    sget-object v1, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->ReadyToCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    return-object v1

    .line 4805
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mIncomingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;

    if-ne v0, v1, :cond_2

    .line 4806
    sget-object v1, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->IncomingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    return-object v1

    .line 4807
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mOutgoingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;

    if-ne v0, v1, :cond_3

    .line 4808
    sget-object v1, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->OutGoingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    return-object v1

    .line 4809
    :cond_3
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mAlertingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;

    if-ne v0, v1, :cond_4

    .line 4810
    sget-object v1, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->AlertingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    return-object v1

    .line 4811
    :cond_4
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mInCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$InCall;

    if-ne v0, v1, :cond_5

    .line 4812
    sget-object v1, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->InCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    return-object v1

    .line 4813
    :cond_5
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mHoldingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HoldingCall;

    if-ne v0, v1, :cond_6

    .line 4814
    sget-object v1, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->HoldingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    return-object v1

    .line 4815
    :cond_6
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mHeldCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;

    if-ne v0, v1, :cond_7

    .line 4816
    sget-object v1, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->HeldCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    return-object v1

    .line 4817
    :cond_7
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mResumingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;

    if-ne v0, v1, :cond_8

    .line 4818
    sget-object v1, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->ResumingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    return-object v1

    .line 4819
    :cond_8
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mModifyingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyingCall;

    if-ne v0, v1, :cond_9

    .line 4820
    sget-object v1, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->ModifyingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    return-object v1

    .line 4821
    :cond_9
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mHoldingVideo:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HoldingVideo;

    if-ne v0, v1, :cond_a

    .line 4822
    sget-object v1, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->HoldingVideo:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    return-object v1

    .line 4823
    :cond_a
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mVideoHeld:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$VideoHeld;

    if-ne v0, v1, :cond_b

    .line 4824
    sget-object v1, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->VideoHeld:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    return-object v1

    .line 4825
    :cond_b
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mResumingVideo:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingVideo;

    if-ne v0, v1, :cond_c

    .line 4826
    sget-object v1, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->ResumingVideo:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    return-object v1

    .line 4827
    :cond_c
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mEndingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$EndingCall;

    if-ne v0, v1, :cond_d

    .line 4828
    sget-object v1, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->EndingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    return-object v1

    .line 4829
    :cond_d
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mModifyRequested:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;

    if-ne v0, v1, :cond_e

    .line 4830
    sget-object v1, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->ModifyRequested:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    return-object v1

    .line 4833
    :cond_e
    sget-object v1, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->Idle:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    return-object v1
.end method

.method protected handleRemoteHeld(Z)V
    .locals 4
    .param p1, "isRemoteHeld"    # Z

    .line 5683
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$14700(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z

    move-result v0

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$14600(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z

    move-result v1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v2

    .line 5684
    .local v0, "isLocalHoldToneChanged":Z
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-boolean v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRemoteHeld:Z

    if-ne v1, p1, :cond_3

    if-eqz p1, :cond_1

    if-nez v0, :cond_3

    .line 5686
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handleRemoteHeld: remote already "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5687
    if-eqz p1, :cond_2

    const-string v3, "held"

    goto :goto_1

    :cond_2
    const-string/jumbo v3, "resumed"

    :goto_1
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 5686
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5688
    return-void

    .line 5691
    :cond_3
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iput-boolean p1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRemoteHeld:Z

    .line 5692
    if-eqz p1, :cond_4

    .line 5693
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnHeld(Z)V

    goto :goto_2

    .line 5695
    :cond_4
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnResumed(Z)V

    .line 5697
    :goto_2
    return-void
.end method

.method protected handleRttDowngradeRequest()Z
    .locals 5

    .line 5726
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleRttDowngradeRequest: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->getCurrentState()Lcom/sec/internal/ims/util/IState;

    move-result-object v2

    invoke-interface {v2}, Lcom/sec/internal/ims/util/IState;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 5727
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRttDedicatedBearerTimeoutMessage:Landroid/os/Message;

    .line 5728
    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-interface {v0, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->isVoWiFiSupported(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 5729
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    invoke-interface {v0}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getEpdgManager()Lcom/sec/epdg/EpdgManager;

    move-result-object v0

    .line 5730
    .local v0, "epdgManager":Lcom/sec/epdg/EpdgManager;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/sec/epdg/EpdgManager;->isDuringHandoverForIMS()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 5731
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "handleRttDowngradeRequest: ignore RTT Dedicated Bearer Lost due to EPDG for mno:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5734
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->stopRttDedicatedBearerTimer()V

    .line 5735
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    const/4 v3, 0x3

    iput v3, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRttBearerState:I

    .line 5736
    return v1

    .line 5739
    .end local v0    # "epdgManager":Lcom/sec/epdg/EpdgManager;
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v0

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isRttCall(I)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-boolean v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRemoteHeld:Z

    if-nez v0, :cond_1

    .line 5740
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "handleRttDowngradeRequest: trigger downgrade"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 5741
    new-instance v0, Lcom/sec/ims/volte2/data/CallProfile;

    invoke-direct {v0}, Lcom/sec/ims/volte2/data/CallProfile;-><init>()V

    .line 5742
    .local v0, "profile":Lcom/sec/ims/volte2/data/CallProfile;
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/sec/ims/volte2/data/CallProfile;->setCallType(I)V

    .line 5743
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iput-object v0, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModifyRequestedProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 5744
    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->modifyCallType(Lcom/sec/ims/volte2/data/CallProfile;Z)Z

    move-result v1

    return v1

    .line 5746
    .end local v0    # "profile":Lcom/sec/ims/volte2/data/CallProfile;
    :cond_1
    return v1
.end method

.method protected handleUpdate(Lcom/sec/ims/volte2/data/CallProfile;)Z
    .locals 4
    .param p1, "profile"    # Lcom/sec/ims/volte2/data/CallProfile;

    .line 5700
    if-nez p1, :cond_0

    .line 5703
    const/4 v0, 0x0

    return v0

    .line 5706
    :cond_0
    const/4 v0, 0x0

    .line 5707
    .local v0, "needToTransition":Z
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->isChangedCallType(Lcom/sec/ims/volte2/data/CallProfile;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    invoke-virtual {p0, p1, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->modifyCallType(Lcom/sec/ims/volte2/data/CallProfile;Z)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 5708
    const/4 v0, 0x1

    .line 5715
    :cond_1
    if-eqz v0, :cond_2

    .line 5716
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iput-object p1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModifyRequestedProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 5717
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mModifyingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyingCall;

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    goto :goto_0

    .line 5719
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    const/4 v3, 0x0

    iput-object v3, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModifyRequestedProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 5722
    :goto_0
    return v2
.end method

.method protected handleVideoDowngradeRequest()Z
    .locals 3

    .line 5750
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleVideoDowngradeRequest: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->getCurrentState()Lcom/sec/internal/ims/util/IState;

    move-result-object v2

    invoke-interface {v2}, Lcom/sec/internal/ims/util/IState;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 5752
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 5753
    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_1

    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-boolean v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRemoteHeld:Z

    if-nez v0, :cond_1

    .line 5756
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "handleVideoDowngradeRequest: trigger downgrade"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5757
    new-instance v0, Lcom/sec/ims/volte2/data/CallProfile;

    invoke-direct {v0}, Lcom/sec/ims/volte2/data/CallProfile;-><init>()V

    .line 5758
    .local v0, "profile":Lcom/sec/ims/volte2/data/CallProfile;
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/sec/ims/volte2/data/CallProfile;->setCallType(I)V

    .line 5759
    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->modifyCallType(Lcom/sec/ims/volte2/data/CallProfile;Z)Z

    move-result v1

    return v1

    .line 5761
    .end local v0    # "profile":Lcom/sec/ims/volte2/data/CallProfile;
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method protected init()V
    .locals 2

    .line 614
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mReadyToCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->addState(Lcom/sec/internal/ims/util/State;)V

    .line 615
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mIncomingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->addState(Lcom/sec/internal/ims/util/State;)V

    .line 616
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mOutgoingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->addState(Lcom/sec/internal/ims/util/State;)V

    .line 617
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mAlertingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->addState(Lcom/sec/internal/ims/util/State;)V

    .line 618
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mInCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$InCall;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->addState(Lcom/sec/internal/ims/util/State;)V

    .line 619
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mHoldingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HoldingCall;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->addState(Lcom/sec/internal/ims/util/State;)V

    .line 620
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mHeldCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->addState(Lcom/sec/internal/ims/util/State;)V

    .line 621
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mResumingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->addState(Lcom/sec/internal/ims/util/State;)V

    .line 622
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mModifyingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyingCall;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->addState(Lcom/sec/internal/ims/util/State;)V

    .line 623
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mModifyRequested:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->addState(Lcom/sec/internal/ims/util/State;)V

    .line 624
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mEndingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$EndingCall;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->addState(Lcom/sec/internal/ims/util/State;)V

    .line 626
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mHoldingVideo:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HoldingVideo;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mInCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$InCall;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)V

    .line 627
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mVideoHeld:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$VideoHeld;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mInCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$InCall;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)V

    .line 628
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mResumingVideo:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingVideo;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mInCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$InCall;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)V

    .line 630
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mReadyToCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->setInitialState(Lcom/sec/internal/ims/util/State;)V

    .line 632
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "[CallStateMachine] start state machine"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 633
    return-void
.end method

.method protected isCallDrop()Z
    .locals 2

    .line 5091
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->hasCSFBError()Z

    move-result v0

    if-nez v0, :cond_0

    iget v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    const/16 v1, 0xc8

    if-eq v0, v1, :cond_0

    const/16 v1, 0xd2

    if-eq v0, v1, :cond_0

    const/16 v1, 0xdc

    if-eq v0, v1, :cond_0

    const/16 v1, 0x3e8

    if-eq v0, v1, :cond_0

    const/16 v1, 0x1e6

    if-eq v0, v1, :cond_0

    const/16 v1, 0x25b

    if-eq v0, v1, :cond_0

    const/16 v1, 0x457

    if-eq v0, v1, :cond_0

    .line 5099
    const/4 v0, 0x1

    return v0

    .line 5101
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method protected isChangedCallType(Lcom/sec/ims/volte2/data/CallProfile;)Z
    .locals 3
    .param p1, "profile"    # Lcom/sec/ims/volte2/data/CallProfile;

    .line 4995
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v0

    .line 4996
    .local v0, "currentCallType":I
    invoke-virtual {p1}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v1

    .line 4998
    .local v1, "updateCallType":I
    if-ne v0, v1, :cond_0

    .line 4999
    const/4 v2, 0x0

    return v2

    .line 5001
    :cond_0
    const/4 v2, 0x1

    return v2
.end method

.method protected isEPDGwhenCallEnd()Z
    .locals 2

    .line 5105
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->isEpdgCall()Z

    move-result v0

    if-nez v0, :cond_1

    iget v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    const/16 v1, 0x9c7

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 5107
    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$2900(Lcom/sec/internal/ims/volte2/ImsCallSession;)I

    move-result v0

    const/16 v1, 0x15

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 5110
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 5108
    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method protected modifyCallType(Lcom/sec/ims/volte2/data/CallProfile;Z)Z
    .locals 10
    .param p1, "profile"    # Lcom/sec/ims/volte2/data/CallProfile;
    .param p2, "requested"    # Z

    .line 4881
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v0

    .line 4882
    .local v0, "currentCallType":I
    invoke-virtual {p1}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v1

    .line 4883
    .local v1, "updateCallType":I
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ","

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$13984(Lcom/sec/internal/ims/volte2/ImsCallSession;Ljava/lang/Object;)Ljava/lang/String;

    .line 4885
    const/4 v2, -0x1

    .line 4887
    .local v2, "ret":I
    const/4 v3, 0x1

    const-string v4, ", updateCallType: "

    const-string v5, "modifyCallType("

    const/4 v6, 0x0

    if-eqz p2, :cond_6

    .line 4888
    iget-object v7, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v7}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, ") curCallType: "

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v7, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4891
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    sget-object v7, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->IncomingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    invoke-interface {v4, v5, v7}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getSessionByState(ILcom/sec/internal/ims/volte2/ImsCallSession$STATE;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    const-string v5, "Call switch failed"

    const/16 v7, 0x455

    if-nez v4, :cond_0

    .line 4892
    invoke-virtual {p0, v7, v5}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnError(ILjava/lang/String;)V

    .line 4894
    return v6

    .line 4897
    :cond_0
    const/16 v4, 0x9

    if-ne v0, v4, :cond_1

    .line 4898
    invoke-static {v1}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isVideoCall(I)Z

    move-result v8

    if-eqz v8, :cond_1

    .line 4899
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMediaController:Lcom/sec/internal/ims/volte2/util/IImsMediaController;

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v4

    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-interface {v3, v4, v7, p1, v5}, Lcom/sec/internal/ims/volte2/util/IImsMediaController;->receiveSessionModifyResponse(IILcom/sec/ims/volte2/data/CallProfile;Lcom/sec/ims/volte2/data/CallProfile;)V

    .line 4901
    return v6

    .line 4904
    :cond_1
    const/4 v8, 0x3

    if-ne v0, v8, :cond_2

    const/4 v8, 0x4

    if-ne v1, v8, :cond_2

    .line 4906
    invoke-virtual {p0, v7, v5}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnError(ILjava/lang/String;)V

    .line 4908
    return v6

    .line 4911
    :cond_2
    if-eq v1, v4, :cond_3

    .line 4912
    invoke-static {v1}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isRttCall(I)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 4913
    :cond_3
    iput-boolean v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->isRequestTtyFull:Z

    .line 4916
    :cond_4
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v5}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v5

    invoke-interface {v4, v5, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->modifyCallType(III)I

    move-result v2

    .line 4918
    invoke-virtual {p0, v1, v6}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->determineCamera(IZ)I

    move-result v4

    .line 4919
    .local v4, "cameraId":I
    if-ltz v4, :cond_5

    .line 4920
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->startCamera(I)V

    goto :goto_0

    .line 4922
    :cond_5
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v5}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$2100(Lcom/sec/internal/ims/volte2/ImsCallSession;)I

    move-result v7

    invoke-static {v5, v7}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$6802(Lcom/sec/internal/ims/volte2/ImsCallSession;I)I

    .line 4924
    .end local v4    # "cameraId":I
    :goto_0
    goto :goto_1

    .line 4925
    :cond_6
    iget-object v7, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModifyRequestedProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v7}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v7

    .line 4926
    .local v7, "requestCallType":I
    iget-object v8, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v8}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, ") reqCallType: "

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", curCallType: "

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v8, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4930
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v5}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v5

    invoke-interface {v4, v5, v0, v1, v7}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->replyModifyCallType(IIII)I

    move-result v2

    .line 4934
    .end local v7    # "requestCallType":I
    :goto_1
    if-nez v2, :cond_7

    goto :goto_2

    :cond_7
    move v3, v6

    :goto_2
    return v3
.end method

.method protected notifyCmcDtmfEvent(I)V
    .locals 6
    .param p1, "dtmfKey"    # I

    .line 5649
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 5650
    .local v0, "length":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 5651
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/volte2/IImsCallSessionEventListener;

    .line 5653
    .local v2, "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    :try_start_0
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "notifyCmcDtmfEvent: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5654
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v3, p1}, Lcom/sec/ims/volte2/data/CallProfile;->setCmcDtmfKey(I)V

    .line 5655
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v3}, Lcom/sec/ims/volte2/data/CallProfile;->getMediaProfile()Lcom/sec/ims/volte2/data/MediaProfile;

    move-result-object v3

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 5656
    invoke-virtual {v4}, Lcom/sec/ims/volte2/data/CallProfile;->getMediaProfile()Lcom/sec/ims/volte2/data/MediaProfile;

    move-result-object v4

    .line 5655
    invoke-interface {v2, v3, v4}, Lcom/sec/ims/volte2/IImsCallSessionEventListener;->onProfileUpdated(Lcom/sec/ims/volte2/data/MediaProfile;Lcom/sec/ims/volte2/data/MediaProfile;)V

    .line 5657
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    const/4 v4, -0x1

    invoke-virtual {v3, v4}, Lcom/sec/ims/volte2/data/CallProfile;->setCmcDtmfKey(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 5660
    goto :goto_1

    .line 5658
    :catch_0
    move-exception v3

    .line 5659
    .local v3, "e":Landroid/os/RemoteException;
    invoke-virtual {v3}, Landroid/os/RemoteException;->printStackTrace()V

    .line 5650
    .end local v2    # "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 5662
    .end local v1    # "i":I
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 5663
    return-void
.end method

.method protected notifyConfParticipanOnResumed(IZ)V
    .locals 6
    .param p1, "sessionId"    # I
    .param p2, "userAction"    # Z

    .line 5560
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 5562
    .local v0, "length":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 5563
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/volte2/IImsCallSessionEventListener;

    .line 5566
    .local v2, "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    :try_start_0
    invoke-interface {v2, p1, p2}, Lcom/sec/ims/volte2/IImsCallSessionEventListener;->onConfParticipantResumed(IZ)V

    .line 5567
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "notifyConfParticipanOnResumed: sessionId="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 5570
    goto :goto_1

    .line 5568
    :catch_0
    move-exception v3

    .line 5569
    .local v3, "e":Landroid/os/RemoteException;
    invoke-virtual {v3}, Landroid/os/RemoteException;->printStackTrace()V

    .line 5562
    .end local v2    # "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 5573
    .end local v1    # "i":I
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 5574
    return-void
.end method

.method protected notifyConfParticipantOnHeld(IZ)V
    .locals 6
    .param p1, "sessionId"    # I
    .param p2, "userAction"    # Z

    .line 5543
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 5545
    .local v0, "length":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 5546
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/volte2/IImsCallSessionEventListener;

    .line 5549
    .local v2, "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    :try_start_0
    invoke-interface {v2, p1, p2}, Lcom/sec/ims/volte2/IImsCallSessionEventListener;->onConfParticipantHeld(IZ)V

    .line 5550
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "notifyConfParticipantOnHeld: sessionId="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 5553
    goto :goto_1

    .line 5551
    :catch_0
    move-exception v3

    .line 5552
    .local v3, "e":Landroid/os/RemoteException;
    invoke-virtual {v3}, Landroid/os/RemoteException;->printStackTrace()V

    .line 5545
    .end local v2    # "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 5556
    .end local v1    # "i":I
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 5557
    return-void
.end method

.method protected notifyOnCallForwarded()V
    .locals 4

    .line 5346
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getDirection()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 5347
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Do nothing"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 5348
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CU:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_1

    .line 5349
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/sec/ims/volte2/data/CallProfile;->setHistoryInfo(Ljava/lang/String;)V

    .line 5353
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 5354
    .local v0, "length":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    if-ge v1, v0, :cond_2

    .line 5355
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/volte2/IImsCallSessionEventListener;

    .line 5358
    .local v2, "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    :try_start_0
    invoke-interface {v2}, Lcom/sec/ims/volte2/IImsCallSessionEventListener;->onForwarded()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 5361
    goto :goto_2

    .line 5359
    :catch_0
    move-exception v3

    .line 5360
    .local v3, "e":Landroid/os/RemoteException;
    invoke-virtual {v3}, Landroid/os/RemoteException;->printStackTrace()V

    .line 5354
    .end local v2    # "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 5364
    .end local v1    # "i":I
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 5365
    return-void
.end method

.method protected notifyOnCalling()V
    .locals 4

    .line 5282
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 5284
    .local v0, "length":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 5285
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/volte2/IImsCallSessionEventListener;

    .line 5288
    .local v2, "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    :try_start_0
    invoke-interface {v2}, Lcom/sec/ims/volte2/IImsCallSessionEventListener;->onCalling()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 5291
    goto :goto_1

    .line 5289
    :catch_0
    move-exception v3

    .line 5290
    .local v3, "e":Landroid/os/RemoteException;
    invoke-virtual {v3}, Landroid/os/RemoteException;->printStackTrace()V

    .line 5284
    .end local v2    # "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 5294
    .end local v1    # "i":I
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 5295
    return-void
.end method

.method protected notifyOnEarlyMediaStarted(I)V
    .locals 4
    .param p1, "event"    # I

    .line 5298
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 5300
    .local v0, "length":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 5301
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/volte2/IImsCallSessionEventListener;

    .line 5304
    .local v2, "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    :try_start_0
    invoke-interface {v2, p1}, Lcom/sec/ims/volte2/IImsCallSessionEventListener;->onEarlyMediaStarted(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 5307
    goto :goto_1

    .line 5305
    :catch_0
    move-exception v3

    .line 5306
    .local v3, "e":Landroid/os/RemoteException;
    invoke-virtual {v3}, Landroid/os/RemoteException;->printStackTrace()V

    .line 5300
    .end local v2    # "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 5310
    .end local v1    # "i":I
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 5311
    return-void
.end method

.method protected notifyOnEnded(I)V
    .locals 6
    .param p1, "error"    # I

    .line 5383
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v3}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v3

    new-instance v4, Lcom/sec/ims/util/SipError;

    invoke-direct {v4, p1}, Lcom/sec/ims/util/SipError;-><init>(I)V

    invoke-interface {v1, v2, v3, v4}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->isCsfbErrorCode(IILcom/sec/ims/util/SipError;)Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/ims/volte2/data/CallProfile;->setHasCSFBError(Z)V

    .line 5384
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getSessionByMdecType(I)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMdecType:I

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 5385
    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->hasCSFBError()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 5386
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getMdecBoundSessionId()I

    move-result v0

    .line 5387
    .local v0, "boundSessionId":I
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "boundSessionId : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5388
    if-lez v0, :cond_0

    .line 5389
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    invoke-interface {v2, v0}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->HandleCmcCsfb(I)I

    .line 5392
    .end local v0    # "boundSessionId":I
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    const/4 v3, 0x0

    if-eq v0, v2, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v2, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v2, :cond_2

    .line 5393
    :cond_1
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getPdnController()Lcom/sec/internal/ims/imsservice/PdnController;

    move-result-object v0

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/imsservice/PdnController;->isPendedEPDGWeakSignal(I)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 5394
    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getRadioTech()I

    move-result v0

    const/16 v2, 0x12

    if-ne v0, v2, :cond_2

    .line 5395
    const/16 p1, 0x6a7

    .line 5396
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getPdnController()Lcom/sec/internal/ims/imsservice/PdnController;

    move-result-object v0

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-virtual {v0, v2, v3}, Lcom/sec/internal/ims/imsservice/PdnController;->setPendedEPDGWeakSignal(IZ)V

    .line 5398
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 5400
    .local v0, "length":I
    if-nez v0, :cond_3

    .line 5401
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$14402(Lcom/sec/internal/ims/volte2/ImsCallSession;Z)Z

    goto :goto_0

    .line 5403
    :cond_3
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$14402(Lcom/sec/internal/ims/volte2/ImsCallSession;Z)Z

    .line 5406
    :goto_0
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1
    if-ge v2, v0, :cond_4

    .line 5407
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v3, v2}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v3

    check-cast v3, Lcom/sec/ims/volte2/IImsCallSessionEventListener;

    .line 5410
    .local v3, "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    :try_start_0
    invoke-interface {v3, p1}, Lcom/sec/ims/volte2/IImsCallSessionEventListener;->onEnded(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 5413
    goto :goto_2

    .line 5411
    :catch_0
    move-exception v4

    .line 5412
    .local v4, "e":Landroid/os/RemoteException;
    invoke-virtual {v4}, Landroid/os/RemoteException;->printStackTrace()V

    .line 5406
    .end local v3    # "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    .end local v4    # "e":Landroid/os/RemoteException;
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 5416
    .end local v2    # "i":I
    :cond_4
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 5417
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$14500(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z

    move-result v2

    if-nez v2, :cond_5

    .line 5418
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    iget v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    const/4 v5, 0x0

    invoke-interface {v2, v3, v4, p1, v5}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->sendMobileCareEvent(IIILjava/lang/String;)V

    .line 5419
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$14502(Lcom/sec/internal/ims/volte2/ImsCallSession;Z)Z

    .line 5422
    :cond_5
    iput p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->lazerErrorCode:I

    .line 5423
    return-void
.end method

.method protected notifyOnError(ILjava/lang/String;)V
    .locals 1
    .param p1, "error"    # I
    .param p2, "errorMsg"    # Ljava/lang/String;

    .line 5426
    const/16 v0, 0xa

    invoke-virtual {p0, p1, p2, v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnError(ILjava/lang/String;I)V

    .line 5427
    return-void
.end method

.method protected notifyOnError(ILjava/lang/String;I)V
    .locals 7
    .param p1, "error"    # I
    .param p2, "errorMsg"    # Ljava/lang/String;
    .param p3, "retryAfter"    # I

    .line 5430
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$3900(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v2, :cond_0

    const/16 v0, 0x193

    if-eq p1, v0, :cond_1

    .line 5431
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0, v1}, Lcom/sec/ims/volte2/data/CallProfile;->setHasCSFBError(Z)V

    goto :goto_0

    .line 5433
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v4}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v4

    new-instance v5, Lcom/sec/ims/util/SipError;

    invoke-direct {v5, p1, p2}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    invoke-interface {v2, v3, v4, v5, p3}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->isCsfbErrorCode(IILcom/sec/ims/util/SipError;I)Z

    move-result v2

    invoke-virtual {v0, v2}, Lcom/sec/ims/volte2/data/CallProfile;->setHasCSFBError(Z)V

    .line 5437
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->USCC:Lcom/sec/internal/ims/util/Mno;

    const/4 v3, 0x0

    if-ne v0, v2, :cond_3

    const/16 v0, 0x198

    if-ne p1, v0, :cond_3

    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->getState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->AlertingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-eq v0, v2, :cond_2

    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->getState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->EndingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-ne v0, v2, :cond_3

    .line 5438
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0, v3}, Lcom/sec/ims/volte2/data/CallProfile;->setHasCSFBError(Z)V

    .line 5439
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "USCC - Do not perform CSFB when 408 is received after User is alerted"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5442
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v2, :cond_4

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v2, :cond_4

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v2, :cond_5

    .line 5443
    :cond_4
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getPdnController()Lcom/sec/internal/ims/imsservice/PdnController;

    move-result-object v0

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/imsservice/PdnController;->isPendedEPDGWeakSignal(I)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 5444
    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getNetworkType()I

    move-result v0

    const/16 v2, 0x12

    if-ne v0, v2, :cond_5

    .line 5445
    const/16 p1, 0x6a7

    .line 5446
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getPdnController()Lcom/sec/internal/ims/imsservice/PdnController;

    move-result-object v0

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-virtual {v0, v2, v3}, Lcom/sec/internal/ims/imsservice/PdnController;->setPendedEPDGWeakSignal(IZ)V

    goto :goto_1

    .line 5447
    :cond_5
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v2, :cond_7

    .line 5448
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v0

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isRttEmergencyCall(I)Z

    move-result v0

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 5449
    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->ReadyToCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-eq v0, v2, :cond_6

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->OutGoingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-ne v0, v2, :cond_7

    .line 5450
    :cond_6
    const/16 p1, 0x96e

    .line 5451
    const-string p2, "RTT E911 Call Fail"

    .line 5455
    :cond_7
    :goto_1
    const/4 v0, 0x0

    .line 5457
    .local v0, "profile":Lcom/sec/ims/volte2/data/CallProfile;
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModifyRequestedProfile:Lcom/sec/ims/volte2/data/CallProfile;

    if-nez v2, :cond_8

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    goto :goto_2

    :cond_8
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModifyRequestedProfile:Lcom/sec/ims/volte2/data/CallProfile;

    :goto_2
    move-object v0, v2

    .line 5459
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v2

    sget-object v4, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->HeldCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-ne v2, v4, :cond_a

    .line 5460
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mHeldProfile:Lcom/sec/ims/volte2/data/CallProfile;

    if-nez v2, :cond_9

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    goto :goto_3

    :cond_9
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mHeldProfile:Lcom/sec/ims/volte2/data/CallProfile;

    :goto_3
    move-object v0, v2

    .line 5463
    :cond_a
    const/16 v2, 0x456

    if-eq p1, v2, :cond_c

    const/16 v2, 0x455

    if-ne p1, v2, :cond_b

    goto :goto_4

    :cond_b
    move v2, v3

    goto :goto_5

    :cond_c
    :goto_4
    move v2, v1

    .line 5466
    .local v2, "isSwitchFail":Z
    :goto_5
    if-eqz v2, :cond_e

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v4

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isVideoCall(I)Z

    move-result v4

    if-nez v4, :cond_d

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 5467
    invoke-virtual {v4}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v4

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isVideoCall(I)Z

    move-result v4

    if-nez v4, :cond_d

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModifyingProfile:Lcom/sec/ims/volte2/data/CallProfile;

    if-eqz v4, :cond_e

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModifyingProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 5468
    invoke-virtual {v4}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v4

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isVideoCall(I)Z

    move-result v4

    if-eqz v4, :cond_e

    .line 5469
    :cond_d
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMediaController:Lcom/sec/internal/ims/volte2/util/IImsMediaController;

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v4

    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-interface {v3, v4, p1, v0, v5}, Lcom/sec/internal/ims/volte2/util/IImsMediaController;->receiveSessionModifyResponse(IILcom/sec/ims/volte2/data/CallProfile;Lcom/sec/ims/volte2/data/CallProfile;)V

    goto/16 :goto_8

    .line 5470
    :cond_e
    if-eqz v2, :cond_f

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v4

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isRttCall(I)Z

    move-result v4

    if-eqz v4, :cond_f

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 5471
    invoke-virtual {v4}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v4

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isRttCall(I)Z

    move-result v4

    if-nez v4, :cond_f

    .line 5472
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v5}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallId()I

    move-result v5

    invoke-interface {v4, v5, v1, v3}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->onSendRttSessionModifyResponse(IZZ)V

    goto/16 :goto_8

    .line 5473
    :cond_f
    if-eqz v2, :cond_10

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v4

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isRttCall(I)Z

    move-result v4

    if-nez v4, :cond_10

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 5474
    invoke-virtual {v4}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v4

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isRttCall(I)Z

    move-result v4

    if-eqz v4, :cond_10

    .line 5475
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v5}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallId()I

    move-result v5

    invoke-interface {v4, v5, v3, v3}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->onSendRttSessionModifyResponse(IZZ)V

    goto/16 :goto_8

    .line 5476
    :cond_10
    if-eqz v2, :cond_13

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v3}, Lcom/sec/internal/ims/util/Mno;->isEur()Z

    move-result v3

    if-nez v3, :cond_11

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->SAMSUNG:Lcom/sec/internal/ims/util/Mno;

    if-ne v3, v4, :cond_13

    :cond_11
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mHoldingProfile:Lcom/sec/ims/volte2/data/CallProfile;

    if-nez v3, :cond_12

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mHeldProfile:Lcom/sec/ims/volte2/data/CallProfile;

    if-eqz v3, :cond_13

    .line 5478
    :cond_12
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "Notify switch call fail during Holding call"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5479
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMediaController:Lcom/sec/internal/ims/volte2/util/IImsMediaController;

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v4

    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-interface {v3, v4, p1, v0, v5}, Lcom/sec/internal/ims/volte2/util/IImsMediaController;->receiveSessionModifyResponse(IILcom/sec/ims/volte2/data/CallProfile;Lcom/sec/ims/volte2/data/CallProfile;)V

    goto :goto_8

    .line 5480
    :cond_13
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->RJIL:Lcom/sec/internal/ims/util/Mno;

    if-ne v3, v4, :cond_14

    if-eqz v2, :cond_14

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v3

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v4}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v4

    if-ne v3, v4, :cond_14

    .line 5481
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "Race condition - Call type is same as Requested call type"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5482
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMediaController:Lcom/sec/internal/ims/volte2/util/IImsMediaController;

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v4

    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-interface {v3, v4, p1, v0, v5}, Lcom/sec/internal/ims/volte2/util/IImsMediaController;->receiveSessionModifyResponse(IILcom/sec/ims/volte2/data/CallProfile;Lcom/sec/ims/volte2/data/CallProfile;)V

    goto :goto_8

    .line 5484
    :cond_14
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v3}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v3

    .line 5485
    .local v3, "length":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_6
    if-ge v4, v3, :cond_15

    .line 5486
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v5, v4}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v5

    check-cast v5, Lcom/sec/ims/volte2/IImsCallSessionEventListener;

    .line 5490
    .local v5, "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    :try_start_0
    invoke-interface {v5, p1, p2, p3}, Lcom/sec/ims/volte2/IImsCallSessionEventListener;->onError(ILjava/lang/String;I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 5493
    goto :goto_7

    .line 5491
    :catch_0
    move-exception v6

    .line 5492
    .local v6, "e":Landroid/os/RemoteException;
    invoke-virtual {v6}, Landroid/os/RemoteException;->printStackTrace()V

    .line 5485
    .end local v5    # "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    .end local v6    # "e":Landroid/os/RemoteException;
    :goto_7
    add-int/lit8 v4, v4, 0x1

    goto :goto_6

    .line 5495
    .end local v4    # "i":I
    :cond_15
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v4}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 5498
    .end local v3    # "length":I
    :goto_8
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$14500(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z

    move-result v3

    if-nez v3, :cond_16

    .line 5499
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    iget v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    invoke-interface {v3, v4, v5, p1, p2}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->sendMobileCareEvent(IIILjava/lang/String;)V

    .line 5500
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v3, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$14502(Lcom/sec/internal/ims/volte2/ImsCallSession;Z)Z

    .line 5503
    :cond_16
    iput p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->lazerErrorCode:I

    .line 5504
    iput-object p2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->lazerErrorMessage:Ljava/lang/String;

    .line 5505
    return-void
.end method

.method protected notifyOnEstablished()V
    .locals 4

    .line 5250
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 5252
    .local v0, "length":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 5253
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/volte2/IImsCallSessionEventListener;

    .line 5256
    .local v2, "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    :try_start_0
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v3}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v3

    invoke-interface {v2, v3}, Lcom/sec/ims/volte2/IImsCallSessionEventListener;->onEstablished(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 5259
    goto :goto_1

    .line 5257
    :catch_0
    move-exception v3

    .line 5258
    .local v3, "e":Landroid/os/RemoteException;
    invoke-virtual {v3}, Landroid/os/RemoteException;->printStackTrace()V

    .line 5252
    .end local v2    # "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 5262
    .end local v1    # "i":I
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 5263
    return-void
.end method

.method protected notifyOnHeld(Z)V
    .locals 6
    .param p1, "userAction"    # Z

    .line 5508
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 5510
    .local v0, "length":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 5511
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/volte2/IImsCallSessionEventListener;

    .line 5514
    .local v2, "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    :try_start_0
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$14600(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z

    move-result v3

    invoke-interface {v2, p1, v3}, Lcom/sec/ims/volte2/IImsCallSessionEventListener;->onHeld(ZZ)V

    .line 5515
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "notifyOnHeld local="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, "; localholdtone"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 5516
    invoke-static {v5}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$14600(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 5515
    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 5519
    goto :goto_1

    .line 5517
    :catch_0
    move-exception v3

    .line 5518
    .local v3, "e":Landroid/os/RemoteException;
    invoke-virtual {v3}, Landroid/os/RemoteException;->printStackTrace()V

    .line 5510
    .end local v2    # "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 5522
    .end local v1    # "i":I
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 5523
    return-void
.end method

.method protected notifyOnModified(I)V
    .locals 6
    .param p1, "type"    # I

    .line 5577
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 5579
    .local v0, "length":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 5580
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/volte2/IImsCallSessionEventListener;

    .line 5583
    .local v2, "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    :try_start_0
    invoke-interface {v2, p1}, Lcom/sec/ims/volte2/IImsCallSessionEventListener;->onSwitched(I)V

    .line 5584
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "notifyOnModified callType="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 5587
    goto :goto_1

    .line 5585
    :catch_0
    move-exception v3

    .line 5586
    .local v3, "e":Landroid/os/RemoteException;
    invoke-virtual {v3}, Landroid/os/RemoteException;->printStackTrace()V

    .line 5579
    .end local v2    # "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 5590
    .end local v1    # "i":I
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 5591
    return-void
.end method

.method protected notifyOnResumed(Z)V
    .locals 6
    .param p1, "userAction"    # Z

    .line 5526
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 5528
    .local v0, "length":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 5529
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/volte2/IImsCallSessionEventListener;

    .line 5532
    .local v2, "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    :try_start_0
    invoke-interface {v2, p1}, Lcom/sec/ims/volte2/IImsCallSessionEventListener;->onResumed(Z)V

    .line 5533
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "notifyOnResumed: local="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 5536
    goto :goto_1

    .line 5534
    :catch_0
    move-exception v3

    .line 5535
    .local v3, "e":Landroid/os/RemoteException;
    invoke-virtual {v3}, Landroid/os/RemoteException;->printStackTrace()V

    .line 5528
    .end local v2    # "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 5539
    .end local v1    # "i":I
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 5540
    return-void
.end method

.method protected notifyOnRingingBack()V
    .locals 4

    .line 5314
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 5316
    .local v0, "length":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 5317
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/volte2/IImsCallSessionEventListener;

    .line 5320
    .local v2, "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    :try_start_0
    invoke-interface {v2}, Lcom/sec/ims/volte2/IImsCallSessionEventListener;->onRingingBack()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 5323
    goto :goto_1

    .line 5321
    :catch_0
    move-exception v3

    .line 5322
    .local v3, "e":Landroid/os/RemoteException;
    invoke-virtual {v3}, Landroid/os/RemoteException;->printStackTrace()V

    .line 5316
    .end local v2    # "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 5326
    .end local v1    # "i":I
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 5327
    return-void
.end method

.method protected notifyOnSessionProgress(I)V
    .locals 4
    .param p1, "audioEarlyMediaDir"    # I

    .line 5330
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 5332
    .local v0, "length":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 5333
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/volte2/IImsCallSessionEventListener;

    .line 5336
    .local v2, "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    :try_start_0
    invoke-interface {v2, p1}, Lcom/sec/ims/volte2/IImsCallSessionEventListener;->onSessionProgress(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 5339
    goto :goto_1

    .line 5337
    :catch_0
    move-exception v3

    .line 5338
    .local v3, "e":Landroid/os/RemoteException;
    invoke-virtual {v3}, Landroid/os/RemoteException;->printStackTrace()V

    .line 5332
    .end local v2    # "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 5342
    .end local v1    # "i":I
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 5343
    return-void
.end method

.method protected notifyOnSessionUpdateRequested(I[B)V
    .locals 4
    .param p1, "type"    # I
    .param p2, "data"    # [B

    .line 5368
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 5369
    .local v0, "length":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 5370
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/volte2/IImsCallSessionEventListener;

    .line 5373
    .local v2, "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    :try_start_0
    invoke-interface {v2, p1, p2}, Lcom/sec/ims/volte2/IImsCallSessionEventListener;->onSessionUpdateRequested(I[B)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 5376
    goto :goto_1

    .line 5374
    :catch_0
    move-exception v3

    .line 5375
    .local v3, "e":Landroid/os/RemoteException;
    invoke-virtual {v3}, Landroid/os/RemoteException;->printStackTrace()V

    .line 5369
    .end local v2    # "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 5379
    .end local v1    # "i":I
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 5380
    return-void
.end method

.method protected notifyOnTrying()V
    .locals 4

    .line 5266
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 5268
    .local v0, "length":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 5269
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/volte2/IImsCallSessionEventListener;

    .line 5272
    .local v2, "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    :try_start_0
    invoke-interface {v2}, Lcom/sec/ims/volte2/IImsCallSessionEventListener;->onTrying()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 5275
    goto :goto_1

    .line 5273
    :catch_0
    move-exception v3

    .line 5274
    .local v3, "e":Landroid/os/RemoteException;
    invoke-virtual {v3}, Landroid/os/RemoteException;->printStackTrace()V

    .line 5268
    .end local v2    # "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 5278
    .end local v1    # "i":I
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 5279
    return-void
.end method

.method protected notifyOnUssdIndication(II[B)V
    .locals 4
    .param p1, "status"    # I
    .param p2, "dcs"    # I
    .param p3, "data"    # [B

    .line 5610
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 5612
    .local v0, "length":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 5613
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/volte2/IImsCallSessionEventListener;

    .line 5616
    .local v2, "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    :try_start_0
    invoke-interface {v2, p1, p2, p3}, Lcom/sec/ims/volte2/IImsCallSessionEventListener;->onUssdReceived(II[B)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 5619
    goto :goto_1

    .line 5617
    :catch_0
    move-exception v3

    .line 5618
    .local v3, "e":Landroid/os/RemoteException;
    invoke-virtual {v3}, Landroid/os/RemoteException;->printStackTrace()V

    .line 5612
    .end local v2    # "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 5622
    .end local v1    # "i":I
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 5623
    return-void
.end method

.method protected notifyOnUssdResponse(I)V
    .locals 4
    .param p1, "statusCode"    # I

    .line 5594
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 5596
    .local v0, "length":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 5597
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/volte2/IImsCallSessionEventListener;

    .line 5600
    .local v2, "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    :try_start_0
    invoke-interface {v2, p1}, Lcom/sec/ims/volte2/IImsCallSessionEventListener;->onUssdResponse(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 5603
    goto :goto_1

    .line 5601
    :catch_0
    move-exception v3

    .line 5602
    .local v3, "e":Landroid/os/RemoteException;
    invoke-virtual {v3}, Landroid/os/RemoteException;->printStackTrace()V

    .line 5596
    .end local v2    # "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 5606
    .end local v1    # "i":I
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 5607
    return-void
.end method

.method protected notifyRecordState(I)V
    .locals 5
    .param p1, "state"    # I

    .line 5666
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "notifyRecordState: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5667
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0, p1}, Lcom/sec/ims/volte2/data/CallProfile;->setRecordState(I)V

    .line 5669
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 5670
    .local v0, "length":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 5671
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/volte2/IImsCallSessionEventListener;

    .line 5673
    .local v2, "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    :try_start_0
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v3}, Lcom/sec/ims/volte2/data/CallProfile;->getMediaProfile()Lcom/sec/ims/volte2/data/MediaProfile;

    move-result-object v3

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 5674
    invoke-virtual {v4}, Lcom/sec/ims/volte2/data/CallProfile;->getMediaProfile()Lcom/sec/ims/volte2/data/MediaProfile;

    move-result-object v4

    .line 5673
    invoke-interface {v2, v3, v4}, Lcom/sec/ims/volte2/IImsCallSessionEventListener;->onProfileUpdated(Lcom/sec/ims/volte2/data/MediaProfile;Lcom/sec/ims/volte2/data/MediaProfile;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 5677
    goto :goto_1

    .line 5675
    :catch_0
    move-exception v3

    .line 5676
    .local v3, "e":Landroid/os/RemoteException;
    invoke-virtual {v3}, Landroid/os/RemoteException;->printStackTrace()V

    .line 5670
    .end local v2    # "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 5679
    .end local v1    # "i":I
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 5680
    return-void
.end method

.method protected onHalting()V
    .locals 4

    .line 4746
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    monitor-enter v0

    .line 4747
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 4748
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 4749
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Unexpected ACTION on STATE"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4752
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->getLogRecCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 4753
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->getLogRec(I)Lcom/sec/internal/ims/util/StateMachine$LogRec;

    move-result-object v1

    .line 4754
    .local v1, "lr":Lcom/sec/internal/ims/util/StateMachine$LogRec;
    if-nez v1, :cond_0

    .line 4755
    goto :goto_1

    .line 4757
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/StateMachine$LogRec;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4752
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 4759
    .end local v0    # "i":I
    .end local v1    # "lr":Lcom/sec/internal/ims/util/StateMachine$LogRec;
    :cond_1
    :goto_1
    return-void

    .line 4748
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method protected onQuitting()V
    .locals 4

    .line 4763
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->quit:Z

    .line 4765
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    monitor-enter v0

    .line 4766
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 4767
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteStackEventHandler:Landroid/os/Handler;

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->unregisterForCallStateEvent(Landroid/os/Handler;)V

    .line 4768
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mUssdStackEventHandler:Landroid/os/Handler;

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->unregisterForUssdEvent(Landroid/os/Handler;)V

    .line 4769
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteStackEventHandler:Landroid/os/Handler;

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->unregisterForReferStatus(Landroid/os/Handler;)V

    .line 4770
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteStackEventHandler:Landroid/os/Handler;

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->unregisterForRrcConnectionEvent(Landroid/os/Handler;)V

    .line 4771
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 4772
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "CallState Terminated"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4775
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->getLogRecCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 4776
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->getLogRec(I)Lcom/sec/internal/ims/util/StateMachine$LogRec;

    move-result-object v1

    .line 4777
    .local v1, "lr":Lcom/sec/internal/ims/util/StateMachine$LogRec;
    if-nez v1, :cond_0

    .line 4778
    goto :goto_1

    .line 4780
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/StateMachine$LogRec;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4775
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 4784
    .end local v0    # "i":I
    .end local v1    # "lr":Lcom/sec/internal/ims/util/StateMachine$LogRec;
    :cond_1
    :goto_1
    :try_start_1
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mNetworkStatsOnPortThread:Landroid/os/HandlerThread;

    if-eqz v0, :cond_3

    .line 4786
    const-string/jumbo v0, "robolectric"

    sget-object v1, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 4787
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mNetworkStatsOnPortThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quitSafely()Z

    .line 4788
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mNetworkStatsOnPortThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->join()V

    .line 4790
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mNetworkStatsOnPortThread:Landroid/os/HandlerThread;

    .line 4791
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iput-object v1, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mNetworkStatsOnPortHandler:Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    .line 4794
    :cond_3
    goto :goto_2

    .line 4793
    :catch_0
    move-exception v0

    .line 4795
    :goto_2
    return-void

    .line 4771
    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method protected rejectModifyCallType(I)I
    .locals 5
    .param p1, "reason"    # I

    .line 4938
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isChn()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CMHK:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->SAMSUNG:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VODAFONE_CZ:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TELSTRA:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->ETISALAT_EG:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_2

    .line 4941
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v0

    .line 4943
    .local v0, "currentCallType":I
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModifyRequestedProfile:Lcom/sec/ims/volte2/data/CallProfile;

    if-nez v1, :cond_1

    .line 4944
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "ignoreModifyCallType(): mModifyRequestedProfile == null"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4946
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v2

    invoke-interface {v1, v2, p1}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->rejectModifyCallType(II)I

    move-result v1

    return v1

    .line 4949
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModifyRequestedProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v1}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v1

    .line 4950
    .local v1, "requestCallType":I
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ignoreModifyCallType() reqCallType: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", curCallType: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4953
    invoke-static {v0, v1}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isUpgradeCall(II)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 4954
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v3

    invoke-interface {v2, v3, v0, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->replyModifyCallType(IIII)I

    move-result v2

    return v2

    .line 4959
    .end local v0    # "currentCallType":I
    .end local v1    # "requestCallType":I
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "rejectModifyCallType() reason : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4960
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v1

    invoke-interface {v0, v1, p1}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->rejectModifyCallType(II)I

    move-result v0

    return v0
.end method

.method protected sendPSDailyInfo()V
    .locals 16

    .line 5114
    move-object/from16 v0, p0

    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 5115
    .local v1, "dayItem":Landroid/content/ContentValues;
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "CallTypeHistory["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$13900(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "]"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5116
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$13900(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-void

    .line 5118
    :cond_0
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$13900(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    const-string v3, ","

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 5119
    .local v2, "types":[Ljava/lang/String;
    const/4 v3, 0x0

    aget-object v5, v2, v3

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    .line 5120
    .local v5, "firstCallType":I
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v6}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$14300(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z

    move-result v6

    const/4 v7, 0x1

    if-nez v6, :cond_4

    .line 5121
    if-ne v5, v7, :cond_1

    .line 5122
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v8, "VSVO"

    invoke-virtual {v1, v8, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_0

    .line 5123
    :cond_1
    invoke-static {v5}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isVideoCall(I)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 5124
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v8, "VSVI"

    invoke-virtual {v1, v8, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_0

    .line 5125
    :cond_2
    invoke-static {v5}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isE911Call(I)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 5126
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v8, "VSEM"

    invoke-virtual {v1, v8, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 5128
    :cond_3
    :goto_0
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v8, "VSTC"

    invoke-virtual {v1, v8, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_2

    .line 5130
    :cond_4
    if-ne v5, v7, :cond_5

    .line 5131
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v8, "WSVO"

    invoke-virtual {v1, v8, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_1

    .line 5132
    :cond_5
    invoke-static {v5}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isVideoCall(I)Z

    move-result v6

    if-eqz v6, :cond_6

    .line 5133
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v8, "WSVI"

    invoke-virtual {v1, v8, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_1

    .line 5134
    :cond_6
    invoke-static {v5}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isE911Call(I)Z

    move-result v6

    if-eqz v6, :cond_7

    .line 5135
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v8, "WSEM"

    invoke-virtual {v1, v8, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 5137
    :cond_7
    :goto_1
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v8, "WSTC"

    invoke-virtual {v1, v8, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 5140
    :goto_2
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v6}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$2900(Lcom/sec/internal/ims/volte2/ImsCallSession;)I

    move-result v6

    const/16 v8, 0x8

    if-eq v6, v8, :cond_15

    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v6}, Lcom/sec/ims/volte2/data/CallProfile;->hasCSFBError()Z

    move-result v6

    if-nez v6, :cond_15

    .line 5141
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->isEPDGwhenCallEnd()Z

    move-result v6

    if-nez v6, :cond_e

    .line 5142
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v6}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v6

    invoke-static {v6}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isVideoCall(I)Z

    move-result v6

    if-eqz v6, :cond_8

    .line 5143
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v9, "VEVI"

    invoke-virtual {v1, v9, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_3

    .line 5144
    :cond_8
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v6}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v6

    invoke-static {v6}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isE911Call(I)Z

    move-result v6

    if-eqz v6, :cond_9

    .line 5145
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v9, "VEEM"

    invoke-virtual {v1, v9, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_3

    .line 5147
    :cond_9
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v9, "VEVO"

    invoke-virtual {v1, v9, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 5150
    :goto_3
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->isCallDrop()Z

    move-result v6

    if-eqz v6, :cond_d

    .line 5151
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v9, "VEFC"

    invoke-virtual {v1, v9, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 5152
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->getPreviousState()Lcom/sec/internal/ims/util/State;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/internal/ims/util/State;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->getPreviousStateByName(Ljava/lang/String;)Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v6

    sget-object v9, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->IncomingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-eq v6, v9, :cond_c

    .line 5153
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->getPreviousState()Lcom/sec/internal/ims/util/State;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/internal/ims/util/State;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->getPreviousStateByName(Ljava/lang/String;)Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v6

    sget-object v9, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->ReadyToCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-ne v6, v9, :cond_a

    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 5154
    invoke-virtual {v6}, Lcom/sec/ims/volte2/data/CallProfile;->isMTCall()Z

    move-result v6

    if-eqz v6, :cond_a

    goto :goto_4

    .line 5156
    :cond_a
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->getPreviousState()Lcom/sec/internal/ims/util/State;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/internal/ims/util/State;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->getPreviousStateByName(Ljava/lang/String;)Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v6

    sget-object v9, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->OutGoingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-eq v6, v9, :cond_b

    .line 5157
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->getPreviousState()Lcom/sec/internal/ims/util/State;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/internal/ims/util/State;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->getPreviousStateByName(Ljava/lang/String;)Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v6

    sget-object v9, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->AlertingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-eq v6, v9, :cond_b

    .line 5158
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->getPreviousState()Lcom/sec/internal/ims/util/State;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/internal/ims/util/State;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->getPreviousStateByName(Ljava/lang/String;)Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v6

    sget-object v9, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->ReadyToCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-ne v6, v9, :cond_d

    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 5159
    invoke-virtual {v6}, Lcom/sec/ims/volte2/data/CallProfile;->isMOCall()Z

    move-result v6

    if-eqz v6, :cond_d

    .line 5160
    :cond_b
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v9, "PSMO"

    invoke-virtual {v1, v9, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_5

    .line 5155
    :cond_c
    :goto_4
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v9, "PSMT"

    invoke-virtual {v1, v9, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 5164
    :cond_d
    :goto_5
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v9, "VETC"

    invoke-virtual {v1, v9, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto/16 :goto_9

    .line 5166
    :cond_e
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v6}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v6

    invoke-static {v6}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isVideoCall(I)Z

    move-result v6

    if-eqz v6, :cond_f

    .line 5167
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v9, "WEVI"

    invoke-virtual {v1, v9, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_6

    .line 5168
    :cond_f
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v6}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v6

    invoke-static {v6}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isE911Call(I)Z

    move-result v6

    if-eqz v6, :cond_10

    .line 5169
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v9, "WEEM"

    invoke-virtual {v1, v9, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_6

    .line 5171
    :cond_10
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v9, "WEVO"

    invoke-virtual {v1, v9, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 5174
    :goto_6
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->isCallDrop()Z

    move-result v6

    if-eqz v6, :cond_14

    .line 5175
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v9, "WEFC"

    invoke-virtual {v1, v9, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 5176
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->getPreviousState()Lcom/sec/internal/ims/util/State;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/internal/ims/util/State;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->getPreviousStateByName(Ljava/lang/String;)Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v6

    sget-object v9, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->IncomingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-eq v6, v9, :cond_13

    .line 5177
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->getPreviousState()Lcom/sec/internal/ims/util/State;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/internal/ims/util/State;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->getPreviousStateByName(Ljava/lang/String;)Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v6

    sget-object v9, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->ReadyToCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-ne v6, v9, :cond_11

    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 5178
    invoke-virtual {v6}, Lcom/sec/ims/volte2/data/CallProfile;->isMTCall()Z

    move-result v6

    if-eqz v6, :cond_11

    goto :goto_7

    .line 5180
    :cond_11
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->getPreviousState()Lcom/sec/internal/ims/util/State;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/internal/ims/util/State;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->getPreviousStateByName(Ljava/lang/String;)Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v6

    sget-object v9, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->OutGoingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-eq v6, v9, :cond_12

    .line 5181
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->getPreviousState()Lcom/sec/internal/ims/util/State;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/internal/ims/util/State;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->getPreviousStateByName(Ljava/lang/String;)Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v6

    sget-object v9, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->AlertingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-eq v6, v9, :cond_12

    .line 5182
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->getPreviousState()Lcom/sec/internal/ims/util/State;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/internal/ims/util/State;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->getPreviousStateByName(Ljava/lang/String;)Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v6

    sget-object v9, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->ReadyToCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-ne v6, v9, :cond_14

    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 5183
    invoke-virtual {v6}, Lcom/sec/ims/volte2/data/CallProfile;->isMOCall()Z

    move-result v6

    if-eqz v6, :cond_14

    .line 5184
    :cond_12
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v9, "VWMO"

    invoke-virtual {v1, v9, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_8

    .line 5179
    :cond_13
    :goto_7
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v9, "VWMT"

    invoke-virtual {v1, v9, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 5188
    :cond_14
    :goto_8
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v9, "WETC"

    invoke-virtual {v1, v9, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 5192
    :cond_15
    :goto_9
    const/4 v6, 0x6

    new-array v6, v6, [I

    .line 5193
    .local v6, "usedType":[I
    const/4 v9, 0x0

    .line 5194
    .local v9, "preCallType":I
    const/4 v10, 0x0

    .line 5195
    .local v10, "upgrade":Z
    const/4 v11, 0x0

    .line 5196
    .local v11, "dwgrade":Z
    array-length v12, v2

    move v13, v10

    move v10, v9

    move v9, v3

    .end local v9    # "preCallType":I
    .local v10, "preCallType":I
    .local v13, "upgrade":Z
    :goto_a
    if-ge v9, v12, :cond_1f

    aget-object v14, v2, v9

    .line 5197
    .local v14, "type":Ljava/lang/String;
    invoke-static {v14}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v15

    .line 5198
    .local v15, "curType":I
    const/4 v8, 0x2

    if-ne v15, v7, :cond_17

    .line 5199
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v7, "EXVO"

    invoke-virtual {v1, v7, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 5200
    if-ne v10, v8, :cond_16

    const/4 v11, 0x1

    .line 5201
    :cond_16
    const/4 v3, 0x1

    .line 5202
    .end local v10    # "preCallType":I
    .local v3, "preCallType":I
    const/4 v7, 0x0

    const/4 v8, 0x1

    aput v8, v6, v7

    move v10, v3

    goto :goto_b

    .line 5203
    .end local v3    # "preCallType":I
    .restart local v10    # "preCallType":I
    :cond_17
    move v3, v7

    invoke-static {v15}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isVideoCall(I)Z

    move-result v7

    if-eqz v7, :cond_19

    .line 5204
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const-string v8, "EXVI"

    invoke-virtual {v1, v8, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 5205
    if-ne v10, v3, :cond_18

    const/4 v13, 0x1

    .line 5206
    :cond_18
    const/4 v7, 0x2

    .line 5207
    .end local v10    # "preCallType":I
    .local v7, "preCallType":I
    aput v3, v6, v3

    move v10, v7

    goto :goto_b

    .line 5208
    .end local v7    # "preCallType":I
    .restart local v10    # "preCallType":I
    :cond_19
    invoke-static {v15}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isE911Call(I)Z

    move-result v7

    if-eqz v7, :cond_1a

    .line 5209
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const-string v3, "EXEM"

    invoke-virtual {v1, v3, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 5210
    const/4 v3, 0x1

    aput v3, v6, v8

    goto :goto_b

    .line 5211
    :cond_1a
    invoke-static {v15}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isTtyCall(I)Z

    move-result v7

    if-eqz v7, :cond_1b

    .line 5212
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const-string v8, "EXTY"

    invoke-virtual {v1, v8, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 5213
    const/4 v7, 0x3

    aput v3, v6, v7

    goto :goto_b

    .line 5214
    :cond_1b
    invoke-static {v15}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isRttCall(I)Z

    move-result v7

    if-eqz v7, :cond_1c

    .line 5215
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const-string v8, "EXRT"

    invoke-virtual {v1, v8, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 5216
    const/4 v7, 0x4

    aput v3, v6, v7

    .line 5219
    :cond_1c
    :goto_b
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v3}, Lcom/sec/ims/volte2/data/CallProfile;->isConferenceCall()Z

    move-result v3

    if-eqz v3, :cond_1e

    .line 5220
    invoke-static {v15}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isVideoCall(I)Z

    move-result v3

    if-eqz v3, :cond_1d

    .line 5221
    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const-string v8, "EXVC"

    invoke-virtual {v1, v8, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_c

    .line 5223
    :cond_1d
    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const-string v8, "EXAC"

    invoke-virtual {v1, v8, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 5225
    :goto_c
    const/4 v7, 0x5

    aput v3, v6, v7

    .line 5196
    .end local v14    # "type":Ljava/lang/String;
    .end local v15    # "curType":I
    :cond_1e
    add-int/lit8 v9, v9, 0x1

    const/4 v3, 0x0

    const/4 v7, 0x1

    const/16 v8, 0x8

    goto/16 :goto_a

    .line 5229
    :cond_1f
    const/4 v3, 0x0

    .line 5230
    .local v3, "usedAll":I
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_d
    array-length v8, v6

    if-ge v7, v8, :cond_21

    .line 5231
    aget v8, v6, v7

    const/4 v9, 0x1

    if-ne v8, v9, :cond_20

    add-int/lit8 v3, v3, 0x1

    .line 5230
    :cond_20
    add-int/lit8 v7, v7, 0x1

    goto :goto_d

    .line 5233
    .end local v7    # "i":I
    :cond_21
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const-string v8, "EXTC"

    invoke-virtual {v1, v8, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 5234
    if-eqz v13, :cond_22

    const/4 v7, 0x1

    goto :goto_e

    :cond_22
    const/4 v7, 0x0

    :goto_e
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const-string v8, "UPCT"

    invoke-virtual {v1, v8, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 5235
    if-eqz v11, :cond_23

    const/4 v7, 0x1

    goto :goto_f

    :cond_23
    const/4 v7, 0x0

    :goto_f
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const-string v8, "DWCT"

    invoke-virtual {v1, v8, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 5237
    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v7}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$2900(Lcom/sec/internal/ims/volte2/ImsCallSession;)I

    move-result v7

    const-string v8, "SRCT"

    const/16 v9, 0x8

    if-ne v7, v9, :cond_24

    .line 5238
    const/4 v7, 0x1

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v1, v8, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_10

    .line 5240
    :cond_24
    const/4 v7, 0x0

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v1, v8, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 5242
    :goto_10
    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v7}, Lcom/sec/ims/volte2/data/CallProfile;->hasCSFBError()Z

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const-string v8, "CFCT"

    invoke-virtual {v1, v8, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 5244
    const/4 v7, 0x1

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const-string/jumbo v8, "overwrite_mode"

    invoke-virtual {v1, v8, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 5245
    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v7}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v7

    iget-object v8, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "DRPT, storeLogToAgent["

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/content/ContentValues;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v7, v8, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 5246
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession;->mContext:Landroid/content/Context;

    const-string v8, "DRPT"

    invoke-static {v4, v7, v8, v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->storeLogToAgent(ILandroid/content/Context;Ljava/lang/String;Landroid/content/ContentValues;)V

    .line 5247
    return-void
.end method

.method protected sendPSDataInfo(Landroid/content/ContentValues;)V
    .locals 8
    .param p1, "psItem"    # Landroid/content/ContentValues;

    .line 5005
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$14000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x1e

    if-le v1, v2, :cond_0

    .line 5006
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$14000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$14000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    sub-int/2addr v3, v2

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$14000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$14000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v1

    .line 5005
    :goto_0
    invoke-static {v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$14002(Lcom/sec/internal/ims/volte2/ImsCallSession;Ljava/lang/String;)Ljava/lang/String;

    .line 5007
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$200(Lcom/sec/internal/ims/volte2/ImsCallSession;)J

    move-result-wide v3

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x3e8

    div-long/2addr v1, v3

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$14102(Lcom/sec/internal/ims/volte2/ImsCallSession;J)J

    .line 5009
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->isMTCall()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 5010
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getIncomingInviteRawSip()Ljava/lang/String;

    move-result-object v0

    .line 5011
    .local v0, "mtInvite":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 5012
    const-string v2, "\r\n"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 5013
    .local v2, "lines":[Ljava/lang/String;
    array-length v3, v2

    move v4, v1

    :goto_1
    if-ge v4, v3, :cond_2

    aget-object v5, v2, v4

    .line 5014
    .local v5, "line":Ljava/lang/String;
    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    const-string/jumbo v7, "user-agent"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 5015
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v3, v5}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$14202(Lcom/sec/internal/ims/volte2/ImsCallSession;Ljava/lang/String;)Ljava/lang/String;

    .line 5016
    goto :goto_2

    .line 5013
    .end local v5    # "line":Ljava/lang/String;
    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 5022
    .end local v0    # "mtInvite":Ljava/lang/String;
    .end local v2    # "lines":[Ljava/lang/String;
    :cond_2
    :goto_2
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$14200(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 5023
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    const-string v2, "e"

    invoke-static {v0, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$14202(Lcom/sec/internal/ims/volte2/ImsCallSession;Ljava/lang/String;)Ljava/lang/String;

    goto :goto_3

    .line 5025
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$14200(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v2, "samsung"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 5026
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    const-string/jumbo v2, "s"

    invoke-static {v0, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$14202(Lcom/sec/internal/ims/volte2/ImsCallSession;Ljava/lang/String;)Ljava/lang/String;

    goto :goto_3

    .line 5027
    :cond_4
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$14200(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v2, "lg"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 5028
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    const-string v2, "l"

    invoke-static {v0, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$14202(Lcom/sec/internal/ims/volte2/ImsCallSession;Ljava/lang/String;)Ljava/lang/String;

    goto :goto_3

    .line 5029
    :cond_5
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$14200(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v2, "apple"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 5030
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    const-string v2, "a"

    invoke-static {v0, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$14202(Lcom/sec/internal/ims/volte2/ImsCallSession;Ljava/lang/String;)Ljava/lang/String;

    goto :goto_3

    .line 5031
    :cond_6
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$14200(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v2, "huawei"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 5032
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    const-string v2, "h"

    invoke-static {v0, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$14202(Lcom/sec/internal/ims/volte2/ImsCallSession;Ljava/lang/String;)Ljava/lang/String;

    goto :goto_3

    .line 5034
    :cond_7
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    const-string v2, "o"

    invoke-static {v0, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$14202(Lcom/sec/internal/ims/volte2/ImsCallSession;Ljava/lang/String;)Ljava/lang/String;

    .line 5038
    :goto_3
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$14000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "SPFW"

    invoke-virtual {p1, v2, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 5039
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->isMOCall()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v2, "MOMT"

    invoke-virtual {p1, v2, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 5040
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v2, "TYPE"

    invoke-virtual {p1, v2, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 5041
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->isConferenceCall()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 5042
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v0

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isVideoCall(I)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 5043
    const/4 v0, 0x6

    .line 5044
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 5043
    invoke-virtual {p1, v2, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_4

    .line 5046
    :cond_8
    const/4 v0, 0x5

    .line 5047
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 5046
    invoke-virtual {p1, v2, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 5050
    :cond_9
    :goto_4
    nop

    .line 5051
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->getPreviousState()Lcom/sec/internal/ims/util/State;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/State;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->getPreviousStateByName(Ljava/lang/String;)Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->ordinal()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 5050
    const-string v2, "STAT"

    invoke-virtual {p1, v2, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 5052
    nop

    .line 5053
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$14100(Lcom/sec/internal/ims/volte2/ImsCallSession;)J

    move-result-wide v2

    const-wide/32 v4, 0xf423f

    cmp-long v0, v2, v4

    if-lez v0, :cond_a

    const v0, 0xf423f

    goto :goto_5

    :cond_a
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$14100(Lcom/sec/internal/ims/volte2/ImsCallSession;)J

    move-result-wide v2

    long-to-int v0, v2

    :goto_5
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 5052
    const-string v2, "CTME"

    invoke-virtual {p1, v2, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 5054
    iget v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v2, "FLCD"

    invoke-virtual {p1, v2, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 5056
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->isDowngradedVideoCall()Z

    move-result v0

    const/4 v2, 0x2

    const-string v3, "DWGD"

    const/4 v4, 0x1

    if-eqz v0, :cond_d

    .line 5057
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$7400(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 5058
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v3, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_6

    .line 5059
    :cond_b
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$100(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z

    move-result v0

    if-nez v0, :cond_c

    .line 5060
    const/4 v0, 0x3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v3, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_6

    .line 5062
    :cond_c
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v3, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_6

    .line 5065
    :cond_d
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v3, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 5068
    :goto_6
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$14200(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "REIF"

    invoke-virtual {p1, v3, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 5069
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$5300(Lcom/sec/internal/ims/volte2/ImsCallSession;)Lcom/sec/internal/ims/util/os/ITelephonyManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->isNetworkRoaming()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v3, "ROAM"

    invoke-virtual {p1, v3, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 5071
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->isEPDGwhenCallEnd()Z

    move-result v0

    const-string v3, "PSCS"

    const-string v5, "EPDG"

    if-eqz v0, :cond_e

    .line 5072
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v5, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 5073
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v3, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_7

    .line 5075
    :cond_e
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v5, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 5076
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v3, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 5079
    :goto_7
    const v0, 0x30000022

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ":"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$13900(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 5080
    invoke-static {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$14100(Lcom/sec/internal/ims/volte2/ImsCallSession;)J

    move-result-wide v3

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->isCallDrop()Z

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$2900(Lcom/sec/internal/ims/volte2/ImsCallSession;)I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 5079
    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 5081
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->isCallDrop()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 5082
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mContext:Landroid/content/Context;

    const-string v2, "PSCI"

    invoke-static {v0, v1, v2, p1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->storeLogToAgent(ILandroid/content/Context;Ljava/lang/String;Landroid/content/ContentValues;)V

    .line 5083
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "PSCI, storeLogToAgent["

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/content/ContentValues;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5084
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mContext:Landroid/content/Context;

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->requestToSendStoredLog(ILandroid/content/Context;Ljava/lang/String;)V

    .line 5086
    :cond_f
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendPSDailyInfo()V

    .line 5088
    return-void
.end method

.method protected setPreviousState(Lcom/sec/internal/ims/util/State;)V
    .locals 0
    .param p1, "state"    # Lcom/sec/internal/ims/util/State;

    .line 4837
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mPrevState:Lcom/sec/internal/ims/util/State;

    .line 4838
    return-void
.end method

.method protected transferCall(Ljava/lang/String;Ljava/lang/String;)V
    .locals 7
    .param p1, "msisdn"    # Ljava/lang/String;
    .param p2, "deviceId"    # Ljava/lang/String;

    .line 4964
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v1, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v1}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v1

    invoke-virtual {v0, p1, p2, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->buildUri(Ljava/lang/String;Ljava/lang/String;I)Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    .line 4965
    .local v0, "uri":Lcom/sec/ims/util/ImsUri;
    if-nez v0, :cond_1

    .line 4966
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "uri is null"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4967
    const/16 v1, 0x45f

    const-string v2, "call transfer failed"

    invoke-virtual {p0, v1, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnError(ILjava/lang/String;)V

    .line 4969
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$8000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 4970
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v2, 0x47

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(I)V

    .line 4972
    :cond_0
    return-void

    .line 4974
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v2

    invoke-virtual {v0}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->transferCall(ILjava/lang/String;)I

    .line 4975
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    const/4 v2, 0x1

    iput-boolean v2, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mTransferRequested:Z

    .line 4977
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 4978
    .local v1, "tfItem":Landroid/content/ContentValues;
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    const-string v4, "MDTC"

    if-eqz v3, :cond_2

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v3}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/settings/ImsProfile;->isSoftphoneEnabled()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 4979
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v3

    const-string/jumbo v5, "transferCall for Softphone"

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4980
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 4981
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "MDSF"

    invoke-virtual {v1, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_0

    .line 4983
    :cond_2
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "transferCall for Jansky ["

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v6}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$7100(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v6, "]"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4984
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$7100(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 4985
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 4986
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "MDJK"

    invoke-virtual {v1, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 4987
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v3, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$7102(Lcom/sec/internal/ims/volte2/ImsCallSession;Z)Z

    .line 4990
    :cond_3
    :goto_0
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string/jumbo v3, "overwrite_mode"

    invoke-virtual {v1, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 4991
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mContext:Landroid/content/Context;

    const-string v4, "DRPT"

    invoke-static {v2, v3, v4, v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->storeLogToAgent(ILandroid/content/Context;Ljava/lang/String;Landroid/content/ContentValues;)V

    .line 4992
    return-void
.end method

.method protected unhandledMessage(Landroid/os/Message;)V
    .locals 18
    .param p1, "msg"    # Landroid/os/Message;

    .line 4268
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[ANY_STATE] unhandledMessage "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v1, Landroid/os/Message;->what:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4269
    iget v2, v1, Landroid/os/Message;->what:I

    const/16 v3, 0x4b1

    const/4 v4, -0x1

    const/16 v5, 0xb

    const-string v6, ","

    const-string v7, ""

    const/4 v8, 0x4

    const/4 v9, 0x3

    const/4 v10, 0x0

    const/4 v11, 0x1

    if-eq v2, v11, :cond_42

    const/16 v12, 0x34

    const/16 v13, 0x64

    if-eq v2, v12, :cond_3d

    if-eq v2, v13, :cond_3c

    const/16 v6, 0x12f

    if-eq v2, v6, :cond_3b

    const/16 v6, 0x190

    if-eq v2, v6, :cond_38

    const/16 v6, 0x258

    if-eq v2, v6, :cond_36

    const/16 v6, 0x1388

    if-eq v2, v6, :cond_30

    if-eq v2, v9, :cond_1b

    if-eq v2, v8, :cond_3

    const/16 v3, 0x5d

    if-eq v2, v3, :cond_2

    const/16 v3, 0x5e

    if-eq v2, v3, :cond_0

    const/16 v3, 0x132

    if-eq v2, v3, :cond_3b

    const/16 v3, 0x133

    if-eq v2, v3, :cond_3b

    .line 4740
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[ANY_STATE] msg:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v1, Landroid/os/Message;->what:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " ignored !!!"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_10

    .line 4664
    :cond_0
    iget-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Landroid/os/Bundle;

    .line 4665
    .local v2, "bundle":Landroid/os/Bundle;
    const-string/jumbo v3, "status"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v4

    const-string v5, "dcs"

    invoke-virtual {v2, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v5

    .line 4666
    const-string v6, "data"

    invoke-virtual {v2, v6}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object v6

    .line 4665
    invoke-virtual {v0, v4, v5, v6}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnUssdIndication(II[B)V

    .line 4667
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "USSD indi, change status="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4668
    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_1

    .line 4670
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mInCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$InCall;

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    goto/16 :goto_10

    .line 4672
    :cond_1
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mEndingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$EndingCall;

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    .line 4673
    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(I)V

    .line 4675
    goto/16 :goto_10

    .line 4660
    .end local v2    # "bundle":Landroid/os/Bundle;
    :cond_2
    iget v2, v1, Landroid/os/Message;->arg1:I

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnUssdResponse(I)V

    .line 4661
    goto/16 :goto_10

    .line 4521
    :cond_3
    iget-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/ims/util/SipError;

    .line 4522
    .local v2, "err":Lcom/sec/ims/util/SipError;
    iget v3, v1, Landroid/os/Message;->arg1:I

    .line 4524
    .local v3, "retryAfter":I
    invoke-virtual {v2}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v4

    iput v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    .line 4525
    invoke-virtual {v2}, Lcom/sec/ims/util/SipError;->getReason()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_4

    goto :goto_0

    :cond_4
    invoke-virtual {v2}, Lcom/sec/ims/util/SipError;->getReason()Ljava/lang/String;

    move-result-object v7

    :goto_0
    iput-object v7, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    .line 4527
    iget v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    const/16 v5, 0x3e9

    if-ne v4, v5, :cond_5

    .line 4528
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[ANY_STATE] Client error: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 4530
    :cond_5
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[ANY_STATE] Unexpected ErrorCode: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ": errorMessage "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4534
    :goto_1
    iget v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    const/16 v5, 0x193

    if-ne v4, v5, :cond_6

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    .line 4535
    const-string v6, "Call switch failed"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 4536
    const/16 v4, 0x455

    const-string v5, "Call switch failed"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnError(ILjava/lang/String;)V

    .line 4538
    goto/16 :goto_10

    .line 4541
    :cond_6
    iget v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    const/16 v6, 0xc

    const/16 v7, 0x25b

    if-ne v4, v6, :cond_8

    iget v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    .line 4542
    invoke-static {v4}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isCSFBbySIPErrorCode(I)Z

    move-result v4

    if-eqz v4, :cond_8

    .line 4543
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v6, :cond_8

    .line 4544
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v4}, Lcom/sec/ims/volte2/data/CallProfile;->getOriginatingUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v4

    if-eqz v4, :cond_7

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    if-eqz v4, :cond_7

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    .line 4545
    invoke-virtual {v4}, Lcom/sec/ims/ImsRegistration;->getPreferredImpu()Lcom/sec/ims/util/NameAddr;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/ims/util/NameAddr;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v4

    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 4546
    invoke-virtual {v6}, Lcom/sec/ims/volte2/data/CallProfile;->getOriginatingUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v6

    invoke-virtual {v4, v6}, Lcom/sec/ims/util/ImsUri;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_7

    .line 4548
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v4

    const-string v6, "[ANY_STATE] no CSFB USSD for virtual line."

    invoke-static {v4, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4549
    iput v7, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    goto :goto_2

    .line 4553
    :cond_7
    iput v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    .line 4558
    :cond_8
    :goto_2
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getGcfPref()Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_a

    .line 4560
    iget v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    const/16 v6, 0x1f7

    if-eq v4, v6, :cond_9

    const/16 v6, 0x1f8

    if-ne v4, v6, :cond_a

    .line 4562
    :cond_9
    const/16 v4, 0x3e8

    iput v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    .line 4566
    :cond_a
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->STARHUB:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v6, :cond_b

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->SMARTFREN:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v6, :cond_b

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->AIS:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v6, :cond_c

    .line 4567
    :cond_b
    iget v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    const/16 v6, 0x1e0

    if-ne v4, v6, :cond_c

    .line 4568
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v4

    const-string v6, "[ANY_STATE] TEMPORARILY_UNAVAILABLE -> REQUEST_TIMEOUT"

    invoke-static {v4, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4570
    const/16 v4, 0x198

    iput v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    .line 4574
    :cond_c
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v6, :cond_d

    .line 4575
    iget v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    sget-object v6, Lcom/sec/internal/ims/util/SipErrorBase;->DECLINE:Lcom/sec/ims/util/SipError;

    invoke-virtual {v6}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v6

    if-ne v4, v6, :cond_d

    .line 4576
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v4}, Lcom/sec/ims/volte2/data/CallProfile;->getOriginatingUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v4

    if-eqz v4, :cond_d

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    if-eqz v4, :cond_d

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    .line 4577
    invoke-virtual {v4}, Lcom/sec/ims/ImsRegistration;->getPreferredImpu()Lcom/sec/ims/util/NameAddr;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/ims/util/NameAddr;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v4

    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 4578
    invoke-virtual {v6}, Lcom/sec/ims/volte2/data/CallProfile;->getOriginatingUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v6

    invoke-virtual {v4, v6}, Lcom/sec/ims/util/ImsUri;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_d

    .line 4580
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v4

    const-string v6, "[ANY_STATE] no CSFB for virtual line."

    invoke-static {v4, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4581
    const/16 v4, 0x96d

    iput v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    .line 4585
    :cond_d
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v6, :cond_e

    .line 4586
    iget v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    if-ne v4, v5, :cond_e

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    .line 4587
    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    const-string/jumbo v6, "simultaneous call limit has already been reached"

    invoke-virtual {v4, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_e

    .line 4589
    const/16 v4, 0x9ce

    iput v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    .line 4592
    :cond_e
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v6, :cond_14

    .line 4593
    iget v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    if-ne v4, v5, :cond_f

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    .line 4594
    const-string v6, "Service not allowed in this location"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_f

    .line 4596
    const/16 v4, 0xbbb

    iput v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    goto :goto_3

    .line 4599
    :cond_f
    iget v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    const/16 v6, 0x1f7

    if-ne v4, v6, :cond_10

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    .line 4600
    const-string v6, "Emergency calls over WiFi not allowed in this location"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_10

    .line 4602
    const/16 v4, 0xbc0

    iput v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    .line 4606
    :cond_10
    :goto_3
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    if-eqz v4, :cond_14

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    .line 4607
    invoke-virtual {v4}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/ims/settings/ImsProfile;->isSoftphoneEnabled()Z

    move-result v4

    if-eqz v4, :cond_14

    .line 4608
    iget v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    if-ne v4, v7, :cond_11

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    .line 4609
    const-string v6, "Secondary device already in use"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_11

    .line 4611
    const/16 v4, 0xbbe

    iput v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    goto :goto_4

    .line 4612
    :cond_11
    iget v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    const/16 v6, 0x1e0

    if-ne v4, v6, :cond_12

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    .line 4614
    const-string v6, "You have an active call on another soft phone that must complete before you can use this soft phone"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_12

    .line 4618
    const/16 v4, 0xbbf

    iput v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    goto :goto_4

    .line 4619
    :cond_12
    iget v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    if-ne v4, v5, :cond_14

    .line 4620
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    const-string v6, "Service not allowed in this location"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_13

    .line 4622
    const/16 v4, 0xbbc

    iput v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    goto :goto_4

    .line 4624
    :cond_13
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    const-string v6, "Simultaneous call limit has already been reached"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_14

    .line 4626
    const/16 v4, 0xbbd

    iput v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    .line 4632
    :cond_14
    :goto_4
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->KDDI:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v6, :cond_15

    if-lez v3, :cond_15

    .line 4633
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iput-boolean v11, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRetryInprogress:Z

    .line 4636
    :cond_15
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v4}, Lcom/sec/internal/ims/util/Mno;->isTmobile()Z

    move-result v4

    if-eqz v4, :cond_16

    iget v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    if-ne v4, v7, :cond_16

    .line 4637
    const/16 v4, 0x1e6

    iput v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    .line 4640
    :cond_16
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v4}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v4

    if-eqz v4, :cond_18

    .line 4641
    iget v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    const/16 v6, 0x1f3

    if-ne v4, v6, :cond_17

    .line 4642
    const/16 v4, 0x836

    iput v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    goto :goto_5

    .line 4643
    :cond_17
    const/16 v6, 0x2c5

    if-ne v4, v6, :cond_18

    .line 4644
    const/16 v4, 0x45a

    iput v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    .line 4648
    :cond_18
    :goto_5
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getMdecType()I

    move-result v4

    const/4 v6, 0x2

    if-ne v4, v6, :cond_19

    iget v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    if-ne v4, v5, :cond_19

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    .line 4650
    const-string v5, "SD_NOT_REGISTERED"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_19

    .line 4651
    const/16 v4, 0x194

    iput v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    .line 4654
    :cond_19
    iget v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    if-lez v3, :cond_1a

    move v10, v3

    :cond_1a
    invoke-virtual {v0, v4, v5, v10}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnError(ILjava/lang/String;I)V

    .line 4655
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mEndingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$EndingCall;

    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    .line 4656
    iget v4, v1, Landroid/os/Message;->arg1:I

    iget v5, v1, Landroid/os/Message;->arg2:I

    invoke-virtual {v0, v9, v4, v5}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(III)V

    .line 4657
    goto/16 :goto_10

    .line 4403
    .end local v2    # "err":Lcom/sec/ims/util/SipError;
    .end local v3    # "retryAfter":I
    :cond_1b
    iget-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz v2, :cond_2f

    iget-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    instance-of v2, v2, Ljava/lang/String;

    if-eqz v2, :cond_2f

    .line 4404
    iget-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iput-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    .line 4406
    const/4 v2, 0x0

    .line 4408
    .local v2, "hasCallEndReason":Z
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ENDED Reason "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4409
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v3, v4, :cond_1f

    .line 4410
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    const-string v4, "call completion elsewhere"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1c

    .line 4411
    const/4 v2, 0x1

    .line 4412
    const/16 v3, 0x9c8

    iput v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    goto/16 :goto_7

    .line 4413
    :cond_1c
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    const-string v4, "another device sent all devices busy response"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1d

    .line 4415
    const/4 v2, 0x1

    .line 4416
    const/16 v3, 0x9c9

    iput v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    goto/16 :goto_7

    .line 4417
    :cond_1d
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    const-string v4, "call has been pulled by another device"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1e

    .line 4419
    const/4 v2, 0x1

    .line 4420
    const/16 v3, 0x9ca

    iput v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    goto/16 :goto_7

    .line 4421
    :cond_1e
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    const-string v4, "deregistered"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2b

    .line 4422
    iget-boolean v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mTryingReceived:Z

    if-nez v3, :cond_2b

    .line 4423
    const/4 v2, 0x1

    .line 4424
    const/16 v3, 0x6a5

    iput v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    goto/16 :goto_7

    .line 4428
    :cond_1f
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    const-string v5, "call completed elsewhere"

    if-ne v3, v4, :cond_23

    .line 4429
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    invoke-virtual {v5, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_20

    .line 4431
    const/4 v2, 0x1

    .line 4432
    const/16 v3, 0xbc2

    iput v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    .line 4441
    :cond_20
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    if-eqz v3, :cond_2b

    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    .line 4442
    invoke-virtual {v3}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/settings/ImsProfile;->isSoftphoneEnabled()Z

    move-result v3

    if-eqz v3, :cond_2b

    .line 4443
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    const-string v4, "call has been transferred to another device"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_21

    .line 4446
    const/4 v2, 0x1

    .line 4447
    const/16 v3, 0xbba

    iput v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    goto/16 :goto_7

    .line 4450
    :cond_21
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    const-string/jumbo v4, "service not allowed in this location"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_22

    .line 4453
    const/4 v2, 0x1

    .line 4454
    const/16 v3, 0xbbc

    iput v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    goto/16 :goto_7

    .line 4457
    :cond_22
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    invoke-virtual {v5, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2b

    .line 4460
    const/4 v2, 0x1

    .line 4461
    const/16 v3, 0xbb9

    iput v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    goto/16 :goto_7

    .line 4465
    :cond_23
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->MDMN:Lcom/sec/internal/ims/util/Mno;

    if-ne v3, v4, :cond_26

    .line 4466
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    const-string/jumbo v4, "push_to_master"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_24

    .line 4467
    const/4 v2, 0x1

    .line 4468
    const/16 v3, 0xfa2

    iput v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    goto/16 :goto_7

    .line 4469
    :cond_24
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    const-string v4, "MDMN_PULL_BY_PRIMARY"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_25

    .line 4470
    const/4 v2, 0x1

    .line 4471
    const/16 v3, 0x1777

    iput v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    goto/16 :goto_7

    .line 4472
    :cond_25
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    const-string v4, "MDMN_PULL_BY_SECONDARY"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2b

    .line 4473
    const/4 v2, 0x1

    .line 4474
    const/16 v3, 0x1778

    iput v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    goto :goto_7

    .line 4476
    :cond_26
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->IncomingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-ne v3, v4, :cond_2a

    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    .line 4477
    invoke-static {v3, v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$13700(Lcom/sec/internal/ims/volte2/ImsCallSession;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2a

    .line 4478
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    invoke-virtual {v5, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_29

    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    .line 4479
    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_27

    goto :goto_6

    .line 4484
    :cond_27
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    const-string v4, "busy everywhere"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_28

    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    .line 4485
    const-string v4, "declined"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2b

    .line 4486
    :cond_28
    const/4 v2, 0x1

    .line 4487
    const/16 v3, 0xbc1

    iput v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    goto :goto_7

    .line 4480
    :cond_29
    :goto_6
    const/4 v2, 0x1

    .line 4481
    const/16 v3, 0xbc2

    iput v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    goto :goto_7

    .line 4489
    :cond_2a
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->TELSTRA:Lcom/sec/internal/ims/util/Mno;

    if-ne v3, v4, :cond_2b

    .line 4490
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    const-string v4, "RTP Timeout"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2b

    .line 4491
    const/4 v2, 0x1

    .line 4492
    const/16 v3, 0x579

    iput v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    .line 4497
    :cond_2b
    :goto_7
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    const-string v4, "RTP Timeout"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_2c

    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    .line 4498
    const-string v4, "RTCP timeout"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_2c

    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    .line 4499
    const-string v4, "RTP-RTCP Timeout"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2d

    .line 4500
    :cond_2c
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v3, v11}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$13202(Lcom/sec/internal/ims/volte2/ImsCallSession;Z)Z

    .line 4501
    const/16 v3, 0x579

    iput v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    .line 4504
    :cond_2d
    if-ne v2, v11, :cond_2e

    .line 4505
    iget v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnError(ILjava/lang/String;)V

    goto :goto_8

    .line 4507
    :cond_2e
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$13200(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z

    move-result v3

    if-nez v3, :cond_2f

    .line 4509
    new-instance v3, Lcom/sec/internal/ims/util/SipReason;

    const/16 v4, 0xd2

    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    new-array v6, v10, [Ljava/lang/String;

    const-string v8, "SIP"

    invoke-direct {v3, v8, v4, v5, v6}, Lcom/sec/internal/ims/util/SipReason;-><init>(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    iput-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sipReason:Lcom/sec/internal/ims/util/SipReason;

    .line 4510
    const/16 v3, 0xd2

    iput v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    .line 4511
    iput-object v7, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    .line 4516
    .end local v2    # "hasCallEndReason":Z
    :cond_2f
    :goto_8
    invoke-virtual/range {p0 .. p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->deferMessage(Landroid/os/Message;)V

    .line 4517
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mEndingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$EndingCall;

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    .line 4518
    goto/16 :goto_10

    .line 4271
    :cond_30
    iget v2, v1, Landroid/os/Message;->arg1:I

    .line 4272
    .local v2, "qci":I
    if-ne v2, v11, :cond_55

    .line 4273
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v6}, Lcom/sec/internal/ims/util/Mno;->isChn()Z

    move-result v6

    if-nez v6, :cond_31

    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v12, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v6, v12, :cond_32

    :cond_31
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v6}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$5200(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z

    move-result v6

    if-eqz v6, :cond_32

    .line 4274
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "Delaying CSFB is InProgress. Ignore DBR lost"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4275
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v3, v10}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$5202(Lcom/sec/internal/ims/volte2/ImsCallSession;Z)Z

    .line 4276
    goto/16 :goto_10

    .line 4279
    :cond_32
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVoiceBearerState:I

    if-eq v6, v9, :cond_33

    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v9, Lcom/sec/internal/ims/util/Mno;->SWISSCOM:Lcom/sec/internal/ims/util/Mno;

    if-ne v6, v9, :cond_33

    .line 4280
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "Audio dedicated bearer is re-established. Ignore DBR lost"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4281
    goto/16 :goto_10

    .line 4284
    :cond_33
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v6, v5}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSipReasonFromUserReason(I)Lcom/sec/internal/ims/util/SipReason;

    move-result-object v6

    iput-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sipReason:Lcom/sec/internal/ims/util/SipReason;

    .line 4286
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v9, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v9}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v9

    iget v12, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    iget-object v13, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sipReason:Lcom/sec/internal/ims/util/SipReason;

    invoke-interface {v6, v9, v12, v13}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->endCall(IILcom/sec/internal/ims/util/SipReason;)I

    move-result v6

    if-gez v6, :cond_34

    .line 4287
    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    new-instance v6, Lcom/sec/ims/util/SipError;

    invoke-direct {v6, v3, v7}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    invoke-virtual {v5, v8, v10, v4, v6}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 4289
    goto/16 :goto_10

    .line 4292
    :cond_34
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v4, v11}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$2802(Lcom/sec/internal/ims/volte2/ImsCallSession;I)I

    .line 4293
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v4, v5}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$2902(Lcom/sec/internal/ims/volte2/ImsCallSession;I)I

    .line 4296
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->KDDI:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v5, :cond_35

    .line 4297
    const/16 v3, 0xa8b

    iput v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    goto :goto_9

    .line 4299
    :cond_35
    iput v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    .line 4301
    :goto_9
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mEndingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$EndingCall;

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    .line 4302
    goto/16 :goto_10

    .line 4726
    .end local v2    # "qci":I
    :cond_36
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->getCurrentState()Lcom/sec/internal/ims/util/IState;

    move-result-object v2

    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mInCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$InCall;

    if-ne v2, v3, :cond_37

    .line 4727
    invoke-virtual {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$InCall;->enter()V

    goto/16 :goto_10

    .line 4729
    :cond_37
    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    .line 4731
    goto/16 :goto_10

    .line 4707
    :cond_38
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    if-eqz v2, :cond_3a

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 4708
    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v2

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isVideoCall(I)Z

    move-result v2

    if-eqz v2, :cond_3a

    .line 4709
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[ANY_STATE] msg: ON_EPDG_CONNECTION_CHANGED "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v1, Landroid/os/Message;->arg1:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4710
    iget v2, v1, Landroid/os/Message;->arg1:I

    if-ne v2, v11, :cond_39

    .line 4712
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->stopNetworkStatsOnPorts()V

    goto :goto_a

    .line 4715
    :cond_39
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->startNetworkStatsOnPorts()V

    .line 4718
    :cond_3a
    :goto_a
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$13800(Lcom/sec/internal/ims/volte2/ImsCallSession;)V

    .line 4719
    goto/16 :goto_10

    .line 4735
    :cond_3b
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    new-instance v3, Lcom/sec/ims/util/SipError;

    const/16 v5, 0x44f

    const-string v6, "Tlte_911fail"

    invoke-direct {v3, v5, v6}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    invoke-virtual {v2, v8, v10, v4, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 4738
    goto/16 :goto_10

    .line 4722
    :cond_3c
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->forceNotifyCurrentCodec()V

    .line 4723
    goto/16 :goto_10

    .line 4679
    :cond_3d
    iget-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Landroid/os/Bundle;

    .line 4680
    .local v2, "bundle":Landroid/os/Bundle;
    const-string/jumbo v3, "profile"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v3

    check-cast v3, Lcom/sec/ims/volte2/data/CallProfile;

    .line 4682
    .local v3, "profile":Lcom/sec/ims/volte2/data/CallProfile;
    if-nez v3, :cond_41

    .line 4683
    const-string v4, "cause"

    invoke-virtual {v2, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v4

    .line 4684
    .local v4, "cause":I
    if-ne v4, v13, :cond_3e

    .line 4685
    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v5}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v5

    const-string v7, "SRVCC HO STARTED"

    invoke-static {v5, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4686
    const v5, 0x30000011

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v6}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 4687
    iput-boolean v11, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->srvccStarted:Z

    goto/16 :goto_b

    .line 4688
    :cond_3e
    const/16 v5, 0xc8

    if-ne v4, v5, :cond_3f

    .line 4689
    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v5}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v5

    const-string v7, "SRVCC HO SUCCESS"

    invoke-static {v5, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4690
    const v5, 0x30000012

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v6}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 4691
    iput-boolean v10, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->srvccStarted:Z

    goto :goto_b

    .line 4692
    :cond_3f
    const/16 v5, 0x1e7

    if-ne v4, v5, :cond_40

    .line 4693
    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v5}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v5

    const-string v7, "SRVCC HO FAILURE OR CANCELED"

    invoke-static {v5, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4694
    const v5, 0x30000013

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v6}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 4695
    iput-boolean v10, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->srvccStarted:Z

    .line 4696
    new-instance v5, Lcom/sec/internal/ims/util/SipReason;

    .line 4697
    const-string/jumbo v6, "reasonText"

    invoke-virtual {v2, v6}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-array v7, v10, [Ljava/lang/String;

    const-string v8, "SIP"

    invoke-direct {v5, v8, v4, v6, v7}, Lcom/sec/internal/ims/util/SipReason;-><init>(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    .line 4698
    .local v5, "reason":Lcom/sec/internal/ims/util/SipReason;
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v7}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v7

    invoke-interface {v6, v7, v5}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->sendReInvite(ILcom/sec/internal/ims/util/SipReason;)I

    .line 4700
    .end local v4    # "cause":I
    .end local v5    # "reason":Lcom/sec/internal/ims/util/SipReason;
    :cond_40
    :goto_b
    goto/16 :goto_10

    .line 4701
    :cond_41
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "Profile-related update is possible in InCall state only"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4703
    goto/16 :goto_10

    .line 4307
    .end local v2    # "bundle":Landroid/os/Bundle;
    .end local v3    # "profile":Lcom/sec/ims/volte2/data/CallProfile;
    :cond_42
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2, v11}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$2802(Lcom/sec/internal/ims/volte2/ImsCallSession;I)I

    .line 4308
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v2

    iput v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    .line 4310
    iget v2, v1, Landroid/os/Message;->arg1:I

    const/16 v12, 0x13

    if-ne v2, v12, :cond_43

    .line 4311
    const/16 v2, 0xfa1

    iput v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    .line 4312
    iget v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnEnded(I)V

    .line 4313
    goto/16 :goto_10

    .line 4316
    :cond_43
    iget v2, v1, Landroid/os/Message;->arg1:I

    const/16 v12, 0x8

    if-ne v2, v12, :cond_44

    .line 4317
    iput-boolean v10, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->srvccStarted:Z

    .line 4318
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    const-string v12, "SRVCC HO Success"

    invoke-static {v2, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4319
    const v2, 0x30000014

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v13, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v13, v13, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v6}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v6

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 4322
    :cond_44
    iget-boolean v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->srvccStarted:Z

    if-eqz v2, :cond_45

    .line 4323
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "SRVCC HO ongoing, do not terminate call"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4324
    goto/16 :goto_10

    .line 4326
    :cond_45
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v6, v1, Landroid/os/Message;->arg1:I

    invoke-virtual {v2, v6}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSipReasonFromUserReason(I)Lcom/sec/internal/ims/util/SipReason;

    move-result-object v2

    iput-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sipReason:Lcom/sec/internal/ims/util/SipReason;

    .line 4328
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v6, :cond_4a

    .line 4329
    iget v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    const/16 v6, 0x1c

    if-ne v2, v6, :cond_47

    .line 4330
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    const/16 v5, 0x1c

    invoke-virtual {v2, v5}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSipReasonFromUserReason(I)Lcom/sec/internal/ims/util/SipReason;

    move-result-object v2

    iput-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sipReason:Lcom/sec/internal/ims/util/SipReason;

    .line 4331
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    .line 4332
    invoke-virtual {v5}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v5

    invoke-interface {v2, v5}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getRegistrationGovernor(I)Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    move-result-object v2

    .line 4333
    .local v2, "governor":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
    if-eqz v2, :cond_46

    .line 4334
    sget-object v5, Lcom/sec/internal/ims/util/SipErrorBase;->SIP_INVITE_TIMEOUT:Lcom/sec/ims/util/SipError;

    const-string v6, "mmtel"

    invoke-virtual {v2, v6, v5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->onSipError(Ljava/lang/String;Lcom/sec/ims/util/SipError;)Lcom/sec/ims/util/SipError;

    .line 4336
    .end local v2    # "governor":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
    :cond_46
    goto :goto_d

    :cond_47
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$13300(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z

    move-result v2

    if-nez v2, :cond_49

    iget v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    if-ne v2, v5, :cond_48

    goto :goto_c

    .line 4341
    :cond_48
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getRadioTech()I

    move-result v2

    const/16 v5, 0x12

    if-eq v2, v5, :cond_4a

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v2, v11}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getDedicatedBearerState(I)I

    move-result v2

    if-ne v2, v9, :cond_4a

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 4342
    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v2

    sget-object v5, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->InCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-ne v2, v5, :cond_4a

    .line 4343
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "TMOUS, DBR was not established"

    invoke-static {v2, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4344
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    const/16 v5, 0x1d

    invoke-virtual {v2, v5}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSipReasonFromUserReason(I)Lcom/sec/internal/ims/util/SipReason;

    move-result-object v2

    iput-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sipReason:Lcom/sec/internal/ims/util/SipReason;

    goto :goto_d

    .line 4337
    :cond_49
    :goto_c
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    const-string v6, "TMOUS, DBR Lost"

    invoke-static {v2, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4338
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v2, v5}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSipReasonFromUserReason(I)Lcom/sec/internal/ims/util/SipReason;

    move-result-object v2

    iput-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sipReason:Lcom/sec/internal/ims/util/SipReason;

    .line 4349
    :cond_4a
    :goto_d
    iget v2, v1, Landroid/os/Message;->arg2:I

    if-ne v2, v9, :cond_4c

    .line 4350
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "Local Release"

    invoke-static {v2, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4351
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2, v9}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$2802(Lcom/sec/internal/ims/volte2/ImsCallSession;I)I

    .line 4352
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sipReason:Lcom/sec/internal/ims/util/SipReason;

    if-nez v2, :cond_4b

    .line 4353
    new-instance v2, Lcom/sec/internal/ims/util/SipReason;

    const/4 v14, 0x0

    const/16 v16, 0x1

    new-array v5, v10, [Ljava/lang/String;

    const-string v13, ""

    const-string v15, ""

    move-object v12, v2

    move-object/from16 v17, v5

    invoke-direct/range {v12 .. v17}, Lcom/sec/internal/ims/util/SipReason;-><init>(Ljava/lang/String;ILjava/lang/String;Z[Ljava/lang/String;)V

    iput-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sipReason:Lcom/sec/internal/ims/util/SipReason;

    goto :goto_e

    .line 4355
    :cond_4b
    invoke-virtual {v2, v11}, Lcom/sec/internal/ims/util/SipReason;->setLocalRelease(Z)V

    .line 4359
    :cond_4c
    :goto_e
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v5}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v5

    iget v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    iget-object v9, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sipReason:Lcom/sec/internal/ims/util/SipReason;

    invoke-interface {v2, v5, v6, v9}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->endCall(IILcom/sec/internal/ims/util/SipReason;)I

    move-result v2

    if-gez v2, :cond_4d

    .line 4360
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    new-instance v3, Lcom/sec/ims/util/SipError;

    const/16 v5, 0x3e9

    invoke-direct {v3, v5, v7}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    invoke-virtual {v2, v8, v10, v4, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 4362
    goto/16 :goto_10

    .line 4368
    :cond_4d
    iget v2, v1, Landroid/os/Message;->arg1:I

    invoke-static {v11, v2}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->convertCallEndReasonToFramework(II)I

    move-result v2

    iput v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    .line 4371
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v4, v1, Landroid/os/Message;->arg1:I

    invoke-static {v2, v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$2902(Lcom/sec/internal/ims/volte2/ImsCallSession;I)I

    .line 4373
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$2900(Lcom/sec/internal/ims/volte2/ImsCallSession;)I

    move-result v2

    if-gez v2, :cond_4e

    .line 4375
    const/16 v2, 0xdc

    iput v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    .line 4378
    :cond_4e
    iget v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    const/16 v4, 0x6a5

    const-string v5, "Network disconnected"

    if-ne v2, v4, :cond_4f

    .line 4379
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2, v11}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$13202(Lcom/sec/internal/ims/volte2/ImsCallSession;Z)Z

    .line 4380
    iput-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    goto :goto_f

    .line 4381
    :cond_4f
    const/16 v4, 0x453

    if-ne v2, v4, :cond_50

    .line 4382
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2, v11}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$13202(Lcom/sec/internal/ims/volte2/ImsCallSession;Z)Z

    .line 4383
    const-string v2, "Network handover"

    iput-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    goto :goto_f

    .line 4384
    :cond_50
    const/16 v4, 0x9c7

    if-ne v2, v4, :cond_51

    .line 4385
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2, v11}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$13202(Lcom/sec/internal/ims/volte2/ImsCallSession;Z)Z

    .line 4386
    iput-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    goto :goto_f

    .line 4387
    :cond_51
    if-ne v2, v3, :cond_52

    .line 4388
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2, v11}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$13202(Lcom/sec/internal/ims/volte2/ImsCallSession;Z)Z

    .line 4389
    const-string v2, "Qos failure"

    iput-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    goto :goto_f

    .line 4390
    :cond_52
    const/16 v3, 0x1777

    if-ne v2, v3, :cond_53

    .line 4391
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2, v11}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$13202(Lcom/sec/internal/ims/volte2/ImsCallSession;Z)Z

    .line 4392
    const-string/jumbo v2, "pull call by primary"

    iput-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    goto :goto_f

    .line 4393
    :cond_53
    const/16 v3, 0x6a7

    if-ne v2, v3, :cond_54

    .line 4394
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2, v11}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$13202(Lcom/sec/internal/ims/volte2/ImsCallSession;Z)Z

    .line 4395
    iput-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    .line 4399
    :cond_54
    :goto_f
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mEndingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$EndingCall;

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    .line 4400
    nop

    .line 4742
    :cond_55
    :goto_10
    return-void
.end method
