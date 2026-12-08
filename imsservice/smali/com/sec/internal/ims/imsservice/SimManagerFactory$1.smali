.class Lcom/sec/internal/ims/imsservice/SimManagerFactory$1;
.super Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;
.source "SimManagerFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/imsservice/SimManagerFactory;->createInstance(Landroid/os/Looper;Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 89
    invoke-direct {p0}, Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onSubscriptionsChanged()V
    .locals 9

    .line 92
    const/4 v0, 0x0

    .line 93
    .local v0, "doNotify":Z
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->access$000()Landroid/telephony/SubscriptionManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/SubscriptionManager;->getActiveSubscriptionInfoList()Ljava/util/List;

    move-result-object v1

    .line 94
    .local v1, "subInfoList":Ljava/util/List;, "Ljava/util/List<Landroid/telephony/SubscriptionInfo;>;"
    const-string v2, "SimManagerFactory"

    if-nez v1, :cond_0

    .line 95
    const-string/jumbo v3, "subInfoList is null"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 96
    return-void

    .line 98
    :cond_0
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/telephony/SubscriptionInfo;

    .line 99
    .local v4, "subInfo":Landroid/telephony/SubscriptionInfo;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "onSubscriptionsChanged: subInfo="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->access$100()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/internal/ims/imsservice/SimManager;

    .line 106
    .local v6, "manager":Lcom/sec/internal/ims/imsservice/SimManager;
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v7

    invoke-virtual {v4}, Landroid/telephony/SubscriptionInfo;->getSimSlotIndex()I

    move-result v8

    if-ne v7, v8, :cond_2

    .line 107
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/SimManager;->getSubscriptionId()I

    move-result v7

    invoke-virtual {v4}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v8

    if-eq v7, v8, :cond_1

    .line 108
    const/4 v0, 0x1

    .line 109
    invoke-virtual {v6, v4}, Lcom/sec/internal/ims/imsservice/SimManager;->setSubscriptionInfo(Landroid/telephony/SubscriptionInfo;)V

    goto :goto_2

    .line 111
    :cond_1
    const-string v7, "Do not notify: SubId is not changed."

    invoke-static {v2, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 114
    .end local v6    # "manager":Lcom/sec/internal/ims/imsservice/SimManager;
    :cond_2
    :goto_2
    goto :goto_1

    .line 115
    :cond_3
    if-eqz v0, :cond_4

    .line 116
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->access$200()Lcom/sec/internal/ims/util/RegistrantList;

    move-result-object v5

    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 118
    .end local v4    # "subInfo":Landroid/telephony/SubscriptionInfo;
    :cond_4
    goto :goto_0

    .line 120
    :cond_5
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->access$000()Landroid/telephony/SubscriptionManager;

    move-result-object v3

    invoke-static {v3}, Lcom/sec/ims/extensions/Extensions$SubscriptionManager;->getDefaultDataPhoneId(Landroid/telephony/SubscriptionManager;)I

    move-result v3

    .line 121
    .local v3, "phoneId":I
    invoke-static {}, Lcom/sec/ims/extensions/Extensions$SubscriptionManager;->getDefaultDataSubscriptionId()I

    move-result v4

    .line 123
    .local v4, "subId":I
    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->isValidSimSlot(I)Z

    move-result v5

    if-eqz v5, :cond_8

    if-ltz v4, :cond_8

    .line 124
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->access$300()I

    move-result v5

    if-ne v5, v3, :cond_6

    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->access$400()I

    move-result v5

    if-eq v5, v4, :cond_8

    .line 125
    :cond_6
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Data subsciption changed: subId="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", slot="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 127
    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->access$302(I)I

    .line 128
    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->access$402(I)I

    .line 130
    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v5

    .line 131
    .local v5, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    if-nez v5, :cond_7

    .line 132
    const-string v6, "SimManagerMainInstance is not exist. Do not notify."

    invoke-static {v2, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 133
    return-void

    .line 135
    :cond_7
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->access$300()I

    move-result v2

    invoke-virtual {v5, v2}, Lcom/sec/internal/ims/imsservice/SimManager;->notifyDDSChanged(I)V

    .line 137
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->access$500()Z

    move-result v2

    if-eqz v2, :cond_8

    .line 138
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->access$600()Lcom/sec/internal/ims/util/RegistrantList;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/RegistrantList;->notifyRegistrants()V

    .line 141
    .end local v5    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    :cond_8
    return-void
.end method
