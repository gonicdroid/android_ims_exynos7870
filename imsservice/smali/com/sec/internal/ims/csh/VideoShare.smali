.class public Lcom/sec/internal/ims/csh/VideoShare;
.super Lcom/sec/internal/ims/util/StateMachine;
.source "VideoShare.java"

# interfaces
.implements Lcom/sec/internal/ims/csh/IContentShare;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/csh/VideoShare$TerminatedState;,
        Lcom/sec/internal/ims/csh/VideoShare$PreTerminatedLocalState;,
        Lcom/sec/internal/ims/csh/VideoShare$PreTerminatedRemoteState;,
        Lcom/sec/internal/ims/csh/VideoShare$InProgressApproachMaxTimeState;,
        Lcom/sec/internal/ims/csh/VideoShare$InProgressState;,
        Lcom/sec/internal/ims/csh/VideoShare$IncomingPendingState;,
        Lcom/sec/internal/ims/csh/VideoShare$OutgoingPendingState;,
        Lcom/sec/internal/ims/csh/VideoShare$InitialState;,
        Lcom/sec/internal/ims/csh/VideoShare$DefaultState;
    }
.end annotation


# static fields
.field private static final DEFAULT_WARNNING_TIME_GAP:I = 0x1e

.field private static final EVENT_ACCEPT_INCOMING_SESSION:I = 0x5

.field private static final EVENT_ACCEPT_SESSION_DONE:I = 0x6

.field private static final EVENT_CANCEL_BY_USER_SESSION:I = 0x7

.field private static final EVENT_INCOMING_SESSION_DONE:I = 0x4

.field private static final EVENT_MAX_DURATION_TIME:I = 0xa

.field private static final EVENT_SESSION_ESTABLISHED:I = 0x8

.field private static final EVENT_SESSION_FAILED:I = 0xb

.field private static final EVENT_SESSION_TERMINATED_BY_STACK:I = 0x9

.field private static final EVENT_SET_PHONE_ORIENTATION:I = 0x3

.field private static final EVENT_START_OUTGOING_SESSION:I = 0x1

.field private static final EVENT_START_SESSION_DONE:I = 0x2

.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private final mContent:Lcom/sec/internal/ims/csh/CshInfo;

.field private mDefaultState:Lcom/sec/internal/ims/util/State;

.field private mImsService:Lcom/sec/internal/ims/csh/IvshServiceInterface;

.field private mInProgressApproachMaxTimeState:Lcom/sec/internal/ims/util/State;

.field private mInProgressState:Lcom/sec/internal/ims/util/State;

.field private mIncomingPendingState:Lcom/sec/internal/ims/util/State;

.field private mInitialState:Lcom/sec/internal/ims/util/State;

.field private mMaxDurationIntent:Landroid/app/PendingIntent;

.field private mOutgoingPendingState:Lcom/sec/internal/ims/util/State;

.field private mPreTerminatedLocalState:Lcom/sec/internal/ims/util/State;

.field private mPreTerminatedRemoteState:Lcom/sec/internal/ims/util/State;

.field private mSessionId:I

.field private mTerminatedState:Lcom/sec/internal/ims/util/State;

.field private mVshModule:Lcom/sec/internal/ims/csh/VideoShareModule;

