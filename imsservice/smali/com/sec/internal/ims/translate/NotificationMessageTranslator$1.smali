.class Lcom/sec/internal/ims/translate/NotificationMessageTranslator$1;
.super Ljava/lang/Object;
.source "NotificationMessageTranslator.java"

# interfaces
.implements Lcom/sec/internal/ims/euc/data/resip/IEucNotification;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/translate/NotificationMessageTranslator;->translate(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/NotificationMessage;)Lcom/sec/internal/ims/euc/data/resip/IEucNotification;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/translate/NotificationMessageTranslator;

.field final synthetic val$collector:Lcom/sec/internal/ims/translate/NotificationMessageTranslator$EucMessageDataCollector;

.field final synthetic val$fromHeader:Lcom/sec/ims/util/ImsUri;

.field final synthetic val$ownIdentity:Ljava/lang/String;

.field final synthetic val$value:Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/NotificationMessage;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/translate/NotificationMessageTranslator;Lcom/sec/internal/ims/translate/NotificationMessageTranslator$EucMessageDataCollector;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/NotificationMessage;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/translate/NotificationMessageTranslator;

    .line 85
    iput-object p1, p0, Lcom/sec/internal/ims/translate/NotificationMessageTranslator$1;->this$0:Lcom/sec/internal/ims/translate/NotificationMessageTranslator;

    iput-object p2, p0, Lcom/sec/internal/ims/translate/NotificationMessageTranslator$1;->val$collector:Lcom/sec/internal/ims/translate/NotificationMessageTranslator$EucMessageDataCollector;

    iput-object p3, p0, Lcom/sec/internal/ims/translate/NotificationMessageTranslator$1;->val$value:Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/NotificationMessage;

    iput-object p4, p0, Lcom/sec/internal/ims/translate/NotificationMessageTranslator$1;->val$fromHeader:Lcom/sec/ims/util/ImsUri;

    iput-object p5, p0, Lcom/sec/internal/ims/translate/NotificationMessageTranslator$1;->val$ownIdentity:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getDefaultData()Lcom/sec/internal/ims/euc/data/resip/IEucNotification$IEucMessageData;
    .locals 1

    .line 94
    iget-object v0, p0, Lcom/sec/internal/ims/translate/NotificationMessageTranslator$1;->val$collector:Lcom/sec/internal/ims/translate/NotificationMessageTranslator$EucMessageDataCollector;

    invoke-virtual {v0}, Lcom/sec/internal/ims/translate/NotificationMessageTranslator$EucMessageDataCollector;->getDefaultElement()Lcom/sec/internal/ims/euc/data/resip/IEucNotification$IEucMessageData;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getDefaultData()Ljava/lang/Object;
    .locals 1

    .line 85
    invoke-virtual {p0}, Lcom/sec/internal/ims/translate/NotificationMessageTranslator$1;->getDefaultData()Lcom/sec/internal/ims/euc/data/resip/IEucNotification$IEucMessageData;

    move-result-object v0

    return-object v0
.end method

.method public getEucId()Ljava/lang/String;
    .locals 1

    .line 99
    iget-object v0, p0, Lcom/sec/internal/ims/translate/NotificationMessageTranslator$1;->val$value:Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/NotificationMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/NotificationMessage;->base()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/BaseMessage;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/BaseMessage;->id()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getFromHeader()Lcom/sec/ims/util/ImsUri;
    .locals 1

    .line 104
    iget-object v0, p0, Lcom/sec/internal/ims/translate/NotificationMessageTranslator$1;->val$fromHeader:Lcom/sec/ims/util/ImsUri;

    return-object v0
.end method

.method public getLanguageMapping()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sec/internal/ims/euc/data/resip/IEucNotification$IEucMessageData;",
            ">;"
        }
    .end annotation

    .line 89
    iget-object v0, p0, Lcom/sec/internal/ims/translate/NotificationMessageTranslator$1;->val$collector:Lcom/sec/internal/ims/translate/NotificationMessageTranslator$EucMessageDataCollector;

    invoke-virtual {v0}, Lcom/sec/internal/ims/translate/NotificationMessageTranslator$EucMessageDataCollector;->getAllElements()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public getOwnIdentity()Ljava/lang/String;
    .locals 1

    .line 109
    iget-object v0, p0, Lcom/sec/internal/ims/translate/NotificationMessageTranslator$1;->val$ownIdentity:Ljava/lang/String;

    return-object v0
.end method

.method public getTimestamp()J
    .locals 2

    .line 114
    iget-object v0, p0, Lcom/sec/internal/ims/translate/NotificationMessageTranslator$1;->val$value:Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/NotificationMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/NotificationMessage;->base()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/BaseMessage;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/BaseMessage;->timestamp()J

    move-result-wide v0

    return-wide v0
.end method
