.class public Lcom/sec/internal/ims/aec/receiver/fcm/FcmPushMessageParser;
.super Ljava/lang/Object;
.source "FcmPushMessageParser.java"


# static fields
.field private static final PUSH_MESSAGE:Ljava/lang/String; = "data"

.field private static final PUSH_MESSAGE_APP:Ljava/lang/String; = "app"

.field private static final PUSH_MESSAGE_TIMESTAMP:Ljava/lang/String; = "timestamp"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public parserPushMessage(Ljava/lang/String;Ljava/util/Map;)Lcom/sec/internal/ims/aec/receiver/fcm/FcmPushMessage;
    .locals 5
    .param p1, "from"    # Ljava/lang/String;
    .param p2, "data"    # Ljava/util/Map;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 14
    new-instance v0, Lcom/sec/internal/ims/aec/receiver/fcm/FcmPushMessage;

    invoke-direct {v0}, Lcom/sec/internal/ims/aec/receiver/fcm/FcmPushMessage;-><init>()V

    .line 16
    .local v0, "pushMessage":Lcom/sec/internal/ims/aec/receiver/fcm/FcmPushMessage;
    const-string v1, "data"

    invoke-interface {p2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const-string/jumbo v3, "timestamp"

    const-string v4, "app"

    if-eqz v2, :cond_0

    .line 17
    new-instance v2, Lorg/json/JSONObject;

    invoke-interface {p2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    move-object v1, v2

    .line 18
    .local v1, "message":Lorg/json/JSONObject;
    const-string v2, ""

    invoke-virtual {v1, v4, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/aec/receiver/fcm/FcmPushMessage;->setPushMessageApp(Ljava/lang/String;)V

    .line 19
    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/aec/receiver/fcm/FcmPushMessage;->setPushMessageTimeStamp(Ljava/lang/String;)V

    .line 20
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/aec/receiver/fcm/FcmPushMessage;->setPushMessageFrom(Ljava/lang/String;)V

    .line 21
    .end local v1    # "message":Lorg/json/JSONObject;
    goto :goto_0

    .line 22
    :cond_0
    invoke-interface {p2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-interface {p2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 23
    invoke-interface {p2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/aec/receiver/fcm/FcmPushMessage;->setPushMessageApp(Ljava/lang/String;)V

    .line 24
    invoke-interface {p2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/aec/receiver/fcm/FcmPushMessage;->setPushMessageTimeStamp(Ljava/lang/String;)V

    .line 25
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/aec/receiver/fcm/FcmPushMessage;->setPushMessageFrom(Ljava/lang/String;)V

    .line 29
    :cond_1
    :goto_0
    return-object v0
.end method