.field private mWarningTime:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 37
    const-class v0, Lcom/sec/internal/ims/csh/VideoShare;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/csh/VideoShare;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/sec/internal/ims/csh/IvshServiceInterface;Lcom/sec/internal/ims/csh/VideoShareModule;Lcom/sec/internal/ims/csh/CshInfo;)V
    .locals 2
    .param p1, "imsService"    # Lcom/sec/internal/ims/csh/IvshServiceInterface;
    .param p2, "vshService"    # Lcom/sec/internal/ims/csh/VideoShareModule;
    .param p3, "info"    # Lcom/sec/internal/ims/csh/CshInfo;

    .line 97
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Ish Session "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p3, Lcom/sec/internal/ims/csh/CshInfo;->dataPath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p2}, Lcom/sec/internal/ims/util/StateMachine;-><init>(Ljava/lang/String;Landroid/os/Handler;)V

    .line 83
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/csh/VideoShare;->mMaxDurationIntent:Landroid/app/PendingIntent;

    .line 286
    new-instance v1, Lcom/sec/internal/ims/csh/VideoShare$DefaultState;

    invoke-direct {v1, v0}, Lcom/sec/internal/ims/csh/VideoShare$DefaultState;-><init>(Lcom/sec/internal/ims/csh/VideoShare$1;)V

    iput-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare;->mDefaultState:Lcom/sec/internal/ims/util/State;

    .line 346
    new-instance v1, Lcom/sec/internal/ims/csh/VideoShare$InitialState;

    invoke-direct {v1, p0, v0}, Lcom/sec/internal/ims/csh/VideoShare$InitialState;-><init>(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/csh/VideoShare$1;)V

    iput-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare;->mInitialState:Lcom/sec/internal/ims/util/State;

    .line 408
    new-instance v1, Lcom/sec/internal/ims/csh/VideoShare$OutgoingPendingState;

    invoke-direct {v1, p0, v0}, Lcom/sec/internal/ims/csh/VideoShare$OutgoingPendingState;-><init>(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/csh/VideoShare$1;)V

    iput-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare;->mOutgoingPendingState:Lcom/sec/internal/ims/util/State;

    .line 500
    new-instance v1, Lcom/sec/internal/ims/csh/VideoShare$IncomingPendingState;

    invoke-direct {v1, p0, v0}, Lcom/sec/internal/ims/csh/VideoShare$IncomingPendingState;-><init>(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/csh/VideoShare$1;)V

    iput-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare;->mIncomingPendingState:Lcom/sec/internal/ims/util/State;

    .line 557
    new-instance v1, Lcom/sec/internal/ims/csh/VideoShare$InProgressState;

    invoke-direct {v1, p0, v0}, Lcom/sec/internal/ims/csh/VideoShare$InProgressState;-><init>(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/csh/VideoShare$1;)V

    iput-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare;->mInProgressState:Lcom/sec/internal/ims/util/State;

    .line 603
    new-instance v1, Lcom/sec/internal/ims/csh/VideoShare$InProgressApproachMaxTimeState;

    invoke-direct {v1, p0, v0}, Lcom/sec/internal/ims/csh/VideoShare$InProgressApproachMaxTimeState;-><init>(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/csh/VideoShare$1;)V

    iput-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare;->mInProgressApproachMaxTimeState:Lcom/sec/internal/ims/util/State;

    .line 634
    new-instance v1, Lcom/sec/internal/ims/csh/VideoShare$PreTerminatedRemoteState;

    invoke-direct {v1, p0, v0}, Lcom/sec/internal/ims/csh/VideoShare$PreTerminatedRemoteState;-><init>(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/csh/VideoShare$1;)V

    iput-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare;->mPreTerminatedRemoteState:Lcom/sec/internal/ims/util/State;

    .line 664
    new-instance v1, Lcom/sec/internal/ims/csh/VideoShare$PreTerminatedLocalState;

    invoke-direct {v1, p0, v0}, Lcom/sec/internal/ims/csh/VideoShare$PreTerminatedLocalState;-><init>(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/csh/VideoShare$1;)V

    iput-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare;->mPreTerminatedLocalState:Lcom/sec/internal/ims/util/State;

    .line 691
    new-instance v1, Lcom/sec/internal/ims/csh/VideoShare$TerminatedState;

    invoke-direct {v1, p0, v0}, Lcom/sec/internal/ims/csh/VideoShare$TerminatedState;-><init>(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/csh/VideoShare$1;)V

    iput-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare;->mTerminatedState:Lcom/sec/internal/ims/util/State;

    .line 98
    iput-object p2, p0, Lcom/sec/internal/ims/csh/VideoShare;->mVshModule:Lcom/sec/internal/ims/csh/VideoShareModule;

    .line 99
    invoke-static {}, Lcom/sec/internal/ims/util/AtomicGenerator;->generateUniqueLong()J

    move-result-wide v0

    iput-wide v0, p3, Lcom/sec/internal/ims/csh/CshInfo;->shareId:J

    .line 100
    iput-object p3, p0, Lcom/sec/internal/ims/csh/VideoShare;->mContent:Lcom/sec/internal/ims/csh/CshInfo;

    .line 101
    iput-object p1, p0, Lcom/sec/internal/ims/csh/VideoShare;->mImsService:Lcom/sec/internal/ims/csh/IvshServiceInterface;

    .line 102
    invoke-direct {p0}, Lcom/sec/internal/ims/csh/VideoShare;->init()V

    .line 103
    return-void
