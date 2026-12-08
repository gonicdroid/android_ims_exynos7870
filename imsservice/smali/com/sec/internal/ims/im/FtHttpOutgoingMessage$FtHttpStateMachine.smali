.class Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
.super Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;
.source "FtHttpOutgoingMessage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FtHttpStateMachine"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledNeedToNotifyState;,
        Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CompletedState;,
        Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;,
        Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CancelingState;,
        Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$InProgressState;,
        Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$SendingState;,
        Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$AttachedState;,
        Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$InitialState;,
        Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$DefaultState;
    }
.end annotation


# instance fields
.field private final mAttachedState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$AttachedState;

.field private final mCanceledNeedToNotifyState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledNeedToNotifyState;

.field private final mCanceledState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;

.field private final mCancelingState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CancelingState;

.field private final mCompletedState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CompletedState;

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

.field private final mDefaultState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$DefaultState;

.field private final mInProgressState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$InProgressState;

.field private final mInitialState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$InitialState;

.field private final mSendingState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$SendingState;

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

.field final synthetic this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;


# direct methods
.method protected constructor <init>(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;Ljava/lang/String;Landroid/os/Looper;)V
    .locals 10
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "looper"    # Landroid/os/Looper;

    .line 103
    iput-object p1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    .line 104
    invoke-direct {p0, p1, p2, p3}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;-><init>(Lcom/sec/internal/ims/im/FtMessage;Ljava/lang/String;Landroid/os/Looper;)V

    .line 153
    new-instance p1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$DefaultState;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$DefaultState;-><init>(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$1;)V

    iput-object p1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mDefaultState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$DefaultState;

    .line 195
    new-instance p1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$InitialState;

    invoke-direct {p1, p0, v0}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$InitialState;-><init>(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$1;)V

    iput-object p1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mInitialState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$InitialState;

    .line 221
    new-instance p1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$AttachedState;

    invoke-direct {p1, p0, v0}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$AttachedState;-><init>(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$1;)V

    iput-object p1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mAttachedState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$AttachedState;

    .line 293
    new-instance p1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$SendingState;

    invoke-direct {p1, p0}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$SendingState;-><init>(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;)V

    iput-object p1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mSendingState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$SendingState;

    .line 787
    new-instance p1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$InProgressState;

    invoke-direct {p1, p0, v0}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$InProgressState;-><init>(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$1;)V

    iput-object p1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mInProgressState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$InProgressState;

    .line 878
    new-instance p1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CancelingState;

    invoke-direct {p1, p0, v0}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CancelingState;-><init>(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$1;)V

    iput-object p1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mCancelingState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CancelingState;

    .line 934
    new-instance p1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;

    invoke-direct {p1, p0, v0}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;-><init>(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$1;)V

    iput-object p1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mCanceledState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;

    .line 990
    new-instance p1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CompletedState;

    invoke-direct {p1, p0, v0}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CompletedState;-><init>(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$1;)V

    iput-object p1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mCompletedState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CompletedState;

    .line 1064
    new-instance p1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledNeedToNotifyState;

    invoke-direct {p1, p0, v0}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledNeedToNotifyState;-><init>(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$1;)V

    iput-object p1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mCanceledNeedToNotifyState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledNeedToNotifyState;

    .line 1067
    new-instance p1, Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    invoke-direct {p1}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;-><init>()V

    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mInitialState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$InitialState;

    .line 1069
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object p1

    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mAttachedState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$AttachedState;

    .line 1070
    const/4 v2, 0x6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p1, v0, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object p1

    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mSendingState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$SendingState;

    .line 1071
    const/16 v3, 0x9

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p1, v0, v3}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object p1

    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mInProgressState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$InProgressState;

    .line 1072
    const/4 v4, 0x2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {p1, v0, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object p1

    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mCancelingState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CancelingState;

    .line 1073
    const/4 v5, 0x7

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {p1, v0, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object p1

    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mCanceledState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;

    .line 1074
    const/4 v6, 0x4

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {p1, v0, v6}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object p1

    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mCompletedState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CompletedState;

    .line 1075
    const/4 v7, 0x3

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {p1, v0, v7}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object p1

    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mCanceledNeedToNotifyState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledNeedToNotifyState;

    .line 1077
    const/16 v8, 0xa

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .line 1076
    invoke-virtual {p1, v0, v9}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object p1

    .line 1078
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->buildTranslator()Lcom/sec/internal/ims/util/MappingTranslator;

    move-result-object p1

    iput-object p1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mStateTranslator:Lcom/sec/internal/ims/util/MappingTranslator;

    .line 1080
    new-instance p1, Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    invoke-direct {p1}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;-><init>()V

    .line 1082
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mInitialState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$InitialState;

    invoke-virtual {p1, v1, v0}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object p1

    .line 1083
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mAttachedState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$AttachedState;

    invoke-virtual {p1, v2, v0}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object p1

    .line 1084
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mCanceledState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;

    invoke-virtual {p1, v3, v0}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object p1

    .line 1085
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mInProgressState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$InProgressState;

    invoke-virtual {p1, v4, v0}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object p1

    .line 1086
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mCanceledState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;

    invoke-virtual {p1, v5, v0}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object p1

    .line 1087
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mCanceledState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;

    invoke-virtual {p1, v6, v0}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object p1

    .line 1088
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mCompletedState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CompletedState;

    invoke-virtual {p1, v7, v0}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object p1

    .line 1089
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mCanceledNeedToNotifyState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledNeedToNotifyState;

    invoke-virtual {p1, v0, v1}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object p1

    .line 1091
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->buildTranslator()Lcom/sec/internal/ims/util/MappingTranslator;

    move-result-object p1

    iput-object p1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mDbStateTranslator:Lcom/sec/internal/ims/util/MappingTranslator;

    .line 105
    return-void
.end method

.method static synthetic access$1000(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    .line 101
    invoke-direct {p0}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->handleFTHttpFailure()V

    return-void
.end method

.method static synthetic access$1200(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;)Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$InProgressState;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    .line 101
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mInProgressState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$InProgressState;

    return-object v0
.end method

.method static synthetic access$1300(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 101
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$1500(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 101
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1600(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 101
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$1700(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 101
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$1800(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 101
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$1900(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 101
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;)Lcom/sec/internal/ims/util/IState;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    .line 101
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->getCurrentState()Lcom/sec/internal/ims/util/IState;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$2000(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 101
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$2100(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;)Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CancelingState;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    .line 101
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mCancelingState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CancelingState;

    return-object v0
.end method

.method static synthetic access$2200(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 101
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$2300(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
    .param p1, "x1"    # I

    .line 101
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$2400(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 101
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$2500(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 101
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2600(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 101
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2700(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
    .param p1, "x1"    # I

    .line 101
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$2800(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 101
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$2900(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;)Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CompletedState;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    .line 101
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mCompletedState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CompletedState;

    return-object v0
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;)Lcom/sec/internal/ims/util/IState;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    .line 101
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->getCurrentState()Lcom/sec/internal/ims/util/IState;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$3000(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 101
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$3100(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 101
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3200(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 101
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$3300(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
    .param p1, "x1"    # I

    .line 101
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$3400(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 101
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$3500(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 101
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$3600(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 101
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$3700(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 101
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$3800(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
    .param p1, "x1"    # I

    .line 101
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$3900(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
    .param p1, "x1"    # I

    .line 101
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$4000(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 101
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$4200(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 101
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$4300(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
    .param p1, "x1"    # I

    .line 101
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$4600(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 101
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$4700(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 101
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$4800(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 101
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$4900(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 101
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$500(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;)Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    .line 101
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mCanceledState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;

    return-object v0
.end method

.method static synthetic access$5000(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 101
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$5100(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
    .param p1, "x1"    # I

    .line 101
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$5200(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 101
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$5300(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 101
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$5400(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Ljava/lang/String;

    .line 101
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$5500(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 101
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$5700(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
    .param p1, "x1"    # I

    .line 101
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$5900(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 101
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$600(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 101
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$6100(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
    .param p1, "x1"    # I

    .line 101
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$6200(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 101
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$6400(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 101
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$700(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;)Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$AttachedState;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    .line 101
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mAttachedState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$AttachedState;

    return-object v0
.end method

.method static synthetic access$800(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 101
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$900(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 101
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method private handleFTHttpFailure()V
    .locals 6

    .line 1020
    const-string v0, "handleFTHttpFailure"

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->log(Ljava/lang/String;)V

    .line 1021
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mDirection:Lcom/sec/internal/ims/im/ImDirection;

    iget-object v3, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-boolean v3, v3, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mIsGroupChat:Z

    invoke-interface {v0, v1, v2, v3}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->handleFtHttpRequestFailure(Lcom/sec/internal/ims/im/CancelReason;Lcom/sec/internal/ims/im/ImDirection;Z)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    move-result-object v0

    .line 1022
    .local v0, "response":Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mListener:Lcom/sec/internal/ims/im/FtMessageListener;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mChatId:Ljava/lang/String;

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/im/FtMessageListener;->onRequestParticipantUris(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/internal/ims/util/ChatbotUriUtil;->hasChatbotUri(Ljava/util/Collection;)Z

    move-result v1

    .line 1023
    .local v1, "hasChatbotParticipant":Z
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;->getStatusCode()Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    move-result-object v2

    sget-object v3, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_SLM:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    if-ne v2, v3, :cond_5

    if-nez v1, :cond_5

    .line 1024
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-wide v2, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mFileSize:J

    iget-object v4, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v4}, Lcom/sec/internal/ims/im/ImConfig;->getSlmMaxMsgSize()J

    move-result-wide v4

    cmp-long v2, v2, v4

    const/4 v3, 0x1

    if-lez v2, :cond_2

    .line 1025
    invoke-static {}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->access$100()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "handleFTHttpFailure mIsResizable="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-boolean v5, v5, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mIsResizable:Z

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1026
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-boolean v2, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mIsResizable:Z

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    .line 1027
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v2

    const-string/jumbo v4, "support_large_msg_resizing"

    invoke-interface {v2, v4}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1028
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iput-boolean v3, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mIsSlmSvcMsg:Z

    .line 1029
    const-string/jumbo v2, "request resizing for LMM"

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->log(Ljava/lang/String;)V

    .line 1030
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mListener:Lcom/sec/internal/ims/im/FtMessageListener;

    iget-object v3, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-object v4, v3, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    .line 1031
    invoke-virtual {v4}, Lcom/sec/internal/ims/im/ImConfig;->getSlmMaxMsgSize()J

    move-result-wide v4

    .line 1030
    invoke-interface {v2, v3, v4, v5}, Lcom/sec/internal/ims/im/FtMessageListener;->onFileResizingNeeded(Lcom/sec/internal/ims/im/FtMessage;J)V

    .line 1032
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mSendingState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$SendingState;

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    goto/16 :goto_0

    .line 1035
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->access$100()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "File size is greater than allowed MaxSlmSize mFileSize:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-wide v4, v4, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mFileSize:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, ", SLMMaxMsgSize:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    .line 1038
    invoke-virtual {v4}, Lcom/sec/internal/ims/im/ImConfig;->getSlmMaxMsgSize()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1035
    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1039
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImConfig;->getFtFallbackAllFail()Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-boolean v2, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mIsGroupChat:Z

    if-nez v2, :cond_1

    .line 1040
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    sget-object v3, Lcom/sec/internal/ims/im/CancelReason;->REMOTE_TEMPORARILY_UNAVAILABLE:Lcom/sec/internal/ims/im/CancelReason;

    iput-object v3, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    .line 1042
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mCanceledState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    goto :goto_0

    .line 1045
    :cond_2
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iput-boolean v3, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mIsSlmSvcMsg:Z

    .line 1046
    const/16 v3, 0xc

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->sendSlmFile(Landroid/os/Message;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 1047
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    const/4 v3, 0x0

    iput-object v3, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    .line 1048
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mSendingState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$SendingState;

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    goto :goto_0

    .line 1050
    :cond_3
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImConfig;->getFtFallbackAllFail()Z

    move-result v2

    if-eqz v2, :cond_4

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-boolean v2, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mIsGroupChat:Z

    if-nez v2, :cond_4

    .line 1051
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    sget-object v3, Lcom/sec/internal/ims/im/CancelReason;->REMOTE_TEMPORARILY_UNAVAILABLE:Lcom/sec/internal/ims/im/CancelReason;

    iput-object v3, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    .line 1053
    :cond_4
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mCanceledState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    goto :goto_0

    .line 1057
    :cond_5
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImConfig;->getFtFallbackAllFail()Z

    move-result v2

    if-eqz v2, :cond_6

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-boolean v2, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mIsGroupChat:Z

    if-nez v2, :cond_6

    if-nez v1, :cond_6

    .line 1058
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    sget-object v3, Lcom/sec/internal/ims/im/CancelReason;->REMOTE_TEMPORARILY_UNAVAILABLE:Lcom/sec/internal/ims/im/CancelReason;

    iput-object v3, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    .line 1060
    :cond_6
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mCanceledState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    .line 1062
    :goto_0
    return-void
.end method


# virtual methods
.method protected getState(Ljava/lang/Integer;)Lcom/sec/internal/ims/util/State;
    .locals 1
    .param p1, "stateId"    # Ljava/lang/Integer;

    .line 1101
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mDbStateTranslator:Lcom/sec/internal/ims/util/MappingTranslator;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/MappingTranslator;->translate(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/util/State;

    return-object v0
.end method

.method public getState()Ljava/lang/String;
    .locals 1

    .line 109
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->getCurrentState()Lcom/sec/internal/ims/util/IState;

    move-result-object v0

    if-nez v0, :cond_0

    .line 110
    const/4 v0, 0x0

    return-object v0

    .line 112
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->getCurrentState()Lcom/sec/internal/ims/util/IState;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/internal/ims/util/IState;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected getStateId()I
    .locals 2

    .line 1095
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mStateTranslator:Lcom/sec/internal/ims/util/MappingTranslator;

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->getCurrentState()Lcom/sec/internal/ims/util/IState;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/MappingTranslator;->translate(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 1096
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

    .line 118
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mDefaultState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$DefaultState;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->addState(Lcom/sec/internal/ims/util/State;)V

    .line 119
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mInitialState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$InitialState;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mDefaultState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$DefaultState;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)V

    .line 120
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mAttachedState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$AttachedState;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mDefaultState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$DefaultState;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)V

    .line 121
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mSendingState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$SendingState;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mDefaultState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$DefaultState;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)V

    .line 122
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mInProgressState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$InProgressState;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mDefaultState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$DefaultState;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)V

    .line 123
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mCancelingState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CancelingState;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mDefaultState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$DefaultState;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)V

    .line 124
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mCanceledState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mInitialState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$InitialState;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)V

    .line 125
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mCompletedState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CompletedState;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mInitialState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$InitialState;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)V

    .line 126
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mCanceledNeedToNotifyState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledNeedToNotifyState;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->mDefaultState:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$DefaultState;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)V

    .line 128
    invoke-static {}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->access$100()Ljava/lang/String;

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

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget v2, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 130
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->setInitialState(Lcom/sec/internal/ims/util/State;)V

    .line 131
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->start()V

    .line 132
    return-void
.end method
