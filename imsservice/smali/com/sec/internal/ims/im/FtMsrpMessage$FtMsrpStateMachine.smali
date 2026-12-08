.class Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
.super Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;
.source "FtMsrpMessage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/FtMsrpMessage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FtMsrpStateMachine"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;,
        Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CancelingState;,
        Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CompletedState;,
        Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$InProgressState;,
        Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;,
        Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;,
        Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AttachedState;,
        Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$InitialState;,
        Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$DefaultState;
    }
.end annotation


# instance fields
.field private final mAcceptingState:Lcom/sec/internal/ims/util/State;

.field private final mAttachedState:Lcom/sec/internal/ims/util/State;

.field private final mCanceledState:Lcom/sec/internal/ims/util/State;

.field private final mCancelingState:Lcom/sec/internal/ims/util/State;

.field private final mCompletedState:Lcom/sec/internal/ims/util/State;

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

.field private final mDefaultState:Lcom/sec/internal/ims/util/State;

.field private final mInProgressState:Lcom/sec/internal/ims/util/State;

.field private final mInitialState:Lcom/sec/internal/ims/util/State;

.field private final mSendingState:Lcom/sec/internal/ims/util/State;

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

.field final synthetic this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;


# direct methods
.method protected constructor <init>(Lcom/sec/internal/ims/im/FtMsrpMessage;Ljava/lang/String;Landroid/os/Looper;)V
    .locals 10
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "looper"    # Landroid/os/Looper;

    .line 107
    iput-object p1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    .line 108
    invoke-direct {p0, p1, p2, p3}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;-><init>(Lcom/sec/internal/ims/im/FtMessage;Ljava/lang/String;Landroid/os/Looper;)V

    .line 168
    new-instance p1, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$DefaultState;

    invoke-direct {p1, p0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$DefaultState;-><init>(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)V

    iput-object p1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mDefaultState:Lcom/sec/internal/ims/util/State;

    .line 482
    new-instance p1, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$InitialState;

    invoke-direct {p1, p0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$InitialState;-><init>(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)V

    iput-object p1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mInitialState:Lcom/sec/internal/ims/util/State;

    .line 631
    new-instance p1, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AttachedState;

    invoke-direct {p1, p0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AttachedState;-><init>(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)V

    iput-object p1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mAttachedState:Lcom/sec/internal/ims/util/State;

    .line 910
    new-instance p1, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;

    invoke-direct {p1, p0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;-><init>(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)V

    iput-object p1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mSendingState:Lcom/sec/internal/ims/util/State;

    .line 1025
    new-instance p1, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;

    invoke-direct {p1, p0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;-><init>(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)V

    iput-object p1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mAcceptingState:Lcom/sec/internal/ims/util/State;

    .line 1177
    new-instance p1, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$InProgressState;

    invoke-direct {p1, p0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$InProgressState;-><init>(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)V

    iput-object p1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mInProgressState:Lcom/sec/internal/ims/util/State;

    .line 1247
    new-instance p1, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CompletedState;

    invoke-direct {p1, p0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CompletedState;-><init>(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)V

    iput-object p1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mCompletedState:Lcom/sec/internal/ims/util/State;

    .line 1378
    new-instance p1, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CancelingState;

    invoke-direct {p1, p0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CancelingState;-><init>(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)V

    iput-object p1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mCancelingState:Lcom/sec/internal/ims/util/State;

    .line 1552
    new-instance p1, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;

    invoke-direct {p1, p0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;-><init>(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)V

    iput-object p1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mCanceledState:Lcom/sec/internal/ims/util/State;

    .line 1575
    new-instance p1, Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    invoke-direct {p1}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;-><init>()V

    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mInitialState:Lcom/sec/internal/ims/util/State;

    .line 1577
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object p1

    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mAttachedState:Lcom/sec/internal/ims/util/State;

    .line 1578
    const/4 v2, 0x6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p1, v0, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object p1

    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mSendingState:Lcom/sec/internal/ims/util/State;

    .line 1579
    const/16 v3, 0x9

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p1, v0, v3}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object p1

    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mAcceptingState:Lcom/sec/internal/ims/util/State;

    .line 1580
    const/4 v4, 0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {p1, v0, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object p1

    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mInProgressState:Lcom/sec/internal/ims/util/State;

    .line 1581
    const/4 v5, 0x2

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {p1, v0, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object p1

    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mCompletedState:Lcom/sec/internal/ims/util/State;

    .line 1582
    const/4 v6, 0x3

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {p1, v0, v6}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object p1

    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mCancelingState:Lcom/sec/internal/ims/util/State;

    .line 1583
    const/4 v7, 0x7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {p1, v0, v7}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object p1

    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mCanceledState:Lcom/sec/internal/ims/util/State;

    .line 1584
    const/4 v8, 0x4

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {p1, v0, v9}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object p1

    .line 1585
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->buildTranslator()Lcom/sec/internal/ims/util/MappingTranslator;

    move-result-object p1

    iput-object p1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mStateTranslator:Lcom/sec/internal/ims/util/MappingTranslator;

    .line 1587
    new-instance p1, Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    invoke-direct {p1}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;-><init>()V

    .line 1589
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mInitialState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p1, v1, v0}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object p1

    .line 1590
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mCanceledState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p1, v2, v0}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object p1

    .line 1591
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mCanceledState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p1, v5, v0}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object p1

    .line 1592
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mCanceledState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p1, v4, v0}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object p1

    .line 1593
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mCompletedState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p1, v6, v0}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object p1

    .line 1594
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mCanceledState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p1, v7, v0}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object p1

    .line 1595
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mCanceledState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p1, v0, v1}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object p1

    .line 1596
    const/4 v0, 0x5

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mCanceledState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p1, v0, v1}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object p1

    .line 1597
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mCanceledState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p1, v3, v0}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object p1

    .line 1598
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->buildTranslator()Lcom/sec/internal/ims/util/MappingTranslator;

    move-result-object p1

    iput-object p1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mDbStateTranslator:Lcom/sec/internal/ims/util/MappingTranslator;

    .line 109
    return-void
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1000(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$10000(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$10100(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->loge(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$10200(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$10300(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$10400(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # I

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$10500(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$10600(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$10700(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$10800(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$10900(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1100(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Z)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Z

    .line 106
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->onAttachFile(Z)V

    return-void
.end method

.method static synthetic access$11000(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$11100(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$11200(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$11300(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$11400(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$11500(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$11600(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # I

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$11700(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # I

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$11900(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # I

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$1200(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    .line 106
    invoke-direct {p0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->onCreateThumbnail()V

    return-void
.end method

.method static synthetic access$12000(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$12100(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$12200(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$1300(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Z)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Z

    .line 106
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->onFileTransferInviteReceived(Z)V

    return-void
.end method

.method static synthetic access$1400(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)Lcom/sec/internal/ims/util/State;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    .line 106
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mAttachedState:Lcom/sec/internal/ims/util/State;

    return-object v0
.end method

.method static synthetic access$1500(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$1700(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$1800(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Landroid/os/Message;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)Lcom/sec/internal/ims/util/State;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    .line 106
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mAcceptingState:Lcom/sec/internal/ims/util/State;

    return-object v0
.end method

.method static synthetic access$2100(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2200(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    .line 106
    invoke-direct {p0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->onSendSlmFile()V

    return-void
.end method

.method static synthetic access$2300(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    .line 106
    invoke-direct {p0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->onSendFile()V

    return-void
.end method

.method static synthetic access$2400(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$2500(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$2900(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$3000(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3100(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3200(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3300(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # I

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$3400(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)Lcom/sec/internal/ims/util/State;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    .line 106
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mInProgressState:Lcom/sec/internal/ims/util/State;

    return-object v0
.end method

.method static synthetic access$3500(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$3600(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$3700(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$3800(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$3900(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)Lcom/sec/internal/ims/util/State;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    .line 106
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mCancelingState:Lcom/sec/internal/ims/util/State;

    return-object v0
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$4000(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$4100(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;

    .line 106
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->handleRaceCondition(Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;)V

    return-void
.end method

.method static synthetic access$4200(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$4300(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$4400(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$4500(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$4600(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # I

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$4700(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$4800(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)Lcom/sec/internal/ims/util/State;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    .line 106
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mCompletedState:Lcom/sec/internal/ims/util/State;

    return-object v0
.end method

.method static synthetic access$4900(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$500(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)Lcom/sec/internal/ims/util/IState;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    .line 106
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->getCurrentState()Lcom/sec/internal/ims/util/IState;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$5000(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$5100(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$5200(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$5400(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$5500(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # I

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$5600(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$5700(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$5800(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$5900(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;Lcom/sec/internal/ims/im/ImError;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;
    .param p2, "x2"    # Lcom/sec/internal/ims/im/ImError;

    .line 106
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->handleFTFailure(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;Lcom/sec/internal/ims/im/ImError;)V

    return-void
.end method

.method static synthetic access$600(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)Lcom/sec/internal/ims/util/IState;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    .line 106
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->getCurrentState()Lcom/sec/internal/ims/util/IState;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$6000(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$6100(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$6200(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$6300(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$6400(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$6500(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$6600(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$6700(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$6800(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->loge(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$6900(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$700(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->loge(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$7000(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$7100(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # I

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$7200(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$7300(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->loge(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$7400(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$7500(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$7600(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # I

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$7700(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$7800(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$7900(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$800(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    .line 106
    invoke-direct {p0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->onAttachSlmFile()V

    return-void
.end method

.method static synthetic access$8000(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$8100(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$8200(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$8300(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$8400(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$8500(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$8600(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$8700(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$8800(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$8900(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    .line 106
    invoke-direct {p0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->handleFallbackToSlm()V

    return-void
.end method

.method static synthetic access$900(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)Lcom/sec/internal/ims/util/State;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    .line 106
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mCanceledState:Lcom/sec/internal/ims/util/State;

    return-object v0
.end method

.method static synthetic access$9000(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$9100(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$9200(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$9300(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$9400(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # I

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$9500(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # I

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$9600(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$9700(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$9800(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$9900(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method private getFileDurationTime(Ljava/lang/String;)I
    .locals 6
    .param p1, "filePath"    # Ljava/lang/String;

    .line 364
    const/4 v0, 0x0

    .line 366
    .local v0, "duration":I
    const/4 v1, -0x1

    if-nez p1, :cond_0

    .line 367
    return v1

    .line 370
    :cond_0
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 372
    .local v2, "targetFile":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_1

    .line 373
    return v1

    .line 376
    :cond_1
    new-instance v1, Landroid/media/MediaMetadataRetriever;

    invoke-direct {v1}, Landroid/media/MediaMetadataRetriever;-><init>()V

    .line 377
    .local v1, "retriever":Landroid/media/MediaMetadataRetriever;
    const/4 v3, 0x0

    .line 380
    .local v3, "fis":Ljava/io/FileInputStream;
    :try_start_0
    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    move-object v3, v4

    .line 381
    invoke-virtual {v3}, Ljava/io/FileInputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/media/MediaMetadataRetriever;->setDataSource(Ljava/io/FileDescriptor;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 386
    nop

    .line 387
    :try_start_1
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 391
    :cond_2
    :goto_0
    goto :goto_1

    .line 389
    :catch_0
    move-exception v4

    .line 390
    .local v4, "e":Ljava/io/IOException;
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V

    .line 392
    .end local v4    # "e":Ljava/io/IOException;
    goto :goto_1

    .line 385
    :catchall_0
    move-exception v4

    goto :goto_3

    .line 382
    :catch_1
    move-exception v4

    .line 383
    .local v4, "e":Ljava/lang/Exception;
    :try_start_2
    invoke-virtual {v4}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 386
    .end local v4    # "e":Ljava/lang/Exception;
    if-eqz v3, :cond_2

    .line 387
    :try_start_3
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_0

    .line 394
    :goto_1
    const/16 v4, 0x9

    .line 396
    :try_start_4
    invoke-virtual {v1, v4}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object v4

    .line 395
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    move v0, v4

    .line 397
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getFileDurationTime, time = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V
    :try_end_4
    .catch Ljava/lang/NumberFormatException; {:try_start_4 .. :try_end_4} :catch_2

    .line 400
    goto :goto_2

    .line 398
    :catch_2
    move-exception v4

    .line 399
    .local v4, "e":Ljava/lang/NumberFormatException;
    invoke-virtual {v4}, Ljava/lang/NumberFormatException;->printStackTrace()V

    .line 401
    .end local v4    # "e":Ljava/lang/NumberFormatException;
    :goto_2
    return v0

    .line 386
    :goto_3
    if-eqz v3, :cond_3

    .line 387
    :try_start_5
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_3

    goto :goto_4

    .line 389
    :catch_3
    move-exception v5

    .line 390
    .local v5, "e":Ljava/io/IOException;
    invoke-virtual {v5}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_5

    .line 391
    .end local v5    # "e":Ljava/io/IOException;
    :cond_3
    :goto_4
    nop

    :goto_5
    throw v4
.end method

.method private handleFTFailure(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;Lcom/sec/internal/ims/im/ImError;)V
    .locals 7
    .param p1, "statusCode"    # Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;
    .param p2, "ftError"    # Lcom/sec/internal/ims/im/ImError;

    .line 815
    sget-object v0, Lcom/sec/internal/ims/im/FtMsrpMessage$1;->$SwitchMap$com$sec$internal$ims$im$strategy$IMnoStrategy$StatusCode:[I

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    const-wide/16 v2, 0x3e8

    const/4 v4, 0x0

    const/16 v5, 0x12

    const/4 v6, 0x0

    packed-switch v0, :pswitch_data_0

    .line 863
    invoke-direct {p0, p2, v4}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->setCancelReason(Lcom/sec/internal/ims/im/ImError;Z)V

    goto/16 :goto_0

    .line 859
    :pswitch_0
    invoke-direct {p0, p2, v4}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->setCancelReason(Lcom/sec/internal/ims/im/ImError;Z)V

    .line 860
    goto/16 :goto_0

    .line 855
    :pswitch_1
    invoke-direct {p0, p2, v1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->setCancelReason(Lcom/sec/internal/ims/im/ImError;Z)V

    .line 856
    goto/16 :goto_0

    .line 841
    :pswitch_2
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-static {p2}, Lcom/sec/internal/ims/im/FtMessage;->translateToCancelReason(Lcom/sec/internal/ims/im/ImError;)Lcom/sec/internal/ims/im/CancelReason;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    .line 842
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtMsrpMessage;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage;->mListener:Lcom/sec/internal/ims/im/FtMessageListener;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mChatId:Ljava/lang/String;

    .line 843
    invoke-interface {v1, v2}, Lcom/sec/internal/ims/im/FtMessageListener;->onRequestParticipantUris(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v1

    .line 842
    invoke-interface {v0, v1, v4, p2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->forceRefreshCapability(Ljava/util/Set;ZLcom/sec/internal/ims/im/ImError;)V

    .line 845
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mDirection:Lcom/sec/internal/ims/im/ImDirection;

    sget-object v1, Lcom/sec/internal/ims/im/ImDirection;->INCOMING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne v0, v1, :cond_0

    .line 846
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mCanceledState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    goto :goto_0

    .line 848
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SendingState: fallback to FtSLM: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    .line 849
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iput-object v6, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    .line 850
    invoke-direct {p0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->handleFallbackToSlm()V

    .line 852
    goto :goto_0

    .line 837
    :pswitch_3
    invoke-virtual {p0, v5}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->sendMessage(Landroid/os/Message;)V

    .line 838
    goto :goto_0

    .line 832
    :pswitch_4
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-static {v0, v6}, Lcom/sec/internal/ims/im/FtMsrpMessage;->access$2602(Lcom/sec/internal/ims/im/FtMsrpMessage;Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    .line 833
    invoke-virtual {p0, v5}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0, v2, v3}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->sendMessageDelayed(Landroid/os/Message;J)V

    .line 834
    goto :goto_0

    .line 826
    :pswitch_5
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-static {v0, v6}, Lcom/sec/internal/ims/im/FtMsrpMessage;->access$2602(Lcom/sec/internal/ims/im/FtMsrpMessage;Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    .line 827
    invoke-virtual {p0, v5}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    .line 828
    invoke-static {v1}, Lcom/sec/internal/ims/im/FtMsrpMessage;->access$5300(Lcom/sec/internal/ims/im/FtMsrpMessage;)I

    move-result v1

    int-to-long v4, v1

    mul-long/2addr v4, v2

    .line 827
    invoke-virtual {p0, v0, v4, v5}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->sendMessageDelayed(Landroid/os/Message;J)V

    .line 829
    goto :goto_0

    .line 817
    :pswitch_6
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-static {v0, v6}, Lcom/sec/internal/ims/im/FtMsrpMessage;->access$2602(Lcom/sec/internal/ims/im/FtMsrpMessage;Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    .line 818
    sget-object v0, Lcom/sec/internal/ims/im/ImError;->UNSUPPORTED_URI_SCHEME:Lcom/sec/internal/ims/im/ImError;

    if-ne p2, v0, :cond_1

    .line 819
    const-string v0, "onSendFileDone retry with other URI format"

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    .line 820
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/im/FtMsrpMessage;->access$2702(Lcom/sec/internal/ims/im/FtMsrpMessage;Z)Z

    .line 822
    :cond_1
    invoke-virtual {p0, v5}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->sendMessage(Landroid/os/Message;)V

    .line 823
    nop

    .line 866
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private handleFallbackToSlm()V
    .locals 4

    .line 879
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-static {v0}, Lcom/sec/internal/ims/im/FtMsrpMessage;->access$1900(Lcom/sec/internal/ims/im/FtMsrpMessage;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 880
    const-string v0, "handleFallbackToSlm: Chatbot, Display Error"

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    .line 881
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->FORBIDDEN_NO_RETRY_FALLBACK:Lcom/sec/internal/ims/im/CancelReason;

    iput-object v1, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    .line 882
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mCanceledState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    goto/16 :goto_0

    .line 883
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-wide v0, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFileSize:J

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImConfig;->getSlmMaxMsgSize()J

    move-result-wide v2

    cmp-long v0, v0, v2

    const/4 v1, 0x1

    if-lez v0, :cond_2

    .line 884
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-static {v0}, Lcom/sec/internal/ims/im/FtMsrpMessage;->access$2000(Lcom/sec/internal/ims/im/FtMsrpMessage;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onSendFileDone mIsResizable="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-boolean v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage;->mIsResizable:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 885
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-boolean v0, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mIsResizable:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    .line 886
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtMsrpMessage;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    const-string/jumbo v2, "support_large_msg_resizing"

    invoke-interface {v0, v2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 887
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/FtMsrpMessage;->setSlmSvcMsg(Z)V

    .line 889
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mRawHandle:Ljava/lang/Object;

    .line 890
    const-string/jumbo v0, "request resizing for LMM"

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    .line 891
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mListener:Lcom/sec/internal/ims/im/FtMessageListener;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v2, v1, Lcom/sec/internal/ims/im/FtMsrpMessage;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    .line 892
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImConfig;->getSlmMaxMsgSize()J

    move-result-wide v2

    .line 891
    invoke-interface {v0, v1, v2, v3}, Lcom/sec/internal/ims/im/FtMessageListener;->onFileResizingNeeded(Lcom/sec/internal/ims/im/FtMessage;J)V

    .line 893
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mSendingState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    goto :goto_0

    .line 896
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-static {v0}, Lcom/sec/internal/ims/im/FtMsrpMessage;->access$2000(Lcom/sec/internal/ims/im/FtMsrpMessage;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "File size is greater than allowed MaxSlmSize mFileSize:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-wide v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFileSize:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ", SLMMaxMsgSize:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    .line 899
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImConfig;->getSlmMaxMsgSize()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 896
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 901
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-static {v0}, Lcom/sec/internal/ims/im/FtMsrpMessage;->access$1600(Lcom/sec/internal/ims/im/FtMsrpMessage;)V

    .line 902
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mCanceledState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    goto :goto_0

    .line 905
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/FtMsrpMessage;->setSlmSvcMsg(Z)V

    .line 906
    invoke-direct {p0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->onSendSlmFile()V

    .line 908
    :goto_0
    return-void
.end method

.method private handleRaceCondition(Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;)V
    .locals 6
    .param p1, "event"    # Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;

    .line 1555
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleRaceCondition msgId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage;->mId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    .line 1560
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtMsrpMessage;->isOutgoing()Z

    move-result v0

    const/4 v1, 0x4

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-wide v2, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mTransferredBytes:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-eqz v0, :cond_0

    .line 1561
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v2, p1, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mRawHandle:Ljava/lang/Object;

    iput-object v2, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mRawHandle:Ljava/lang/Object;

    .line 1562
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mAcceptingState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    .line 1563
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->sendMessage(I)V

    goto :goto_0

    .line 1564
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtMsrpMessage;->isOutgoing()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtMsrpMessage;->getIsSlmSvcMsg()Z

    move-result v0

    if-nez v0, :cond_1

    iget-boolean v0, p1, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mIsSlmSvcMsg:Z

    if-eqz v0, :cond_1

    .line 1565
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-static {v0}, Lcom/sec/internal/ims/im/FtMsrpMessage;->access$2000(Lcom/sec/internal/ims/im/FtMsrpMessage;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v2, "updateFtMsrpMessageInfo: service has been changed to SLM by sender."

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1566
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-static {v0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage;->access$11800(Lcom/sec/internal/ims/im/FtMsrpMessage;Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;)V

    .line 1567
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mAcceptingState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    .line 1568
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->sendMessage(I)V

    goto :goto_0

    .line 1570
    :cond_1
    const-string v0, "Cancel Incoming FT"

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    .line 1571
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    sget-object v1, Lcom/sec/internal/ims/im/FtRejectReason;->BUSY_HERE:Lcom/sec/internal/ims/im/FtRejectReason;

    invoke-virtual {v0, v1, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage;->sendRejectFtSession(Lcom/sec/internal/ims/im/FtRejectReason;Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;)V

    .line 1573
    :goto_0
    return-void
.end method

.method private onAttachFile(Z)V
    .locals 9
    .param p1, "checkCapability"    # Z

    .line 275
    if-eqz p1, :cond_5

    .line 276
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    .line 277
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtMsrpMessage;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage;->mListener:Lcom/sec/internal/ims/im/FtMessageListener;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mChatId:Ljava/lang/String;

    .line 278
    invoke-interface {v1, v2}, Lcom/sec/internal/ims/im/FtMessageListener;->onRequestParticipantUris(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v1

    sget v2, Lcom/sec/ims/options/Capabilities;->FEATURE_FT_SERVICE:I

    int-to-long v2, v2

    .line 277
    invoke-interface {v0, v1, v2, v3}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->checkCapability(Ljava/util/Set;J)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    move-result-object v0

    .line 280
    .local v0, "strategyResponse":Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;->getStatusCode()Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    move-result-object v1

    .line 282
    .local v1, "code":Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;
    sget-object v2, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_LEGACY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    if-eq v1, v2, :cond_0

    sget-object v2, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_SLM:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    if-ne v1, v2, :cond_1

    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    .line 283
    invoke-static {v2}, Lcom/sec/internal/ims/im/FtMsrpMessage;->access$1900(Lcom/sec/internal/ims/im/FtMsrpMessage;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 284
    const-string v2, "AttachedState: Chatbot, Display Error"

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    .line 285
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    sget-object v3, Lcom/sec/internal/ims/im/CancelReason;->FORBIDDEN_NO_RETRY_FALLBACK:Lcom/sec/internal/ims/im/CancelReason;

    iput-object v3, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    .line 286
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mCanceledState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    .line 287
    return-void

    .line 292
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-boolean v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mIsResuming:Z

    const-string v3, "AttachedState: fallback to Legacy"

    if-eqz v2, :cond_3

    .line 293
    sget-object v2, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_SLM:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    if-eq v1, v2, :cond_2

    sget-object v2, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_LEGACY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    if-ne v1, v2, :cond_5

    .line 295
    :cond_2
    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    .line 296
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-static {v2}, Lcom/sec/internal/ims/im/FtMsrpMessage;->access$1600(Lcom/sec/internal/ims/im/FtMsrpMessage;)V

    .line 297
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mCanceledState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    .line 298
    return-void

    .line 301
    :cond_3
    sget-object v2, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_SLM:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    if-ne v1, v2, :cond_4

    .line 302
    invoke-direct {p0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->onAttachSlmFile()V

    .line 303
    return-void

    .line 304
    :cond_4
    sget-object v2, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_LEGACY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    if-ne v1, v2, :cond_5

    .line 305
    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    .line 306
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-static {v2}, Lcom/sec/internal/ims/im/FtMsrpMessage;->access$1600(Lcom/sec/internal/ims/im/FtMsrpMessage;)V

    .line 307
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mCanceledState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    .line 308
    return-void

    .line 320
    .end local v0    # "strategyResponse":Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    .end local v1    # "code":Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;
    :cond_5
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImConfig;->getMaxSizeExtraFileTr()J

    move-result-wide v0

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    .line 321
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImConfig;->getMaxSizeFileTr()J

    move-result-wide v2

    .line 320
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .line 323
    .local v0, "MaxSizeFileTr":J
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/FtMsrpMessage;->isOutgoing()Z

    move-result v2

    if-eqz v2, :cond_6

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_6

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-wide v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFileSize:J

    cmp-long v2, v2, v0

    if-lez v2, :cond_6

    .line 324
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Attached file ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-wide v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFileSize:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, ") exceeds MaxSizeFileTr ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->loge(Ljava/lang/String;)V

    .line 326
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    sget-object v3, Lcom/sec/internal/ims/im/CancelReason;->TOO_LARGE:Lcom/sec/internal/ims/im/CancelReason;

    iput-object v3, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    .line 327
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mCanceledState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    .line 328
    return-void

    .line 331
    :cond_6
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/FtMsrpMessage;->isOutgoing()Z

    move-result v2

    if-eqz v2, :cond_8

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mContentType:Ljava/lang/String;

    const-string/jumbo v3, "video"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_7

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mContentType:Ljava/lang/String;

    const-string v3, "audio"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 333
    :cond_7
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v3, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFilePath:Ljava/lang/String;

    invoke-direct {p0, v3}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->getFileDurationTime(Ljava/lang/String;)I

    move-result v3

    iput v3, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mTimeDuration:I

    .line 336
    :cond_8
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-boolean v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mIsResuming:Z

    if-eqz v2, :cond_9

    .line 337
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-static {}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateContributionId()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mContributionId:Ljava/lang/String;

    .line 340
    :cond_9
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/FtMsrpMessage;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v2

    const-string/jumbo v3, "support_quickft"

    invoke-interface {v2, v3}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 341
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    new-instance v3, Ljava/io/File;

    iget-object v4, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFilePath:Ljava/lang/String;

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const-string v4, "SHA1"

    invoke-static {v3, v4}, Lcom/sec/internal/ims/util/FingerPrintGenerator;->getFileMD5(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFileFingerPrint:Ljava/lang/String;

    .line 342
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getFileMD5: mFilePath: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFilePath:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " mFileFingerPrint: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFileFingerPrint:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    .line 344
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFileFingerPrint:Ljava/lang/String;

    if-nez v2, :cond_a

    .line 345
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    const-string v3, ""

    iput-object v3, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFileFingerPrint:Ljava/lang/String;

    .line 349
    :cond_a
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/FtMsrpMessage;->isOutgoing()Z

    move-result v2

    if-eqz v2, :cond_b

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImConfig;->isFtThumb()Z

    move-result v2

    if-eqz v2, :cond_b

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mThumbnailPath:Ljava/lang/String;

    if-nez v2, :cond_b

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mThumbnailTool:Lcom/sec/internal/ims/util/ThumbnailTool;

    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage;->mContentType:Ljava/lang/String;

    .line 350
    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/util/ThumbnailTool;->isSupported(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_b

    .line 351
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mThumbnailTool:Lcom/sec/internal/ims/util/ThumbnailTool;

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/ThumbnailTool;->getThumbSavedDirectory()Ljava/lang/String;

    move-result-object v2

    .line 352
    .local v2, "thumbDir":Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage;->mThumbnailTool:Lcom/sec/internal/ims/util/ThumbnailTool;

    iget-object v4, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFilePath:Ljava/lang/String;

    iget-object v5, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-wide v6, v5, Lcom/sec/internal/ims/im/FtMsrpMessage;->MAX_SIZE_THUMBNAIL:J

    const/16 v5, 0x13

    .line 353
    invoke-virtual {p0, v5}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v8

    .line 352
    move-object v5, v2

    invoke-virtual/range {v3 .. v8}, Lcom/sec/internal/ims/util/ThumbnailTool;->createThumb(Ljava/lang/String;Ljava/lang/String;JLandroid/os/Message;)V

    .line 354
    return-void

    .line 356
    .end local v2    # "thumbDir":Ljava/lang/String;
    :cond_b
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mAttachedState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    .line 357
    return-void
.end method

.method private onAttachSlmFile()V
    .locals 5

    .line 246
    const-string v0, "onAttachSlmFile()"

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    .line 247
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-static {v0}, Lcom/sec/internal/ims/im/FtMsrpMessage;->access$1900(Lcom/sec/internal/ims/im/FtMsrpMessage;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 248
    const-string v0, "onAttachSlmFile: Chatbot, Display Error"

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    .line 249
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->FORBIDDEN_NO_RETRY_FALLBACK:Lcom/sec/internal/ims/im/CancelReason;

    iput-object v1, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    .line 250
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mCanceledState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    goto/16 :goto_0

    .line 251
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-wide v0, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFileSize:J

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImConfig;->getSlmMaxMsgSize()J

    move-result-wide v2

    cmp-long v0, v0, v2

    const/4 v1, 0x1

    if-lez v0, :cond_2

    .line 252
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-static {v0}, Lcom/sec/internal/ims/im/FtMsrpMessage;->access$2000(Lcom/sec/internal/ims/im/FtMsrpMessage;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onAttachSlmFile mIsResizable="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-boolean v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage;->mIsResizable:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 253
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-boolean v0, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mIsResizable:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    .line 254
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtMsrpMessage;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    const-string/jumbo v2, "support_large_msg_resizing"

    invoke-interface {v0, v2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 255
    const-string/jumbo v0, "request resizing for LMM"

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    .line 256
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mListener:Lcom/sec/internal/ims/im/FtMessageListener;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v3, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImConfig;->getSlmMaxMsgSize()J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Lcom/sec/internal/ims/im/FtMessageListener;->onFileResizingNeeded(Lcom/sec/internal/ims/im/FtMessage;J)V

    .line 257
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/FtMsrpMessage;->setSlmSvcMsg(Z)V

    goto :goto_0

    .line 260
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-static {v0}, Lcom/sec/internal/ims/im/FtMsrpMessage;->access$2000(Lcom/sec/internal/ims/im/FtMsrpMessage;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "File size is greater than allowed MaxSlmSize mFileSize:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-wide v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFileSize:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ", SLMMaxMsgSize:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    .line 263
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImConfig;->getSlmMaxMsgSize()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 260
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 265
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-static {v0}, Lcom/sec/internal/ims/im/FtMsrpMessage;->access$1600(Lcom/sec/internal/ims/im/FtMsrpMessage;)V

    .line 266
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mCanceledState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    goto :goto_0

    .line 269
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/FtMsrpMessage;->setSlmSvcMsg(Z)V

    .line 270
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mAttachedState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    .line 272
    :goto_0
    return-void
.end method

.method private onCreateThumbnail()V
    .locals 1

    .line 360
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mAttachedState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    .line 361
    return-void
.end method

.method private onFileTransferInviteReceived(Z)V
    .locals 9
    .param p1, "isResumed"    # Z

    .line 405
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mStatus:Lcom/sec/internal/ims/im/MessageBase$Status;

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Status;->BLOCKED:Lcom/sec/internal/ims/im/MessageBase$Status;

    if-ne v0, v1, :cond_0

    .line 406
    const-string v0, "Auto reject file transfer, session blocked"

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    .line 407
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    sget-object v1, Lcom/sec/internal/ims/im/FtRejectReason;->DECLINE:Lcom/sec/internal/ims/im/FtRejectReason;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/FtMsrpMessage;->sendRejectFtSession(Lcom/sec/internal/ims/im/FtRejectReason;)V

    .line 408
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->CANCELED_BY_SYSTEM:Lcom/sec/internal/ims/im/CancelReason;

    iput-object v1, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    .line 409
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mCancelingState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    .line 410
    return-void

    .line 413
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImConfig;->getMaxSizeExtraFileTr()J

    move-result-wide v0

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    .line 414
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImConfig;->getMaxSizeFileTr()J

    move-result-wide v2

    .line 413
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .line 416
    .local v0, "MaxSizeFileTr":J
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    .line 415
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImConfig;->getMaxSizeFileTrIncoming()J

    move-result-wide v2

    const-wide/16 v4, -0x1

    cmp-long v2, v2, v4

    if-nez v2, :cond_1

    .line 417
    move-wide v2, v0

    goto :goto_0

    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImConfig;->getMaxSizeFileTrIncoming()J

    move-result-wide v2

    .line 419
    .local v2, "maxSizeFileTrIncoming":J
    :goto_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onFileTransferInviteReceived(): mFileSize = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-wide v5, v5, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFileSize:J

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, " maxSizeFileTr = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    .line 421
    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-eqz v4, :cond_2

    iget-object v4, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-wide v4, v4, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFileSize:J

    cmp-long v4, v4, v2

    if-lez v4, :cond_2

    .line 422
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Auto reject file transfer, larger than max size mFileSize:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-wide v5, v5, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFileSize:J

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, ",MaxSizeFileTr:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    .line 424
    iget-object v4, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    sget-object v5, Lcom/sec/internal/ims/im/FtRejectReason;->FORBIDDEN_MAX_SIZE_EXCEEDED:Lcom/sec/internal/ims/im/FtRejectReason;

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/im/FtMsrpMessage;->sendRejectFtSession(Lcom/sec/internal/ims/im/FtRejectReason;)V

    .line 425
    iget-object v4, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    sget-object v5, Lcom/sec/internal/ims/im/CancelReason;->CANCELED_BY_SYSTEM:Lcom/sec/internal/ims/im/CancelReason;

    iput-object v5, v4, Lcom/sec/internal/ims/im/FtMsrpMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    .line 426
    iget-object v4, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mCancelingState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    .line 427
    return-void

    .line 430
    :cond_2
    iget-object v4, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v4}, Lcom/sec/internal/ims/im/FtMsrpMessage;->isExternalStorageAvailable()Z

    move-result v4

    if-nez v4, :cond_3

    .line 431
    const-string v4, "Auto reject file transfer, ExternalStorage is not Available"

    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    .line 432
    iget-object v4, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    sget-object v5, Lcom/sec/internal/ims/im/FtRejectReason;->DECLINE:Lcom/sec/internal/ims/im/FtRejectReason;

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/im/FtMsrpMessage;->sendRejectFtSession(Lcom/sec/internal/ims/im/FtRejectReason;)V

    .line 433
    iget-object v4, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    sget-object v5, Lcom/sec/internal/ims/im/CancelReason;->CANCELED_BY_SYSTEM:Lcom/sec/internal/ims/im/CancelReason;

    iput-object v5, v4, Lcom/sec/internal/ims/im/FtMsrpMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    .line 434
    iget-object v4, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mCancelingState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    .line 435
    return-void

    .line 439
    :cond_3
    :try_start_0
    iget-object v4, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v4}, Lcom/sec/internal/ims/im/FtMsrpMessage;->getIncomingFileDestinationDir()Ljava/lang/String;

    move-result-object v4

    .line 440
    .local v4, "dir":Ljava/lang/String;
    if-nez p1, :cond_6

    .line 441
    iget-object v5, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v5}, Lcom/sec/internal/ims/im/FtMsrpMessage;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v5

    const-string/jumbo v6, "use_tempfile_when_download"

    invoke-interface {v5, v6}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 442
    iget-object v5, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v7, v7, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFileName:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ".tmp"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Lcom/sec/internal/ims/im/FtMessage;->generateUniqueFilePath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFilePath:Ljava/lang/String;

    goto :goto_1

    .line 444
    :cond_4
    iget-object v5, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v6, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v6, v6, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFileName:Ljava/lang/String;

    invoke-static {v4, v6}, Lcom/sec/internal/ims/im/FtMessage;->generateUniqueFilePath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFilePath:Ljava/lang/String;

    .line 450
    :goto_1
    new-instance v5, Ljava/io/File;

    iget-object v6, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v6, v6, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFilePath:Ljava/lang/String;

    invoke-direct {v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 451
    .local v5, "file":Ljava/io/File;
    invoke-virtual {v5}, Ljava/io/File;->createNewFile()Z

    move-result v6

    if-eqz v6, :cond_5

    .line 452
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Created a file for received FT: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v7, v7, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFilePath:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v6}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    goto :goto_2

    .line 454
    :cond_5
    const-string v6, "Auto reject file transfer, Failed to create a file for received FT"

    invoke-virtual {p0, v6}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    .line 455
    iget-object v6, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    sget-object v7, Lcom/sec/internal/ims/im/FtRejectReason;->DECLINE:Lcom/sec/internal/ims/im/FtRejectReason;

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/im/FtMsrpMessage;->sendRejectFtSession(Lcom/sec/internal/ims/im/FtRejectReason;)V

    .line 456
    iget-object v6, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    sget-object v7, Lcom/sec/internal/ims/im/CancelReason;->CANCELED_BY_SYSTEM:Lcom/sec/internal/ims/im/CancelReason;

    iput-object v7, v6, Lcom/sec/internal/ims/im/FtMsrpMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    .line 457
    iget-object v6, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mCancelingState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v6}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    .line 458
    return-void

    .line 462
    .end local v5    # "file":Ljava/io/File;
    :cond_6
    :goto_2
    iget-object v5, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-wide v5, v5, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFileSize:J

    iget-object v7, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-wide v7, v7, Lcom/sec/internal/ims/im/FtMsrpMessage;->mTransferredBytes:J

    sub-long/2addr v5, v7

    invoke-static {v4, v5, v6}, Lcom/sec/internal/ims/im/FtMessage;->checkAvailableStorage(Ljava/lang/String;J)Z

    move-result v5

    if-nez v5, :cond_7

    .line 463
    const-string v5, "Auto reject file transfer, disk space not available"

    invoke-virtual {p0, v5}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    .line 464
    iget-object v5, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    sget-object v6, Lcom/sec/internal/ims/im/FtRejectReason;->DECLINE:Lcom/sec/internal/ims/im/FtRejectReason;

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/FtMsrpMessage;->sendRejectFtSession(Lcom/sec/internal/ims/im/FtRejectReason;)V

    .line 465
    iget-object v5, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    sget-object v6, Lcom/sec/internal/ims/im/CancelReason;->CANCELED_BY_SYSTEM:Lcom/sec/internal/ims/im/CancelReason;

    iput-object v6, v5, Lcom/sec/internal/ims/im/FtMsrpMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    .line 466
    iget-object v5, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mCancelingState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v5}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 467
    return-void

    .line 475
    .end local v4    # "dir":Ljava/lang/String;
    :cond_7
    nop

    .line 476
    iget-object v4, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v4}, Lcom/sec/internal/ims/im/FtMsrpMessage;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v4

    iget-object v5, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v5, v5, Lcom/sec/internal/ims/im/FtMsrpMessage;->mListener:Lcom/sec/internal/ims/im/FtMessageListener;

    iget-object v6, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v6, v6, Lcom/sec/internal/ims/im/FtMsrpMessage;->mChatId:Ljava/lang/String;

    .line 477
    invoke-interface {v5, v6}, Lcom/sec/internal/ims/im/FtMessageListener;->onRequestParticipantUris(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v5

    const/4 v6, 0x1

    const/4 v7, 0x0

    .line 476
    invoke-interface {v4, v5, v6, v7}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->forceRefreshCapability(Ljava/util/Set;ZLcom/sec/internal/ims/im/ImError;)V

    .line 478
    iget-object v4, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtMsrpMessage;->mListener:Lcom/sec/internal/ims/im/FtMessageListener;

    iget-object v5, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-interface {v4, v5}, Lcom/sec/internal/ims/im/FtMessageListener;->onTransferReceived(Lcom/sec/internal/ims/im/FtMessage;)V

    .line 479
    iget-object v4, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mAcceptingState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    .line 480
    return-void

    .line 469
    :catch_0
    move-exception v4

    .line 470
    .local v4, "e":Ljava/io/IOException;
    const-string v5, "Auto reject file transfer, internal error"

    invoke-virtual {p0, v5}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    .line 471
    iget-object v5, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    sget-object v6, Lcom/sec/internal/ims/im/FtRejectReason;->NOT_ACCEPTABLE_HERE:Lcom/sec/internal/ims/im/FtRejectReason;

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/FtMsrpMessage;->sendRejectFtSession(Lcom/sec/internal/ims/im/FtRejectReason;)V

    .line 472
    iget-object v5, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    sget-object v6, Lcom/sec/internal/ims/im/CancelReason;->CANCELED_BY_SYSTEM:Lcom/sec/internal/ims/im/CancelReason;

    iput-object v6, v5, Lcom/sec/internal/ims/im/FtMsrpMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    .line 473
    iget-object v5, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mCancelingState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v5}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    .line 474
    return-void
.end method

.method private onSendFile()V
    .locals 41

    .line 532
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-static {v1}, Lcom/sec/internal/ims/im/FtMsrpMessage;->access$2000(Lcom/sec/internal/ims/im/FtMsrpMessage;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "onSendFile"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 534
    iget-object v1, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-boolean v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage;->mIsResuming:Z

    .line 536
    .local v1, "isResuming":Z
    iget-object v2, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    sget-object v3, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->RCS_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    iget-object v4, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtMsrpMessage;->mListener:Lcom/sec/internal/ims/im/FtMessageListener;

    iget-object v5, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v5, v5, Lcom/sec/internal/ims/im/FtMsrpMessage;->mChatId:Ljava/lang/String;

    .line 537
    invoke-interface {v4, v5}, Lcom/sec/internal/ims/im/FtMessageListener;->onRequestParticipantUris(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v4

    .line 536
    invoke-virtual {v2, v3, v4}, Lcom/sec/internal/ims/util/UriGenerator;->getNetworkPreferredUri(Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v2

    .line 542
    .local v2, "participants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    iget-object v3, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-static {v3}, Lcom/sec/internal/ims/im/FtMsrpMessage;->access$2600(Lcom/sec/internal/ims/im/FtMsrpMessage;)Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    const/4 v4, 0x0

    if-eqz v3, :cond_0

    .line 543
    invoke-interface {v2}, Ljava/util/Set;->clear()V

    .line 544
    iget-object v3, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    sget-object v5, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->RCS_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    iget-object v6, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    .line 546
    invoke-static {v6}, Lcom/sec/internal/ims/im/FtMsrpMessage;->access$2600(Lcom/sec/internal/ims/im/FtMsrpMessage;)Lcom/sec/ims/util/ImsUri;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v6

    .line 545
    invoke-virtual {v3, v5, v6, v4}, Lcom/sec/internal/ims/util/UriGenerator;->getNetworkPreferredUri(Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;Ljava/lang/String;Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    .line 544
    invoke-interface {v2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 547
    iget-object v3, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-static {v3, v4}, Lcom/sec/internal/ims/im/FtMsrpMessage;->access$2602(Lcom/sec/internal/ims/im/FtMsrpMessage;Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    .line 553
    :cond_0
    iget-object v3, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-static {v3}, Lcom/sec/internal/ims/im/FtMsrpMessage;->access$2700(Lcom/sec/internal/ims/im/FtMsrpMessage;)Z

    move-result v3

    const/4 v5, 0x0

    if-eqz v3, :cond_1

    .line 554
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 555
    .local v3, "receivers":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    iget-object v6, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v6, v6, Lcom/sec/internal/ims/im/FtMsrpMessage;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    invoke-virtual {v6, v3}, Lcom/sec/internal/ims/util/UriGenerator;->swapUriType(Ljava/util/List;)Ljava/util/Set;

    move-result-object v6

    .line 556
    .local v6, "networkParticipants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    invoke-interface {v2}, Ljava/util/Set;->clear()V

    .line 557
    invoke-interface {v2, v6}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 558
    iget-object v7, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-static {v7, v5}, Lcom/sec/internal/ims/im/FtMsrpMessage;->access$2702(Lcom/sec/internal/ims/im/FtMsrpMessage;Z)Z

    .line 564
    .end local v3    # "receivers":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .end local v6    # "networkParticipants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    :cond_1
    iget-object v3, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/FtMsrpMessage;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v3

    iget-object v6, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-boolean v6, v6, Lcom/sec/internal/ims/im/FtMsrpMessage;->mIsGroupChat:Z

    invoke-interface {v3, v6}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->isResendFTResume(Z)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 565
    const/4 v1, 0x0

    .line 573
    :cond_2
    iget-object v3, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/FtMsrpMessage;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v3

    const-string/jumbo v6, "resume_with_complete_file"

    invoke-interface {v3, v6}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 574
    const-string/jumbo v3, "resume resend complete file "

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    .line 575
    iget-object v3, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    const-wide/16 v6, 0x0

    iput-wide v6, v3, Lcom/sec/internal/ims/im/FtMsrpMessage;->mTransferredBytes:J

    .line 578
    :cond_3
    const/4 v3, 0x0

    .line 579
    .local v3, "networkPrefLine":Lcom/sec/ims/util/ImsUri;
    iget-object v6, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v6, v6, Lcom/sec/internal/ims/im/FtMsrpMessage;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    if-eqz v6, :cond_4

    iget-object v6, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v6, v6, Lcom/sec/internal/ims/im/FtMsrpMessage;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    sget-object v7, Lcom/sec/ims/util/ImsUri;->EMPTY:Lcom/sec/ims/util/ImsUri;

    .line 580
    invoke-virtual {v6, v7}, Lcom/sec/ims/util/ImsUri;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_4

    .line 581
    iget-object v6, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v6, v6, Lcom/sec/internal/ims/im/FtMsrpMessage;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    sget-object v7, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->RCS_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    iget-object v8, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v8, v8, Lcom/sec/internal/ims/im/FtMsrpMessage;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    .line 582
    invoke-virtual {v8}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v8

    .line 581
    invoke-virtual {v6, v7, v8, v4}, Lcom/sec/internal/ims/util/UriGenerator;->getNetworkPreferredUri(Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;Ljava/lang/String;Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    .line 585
    :cond_4
    iget-object v4, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v4}, Lcom/sec/internal/ims/im/FtMsrpMessage;->getType()Lcom/sec/internal/ims/im/MessageBase$Type;

    move-result-object v4

    sget-object v6, Lcom/sec/internal/ims/im/MessageBase$Type;->MULTIMEDIA_PUBLICACCOUNT:Lcom/sec/internal/ims/im/MessageBase$Type;

    if-ne v4, v6, :cond_6

    .line 586
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 587
    .local v4, "tempParticipants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_5

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sec/ims/util/ImsUri;

    .line 588
    .local v7, "uri":Lcom/sec/ims/util/ImsUri;
    nop

    .line 589
    invoke-virtual {v7}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/sec/internal/ims/util/PublicAccountUri;->convertToPublicAccountUri(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v8

    .line 588
    invoke-interface {v4, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 590
    .end local v7    # "uri":Lcom/sec/ims/util/ImsUri;
    goto :goto_0

    .line 591
    :cond_5
    move-object v2, v4

    .line 594
    .end local v4    # "tempParticipants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    :cond_6
    new-instance v4, Lcom/sec/internal/ims/im/event/SendFtSessionParams;

    iget-object v6, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget v7, v6, Lcom/sec/internal/ims/im/FtMsrpMessage;->mId:I

    iget-object v6, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v8, v6, Lcom/sec/internal/ims/im/FtMsrpMessage;->mContributionId:Ljava/lang/String;

    iget-object v6, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v9, v6, Lcom/sec/internal/ims/im/FtMsrpMessage;->mConversationId:Ljava/lang/String;

    iget-object v6, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v10, v6, Lcom/sec/internal/ims/im/FtMsrpMessage;->mInReplyToContributionId:Ljava/lang/String;

    const/4 v6, 0x2

    .line 596
    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v11

    const/16 v6, 0x16

    .line 597
    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v12

    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iget-object v6, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    .line 598
    invoke-static {v6}, Lcom/sec/internal/ims/im/FtMsrpMessage;->access$2800(Lcom/sec/internal/ims/im/FtMsrpMessage;)Lcom/sec/ims/util/ImsUri;

    move-result-object v14

    iget-object v6, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v15, v6, Lcom/sec/internal/ims/im/FtMsrpMessage;->mUserAlias:Ljava/lang/String;

    iget-object v6, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v6, v6, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFileName:Ljava/lang/String;

    iget-object v5, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v5, v5, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFilePath:Ljava/lang/String;

    move-object/from16 v38, v2

    .end local v2    # "participants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    .local v38, "participants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    iget-object v2, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    move-object/from16 v39, v3

    .end local v3    # "networkPrefLine":Lcom/sec/ims/util/ImsUri;
    .local v39, "networkPrefLine":Lcom/sec/ims/util/ImsUri;
    iget-wide v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFileSize:J

    move-object/from16 v17, v6

    iget-object v6, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v6, v6, Lcom/sec/internal/ims/im/FtMsrpMessage;->mContentType:Ljava/lang/String;

    move-object/from16 v18, v6

    iget-object v6, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v6, v6, Lcom/sec/internal/ims/im/FtMsrpMessage;->mDirection:Lcom/sec/internal/ims/im/ImDirection;

    move-object/from16 v19, v6

    iget-object v6, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    move/from16 v40, v1

    move-wide/from16 v20, v2

    .end local v1    # "isResuming":Z
    .local v40, "isResuming":Z
    iget-wide v1, v6, Lcom/sec/internal/ims/im/FtMsrpMessage;->mTransferredBytes:J

    iget-object v3, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage;->mDispNotification:Ljava/util/Set;

    iget-object v6, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v6, v6, Lcom/sec/internal/ims/im/FtMsrpMessage;->mImdnId:Ljava/lang/String;

    new-instance v27, Ljava/util/Date;

    invoke-direct/range {v27 .. v27}, Ljava/util/Date;-><init>()V

    move-object/from16 v22, v6

    iget-object v6, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v6, v6, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFileTransferId:Ljava/lang/String;

    move-object/from16 v23, v6

    iget-object v6, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v6, v6, Lcom/sec/internal/ims/im/FtMsrpMessage;->mThumbnailPath:Ljava/lang/String;

    move-object/from16 v24, v6

    iget-object v6, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget v6, v6, Lcom/sec/internal/ims/im/FtMsrpMessage;->mTimeDuration:I

    move/from16 v25, v6

    iget-object v6, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v6, v6, Lcom/sec/internal/ims/im/FtMsrpMessage;->mDeviceName:Ljava/lang/String;

    move-object/from16 v26, v6

    iget-object v6, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v6, v6, Lcom/sec/internal/ims/im/FtMsrpMessage;->mReliableMessage:Ljava/lang/String;

    move-object/from16 v28, v6

    iget-object v6, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-boolean v6, v6, Lcom/sec/internal/ims/im/FtMsrpMessage;->mExtraFt:Z

    move/from16 v29, v6

    iget-object v6, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    .line 604
    invoke-virtual {v6}, Lcom/sec/internal/ims/im/FtMsrpMessage;->getType()Lcom/sec/internal/ims/im/MessageBase$Type;

    move-result-object v6

    move-object/from16 v30, v3

    sget-object v3, Lcom/sec/internal/ims/im/MessageBase$Type;->MULTIMEDIA_PUBLICACCOUNT:Lcom/sec/internal/ims/im/MessageBase$Type;

    if-ne v6, v3, :cond_7

    const/4 v3, 0x1

    move/from16 v35, v3

    goto :goto_1

    :cond_7
    const/16 v35, 0x0

    :goto_1
    iget-object v3, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFileFingerPrint:Ljava/lang/String;

    move-object/from16 v36, v3

    iget-object v3, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage;->mSimIMSI:Ljava/lang/String;

    move-object/from16 v37, v3

    move-object/from16 v3, v17

    move/from16 v31, v25

    move-object/from16 v32, v26

    move-object/from16 v33, v28

    move/from16 v34, v29

    move-object/from16 v26, v22

    move-object/from16 v28, v23

    move-object/from16 v29, v24

    move-object/from16 v22, v18

    move-object/from16 v23, v19

    move-object v6, v4

    move-object/from16 v16, v3

    move-object/from16 v17, v5

    move-wide/from16 v18, v20

    move-object/from16 v20, v22

    move-object/from16 v21, v23

    move/from16 v22, v40

    move-wide/from16 v23, v1

    move-object/from16 v25, v30

    move/from16 v30, v31

    move-object/from16 v31, v39

    invoke-direct/range {v6 .. v37}, Lcom/sec/internal/ims/im/event/SendFtSessionParams;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;Landroid/os/Message;Ljava/util/List;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Lcom/sec/internal/ims/im/ImDirection;ZJLjava/util/Set;Ljava/lang/String;Ljava/util/Date;Ljava/lang/String;Ljava/lang/String;ILcom/sec/ims/util/ImsUri;Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;)V

    move-object v1, v4

    .line 606
    .local v1, "params":Lcom/sec/internal/ims/im/event/SendFtSessionParams;
    iget-object v2, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mReportMsgParams:Lcom/sec/internal/ims/im/event/SendReportMsgParams;

    if-eqz v2, :cond_8

    .line 607
    iget-object v2, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mReportMsgParams:Lcom/sec/internal/ims/im/event/SendReportMsgParams;

    iput-object v2, v1, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mReportMsgParams:Lcom/sec/internal/ims/im/event/SendReportMsgParams;

    .line 610
    :cond_8
    iget-object v2, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mImsService:Lcom/sec/internal/ims/im/IImServiceInterface;

    invoke-interface {v2, v1}, Lcom/sec/internal/ims/im/IImServiceInterface;->sendFtSession(Lcom/sec/internal/ims/im/event/SendFtSessionParams;)V

    .line 611
    iget-object v2, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/FtMsrpMessage;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v2

    const-string/jumbo v3, "session_establish_timer"

    invoke-interface {v2, v3}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->intSetting(Ljava/lang/String;)I

    move-result v2

    if-lez v2, :cond_9

    iget-object v2, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mListener:Lcom/sec/internal/ims/im/FtMessageListener;

    .line 612
    invoke-interface {v2}, Lcom/sec/internal/ims/im/FtMessageListener;->onRequestRegistrationType()Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_9

    iget-object v2, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mListener:Lcom/sec/internal/ims/im/FtMessageListener;

    .line 613
    invoke-interface {v2}, Lcom/sec/internal/ims/im/FtMessageListener;->onRequestRegistrationType()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/16 v4, 0x12

    if-eq v2, v4, :cond_9

    .line 615
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " Stack response timer starts"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    .line 616
    const/16 v2, 0x11

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->removeMessages(I)V

    .line 617
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    iget-object v4, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    .line 618
    invoke-virtual {v4}, Lcom/sec/internal/ims/im/FtMsrpMessage;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v4

    invoke-interface {v4, v3}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->intSetting(Ljava/lang/String;)I

    move-result v3

    int-to-long v3, v3

    const-wide/16 v5, 0x3e8

    mul-long/2addr v3, v5

    .line 617
    invoke-virtual {v0, v2, v3, v4}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->sendMessageDelayed(Landroid/os/Message;J)V

    .line 620
    :cond_9
    iget-object v2, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mSendingState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    .line 621
    return-void
.end method

.method private onSendSlmFile()V
    .locals 2

    .line 624
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    const/16 v1, 0xc

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/FtMsrpMessage;->sendSlmFile(Landroid/os/Message;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 625
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mSendingState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    goto :goto_0

    .line 627
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mCanceledState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    .line 629
    :goto_0
    return-void
.end method

.method private setCancelReason(Lcom/sec/internal/ims/im/ImError;Z)V
    .locals 3
    .param p1, "ftError"    # Lcom/sec/internal/ims/im/ImError;
    .param p2, "fallbackToLegacy"    # Z

    .line 869
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-static {p1}, Lcom/sec/internal/ims/im/FtMessage;->translateToCancelReason(Lcom/sec/internal/ims/im/ImError;)Lcom/sec/internal/ims/im/CancelReason;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    .line 870
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtMsrpMessage;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage;->mListener:Lcom/sec/internal/ims/im/FtMessageListener;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mChatId:Ljava/lang/String;

    .line 871
    invoke-interface {v1, v2}, Lcom/sec/internal/ims/im/FtMessageListener;->onRequestParticipantUris(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v1

    .line 870
    const/4 v2, 0x0

    invoke-interface {v0, v1, v2, p1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->forceRefreshCapability(Ljava/util/Set;ZLcom/sec/internal/ims/im/ImError;)V

    .line 872
    if-eqz p2, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mDirection:Lcom/sec/internal/ims/im/ImDirection;

    sget-object v1, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne v0, v1, :cond_0

    .line 873
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-static {v0}, Lcom/sec/internal/ims/im/FtMsrpMessage;->access$1600(Lcom/sec/internal/ims/im/FtMsrpMessage;)V

    .line 875
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mCanceledState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    .line 876
    return-void
.end method


# virtual methods
.method protected getState(Ljava/lang/Integer;)Lcom/sec/internal/ims/util/State;
    .locals 1
    .param p1, "stateId"    # Ljava/lang/Integer;

    .line 1608
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mDbStateTranslator:Lcom/sec/internal/ims/util/MappingTranslator;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/MappingTranslator;->translate(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/util/State;

    return-object v0
.end method

.method protected getStateId()I
    .locals 2

    .line 1602
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mStateTranslator:Lcom/sec/internal/ims/util/MappingTranslator;

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->getCurrentState()Lcom/sec/internal/ims/util/IState;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/MappingTranslator;->translate(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 1603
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
    .locals 2
    .param p1, "currentState"    # Lcom/sec/internal/ims/util/State;

    .line 113
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mDefaultState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->addState(Lcom/sec/internal/ims/util/State;)V

    .line 114
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mInitialState:Lcom/sec/internal/ims/util/State;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mDefaultState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)V

    .line 115
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mAttachedState:Lcom/sec/internal/ims/util/State;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mDefaultState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)V

    .line 116
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mSendingState:Lcom/sec/internal/ims/util/State;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mDefaultState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)V

    .line 117
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mAcceptingState:Lcom/sec/internal/ims/util/State;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mDefaultState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)V

    .line 118
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mInProgressState:Lcom/sec/internal/ims/util/State;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mDefaultState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)V

    .line 119
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mCompletedState:Lcom/sec/internal/ims/util/State;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mDefaultState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)V

    .line 120
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mCancelingState:Lcom/sec/internal/ims/util/State;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mDefaultState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)V

    .line 121
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mCanceledState:Lcom/sec/internal/ims/util/State;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->mDefaultState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)V

    .line 122
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "setting current state as "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/util/State;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " for messageId : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage;->mId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->log(Ljava/lang/String;)V

    .line 124
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->setInitialState(Lcom/sec/internal/ims/util/State;)V

    .line 125
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->start()V

    .line 126
    return-void
.end method
