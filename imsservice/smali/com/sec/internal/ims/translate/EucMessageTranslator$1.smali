.class Lcom/sec/internal/ims/translate/EucMessageTranslator$1;
.super Ljava/lang/Object;
.source "EucMessageTranslator.java"

# interfaces
.implements Lcom/sec/internal/ims/euc/data/resip/IEucRequest;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/translate/EucMessageTranslator;->translate(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/RequestMessage;Ljava/lang/Long;Lcom/sec/internal/ims/euc/data/resip/IEucRequest$EucRequestType;)Lcom/sec/internal/ims/euc/data/resip/IEucRequest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/translate/EucMessageTranslator;

.field final synthetic val$collector:Lcom/sec/internal/ims/translate/EucMessageTranslator$EucMessageDataCollector;

.field final synthetic val$fromHeader:Lcom/sec/ims/util/ImsUri;

.field final synthetic val$ownIdentity:Ljava/lang/String;

.field final synthetic val$timeout:Ljava/lang/Long;

.field final synthetic val$type:Lcom/sec/internal/ims/euc/data/resip/IEucRequest$EucRequestType;

.field final synthetic val$value:Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/RequestMessage;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/translate/EucMessageTranslator;Lcom/sec/internal/ims/translate/EucMessageTranslator$EucMessageDataCollector;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/RequestMessage;Ljava/lang/Long;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;Lcom/sec/internal/ims/euc/data/resip/IEucRequest$EucRequestType;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/translate/EucMessageTranslator;

    .line 95
    iput-object p1, p0, Lcom/sec/internal/ims/translate/EucMessageTranslator$1;->this$0:Lcom/sec/internal/ims/translate/EucMessageTranslator;

    iput-object p2, p0, Lcom/sec/internal/ims/translate/EucMessageTranslator$1;->val$collector:Lcom/sec/internal/ims/translate/EucMessageTranslator$EucMessageDataCollector;

    iput-object p3, p0, Lcom/sec/internal/ims/translate/EucMessageTranslator$1;->val$value:Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/RequestMessage;

    iput-object p4, p0, Lcom/sec/internal/ims/translate/EucMessageTranslator$1;->val$timeout:Ljava/lang/Long;

    iput-object p5, p0, Lcom/sec/internal/ims/translate/EucMessageTranslator$1;->val$fromHeader:Lcom/sec/ims/util/ImsUri;

    iput-object p6, p0, Lcom/sec/internal/ims/translate/EucMessageTranslator$1;->val$ownIdentity:Ljava/lang/String;

    iput-object p7, p0, Lcom/sec/internal/ims/translate/EucMessageTranslator$1;->val$type:Lcom/sec/internal/ims/euc/data/resip/IEucRequest$EucRequestType;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getDefaultData()Lcom/sec/internal/ims/euc/data/resip/IEucRequest$IEucMessageData;
    .locals 1

    .line 104
    iget-object v0, p0, Lcom/sec/internal/ims/translate/EucMessageTranslator$1;->val$collector:Lcom/sec/internal/ims/translate/EucMessageTranslator$EucMessageDataCollector;

    invoke-virtual {v0}, Lcom/sec/internal/ims/translate/EucMessageTranslator$EucMessageDataCollector;->getDefaultElement()Lcom/sec/internal/ims/euc/data/resip/IEucRequest$IEucMessageData;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getDefaultData()Ljava/lang/Object;
    .locals 1

    .line 95
    invoke-virtual {p0}, Lcom/sec/internal/ims/translate/EucMessageTranslator$1;->getDefaultData()Lcom/sec/internal/ims/euc/data/resip/IEucRequest$IEucMessageData;

    move-result-object v0

    return-object v0
.end method

.method public getEucId()Ljava/lang/String;
    .locals 1

    .line 109
    iget-object v0, p0, Lcom/sec/internal/ims/translate/EucMessageTranslator$1;->val$value:Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/RequestMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/RequestMessage;->base()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/BaseMessage;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/BaseMessage;->id()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getFromHeader()Lcom/sec/ims/util/ImsUri;
    .locals 1

    .line 129
    iget-object v0, p0, Lcom/sec/internal/ims/translate/EucMessageTranslator$1;->val$fromHeader:Lcom/sec/ims/util/ImsUri;

    return-object v0
.end method

.method public getLanguageMapping()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sec/internal/ims/euc/data/resip/IEucRequest$IEucMessageData;",
            ">;"
        }
    .end annotation

    .line 99
    iget-object v0, p0, Lcom/sec/internal/ims/translate/EucMessageTranslator$1;->val$collector:Lcom/sec/internal/ims/translate/EucMessageTranslator$EucMessageDataCollector;

    invoke-virtual {v0}, Lcom/sec/internal/ims/translate/EucMessageTranslator$EucMessageDataCollector;->getAllElements()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public getOwnIdentity()Ljava/lang/String;
    .locals 1

    .line 134
    iget-object v0, p0, Lcom/sec/internal/ims/translate/EucMessageTranslator$1;->val$ownIdentity:Ljava/lang/String;

    return-object v0
.end method

.method public getTimeOut()Ljava/lang/Long;
    .locals 1

    .line 124
    iget-object v0, p0, Lcom/sec/internal/ims/translate/EucMessageTranslator$1;->val$timeout:Ljava/lang/Long;

    return-object v0
.end method

.method public getTimestamp()J
    .locals 2

    .line 139
    iget-object v0, p0, Lcom/sec/internal/ims/translate/EucMessageTranslator$1;->val$value:Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/RequestMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/RequestMessage;->base()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/BaseMessage;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/BaseMessage;->timestamp()J

    move-result-wide v0

    return-wide v0
.end method

.method public getType()Lcom/sec/internal/ims/euc/data/resip/IEucRequest$EucRequestType;
    .locals 1

    .line 144
    iget-object v0, p0, Lcom/sec/internal/ims/translate/EucMessageTranslator$1;->val$type:Lcom/sec/internal/ims/euc/data/resip/IEucRequest$EucRequestType;

    return-object v0
.end method

.method public isExternal()Z
    .locals 1

    .line 119
    iget-object v0, p0, Lcom/sec/internal/ims/translate/EucMessageTranslator$1;->val$value:Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/RequestMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/RequestMessage;->externalEucr()Z

    move-result v0

    return v0
.end method

.method public isPinRequested()Z
    .locals 1

    .line 114
    iget-object v0, p0, Lcom/sec/internal/ims/translate/EucMessageTranslator$1;->val$value:Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/RequestMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/RequestMessage;->pin()Z

    move-result v0

    return v0
.end method
