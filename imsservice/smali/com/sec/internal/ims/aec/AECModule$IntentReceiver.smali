.class Lcom/sec/internal/ims/aec/AECModule$IntentReceiver;
.super Landroid/content/BroadcastReceiver;
.source "AECModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/aec/AECModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "IntentReceiver"
.end annotation


# instance fields
.field private mIntentFilter:Landroid/content/IntentFilter;

.field final synthetic this$0:Lcom/sec/internal/ims/aec/AECModule;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/aec/AECModule;)V
    .locals 1

    .line 552
    iput-object p1, p0, Lcom/sec/internal/ims/aec/AECModule$IntentReceiver;->this$0:Lcom/sec/internal/ims/aec/AECModule;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 553
    new-instance p1, Landroid/content/IntentFilter;

    invoke-direct {p1}, Landroid/content/IntentFilter;-><init>()V

    iput-object p1, p0, Lcom/sec/internal/ims/aec/AECModule$IntentReceiver;->mIntentFilter:Landroid/content/IntentFilter;

    .line 554
    iget-object p1, p0, Lcom/sec/internal/ims/aec/AECModule$IntentReceiver;->mIntentFilter:Landroid/content/IntentFilter;

    const-string v0, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 555
    iget-object p1, p0, Lcom/sec/internal/ims/aec/AECModule$IntentReceiver;->mIntentFilter:Landroid/content/IntentFilter;

    const-string v0, "android.net.conn.INET_CONDITION_ACTION"

    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 556
    iget-object p1, p0, Lcom/sec/internal/ims/aec/AECModule$IntentReceiver;->mIntentFilter:Landroid/content/IntentFilter;

    const-string v0, "android.intent.action.SIM_STATE_CHANGED"

    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 557
    iget-object p1, p0, Lcom/sec/internal/ims/aec/AECModule$IntentReceiver;->mIntentFilter:Landroid/content/IntentFilter;

    const-string v0, "com.sec.imsservice.aec.action.READY_PUSH_TOKEN"

    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 558
    iget-object p1, p0, Lcom/sec/internal/ims/aec/AECModule$IntentReceiver;->mIntentFilter:Landroid/content/IntentFilter;

    const-string v0, "com.sec.imsservice.aec.action.RECIEVED_PUSH_MESSAGE"

    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 559
    return-void
.end method


