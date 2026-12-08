.class public Lcom/sec/internal/ims/entitlement/fcm/FcmHandler;
.super Ljava/lang/Object;
.source "FcmHandler.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private mFcmEventListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/entitlement/fcm/IFcmEventListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 12
    const-class v0, Lcom/sec/internal/ims/entitlement/fcm/FcmHandler;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/fcm/FcmHandler;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/fcm/FcmHandler;->mFcmEventListeners:Ljava/util/List;

    .line 16
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/fcm/FcmHandler;->mFcmEventListeners:Ljava/util/List;

    .line 17
    return-void
.end method


# virtual methods
.method public onMessageReceived(Landroid/content/Context;Ljava/lang/String;Ljava/util/Map;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "from"    # Ljava/lang/String;
    .param p3, "data"    # Ljava/util/Map;

    .line 20
    sget-object v0, Lcom/sec/internal/ims/entitlement/fcm/FcmHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onMessageReceived: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " from "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 22
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/fcm/FcmHandler;->mFcmEventListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/entitlement/fcm/IFcmEventListener;

    .line 23
    .local v1, "listener":Lcom/sec/internal/ims/entitlement/fcm/IFcmEventListener;
    invoke-interface {v1, p1, p2, p3}, Lcom/sec/internal/ims/entitlement/fcm/IFcmEventListener;->onMessageReceived(Landroid/content/Context;Ljava/lang/String;Ljava/util/Map;)V

    .line 24
    .end local v1    # "listener":Lcom/sec/internal/ims/entitlement/fcm/IFcmEventListener;
    goto :goto_0

    .line 25
    :cond_0
    return-void
.end method

.method public registerFcmEventListener(Lcom/sec/internal/ims/entitlement/fcm/IFcmEventListener;)V
    .locals 1
    .param p1, "fcmEventListener"    # Lcom/sec/internal/ims/entitlement/fcm/IFcmEventListener;

    .line 28
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/fcm/FcmHandler;->mFcmEventListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 29
    return-void
.end method

.method public unRegisterFcmEventListener(Lcom/sec/internal/ims/entitlement/fcm/IFcmEventListener;)V
    .locals 1
    .param p1, "fcmEventListener"    # Lcom/sec/internal/ims/entitlement/fcm/IFcmEventListener;

    .line 32
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/fcm/FcmHandler;->mFcmEventListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 33
    return-void
.end method