.end method

.method static synthetic access$100()Ljava/lang/String;
    .locals 1

    .line 36
    sget-object v0, Lcom/sec/internal/ims/csh/VideoShare;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1000(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/util/State;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VideoShare;

    .line 36
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShare;->mIncomingPendingState:Lcom/sec/internal/ims/util/State;

    return-object v0
.end method

.method static synthetic access$1100(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VideoShare;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 36
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/csh/VideoShare;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$1300(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/util/State;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VideoShare;

    .line 36
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShare;->mInProgressState:Lcom/sec/internal/ims/util/State;

    return-object v0
.end method

.method static synthetic access$1400(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VideoShare;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 36
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/csh/VideoShare;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$1500(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VideoShare;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 36
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/csh/VideoShare;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$1600(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VideoShare;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 36
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/csh/VideoShare;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$1700(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/util/State;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VideoShare;

    .line 36
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShare;->mPreTerminatedLocalState:Lcom/sec/internal/ims/util/State;

    return-object v0
.end method

.method static synthetic access$1800(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VideoShare;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 36
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/csh/VideoShare;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$1900(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VideoShare;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 36
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/csh/VideoShare;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/csh/CshInfo;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VideoShare;

    .line 36
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShare;->mContent:Lcom/sec/internal/ims/csh/CshInfo;

    return-object v0
.end method

.method static synthetic access$2100(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VideoShare;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 36
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/csh/VideoShare;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$2200(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VideoShare;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 36
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/csh/VideoShare;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$2300(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VideoShare;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 36
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/csh/VideoShare;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$2400(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VideoShare;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 36
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/csh/VideoShare;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$2500(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VideoShare;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 36
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/csh/VideoShare;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$2600(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VideoShare;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 36
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/csh/VideoShare;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$2700(Lcom/sec/internal/ims/csh/VideoShare;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VideoShare;

    .line 36
    invoke-direct {p0}, Lcom/sec/internal/ims/csh/VideoShare;->doStopSession()V

    return-void
.end method

.method static synthetic access$2800(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VideoShare;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 36
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/csh/VideoShare;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$2900(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VideoShare;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 36
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/csh/VideoShare;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/csh/IvshServiceInterface;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VideoShare;

    .line 36
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShare;->mImsService:Lcom/sec/internal/ims/csh/IvshServiceInterface;

    return-object v0
.end method

.method static synthetic access$3100(Lcom/sec/internal/ims/csh/VideoShare;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VideoShare;

    .line 36
    invoke-direct {p0}, Lcom/sec/internal/ims/csh/VideoShare;->startDurationTimer()V

    return-void
.end method

.method static synthetic access$3200(Lcom/sec/internal/ims/csh/VideoShare;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VideoShare;

    .line 36
    invoke-direct {p0}, Lcom/sec/internal/ims/csh/VideoShare;->stopDurationTimer()V

    return-void
.end method

.method static synthetic access$3300(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/util/State;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VideoShare;

    .line 36
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShare;->mPreTerminatedRemoteState:Lcom/sec/internal/ims/util/State;

    return-object v0
.end method

.method static synthetic access$3400(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VideoShare;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 36
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/csh/VideoShare;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$3500(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VideoShare;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 36
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/csh/VideoShare;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$3600(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/util/State;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VideoShare;

    .line 36
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShare;->mInProgressApproachMaxTimeState:Lcom/sec/internal/ims/util/State;

    return-object v0
.end method

.method static synthetic access$3700(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VideoShare;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 36
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/csh/VideoShare;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$3800(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VideoShare;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 36
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/csh/VideoShare;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/csh/VideoShare;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VideoShare;

    .line 36
    iget v0, p0, Lcom/sec/internal/ims/csh/VideoShare;->mSessionId:I

    return v0
.end method

.method static synthetic access$4000(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VideoShare;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 36
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/csh/VideoShare;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$402(Lcom/sec/internal/ims/csh/VideoShare;I)I
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VideoShare;
    .param p1, "x1"    # I

    .line 36
    iput p1, p0, Lcom/sec/internal/ims/csh/VideoShare;->mSessionId:I

    return p1
.end method

.method static synthetic access$4100(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VideoShare;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 36
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/csh/VideoShare;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$4300(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VideoShare;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 36
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/csh/VideoShare;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$4500(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VideoShare;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 36
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/csh/VideoShare;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$4800(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VideoShare;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 36
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/csh/VideoShare;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$500(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/util/State;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VideoShare;

    .line 36
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShare;->mTerminatedState:Lcom/sec/internal/ims/util/State;

    return-object v0
.end method

.method static synthetic access$600(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VideoShare;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 36
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/csh/VideoShare;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$700(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/util/State;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VideoShare;

    .line 36
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShare;->mOutgoingPendingState:Lcom/sec/internal/ims/util/State;

    return-object v0
.end method

.method static synthetic access$800(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VideoShare;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 36
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/csh/VideoShare;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$900(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/csh/VideoShareModule;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VideoShare;

    .line 36
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShare;->mVshModule:Lcom/sec/internal/ims/csh/VideoShareModule;

    return-object v0
.end method

.method private doStopSession()V
    .locals 3

    .line 697
    invoke-direct {p0}, Lcom/sec/internal/ims/csh/VideoShare;->stopDurationTimer()V

    .line 698
    new-instance v0, Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;

    iget v1, p0, Lcom/sec/internal/ims/csh/VideoShare;->mSessionId:I

    new-instance v2, Lcom/sec/internal/ims/csh/VideoShare$1;

    invoke-direct {v2, p0}, Lcom/sec/internal/ims/csh/VideoShare$1;-><init>(Lcom/sec/internal/ims/csh/VideoShare;)V

    invoke-direct {v0, v1, v2}, Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;-><init>(ILcom/sec/internal/ims/csh/ICshSuccessCallback;)V

    .line 712
    .local v0, "cancelParams":Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;
    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare;->mImsService:Lcom/sec/internal/ims/csh/IvshServiceInterface;

    invoke-interface {v1, v0}, Lcom/sec/internal/ims/csh/IvshServiceInterface;->stopVshSession(Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;)V

    .line 713
    return-void
.end method

.method private init()V
    .locals 2

    .line 269
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShare;->mDefaultState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/csh/VideoShare;->addState(Lcom/sec/internal/ims/util/State;)V

    .line 270
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShare;->mInitialState:Lcom/sec/internal/ims/util/State;

    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare;->mDefaultState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/csh/VideoShare;->addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)V

    .line 271
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShare;->mOutgoingPendingState:Lcom/sec/internal/ims/util/State;

    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare;->mDefaultState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/csh/VideoShare;->addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)V

    .line 272
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShare;->mIncomingPendingState:Lcom/sec/internal/ims/util/State;

    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare;->mDefaultState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/csh/VideoShare;->addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)V

    .line 273
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShare;->mInProgressState:Lcom/sec/internal/ims/util/State;

    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare;->mDefaultState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/csh/VideoShare;->addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)V

    .line 274
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShare;->mInProgressApproachMaxTimeState:Lcom/sec/internal/ims/util/State;

    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare;->mDefaultState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/csh/VideoShare;->addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)V

    .line 275
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShare;->mTerminatedState:Lcom/sec/internal/ims/util/State;

    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare;->mDefaultState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/csh/VideoShare;->addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)V

    .line 276
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShare;->mPreTerminatedRemoteState:Lcom/sec/internal/ims/util/State;

    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare;->mDefaultState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/csh/VideoShare;->addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)V

    .line 277
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShare;->mPreTerminatedLocalState:Lcom/sec/internal/ims/util/State;

    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare;->mDefaultState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/csh/VideoShare;->addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)V

    .line 278
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShare;->mInitialState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/csh/VideoShare;->setInitialState(Lcom/sec/internal/ims/util/State;)V

    .line 279
    invoke-virtual {p0}, Lcom/sec/internal/ims/csh/VideoShare;->start()V

    .line 280
    return-void
.end method

.method private startDurationTimer()V
    .locals 10

    .line 233
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShare;->mVshModule:Lcom/sec/internal/ims/csh/VideoShareModule;

    invoke-virtual {v0}, Lcom/sec/internal/ims/csh/VideoShareModule;->getMaxDurationTime()I

    move-result v0

    .line 234
    .local v0, "time":I
    const/16 v1, 0x1e

    if-le v0, v1, :cond_0

    .line 235
    add-int/lit8 v1, v0, -0x1e

    iput v1, p0, Lcom/sec/internal/ims/csh/VideoShare;->mWarningTime:I

    goto :goto_0

    .line 237
    :cond_0
    const/4 v1, 0x0

    iput v1, p0, Lcom/sec/internal/ims/csh/VideoShare;->mWarningTime:I

    .line 240
    :goto_0
    sget-object v1, Lcom/sec/internal/ims/csh/VideoShare;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Start VS MAX DURATION Timer Warning Time : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/csh/VideoShare;->mWarningTime:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo v3, "s"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 241
    iget v1, p0, Lcom/sec/internal/ims/csh/VideoShare;->mWarningTime:I

    if-lez v1, :cond_1

    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare;->mMaxDurationIntent:Landroid/app/PendingIntent;

    if-eqz v1, :cond_1

    .line 243
    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare;->mVshModule:Lcom/sec/internal/ims/csh/VideoShareModule;

    .line 244
    invoke-virtual {v1}, Lcom/sec/internal/ims/csh/VideoShareModule;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "alarm"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/AlarmManager;

    .line 245
    .local v1, "am":Landroid/app/AlarmManager;
    const/4 v3, 0x2

    .line 246
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iget v2, p0, Lcom/sec/internal/ims/csh/VideoShare;->mWarningTime:I

    int-to-long v6, v2

    const-wide/16 v8, 0x3e8

    mul-long/2addr v6, v8

    add-long/2addr v4, v6

    const-wide/16 v6, 0x7530

    iget-object v8, p0, Lcom/sec/internal/ims/csh/VideoShare;->mMaxDurationIntent:Landroid/app/PendingIntent;

    .line 245
    move-object v2, v1

    invoke-virtual/range {v2 .. v8}, Landroid/app/AlarmManager;->setRepeating(IJJLandroid/app/PendingIntent;)V

    .line 250
    .end local v1    # "am":Landroid/app/AlarmManager;
    :cond_1
    return-void
.end method

.method private stopDurationTimer()V
    .locals 3

    .line 256
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShare;->mMaxDurationIntent:Landroid/app/PendingIntent;

    if-eqz v0, :cond_0

    .line 257
    sget-object v0, Lcom/sec/internal/ims/csh/VideoShare;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Stop VS MAX DURATION Timer #"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/csh/VideoShare;->mSessionId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 258
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShare;->mVshModule:Lcom/sec/internal/ims/csh/VideoShareModule;

    .line 259
    invoke-virtual {v0}, Lcom/sec/internal/ims/csh/VideoShareModule;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "alarm"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    .line 260
    .local v0, "am":Landroid/app/AlarmManager;
    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare;->mMaxDurationIntent:Landroid/app/PendingIntent;

    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    .line 261
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare;->mMaxDurationIntent:Landroid/app/PendingIntent;

    .line 263
    .end local v0    # "am":Landroid/app/AlarmManager;
    :cond_0
    return-void
.end method


# virtual methods
.method public acceptIncomingSession()V
    .locals 2

    .line 196
    const/4 v0, 0x5

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/csh/VideoShare;->obtainMessage(II)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/csh/VideoShare;->sendMessage(Landroid/os/Message;)V

    .line 197
    return-void
.end method

.method public acceptIncomingSession(I)V
    .locals 1
    .param p1, "port"    # I

    .line 205
    const/4 v0, 0x5

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/csh/VideoShare;->obtainMessage(II)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/csh/VideoShare;->sendMessage(Landroid/os/Message;)V

    .line 206
    return-void
.end method

.method public cancelByUserSession()V
    .locals 2

    .line 212
    const/4 v0, 0x7

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/csh/VideoShare;->obtainMessage(II)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/csh/VideoShare;->sendMessage(Landroid/os/Message;)V

    .line 213
    return-void
.end method

.method public getContent()Lcom/sec/internal/ims/csh/CshInfo;
    .locals 1

    .line 144
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShare;->mContent:Lcom/sec/internal/ims/csh/CshInfo;

    return-object v0
.end method

.method public getSessionId()I
    .locals 1

    .line 135
    iget v0, p0, Lcom/sec/internal/ims/csh/VideoShare;->mSessionId:I

    return v0
.end method

.method public incomingSessionDone()V
    .locals 2

    .line 158
    const/4 v0, 0x4

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/csh/VideoShare;->obtainMessage(II)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/csh/VideoShare;->sendMessage(Landroid/os/Message;)V

    .line 159
    return-void
.end method

.method public maxDurationTime()V
    .locals 2

    .line 219
    const/16 v0, 0xa

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/csh/VideoShare;->obtainMessage(II)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/csh/VideoShare;->sendMessage(Landroid/os/Message;)V

    .line 220
    return-void
.end method

.method public sessioinEstablished(Lcom/sec/internal/ims/csh/VshResolution;Landroid/app/PendingIntent;)V
    .locals 2
    .param p1, "resolution"    # Lcom/sec/internal/ims/csh/VshResolution;
    .param p2, "pendingIntent"    # Landroid/app/PendingIntent;

    .line 169
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShare;->mContent:Lcom/sec/internal/ims/csh/CshInfo;

    invoke-static {p1}, Lcom/sec/internal/ims/csh/ResolutionTranslator;->getWidth(Lcom/sec/internal/ims/csh/VshResolution;)I

    move-result v1

    iput v1, v0, Lcom/sec/internal/ims/csh/CshInfo;->videoWidth:I

    .line 170
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShare;->mContent:Lcom/sec/internal/ims/csh/CshInfo;

    invoke-static {p1}, Lcom/sec/internal/ims/csh/ResolutionTranslator;->getHeight(Lcom/sec/internal/ims/csh/VshResolution;)I

    move-result v1

    iput v1, v0, Lcom/sec/internal/ims/csh/CshInfo;->videoHeight:I

    .line 171
    iput-object p2, p0, Lcom/sec/internal/ims/csh/VideoShare;->mMaxDurationIntent:Landroid/app/PendingIntent;

    .line 173
    const/16 v0, 0x8

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/csh/VideoShare;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/csh/VideoShare;->sendMessage(Landroid/os/Message;)V

    .line 174
    return-void
.end method

.method public sessionFailed()V
    .locals 2

    .line 226
    const/16 v0, 0xb

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/csh/VideoShare;->obtainMessage(II)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/csh/VideoShare;->sendMessage(Landroid/os/Message;)V

    .line 227
    return-void
.end method

.method public sessionTerminatedByStack()V
    .locals 2

    .line 189
    const/16 v0, 0x9

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/csh/VideoShare;->obtainMessage(II)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/csh/VideoShare;->sendMessage(Landroid/os/Message;)V

    .line 190
    return-void
.end method

.method public setPhoneOrientation(Lcom/sec/internal/ims/csh/VshOrientation;)V
    .locals 1
    .param p1, "orientation"    # Lcom/sec/internal/ims/csh/VshOrientation;

    .line 182
    const/4 v0, 0x3

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/csh/VideoShare;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/csh/VideoShare;->sendMessage(Landroid/os/Message;)V

    .line 183
    return-void
.end method

.method public setSessionId(I)V
    .locals 0
    .param p1, "id"    # I

    .line 139
    iput p1, p0, Lcom/sec/internal/ims/csh/VideoShare;->mSessionId:I

    .line 140
    return-void
.end method

.method public startQutgoingSession()V
    .locals 2

    .line 151
    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/csh/VideoShare;->obtainMessage(II)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/csh/VideoShare;->sendMessage(Landroid/os/Message;)V

    .line 152
    return-void
.end method