# virtual methods
.method public getIntentFilter()Landroid/content/IntentFilter;
    .locals 1

    .line 562
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECModule$IntentReceiver;->mIntentFilter:Landroid/content/IntentFilter;

    return-object v0
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 10
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 567
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, 0x4

    const/4 v3, 0x3

    const/4 v4, -0x1

    const/4 v5, 0x0

    const/4 v6, 0x2

    const/4 v7, 0x1

    sparse-switch v1, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v1, "com.sec.imsservice.aec.action.READY_PUSH_TOKEN"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v3

    goto :goto_1

    :sswitch_1
    const-string v1, "android.net.conn.INET_CONDITION_ACTION"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v7

    goto :goto_1

    :sswitch_2
    const-string v1, "android.intent.action.SIM_STATE_CHANGED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v6

    goto :goto_1

    :sswitch_3
    const-string v1, "com.sec.imsservice.aec.action.RECIEVED_PUSH_MESSAGE"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v2

    goto :goto_1

    :sswitch_4
    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v5

    goto :goto_1

    :goto_0
    move v0, v4

    :goto_1
    const-wide/16 v8, 0x0

    if-eqz v0, :cond_7

    if-eq v0, v7, :cond_7

    if-eq v0, v6, :cond_4

    if-eq v0, v3, :cond_2

    if-eq v0, v2, :cond_1

    goto/16 :goto_3

    .line 599
    :cond_1
    nop

    .line 600
    const-string/jumbo v0, "push_message"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    .line 601
    .local v0, "msg":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECModule$IntentReceiver;->this$0:Lcom/sec/internal/ims/aec/AECModule;

    invoke-static {v1, v0}, Lcom/sec/internal/ims/aec/AECModule;->access$400(Lcom/sec/internal/ims/aec/AECModule;Ljava/util/Map;)V

    .line 602
    goto/16 :goto_3

    .line 589
    .end local v0    # "msg":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    :cond_2
    const-string/jumbo v0, "senderid"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 590
    .local v0, "senderId":Ljava/lang/String;
    const-string/jumbo v1, "token"

    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 591
    .local v1, "token":Ljava/lang/String;
    const-string v2, "error"

    invoke-virtual {p2, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 592
    .local v2, "errorType":Ljava/lang/String;
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_3

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 593
    iget-object v3, p0, Lcom/sec/internal/ims/aec/AECModule$IntentReceiver;->this$0:Lcom/sec/internal/ims/aec/AECModule;

    invoke-static {v3, v0, v1}, Lcom/sec/internal/ims/aec/AECModule;->access$200(Lcom/sec/internal/ims/aec/AECModule;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    .line 595
    :cond_3
    iget-object v3, p0, Lcom/sec/internal/ims/aec/AECModule$IntentReceiver;->this$0:Lcom/sec/internal/ims/aec/AECModule;

    invoke-static {v3, v0, v2}, Lcom/sec/internal/ims/aec/AECModule;->access$300(Lcom/sec/internal/ims/aec/AECModule;Ljava/lang/String;Ljava/lang/String;)V

    .line 597
    goto :goto_3

    .line 573
    .end local v0    # "senderId":Ljava/lang/String;
    .end local v1    # "token":Ljava/lang/String;
    .end local v2    # "errorType":Ljava/lang/String;
    :cond_4
    const-string/jumbo v0, "rebroadcastOnUnlock"

    invoke-virtual {p2, v0, v5}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    .line 574
    .local v0, "rebroadcast":Z
    const-string/jumbo v1, "phone"

    invoke-virtual {p2, v1, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 575
    .local v1, "phoneId":I
    const-string/jumbo v2, "ss"

    invoke-virtual {p2, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 577
    .local v2, "iccState":Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/aec/AECModule$IntentReceiver;->this$0:Lcom/sec/internal/ims/aec/AECModule;

    invoke-static {v3}, Lcom/sec/internal/ims/aec/AECModule;->access$100(Lcom/sec/internal/ims/aec/AECModule;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v0, :cond_5

    const-string v5, "Rebroadcasting "

    goto :goto_2

    :cond_5
    const-string v5, "Broadcasting "

    :goto_2
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "ACTION_SIM_STATE_CHANGED ["

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "]"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4, v1}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 580
    if-nez v0, :cond_8

    .line 581
    const-string v3, "LOADED"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 582
    iget-object v3, p0, Lcom/sec/internal/ims/aec/AECModule$IntentReceiver;->this$0:Lcom/sec/internal/ims/aec/AECModule;

    const-wide/16 v4, 0x7d0

    invoke-static {v3, v7, v1, v4, v5}, Lcom/sec/internal/ims/aec/AECModule;->access$000(Lcom/sec/internal/ims/aec/AECModule;IIJ)V

    goto :goto_3

    .line 583
    :cond_6
    const-string v3, "ABSENT"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 584
    iget-object v3, p0, Lcom/sec/internal/ims/aec/AECModule$IntentReceiver;->this$0:Lcom/sec/internal/ims/aec/AECModule;

    invoke-static {v3, v6, v1, v8, v9}, Lcom/sec/internal/ims/aec/AECModule;->access$000(Lcom/sec/internal/ims/aec/AECModule;IIJ)V

    goto :goto_3

    .line 570
    .end local v0    # "rebroadcast":Z
    .end local v1    # "phoneId":I
    .end local v2    # "iccState":Ljava/lang/String;
    :cond_7
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECModule$IntentReceiver;->this$0:Lcom/sec/internal/ims/aec/AECModule;

    const/4 v1, 0x7

    invoke-static {v0, v1, v4, v8, v9}, Lcom/sec/internal/ims/aec/AECModule;->access$000(Lcom/sec/internal/ims/aec/AECModule;IIJ)V

    .line 571
    nop

    .line 606
    :cond_8
    :goto_3
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x45e5283a -> :sswitch_4
        -0x2ce4bcb3 -> :sswitch_3
        -0xdb21ee7 -> :sswitch_2
        0x2524f753 -> :sswitch_1
        0x53a9021b -> :sswitch_0
    .end sparse-switch
.end method
