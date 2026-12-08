.class Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$7;
.super Lcom/sec/vsim/attsoftphone/ISupplementaryServiceListener$Stub;
.source "UtServiceModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)V
    .locals 0
    .param p1, "this$1"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    .line 4205
    iput-object p1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$7;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-direct {p0}, Lcom/sec/vsim/attsoftphone/ISupplementaryServiceListener$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onNotify(Lcom/sec/vsim/attsoftphone/data/SupplementaryServiceNotify;)V
    .locals 4
    .param p1, "noti"    # Lcom/sec/vsim/attsoftphone/data/SupplementaryServiceNotify;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4208
    const/4 v0, 0x0

    .line 4209
    .local v0, "msg":Landroid/os/Message;
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$7;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Receive notify for Request ID: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p1, Lcom/sec/vsim/attsoftphone/data/SupplementaryServiceNotify;->mRequestId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "UtServiceModule"

    invoke-static {v3, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 4210
    iget v1, p1, Lcom/sec/vsim/attsoftphone/data/SupplementaryServiceNotify;->mRequestId:I

    packed-switch v1, :pswitch_data_0

    .line 4228
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown request ID: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Lcom/sec/vsim/attsoftphone/data/SupplementaryServiceNotify;->mRequestId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 4224
    :pswitch_0
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$7;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$7300(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Landroid/os/Handler;

    move-result-object v1

    const/16 v2, 0xb

    invoke-virtual {v1, v2, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 4226
    goto :goto_0

    .line 4220
    :pswitch_1
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$7;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$7300(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Landroid/os/Handler;

    move-result-object v1

    const/16 v2, 0xa

    invoke-virtual {v1, v2, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 4222
    goto :goto_0

    .line 4216
    :pswitch_2
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$7;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$7300(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Landroid/os/Handler;

    move-result-object v1

    const/16 v2, 0x9

    invoke-virtual {v1, v2, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 4218
    goto :goto_0

    .line 4212
    :pswitch_3
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$7;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$7300(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Landroid/os/Handler;

    move-result-object v1

    const/16 v2, 0x8

    invoke-virtual {v1, v2, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 4214
    nop

    .line 4231
    :goto_0
    if-eqz v0, :cond_0

    .line 4232
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 4234
    :cond_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x8
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
