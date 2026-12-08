.class public Lcom/sec/internal/ims/csh/ImageShare;
.super Lcom/sec/internal/ims/util/StateMachine;
.source "ImageShare.java"

# interfaces
.implements Lcom/sec/internal/ims/csh/IContentShare;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/csh/ImageShare$FailedState;,
        Lcom/sec/internal/ims/csh/ImageShare$PreRejectedState;,
        Lcom/sec/internal/ims/csh/ImageShare$FinishedState;,
        Lcom/sec/internal/ims/csh/ImageShare$TransferCompleteState;,
        Lcom/sec/internal/ims/csh/ImageShare$InProgressState;,
        Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;,
        Lcom/sec/internal/ims/csh/ImageShare$OutgoingPendingState;,
        Lcom/sec/internal/ims/csh/ImageShare$InitialState;,
        Lcom/sec/internal/ims/csh/ImageShare$DefaultState;
    }
.end annotation


# static fields
.field private static final CONTENT_TYPE:Ljava/lang/String; = "placeholder"

.field private static final EVENT_ACCEPT_INCOMING_SESSION:I = 0x5

.field private static final EVENT_ACCEPT_SESSION_DONE:I = 0x6

.field private static final EVENT_CANCEL_BY_LOCAL_SESSION:I = 0x7

.field private static final EVENT_INCOMING_SESSION_DONE:I = 0x4

.field private static final EVENT_INCOMING_SESSION_PRE_REJECT:I = 0x3

.field private static final EVENT_SESSION_ESTABLISHED:I = 0x8

.field private static final EVENT_SESSION_FAILED:I = 0x9

.field private static final EVENT_START_OUTGOING_SESSION:I = 0x1

.field private static final EVENT_START_SESSION_DONE:I = 0x2

.field private static final EVENT_TRANSFER_COMPLETED:I = 0xa

.field protected static final LOG_TAG:Ljava/lang/String;


# instance fields
.field protected final mContent:Lcom/sec/internal/ims/csh/CshInfo;

.field private mDefaultState:Lcom/sec/internal/ims/util/State;

.field private mFailedState:Lcom/sec/internal/ims/util/State;

.field private mFinishedState:Lcom/sec/internal/ims/util/State;

.field private mImsService:Lcom/sec/internal/ims/csh/IIshServiceInterface;

.field private mInProgressState:Lcom/sec/internal/ims/util/State;

.field private mIncomingPendingState:Lcom/sec/internal/ims/util/State;

.field private mInitialState:Lcom/sec/internal/ims/util/State;

.field private final mIshModule:Lcom/sec/internal/ims/csh/ImageShareModule;

.field private mOutgoingPendingState:Lcom/sec/internal/ims/util/State;

.field private mPreRejectedState:Lcom/sec/internal/ims/util/State;

.field protected mSessionId:I

