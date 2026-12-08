.class Lcom/sec/internal/ims/util/StateMachine$SmHandler;
.super Landroid/os/Handler;
.source "StateMachine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/util/StateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SmHandler"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/util/StateMachine$SmHandler$QuittingState;,
        Lcom/sec/internal/ims/util/StateMachine$SmHandler$HaltingState;,
        Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;
    }
.end annotation


# static fields
.field private static final mSmHandlerObj:Ljava/lang/Object;


# instance fields
.field private mDbg:Z

.field private mDeferredMessages:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/os/Message;",
            ">;"
        }
    .end annotation
.end field

.field private mDestState:Lcom/sec/internal/ims/util/State;

.field private mHaltingState:Lcom/sec/internal/ims/util/StateMachine$SmHandler$HaltingState;

.field private mHasQuit:Z

.field private mInitialState:Lcom/sec/internal/ims/util/State;

.field private mIsConstructionCompleted:Z

.field private mLogRecords:Lcom/sec/internal/ims/util/StateMachine$LogRecords;

.field private mMsg:Landroid/os/Message;

.field private mQuittingState:Lcom/sec/internal/ims/util/StateMachine$SmHandler$QuittingState;

.field private mSm:Lcom/sec/internal/ims/util/StateMachine;

.field private mStateInfo:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Lcom/sec/internal/ims/util/State;",
            "Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;",
            ">;"
        }
    .end annotation
.end field

