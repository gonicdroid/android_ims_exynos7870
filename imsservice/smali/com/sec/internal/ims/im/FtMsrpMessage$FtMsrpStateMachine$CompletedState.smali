.class final Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CompletedState;
.super Lcom/sec/internal/ims/util/State;
.source "FtMsrpMessage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "CompletedState"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)V
    .locals 0
    .param p1, "this$1"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    .line 1179
    iput-object p1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method


# virtual methods
.method public enter()V
    .locals 4

    .line 1182
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CompletedState;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " enter msgId : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$9200(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V

    .line 1183
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-boolean v0, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mIsBootup:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1184
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    const-string v2, "Message is loaded from bootup, no need for notifications"

    invoke-static {v0, v2}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$9300(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V

    .line 1185
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iput-boolean v1, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mIsBootup:Z

    .line 1186
    return-void

    .line 1188
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtMsrpMessage;->getDirection()Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne v0, v2, :cond_1

    .line 1189
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lcom/sec/internal/ims/im/FtMsrpMessage;->setSentTimestamp(J)V

    .line 1190
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    sget-object v2, Lcom/sec/internal/ims/im/MessageBase$Status;->SENT:Lcom/sec/internal/ims/im/MessageBase$Status;

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/im/FtMsrpMessage;->updateStatus(Lcom/sec/internal/ims/im/MessageBase$Status;)V

    goto :goto_0

    .line 1192
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    sget-object v2, Lcom/sec/internal/ims/im/MessageBase$Status;->UNREAD:Lcom/sec/internal/ims/im/MessageBase$Status;

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/im/FtMsrpMessage;->updateStatus(Lcom/sec/internal/ims/im/MessageBase$Status;)V

    .line 1194
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtMsrpMessage;->isDeliveredNotificationRequired()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1195
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    sget-object v2, Lcom/sec/internal/ims/im/NotificationStatus;->DELIVERED:Lcom/sec/internal/ims/im/NotificationStatus;

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/im/FtMsrpMessage;->setDesiredNotificationStatus(Lcom/sec/internal/ims/im/NotificationStatus;)V

    .line 1196
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lcom/sec/internal/ims/im/FtMsrpMessage;->updateDeliveredTimestamp(J)V

    .line 1197
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mListener:Lcom/sec/internal/ims/im/FtMessageListener;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-interface {v0, v2}, Lcom/sec/internal/ims/im/FtMessageListener;->onSendDeliveredNotification(Lcom/sec/internal/ims/im/FtMessage;)V

    .line 1199
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iput-boolean v1, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mIsConferenceUriChanged:Z

    .line 1200
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtMsrpMessage;->invokeFtQueueCallBack()V

    .line 1201
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtMsrpMessage;->removeThumbnail()V

    .line 1202
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    const/16 v2, 0x15

    invoke-static {v0, v2}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$9400(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;I)V

    .line 1203
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    const/16 v3, 0x17

    invoke-static {v0, v3}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$9500(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;I)V

    .line 1204
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtMsrpMessage;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/util/PreciseAlarmManager;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/util/PreciseAlarmManager;

    move-result-object v0

    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    .line 1205
    invoke-virtual {v3, v2}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    .line 1204
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/util/PreciseAlarmManager;->removeMessage(Landroid/os/Message;)V

    .line 1207
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtMsrpMessage;->updateState()V

    .line 1208
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1209
    .local v0, "dumps":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    const/high16 v3, 0x41000000    # 8.0f

    invoke-virtual {v2, v3, v1, v0}, Lcom/sec/internal/ims/im/FtMsrpMessage;->listToDumpFormat(IILjava/util/List;)V

    .line 1210
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtMsrpMessage;->releaseWakeLock()V

    .line 1211
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage;->mListener:Lcom/sec/internal/ims/im/FtMessageListener;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/im/FtMessageListener;->onTransferCompleted(Lcom/sec/internal/ims/im/FtMessage;)V

    .line 1212
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 4
    .param p1, "msg"    # Landroid/os/Message;

    .line 1216
    const/4 v0, 0x1

    .line 1217
    .local v0, "retVal":Z
    iget v1, p1, Landroid/os/Message;->what:I

    const/16 v2, 0x8

    if-eq v1, v2, :cond_2

    const/16 v2, 0xa

    if-eq v1, v2, :cond_0

    .line 1239
    const/4 v0, 0x0

    goto :goto_0

    .line 1221
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CompletedState;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " msgId : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage;->mId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " resuming request after ft is completed"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$9600(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V

    .line 1223
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage;->mDirection:Lcom/sec/internal/ims/im/ImDirection;

    sget-object v2, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne v1, v2, :cond_1

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-boolean v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage;->mIsSlmSvcMsg:Z

    if-nez v1, :cond_1

    .line 1224
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;

    iget-object v2, v2, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mRawHandle:Ljava/lang/Object;

    iput-object v2, v1, Lcom/sec/internal/ims/im/FtMsrpMessage;->mRawHandle:Ljava/lang/Object;

    .line 1225
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$1300(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Z)V

    goto :goto_0

    .line 1227
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    sget-object v2, Lcom/sec/internal/ims/im/FtRejectReason;->DECLINE:Lcom/sec/internal/ims/im/FtRejectReason;

    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;

    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/im/FtMsrpMessage;->sendRejectFtSession(Lcom/sec/internal/ims/im/FtRejectReason;Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;)V

    .line 1229
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtMsrpMessage;->invokeFtQueueCallBack()V

    .line 1231
    goto :goto_0

    .line 1234
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage;->mListener:Lcom/sec/internal/ims/im/FtMessageListener;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/im/FtMessageListener;->onCancelRequestFailed(Lcom/sec/internal/ims/im/FtMessage;)V

    .line 1235
    nop

    .line 1243
    :goto_0
    return v0
.end method