.field private mTransferCompleteState:Lcom/sec/internal/ims/util/State;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 33
    const-class v0, Lcom/sec/internal/ims/csh/ImageShare;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/csh/ImageShare;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/sec/internal/ims/csh/IIshServiceInterface;Lcom/sec/internal/ims/csh/ImageShareModule;Lcom/sec/internal/ims/csh/CshInfo;)V
    .locals 2
    .param p1, "imsService"    # Lcom/sec/internal/ims/csh/IIshServiceInterface;
    .param p2, "ishService"    # Lcom/sec/internal/ims/csh/ImageShareModule;
    .param p3, "info"    # Lcom/sec/internal/ims/csh/CshInfo;

    .line 54
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Ish Session "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p3, Lcom/sec/internal/ims/csh/CshInfo;->dataPath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p2}, Lcom/sec/internal/ims/util/StateMachine;-><init>(Ljava/lang/String;Landroid/os/Handler;)V

    .line 131
    new-instance v0, Lcom/sec/internal/ims/csh/ImageShare$DefaultState;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/csh/ImageShare$DefaultState;-><init>(Lcom/sec/internal/ims/csh/ImageShare$1;)V

    iput-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare;->mDefaultState:Lcom/sec/internal/ims/util/State;

    .line 217
    new-instance v0, Lcom/sec/internal/ims/csh/ImageShare$InitialState;

    invoke-direct {v0, p0, v1}, Lcom/sec/internal/ims/csh/ImageShare$InitialState;-><init>(Lcom/sec/internal/ims/csh/ImageShare;Lcom/sec/internal/ims/csh/ImageShare$1;)V

    iput-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare;->mInitialState:Lcom/sec/internal/ims/util/State;

    .line 274
    new-instance v0, Lcom/sec/internal/ims/csh/ImageShare$OutgoingPendingState;

    invoke-direct {v0, p0, v1}, Lcom/sec/internal/ims/csh/ImageShare$OutgoingPendingState;-><init>(Lcom/sec/internal/ims/csh/ImageShare;Lcom/sec/internal/ims/csh/ImageShare$1;)V

    iput-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare;->mOutgoingPendingState:Lcom/sec/internal/ims/util/State;

    .line 376
    new-instance v0, Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;

    invoke-direct {v0, p0, v1}, Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;-><init>(Lcom/sec/internal/ims/csh/ImageShare;Lcom/sec/internal/ims/csh/ImageShare$1;)V

    iput-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare;->mIncomingPendingState:Lcom/sec/internal/ims/util/State;

    .line 431
    new-instance v0, Lcom/sec/internal/ims/csh/ImageShare$InProgressState;

    invoke-direct {v0, p0, v1}, Lcom/sec/internal/ims/csh/ImageShare$InProgressState;-><init>(Lcom/sec/internal/ims/csh/ImageShare;Lcom/sec/internal/ims/csh/ImageShare$1;)V

    iput-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare;->mInProgressState:Lcom/sec/internal/ims/util/State;

    .line 457
    new-instance v0, Lcom/sec/internal/ims/csh/ImageShare$TransferCompleteState;

    invoke-direct {v0, p0, v1}, Lcom/sec/internal/ims/csh/ImageShare$TransferCompleteState;-><init>(Lcom/sec/internal/ims/csh/ImageShare;Lcom/sec/internal/ims/csh/ImageShare$1;)V

    iput-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare;->mTransferCompleteState:Lcom/sec/internal/ims/util/State;

    .line 481
    new-instance v0, Lcom/sec/internal/ims/csh/ImageShare$FinishedState;

    invoke-direct {v0, p0, v1}, Lcom/sec/internal/ims/csh/ImageShare$FinishedState;-><init>(Lcom/sec/internal/ims/csh/ImageShare;Lcom/sec/internal/ims/csh/ImageShare$1;)V

    iput-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare;->mFinishedState:Lcom/sec/internal/ims/util/State;

    .line 511
    new-instance v0, Lcom/sec/internal/ims/csh/ImageShare$PreRejectedState;

    invoke-direct {v0, p0, v1}, Lcom/sec/internal/ims/csh/ImageShare$PreRejectedState;-><init>(Lcom/sec/internal/ims/csh/ImageShare;Lcom/sec/internal/ims/csh/ImageShare$1;)V

    iput-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare;->mPreRejectedState:Lcom/sec/internal/ims/util/State;

    .line 535
    new-instance v0, Lcom/sec/internal/ims/csh/ImageShare$FailedState;

    invoke-direct {v0, p0, v1}, Lcom/sec/internal/ims/csh/ImageShare$FailedState;-><init>(Lcom/sec/internal/ims/csh/ImageShare;Lcom/sec/internal/ims/csh/ImageShare$1;)V

    iput-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare;->mFailedState:Lcom/sec/internal/ims/util/State;

    .line 55
    iput-object p2, p0, Lcom/sec/internal/ims/csh/ImageShare;->mIshModule:Lcom/sec/internal/ims/csh/ImageShareModule;

    .line 56
    invoke-static {}, Lcom/sec/internal/ims/util/AtomicGenerator;->generateUniqueLong()J

    move-result-wide v0

    iput-wide v0, p3, Lcom/sec/internal/ims/csh/CshInfo;->shareId:J

    .line 57
    iput-object p3, p0, Lcom/sec/internal/ims/csh/ImageShare;->mContent:Lcom/sec/internal/ims/csh/CshInfo;

    .line 58
    iput-object p1, p0, Lcom/sec/internal/ims/csh/ImageShare;->mImsService:Lcom/sec/internal/ims/csh/IIshServiceInterface;

    .line 59
    invoke-direct {p0}, Lcom/sec/internal/ims/csh/ImageShare;->init()V

    .line 60
    return-void
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/csh/ImageShare;)Lcom/sec/internal/ims/csh/ImageShareModule;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/ImageShare;

    .line 32
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare;->mIshModule:Lcom/sec/internal/ims/csh/ImageShareModule;

    return-object v0
