.class Lcom/sec/internal/ims/imsservice/SimManagerFactory$2;
.super Landroid/content/BroadcastReceiver;
.source "SimManagerFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/SimManagerFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 202
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 205
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 207
    .local v0, "action":Ljava/lang/String;
    const-string v1, "android.intent.action.ACTION_DEFAULT_DATA_SUBSCRIPTION_CHANGED"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 208
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->access$000()Landroid/telephony/SubscriptionManager;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/ims/extensions/Extensions$SubscriptionManager;->getDefaultDataPhoneId(Landroid/telephony/SubscriptionManager;)I

    move-result v1

    .line 209
    .local v1, "phoneId":I
    invoke-static {}, Lcom/sec/ims/extensions/Extensions$SubscriptionManager;->getDefaultDataSubscriptionId()I

    move-result v2

    .line 211
    .local v2, "subId":I
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "DDS change intent received: subId="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", slot="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "SimManagerFactory"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 212
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->isValidSimSlot(I)Z

    move-result v3

    if-eqz v3, :cond_1

    if-ltz v2, :cond_1

    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->access$300()I

    move-result v3

    if-eq v3, v1, :cond_1

    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->access$400()I

    move-result v3

    if-ne v3, v2, :cond_0

    goto :goto_0

    .line 217
    :cond_0
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->access$302(I)I

    .line 218
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->access$402(I)I

    .line 219
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->access$500()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 220
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->access$600()Lcom/sec/internal/ims/util/RegistrantList;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/util/RegistrantList;->notifyRegistrants()V

    goto :goto_1

    .line 213
    :cond_1
    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Current default subId="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->access$400()I

    move-result v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " slot="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 214
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->access$300()I

    move-result v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 213
    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 215
    return-void

    .line 223
    .end local v1    # "phoneId":I
    .end local v2    # "subId":I
    :cond_2
    :goto_1
    return-void
.end method
