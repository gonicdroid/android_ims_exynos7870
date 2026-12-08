.class public Lcom/sec/internal/ims/aec/receiver/fcm/FcmPushMessageListener;
.super Ljava/lang/Object;
.source "FcmPushMessageListener.java"

# interfaces
.implements Lcom/sec/internal/ims/entitlement/fcm/IFcmEventListener;


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 13
    const-class v0, Lcom/sec/internal/ims/aec/receiver/fcm/FcmPushMessageListener;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/aec/receiver/fcm/FcmPushMessageListener;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMessageReceived(Landroid/content/Context;Ljava/lang/String;Ljava/util/Map;)V
    .locals 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "from"    # Ljava/lang/String;
    .param p3, "data"    # Ljava/util/Map;

    .line 17
    sget-object v0, Lcom/sec/internal/ims/aec/receiver/fcm/FcmPushMessageListener;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onMessageReceived: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " from "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/aec/util/AECLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 19
    new-instance v0, Lcom/sec/internal/ims/aec/receiver/fcm/FcmPushMessageParser;

    invoke-direct {v0}, Lcom/sec/internal/ims/aec/receiver/fcm/FcmPushMessageParser;-><init>()V

    .line 21
    .local v0, "parser":Lcom/sec/internal/ims/aec/receiver/fcm/FcmPushMessageParser;
    :try_start_0
    invoke-virtual {v0, p2, p3}, Lcom/sec/internal/ims/aec/receiver/fcm/FcmPushMessageParser;->parserPushMessage(Ljava/lang/String;Ljava/util/Map;)Lcom/sec/internal/ims/aec/receiver/fcm/FcmPushMessage;

    move-result-object v1

    .line 22
    .local v1, "pushMessage":Lcom/sec/internal/ims/aec/receiver/fcm/FcmPushMessage;
    if-eqz v1, :cond_0

    .line 23
    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/aec/receiver/fcm/FcmPushMessage;->broadcastPushMessage(Landroid/content/Context;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 27
    .end local v1    # "pushMessage":Lcom/sec/internal/ims/aec/receiver/fcm/FcmPushMessage;
    :cond_0
    goto :goto_0

    .line 25
    :catch_0
    move-exception v1

    .line 26
    .local v1, "e":Lorg/json/JSONException;
    sget-object v3, Lcom/sec/internal/ims/aec/receiver/fcm/FcmPushMessageListener;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/sec/internal/ims/aec/util/AECLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 28
    .end local v1    # "e":Lorg/json/JSONException;
    :goto_0
    return-void
.end method
