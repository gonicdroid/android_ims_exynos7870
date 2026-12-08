.class Lcom/sec/internal/ims/sms/SmsServiceModule$2;
.super Landroid/os/Handler;
.source "SmsServiceModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/sms/SmsServiceModule;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/sms/SmsServiceModule;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/sms/SmsServiceModule;Landroid/os/Looper;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/sms/SmsServiceModule;
    .param p2, "x0"    # Landroid/os/Looper;

    .line 362
    iput-object p1, p0, Lcom/sec/internal/ims/sms/SmsServiceModule$2;->this$0:Lcom/sec/internal/ims/sms/SmsServiceModule;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 22
    .param p1, "msg"    # Landroid/os/Message;

    .line 365
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static {}, Lcom/sec/internal/ims/sms/SmsServiceModule;->access$100()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "message timeout - what : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v1, Landroid/os/Message;->what:I

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", obj : "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 366
    iget-object v2, v0, Lcom/sec/internal/ims/sms/SmsServiceModule$2;->this$0:Lcom/sec/internal/ims/sms/SmsServiceModule;

    invoke-static {v2}, Lcom/sec/internal/ims/sms/SmsServiceModule;->access$200(Lcom/sec/internal/ims/sms/SmsServiceModule;)Lcom/sec/internal/ims/sms/SmsLogger;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/sec/internal/ims/sms/SmsServiceModule;->access$100()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "_TIMEOUT"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v1, Landroid/os/Message;->what:I

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/sec/internal/ims/sms/SmsLogger;->add(Ljava/lang/String;Ljava/lang/String;)V

    .line 368
    iget-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/sms/SmsEvent;

    .line 369
    .local v2, "sendMessage":Lcom/sec/internal/ims/sms/SmsEvent;
    if-nez v2, :cond_0

    .line 370
    invoke-static {}, Lcom/sec/internal/ims/sms/SmsServiceModule;->access$100()Ljava/lang/String;

    move-result-object v3

    const-string/jumbo v4, "the pending message doesn\'t exist"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 371
    return-void

    .line 374
    :cond_0
    invoke-virtual {v2}, Lcom/sec/internal/ims/sms/SmsEvent;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 375
    invoke-virtual {v2}, Lcom/sec/internal/ims/sms/SmsEvent;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v3

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    .line 376
    .local v3, "phoneId":I
    :goto_0
    iget-object v5, v0, Lcom/sec/internal/ims/sms/SmsServiceModule$2;->this$0:Lcom/sec/internal/ims/sms/SmsServiceModule;

    invoke-static {v5}, Lcom/sec/internal/ims/sms/SmsServiceModule;->access$800(Lcom/sec/internal/ims/sms/SmsServiceModule;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v5

    invoke-virtual {v2}, Lcom/sec/internal/ims/sms/SmsEvent;->getMessageID()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 378
    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v12

    .line 379
    .local v12, "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-virtual {v12}, Lcom/sec/internal/ims/util/Mno;->isOrange()Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_2

    .line 381
    invoke-static {}, Lcom/sec/internal/ims/sms/SmsServiceModule;->access$100()Ljava/lang/String;

    move-result-object v5

    const-string/jumbo v7, "set the MAX_RETRANS_COUNT as 1 for Orange"

    invoke-static {v5, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 382
    iget-object v5, v0, Lcom/sec/internal/ims/sms/SmsServiceModule$2;->this$0:Lcom/sec/internal/ims/sms/SmsServiceModule;

    invoke-static {v5, v6}, Lcom/sec/internal/ims/sms/SmsServiceModule;->access$902(Lcom/sec/internal/ims/sms/SmsServiceModule;I)I

    .line 385
    :cond_2
    iget v5, v1, Landroid/os/Message;->what:I

    if-eq v5, v6, :cond_10

    const/4 v7, 0x2

    const-wide/32 v8, 0x2bf20

    const/16 v10, 0x64

    const/4 v11, -0x1

    const/16 v13, 0x3e7

    const-string v14, "cannot send message as DEREGISTERED"

    const-string/jumbo v15, "retry to send message"

    if-eq v5, v7, :cond_8

    const/4 v7, 0x3

    if-eq v5, v7, :cond_3

    goto/16 :goto_3

    .line 435
    :cond_3
    invoke-static {}, Lcom/sec/internal/ims/sms/SmsServiceModule;->access$100()Ljava/lang/String;

    move-result-object v5

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "retrans on rp error timeout. mRetransCount : "

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v0, Lcom/sec/internal/ims/sms/SmsServiceModule$2;->this$0:Lcom/sec/internal/ims/sms/SmsServiceModule;

    invoke-static {v4}, Lcom/sec/internal/ims/sms/SmsServiceModule;->access$1000(Lcom/sec/internal/ims/sms/SmsServiceModule;)I

    move-result v4

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 436
    iget-object v4, v0, Lcom/sec/internal/ims/sms/SmsServiceModule$2;->this$0:Lcom/sec/internal/ims/sms/SmsServiceModule;

    invoke-static {v4}, Lcom/sec/internal/ims/sms/SmsServiceModule;->access$1000(Lcom/sec/internal/ims/sms/SmsServiceModule;)I

    move-result v4

    if-lt v4, v6, :cond_4

    .line 437
    invoke-static {}, Lcom/sec/internal/ims/sms/SmsServiceModule;->access$100()Ljava/lang/String;

    move-result-object v4

    const-string v5, "mRetransCount >= MAX_RETRANS_COUNT_ON_RP_ERR (sms fail)"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_3

    .line 439
    :cond_4
    invoke-static {}, Lcom/sec/internal/ims/sms/SmsServiceModule;->access$100()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v15}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 440
    iget-object v4, v0, Lcom/sec/internal/ims/sms/SmsServiceModule$2;->this$0:Lcom/sec/internal/ims/sms/SmsServiceModule;

    invoke-static {v4, v3}, Lcom/sec/internal/ims/sms/SmsServiceModule;->access$1400(Lcom/sec/internal/ims/sms/SmsServiceModule;I)Z

    move-result v4

    if-nez v4, :cond_5

    .line 441
    invoke-static {}, Lcom/sec/internal/ims/sms/SmsServiceModule;->access$100()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v14}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 442
    invoke-virtual {v2, v13}, Lcom/sec/internal/ims/sms/SmsEvent;->setReasonCode(I)V

    .line 443
    invoke-virtual {v2, v11}, Lcom/sec/internal/ims/sms/SmsEvent;->setRetryAfter(I)V

    .line 444
    iget-object v4, v0, Lcom/sec/internal/ims/sms/SmsServiceModule$2;->this$0:Lcom/sec/internal/ims/sms/SmsServiceModule;

    invoke-static {v4, v2}, Lcom/sec/internal/ims/sms/SmsServiceModule;->access$1500(Lcom/sec/internal/ims/sms/SmsServiceModule;Lcom/sec/internal/ims/sms/SmsEvent;)V

    .line 445
    goto/16 :goto_3

    .line 447
    :cond_5
    invoke-virtual {v2}, Lcom/sec/internal/ims/sms/SmsEvent;->getData()[B

    move-result-object v4

    .line 448
    .local v4, "pdu":[B
    invoke-static {v4}, Lcom/sec/internal/ims/sms/GsmSmsUtil;->set3gppTPRD([B)V

    .line 449
    invoke-static {}, Lcom/sec/internal/ims/sms/SmsServiceModule;->access$100()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2}, Lcom/sec/internal/ims/sms/SmsEvent;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 450
    iget-object v5, v0, Lcom/sec/internal/ims/sms/SmsServiceModule$2;->this$0:Lcom/sec/internal/ims/sms/SmsServiceModule;

    invoke-static {v5}, Lcom/sec/internal/ims/sms/SmsServiceModule;->access$1600(Lcom/sec/internal/ims/sms/SmsServiceModule;)Lcom/sec/internal/ims/sms/ISmsServiceInterface;

    move-result-object v13

    invoke-virtual {v2}, Lcom/sec/internal/ims/sms/SmsEvent;->getSmscAddr()Ljava/lang/String;

    move-result-object v14

    .line 451
    invoke-virtual {v2}, Lcom/sec/internal/ims/sms/SmsEvent;->getLocalUri()Ljava/lang/String;

    move-result-object v15

    .line 452
    invoke-virtual {v2}, Lcom/sec/internal/ims/sms/SmsEvent;->getContentType()Ljava/lang/String;

    move-result-object v5

    const/16 v18, 0x0

    const/16 v19, 0x0

    .line 453
    invoke-virtual {v2}, Lcom/sec/internal/ims/sms/SmsEvent;->getMessageID()I

    move-result v20

    .line 454
    invoke-virtual {v2}, Lcom/sec/internal/ims/sms/SmsEvent;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v7

    if-eqz v7, :cond_6

    .line 455
    invoke-virtual {v2}, Lcom/sec/internal/ims/sms/SmsEvent;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v7

    move/from16 v21, v7

    goto :goto_1

    :cond_6
    const/16 v21, 0x0

    .line 450
    :goto_1
    move-object/from16 v16, v5

    move-object/from16 v17, v4

    invoke-interface/range {v13 .. v21}, Lcom/sec/internal/ims/sms/ISmsServiceInterface;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[BZLjava/lang/String;II)V

    .line 456
    invoke-virtual {v2, v10}, Lcom/sec/internal/ims/sms/SmsEvent;->setState(I)V

    .line 457
    iget-object v5, v0, Lcom/sec/internal/ims/sms/SmsServiceModule$2;->this$0:Lcom/sec/internal/ims/sms/SmsServiceModule;

    invoke-static {v5}, Lcom/sec/internal/ims/sms/SmsServiceModule;->access$1700(Lcom/sec/internal/ims/sms/SmsServiceModule;)Landroid/os/Handler;

    move-result-object v5

    if-eqz v5, :cond_7

    .line 458
    iget-object v5, v0, Lcom/sec/internal/ims/sms/SmsServiceModule$2;->this$0:Lcom/sec/internal/ims/sms/SmsServiceModule;

    invoke-static {v5}, Lcom/sec/internal/ims/sms/SmsServiceModule;->access$1700(Lcom/sec/internal/ims/sms/SmsServiceModule;)Landroid/os/Handler;

    move-result-object v5

    iget-object v7, v0, Lcom/sec/internal/ims/sms/SmsServiceModule$2;->this$0:Lcom/sec/internal/ims/sms/SmsServiceModule;

    .line 459
    invoke-static {v7}, Lcom/sec/internal/ims/sms/SmsServiceModule;->access$1700(Lcom/sec/internal/ims/sms/SmsServiceModule;)Landroid/os/Handler;

    move-result-object v7

    invoke-virtual {v7, v6, v2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v6

    .line 458
    invoke-virtual {v5, v6, v8, v9}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 462
    :cond_7
    iget-object v5, v0, Lcom/sec/internal/ims/sms/SmsServiceModule$2;->this$0:Lcom/sec/internal/ims/sms/SmsServiceModule;

    invoke-static {v5}, Lcom/sec/internal/ims/sms/SmsServiceModule;->access$800(Lcom/sec/internal/ims/sms/SmsServiceModule;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v5

    invoke-virtual {v2}, Lcom/sec/internal/ims/sms/SmsEvent;->getMessageID()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 463
    iget-object v5, v0, Lcom/sec/internal/ims/sms/SmsServiceModule$2;->this$0:Lcom/sec/internal/ims/sms/SmsServiceModule;

    invoke-static {v5}, Lcom/sec/internal/ims/sms/SmsServiceModule;->access$1008(Lcom/sec/internal/ims/sms/SmsServiceModule;)I

    .line 465
    .end local v4    # "pdu":[B
    goto/16 :goto_3

    .line 391
    :cond_8
    invoke-static {}, Lcom/sec/internal/ims/sms/SmsServiceModule;->access$100()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "submit report did not coming. mRetransCount : "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v0, Lcom/sec/internal/ims/sms/SmsServiceModule$2;->this$0:Lcom/sec/internal/ims/sms/SmsServiceModule;

    invoke-static {v7}, Lcom/sec/internal/ims/sms/SmsServiceModule;->access$1000(Lcom/sec/internal/ims/sms/SmsServiceModule;)I

    move-result v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 393
    sget-object v4, Lcom/sec/internal/ims/util/Mno;->DOCOMO:Lcom/sec/internal/ims/util/Mno;

    if-eq v12, v4, :cond_9

    invoke-virtual {v12}, Lcom/sec/internal/ims/util/Mno;->isOrange()Z

    move-result v4

    if-eqz v4, :cond_b

    :cond_9
    iget-object v4, v0, Lcom/sec/internal/ims/sms/SmsServiceModule$2;->this$0:Lcom/sec/internal/ims/sms/SmsServiceModule;

    invoke-static {v4}, Lcom/sec/internal/ims/sms/SmsServiceModule;->access$1000(Lcom/sec/internal/ims/sms/SmsServiceModule;)I

    move-result v4

    iget-object v5, v0, Lcom/sec/internal/ims/sms/SmsServiceModule$2;->this$0:Lcom/sec/internal/ims/sms/SmsServiceModule;

    invoke-static {v5}, Lcom/sec/internal/ims/sms/SmsServiceModule;->access$900(Lcom/sec/internal/ims/sms/SmsServiceModule;)I

    move-result v5

    if-lt v4, v5, :cond_b

    .line 394
    invoke-static {}, Lcom/sec/internal/ims/sms/SmsServiceModule;->access$100()Ljava/lang/String;

    move-result-object v4

    const-string v5, "mRetransCount >= MAX_RETRANS_COUNT (sms fail)"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 395
    invoke-virtual {v12}, Lcom/sec/internal/ims/util/Mno;->isOrange()Z

    move-result v4

    if-eqz v4, :cond_a

    .line 396
    iget-object v5, v0, Lcom/sec/internal/ims/sms/SmsServiceModule$2;->this$0:Lcom/sec/internal/ims/sms/SmsServiceModule;

    const/16 v7, 0x194

    const/4 v8, 0x0

    const/4 v9, 0x1

    const-string v6, "3"

    move v10, v3

    invoke-static/range {v5 .. v10}, Lcom/sec/internal/ims/sms/SmsServiceModule;->access$1100(Lcom/sec/internal/ims/sms/SmsServiceModule;Ljava/lang/String;ILjava/lang/String;ZI)V

    .line 397
    iget-object v5, v0, Lcom/sec/internal/ims/sms/SmsServiceModule$2;->this$0:Lcom/sec/internal/ims/sms/SmsServiceModule;

    invoke-virtual {v2}, Lcom/sec/internal/ims/sms/SmsEvent;->getMessageID()I

    move-result v7

    const/16 v8, 0x194

    invoke-virtual {v2}, Lcom/sec/internal/ims/sms/SmsEvent;->getContentType()Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x0

    iget-object v4, v0, Lcom/sec/internal/ims/sms/SmsServiceModule$2;->this$0:Lcom/sec/internal/ims/sms/SmsServiceModule;

    invoke-static {v4}, Lcom/sec/internal/ims/sms/SmsServiceModule;->access$1000(Lcom/sec/internal/ims/sms/SmsServiceModule;)I

    move-result v11

    move v6, v3

    invoke-static/range {v5 .. v11}, Lcom/sec/internal/ims/sms/SmsServiceModule;->access$1200(Lcom/sec/internal/ims/sms/SmsServiceModule;IIILjava/lang/String;[BI)V

    goto/16 :goto_3

    .line 399
    :cond_a
    iget-object v5, v0, Lcom/sec/internal/ims/sms/SmsServiceModule$2;->this$0:Lcom/sec/internal/ims/sms/SmsServiceModule;

    const/16 v7, 0x198

    const/4 v8, 0x0

    const/4 v9, 0x1

    const-string v6, "3"

    move v10, v3

    invoke-static/range {v5 .. v10}, Lcom/sec/internal/ims/sms/SmsServiceModule;->access$1100(Lcom/sec/internal/ims/sms/SmsServiceModule;Ljava/lang/String;ILjava/lang/String;ZI)V

    goto/16 :goto_3

    .line 401
    :cond_b
    invoke-virtual {v12}, Lcom/sec/internal/ims/util/Mno;->isSprint()Z

    move-result v4

    if-eqz v4, :cond_c

    iget-object v4, v0, Lcom/sec/internal/ims/sms/SmsServiceModule$2;->this$0:Lcom/sec/internal/ims/sms/SmsServiceModule;

    invoke-static {v4}, Lcom/sec/internal/ims/sms/SmsServiceModule;->access$1000(Lcom/sec/internal/ims/sms/SmsServiceModule;)I

    move-result v4

    iget-object v5, v0, Lcom/sec/internal/ims/sms/SmsServiceModule$2;->this$0:Lcom/sec/internal/ims/sms/SmsServiceModule;

    invoke-static {v5}, Lcom/sec/internal/ims/sms/SmsServiceModule;->access$1300(Lcom/sec/internal/ims/sms/SmsServiceModule;)I

    move-result v5

    if-lt v4, v5, :cond_c

    .line 402
    iget-object v5, v0, Lcom/sec/internal/ims/sms/SmsServiceModule$2;->this$0:Lcom/sec/internal/ims/sms/SmsServiceModule;

    const/16 v7, 0x321

    const/4 v8, 0x0

    const/4 v9, 0x1

    const-string v6, "3"

    move v10, v3

    invoke-static/range {v5 .. v10}, Lcom/sec/internal/ims/sms/SmsServiceModule;->access$1100(Lcom/sec/internal/ims/sms/SmsServiceModule;Ljava/lang/String;ILjava/lang/String;ZI)V

    .line 403
    iget-object v5, v0, Lcom/sec/internal/ims/sms/SmsServiceModule$2;->this$0:Lcom/sec/internal/ims/sms/SmsServiceModule;

    invoke-virtual {v2}, Lcom/sec/internal/ims/sms/SmsEvent;->getMessageID()I

    move-result v7

    const/16 v8, 0x321

    .line 404
    invoke-virtual {v2}, Lcom/sec/internal/ims/sms/SmsEvent;->getContentType()Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x0

    const/4 v11, -0x1

    .line 403
    move v6, v3

    invoke-static/range {v5 .. v11}, Lcom/sec/internal/ims/sms/SmsServiceModule;->access$1200(Lcom/sec/internal/ims/sms/SmsServiceModule;IIILjava/lang/String;[BI)V

    goto/16 :goto_3

    .line 406
    :cond_c
    invoke-static {}, Lcom/sec/internal/ims/sms/SmsServiceModule;->access$100()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v15}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 407
    iget-object v4, v0, Lcom/sec/internal/ims/sms/SmsServiceModule$2;->this$0:Lcom/sec/internal/ims/sms/SmsServiceModule;

    invoke-static {v4, v3}, Lcom/sec/internal/ims/sms/SmsServiceModule;->access$1400(Lcom/sec/internal/ims/sms/SmsServiceModule;I)Z

    move-result v4

    if-nez v4, :cond_d

    .line 408
    invoke-static {}, Lcom/sec/internal/ims/sms/SmsServiceModule;->access$100()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v14}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 409
    invoke-virtual {v2, v13}, Lcom/sec/internal/ims/sms/SmsEvent;->setReasonCode(I)V

    .line 410
    invoke-virtual {v2, v11}, Lcom/sec/internal/ims/sms/SmsEvent;->setRetryAfter(I)V

    .line 411
    iget-object v4, v0, Lcom/sec/internal/ims/sms/SmsServiceModule$2;->this$0:Lcom/sec/internal/ims/sms/SmsServiceModule;

    invoke-static {v4, v2}, Lcom/sec/internal/ims/sms/SmsServiceModule;->access$1500(Lcom/sec/internal/ims/sms/SmsServiceModule;Lcom/sec/internal/ims/sms/SmsEvent;)V

    .line 412
    goto/16 :goto_3

    .line 414
    :cond_d
    invoke-virtual {v2}, Lcom/sec/internal/ims/sms/SmsEvent;->getData()[B

    move-result-object v4

    .line 415
    .restart local v4    # "pdu":[B
    invoke-static {v4}, Lcom/sec/internal/ims/sms/GsmSmsUtil;->set3gppTPRD([B)V

    .line 416
    invoke-static {}, Lcom/sec/internal/ims/sms/SmsServiceModule;->access$100()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2}, Lcom/sec/internal/ims/sms/SmsEvent;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 417
    iget-object v5, v0, Lcom/sec/internal/ims/sms/SmsServiceModule$2;->this$0:Lcom/sec/internal/ims/sms/SmsServiceModule;

    invoke-static {v5}, Lcom/sec/internal/ims/sms/SmsServiceModule;->access$1600(Lcom/sec/internal/ims/sms/SmsServiceModule;)Lcom/sec/internal/ims/sms/ISmsServiceInterface;

    move-result-object v13

    invoke-virtual {v2}, Lcom/sec/internal/ims/sms/SmsEvent;->getSmscAddr()Ljava/lang/String;

    move-result-object v14

    .line 418
    invoke-virtual {v2}, Lcom/sec/internal/ims/sms/SmsEvent;->getLocalUri()Ljava/lang/String;

    move-result-object v15

    .line 419
    invoke-virtual {v2}, Lcom/sec/internal/ims/sms/SmsEvent;->getContentType()Ljava/lang/String;

    move-result-object v5

    const/16 v18, 0x0

    const/16 v19, 0x0

    .line 420
    invoke-virtual {v2}, Lcom/sec/internal/ims/sms/SmsEvent;->getMessageID()I

    move-result v20

    .line 421
    invoke-virtual {v2}, Lcom/sec/internal/ims/sms/SmsEvent;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v7

    if-eqz v7, :cond_e

    .line 422
    invoke-virtual {v2}, Lcom/sec/internal/ims/sms/SmsEvent;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v7

    move/from16 v21, v7

    goto :goto_2

    :cond_e
    const/16 v21, 0x0

    .line 417
    :goto_2
    move-object/from16 v16, v5

    move-object/from16 v17, v4

    invoke-interface/range {v13 .. v21}, Lcom/sec/internal/ims/sms/ISmsServiceInterface;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[BZLjava/lang/String;II)V

    .line 423
    invoke-virtual {v2, v10}, Lcom/sec/internal/ims/sms/SmsEvent;->setState(I)V

    .line 424
    iget-object v5, v0, Lcom/sec/internal/ims/sms/SmsServiceModule$2;->this$0:Lcom/sec/internal/ims/sms/SmsServiceModule;

    invoke-static {v5}, Lcom/sec/internal/ims/sms/SmsServiceModule;->access$1700(Lcom/sec/internal/ims/sms/SmsServiceModule;)Landroid/os/Handler;

    move-result-object v5

    if-eqz v5, :cond_f

    .line 425
    iget-object v5, v0, Lcom/sec/internal/ims/sms/SmsServiceModule$2;->this$0:Lcom/sec/internal/ims/sms/SmsServiceModule;

    invoke-static {v5}, Lcom/sec/internal/ims/sms/SmsServiceModule;->access$1700(Lcom/sec/internal/ims/sms/SmsServiceModule;)Landroid/os/Handler;

    move-result-object v5

    iget-object v7, v0, Lcom/sec/internal/ims/sms/SmsServiceModule$2;->this$0:Lcom/sec/internal/ims/sms/SmsServiceModule;

    .line 426
    invoke-static {v7}, Lcom/sec/internal/ims/sms/SmsServiceModule;->access$1700(Lcom/sec/internal/ims/sms/SmsServiceModule;)Landroid/os/Handler;

    move-result-object v7

    invoke-virtual {v7, v6, v2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v6

    .line 425
    invoke-virtual {v5, v6, v8, v9}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 429
    :cond_f
    iget-object v5, v0, Lcom/sec/internal/ims/sms/SmsServiceModule$2;->this$0:Lcom/sec/internal/ims/sms/SmsServiceModule;

    invoke-static {v5}, Lcom/sec/internal/ims/sms/SmsServiceModule;->access$800(Lcom/sec/internal/ims/sms/SmsServiceModule;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v5

    invoke-virtual {v2}, Lcom/sec/internal/ims/sms/SmsEvent;->getMessageID()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 430
    iget-object v5, v0, Lcom/sec/internal/ims/sms/SmsServiceModule$2;->this$0:Lcom/sec/internal/ims/sms/SmsServiceModule;

    invoke-static {v5}, Lcom/sec/internal/ims/sms/SmsServiceModule;->access$1008(Lcom/sec/internal/ims/sms/SmsServiceModule;)I

    .line 432
    .end local v4    # "pdu":[B
    goto :goto_3

    .line 387
    :cond_10
    invoke-static {}, Lcom/sec/internal/ims/sms/SmsServiceModule;->access$100()Ljava/lang/String;

    move-result-object v4

    const-string v5, "message not process:STATE_TIMEOUT"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 388
    nop

    .line 470
    :goto_3
    return-void
.end method
