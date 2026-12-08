.class Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;
.super Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;
.source "FtHttpIncomingMessage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/FtHttpIncomingMessage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FtHttpStateMachine"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CompletedState;,
        Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CanceledState;,
        Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InProgressState;,
        Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$AcceptingState;,
        Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;,
        Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$DefaultState;
    }
.end annotation


# instance fields
.field private final mAcceptingState:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$AcceptingState;

.field private final mCanceledState:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CanceledState;

.field private final mCompletedState:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CompletedState;

.field protected final mDbStateTranslator:Lcom/sec/internal/ims/util/MappingTranslator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sec/internal/ims/util/MappingTranslator<",
            "Ljava/lang/Integer;",
            "Lcom/sec/internal/ims/util/State;",
            ">;"
        }
    .end annotation
.end field

.field private final mDefaultState:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$DefaultState;

.field private final mInProgressState:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InProgressState;

.field private final mInitialState:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;

.field protected final mStateTranslator:Lcom/sec/internal/ims/util/MappingTranslator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sec/internal/ims/util/MappingTranslator<",
            "Lcom/sec/internal/ims/util/IState;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;


# direct methods
.method protected constructor <init>(Lcom/sec/internal/ims/im/FtHttpIncomingMessage;Ljava/lang/String;Landroid/os/Looper;)V
    .locals 6
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "looper"    # Landroid/os/Looper;

    .line 106
    iput-object p1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    .line 107
    invoke-direct {p0, p1, p2, p3}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;-><init>(Lcom/sec/internal/ims/im/FtMessage;Ljava/lang/String;Landroid/os/Looper;)V

    .line 156
    new-instance p1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$DefaultState;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$DefaultState;-><init>(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/im/FtHttpIncomingMessage$1;)V

    iput-object p1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->mDefaultState:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$DefaultState;

    .line 512
    new-instance p1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;

    invoke-direct {p1, p0, v0}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;-><init>(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/im/FtHttpIncomingMessage$1;)V

    iput-object p1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->mInitialState:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;

    .line 542
    new-instance p1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$AcceptingState;

    invoke-direct {p1, p0, v0}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$AcceptingState;-><init>(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/im/FtHttpIncomingMessage$1;)V

    iput-object p1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->mAcceptingState:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$AcceptingState;

    .line 823
    new-instance p1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InProgressState;

    invoke-direct {p1, p0, v0}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InProgressState;-><init>(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/im/FtHttpIncomingMessage$1;)V

    iput-object p1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->mInProgressState:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InProgressState;

    .line 873
    new-instance p1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CanceledState;

    invoke-direct {p1, p0, v0}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CanceledState;-><init>(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/im/FtHttpIncomingMessage$1;)V

    iput-object p1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->mCanceledState:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CanceledState;

    .line 913
    new-instance p1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CompletedState;

    invoke-direct {p1, p0, v0}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CompletedState;-><init>(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/im/FtHttpIncomingMessage$1;)V

    iput-object p1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->mCompletedState:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CompletedState;

    .line 915
    new-instance p1, Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    invoke-direct {p1}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;-><init>()V

    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->mInitialState:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;

    .line 917
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object p1

    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->mAcceptingState:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$AcceptingState;

    .line 918
    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p1, v0, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object p1

    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->mInProgressState:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InProgressState;

    .line 919
    const/4 v3, 0x2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p1, v0, v3}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object p1

    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->mCanceledState:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CanceledState;

    .line 920
    const/4 v4, 0x4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {p1, v0, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object p1

    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->mCompletedState:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CompletedState;

    .line 921
    const/4 v5, 0x3

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {p1, v0, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object p1

    .line 922
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->buildTranslator()Lcom/sec/internal/ims/util/MappingTranslator;

    move-result-object p1

    iput-object p1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->mStateTranslator:Lcom/sec/internal/ims/util/MappingTranslator;

    .line 924
    new-instance p1, Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    invoke-direct {p1}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;-><init>()V

    .line 926
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->mInitialState:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;

    invoke-virtual {p1, v1, v0}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object p1

    .line 927
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->mAcceptingState:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$AcceptingState;

    invoke-virtual {p1, v2, v0}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object p1

    .line 928
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->mInProgressState:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InProgressState;

    invoke-virtual {p1, v3, v0}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object p1

    .line 929
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->mCanceledState:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CanceledState;

    invoke-virtual {p1, v4, v0}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object p1

    .line 930
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->mCompletedState:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CompletedState;

    invoke-virtual {p1, v5, v0}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object p1

    .line 931
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->buildTranslator()Lcom/sec/internal/ims/util/MappingTranslator;

    move-result-object p1

    iput-object p1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->mDbStateTranslator:Lcom/sec/internal/ims/util/MappingTranslator;

    .line 108
    return-void
.end method

.method static synthetic access$1000(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;)Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$AcceptingState;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    .line 104
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->mAcceptingState:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$AcceptingState;

    return-object v0
.end method

.method static synthetic access$1100(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 104
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$1200(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 104
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$1300(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;
    .param p1, "x1"    # I

    .line 104
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$1400(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;
    .param p1, "x1"    # I

    .line 104
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$1500(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 104
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$1700(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 104
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$2000(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 104
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$2100(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 104
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$2300(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;
    .param p1, "x1"    # I

    .line 104
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$2400(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 104
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$2500(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;
    .param p1, "x1"    # I

    .line 104
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$2600(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;
    .param p1, "x1"    # I

    .line 104
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$2700(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 104
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$2800(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;
    .param p1, "x1"    # I

    .line 104
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$2900(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 104
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;)Lcom/sec/internal/ims/util/IState;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    .line 104
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->getCurrentState()Lcom/sec/internal/ims/util/IState;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$3000(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 104
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$3100(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;)Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CompletedState;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    .line 104
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->mCompletedState:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CompletedState;

    return-object v0
.end method

.method static synthetic access$3200(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 104
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$3300(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 104
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$3400(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;
    .param p1, "x1"    # I

    .line 104
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$3500(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 104
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$3600(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 104
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$3700(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;
    .param p1, "x1"    # I

    .line 104
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$3800(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;
    .param p1, "x1"    # I

    .line 104
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$3900(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 104
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;)Lcom/sec/internal/ims/util/IState;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    .line 104
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->getCurrentState()Lcom/sec/internal/ims/util/IState;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$4000(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 104
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$4100(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 104
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$4200(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 104
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$4300(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 104
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$4500(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 104
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$600(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;)Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CanceledState;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    .line 104
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->mCanceledState:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CanceledState;

    return-object v0
.end method

.method static synthetic access$700(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 104
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$800(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;)Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InProgressState;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    .line 104
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->mInProgressState:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InProgressState;

    return-object v0
.end method

.method static synthetic access$900(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 104
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method


# virtual methods
.method protected getState(Ljava/lang/Integer;)Lcom/sec/internal/ims/util/State;
    .locals 1
    .param p1, "stateId"    # Ljava/lang/Integer;

    .line 941
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->mDbStateTranslator:Lcom/sec/internal/ims/util/MappingTranslator;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/MappingTranslator;->translate(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/util/State;

    return-object v0
.end method

.method public getState()Ljava/lang/String;
    .locals 1

    .line 112
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->getCurrentState()Lcom/sec/internal/ims/util/IState;

    move-result-object v0

    if-nez v0, :cond_0

    .line 113
    const/4 v0, 0x0

    return-object v0

    .line 115
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->getCurrentState()Lcom/sec/internal/ims/util/IState;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/internal/ims/util/IState;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected getStateId()I
    .locals 2

    .line 935
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->mStateTranslator:Lcom/sec/internal/ims/util/MappingTranslator;

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->getCurrentState()Lcom/sec/internal/ims/util/IState;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/MappingTranslator;->translate(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 936
    .local v0, "ret":Ljava/lang/Integer;
    if-nez v0, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    :goto_0
    return v1
.end method

.method protected initState(Lcom/sec/internal/ims/util/State;)V
    .locals 3
    .param p1, "currentState"    # Lcom/sec/internal/ims/util/State;

    .line 121
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->mDefaultState:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$DefaultState;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->addState(Lcom/sec/internal/ims/util/State;)V

    .line 122
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->mInitialState:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->mDefaultState:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$DefaultState;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)V

    .line 123
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->mAcceptingState:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$AcceptingState;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->mDefaultState:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$DefaultState;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)V

    .line 124
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->mInProgressState:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InProgressState;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->mDefaultState:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$DefaultState;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)V

    .line 125
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->mCanceledState:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CanceledState;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->mDefaultState:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$DefaultState;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)V

    .line 126
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->mCompletedState:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CompletedState;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->mDefaultState:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$DefaultState;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)V

    .line 128
    invoke-static {}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->access$200()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setting current state as "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/util/State;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " for messageId : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget v2, v2, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 130
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->setInitialState(Lcom/sec/internal/ims/util/State;)V

    .line 131
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->start()V

    .line 132
    return-void
.end method
