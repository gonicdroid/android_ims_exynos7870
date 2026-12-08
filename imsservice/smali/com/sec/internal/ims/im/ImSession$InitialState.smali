.class Lcom/sec/internal/ims/im/ImSession$InitialState;
.super Lcom/sec/internal/ims/util/State;
.source "ImSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/ImSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "InitialState"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/im/ImSession;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/im/ImSession;)V
    .locals 0

    .line 3292
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/ImSession$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p2, "x1"    # Lcom/sec/internal/ims/im/ImSession$1;

    .line 3292
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImSession$InitialState;-><init>(Lcom/sec/internal/ims/im/ImSession;)V

    return-void
.end method


# virtual methods
.method public enter()V
    .locals 3

    .line 3295
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession$InitialState;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " enter. "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/im/ImSession;->access$9600(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 3296
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v0}, Lcom/sec/internal/ims/im/ImSession;->access$6700(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ImSessionListener;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v2, Lcom/sec/internal/ims/im/ImSession$SessionState;->INITIAL:Lcom/sec/internal/ims/im/ImSession$SessionState;

    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/im/ImSessionListener;->onChatStatusUpdate(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/ImSession$SessionState;)V

    .line 3297
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 13
    .param p1, "msg"    # Landroid/os/Message;

    .line 3301
    const/4 v0, 0x1

    .line 3302
    .local v0, "retVal":Z
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "InitialState, processMessage: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p1, Landroid/os/Message;->what:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " ChatId: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/ImSession;->access$9700(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 3303
    iget v1, p1, Landroid/os/Message;->what:I

    const-string v2, "Pending first message in INVITE from Chatbot"

    const-string v3, "Reject previous invite rawHandle = "

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    sparse-switch v1, :sswitch_data_0

    .line 3603
    const/4 v0, 0x0

    goto/16 :goto_7

    .line 3558
    :sswitch_0
    iget v1, p1, Landroid/os/Message;->arg1:I

    if-ne v1, v5, :cond_0

    .line 3559
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    .line 3560
    .local v1, "icon_path":Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v3, Lcom/sec/internal/ims/im/ImErrorReason;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImErrorReason;

    invoke-virtual {v2, v1, v3}, Lcom/sec/internal/ims/im/ImSession;->onChangeGroupChatIconFailed(Ljava/lang/String;Lcom/sec/internal/ims/im/ImErrorReason;)V

    .line 3561
    .end local v1    # "icon_path":Ljava/lang/String;
    goto/16 :goto_7

    .line 3562
    :cond_0
    iput v5, p1, Landroid/os/Message;->arg1:I

    .line 3563
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1, p1}, Lcom/sec/internal/ims/im/ImSession;->access$12300(Lcom/sec/internal/ims/im/ImSession;Landroid/os/Message;)V

    .line 3564
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v2, Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;->NORMAL:Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    invoke-static {v1, v6, v2, v4}, Lcom/sec/internal/ims/im/ImSession;->access$10100(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;Z)V

    .line 3566
    goto/16 :goto_7

    .line 3520
    :sswitch_1
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v2, Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;->AUTOMATIC_REJOINING:Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    invoke-static {v1, v6, v2, v5}, Lcom/sec/internal/ims/im/ImSession;->access$10100(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;Z)V

    .line 3521
    goto/16 :goto_7

    .line 3453
    :sswitch_2
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    .line 3454
    .local v1, "explicit":Z
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "EVENT_ACCEPT_SESSION, explicit="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, ", mImSessionInfoList.size()="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 3455
    invoke-static {v5}, Lcom/sec/internal/ims/im/ImSession;->access$9800(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", isGroupChat()="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 3456
    invoke-virtual {v5}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, ", isRejoinable()="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 3457
    invoke-virtual {v5}, Lcom/sec/internal/ims/im/ImSession;->isRejoinable()Z

    move-result v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, ", isChatbotRole()="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 3458
    invoke-virtual {v5}, Lcom/sec/internal/ims/im/ImSession;->isChatbotRole()Z

    move-result v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 3454
    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/ImSession;->access$11500(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 3460
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImSession;->access$11000(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    .line 3461
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    const-string v3, "EVENT_ACCEPT_SESSION: process pended incoming message events"

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/ImSession;->access$11600(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 3462
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImSession;->access$11000(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;

    .line 3463
    .local v3, "event":Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;
    iget-object v5, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v5}, Lcom/sec/internal/ims/im/ImSession;->access$6700(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ImSessionListener;

    move-result-object v5

    iget-object v7, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-interface {v5, v3, v7}, Lcom/sec/internal/ims/im/ImSessionListener;->onIncomingMessageProcessed(Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;Lcom/sec/internal/ims/im/ImSession;)V

    .line 3464
    .end local v3    # "event":Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;
    goto :goto_0

    .line 3465
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImSession;->access$11000(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 3468
    :cond_2
    if-eqz v1, :cond_3

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImSession;->access$9800(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 3469
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v3, Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;->NORMAL:Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    invoke-static {v2, v6, v3, v4}, Lcom/sec/internal/ims/im/ImSession;->access$10100(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;Z)V

    .line 3470
    goto/16 :goto_7

    .line 3472
    :cond_3
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImSession;->access$9800(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/event/ImSessionInfo;

    .line 3473
    .local v3, "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    iget-object v4, v3, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mState:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    sget-object v5, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->PENDING_INVITE:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    if-ne v4, v5, :cond_4

    .line 3474
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v4, v3}, Lcom/sec/internal/ims/im/ImSession;->access$5100(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/ImSessionInfo;)V

    .line 3476
    .end local v3    # "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    :cond_4
    goto :goto_1

    .line 3477
    :cond_5
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImSession;->access$3700(Lcom/sec/internal/ims/im/ImSession;)V

    .line 3478
    goto/16 :goto_7

    .line 3524
    .end local v1    # "explicit":Z
    :sswitch_3
    iget v1, p1, Landroid/os/Message;->arg1:I

    if-ne v1, v5, :cond_6

    .line 3525
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    .line 3526
    .local v1, "alias":Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v3, Lcom/sec/internal/ims/im/ImErrorReason;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImErrorReason;

    invoke-virtual {v2, v1, v3}, Lcom/sec/internal/ims/im/ImSession;->onChangeGroupAliasFailed(Ljava/lang/String;Lcom/sec/internal/ims/im/ImErrorReason;)V

    .line 3527
    .end local v1    # "alias":Ljava/lang/String;
    goto/16 :goto_7

    .line 3528
    :cond_6
    iput v5, p1, Landroid/os/Message;->arg1:I

    .line 3529
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1, p1}, Lcom/sec/internal/ims/im/ImSession;->access$12000(Lcom/sec/internal/ims/im/ImSession;Landroid/os/Message;)V

    .line 3530
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v2, Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;->NORMAL:Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    invoke-static {v1, v6, v2, v4}, Lcom/sec/internal/ims/im/ImSession;->access$10100(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;Z)V

    .line 3532
    goto/16 :goto_7

    .line 3546
    :sswitch_4
    iget v1, p1, Landroid/os/Message;->arg1:I

    if-ne v1, v5, :cond_7

    .line 3547
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    .line 3548
    .local v1, "subject":Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v3, Lcom/sec/internal/ims/im/ImErrorReason;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImErrorReason;

    invoke-virtual {v2, v1, v3}, Lcom/sec/internal/ims/im/ImSession;->onChangeGroupChatSubjectFailed(Ljava/lang/String;Lcom/sec/internal/ims/im/ImErrorReason;)V

    .line 3549
    .end local v1    # "subject":Ljava/lang/String;
    goto/16 :goto_7

    .line 3550
    :cond_7
    iput v5, p1, Landroid/os/Message;->arg1:I

    .line 3551
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1, p1}, Lcom/sec/internal/ims/im/ImSession;->access$12200(Lcom/sec/internal/ims/im/ImSession;Landroid/os/Message;)V

    .line 3552
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v2, Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;->NORMAL:Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    invoke-static {v1, v6, v2, v4}, Lcom/sec/internal/ims/im/ImSession;->access$10100(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;Z)V

    .line 3554
    goto/16 :goto_7

    .line 3516
    :sswitch_5
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v2, Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;->AUTOMATIC_REJOINING:Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    invoke-static {v1, v6, v2, v4}, Lcom/sec/internal/ims/im/ImSession;->access$10100(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;Z)V

    .line 3517
    goto/16 :goto_7

    .line 3535
    :sswitch_6
    iget v1, p1, Landroid/os/Message;->arg1:I

    if-ne v1, v5, :cond_8

    .line 3536
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    .line 3537
    .local v1, "leader":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v3, Lcom/sec/internal/ims/im/ImErrorReason;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImErrorReason;

    invoke-virtual {v2, v1, v3}, Lcom/sec/internal/ims/im/ImSession;->onChangeGroupChatLeaderFailed(Ljava/util/List;Lcom/sec/internal/ims/im/ImErrorReason;)V

    .line 3538
    .end local v1    # "leader":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    goto/16 :goto_7

    .line 3539
    :cond_8
    iput v5, p1, Landroid/os/Message;->arg1:I

    .line 3540
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1, p1}, Lcom/sec/internal/ims/im/ImSession;->access$12100(Lcom/sec/internal/ims/im/ImSession;Landroid/os/Message;)V

    .line 3541
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v2, Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;->NORMAL:Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    invoke-static {v1, v6, v2, v4}, Lcom/sec/internal/ims/im/ImSession;->access$10100(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;Z)V

    .line 3543
    goto/16 :goto_7

    .line 3582
    :sswitch_7
    iget v1, p1, Landroid/os/Message;->arg1:I

    if-ne v1, v5, :cond_9

    .line 3583
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    .line 3584
    .local v1, "participants":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v3, Lcom/sec/internal/ims/im/ImErrorReason;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImErrorReason;

    invoke-virtual {v2, v1, v3}, Lcom/sec/internal/ims/im/ImSession;->onRemoveParticipantsFailed(Ljava/util/List;Lcom/sec/internal/ims/im/ImErrorReason;)V

    .line 3585
    .end local v1    # "participants":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    goto/16 :goto_7

    .line 3586
    :cond_9
    iput v5, p1, Landroid/os/Message;->arg1:I

    .line 3587
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1, p1}, Lcom/sec/internal/ims/im/ImSession;->access$12500(Lcom/sec/internal/ims/im/ImSession;Landroid/os/Message;)V

    .line 3588
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v2, Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;->NORMAL:Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    invoke-static {v1, v6, v2, v4}, Lcom/sec/internal/ims/im/ImSession;->access$10100(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;Z)V

    .line 3590
    goto/16 :goto_7

    .line 3507
    :sswitch_8
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    .line 3508
    .local v1, "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v2, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/im/event/RejectImSessionResult;

    .line 3509
    .local v2, "result":Lcom/sec/internal/ims/im/event/RejectImSessionResult;
    iget-object v3, v2, Lcom/sec/internal/ims/im/event/RejectImSessionResult;->mError:Lcom/sec/internal/ims/im/ImError;

    sget-object v4, Lcom/sec/internal/ims/im/ImError;->SUCCESS:Lcom/sec/internal/ims/im/ImError;

    if-eq v3, v4, :cond_28

    .line 3510
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Failed to reject session:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v2, Lcom/sec/internal/ims/im/event/RejectImSessionResult;->mError:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/im/ImSession;->access$11900(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    goto/16 :goto_7

    .line 3482
    .end local v1    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    .end local v2    # "result":Lcom/sec/internal/ims/im/event/RejectImSessionResult;
    :sswitch_9
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1}, Lcom/sec/internal/ims/im/ImSession;->access$11000(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_a

    .line 3483
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    const-string v2, "EVENT_REJECT_SESSION: discard pended incoming message events"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/ImSession;->access$11700(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 3484
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1}, Lcom/sec/internal/ims/im/ImSession;->access$11000(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 3488
    :cond_a
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImSession;->isChatbotManualAcceptUsed()Z

    move-result v1

    if-eqz v1, :cond_b

    .line 3489
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    .line 3490
    .local v1, "chatbotRejectReason":Ljava/lang/Integer;
    sget-object v2, Lcom/sec/internal/ims/im/ImSession;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "chatbotRejectReason="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3491
    sget-object v1, Lcom/sec/internal/ims/im/ImSessionRejectReason;->CHATBOT_PROFILE_RETRIEVAL_FAIL:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    .line 3492
    .local v1, "reason":Lcom/sec/internal/ims/im/ImSessionRejectReason;
    goto :goto_2

    .end local v1    # "reason":Lcom/sec/internal/ims/im/ImSessionRejectReason;
    :cond_b
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v1

    if-eqz v1, :cond_c

    .line 3493
    sget-object v1, Lcom/sec/internal/ims/im/ImSessionRejectReason;->VOLUNTARILY:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    .restart local v1    # "reason":Lcom/sec/internal/ims/im/ImSessionRejectReason;
    goto :goto_2

    .line 3495
    .end local v1    # "reason":Lcom/sec/internal/ims/im/ImSessionRejectReason;
    :cond_c
    sget-object v1, Lcom/sec/internal/ims/im/ImSessionRejectReason;->BUSY_HERE:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    .line 3497
    .restart local v1    # "reason":Lcom/sec/internal/ims/im/ImSessionRejectReason;
    :goto_2
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->getServiceId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_e

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 3498
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->getServiceId()Ljava/lang/String;

    move-result-object v2

    const-string v3, "+g.3gpp.icsi-ref=\"urn%3Aurn-7%3A3gpp-service.ims.icsi.gsma.sharedsketch\""

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_d

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 3499
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->getServiceId()Ljava/lang/String;

    move-result-object v2

    const-string v3, "+g.3gpp.icsi-ref=\"urn%3Aurn-7%3A3gpp-service.ims.icsi.gsma.sharedmap\""

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_e

    .line 3500
    :cond_d
    sget-object v1, Lcom/sec/internal/ims/im/ImSessionRejectReason;->VOLUNTARILY:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    .line 3502
    :cond_e
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2, v1}, Lcom/sec/internal/ims/im/ImSession;->access$11800(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/ImSessionRejectReason;)V

    .line 3503
    goto/16 :goto_7

    .line 3570
    .end local v1    # "reason":Lcom/sec/internal/ims/im/ImSessionRejectReason;
    :sswitch_a
    iget v1, p1, Landroid/os/Message;->arg1:I

    if-ne v1, v5, :cond_f

    .line 3571
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    .line 3572
    .local v1, "participants":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v3, Lcom/sec/internal/ims/im/ImErrorReason;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImErrorReason;

    invoke-virtual {v2, v1, v3}, Lcom/sec/internal/ims/im/ImSession;->onAddParticipantsFailed(Ljava/util/List;Lcom/sec/internal/ims/im/ImErrorReason;)V

    .line 3573
    .end local v1    # "participants":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    goto/16 :goto_7

    .line 3574
    :cond_f
    iput v5, p1, Landroid/os/Message;->arg1:I

    .line 3575
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1, p1}, Lcom/sec/internal/ims/im/ImSession;->access$12400(Lcom/sec/internal/ims/im/ImSession;Landroid/os/Message;)V

    .line 3576
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v2, Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;->NORMAL:Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    invoke-static {v1, v6, v2, v4}, Lcom/sec/internal/ims/im/ImSession;->access$10100(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;Z)V

    .line 3578
    goto/16 :goto_7

    .line 3594
    :sswitch_b
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1}, Lcom/sec/internal/ims/im/ImSession;->access$6600(Lcom/sec/internal/ims/im/ImSession;)Z

    move-result v1

    if-eqz v1, :cond_10

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImSession;->getParticipantsSize()I

    move-result v1

    if-lez v1, :cond_10

    .line 3595
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v2, Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;->NORMAL:Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    invoke-static {v1, v6, v2, v5}, Lcom/sec/internal/ims/im/ImSession;->access$10100(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;Z)V

    goto/16 :goto_7

    .line 3597
    :cond_10
    const/4 v0, 0x0

    .line 3599
    goto/16 :goto_7

    .line 3407
    :sswitch_c
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;

    .line 3409
    .local v1, "event":Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;
    iget-object v7, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v8, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->PENDING_INVITE:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    invoke-static {v7, v8}, Lcom/sec/internal/ims/im/ImSession;->access$10500(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;)Z

    move-result v7

    .line 3412
    .local v7, "hasPreviousPendingInvite":Z
    iget-boolean v8, v1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mFromBlocked:Z

    if-eqz v8, :cond_12

    .line 3413
    iget-object v2, v1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mReceivedMessage:Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;

    .line 3414
    .local v2, "msgEvent":Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;
    if-eqz v2, :cond_11

    iget-object v3, v2, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mBody:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_11

    .line 3415
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$8400(Lcom/sec/internal/ims/im/ImSession;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mChatId:Ljava/lang/String;

    .line 3416
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$6700(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ImSessionListener;

    move-result-object v3

    invoke-interface {v3, v2}, Lcom/sec/internal/ims/im/ImSessionListener;->onBlockedMessageReceived(Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;)V

    .line 3418
    :cond_11
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$6200(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/IImServiceInterface;

    move-result-object v3

    new-instance v4, Lcom/sec/internal/ims/im/event/RejectImSessionParams;

    iget-object v5, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v5}, Lcom/sec/internal/ims/im/ImSession;->access$8400(Lcom/sec/internal/ims/im/ImSession;)Ljava/lang/String;

    move-result-object v5

    iget-object v8, v1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mRawHandle:Ljava/lang/Object;

    sget-object v9, Lcom/sec/internal/ims/im/ImSessionRejectReason;->BUSY_HERE:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    invoke-direct {v4, v5, v8, v9, v6}, Lcom/sec/internal/ims/im/event/RejectImSessionParams;-><init>(Ljava/lang/String;Ljava/lang/Object;Lcom/sec/internal/ims/im/ImSessionRejectReason;Landroid/os/Message;)V

    invoke-interface {v3, v4}, Lcom/sec/internal/ims/im/IImServiceInterface;->rejectImSession(Lcom/sec/internal/ims/im/event/RejectImSessionParams;)V

    .line 3420
    .end local v2    # "msgEvent":Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;
    goto/16 :goto_7

    .line 3421
    :cond_12
    iget-object v8, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v8}, Lcom/sec/internal/ims/im/ImSession;->isChatbotManualAcceptUsed()Z

    move-result v8

    if-nez v8, :cond_13

    iget-object v8, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v8}, Lcom/sec/internal/ims/im/ImSession;->isAutoAccept()Z

    move-result v8

    if-nez v8, :cond_14

    iget-object v8, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v8}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v8

    if-nez v8, :cond_14

    .line 3422
    :cond_13
    iget-object v8, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v9, Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;->SNF_SESSION:Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;

    invoke-static {v8, v9}, Lcom/sec/internal/ims/im/ImSession;->access$10600(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;)Lcom/sec/internal/ims/im/event/ImSessionInfo;

    move-result-object v8

    .line 3424
    .local v8, "prev_info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    if-eqz v8, :cond_14

    .line 3425
    iget-object v9, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v8, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mRawHandle:Ljava/lang/Object;

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v9, v3}, Lcom/sec/internal/ims/im/ImSession;->access$11300(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 3426
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    iget-object v9, v8, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mRawHandle:Ljava/lang/Object;

    invoke-static {v3, v9}, Lcom/sec/internal/ims/im/ImSession;->access$5400(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/ImSessionInfo;

    .line 3427
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$6200(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/IImServiceInterface;

    move-result-object v3

    new-instance v9, Lcom/sec/internal/ims/im/event/RejectImSessionParams;

    iget-object v10, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v10}, Lcom/sec/internal/ims/im/ImSession;->access$8400(Lcom/sec/internal/ims/im/ImSession;)Ljava/lang/String;

    move-result-object v10

    iget-object v11, v8, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mRawHandle:Ljava/lang/Object;

    sget-object v12, Lcom/sec/internal/ims/im/ImSessionRejectReason;->BUSY_HERE:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    invoke-direct {v9, v10, v11, v12, v6}, Lcom/sec/internal/ims/im/event/RejectImSessionParams;-><init>(Ljava/lang/String;Ljava/lang/Object;Lcom/sec/internal/ims/im/ImSessionRejectReason;Landroid/os/Message;)V

    invoke-interface {v3, v9}, Lcom/sec/internal/ims/im/IImServiceInterface;->rejectImSession(Lcom/sec/internal/ims/im/event/RejectImSessionParams;)V

    .line 3431
    .end local v8    # "prev_info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    :cond_14
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v8, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->PENDING_INVITE:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    invoke-static {v3, v1, v8}, Lcom/sec/internal/ims/im/ImSession;->access$5000(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;)Lcom/sec/internal/ims/im/event/ImSessionInfo;

    move-result-object v3

    .line 3434
    .restart local v3    # "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    iget-object v8, v1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mReceivedMessage:Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;

    if-eqz v8, :cond_15

    iget-object v8, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v8}, Lcom/sec/internal/ims/im/ImSession;->isChatbotManualAcceptUsed()Z

    move-result v8

    if-eqz v8, :cond_15

    .line 3435
    iget-object v8, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v8, v2}, Lcom/sec/internal/ims/im/ImSession;->access$11400(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 3436
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImSession;->access$11000(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/List;

    move-result-object v2

    iget-object v8, v1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mReceivedMessage:Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;

    invoke-interface {v2, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3439
    :cond_15
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->isChatbotManualAcceptUsed()Z

    move-result v2

    if-nez v2, :cond_16

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->isAutoAccept()Z

    move-result v2

    if-eqz v2, :cond_16

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->needToUseGroupChatInvitationUI()Z

    move-result v2

    if-eqz v2, :cond_17

    :cond_16
    iget-boolean v2, v1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mIsForStoredNoti:Z

    if-eqz v2, :cond_18

    .line 3441
    :cond_17
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/ImSession;->access$5100(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/ImSessionInfo;)V

    .line 3446
    :cond_18
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->isChatbotManualAcceptUsed()Z

    move-result v8

    if-eqz v8, :cond_19

    goto :goto_3

    :cond_19
    iget-object v6, v1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mReceivedMessage:Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;

    :goto_3
    iget-boolean v8, v1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mIsForStoredNoti:Z

    if-nez v8, :cond_1a

    if-nez v7, :cond_1a

    move v4, v5

    :cond_1a
    invoke-static {v2, v6, v4}, Lcom/sec/internal/ims/im/ImSession;->access$5200(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;Z)V

    .line 3449
    .end local v3    # "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    goto/16 :goto_7

    .line 3342
    .end local v1    # "event":Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;
    .end local v7    # "hasPreviousPendingInvite":Z
    :sswitch_d
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;

    .line 3343
    .restart local v1    # "event":Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    iget-boolean v5, v1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mIsSendOnly:Z

    invoke-static {v4, v5}, Lcom/sec/internal/ims/im/ImSession;->access$10202(Lcom/sec/internal/ims/im/ImSession;Z)Z

    .line 3344
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v4, v6}, Lcom/sec/internal/ims/im/ImSession;->access$10302(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;)Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;

    .line 3345
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v4}, Lcom/sec/internal/ims/im/ImSession;->access$6600(Lcom/sec/internal/ims/im/ImSession;)Z

    move-result v4

    if-eqz v4, :cond_1b

    .line 3346
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    const-string v3, "User already left the chat voluntarily. Reject the invite"

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/ImSession;->access$10400(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 3347
    const v2, 0x40000100    # 2.000061f

    const-string v3, "User left"

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 3348
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImSession;->access$6200(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/IImServiceInterface;

    move-result-object v2

    new-instance v3, Lcom/sec/internal/ims/im/event/RejectImSessionParams;

    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v4}, Lcom/sec/internal/ims/im/ImSession;->access$8400(Lcom/sec/internal/ims/im/ImSession;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, v1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mRawHandle:Ljava/lang/Object;

    sget-object v7, Lcom/sec/internal/ims/im/ImSessionRejectReason;->VOLUNTARILY:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    invoke-direct {v3, v4, v5, v7, v6}, Lcom/sec/internal/ims/im/event/RejectImSessionParams;-><init>(Ljava/lang/String;Ljava/lang/Object;Lcom/sec/internal/ims/im/ImSessionRejectReason;Landroid/os/Message;)V

    invoke-interface {v2, v3}, Lcom/sec/internal/ims/im/IImServiceInterface;->rejectImSession(Lcom/sec/internal/ims/im/event/RejectImSessionParams;)V

    .line 3350
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v3, Lcom/sec/internal/ims/im/ImSessionStopReason;->VOLUNTARILY:Lcom/sec/internal/ims/im/ImSessionStopReason;

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/ImSession;->access$6500(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/ImSessionStopReason;)V

    .line 3351
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v3, Lcom/sec/internal/ims/im/ChatData$State;->NONE:Lcom/sec/internal/ims/im/ChatData$State;

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/im/ImSession;->updateChatState(Lcom/sec/internal/ims/im/ChatData$State;)V

    .line 3352
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImSession;->access$6700(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ImSessionListener;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-interface {v2, v3}, Lcom/sec/internal/ims/im/ImSessionListener;->onChatDeparted(Lcom/sec/internal/ims/im/ImSession;)V

    .line 3353
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImSession;->access$3700(Lcom/sec/internal/ims/im/ImSession;)V

    .line 3355
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    iget-object v3, v1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mRawHandle:Ljava/lang/Object;

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/ImSession;->access$5500(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/Object;)V

    .line 3356
    goto/16 :goto_7

    .line 3359
    :cond_1b
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v5, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->PENDING_INVITE:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    invoke-static {v4, v5}, Lcom/sec/internal/ims/im/ImSession;->access$10500(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;)Z

    move-result v4

    .line 3362
    .local v4, "hasPreviousPendingInvite":Z
    iget-boolean v5, v1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mFromBlocked:Z

    if-eqz v5, :cond_1d

    .line 3363
    iget-object v2, v1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mReceivedMessage:Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;

    .line 3364
    .restart local v2    # "msgEvent":Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;
    if-eqz v2, :cond_1c

    iget-object v3, v2, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mBody:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1c

    .line 3365
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$8400(Lcom/sec/internal/ims/im/ImSession;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mChatId:Ljava/lang/String;

    .line 3366
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$6700(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ImSessionListener;

    move-result-object v3

    invoke-interface {v3, v2}, Lcom/sec/internal/ims/im/ImSessionListener;->onBlockedMessageReceived(Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;)V

    .line 3368
    :cond_1c
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$6200(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/IImServiceInterface;

    move-result-object v3

    new-instance v5, Lcom/sec/internal/ims/im/event/RejectImSessionParams;

    iget-object v7, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v7}, Lcom/sec/internal/ims/im/ImSession;->access$8400(Lcom/sec/internal/ims/im/ImSession;)Ljava/lang/String;

    move-result-object v7

    iget-object v8, v1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mRawHandle:Ljava/lang/Object;

    sget-object v9, Lcom/sec/internal/ims/im/ImSessionRejectReason;->BUSY_HERE:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    invoke-direct {v5, v7, v8, v9, v6}, Lcom/sec/internal/ims/im/event/RejectImSessionParams;-><init>(Ljava/lang/String;Ljava/lang/Object;Lcom/sec/internal/ims/im/ImSessionRejectReason;Landroid/os/Message;)V

    invoke-interface {v3, v5}, Lcom/sec/internal/ims/im/IImServiceInterface;->rejectImSession(Lcom/sec/internal/ims/im/event/RejectImSessionParams;)V

    .line 3370
    .end local v2    # "msgEvent":Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;
    goto/16 :goto_5

    .line 3371
    :cond_1d
    iget-object v5, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v5}, Lcom/sec/internal/ims/im/ImSession;->isChatbotManualAcceptUsed()Z

    move-result v5

    if-nez v5, :cond_1e

    iget-object v5, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v5}, Lcom/sec/internal/ims/im/ImSession;->isAutoAccept()Z

    move-result v5

    if-nez v5, :cond_1f

    iget-object v5, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v5}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v5

    if-nez v5, :cond_1f

    .line 3372
    :cond_1e
    iget-object v5, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v7, Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;->NORMAL:Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;

    invoke-static {v5, v7}, Lcom/sec/internal/ims/im/ImSession;->access$10600(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;)Lcom/sec/internal/ims/im/event/ImSessionInfo;

    move-result-object v5

    .line 3374
    .local v5, "prev_info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    if-eqz v5, :cond_1f

    .line 3375
    iget-object v7, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v5, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mRawHandle:Ljava/lang/Object;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v7, v3}, Lcom/sec/internal/ims/im/ImSession;->access$10700(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 3376
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    iget-object v7, v5, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mRawHandle:Ljava/lang/Object;

    invoke-static {v3, v7}, Lcom/sec/internal/ims/im/ImSession;->access$5400(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/ImSessionInfo;

    .line 3377
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$6200(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/IImServiceInterface;

    move-result-object v3

    new-instance v7, Lcom/sec/internal/ims/im/event/RejectImSessionParams;

    iget-object v8, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v8}, Lcom/sec/internal/ims/im/ImSession;->access$8400(Lcom/sec/internal/ims/im/ImSession;)Ljava/lang/String;

    move-result-object v8

    iget-object v9, v5, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mRawHandle:Ljava/lang/Object;

    sget-object v10, Lcom/sec/internal/ims/im/ImSessionRejectReason;->BUSY_HERE:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    invoke-direct {v7, v8, v9, v10, v6}, Lcom/sec/internal/ims/im/event/RejectImSessionParams;-><init>(Ljava/lang/String;Ljava/lang/Object;Lcom/sec/internal/ims/im/ImSessionRejectReason;Landroid/os/Message;)V

    invoke-interface {v3, v7}, Lcom/sec/internal/ims/im/IImServiceInterface;->rejectImSession(Lcom/sec/internal/ims/im/event/RejectImSessionParams;)V

    .line 3381
    .end local v5    # "prev_info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    :cond_1f
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v5, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->PENDING_INVITE:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    invoke-static {v3, v1, v5}, Lcom/sec/internal/ims/im/ImSession;->access$5000(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;)Lcom/sec/internal/ims/im/event/ImSessionInfo;

    move-result-object v3

    .line 3383
    .restart local v3    # "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    iget-object v5, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v5, v3}, Lcom/sec/internal/ims/im/ImSession;->access$10800(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/ImSessionInfo;)V

    .line 3385
    iget-object v5, v1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mReceivedMessage:Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;

    if-eqz v5, :cond_20

    iget-object v5, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v5}, Lcom/sec/internal/ims/im/ImSession;->isChatbotManualAcceptUsed()Z

    move-result v5

    if-eqz v5, :cond_20

    .line 3386
    iget-object v5, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v5, v2}, Lcom/sec/internal/ims/im/ImSession;->access$10900(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 3387
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImSession;->access$11000(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/List;

    move-result-object v2

    iget-object v5, v1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mReceivedMessage:Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3390
    :cond_20
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->isChatbotManualAcceptUsed()Z

    move-result v2

    if-nez v2, :cond_21

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->isAutoAccept()Z

    move-result v2

    if-eqz v2, :cond_21

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->needToUseGroupChatInvitationUI()Z

    move-result v2

    if-nez v2, :cond_21

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 3391
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->getServiceId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_21

    .line 3392
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/ImSession;->access$5100(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/ImSessionInfo;)V

    .line 3393
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImSession;->access$11100(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/util/State;

    move-result-object v5

    invoke-static {v2, v5}, Lcom/sec/internal/ims/im/ImSession;->access$11200(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/util/IState;)V

    .line 3398
    :cond_21
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->isChatbotManualAcceptUsed()Z

    move-result v5

    if-eqz v5, :cond_22

    goto :goto_4

    :cond_22
    iget-object v6, v1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mReceivedMessage:Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;

    :goto_4
    xor-int/lit8 v5, v4, 0x1

    invoke-static {v2, v6, v5}, Lcom/sec/internal/ims/im/ImSession;->access$5200(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;Z)V

    .line 3402
    .end local v3    # "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    :goto_5
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    iget-object v3, v1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mRawHandle:Ljava/lang/Object;

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/ImSession;->access$5500(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/Object;)V

    .line 3403
    goto :goto_7

    .line 3321
    .end local v1    # "event":Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;
    .end local v4    # "hasPreviousPendingInvite":Z
    :sswitch_e
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1}, Lcom/sec/internal/ims/im/ImSession;->access$9800(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_24

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/im/event/ImSessionInfo;

    .line 3322
    .local v2, "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    iget-object v3, v2, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mState:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    sget-object v5, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->PENDING_INVITE:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    if-ne v3, v5, :cond_23

    .line 3323
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v3, v2}, Lcom/sec/internal/ims/im/ImSession;->access$5100(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/ImSessionInfo;)V

    .line 3325
    .end local v2    # "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    :cond_23
    goto :goto_6

    .line 3326
    :cond_24
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/im/MessageBase;

    .line 3327
    .local v1, "imMsg":Lcom/sec/internal/ims/im/MessageBase;
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImSession;->access$9900(Lcom/sec/internal/ims/im/ImSession;)Z

    move-result v2

    if-eqz v2, :cond_26

    .line 3328
    if-eqz v1, :cond_25

    .line 3329
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImSession;->access$10000(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3331
    :cond_25
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImSession;->access$3700(Lcom/sec/internal/ims/im/ImSession;)V

    goto :goto_7

    .line 3333
    :cond_26
    if-eqz v1, :cond_27

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImSession;->access$4000(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ImConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImConfig;->getChatRevokeTimer()I

    move-result v2

    if-lez v2, :cond_27

    .line 3334
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v3, Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;->MESSAGE_REVOCATION:Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/im/ImSession;->setNetworkFallbackMech(Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;)V

    .line 3336
    :cond_27
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$InitialState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v3, Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;->NORMAL:Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    invoke-static {v2, v1, v3, v4}, Lcom/sec/internal/ims/im/ImSession;->access$10100(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;Z)V

    .line 3338
    nop

    .line 3607
    .end local v1    # "imMsg":Lcom/sec/internal/ims/im/MessageBase;
    :cond_28
    :goto_7
    return v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x3e9 -> :sswitch_e
        0x3eb -> :sswitch_e
        0x3f0 -> :sswitch_d
        0x3f2 -> :sswitch_c
        0x3f6 -> :sswitch_b
        0x3f9 -> :sswitch_a
        0x40e -> :sswitch_9
        0x40f -> :sswitch_8
        0x410 -> :sswitch_7
        0x412 -> :sswitch_6
        0x417 -> :sswitch_5
        0x41a -> :sswitch_4
        0x41c -> :sswitch_3
        0x41e -> :sswitch_2
        0x41f -> :sswitch_1
        0x426 -> :sswitch_0
    .end sparse-switch
.end method
