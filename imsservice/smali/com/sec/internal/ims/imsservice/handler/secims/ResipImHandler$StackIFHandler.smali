.class final Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;
.super Landroid/os/Handler;
.source "ResipImHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "StackIFHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;Landroid/os/Looper;)V
    .locals 0
    .param p2, "looper"    # Landroid/os/Looper;

    .line 283
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;

    .line 284
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 285
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 4
    .param p1, "msg"    # Landroid/os/Message;

    .line 290
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0xc

    if-eq v0, v1, :cond_3

    const/16 v1, 0x11

    if-eq v0, v1, :cond_2

    const/16 v1, 0x13

    if-eq v0, v1, :cond_1

    const/16 v1, 0x64

    if-eq v0, v1, :cond_0

    packed-switch v0, :pswitch_data_0

    packed-switch v0, :pswitch_data_1

    packed-switch v0, :pswitch_data_2

    .line 411
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->access$2100(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mStackResponseHandler.handleMessage(): unhandled event - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    .line 372
    :pswitch_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    iget-object v1, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->access$1400(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;)V

    .line 374
    goto/16 :goto_0

    .line 404
    :pswitch_1
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    iget-object v1, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/GeneralResponse;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->access$2000(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/GeneralResponse;)V

    .line 407
    goto/16 :goto_0

    .line 394
    :pswitch_2
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    .line 395
    .local v0, "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->access$1800(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "EVENT_SEND_MESSAGE_REVOKE_REQUEST: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 397
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;

    iget-object v2, v0, Lcom/sec/internal/ims/util/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v2, Landroid/os/Message;

    iget-object v3, v0, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v3, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendMessageRevokeInternalResponse;

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->access$1900(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;Landroid/os/Message;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendMessageRevokeInternalResponse;)V

    .line 400
    goto/16 :goto_0

    .line 389
    .end local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    :pswitch_3
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    iget-object v1, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/GeneralResponse;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->access$1700(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/GeneralResponse;)V

    .line 392
    goto/16 :goto_0

    .line 383
    :pswitch_4
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    iget-object v1, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/GeneralResponse;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->access$1600(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/GeneralResponse;)V

    .line 386
    goto/16 :goto_0

    .line 377
    :pswitch_5
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    iget-object v1, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->access$1500(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;)V

    .line 379
    goto/16 :goto_0

    .line 367
    :pswitch_6
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    iget-object v1, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->access$1300(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;)V

    .line 370
    goto/16 :goto_0

    .line 324
    :pswitch_7
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    iget-object v1, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->access$600(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;)V

    .line 327
    goto/16 :goto_0

    .line 330
    :pswitch_8
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    iget-object v1, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/StartSessionResponse;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->access$700(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/StartSessionResponse;)V

    .line 333
    goto/16 :goto_0

    .line 348
    :pswitch_9
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    iget-object v1, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->access$1000(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;)V

    .line 351
    goto/16 :goto_0

    .line 342
    :pswitch_a
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    iget-object v1, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->access$900(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;)V

    .line 345
    goto/16 :goto_0

    .line 336
    :pswitch_b
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    iget-object v1, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/StartSessionResponse;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->access$800(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/StartSessionResponse;)V

    .line 339
    goto/16 :goto_0

    .line 303
    :pswitch_c
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    iget-object v1, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendImMessageResponse;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->access$200(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendImMessageResponse;)V

    .line 306
    goto :goto_0

    .line 360
    :pswitch_d
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    .line 361
    .restart local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;

    iget-object v2, v0, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;

    iget-object v3, v0, Lcom/sec/internal/ims/util/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v3, Landroid/os/Message;

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->access$1200(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;Landroid/os/Message;)V

    .line 364
    goto :goto_0

    .line 297
    .end local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    :pswitch_e
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    iget-object v1, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/StartSessionResponse;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->access$100(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/StartSessionResponse;)V

    .line 300
    goto :goto_0

    .line 292
    :pswitch_f
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    iget-object v1, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/StartSessionResponse;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->access$000(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/StartSessionResponse;)V

    .line 294
    goto :goto_0

    .line 308
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    iget-object v1, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->access$300(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V

    .line 309
    goto :goto_0

    .line 312
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    iget-object v1, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->access$400(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;)V

    .line 315
    goto :goto_0

    .line 354
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    iget-object v1, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->access$1100(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;)V

    .line 357
    goto :goto_0

    .line 318
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    iget-object v1, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->access$500(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;)V

    .line 321
    nop

    .line 414
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x15
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x1c
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