.end method

.method static synthetic access$1000(Lcom/sec/internal/ims/csh/ImageShare;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/ImageShare;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 32
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/csh/ImageShare;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$1100(Lcom/sec/internal/ims/csh/ImageShare;)Lcom/sec/internal/ims/util/State;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/ImageShare;

    .line 32
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare;->mPreRejectedState:Lcom/sec/internal/ims/util/State;

    return-object v0
.end method

.method static synthetic access$1200(Lcom/sec/internal/ims/csh/ImageShare;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/ImageShare;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 32
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/csh/ImageShare;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$1400(Lcom/sec/internal/ims/csh/ImageShare;)Lcom/sec/internal/ims/util/State;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/ImageShare;

    .line 32
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare;->mInProgressState:Lcom/sec/internal/ims/util/State;

    return-object v0
.end method

.method static synthetic access$1500(Lcom/sec/internal/ims/csh/ImageShare;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/ImageShare;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 32
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/csh/ImageShare;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$1600(Lcom/sec/internal/ims/csh/ImageShare;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/ImageShare;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 32
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/csh/ImageShare;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$1800(Lcom/sec/internal/ims/csh/ImageShare;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/ImageShare;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 32
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/csh/ImageShare;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$1900(Lcom/sec/internal/ims/csh/ImageShare;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/ImageShare;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 32
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/csh/ImageShare;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/csh/ImageShare;)Lcom/sec/internal/ims/csh/IIshServiceInterface;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/ImageShare;

    .line 32
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare;->mImsService:Lcom/sec/internal/ims/csh/IIshServiceInterface;

    return-object v0
.end method

.method static synthetic access$2000(Lcom/sec/internal/ims/csh/ImageShare;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/ImageShare;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 32
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/csh/ImageShare;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$2100(Lcom/sec/internal/ims/csh/ImageShare;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/ImageShare;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 32
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/csh/ImageShare;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$2200(Lcom/sec/internal/ims/csh/ImageShare;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/ImageShare;

    .line 32
    invoke-direct {p0}, Lcom/sec/internal/ims/csh/ImageShare;->doRejectIncomingSession()V

    return-void
.end method

.method static synthetic access$2300(Lcom/sec/internal/ims/csh/ImageShare;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/ImageShare;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 32
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/csh/ImageShare;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$2400(Lcom/sec/internal/ims/csh/ImageShare;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/ImageShare;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 32
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/csh/ImageShare;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$2600(Lcom/sec/internal/ims/csh/ImageShare;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/ImageShare;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 32
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/csh/ImageShare;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$2700(Lcom/sec/internal/ims/csh/ImageShare;)Lcom/sec/internal/ims/util/State;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/ImageShare;

    .line 32
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare;->mTransferCompleteState:Lcom/sec/internal/ims/util/State;

    return-object v0
.end method

.method static synthetic access$2800(Lcom/sec/internal/ims/csh/ImageShare;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/ImageShare;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 32
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/csh/ImageShare;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/csh/ImageShare;)Lcom/sec/internal/ims/util/State;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/ImageShare;

    .line 32
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare;->mFailedState:Lcom/sec/internal/ims/util/State;

    return-object v0
.end method

.method static synthetic access$3000(Lcom/sec/internal/ims/csh/ImageShare;)Lcom/sec/internal/ims/util/State;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/ImageShare;

    .line 32
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare;->mFinishedState:Lcom/sec/internal/ims/util/State;

    return-object v0
.end method

.method static synthetic access$3100(Lcom/sec/internal/ims/csh/ImageShare;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/ImageShare;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 32
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/csh/ImageShare;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$3400(Lcom/sec/internal/ims/csh/ImageShare;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/ImageShare;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 32
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/csh/ImageShare;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/csh/ImageShare;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/ImageShare;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 32
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/csh/ImageShare;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$500(Lcom/sec/internal/ims/csh/ImageShare;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/ImageShare;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 32
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/csh/ImageShare;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$600(Lcom/sec/internal/ims/csh/ImageShare;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/ImageShare;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 32
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/csh/ImageShare;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$700(Lcom/sec/internal/ims/csh/ImageShare;)Lcom/sec/internal/ims/util/State;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/ImageShare;

    .line 32
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare;->mOutgoingPendingState:Lcom/sec/internal/ims/util/State;

    return-object v0
.end method

.method static synthetic access$800(Lcom/sec/internal/ims/csh/ImageShare;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/ImageShare;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 32
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/csh/ImageShare;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$900(Lcom/sec/internal/ims/csh/ImageShare;)Lcom/sec/internal/ims/util/State;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/ImageShare;

    .line 32
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare;->mIncomingPendingState:Lcom/sec/internal/ims/util/State;

    return-object v0
.end method

.method private doRejectIncomingSession()V
    .locals 3

    .line 538
    new-instance v0, Lcom/sec/internal/ims/csh/event/CshRejectSessionParams;

    iget v1, p0, Lcom/sec/internal/ims/csh/ImageShare;->mSessionId:I

    new-instance v2, Lcom/sec/internal/ims/csh/ImageShare$1;

    invoke-direct {v2, p0}, Lcom/sec/internal/ims/csh/ImageShare$1;-><init>(Lcom/sec/internal/ims/csh/ImageShare;)V

    invoke-direct {v0, v1, v2}, Lcom/sec/internal/ims/csh/event/CshRejectSessionParams;-><init>(ILcom/sec/internal/ims/csh/ICshSuccessCallback;)V

    .line 554
    .local v0, "Rejectparams":Lcom/sec/internal/ims/csh/event/CshRejectSessionParams;
    iget-object v1, p0, Lcom/sec/internal/ims/csh/ImageShare;->mImsService:Lcom/sec/internal/ims/csh/IIshServiceInterface;

    invoke-interface {v1, v0}, Lcom/sec/internal/ims/csh/IIshServiceInterface;->rejectIshSession(Lcom/sec/internal/ims/csh/event/CshRejectSessionParams;)V

    .line 555
    return-void
.end method

.method private init()V
    .locals 2

    .line 113
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare;->mDefaultState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/csh/ImageShare;->addState(Lcom/sec/internal/ims/util/State;)V

    .line 114
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare;->mInitialState:Lcom/sec/internal/ims/util/State;

    iget-object v1, p0, Lcom/sec/internal/ims/csh/ImageShare;->mDefaultState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/csh/ImageShare;->addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)V

    .line 115
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare;->mOutgoingPendingState:Lcom/sec/internal/ims/util/State;

    iget-object v1, p0, Lcom/sec/internal/ims/csh/ImageShare;->mDefaultState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/csh/ImageShare;->addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)V

    .line 116
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare;->mIncomingPendingState:Lcom/sec/internal/ims/util/State;

    iget-object v1, p0, Lcom/sec/internal/ims/csh/ImageShare;->mDefaultState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/csh/ImageShare;->addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)V

    .line 117
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare;->mInProgressState:Lcom/sec/internal/ims/util/State;

    iget-object v1, p0, Lcom/sec/internal/ims/csh/ImageShare;->mDefaultState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/csh/ImageShare;->addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)V

    .line 118
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare;->mTransferCompleteState:Lcom/sec/internal/ims/util/State;

    iget-object v1, p0, Lcom/sec/internal/ims/csh/ImageShare;->mDefaultState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/csh/ImageShare;->addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)V

    .line 119
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare;->mFinishedState:Lcom/sec/internal/ims/util/State;

    iget-object v1, p0, Lcom/sec/internal/ims/csh/ImageShare;->mDefaultState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/csh/ImageShare;->addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)V

    .line 120
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare;->mPreRejectedState:Lcom/sec/internal/ims/util/State;

    iget-object v1, p0, Lcom/sec/internal/ims/csh/ImageShare;->mDefaultState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/csh/ImageShare;->addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)V

    .line 121
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare;->mFailedState:Lcom/sec/internal/ims/util/State;

    iget-object v1, p0, Lcom/sec/internal/ims/csh/ImageShare;->mDefaultState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/csh/ImageShare;->addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)V

    .line 122
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare;->mInitialState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/csh/ImageShare;->setInitialState(Lcom/sec/internal/ims/util/State;)V

    .line 124
    invoke-virtual {p0}, Lcom/sec/internal/ims/csh/ImageShare;->start()V

    .line 125
    return-void
.end method


# virtual methods
.method public acceptIncomingSession()V
    .locals 2

    .line 101
    const/4 v0, 0x5

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/csh/ImageShare;->obtainMessage(II)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/csh/ImageShare;->sendMessage(Landroid/os/Message;)V

    .line 102
    return-void
.end method

.method public cancelByLocalSession()V
    .locals 2

    .line 105
    const/4 v0, 0x7

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/csh/ImageShare;->obtainMessage(II)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/csh/ImageShare;->sendMessage(Landroid/os/Message;)V

    .line 106
    return-void
.end method

.method public getContent()Lcom/sec/internal/ims/csh/CshInfo;
    .locals 1

    .line 73
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare;->mContent:Lcom/sec/internal/ims/csh/CshInfo;

    return-object v0
.end method

.method public getFileSize()J
    .locals 2

    .line 77
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare;->mContent:Lcom/sec/internal/ims/csh/CshInfo;

    iget-wide v0, v0, Lcom/sec/internal/ims/csh/CshInfo;->dataSize:J

    return-wide v0
.end method

.method public getSessionId()I
    .locals 1

    .line 64
    iget v0, p0, Lcom/sec/internal/ims/csh/ImageShare;->mSessionId:I

    return v0
.end method

.method public incomingSessionDone()V
    .locals 2

    .line 85
    const/4 v0, 0x4

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/csh/ImageShare;->obtainMessage(II)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/csh/ImageShare;->sendMessage(Landroid/os/Message;)V

    .line 86
    return-void
.end method

.method public incomingSessionPreReject()V
    .locals 2

    .line 109
    const/4 v0, 0x3

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/csh/ImageShare;->obtainMessage(II)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/csh/ImageShare;->sendMessage(Landroid/os/Message;)V

    .line 110
    return-void
.end method

.method public sessioinEstablished()V
    .locals 2

    .line 89
    const/16 v0, 0x8

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/csh/ImageShare;->obtainMessage(II)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/csh/ImageShare;->sendMessage(Landroid/os/Message;)V

    .line 90
    return-void
.end method

.method public sessionFailed()V
    .locals 2

    .line 93
    const/16 v0, 0x9

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/csh/ImageShare;->obtainMessage(II)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/csh/ImageShare;->sendMessage(Landroid/os/Message;)V

    .line 94
    return-void
.end method

.method public setSessionId(I)V
    .locals 0
    .param p1, "id"    # I

    .line 68
    iput p1, p0, Lcom/sec/internal/ims/csh/ImageShare;->mSessionId:I

    .line 69
    return-void
.end method

.method public startQutgoingSession()V
    .locals 2

    .line 81
    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/csh/ImageShare;->obtainMessage(II)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/csh/ImageShare;->sendMessage(Landroid/os/Message;)V

    .line 82
    return-void
.end method

.method public transferCompleted()V
    .locals 2

    .line 97
    const/16 v0, 0xa

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/csh/ImageShare;->obtainMessage(II)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/csh/ImageShare;->sendMessage(Landroid/os/Message;)V

    .line 98
    return-void
.end method
