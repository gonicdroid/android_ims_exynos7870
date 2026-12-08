.class Lcom/sec/internal/ims/ss/UtServiceModule$PdnIntentReceiver;
.super Landroid/content/BroadcastReceiver;
.source "UtServiceModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/ss/UtServiceModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PdnIntentReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/ss/UtServiceModule;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/ss/UtServiceModule;)V
    .locals 0

    .line 4326
    iput-object p1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$PdnIntentReceiver;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/ss/UtServiceModule;Lcom/sec/internal/ims/ss/UtServiceModule$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule;
    .param p2, "x1"    # Lcom/sec/internal/ims/ss/UtServiceModule$1;

    .line 4326
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule$PdnIntentReceiver;-><init>(Lcom/sec/internal/ims/ss/UtServiceModule;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 9
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 4330
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 4331
    .local v0, "action":Ljava/lang/String;
    sget-object v1, Lcom/sec/ims/extensions/TelephonyManagerExt;->ACTION_PRECISE_DATA_CONNECTION_STATE_CHANGED:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 4332
    const-string v1, "apnType"

    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 4333
    .local v1, "apnType":Ljava/lang/String;
    const/4 v2, -0x1

    const-string v3, "failCause"

    invoke-virtual {p2, v3, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    .line 4334
    .local v3, "failCause":I
    const/4 v4, 0x0

    const-string/jumbo v5, "state"

    invoke-virtual {p2, v5, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v5

    .line 4336
    .local v5, "state":I
    const-string/jumbo v6, "xcap"

    invoke-virtual {v6, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_0

    .line 4337
    return-void

    .line 4338
    :cond_0
    const-string v6, "UtServiceModule"

    if-eq v3, v2, :cond_4

    const/16 v7, 0xe

    if-eq v3, v7, :cond_4

    const v7, 0x10001

    if-ne v3, v7, :cond_1

    goto :goto_0

    .line 4343
    :cond_1
    if-ne v5, v2, :cond_5

    .line 4344
    const-string/jumbo v2, "subscription"

    invoke-virtual {p2, v2, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 4345
    .local v2, "subId":I
    invoke-static {v2}, Lcom/sec/internal/ims/config/ImsUtil;->getSlotId(I)I

    move-result v4

    .line 4347
    .local v4, "phoneId":I
    if-ltz v4, :cond_2

    const/4 v7, 0x1

    if-le v4, v7, :cond_3

    .line 4348
    :cond_2
    const-string/jumbo v7, "phoneId is wrong: get defaultPhoneId"

    invoke-static {v6, v7}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 4349
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v4

    .line 4352
    :cond_3
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "ACTION_PRECISE_DATA_CONNECTION_STATE_CHANGED: apnType = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " failCause = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " phoneId = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " subId = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " state = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 4355
    iget-object v6, p0, Lcom/sec/internal/ims/ss/UtServiceModule$PdnIntentReceiver;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-static {v6}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$100(Lcom/sec/internal/ims/ss/UtServiceModule;)Ljava/util/HashMap;

    move-result-object v6

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v6, v3, v5}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->handlePdnIntent(II)V

    goto :goto_1

    .line 4339
    .end local v2    # "subId":I
    .end local v4    # "phoneId":I
    :cond_4
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ACTION_PRECISE_DATA_CONNECTION_STATE_CHANGED: throw out this reason: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v6, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 4340
    return-void

    .line 4358
    .end local v1    # "apnType":Ljava/lang/String;
    .end local v3    # "failCause":I
    .end local v5    # "state":I
    :cond_5
    :goto_1
    return-void
.end method
