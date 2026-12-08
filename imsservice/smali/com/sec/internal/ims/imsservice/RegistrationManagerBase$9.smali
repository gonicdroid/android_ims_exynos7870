.class Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$9;
.super Landroid/content/BroadcastReceiver;
.source "RegistrationManagerBase.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    .line 8426
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$9;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 9
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 8429
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 8430
    .local v0, "action":Ljava/lang/String;
    const/4 v1, -0x1

    const-string/jumbo v2, "subscription"

    invoke-virtual {p2, v2, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 8432
    .local v2, "subId":I
    if-gez v2, :cond_0

    .line 8433
    const/4 v2, 0x0

    .line 8435
    :cond_0
    invoke-static {v2}, Lcom/sec/internal/ims/config/ImsUtil;->getSlotId(I)I

    move-result v3

    .line 8436
    .local v3, "phoneId":I
    const-string v4, ""

    .line 8437
    .local v4, "failReason":Ljava/lang/String;
    const/4 v5, 0x0

    .line 8439
    .local v5, "needHandlePdnFail":Z
    const-string v6, "com.samsung.intent.action.ACTION_NO_IMS_APN"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 8440
    const-string v4, "NO_IMS_APN"

    .line 8441
    const/4 v5, 0x1

    goto :goto_0

    .line 8442
    :cond_1
    sget-object v6, Lcom/sec/ims/extensions/TelephonyManagerExt;->ACTION_PRECISE_DATA_CONNECTION_STATE_CHANGED:Ljava/lang/String;

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 8443
    const-string v6, "apnType"

    invoke-virtual {p2, v6}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 8444
    .local v6, "apnType":Ljava/lang/String;
    const-string v7, "ims"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_2

    .line 8445
    return-void

    .line 8448
    :cond_2
    const-string v7, "failCause"

    invoke-virtual {p2, v7, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 8451
    .local v1, "failCause":I
    if-nez v1, :cond_3

    .line 8452
    return-void

    .line 8455
    :cond_3
    invoke-static {v1}, Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;->valueOf(I)Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;->toString()Ljava/lang/String;

    move-result-object v4

    .line 8456
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_4

    .line 8457
    return-void

    .line 8459
    :cond_4
    const/4 v5, 0x1

    .line 8461
    .end local v1    # "failCause":I
    .end local v6    # "apnType":Ljava/lang/String;
    :cond_5
    :goto_0
    if-eqz v5, :cond_8

    .line 8462
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Received Intent : "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " apnType : ims, failReason\t: "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " subId : "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v6, "RegiMgrBase"

    invoke-static {v6, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 8465
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$9;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    iget-object v1, v1, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "PDN Fail : ims("

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ")"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v3, v7}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 8466
    if-ltz v3, :cond_6

    const/4 v1, 0x1

    if-le v3, v1, :cond_7

    .line 8467
    :cond_6
    const-string/jumbo v1, "phoneId is wrong: get defaultPhoneId"

    invoke-static {v6, v1}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 8468
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v1

    move v3, v1

    .line 8470
    :cond_7
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$9;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    const/16 v6, 0x81

    const/4 v7, 0x0

    invoke-virtual {v1, v6, v3, v7, v4}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v6

    invoke-virtual {v1, v6}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->sendMessage(Landroid/os/Message;)Z

    .line 8472
    :cond_8
    return-void
.end method
