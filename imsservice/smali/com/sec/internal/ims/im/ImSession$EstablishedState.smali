.class Lcom/sec/internal/ims/im/ImSession$EstablishedState;
.super Lcom/sec/internal/ims/util/State;
.source "ImSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/ImSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "EstablishedState"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/im/ImSession;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/im/ImSession;)V
    .locals 0

    .line 4492
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/ImSession$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p2, "x1"    # Lcom/sec/internal/ims/im/ImSession$1;

    .line 4492
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImSession$EstablishedState;-><init>(Lcom/sec/internal/ims/im/ImSession;)V

    return-void
.end method

.method private onExtendToGroupChat(Landroid/os/Message;)V
    .locals 35
    .param p1, "msg"    # Landroid/os/Message;

    .line 4873
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->getContributionId()Ljava/lang/String;

    move-result-object v2

    .line 4874
    .local v2, "oldContributionId":Ljava/lang/String;
    iget-object v3, v0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateContributionId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/ImSession;->setContributionId(Ljava/lang/String;)V

    .line 4876
    invoke-static {}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateUuid()Ljava/lang/String;

    move-result-object v15

    .line 4877
    .local v15, "sessionKey":Ljava/lang/String;
    iget-object v3, v0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    iget-object v4, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    const/16 v5, 0x3fc

    invoke-virtual {v3, v5, v4}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v28

    .line 4878
    .local v28, "cb":Landroid/os/Message;
    iget-object v3, v0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    const/16 v4, 0x414

    invoke-virtual {v3, v4, v15}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v29

    .line 4880
    .local v29, "synchronousCb":Landroid/os/Message;
    iget-object v3, v0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    const/16 v4, 0x40c

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(I)Landroid/os/Message;

    move-result-object v30

    .line 4883
    .local v30, "provisionalCb":Landroid/os/Message;
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    move-object v14, v3

    .line 4884
    .local v14, "recipients":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    iget-object v3, v0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImSession;->getParticipantsUri()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v14, v3}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 4885
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Ljava/util/List;

    invoke-interface {v14, v3}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 4887
    iget-object v3, v0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$17600(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/util/UriGenerator;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->RCS_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    invoke-virtual {v3, v4, v14}, Lcom/sec/internal/ims/util/UriGenerator;->getNetworkPreferredUri(Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v13

    .line 4891
    .local v13, "networkPrefRecipients":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6, v13}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 4893
    .local v6, "participantsList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    new-instance v31, Lcom/sec/internal/ims/im/event/StartImSessionParams;

    iget-object v3, v0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$8400(Lcom/sec/internal/ims/im/ImSession;)Ljava/lang/String;

    move-result-object v4

    iget-object v3, v0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 4894
    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$12900(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ChatData;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ChatData;->getSubject()Ljava/lang/String;

    move-result-object v5

    iget-object v3, v0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 4895
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImSession;->getContributionId()Ljava/lang/String;

    move-result-object v7

    iget-object v3, v0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImSession;->getUserAlias()Ljava/lang/String;

    move-result-object v9

    sget-object v10, Lcom/sec/internal/ims/im/event/StartImSessionParams$ServiceType;->NORMAL:Lcom/sec/internal/ims/im/event/StartImSessionParams$ServiceType;

    iget-object v3, v0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 4897
    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$17700(Lcom/sec/internal/ims/im/ImSession;)Ljava/lang/String;

    move-result-object v12

    iget-object v3, v0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 4898
    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$12900(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ChatData;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ChatData;->getConversationId()Ljava/lang/String;

    move-result-object v17

    iget-object v3, v0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 4899
    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$17800(Lcom/sec/internal/ims/im/ImSession;)Ljava/lang/String;

    move-result-object v18

    iget-object v3, v0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 4901
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImSession;->getPreferredLineUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v21

    iget-object v3, v0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$17900(Lcom/sec/internal/ims/im/ImSession;)Ljava/lang/String;

    move-result-object v23

    iget-object v3, v0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$18000(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/List;

    move-result-object v24

    iget-object v3, v0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 4902
    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$18100(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/List;

    move-result-object v25

    iget-object v3, v0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$12900(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ChatData;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ChatData;->getOwnIMSI()Ljava/lang/String;

    move-result-object v26

    iget-object v3, v0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 4903
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v3

    if-nez v3, :cond_0

    invoke-static {v14}, Lcom/sec/internal/ims/util/ChatbotUriUtil;->hasChatbotUri(Ljava/util/Collection;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    move/from16 v27, v3

    const/4 v11, 0x1

    const/16 v16, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v22, 0x0

    move-object/from16 v3, v31

    move-object v8, v2

    move-object/from16 v32, v13

    .end local v13    # "networkPrefRecipients":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    .local v32, "networkPrefRecipients":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    move-object/from16 v13, v28

    move-object/from16 v33, v14

    .end local v14    # "recipients":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    .local v33, "recipients":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    move-object/from16 v14, v30

    move-object/from16 v34, v15

    .end local v15    # "sessionKey":Ljava/lang/String;
    .local v34, "sessionKey":Ljava/lang/String;
    move-object/from16 v15, v29

    invoke-direct/range {v3 .. v27}, Lcom/sec/internal/ims/im/event/StartImSessionParams;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/im/event/StartImSessionParams$ServiceType;ZLjava/lang/String;Landroid/os/Message;Landroid/os/Message;Landroid/os/Message;Lcom/sec/internal/ims/im/event/SendMessageParams;Ljava/lang/String;Ljava/lang/String;ZZLcom/sec/ims/util/ImsUri;ZLjava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/lang/String;Z)V

    .line 4905
    .local v3, "params":Lcom/sec/internal/ims/im/event/StartImSessionParams;
    new-instance v4, Lcom/sec/internal/ims/im/event/ImSessionInfo;

    sget-object v8, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->INITIAL:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    sget-object v9, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    const/4 v10, 0x0

    iget-object v5, v0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 4906
    invoke-virtual {v5}, Lcom/sec/internal/ims/im/ImSession;->getContributionId()Ljava/lang/String;

    move-result-object v11

    iget-object v5, v0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 4907
    invoke-virtual {v5}, Lcom/sec/internal/ims/im/ImSession;->getConversationId()Ljava/lang/String;

    move-result-object v12

    iget-object v5, v0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v5}, Lcom/sec/internal/ims/im/ImSession;->access$17800(Lcom/sec/internal/ims/im/ImSession;)Ljava/lang/String;

    move-result-object v13

    iget-object v5, v0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v5}, Lcom/sec/internal/ims/im/ImSession;->access$17700(Lcom/sec/internal/ims/im/ImSession;)Ljava/lang/String;

    move-result-object v14

    move-object v7, v4

    invoke-direct/range {v7 .. v14}, Lcom/sec/internal/ims/im/event/ImSessionInfo;-><init>(Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;Lcom/sec/internal/ims/im/ImDirection;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 4908
    .local v4, "sessionInfo":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    sget-object v5, Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;->EXTENDING_1_1_TO_GROUP:Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    iput-object v5, v4, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mStartingReason:Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    .line 4909
    iget-object v5, v0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v5}, Lcom/sec/internal/ims/im/ImSession;->access$3900(Lcom/sec/internal/ims/im/ImSession;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v4, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mPrevExtendRawHandle:Ljava/lang/Object;

    .line 4911
    iget-object v5, v0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v5, v4}, Lcom/sec/internal/ims/im/ImSession;->access$18200(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/ImSessionInfo;)V

    .line 4913
    iget-object v5, v0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v5}, Lcom/sec/internal/ims/im/ImSession;->access$6200(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/IImServiceInterface;

    move-result-object v5

    invoke-interface {v5, v3}, Lcom/sec/internal/ims/im/IImServiceInterface;->extendToGroupChat(Lcom/sec/internal/ims/im/event/StartImSessionParams;)V

    .line 4914
    return-void
.end method


# virtual methods
.method public enter()V
    .locals 5

    .line 4495
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " enter. "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/im/ImSession;->access$14800(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 4496
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sec/internal/ims/im/ImSession;->access$14902(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    .line 4497
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lcom/sec/internal/ims/im/ImSession;->access$15002(Lcom/sec/internal/ims/im/ImSession;Z)Z

    .line 4498
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v0}, Lcom/sec/internal/ims/im/ImSession;->access$12900(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ChatData;

    move-result-object v0

    sget-object v3, Lcom/sec/internal/ims/im/ChatData$State;->ACTIVE:Lcom/sec/internal/ims/im/ChatData$State;

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/im/ChatData;->updateState(Lcom/sec/internal/ims/im/ChatData$State;)V

    .line 4499
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v0

    if-nez v0, :cond_0

    .line 4500
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v3, Lcom/sec/internal/ims/im/ImParticipant$Status;->ACCEPTED:Lcom/sec/internal/ims/im/ImParticipant$Status;

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/im/ImSession;->updateParticipantsStatus(Lcom/sec/internal/ims/im/ImParticipant$Status;)V

    .line 4502
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v0}, Lcom/sec/internal/ims/im/ImSession;->access$12900(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ChatData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ChatData;->getDirection()Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v0

    sget-object v3, Lcom/sec/internal/ims/im/ImDirection;->INCOMING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne v0, v3, :cond_1

    .line 4503
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v0}, Lcom/sec/internal/ims/im/ImSession;->access$3400(Lcom/sec/internal/ims/im/ImSession;)I

    move-result v3

    invoke-static {v0, v3}, Lcom/sec/internal/ims/im/ImSession;->access$3500(Lcom/sec/internal/ims/im/ImSession;I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImSession;->getParticipantsUri()Ljava/util/Set;

    move-result-object v3

    const/4 v4, 0x1

    invoke-interface {v0, v3, v4, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->forceRefreshCapability(Ljava/util/Set;ZLcom/sec/internal/ims/im/ImError;)V

    .line 4507
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v0}, Lcom/sec/internal/ims/im/ImSession;->access$12900(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ChatData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ChatData;->isIconUpdatedRequiredOnSessionEstablished()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 4508
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v0}, Lcom/sec/internal/ims/im/ImSession;->access$15100(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/EnumSet;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/SupportedFeature;->GROUP_SESSION_MANAGEMENT:Lcom/sec/internal/ims/im/SupportedFeature;

    invoke-virtual {v0, v1}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 4509
    invoke-static {v0}, Lcom/sec/internal/ims/im/ImSession;->access$12900(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ChatData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ChatData;->getIconPath()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 4510
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v0}, Lcom/sec/internal/ims/im/ImSession;->access$12900(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ChatData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ChatData;->getIconPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImSession;->onChangeGroupChatIcon(Ljava/lang/String;)V

    .line 4516
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v0}, Lcom/sec/internal/ims/im/ImSession;->access$10000(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/MessageBase;

    .line 4517
    .local v1, "m":Lcom/sec/internal/ims/im/MessageBase;
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v3, v1}, Lcom/sec/internal/ims/im/ImSession;->access$15200(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/MessageBase;)V

    .line 4518
    .end local v1    # "m":Lcom/sec/internal/ims/im/MessageBase;
    goto :goto_0

    .line 4519
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v0}, Lcom/sec/internal/ims/im/ImSession;->access$10000(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 4521
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v0, v2}, Lcom/sec/internal/ims/im/ImSession;->access$4702(Lcom/sec/internal/ims/im/ImSession;Z)Z

    .line 4522
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v0}, Lcom/sec/internal/ims/im/ImSession;->access$15300(Lcom/sec/internal/ims/im/ImSession;)V

    .line 4523
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v0}, Lcom/sec/internal/ims/im/ImSession;->access$6700(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ImSessionListener;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v2, Lcom/sec/internal/ims/im/ImSession$SessionState;->ESTABLISHED:Lcom/sec/internal/ims/im/ImSession$SessionState;

    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/im/ImSessionListener;->onChatStatusUpdate(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/ImSession$SessionState;)V

    .line 4524
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v0}, Lcom/sec/internal/ims/im/ImSession;->access$6700(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ImSessionListener;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/im/ImSessionListener;->onChatEstablished(Lcom/sec/internal/ims/im/ImSession;)V

    .line 4525
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 12
    .param p1, "msg"    # Landroid/os/Message;

    .line 4530
    const/4 v0, 0x1

    .line 4531
    .local v0, "retVal":Z
    iget v1, p1, Landroid/os/Message;->what:I

    const/16 v2, 0x406

    if-eq v1, v2, :cond_0

    .line 4532
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1}, Lcom/sec/internal/ims/im/ImSession;->access$15300(Lcom/sec/internal/ims/im/ImSession;)V

    .line 4534
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "EstablishedState, processMessage: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p1, Landroid/os/Message;->what:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " ChatId: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v4}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/sec/internal/ims/im/ImSession;->access$15400(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 4535
    iget v1, p1, Landroid/os/Message;->what:I

    const/16 v3, 0x3ea

    if-eq v1, v3, :cond_24

    const/16 v3, 0x3eb

    if-eq v1, v3, :cond_22

    const/16 v3, 0x3f0

    const/4 v4, 0x0

    const/4 v5, 0x0

    if-eq v1, v3, :cond_1e

    const/16 v3, 0x3f1

    if-eq v1, v3, :cond_1d

    const/16 v3, 0x3f4

    const/4 v6, 0x1

    if-eq v1, v3, :cond_19

    const/16 v3, 0x3f5

    const-wide/16 v7, 0x3e8

    const/16 v4, 0x405

    if-eq v1, v3, :cond_15

    const/16 v2, 0x3ff

    if-eq v1, v2, :cond_14

    const/16 v2, 0x403

    if-eq v1, v2, :cond_13

    const/16 v2, 0x40b

    if-eq v1, v2, :cond_10

    const/16 v2, 0x40d

    if-eq v1, v2, :cond_e

    const/16 v2, 0x415

    if-eq v1, v2, :cond_d

    const/16 v2, 0x426

    if-eq v1, v2, :cond_c

    const/16 v2, 0x427

    if-eq v1, v2, :cond_a

    packed-switch v1, :pswitch_data_0

    packed-switch v1, :pswitch_data_1

    packed-switch v1, :pswitch_data_2

    packed-switch v1, :pswitch_data_3

    .line 4865
    const/4 v0, 0x0

    goto/16 :goto_2

    .line 4747
    :pswitch_0
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    .line 4748
    .local v1, "arResult":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v2, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/im/ImError;

    .line 4749
    .local v2, "ImResult":Lcom/sec/internal/ims/im/ImError;
    iget-object v3, v1, Lcom/sec/internal/ims/util/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    .line 4751
    .local v3, "alias":Ljava/lang/String;
    sget-object v4, Lcom/sec/internal/ims/im/ImError;->SUCCESS:Lcom/sec/internal/ims/im/ImError;

    if-ne v2, v4, :cond_1

    .line 4752
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v4, v3}, Lcom/sec/internal/ims/im/ImSession;->onChangeGroupAliasSucceeded(Ljava/lang/String;)V

    goto/16 :goto_2

    .line 4754
    :cond_1
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v5, Lcom/sec/internal/ims/im/ImErrorReason;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImErrorReason;

    invoke-virtual {v4, v3, v5}, Lcom/sec/internal/ims/im/ImSession;->onChangeGroupAliasFailed(Ljava/lang/String;Lcom/sec/internal/ims/im/ImErrorReason;)V

    .line 4756
    goto/16 :goto_2

    .line 4739
    .end local v1    # "arResult":Lcom/sec/internal/ims/util/AsyncResult;
    .end local v2    # "ImResult":Lcom/sec/internal/ims/im/ImError;
    .end local v3    # "alias":Ljava/lang/String;
    :pswitch_1
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    const/16 v2, 0x41d

    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 4740
    .local v1, "cb":Landroid/os/Message;
    new-instance v2, Lcom/sec/internal/ims/im/event/ChangeGroupAliasParams;

    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$3900(Lcom/sec/internal/ims/im/ImSession;)Ljava/lang/Object;

    move-result-object v3

    iget-object v4, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    invoke-direct {v2, v3, v4, v1}, Lcom/sec/internal/ims/im/event/ChangeGroupAliasParams;-><init>(Ljava/lang/Object;Ljava/lang/String;Landroid/os/Message;)V

    .line 4742
    .local v2, "params":Lcom/sec/internal/ims/im/event/ChangeGroupAliasParams;
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$6200(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/IImServiceInterface;

    move-result-object v3

    invoke-interface {v3, v2}, Lcom/sec/internal/ims/im/IImServiceInterface;->changeGroupAlias(Lcom/sec/internal/ims/im/event/ChangeGroupAliasParams;)V

    .line 4743
    goto/16 :goto_2

    .line 4708
    .end local v1    # "cb":Landroid/os/Message;
    .end local v2    # "params":Lcom/sec/internal/ims/im/event/ChangeGroupAliasParams;
    :pswitch_2
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    .line 4709
    .local v1, "arResult":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v2, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/im/ImError;

    .line 4710
    .local v2, "ImResult":Lcom/sec/internal/ims/im/ImError;
    iget-object v3, v1, Lcom/sec/internal/ims/util/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    .line 4712
    .local v3, "subject":Ljava/lang/String;
    sget-object v4, Lcom/sec/internal/ims/im/ImError;->SUCCESS:Lcom/sec/internal/ims/im/ImError;

    if-ne v2, v4, :cond_2

    .line 4713
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v4, v3}, Lcom/sec/internal/ims/im/ImSession;->onChangeGroupChatSubjectSucceeded(Ljava/lang/String;)V

    goto/16 :goto_2

    .line 4715
    :cond_2
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v5, Lcom/sec/internal/ims/im/ImErrorReason;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImErrorReason;

    invoke-virtual {v4, v3, v5}, Lcom/sec/internal/ims/im/ImSession;->onChangeGroupChatSubjectFailed(Ljava/lang/String;Lcom/sec/internal/ims/im/ImErrorReason;)V

    .line 4717
    goto/16 :goto_2

    .line 4699
    .end local v1    # "arResult":Lcom/sec/internal/ims/util/AsyncResult;
    .end local v2    # "ImResult":Lcom/sec/internal/ims/im/ImError;
    .end local v3    # "subject":Ljava/lang/String;
    :pswitch_3
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    const/16 v2, 0x41b

    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 4700
    .local v1, "cb":Landroid/os/Message;
    new-instance v2, Lcom/sec/internal/ims/im/event/ChangeGroupChatSubjectParams;

    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 4701
    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$3900(Lcom/sec/internal/ims/im/ImSession;)Ljava/lang/Object;

    move-result-object v3

    iget-object v4, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    invoke-direct {v2, v3, v4, v1}, Lcom/sec/internal/ims/im/event/ChangeGroupChatSubjectParams;-><init>(Ljava/lang/Object;Ljava/lang/String;Landroid/os/Message;)V

    .line 4703
    .local v2, "params":Lcom/sec/internal/ims/im/event/ChangeGroupChatSubjectParams;
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$6200(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/IImServiceInterface;

    move-result-object v3

    invoke-interface {v3, v2}, Lcom/sec/internal/ims/im/IImServiceInterface;->changeGroupChatSubject(Lcom/sec/internal/ims/im/event/ChangeGroupChatSubjectParams;)V

    .line 4704
    goto/16 :goto_2

    .line 4684
    .end local v1    # "cb":Landroid/os/Message;
    .end local v2    # "params":Lcom/sec/internal/ims/im/event/ChangeGroupChatSubjectParams;
    :pswitch_4
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    .line 4685
    .local v1, "arChangeLeader":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v2, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/im/ImError;

    .line 4686
    .local v2, "resultChangeLeader":Lcom/sec/internal/ims/im/ImError;
    iget-object v3, v1, Lcom/sec/internal/ims/util/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v3, Ljava/util/List;

    .line 4688
    .local v3, "leader":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v4, p1}, Lcom/sec/internal/ims/im/ImSession;->access$16600(Lcom/sec/internal/ims/im/ImSession;Landroid/os/Message;)V

    .line 4690
    sget-object v4, Lcom/sec/internal/ims/im/ImError;->SUCCESS:Lcom/sec/internal/ims/im/ImError;

    if-ne v2, v4, :cond_3

    .line 4691
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v4, v3}, Lcom/sec/internal/ims/im/ImSession;->onChangeGroupChatLeaderSucceeded(Ljava/util/List;)V

    goto/16 :goto_2

    .line 4693
    :cond_3
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v5, Lcom/sec/internal/ims/im/ImErrorReason;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImErrorReason;

    invoke-virtual {v4, v3, v5}, Lcom/sec/internal/ims/im/ImSession;->onChangeGroupChatLeaderFailed(Ljava/util/List;Lcom/sec/internal/ims/im/ImErrorReason;)V

    .line 4695
    goto/16 :goto_2

    .line 4675
    .end local v1    # "arChangeLeader":Lcom/sec/internal/ims/util/AsyncResult;
    .end local v2    # "resultChangeLeader":Lcom/sec/internal/ims/im/ImError;
    .end local v3    # "leader":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    :pswitch_5
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    const/16 v2, 0x413

    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 4676
    .local v1, "cb":Landroid/os/Message;
    new-instance v2, Lcom/sec/internal/ims/im/event/ChangeGroupChatLeaderParams;

    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 4677
    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$3900(Lcom/sec/internal/ims/im/ImSession;)Ljava/lang/Object;

    move-result-object v3

    iget-object v4, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v4, Ljava/util/List;

    invoke-direct {v2, v3, v4, v1}, Lcom/sec/internal/ims/im/event/ChangeGroupChatLeaderParams;-><init>(Ljava/lang/Object;Ljava/util/List;Landroid/os/Message;)V

    .line 4678
    .local v2, "params":Lcom/sec/internal/ims/im/event/ChangeGroupChatLeaderParams;
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v3, v1}, Lcom/sec/internal/ims/im/ImSession;->access$16500(Lcom/sec/internal/ims/im/ImSession;Landroid/os/Message;)V

    .line 4679
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$6200(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/IImServiceInterface;

    move-result-object v3

    invoke-interface {v3, v2}, Lcom/sec/internal/ims/im/IImServiceInterface;->changeGroupChatLeader(Lcom/sec/internal/ims/im/event/ChangeGroupChatLeaderParams;)V

    .line 4680
    goto/16 :goto_2

    .line 4659
    .end local v1    # "cb":Landroid/os/Message;
    .end local v2    # "params":Lcom/sec/internal/ims/im/event/ChangeGroupChatLeaderParams;
    :pswitch_6
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    .line 4660
    .local v1, "arRemove":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v2, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/im/ImError;

    .line 4661
    .local v2, "resultRemove":Lcom/sec/internal/ims/im/ImError;
    iget-object v3, v1, Lcom/sec/internal/ims/util/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v3, Ljava/util/List;

    .line 4663
    .local v3, "participantRemove":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    sget-object v4, Lcom/sec/internal/ims/im/ImError;->SUCCESS:Lcom/sec/internal/ims/im/ImError;

    if-ne v2, v4, :cond_4

    .line 4664
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v4, v3}, Lcom/sec/internal/ims/im/ImSession;->onRemoveParticipantsSucceeded(Ljava/util/List;)V

    goto/16 :goto_2

    .line 4665
    :cond_4
    sget-object v4, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_SERVICE_NOT_AUTHORISED:Lcom/sec/internal/ims/im/ImError;

    if-ne v2, v4, :cond_5

    .line 4666
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v5, Lcom/sec/internal/ims/im/ImErrorReason;->FORBIDDEN_SERVICE_NOT_AUTHORIZED:Lcom/sec/internal/ims/im/ImErrorReason;

    invoke-virtual {v4, v3, v5}, Lcom/sec/internal/ims/im/ImSession;->onRemoveParticipantsFailed(Ljava/util/List;Lcom/sec/internal/ims/im/ImErrorReason;)V

    goto/16 :goto_2

    .line 4669
    :cond_5
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v5, Lcom/sec/internal/ims/im/ImErrorReason;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImErrorReason;

    invoke-virtual {v4, v3, v5}, Lcom/sec/internal/ims/im/ImSession;->onRemoveParticipantsFailed(Ljava/util/List;Lcom/sec/internal/ims/im/ImErrorReason;)V

    .line 4671
    goto/16 :goto_2

    .line 4654
    .end local v1    # "arRemove":Lcom/sec/internal/ims/util/AsyncResult;
    .end local v2    # "resultRemove":Lcom/sec/internal/ims/im/ImError;
    .end local v3    # "participantRemove":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    :pswitch_7
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/im/ImSession;->onRemoveParticipants(Landroid/os/Message;)V

    .line 4655
    goto/16 :goto_2

    .line 4622
    :pswitch_8
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1}, Lcom/sec/internal/ims/im/ImSession;->access$16400(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/util/ImsUri;

    .line 4623
    .local v2, "uri":Lcom/sec/ims/util/ImsUri;
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$6700(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ImSessionListener;

    move-result-object v3

    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    const/4 v6, 0x0

    const/4 v7, 0x0

    .line 4624
    invoke-static {v4}, Lcom/sec/internal/ims/im/ImSession;->access$15500(Lcom/sec/internal/ims/im/ImSession;)I

    move-result v8

    .line 4623
    move-object v5, v2

    invoke-interface/range {v3 .. v8}, Lcom/sec/internal/ims/im/ImSessionListener;->onComposingReceived(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;ZI)V

    .line 4625
    .end local v2    # "uri":Lcom/sec/ims/util/ImsUri;
    goto :goto_0

    .line 4626
    :cond_6
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1}, Lcom/sec/internal/ims/im/ImSession;->access$16400(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->clear()V

    .line 4627
    goto/16 :goto_2

    .line 4594
    :pswitch_9
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1}, Lcom/sec/internal/ims/im/ImSession;->access$4700(Lcom/sec/internal/ims/im/ImSession;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 4595
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    const-string v2, "EVENT_SEND_ISCOMPOSING_TIMEOUT, sending mIsComposing=false"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/ImSession;->access$16100(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 4596
    new-instance v1, Lcom/sec/internal/ims/im/event/ImSendComposingParams;

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImSession;->access$3900(Lcom/sec/internal/ims/im/ImSession;)Ljava/lang/Object;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 4597
    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$15500(Lcom/sec/internal/ims/im/ImSession;)I

    move-result v3

    iget-object v6, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v6}, Lcom/sec/internal/ims/im/ImSession;->getUserAlias()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v1, v2, v5, v3, v6}, Lcom/sec/internal/ims/im/event/ImSendComposingParams;-><init>(Ljava/lang/Object;ZILjava/lang/String;)V

    .line 4598
    .local v1, "params":Lcom/sec/internal/ims/im/event/ImSendComposingParams;
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImSession;->access$6200(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/IImServiceInterface;

    move-result-object v2

    invoke-interface {v2, v1}, Lcom/sec/internal/ims/im/IImServiceInterface;->sendComposingNotification(Lcom/sec/internal/ims/im/event/ImSendComposingParams;)V

    .line 4599
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2, v5}, Lcom/sec/internal/ims/im/ImSession;->access$4702(Lcom/sec/internal/ims/im/ImSession;Z)Z

    .line 4601
    .end local v1    # "params":Lcom/sec/internal/ims/im/event/ImSendComposingParams;
    :cond_7
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1, v4}, Lcom/sec/internal/ims/im/ImSession;->access$16200(Lcom/sec/internal/ims/im/ImSession;I)V

    .line 4602
    goto/16 :goto_2

    .line 4606
    :pswitch_a
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1}, Lcom/sec/internal/ims/im/ImSession;->access$4700(Lcom/sec/internal/ims/im/ImSession;)Z

    move-result v1

    if-eqz v1, :cond_25

    .line 4607
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    const-string v2, "EVENT_SEND_ISCOMPOSING_REFRESH, sending mIsComposing=true"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/ImSession;->access$16300(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 4608
    new-instance v1, Lcom/sec/internal/ims/im/event/ImSendComposingParams;

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImSession;->access$3900(Lcom/sec/internal/ims/im/ImSession;)Ljava/lang/Object;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 4609
    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$15500(Lcom/sec/internal/ims/im/ImSession;)I

    move-result v3

    iget-object v5, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v5}, Lcom/sec/internal/ims/im/ImSession;->getUserAlias()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v1, v2, v6, v3, v5}, Lcom/sec/internal/ims/im/event/ImSendComposingParams;-><init>(Ljava/lang/Object;ZILjava/lang/String;)V

    .line 4610
    .restart local v1    # "params":Lcom/sec/internal/ims/im/event/ImSendComposingParams;
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImSession;->access$6200(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/IImServiceInterface;

    move-result-object v2

    invoke-interface {v2, v1}, Lcom/sec/internal/ims/im/IImServiceInterface;->sendComposingNotification(Lcom/sec/internal/ims/im/event/ImSendComposingParams;)V

    .line 4611
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v2, v4, v3}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v3

    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 4612
    invoke-static {v4}, Lcom/sec/internal/ims/im/ImSession;->access$15500(Lcom/sec/internal/ims/im/ImSession;)I

    move-result v4

    int-to-long v4, v4

    mul-long/2addr v4, v7

    .line 4611
    invoke-virtual {v2, v3, v4, v5}, Lcom/sec/internal/ims/im/ImSession;->sendMessageDelayed(Landroid/os/Message;J)V

    .line 4613
    .end local v1    # "params":Lcom/sec/internal/ims/im/event/ImSendComposingParams;
    goto/16 :goto_2

    .line 4846
    :pswitch_b
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->onExtendToGroupChat(Landroid/os/Message;)V

    .line 4847
    goto/16 :goto_2

    .line 4639
    :pswitch_c
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    .line 4640
    .local v1, "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v2, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/im/ImError;

    .line 4641
    .local v2, "result":Lcom/sec/internal/ims/im/ImError;
    iget-object v3, v1, Lcom/sec/internal/ims/util/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v3, Ljava/util/List;

    .line 4643
    .local v3, "participants":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    sget-object v4, Lcom/sec/internal/ims/im/ImError;->SUCCESS:Lcom/sec/internal/ims/im/ImError;

    if-ne v2, v4, :cond_8

    .line 4644
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v4, v3}, Lcom/sec/internal/ims/im/ImSession;->onAddParticipantsSucceeded(Ljava/util/List;)V

    goto/16 :goto_2

    .line 4645
    :cond_8
    sget-object v4, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_SERVICE_NOT_AUTHORISED:Lcom/sec/internal/ims/im/ImError;

    if-ne v2, v4, :cond_9

    .line 4646
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v5, Lcom/sec/internal/ims/im/ImErrorReason;->FORBIDDEN_SERVICE_NOT_AUTHORIZED:Lcom/sec/internal/ims/im/ImErrorReason;

    invoke-virtual {v4, v3, v5}, Lcom/sec/internal/ims/im/ImSession;->onAddParticipantsFailed(Ljava/util/List;Lcom/sec/internal/ims/im/ImErrorReason;)V

    goto/16 :goto_2

    .line 4649
    :cond_9
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v5, Lcom/sec/internal/ims/im/ImErrorReason;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImErrorReason;

    invoke-virtual {v4, v3, v5}, Lcom/sec/internal/ims/im/ImSession;->onAddParticipantsFailed(Ljava/util/List;Lcom/sec/internal/ims/im/ImErrorReason;)V

    .line 4651
    goto/16 :goto_2

    .line 4634
    .end local v1    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    .end local v2    # "result":Lcom/sec/internal/ims/im/ImError;
    .end local v3    # "participants":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    :pswitch_d
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/im/ImSession;->onAddParticipants(Landroid/os/Message;)V

    .line 4635
    goto/16 :goto_2

    .line 4630
    :pswitch_e
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/ImSession;->access$6800(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;)V

    .line 4631
    goto/16 :goto_2

    .line 4842
    :pswitch_f
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1, p1}, Lcom/sec/internal/ims/im/ImSession;->access$13200(Lcom/sec/internal/ims/im/ImSession;Landroid/os/Message;)V

    .line 4843
    goto/16 :goto_2

    .line 4726
    :cond_a
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    .line 4727
    .local v1, "arResult":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v2, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/im/ImError;

    .line 4728
    .local v2, "ImResult":Lcom/sec/internal/ims/im/ImError;
    iget-object v3, v1, Lcom/sec/internal/ims/util/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    .line 4730
    .local v3, "icon_path":Ljava/lang/String;
    sget-object v4, Lcom/sec/internal/ims/im/ImError;->SUCCESS:Lcom/sec/internal/ims/im/ImError;

    if-ne v2, v4, :cond_b

    .line 4731
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v4, v3}, Lcom/sec/internal/ims/im/ImSession;->onChangeGroupChatIconSuccess(Ljava/lang/String;)V

    goto/16 :goto_2

    .line 4733
    :cond_b
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v5, Lcom/sec/internal/ims/im/ImErrorReason;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImErrorReason;

    invoke-virtual {v4, v3, v5}, Lcom/sec/internal/ims/im/ImSession;->onChangeGroupChatIconFailed(Ljava/lang/String;Lcom/sec/internal/ims/im/ImErrorReason;)V

    .line 4735
    goto/16 :goto_2

    .line 4721
    .end local v1    # "arResult":Lcom/sec/internal/ims/util/AsyncResult;
    .end local v2    # "ImResult":Lcom/sec/internal/ims/im/ImError;
    .end local v3    # "icon_path":Ljava/lang/String;
    :cond_c
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/im/ImSession;->onChangeGroupChatIcon(Ljava/lang/String;)V

    .line 4722
    goto/16 :goto_2

    .line 4795
    :cond_d
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    const-string v2, "in EVENT_SESSION_TIMEOUT_WITHOUT_ACTIVITY event. closed session"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/ImSession;->access$16900(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 4796
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1, v6}, Lcom/sec/internal/ims/im/ImSession;->access$17002(Lcom/sec/internal/ims/im/ImSession;Z)Z

    .line 4797
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImSession;->closeSession()V

    .line 4798
    goto/16 :goto_2

    .line 4782
    :cond_e
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/im/FtMessage;

    .line 4787
    .local v1, "ftMsg":Lcom/sec/internal/ims/im/FtMessage;
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v2

    if-eqz v2, :cond_f

    instance-of v2, v1, Lcom/sec/internal/ims/im/FtMsrpMessage;

    if-eqz v2, :cond_f

    .line 4788
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtMessage;->isConferenceUriChanged()Z

    move-result v2

    if-eqz v2, :cond_f

    .line 4789
    move-object v2, v1

    check-cast v2, Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImSession;->getSessionUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/im/FtMsrpMessage;->setConferenceUri(Lcom/sec/ims/util/ImsUri;)V

    .line 4791
    :cond_f
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtMessage;->sendFile()V

    .line 4792
    goto/16 :goto_2

    .line 4850
    .end local v1    # "ftMsg":Lcom/sec/internal/ims/im/FtMessage;
    :cond_10
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/ImSession;->access$5900(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/ImSessionInfo;

    move-result-object v1

    .line 4851
    .local v1, "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    if-eqz v1, :cond_12

    .line 4852
    iget-object v2, v1, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mState:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    sget-object v3, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->ESTABLISHED:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    if-eq v2, v3, :cond_11

    .line 4853
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    const-string v3, "Stack response expires, close session and fallback"

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/ImSession;->access$17300(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 4854
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    iget-object v3, v1, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mRawHandle:Ljava/lang/Object;

    sget-object v4, Lcom/sec/internal/ims/im/ImSessionStopReason;->NO_RESPONSE:Lcom/sec/internal/ims/im/ImSessionStopReason;

    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/im/ImSession;->access$13900(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/Object;Lcom/sec/internal/ims/im/ImSessionStopReason;)V

    goto/16 :goto_2

    .line 4856
    :cond_11
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "EVENT_SESSION_ESTABLISHMENT_TIMEOUT : established "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/ImSession;->access$17400(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    goto/16 :goto_2

    .line 4859
    :cond_12
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "EVENT_SESSION_ESTABLISHMENT_TIMEOUT : unknown rawHandle="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/ImSession;->access$17500(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 4861
    goto/16 :goto_2

    .line 4760
    .end local v1    # "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    :cond_13
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent;

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/ImSession;->access$7700(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent;)V

    .line 4761
    goto/16 :goto_2

    .line 4547
    :cond_14
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1}, Lcom/sec/internal/ims/im/ImSession;->access$4100(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/ArrayDeque;

    move-result-object v1

    monitor-enter v1

    .line 4548
    :try_start_0
    new-instance v2, Ljava/util/ArrayList;

    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$4100(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/ArrayDeque;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 4549
    .local v2, "l":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/MessageBase;>;"
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$4100(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/ArrayDeque;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/ArrayDeque;->clear()V

    .line 4550
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 4551
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/ImSession;->access$4300(Lcom/sec/internal/ims/im/ImSession;Ljava/util/List;)V

    .line 4552
    goto/16 :goto_2

    .line 4550
    .end local v2    # "l":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/MessageBase;>;"
    :catchall_0
    move-exception v2

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v2

    .line 4555
    :cond_15
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    .line 4556
    .local v1, "isComposing":Z
    new-instance v3, Lcom/sec/internal/ims/im/event/ImSendComposingParams;

    iget-object v9, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 4557
    invoke-static {v9}, Lcom/sec/internal/ims/im/ImSession;->access$3900(Lcom/sec/internal/ims/im/ImSession;)Ljava/lang/Object;

    move-result-object v9

    iget-object v10, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 4558
    invoke-static {v10}, Lcom/sec/internal/ims/im/ImSession;->access$15500(Lcom/sec/internal/ims/im/ImSession;)I

    move-result v10

    iget-object v11, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v11}, Lcom/sec/internal/ims/im/ImSession;->getUserAlias()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v3, v9, v1, v10, v11}, Lcom/sec/internal/ims/im/event/ImSendComposingParams;-><init>(Ljava/lang/Object;ZILjava/lang/String;)V

    .line 4559
    .local v3, "composingParams":Lcom/sec/internal/ims/im/event/ImSendComposingParams;
    if-eqz v1, :cond_17

    .line 4565
    iget-object v5, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v5}, Lcom/sec/internal/ims/im/ImSession;->access$4700(Lcom/sec/internal/ims/im/ImSession;)Z

    move-result v5

    if-nez v5, :cond_16

    .line 4566
    iget-object v5, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    const-string v9, "EVENT_SEND_ISCOMPOSING_NOTIFICATION, sending isComposing=true"

    invoke-static {v5, v9}, Lcom/sec/internal/ims/im/ImSession;->access$15600(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 4567
    iget-object v5, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v5}, Lcom/sec/internal/ims/im/ImSession;->access$6200(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/IImServiceInterface;

    move-result-object v5

    invoke-interface {v5, v3}, Lcom/sec/internal/ims/im/IImServiceInterface;->sendComposingNotification(Lcom/sec/internal/ims/im/event/ImSendComposingParams;)V

    .line 4568
    iget-object v5, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v5, v6}, Lcom/sec/internal/ims/im/ImSession;->access$4702(Lcom/sec/internal/ims/im/ImSession;Z)Z

    .line 4569
    iget-object v5, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    iget-object v6, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 4570
    invoke-virtual {v5, v4, v6}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v4

    iget-object v6, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 4571
    invoke-static {v6}, Lcom/sec/internal/ims/im/ImSession;->access$15500(Lcom/sec/internal/ims/im/ImSession;)I

    move-result v6

    int-to-long v9, v6

    mul-long/2addr v9, v7

    .line 4569
    invoke-virtual {v5, v4, v9, v10}, Lcom/sec/internal/ims/im/ImSession;->sendMessageDelayed(Landroid/os/Message;J)V

    .line 4573
    :cond_16
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v4, v2}, Lcom/sec/internal/ims/im/ImSession;->access$15700(Lcom/sec/internal/ims/im/ImSession;I)V

    .line 4579
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 4580
    invoke-static {v4}, Lcom/sec/internal/ims/im/ImSession;->access$3400(Lcom/sec/internal/ims/im/ImSession;)I

    move-result v5

    invoke-static {v4, v5}, Lcom/sec/internal/ims/im/ImSession;->access$3500(Lcom/sec/internal/ims/im/ImSession;I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v5

    const-string v6, "compsing_noti_idle_interval"

    invoke-interface {v5, v6}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->intSetting(Ljava/lang/String;)I

    move-result v5

    int-to-long v5, v5

    mul-long/2addr v5, v7

    .line 4579
    invoke-virtual {v4, v2, v5, v6}, Lcom/sec/internal/ims/im/ImSession;->sendMessageDelayed(IJ)V

    goto/16 :goto_2

    .line 4582
    :cond_17
    iget-object v6, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v6}, Lcom/sec/internal/ims/im/ImSession;->access$4700(Lcom/sec/internal/ims/im/ImSession;)Z

    move-result v6

    if-eqz v6, :cond_18

    .line 4583
    iget-object v6, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    const-string v7, "EVENT_SEND_ISCOMPOSING_NOTIFICATION, sending isComposing=false"

    invoke-static {v6, v7}, Lcom/sec/internal/ims/im/ImSession;->access$15800(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 4584
    iget-object v6, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v6}, Lcom/sec/internal/ims/im/ImSession;->access$6200(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/IImServiceInterface;

    move-result-object v6

    invoke-interface {v6, v3}, Lcom/sec/internal/ims/im/IImServiceInterface;->sendComposingNotification(Lcom/sec/internal/ims/im/event/ImSendComposingParams;)V

    .line 4585
    iget-object v6, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v6, v5}, Lcom/sec/internal/ims/im/ImSession;->access$4702(Lcom/sec/internal/ims/im/ImSession;Z)Z

    .line 4587
    :cond_18
    iget-object v5, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v5, v4}, Lcom/sec/internal/ims/im/ImSession;->access$15900(Lcom/sec/internal/ims/im/ImSession;I)V

    .line 4588
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v4, v2}, Lcom/sec/internal/ims/im/ImSession;->access$16000(Lcom/sec/internal/ims/im/ImSession;I)V

    .line 4590
    goto/16 :goto_2

    .line 4764
    .end local v1    # "isComposing":Z
    .end local v3    # "composingParams":Lcom/sec/internal/ims/im/event/ImSendComposingParams;
    :cond_19
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/im/FtMessage;

    .line 4765
    .local v1, "ftMsg":Lcom/sec/internal/ims/im/FtMessage;
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v2

    if-eqz v2, :cond_1b

    instance-of v2, v1, Lcom/sec/internal/ims/im/FtMsrpMessage;

    if-eqz v2, :cond_1b

    .line 4766
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/im/ImSession;->isBroadcastMsg(Lcom/sec/internal/ims/im/MessageBase;)Z

    move-result v2

    if-eqz v2, :cond_1a

    .line 4767
    move-object v2, v1

    check-cast v2, Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v2, v4}, Lcom/sec/internal/ims/im/FtMsrpMessage;->setConferenceUri(Lcom/sec/ims/util/ImsUri;)V

    .line 4768
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    const-string/jumbo v3, "setConferenceUri null"

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/ImSession;->access$16700(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    goto :goto_1

    .line 4770
    :cond_1a
    move-object v2, v1

    check-cast v2, Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImSession;->getSessionUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/im/FtMsrpMessage;->setConferenceUri(Lcom/sec/ims/util/ImsUri;)V

    .line 4771
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    const-string/jumbo v3, "setConferenceUri"

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/ImSession;->access$16800(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 4774
    :cond_1b
    :goto_1
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtMessage;->isResuming()Z

    move-result v2

    if-eqz v2, :cond_1c

    .line 4775
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtMessage;->sendFile()V

    goto/16 :goto_2

    .line 4777
    :cond_1c
    invoke-virtual {v1, v6}, Lcom/sec/internal/ims/im/FtMessage;->attachFile(Z)V

    .line 4779
    goto/16 :goto_2

    .line 4838
    .end local v1    # "ftMsg":Lcom/sec/internal/ims/im/FtMessage;
    :cond_1d
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1, p1}, Lcom/sec/internal/ims/im/ImSession;->access$13300(Lcom/sec/internal/ims/im/ImSession;Landroid/os/Message;)V

    .line 4839
    goto/16 :goto_2

    .line 4801
    :cond_1e
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;

    .line 4802
    .local v1, "event":Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "race condition : mRawHandle="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mRawHandle:Ljava/lang/Object;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/ImSession;->access$17100(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 4803
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " race : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mRawHandle:Ljava/lang/Object;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const v3, 0x40000100    # 2.000061f

    invoke-static {v3, v2}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 4804
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImSession;->access$6600(Lcom/sec/internal/ims/im/ImSession;)Z

    move-result v2

    if-eqz v2, :cond_1f

    .line 4805
    const-string v2, "Explicit departure"

    invoke-static {v3, v2}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 4806
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImSession;->access$6200(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/IImServiceInterface;

    move-result-object v2

    new-instance v3, Lcom/sec/internal/ims/im/event/RejectImSessionParams;

    iget-object v5, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v5}, Lcom/sec/internal/ims/im/ImSession;->access$8400(Lcom/sec/internal/ims/im/ImSession;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, v1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mRawHandle:Ljava/lang/Object;

    sget-object v7, Lcom/sec/internal/ims/im/ImSessionRejectReason;->VOLUNTARILY:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    invoke-direct {v3, v5, v6, v7, v4}, Lcom/sec/internal/ims/im/event/RejectImSessionParams;-><init>(Ljava/lang/String;Ljava/lang/Object;Lcom/sec/internal/ims/im/ImSessionRejectReason;Landroid/os/Message;)V

    invoke-interface {v2, v3}, Lcom/sec/internal/ims/im/IImServiceInterface;->rejectImSession(Lcom/sec/internal/ims/im/event/RejectImSessionParams;)V

    .line 4808
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v3, Lcom/sec/internal/ims/im/ImSessionStopReason;->VOLUNTARILY:Lcom/sec/internal/ims/im/ImSessionStopReason;

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/ImSession;->access$6500(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/ImSessionStopReason;)V

    .line 4809
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v3, Lcom/sec/internal/ims/im/ChatData$State;->NONE:Lcom/sec/internal/ims/im/ChatData$State;

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/im/ImSession;->updateChatState(Lcom/sec/internal/ims/im/ChatData$State;)V

    .line 4810
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImSession;->access$6700(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ImSessionListener;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-interface {v2, v3}, Lcom/sec/internal/ims/im/ImSessionListener;->onChatDeparted(Lcom/sec/internal/ims/im/ImSession;)V

    .line 4811
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImSession;->access$3700(Lcom/sec/internal/ims/im/ImSession;)V

    .line 4813
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    iget-object v3, v1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mRawHandle:Ljava/lang/Object;

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/ImSession;->access$5500(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/Object;)V

    .line 4814
    goto :goto_2

    .line 4817
    :cond_1f
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v2

    if-nez v2, :cond_20

    .line 4818
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImSession;->access$3900(Lcom/sec/internal/ims/im/ImSession;)Ljava/lang/Object;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/im/ImSessionStopReason;->INVOLUNTARILY:Lcom/sec/internal/ims/im/ImSessionStopReason;

    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/im/ImSession;->access$13900(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/Object;Lcom/sec/internal/ims/im/ImSessionStopReason;)V

    .line 4821
    :cond_20
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v3, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->ACCEPTING:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    invoke-static {v2, v1, v3}, Lcom/sec/internal/ims/im/ImSession;->access$5000(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;)Lcom/sec/internal/ims/im/event/ImSessionInfo;

    move-result-object v2

    .line 4822
    .local v2, "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$17200(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_21

    .line 4823
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v3, v2}, Lcom/sec/internal/ims/im/ImSession;->access$10800(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/ImSessionInfo;)V

    .line 4825
    :cond_21
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v3, v2}, Lcom/sec/internal/ims/im/ImSession;->access$5100(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/ImSessionInfo;)V

    .line 4827
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    iget-object v4, v1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mReceivedMessage:Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;

    invoke-static {v3, v4, v5}, Lcom/sec/internal/ims/im/ImSession;->access$5200(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;Z)V

    .line 4828
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$3700(Lcom/sec/internal/ims/im/ImSession;)V

    .line 4830
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    iget-object v4, v1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mRawHandle:Ljava/lang/Object;

    invoke-static {v3, v4}, Lcom/sec/internal/ims/im/ImSession;->access$5500(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/Object;)V

    .line 4831
    goto :goto_2

    .line 4537
    .end local v1    # "event":Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;
    .end local v2    # "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    :cond_22
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/im/MessageBase;

    .line 4538
    .local v1, "message":Lcom/sec/internal/ims/im/MessageBase;
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v2

    if-eqz v2, :cond_23

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/im/ImSession;->isBroadcastMsg(Lcom/sec/internal/ims/im/MessageBase;)Z

    move-result v2

    if-eqz v2, :cond_23

    .line 4539
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2, v1}, Lcom/sec/internal/ims/im/ImSession;->access$5600(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/MessageBase;)V

    goto :goto_2

    .line 4541
    :cond_23
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2, v1}, Lcom/sec/internal/ims/im/ImSession;->access$15200(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/MessageBase;)V

    .line 4543
    goto :goto_2

    .line 4834
    .end local v1    # "message":Lcom/sec/internal/ims/im/MessageBase;
    :cond_24
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1, p1}, Lcom/sec/internal/ims/im/ImSession;->access$13100(Lcom/sec/internal/ims/im/ImSession;Landroid/os/Message;)V

    .line 4835
    nop

    .line 4869
    :cond_25
    :goto_2
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x3f7
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x405
        :pswitch_a
        :pswitch_9
        :pswitch_8
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x410
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x41a
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
