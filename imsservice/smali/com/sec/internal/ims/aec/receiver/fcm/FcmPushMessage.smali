.class public Lcom/sec/internal/ims/aec/receiver/fcm/FcmPushMessage;
.super Ljava/lang/Object;
.source "FcmPushMessage.java"


# instance fields
.field private filterStr:[Ljava/lang/String;

.field private mApp:Ljava/lang/String;

.field private mFrom:Ljava/lang/String;

.field private mTimestamp:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    const-string v0, ""

    iput-object v0, p0, Lcom/sec/internal/ims/aec/receiver/fcm/FcmPushMessage;->mApp:Ljava/lang/String;

    .line 15
    iput-object v0, p0, Lcom/sec/internal/ims/aec/receiver/fcm/FcmPushMessage;->mFrom:Ljava/lang/String;

    .line 16
    iput-object v0, p0, Lcom/sec/internal/ims/aec/receiver/fcm/FcmPushMessage;->mTimestamp:Ljava/lang/String;

    .line 18
    const-string v0, "\""

    const-string v1, "\\["

    const-string v2, "\\]"

    const-string v3, "app="

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/aec/receiver/fcm/FcmPushMessage;->filterStr:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected broadcastPushMessage(Landroid/content/Context;)V
    .locals 4
    .param p1, "context"    # Landroid/content/Context;

    .line 36
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 37
    .local v0, "pushMessage":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v1, p0, Lcom/sec/internal/ims/aec/receiver/fcm/FcmPushMessage;->mApp:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/aec/receiver/fcm/FcmPushMessage;->mFrom:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 38
    iget-object v1, p0, Lcom/sec/internal/ims/aec/receiver/fcm/FcmPushMessage;->mFrom:Ljava/lang/String;

    const-string v2, "from"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    iget-object v1, p0, Lcom/sec/internal/ims/aec/receiver/fcm/FcmPushMessage;->mApp:Ljava/lang/String;

    const-string v2, "app"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 40
    iget-object v1, p0, Lcom/sec/internal/ims/aec/receiver/fcm/FcmPushMessage;->mTimestamp:Ljava/lang/String;

    const-string/jumbo v2, "timestamp"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.sec.imsservice.aec.action.RECIEVED_PUSH_MESSAGE"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 43
    .local v1, "intent":Landroid/content/Intent;
    move-object v2, v0

    check-cast v2, Ljava/io/Serializable;

    const-string/jumbo v3, "push_message"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 44
    invoke-virtual {p1, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 46
    .end local v1    # "intent":Landroid/content/Intent;
    :cond_0
    return-void
.end method

.method protected setPushMessageApp(Ljava/lang/String;)V
    .locals 6
    .param p1, "app"    # Ljava/lang/String;

    .line 21
    const-string v0, "&"

    const-string v1, ","

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/aec/receiver/fcm/FcmPushMessage;->mApp:Ljava/lang/String;

    .line 22
    iget-object v0, p0, Lcom/sec/internal/ims/aec/receiver/fcm/FcmPushMessage;->filterStr:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 23
    .local v3, "filter":Ljava/lang/String;
    iget-object v4, p0, Lcom/sec/internal/ims/aec/receiver/fcm/FcmPushMessage;->mApp:Ljava/lang/String;

    const-string v5, ""

    invoke-virtual {v4, v3, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/sec/internal/ims/aec/receiver/fcm/FcmPushMessage;->mApp:Ljava/lang/String;

    .line 22
    .end local v3    # "filter":Ljava/lang/String;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 25
    :cond_0
    return-void
.end method

.method protected setPushMessageFrom(Ljava/lang/String;)V
    .locals 0
    .param p1, "from"    # Ljava/lang/String;

    .line 28
    iput-object p1, p0, Lcom/sec/internal/ims/aec/receiver/fcm/FcmPushMessage;->mFrom:Ljava/lang/String;

    .line 29
    return-void
.end method

.method protected setPushMessageTimeStamp(Ljava/lang/String;)V
    .locals 0
    .param p1, "timestamp"    # Ljava/lang/String;

    .line 32
    iput-object p1, p0, Lcom/sec/internal/ims/aec/receiver/fcm/FcmPushMessage;->mTimestamp:Ljava/lang/String;

    .line 33
    return-void
.end method