.field private mStateStack:[Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;

.field private mStateStackTopIndex:I

.field private mTempStateStack:[Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;

.field private mTempStateStackCount:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 632
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mSmHandlerObj:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>(Landroid/os/Looper;Lcom/sec/internal/ims/util/StateMachine;)V
    .locals 2
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "sm"    # Lcom/sec/internal/ims/util/StateMachine;

    .line 1173
    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 622
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mHasQuit:Z

    .line 627
    iput-boolean v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mDbg:Z

    .line 642
    new-instance v0, Lcom/sec/internal/ims/util/StateMachine$LogRecords;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/util/StateMachine$LogRecords;-><init>(Lcom/sec/internal/ims/util/StateMachine$1;)V

    iput-object v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mLogRecords:Lcom/sec/internal/ims/util/StateMachine$LogRecords;

    .line 657
    const/4 v0, -0x1

    iput v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mStateStackTopIndex:I

    .line 672
    new-instance v0, Lcom/sec/internal/ims/util/StateMachine$SmHandler$HaltingState;

    invoke-direct {v0, p0, v1}, Lcom/sec/internal/ims/util/StateMachine$SmHandler$HaltingState;-><init>(Lcom/sec/internal/ims/util/StateMachine$SmHandler;Lcom/sec/internal/ims/util/StateMachine$1;)V

    iput-object v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mHaltingState:Lcom/sec/internal/ims/util/StateMachine$SmHandler$HaltingState;

    .line 677
    new-instance v0, Lcom/sec/internal/ims/util/StateMachine$SmHandler$QuittingState;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/util/StateMachine$SmHandler$QuittingState;-><init>(Lcom/sec/internal/ims/util/StateMachine$1;)V

    iput-object v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mQuittingState:Lcom/sec/internal/ims/util/StateMachine$SmHandler$QuittingState;

    .line 717
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mStateInfo:Ljava/util/HashMap;

    .line 732
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mDeferredMessages:Ljava/util/ArrayList;

    .line 1174
    iput-object p2, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mSm:Lcom/sec/internal/ims/util/StateMachine;

    .line 1176
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mHaltingState:Lcom/sec/internal/ims/util/StateMachine$SmHandler$HaltingState;

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;

    .line 1177
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mQuittingState:Lcom/sec/internal/ims/util/StateMachine$SmHandler$QuittingState;

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;

    .line 1178
    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Looper;Lcom/sec/internal/ims/util/StateMachine;Lcom/sec/internal/ims/util/StateMachine$1;)V
    .locals 0
    .param p1, "x0"    # Landroid/os/Looper;
    .param p2, "x1"    # Lcom/sec/internal/ims/util/StateMachine;
    .param p3, "x2"    # Lcom/sec/internal/ims/util/StateMachine$1;

    .line 617
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;-><init>(Landroid/os/Looper;Lcom/sec/internal/ims/util/StateMachine;)V

    return-void
.end method

.method static synthetic access$1000(Lcom/sec/internal/ims/util/StateMachine$SmHandler;)Lcom/sec/internal/ims/util/IState;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/util/StateMachine$SmHandler;

    .line 617
    invoke-direct {p0}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->getCurrentState()Lcom/sec/internal/ims/util/IState;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$1100(Lcom/sec/internal/ims/util/StateMachine$SmHandler;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/util/StateMachine$SmHandler;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 617
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$1200(Lcom/sec/internal/ims/util/StateMachine$SmHandler;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/util/StateMachine$SmHandler;
    .param p1, "x1"    # Landroid/os/Message;

    .line 617
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$1300(Lcom/sec/internal/ims/util/StateMachine$SmHandler;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/util/StateMachine$SmHandler;

    .line 617
    iget-boolean v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mDbg:Z

    return v0
.end method

.method static synthetic access$1400(Lcom/sec/internal/ims/util/StateMachine$SmHandler;)Lcom/sec/internal/ims/util/StateMachine$LogRecords;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/util/StateMachine$SmHandler;

    .line 617
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mLogRecords:Lcom/sec/internal/ims/util/StateMachine$LogRecords;

    return-object v0
.end method

.method static synthetic access$1500(Lcom/sec/internal/ims/util/StateMachine$SmHandler;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/util/StateMachine$SmHandler;

    .line 617
    invoke-direct {p0}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->quit()V

    return-void
.end method

.method static synthetic access$1600(Lcom/sec/internal/ims/util/StateMachine$SmHandler;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/util/StateMachine$SmHandler;

    .line 617
    invoke-direct {p0}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->completeConstruction()V

    return-void
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/util/StateMachine$SmHandler;)Lcom/sec/internal/ims/util/StateMachine;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/util/StateMachine$SmHandler;

    .line 617
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mSm:Lcom/sec/internal/ims/util/StateMachine;

    return-object v0
.end method

.method static synthetic access$800(Lcom/sec/internal/ims/util/StateMachine$SmHandler;Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/util/StateMachine$SmHandler;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/State;
    .param p2, "x2"    # Lcom/sec/internal/ims/util/State;

    .line 617
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$900(Lcom/sec/internal/ims/util/StateMachine$SmHandler;Lcom/sec/internal/ims/util/State;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/util/StateMachine$SmHandler;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/State;

    .line 617
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->setInitialState(Lcom/sec/internal/ims/util/State;)V

    return-void
.end method

.method private final addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;
    .locals 5
    .param p1, "state"    # Lcom/sec/internal/ims/util/State;
    .param p2, "parent"    # Lcom/sec/internal/ims/util/State;

    .line 1136
    iget-boolean v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mDbg:Z

    if-eqz v0, :cond_1

    .line 1137
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mSm:Lcom/sec/internal/ims/util/StateMachine;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "addStateInternal: E state="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/util/State;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ",parent="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1138
    if-nez p2, :cond_0

    const-string v2, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Lcom/sec/internal/ims/util/State;->getName()Ljava/lang/String;

    move-result-object v2

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1137
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/StateMachine;->log(Ljava/lang/String;)V

    .line 1140
    :cond_1
    const/4 v0, 0x0

    .line 1141
    .local v0, "parentStateInfo":Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;
    const/4 v1, 0x0

    if-eqz p2, :cond_2

    .line 1142
    iget-object v2, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mStateInfo:Ljava/util/HashMap;

    invoke-virtual {v2, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v0, v2

    check-cast v0, Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;

    .line 1143
    if-nez v0, :cond_2

    .line 1145
    invoke-direct {p0, p2, v1}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;

    move-result-object v0

    .line 1148
    :cond_2
    iget-object v2, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mStateInfo:Ljava/util/HashMap;

    invoke-virtual {v2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;

    .line 1149
    .local v2, "stateInfo":Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;
    if-nez v2, :cond_3

    .line 1150
    new-instance v3, Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;

    invoke-direct {v3, v1}, Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;-><init>(Lcom/sec/internal/ims/util/StateMachine$1;)V

    move-object v2, v3

    .line 1151
    iget-object v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mStateInfo:Ljava/util/HashMap;

    invoke-virtual {v1, p1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1155
    :cond_3
    iget-object v1, v2, Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;->parentStateInfo:Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;

    if-eqz v1, :cond_5

    iget-object v1, v2, Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;->parentStateInfo:Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;

    if-ne v1, v0, :cond_4

    goto :goto_1

    .line 1157
    :cond_4
    new-instance v1, Ljava/lang/RuntimeException;

    const-string/jumbo v3, "state already added"

    invoke-direct {v1, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1159
    :cond_5
    :goto_1
    iput-object p1, v2, Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;->state:Lcom/sec/internal/ims/util/State;

    .line 1160
    iput-object v0, v2, Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;->parentStateInfo:Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;

    .line 1161
    const/4 v1, 0x0

    iput-boolean v1, v2, Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;->active:Z

    .line 1162
    iget-boolean v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mDbg:Z

    if-eqz v1, :cond_6

    iget-object v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mSm:Lcom/sec/internal/ims/util/StateMachine;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "addStateInternal: X stateInfo: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/util/StateMachine;->log(Ljava/lang/String;)V

    .line 1163
    :cond_6
    return-object v2
.end method

.method private final cleanupAfterQuitting()V
    .locals 2

    .line 900
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mSm:Lcom/sec/internal/ims/util/StateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/util/StateMachine;->access$400(Lcom/sec/internal/ims/util/StateMachine;)Landroid/os/HandlerThread;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 902
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->quit()V

    .line 903
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mSm:Lcom/sec/internal/ims/util/StateMachine;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/StateMachine;->access$402(Lcom/sec/internal/ims/util/StateMachine;Landroid/os/HandlerThread;)Landroid/os/HandlerThread;

    .line 906
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mSm:Lcom/sec/internal/ims/util/StateMachine;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/StateMachine;->access$502(Lcom/sec/internal/ims/util/StateMachine;Lcom/sec/internal/ims/util/StateMachine$SmHandler;)Lcom/sec/internal/ims/util/StateMachine$SmHandler;

    .line 907
    iput-object v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mSm:Lcom/sec/internal/ims/util/StateMachine;

    .line 908
    iput-object v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mMsg:Landroid/os/Message;

    .line 909
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mLogRecords:Lcom/sec/internal/ims/util/StateMachine$LogRecords;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/StateMachine$LogRecords;->cleanup()V

    .line 910
    iput-object v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mStateStack:[Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;

    .line 911
    iput-object v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mTempStateStack:[Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;

    .line 912
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mStateInfo:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 913
    iput-object v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mInitialState:Lcom/sec/internal/ims/util/State;

    .line 914
    iput-object v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mDestState:Lcom/sec/internal/ims/util/State;

    .line 915
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mDeferredMessages:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 916
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mHasQuit:Z

    .line 917
    return-void
.end method

.method private final completeConstruction()V
    .locals 5

    .line 923
    iget-boolean v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mDbg:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mSm:Lcom/sec/internal/ims/util/StateMachine;

    const-string v1, "completeConstruction: E"

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/StateMachine;->log(Ljava/lang/String;)V

    .line 929
    :cond_0
    const/4 v0, 0x0

    .line 930
    .local v0, "maxDepth":I
    iget-object v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mStateInfo:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;

    .line 931
    .local v2, "si":Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;
    const/4 v3, 0x0

    .line 932
    .local v3, "depth":I
    move-object v4, v2

    .local v4, "i":Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;
    :goto_1
    if-eqz v4, :cond_1

    .line 933
    iget-object v4, v4, Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;->parentStateInfo:Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;

    .line 932
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 935
    .end local v4    # "i":Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;
    :cond_1
    if-ge v0, v3, :cond_2

    .line 936
    move v0, v3

    .line 938
    .end local v2    # "si":Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;
    .end local v3    # "depth":I
    :cond_2
    goto :goto_0

    .line 939
    :cond_3
    iget-boolean v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mDbg:Z

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mSm:Lcom/sec/internal/ims/util/StateMachine;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "completeConstruction: maxDepth="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/StateMachine;->log(Ljava/lang/String;)V

    .line 941
    :cond_4
    new-array v1, v0, [Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;

    iput-object v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mStateStack:[Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;

    .line 942
    new-array v1, v0, [Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;

    iput-object v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mTempStateStack:[Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;

    .line 943
    invoke-direct {p0}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->setupInitialStateStack()V

    .line 946
    const/4 v1, -0x2

    sget-object v2, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mSmHandlerObj:Ljava/lang/Object;

    invoke-virtual {p0, v1, v2}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->sendMessageAtFrontOfQueue(Landroid/os/Message;)Z

    .line 948
    iget-boolean v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mDbg:Z

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mSm:Lcom/sec/internal/ims/util/StateMachine;

    const-string v2, "completeConstruction: X"

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/StateMachine;->log(Ljava/lang/String;)V

    .line 949
    :cond_5
    return-void
.end method

.method private final deferMessage(Landroid/os/Message;)V
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 1200
    iget-boolean v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mDbg:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mSm:Lcom/sec/internal/ims/util/StateMachine;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "deferMessage: msg="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/StateMachine;->log(Ljava/lang/String;)V

    .line 1203
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    .line 1204
    .local v0, "newMsg":Landroid/os/Message;
    invoke-virtual {v0, p1}, Landroid/os/Message;->copyFrom(Landroid/os/Message;)V

    .line 1206
    iget-object v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mDeferredMessages:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1207
    return-void
.end method

.method private final getCurrentState()Lcom/sec/internal/ims/util/IState;
    .locals 3

    .line 1114
    monitor-enter p0

    .line 1115
    :try_start_0
    iget v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mStateStackTopIndex:I

    const/4 v1, 0x0

    if-gez v0, :cond_0

    .line 1116
    monitor-exit p0

    return-object v1

    .line 1119
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mStateStack:[Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mStateStack:[Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;

    iget v2, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mStateStackTopIndex:I

    aget-object v0, v0, v2

    if-nez v0, :cond_1

    goto :goto_0

    .line 1122
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mStateStack:[Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;

    iget v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mStateStackTopIndex:I

    aget-object v0, v0, v1

    iget-object v0, v0, Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;->state:Lcom/sec/internal/ims/util/State;

    monitor-exit p0

    return-object v0

    .line 1120
    :cond_2
    :goto_0
    monitor-exit p0

    return-object v1

    .line 1123
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method private final invokeEnterMethods(I)V
    .locals 4
    .param p1, "stateStackEnteringIndex"    # I

    .line 1006
    move v0, p1

    .local v0, "i":I
    :goto_0
    iget v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mStateStackTopIndex:I

    if-gt v0, v1, :cond_1

    .line 1007
    iget-boolean v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mDbg:Z

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mSm:Lcom/sec/internal/ims/util/StateMachine;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "invokeEnterMethods: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mStateStack:[Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;

    aget-object v3, v3, v0

    iget-object v3, v3, Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;->state:Lcom/sec/internal/ims/util/State;

    invoke-virtual {v3}, Lcom/sec/internal/ims/util/State;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/StateMachine;->log(Ljava/lang/String;)V

    .line 1008
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mStateStack:[Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;

    aget-object v1, v1, v0

    iget-object v1, v1, Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;->state:Lcom/sec/internal/ims/util/State;

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/State;->enter()V

    .line 1009
    iget-object v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mStateStack:[Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;

    aget-object v1, v1, v0

    const/4 v2, 0x1

    iput-boolean v2, v1, Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;->active:Z

    .line 1006
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1011
    .end local v0    # "i":I
    :cond_1
    return-void
.end method

.method private final invokeExitMethods(Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;)V
    .locals 4
    .param p1, "commonStateInfo"    # Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;

    .line 992
    :goto_0
    iget v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mStateStackTopIndex:I

    if-ltz v0, :cond_1

    iget-object v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mStateStack:[Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;

    aget-object v2, v1, v0

    if-eq v2, p1, :cond_1

    .line 994
    aget-object v0, v1, v0

    iget-object v0, v0, Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;->state:Lcom/sec/internal/ims/util/State;

    .line 995
    .local v0, "curState":Lcom/sec/internal/ims/util/State;
    iget-boolean v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mDbg:Z

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mSm:Lcom/sec/internal/ims/util/StateMachine;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "invokeExitMethods: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/State;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/StateMachine;->log(Ljava/lang/String;)V

    .line 996
    :cond_0
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/State;->exit()V

    .line 997
    iget-object v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mStateStack:[Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;

    iget v2, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mStateStackTopIndex:I

    aget-object v1, v1, v2

    const/4 v3, 0x0

    iput-boolean v3, v1, Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;->active:Z

    .line 998
    add-int/lit8 v2, v2, -0x1

    iput v2, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mStateStackTopIndex:I

    .line 999
    .end local v0    # "curState":Lcom/sec/internal/ims/util/State;
    goto :goto_0

    .line 1000
    :cond_1
    return-void
.end method

.method private final isQuit(Landroid/os/Message;)Z
    .locals 2
    .param p1, "msg"    # Landroid/os/Message;

    .line 1221
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    sget-object v1, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mSmHandlerObj:Ljava/lang/Object;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private final moveDeferredMessageAtFrontOfQueue()V
    .locals 5

    .line 1023
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mDeferredMessages:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_0
    if-ltz v0, :cond_1

    .line 1024
    iget-object v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mDeferredMessages:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Message;

    .line 1025
    .local v1, "curMsg":Landroid/os/Message;
    iget-boolean v2, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mDbg:Z

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mSm:Lcom/sec/internal/ims/util/StateMachine;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "moveDeferredMessageAtFrontOfQueue; what="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v1, Landroid/os/Message;->what:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/util/StateMachine;->log(Ljava/lang/String;)V

    .line 1026
    :cond_0
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->sendMessageAtFrontOfQueue(Landroid/os/Message;)Z

    .line 1023
    .end local v1    # "curMsg":Landroid/os/Message;
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 1028
    .end local v0    # "i":I
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mDeferredMessages:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 1029
    return-void
.end method

.method private final moveTempStateStackToStateStack()I
    .locals 7

    .line 1039
    iget v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mStateStackTopIndex:I

    add-int/lit8 v0, v0, 0x1

    .line 1040
    .local v0, "startingIndex":I
    iget v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mTempStateStackCount:I

    add-int/lit8 v1, v1, -0x1

    .line 1041
    .local v1, "i":I
    move v2, v0

    .line 1042
    .local v2, "j":I
    :goto_0
    if-ltz v1, :cond_1

    .line 1043
    iget-boolean v3, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mDbg:Z

    if-eqz v3, :cond_0

    iget-object v3, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mSm:Lcom/sec/internal/ims/util/StateMachine;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "moveTempStackToStateStack: i="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ",j="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/util/StateMachine;->log(Ljava/lang/String;)V

    .line 1044
    :cond_0
    iget-object v3, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mStateStack:[Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;

    iget-object v4, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mTempStateStack:[Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;

    aget-object v4, v4, v1

    aput-object v4, v3, v2

    .line 1045
    add-int/lit8 v2, v2, 0x1

    .line 1046
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    .line 1049
    :cond_1
    add-int/lit8 v3, v2, -0x1

    iput v3, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mStateStackTopIndex:I

    .line 1050
    iget-boolean v3, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mDbg:Z

    if-eqz v3, :cond_2

    .line 1051
    iget-object v3, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mSm:Lcom/sec/internal/ims/util/StateMachine;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "moveTempStackToStateStack: X mStateStackTop="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mStateStackTopIndex:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ",startingIndex="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ",Top="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mStateStack:[Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;

    iget v6, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mStateStackTopIndex:I

    aget-object v5, v5, v6

    iget-object v5, v5, Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;->state:Lcom/sec/internal/ims/util/State;

    .line 1053
    invoke-virtual {v5}, Lcom/sec/internal/ims/util/State;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1051
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/util/StateMachine;->log(Ljava/lang/String;)V

    .line 1055
    :cond_2
    return v0
.end method

.method private performTransitions(Lcom/sec/internal/ims/util/State;Landroid/os/Message;)V
    .locals 9
    .param p1, "msgProcessedState"    # Lcom/sec/internal/ims/util/State;
    .param p2, "msg"    # Landroid/os/Message;

    .line 810
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mStateStack:[Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;

    iget v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mStateStackTopIndex:I

    aget-object v0, v0, v1

    iget-object v0, v0, Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;->state:Lcom/sec/internal/ims/util/State;

    .line 817
    .local v0, "orgState":Lcom/sec/internal/ims/util/State;
    const/4 v1, 0x0

    .line 818
    .local v1, "recordLogMsg":Z
    iget-object v2, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mSm:Lcom/sec/internal/ims/util/StateMachine;

    if-eqz v2, :cond_1

    .line 819
    iget-object v3, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mMsg:Landroid/os/Message;

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/util/StateMachine;->recordLogRec(Landroid/os/Message;)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p2, Landroid/os/Message;->obj:Ljava/lang/Object;

    sget-object v3, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mSmHandlerObj:Ljava/lang/Object;

    if-eq v2, v3, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    move v1, v2

    move v8, v1

    goto :goto_1

    .line 818
    :cond_1
    move v8, v1

    .line 822
    .end local v1    # "recordLogMsg":Z
    .local v8, "recordLogMsg":Z
    :goto_1
    iget-object v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mLogRecords:Lcom/sec/internal/ims/util/StateMachine$LogRecords;

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/StateMachine$LogRecords;->logOnlyTransitions()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 824
    iget-object v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mDestState:Lcom/sec/internal/ims/util/State;

    if-eqz v1, :cond_3

    .line 825
    iget-object v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mLogRecords:Lcom/sec/internal/ims/util/StateMachine$LogRecords;

    iget-object v2, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mSm:Lcom/sec/internal/ims/util/StateMachine;

    iget-object v3, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mMsg:Landroid/os/Message;

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/util/StateMachine;->getLogRecString(Landroid/os/Message;)Ljava/lang/String;

    move-result-object v4

    iget-object v7, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mDestState:Lcom/sec/internal/ims/util/State;

    move-object v5, p1

    move-object v6, v0

    invoke-virtual/range {v1 .. v7}, Lcom/sec/internal/ims/util/StateMachine$LogRecords;->add(Lcom/sec/internal/ims/util/StateMachine;Landroid/os/Message;Ljava/lang/String;Lcom/sec/internal/ims/util/IState;Lcom/sec/internal/ims/util/IState;Lcom/sec/internal/ims/util/IState;)V

    goto :goto_2

    .line 828
    :cond_2
    if-eqz v8, :cond_3

    .line 830
    iget-object v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mLogRecords:Lcom/sec/internal/ims/util/StateMachine$LogRecords;

    iget-object v2, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mSm:Lcom/sec/internal/ims/util/StateMachine;

    iget-object v3, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mMsg:Landroid/os/Message;

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/util/StateMachine;->getLogRecString(Landroid/os/Message;)Ljava/lang/String;

    move-result-object v4

    iget-object v7, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mDestState:Lcom/sec/internal/ims/util/State;

    move-object v5, p1

    move-object v6, v0

    invoke-virtual/range {v1 .. v7}, Lcom/sec/internal/ims/util/StateMachine$LogRecords;->add(Lcom/sec/internal/ims/util/StateMachine;Landroid/os/Message;Ljava/lang/String;Lcom/sec/internal/ims/util/IState;Lcom/sec/internal/ims/util/IState;Lcom/sec/internal/ims/util/IState;)V

    .line 834
    :cond_3
    :goto_2
    iget-object v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mDestState:Lcom/sec/internal/ims/util/State;

    .line 835
    .local v1, "destState":Lcom/sec/internal/ims/util/State;
    if-eqz v1, :cond_6

    move-object v2, v1

    .line 840
    .end local v1    # "destState":Lcom/sec/internal/ims/util/State;
    .local v2, "destState":Lcom/sec/internal/ims/util/State;
    :goto_3
    iget-boolean v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mDbg:Z

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mSm:Lcom/sec/internal/ims/util/StateMachine;

    if-eqz v1, :cond_4

    .line 841
    const-string v3, "handleMessage: new destination call exit/enter"

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/util/StateMachine;->log(Ljava/lang/String;)V

    .line 848
    :cond_4
    invoke-direct {p0, v2}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->setupTempStateStackWithStatesToEnter(Lcom/sec/internal/ims/util/State;)Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;

    move-result-object v3

    .line 849
    .local v3, "commonStateInfo":Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;
    monitor-enter p0

    .line 850
    :try_start_0
    invoke-direct {p0, v3}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->invokeExitMethods(Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;)V

    .line 851
    invoke-direct {p0}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->moveTempStateStackToStateStack()I

    move-result v1

    .line 852
    .local v1, "stateStackEnteringIndex":I
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->invokeEnterMethods(I)V

    .line 853
    .end local v1    # "stateStackEnteringIndex":I
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 861
    invoke-direct {p0}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->moveDeferredMessageAtFrontOfQueue()V

    .line 863
    iget-object v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mDestState:Lcom/sec/internal/ims/util/State;

    if-eq v2, v1, :cond_5

    .line 865
    iget-object v2, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mDestState:Lcom/sec/internal/ims/util/State;

    .line 870
    .end local v3    # "commonStateInfo":Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;
    goto :goto_3

    .line 871
    :cond_5
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mDestState:Lcom/sec/internal/ims/util/State;

    move-object v1, v2

    goto :goto_4

    .line 853
    .restart local v3    # "commonStateInfo":Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1

    .line 878
    .end local v2    # "destState":Lcom/sec/internal/ims/util/State;
    .end local v3    # "commonStateInfo":Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;
    .local v1, "destState":Lcom/sec/internal/ims/util/State;
    :cond_6
    :goto_4
    if-eqz v1, :cond_8

    .line 879
    iget-object v2, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mQuittingState:Lcom/sec/internal/ims/util/StateMachine$SmHandler$QuittingState;

    if-ne v1, v2, :cond_7

    .line 883
    iget-object v2, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mSm:Lcom/sec/internal/ims/util/StateMachine;

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/StateMachine;->onQuitting()V

    .line 884
    invoke-direct {p0}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->cleanupAfterQuitting()V

    goto :goto_5

    .line 885
    :cond_7
    iget-object v2, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mHaltingState:Lcom/sec/internal/ims/util/StateMachine$SmHandler$HaltingState;

    if-ne v1, v2, :cond_8

    .line 891
    iget-object v2, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mSm:Lcom/sec/internal/ims/util/StateMachine;

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/StateMachine;->onHalting()V

    .line 894
    :cond_8
    :goto_5
    return-void
.end method

.method private final processMsg(Landroid/os/Message;)Lcom/sec/internal/ims/util/State;
    .locals 5
    .param p1, "msg"    # Landroid/os/Message;

    .line 959
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mStateStack:[Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;

    iget v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mStateStackTopIndex:I

    aget-object v0, v0, v1

    .line 960
    .local v0, "curStateInfo":Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;
    iget-boolean v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mDbg:Z

    const-string/jumbo v2, "processMsg: "

    if-eqz v1, :cond_0

    .line 961
    iget-object v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mSm:Lcom/sec/internal/ims/util/StateMachine;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v0, Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;->state:Lcom/sec/internal/ims/util/State;

    invoke-virtual {v4}, Lcom/sec/internal/ims/util/State;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/util/StateMachine;->log(Ljava/lang/String;)V

    .line 964
    :cond_0
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->isQuit(Landroid/os/Message;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 965
    iget-object v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mQuittingState:Lcom/sec/internal/ims/util/StateMachine$SmHandler$QuittingState;

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    goto :goto_1

    .line 967
    :cond_1
    :goto_0
    iget-object v1, v0, Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;->state:Lcom/sec/internal/ims/util/State;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/util/State;->processMessage(Landroid/os/Message;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 971
    iget-object v0, v0, Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;->parentStateInfo:Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;

    .line 972
    if-nez v0, :cond_2

    .line 976
    iget-object v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mSm:Lcom/sec/internal/ims/util/StateMachine;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/util/StateMachine;->unhandledMessage(Landroid/os/Message;)V

    .line 977
    goto :goto_1

    .line 979
    :cond_2
    iget-boolean v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mDbg:Z

    if-eqz v1, :cond_1

    .line 980
    iget-object v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mSm:Lcom/sec/internal/ims/util/StateMachine;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v0, Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;->state:Lcom/sec/internal/ims/util/State;

    invoke-virtual {v4}, Lcom/sec/internal/ims/util/State;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/util/StateMachine;->log(Ljava/lang/String;)V

    goto :goto_0

    .line 984
    :cond_3
    :goto_1
    if-eqz v0, :cond_4

    iget-object v1, v0, Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;->state:Lcom/sec/internal/ims/util/State;

    goto :goto_2

    :cond_4
    const/4 v1, 0x0

    :goto_2
    return-object v1
.end method

.method private final quit()V
    .locals 2

    .line 1213
    iget-boolean v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mDbg:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mSm:Lcom/sec/internal/ims/util/StateMachine;

    const-string/jumbo v1, "quit:"

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/StateMachine;->log(Ljava/lang/String;)V

    .line 1214
    :cond_0
    const/4 v0, -0x1

    sget-object v1, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mSmHandlerObj:Ljava/lang/Object;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->sendMessage(Landroid/os/Message;)Z

    .line 1215
    return-void
.end method

.method private final setInitialState(Lcom/sec/internal/ims/util/State;)V
    .locals 3
    .param p1, "initialState"    # Lcom/sec/internal/ims/util/State;

    .line 1184
    iget-boolean v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mDbg:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mSm:Lcom/sec/internal/ims/util/StateMachine;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setInitialState: initialState="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/util/State;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/StateMachine;->log(Ljava/lang/String;)V

    .line 1185
    :cond_0
    iput-object p1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mInitialState:Lcom/sec/internal/ims/util/State;

    .line 1186
    return-void
.end method

.method private final setupInitialStateStack()V
    .locals 3

    .line 1094
    iget-boolean v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mDbg:Z

    if-eqz v0, :cond_0

    .line 1095
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mSm:Lcom/sec/internal/ims/util/StateMachine;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setupInitialStateStack: E mInitialState="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mInitialState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/State;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/StateMachine;->log(Ljava/lang/String;)V

    .line 1098
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mStateInfo:Ljava/util/HashMap;

    iget-object v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mInitialState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;

    .line 1099
    .local v0, "curStateInfo":Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;
    const/4 v1, 0x0

    :goto_0
    iput v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mTempStateStackCount:I

    if-eqz v0, :cond_1

    .line 1100
    iget-object v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mTempStateStack:[Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;

    iget v2, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mTempStateStackCount:I

    aput-object v0, v1, v2

    .line 1101
    iget-object v0, v0, Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;->parentStateInfo:Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;

    .line 1099
    iget v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mTempStateStackCount:I

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1105
    :cond_1
    const/4 v1, -0x1

    iput v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mStateStackTopIndex:I

    .line 1107
    invoke-direct {p0}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->moveTempStateStackToStateStack()I

    .line 1108
    return-void
.end method

.method private final setupTempStateStackWithStatesToEnter(Lcom/sec/internal/ims/util/State;)Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;
    .locals 4
    .param p1, "destState"    # Lcom/sec/internal/ims/util/State;

    .line 1076
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mTempStateStackCount:I

    .line 1077
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mStateInfo:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;

    .line 1079
    .local v0, "curStateInfo":Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mTempStateStack:[Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;

    iget v2, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mTempStateStackCount:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mTempStateStackCount:I

    aput-object v0, v1, v2

    .line 1080
    iget-object v0, v0, Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;->parentStateInfo:Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;

    .line 1081
    if-eqz v0, :cond_1

    iget-boolean v1, v0, Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;->active:Z

    if-eqz v1, :cond_0

    .line 1083
    :cond_1
    iget-boolean v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mDbg:Z

    if-eqz v1, :cond_2

    .line 1084
    iget-object v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mSm:Lcom/sec/internal/ims/util/StateMachine;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "setupTempStateStackWithStatesToEnter: X mTempStateStackCount="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mTempStateStackCount:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ",curStateInfo: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/StateMachine;->log(Ljava/lang/String;)V

    .line 1087
    :cond_2
    return-object v0
.end method

.method private final transitionTo(Lcom/sec/internal/ims/util/IState;)V
    .locals 3
    .param p1, "destState"    # Lcom/sec/internal/ims/util/IState;

    .line 1192
    move-object v0, p1

    check-cast v0, Lcom/sec/internal/ims/util/State;

    iput-object v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mDestState:Lcom/sec/internal/ims/util/State;

    .line 1193
    iget-boolean v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mDbg:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mSm:Lcom/sec/internal/ims/util/StateMachine;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "transitionTo: destState="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mDestState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/State;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/StateMachine;->log(Ljava/lang/String;)V

    .line 1194
    :cond_0
    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)V
    .locals 5
    .param p1, "msg"    # Landroid/os/Message;

    .line 763
    iget-boolean v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mHasQuit:Z

    if-nez v0, :cond_5

    .line 764
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mSm:Lcom/sec/internal/ims/util/StateMachine;

    const/4 v1, -0x1

    const/4 v2, -0x2

    if-eqz v0, :cond_0

    iget v0, p1, Landroid/os/Message;->what:I

    if-eq v0, v2, :cond_0

    iget v0, p1, Landroid/os/Message;->what:I

    if-eq v0, v1, :cond_0

    .line 765
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mSm:Lcom/sec/internal/ims/util/StateMachine;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/StateMachine;->onPreHandleMessage(Landroid/os/Message;)V

    .line 768
    :cond_0
    iget-boolean v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mDbg:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mSm:Lcom/sec/internal/ims/util/StateMachine;

    if-eqz v0, :cond_1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "handleMessage: E msg.what="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p1, Landroid/os/Message;->what:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/util/StateMachine;->log(Ljava/lang/String;)V

    .line 771
    :cond_1
    iput-object p1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mMsg:Landroid/os/Message;

    .line 774
    const/4 v0, 0x0

    .line 775
    .local v0, "msgProcessedState":Lcom/sec/internal/ims/util/State;
    iget-boolean v3, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mIsConstructionCompleted:Z

    if-eqz v3, :cond_2

    .line 777
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->processMsg(Landroid/os/Message;)Lcom/sec/internal/ims/util/State;

    move-result-object v0

    goto :goto_0

    .line 778
    :cond_2
    if-nez v3, :cond_4

    iget-object v3, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mMsg:Landroid/os/Message;

    iget v3, v3, Landroid/os/Message;->what:I

    if-ne v3, v2, :cond_4

    iget-object v3, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mMsg:Landroid/os/Message;

    iget-object v3, v3, Landroid/os/Message;->obj:Ljava/lang/Object;

    sget-object v4, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mSmHandlerObj:Ljava/lang/Object;

    if-ne v3, v4, :cond_4

    .line 781
    const/4 v3, 0x1

    iput-boolean v3, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mIsConstructionCompleted:Z

    .line 782
    const/4 v3, 0x0

    invoke-direct {p0, v3}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->invokeEnterMethods(I)V

    .line 788
    :goto_0
    invoke-direct {p0, v0, p1}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->performTransitions(Lcom/sec/internal/ims/util/State;Landroid/os/Message;)V

    .line 791
    iget-boolean v3, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mDbg:Z

    if-eqz v3, :cond_3

    iget-object v3, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mSm:Lcom/sec/internal/ims/util/StateMachine;

    if-eqz v3, :cond_3

    const-string v4, "handleMessage: X"

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/util/StateMachine;->log(Ljava/lang/String;)V

    .line 793
    :cond_3
    iget-object v3, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mSm:Lcom/sec/internal/ims/util/StateMachine;

    if-eqz v3, :cond_5

    iget v3, p1, Landroid/os/Message;->what:I

    if-eq v3, v2, :cond_5

    iget v2, p1, Landroid/os/Message;->what:I

    if-eq v2, v1, :cond_5

    .line 794
    iget-object v1, p0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->mSm:Lcom/sec/internal/ims/util/StateMachine;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/util/StateMachine;->onPostHandleMessage(Landroid/os/Message;)V

    goto :goto_1

    .line 784
    :cond_4
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "StateMachine.handleMessage: The start method not called, received msg: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 797
    .end local v0    # "msgProcessedState":Lcom/sec/internal/ims/util/State;
    :cond_5
    :goto_1
    return-void
.end method
