.class Lcom/sec/internal/ims/im/ImSession$ClosedState;
.super Lcom/sec/internal/ims/util/State;
.source "ImSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/ImSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ClosedState"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/im/ImSession;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/im/ImSession;)V
    .locals 0

    .line 5042
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImSession$ClosedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/ImSession$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p2, "x1"    # Lcom/sec/internal/ims/im/ImSession$1;

    .line 5042
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImSession$ClosedState;-><init>(Lcom/sec/internal/ims/im/ImSession;)V

    return-void
.end method


# virtual methods
.method public enter()V
    .locals 9

    .line 5045
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$ClosedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession$ClosedState;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " enter. "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$ClosedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/im/ImSession;->access$19500(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 5046
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$ClosedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sec/internal/ims/im/ImSession;->access$4702(Lcom/sec/internal/ims/im/ImSession;Z)Z

    .line 5048
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$ClosedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v0}, Lcom/sec/internal/ims/im/ImSession;->access$16400(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/util/ImsUri;

    .line 5049
    .local v2, "uri":Lcom/sec/ims/util/ImsUri;
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$ClosedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$6700(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ImSessionListener;

    move-result-object v3

    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession$ClosedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    const/4 v6, 0x0

    const/4 v7, 0x0

    .line 5050
    invoke-static {v4}, Lcom/sec/internal/ims/im/ImSession;->access$15500(Lcom/sec/internal/ims/im/ImSession;)I

    move-result v8

    .line 5049
    move-object v5, v2

    invoke-interface/range {v3 .. v8}, Lcom/sec/internal/ims/im/ImSessionListener;->onComposingReceived(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;ZI)V

    .line 5051
    .end local v2    # "uri":Lcom/sec/ims/util/ImsUri;
    goto :goto_0

    .line 5052
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$ClosedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v0}, Lcom/sec/internal/ims/im/ImSession;->access$16400(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 5054
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$ClosedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ClosedState, mClosedReason="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$ClosedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$12800(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", ChatState="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$ClosedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 5055
    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$12900(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ChatData;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ChatData;->getState()Lcom/sec/internal/ims/im/ChatData$State;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 5054
    invoke-static {v0, v2}, Lcom/sec/internal/ims/im/ImSession;->access$19600(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 5057
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$ClosedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v0}, Lcom/sec/internal/ims/im/ImSession;->access$12800(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->CLOSED_INVOLUNTARILY:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    if-ne v0, v2, :cond_1

    .line 5058
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$ClosedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v0}, Lcom/sec/internal/ims/im/ImSession;->access$12900(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ChatData;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/im/ChatData$State;->CLOSED_INVOLUNTARILY:Lcom/sec/internal/ims/im/ChatData$State;

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/im/ChatData;->updateState(Lcom/sec/internal/ims/im/ChatData$State;)V

    goto :goto_2

    .line 5059
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$ClosedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v0}, Lcom/sec/internal/ims/im/ImSession;->access$12800(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->KICKED_OUT_BY_LEADER:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    if-eq v0, v2, :cond_3

    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$ClosedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 5060
    invoke-static {v0}, Lcom/sec/internal/ims/im/ImSession;->access$12800(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->GROUP_CHAT_DISMISSED:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    if-eq v0, v2, :cond_3

    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$ClosedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 5061
    invoke-static {v0}, Lcom/sec/internal/ims/im/ImSession;->access$12800(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->LEFT_BY_SERVER:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    if-ne v0, v2, :cond_2

    goto :goto_1

    .line 5063
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$ClosedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v2, Lcom/sec/internal/ims/im/ChatData$State;->CLOSED_VOLUNTARILY:Lcom/sec/internal/ims/im/ChatData$State;

    invoke-static {v0, v2}, Lcom/sec/internal/ims/im/ImSession;->access$19700(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/ChatData$State;)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$ClosedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v2, Lcom/sec/internal/ims/im/ChatData$State;->CLOSED_INVOLUNTARILY:Lcom/sec/internal/ims/im/ChatData$State;

    .line 5064
    invoke-static {v0, v2}, Lcom/sec/internal/ims/im/ImSession;->access$19700(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/ChatData$State;)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$ClosedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v2, Lcom/sec/internal/ims/im/ChatData$State;->NONE:Lcom/sec/internal/ims/im/ChatData$State;

    .line 5065
    invoke-static {v0, v2}, Lcom/sec/internal/ims/im/ImSession;->access$19700(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/ChatData$State;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 5066
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$ClosedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v0}, Lcom/sec/internal/ims/im/ImSession;->access$12900(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ChatData;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/im/ChatData$State;->CLOSED_BY_USER:Lcom/sec/internal/ims/im/ChatData$State;

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/im/ChatData;->updateState(Lcom/sec/internal/ims/im/ChatData$State;)V

    goto :goto_2

    .line 5062
    :cond_3
    :goto_1
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$ClosedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v0}, Lcom/sec/internal/ims/im/ImSession;->access$12900(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ChatData;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/im/ChatData$State;->NONE:Lcom/sec/internal/ims/im/ChatData$State;

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/im/ChatData;->updateState(Lcom/sec/internal/ims/im/ChatData$State;)V

    .line 5069
    :cond_4
    :goto_2
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$ClosedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v0}, Lcom/sec/internal/ims/im/ImSession;->access$12800(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->ALL_PARTICIPANTS_LEFT:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    if-ne v0, v2, :cond_5

    .line 5070
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$ClosedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/im/ImSession;->setSessionUri(Lcom/sec/ims/util/ImsUri;)V

    .line 5071
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 5072
    .local v0, "deletedParticipants":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/internal/ims/im/ImParticipant;>;"
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$ClosedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImSession;->access$19800(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/HashMap;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Collection;->addAll(Ljava/util/Collection;)Z

    .line 5073
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$ClosedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImSession;->access$6700(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ImSessionListener;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$ClosedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-interface {v2, v3, v0}, Lcom/sec/internal/ims/im/ImSessionListener;->onParticipantsDeleted(Lcom/sec/internal/ims/im/ImSession;Ljava/util/Collection;)V

    .line 5075
    .end local v0    # "deletedParticipants":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/internal/ims/im/ImParticipant;>;"
    :cond_5
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$ClosedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v0}, Lcom/sec/internal/ims/im/ImSession;->access$6700(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ImSessionListener;

    move-result-object v0

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$ClosedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v3, Lcom/sec/internal/ims/im/ImSession$SessionState;->CLOSED:Lcom/sec/internal/ims/im/ImSession$SessionState;

    invoke-interface {v0, v2, v3}, Lcom/sec/internal/ims/im/ImSessionListener;->onChatStatusUpdate(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/ImSession$SessionState;)V

    .line 5076
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$ClosedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v0}, Lcom/sec/internal/ims/im/ImSession;->access$6700(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ImSessionListener;

    move-result-object v0

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$ClosedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImSession;->access$12800(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Lcom/sec/internal/ims/im/ImSessionListener;->onChatClosed(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/ImSession$ClosedReason;)V

    .line 5079
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$ClosedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v0}, Lcom/sec/internal/ims/im/ImSession;->access$3400(Lcom/sec/internal/ims/im/ImSession;)I

    move-result v2

    invoke-static {v0, v2}, Lcom/sec/internal/ims/im/ImSession;->access$3500(Lcom/sec/internal/ims/im/ImSession;I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    const-string/jumbo v2, "support_offline_gc_invitation"

    invoke-interface {v0, v2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$ClosedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 5080
    invoke-static {v0}, Lcom/sec/internal/ims/im/ImSession;->access$10200(Lcom/sec/internal/ims/im/ImSession;)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$ClosedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 5081
    invoke-static {v0}, Lcom/sec/internal/ims/im/ImSession;->access$12800(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->CLOSED_BY_REMOTE:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    if-ne v0, v2, :cond_6

    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$ClosedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 5082
    invoke-static {v0}, Lcom/sec/internal/ims/im/ImSession;->access$12900(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ChatData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ChatData;->getState()Lcom/sec/internal/ims/im/ChatData$State;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/im/ChatData$State;->CLOSED_BY_USER:Lcom/sec/internal/ims/im/ChatData$State;

    if-ne v0, v2, :cond_6

    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$ClosedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImSession;->isRejoinable()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 5083
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$ClosedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/im/ImSession;->access$10202(Lcom/sec/internal/ims/im/ImSession;Z)Z

    .line 5084
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$ClosedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    const/16 v1, 0x417

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImSession;->sendMessage(Landroid/os/Message;)V

    .line 5086
    :cond_6
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 5
    .param p1, "msg"    # Landroid/os/Message;

    .line 5090
    const/4 v0, 0x1

    .line 5091
    .local v0, "retVal":Z
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$ClosedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ClosedState, processMessage: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p1, Landroid/os/Message;->what:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " ChatId: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$ClosedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/ImSession;->access$19900(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 5092
    iget v1, p1, Landroid/os/Message;->what:I

    const/16 v2, 0x3f4

    if-eq v1, v2, :cond_5

    const/16 v2, 0x3fb

    if-eq v1, v2, :cond_4

    const/16 v2, 0x40d

    if-eq v1, v2, :cond_0

    .line 5141
    const/4 v0, 0x0

    goto/16 :goto_2

    .line 5094
    :cond_0
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/im/FtMessage;

    .line 5095
    .local v1, "ftMsg":Lcom/sec/internal/ims/im/FtMessage;
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$ClosedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v2

    if-eqz v2, :cond_3

    instance-of v2, v1, Lcom/sec/internal/ims/im/FtMsrpMessage;

    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$ClosedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/im/ImSession;->isBroadcastMsg(Lcom/sec/internal/ims/im/MessageBase;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 5096
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$ClosedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 5097
    invoke-static {v2}, Lcom/sec/internal/ims/im/ImSession;->access$3400(Lcom/sec/internal/ims/im/ImSession;)I

    move-result v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/ImSession;->access$3500(Lcom/sec/internal/ims/im/ImSession;I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$ClosedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$12800(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    move-result-object v3

    invoke-interface {v2, v3}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->handleAttachFileFailure(Lcom/sec/internal/ims/im/ImSession$ClosedReason;)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    move-result-object v2

    .line 5098
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;->getStatusCode()Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    move-result-object v2

    .line 5100
    .local v2, "statusCode":Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;
    sget-object v3, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_LEGACY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    if-ne v2, v3, :cond_1

    .line 5101
    sget-object v3, Lcom/sec/internal/ims/im/CancelReason;->REMOTE_TEMPORARILY_UNAVAILABLE:Lcom/sec/internal/ims/im/CancelReason;

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/im/FtMessage;->cancelTransfer(Lcom/sec/internal/ims/im/CancelReason;)V

    goto :goto_0

    .line 5102
    :cond_1
    sget-object v3, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_SLM:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    if-ne v2, v3, :cond_2

    .line 5103
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtMessage;->sendFile()V

    .line 5105
    .end local v2    # "statusCode":Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;
    :cond_2
    :goto_0
    goto/16 :goto_2

    .line 5106
    :cond_3
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtMessage;->sendFile()V

    .line 5108
    goto :goto_2

    .line 5137
    .end local v1    # "ftMsg":Lcom/sec/internal/ims/im/FtMessage;
    :cond_4
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$ClosedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    sget-object v3, Lcom/sec/internal/ims/im/ImErrorReason;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImErrorReason;

    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/im/ImSession;->onAddParticipantsFailed(Ljava/util/List;Lcom/sec/internal/ims/im/ImErrorReason;)V

    .line 5138
    goto :goto_2

    .line 5111
    :cond_5
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/im/FtMessage;

    .line 5112
    .restart local v1    # "ftMsg":Lcom/sec/internal/ims/im/FtMessage;
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$ClosedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImSession;->access$3400(Lcom/sec/internal/ims/im/ImSession;)I

    move-result v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/ImSession;->access$3500(Lcom/sec/internal/ims/im/ImSession;I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v2

    .line 5113
    .local v2, "mnoStrategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$ClosedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v3, v1}, Lcom/sec/internal/ims/im/ImSession;->isBroadcastMsg(Lcom/sec/internal/ims/im/MessageBase;)Z

    move-result v3

    if-eqz v3, :cond_6

    instance-of v3, v2, Lcom/sec/internal/ims/im/strategy/CmccStrategy;

    if-nez v3, :cond_6

    .line 5114
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtMessage;->attachSlmFile()V

    goto :goto_2

    .line 5115
    :cond_6
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$ClosedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v3

    if-eqz v3, :cond_9

    instance-of v3, v1, Lcom/sec/internal/ims/im/FtMsrpMessage;

    if-eqz v3, :cond_9

    if-eqz v2, :cond_9

    instance-of v3, v2, Lcom/sec/internal/ims/im/strategy/CmccStrategy;

    if-nez v3, :cond_9

    .line 5117
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$ClosedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 5118
    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$12800(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    move-result-object v3

    invoke-interface {v2, v3}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->handleAttachFileFailure(Lcom/sec/internal/ims/im/ImSession$ClosedReason;)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    move-result-object v3

    .line 5119
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;->getStatusCode()Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    move-result-object v3

    .line 5121
    .local v3, "statusCode":Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;
    sget-object v4, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_LEGACY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    if-ne v3, v4, :cond_7

    .line 5122
    sget-object v4, Lcom/sec/internal/ims/im/CancelReason;->REMOTE_TEMPORARILY_UNAVAILABLE:Lcom/sec/internal/ims/im/CancelReason;

    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/im/FtMessage;->cancelTransfer(Lcom/sec/internal/ims/im/CancelReason;)V

    goto :goto_1

    .line 5123
    :cond_7
    sget-object v4, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_SLM:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    if-ne v3, v4, :cond_8

    .line 5126
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtMessage;->attachSlmFile()V

    .line 5127
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtMessage;->isResuming()Z

    move-result v4

    if-nez v4, :cond_8

    .line 5128
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtMessage;->sendFile()V

    .line 5131
    .end local v3    # "statusCode":Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;
    :cond_8
    :goto_1
    goto :goto_2

    .line 5132
    :cond_9
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/im/FtMessage;->attachFile(Z)V

    .line 5134
    nop

    .line 5145
    .end local v1    # "ftMsg":Lcom/sec/internal/ims/im/FtMessage;
    .end local v2    # "mnoStrategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    :goto_2
    return v0
.end method
