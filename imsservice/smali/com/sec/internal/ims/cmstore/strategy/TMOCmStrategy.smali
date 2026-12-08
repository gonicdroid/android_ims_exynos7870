.class public Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;
.super Lcom/sec/internal/ims/cmstore/strategy/DefaultCloudMessageStrategy;
.source "TMOCmStrategy.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$CallLogTypes;,
        Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoMessageContextValues;,
        Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoAttributeNames;,
        Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoGcmPnsVariables;,
        Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoMessageSyncPeriod;,
        Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoMessageFolderId;,
        Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoHttpHeaderValues;,
        Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoHttpHeaderNames;
    }
.end annotation


# static fields
.field public static final FAX_FOLDER:Ljava/lang/String; = "/Media Folder/Fax Media"

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private FAX_API_VERSION:Ljava/lang/String;

.field private FAX_ROOT_URL:Ljava/lang/String;

.field private FAX_SERVICE:Ljava/lang/String;

.field private MSTORE_API_VERSION:Ljava/lang/String;

.field private MSTORE_SERVERROOT:Ljava/lang/String;

.field private MSTORE_STORE_NAME:Ljava/lang/String;

.field private WSG_URI:Ljava/lang/String;

.field private mJanskyProviderAdapter:Lcom/sec/internal/ims/cmstore/adapters/JanskyProviderAdapter;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 42
    const-class v0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->TAG:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .line 52
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/strategy/DefaultCloudMessageStrategy;-><init>()V

    .line 44
    const-string v0, ""

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->MSTORE_API_VERSION:Ljava/lang/String;

    .line 45
    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->MSTORE_STORE_NAME:Ljava/lang/String;

    .line 46
    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->MSTORE_SERVERROOT:Ljava/lang/String;

    .line 47
    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->FAX_ROOT_URL:Ljava/lang/String;

    .line 48
    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->FAX_API_VERSION:Ljava/lang/String;

    .line 49
    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->FAX_SERVICE:Ljava/lang/String;

    .line 50
    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->WSG_URI:Ljava/lang/String;

    .line 53
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->TAG:Ljava/lang/String;

    const-string v1, "TMOCmStrategy"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 54
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/DefaultCloudMessageStrategy$CmStrategyType;->TMOUS:Lcom/sec/internal/ims/cmstore/strategy/DefaultCloudMessageStrategy$CmStrategyType;

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mStrategyType:Lcom/sec/internal/ims/cmstore/strategy/DefaultCloudMessageStrategy$CmStrategyType;

    .line 55
    const-string v0, "https"

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mProtocol:Ljava/lang/String;

    .line 56
    const/16 v0, 0x64

    iput v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mMaxSearch:I

    .line 57
    invoke-virtual {p0}, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->onOmaFlowInitStart()V

    .line 58
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->initSuccessfullCallFlowTranslator()V

    .line 59
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->initFailedCallFlowTranslator()V

    .line 60
    invoke-virtual {p0}, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->onOmaFlowInitComplete()V

    .line 61
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->initStandardRetrySchedule()V

    .line 62
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->initMessageAttributeRegistration()V

    .line 63
    new-instance v1, Lcom/sec/internal/ims/cmstore/adapters/JanskyProviderAdapter;

    invoke-direct {v1, p1}, Lcom/sec/internal/ims/cmstore/adapters/JanskyProviderAdapter;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mJanskyProviderAdapter:Lcom/sec/internal/ims/cmstore/adapters/JanskyProviderAdapter;

    .line 64
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->getDeviceId(Landroid/content/Context;)V

    .line 66
    iput v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mMaxSearch:I

    .line 67
    return-void
.end method

.method private getDeviceId(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .line 686
    invoke-static {p1}, Lcom/sec/internal/ims/cmstore/utils/Util;->getImei(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoHttpHeaderValues;->DEVICE_ID_VALUE:Ljava/lang/String;

    .line 687
    return-void
.end method

.method private initFailedCallFlowTranslator()V
    .locals 5

    .line 220
    invoke-virtual {p0}, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->initOmaFailureCommonFlow()V

    .line 221
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->TAG:Ljava/lang/String;

    const-string v1, "init TMO OMA failure call flow"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 224
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mOmaCallFlowTranslator:Ljava/util/Map;

    new-instance v1, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/OmaErrorKey;

    const-class v2, Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageCreateAllObjects;

    .line 226
    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    const-class v3, Lcom/sec/internal/ims/cmstore/omanetapi/devicedataupdateHandler/VvmHandler;

    .line 227
    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x191

    invoke-direct {v1, v4, v2, v3}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/OmaErrorKey;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    sget-object v2, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->CREDENTIAL_EXPIRED:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    .line 228
    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 224
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 234
    return-void
.end method

.method private initMessageAttributeRegistration()V
    .locals 3

    .line 264
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    .line 266
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoAttributeNames;->date:Ljava/lang/String;

    const-string v2, "$DATE"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 267
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoAttributeNames;->message_context:Ljava/lang/String;

    const-string v2, "$MESSAGE$CONTEXT"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 268
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoAttributeNames;->direction:Ljava/lang/String;

    const-string v2, "$DIRECTION"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 269
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoAttributeNames;->from:Ljava/lang/String;

    const-string v2, "$FROM"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 270
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoAttributeNames;->to:Ljava/lang/String;

    const-string v2, "$TO"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 271
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoAttributeNames;->bcc:Ljava/lang/String;

    const-string v2, "$BCC"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 272
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoAttributeNames;->cc:Ljava/lang/String;

    const-string v2, "$CC"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 273
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoAttributeNames;->subject:Ljava/lang/String;

    const-string v2, "$SUBJECT"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 274
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoAttributeNames;->is_cpm_group:Ljava/lang/String;

    const-string v2, "$IS$CPM$GROUP"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 275
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoAttributeNames;->textcontent:Ljava/lang/String;

    const-string v2, "$TEXT$CONTENT"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 276
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoAttributeNames;->contribution_id:Ljava/lang/String;

    const-string v2, "$CONTRIBUTION$ID"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 277
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoAttributeNames;->conversation_id:Ljava/lang/String;

    const-string v2, "$CONVERSATION$ID"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 278
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoAttributeNames;->inreplyto_contribution_Id:Ljava/lang/String;

    const-string v2, "$IN$REPLY$TO$CONTRIBUTION$ID"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 280
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoAttributeNames;->udh:Ljava/lang/String;

    const-string v2, "$UDH"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 281
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoAttributeNames;->call_disposition:Ljava/lang/String;

    const-string v2, "$CALL$DISPOSTITION"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 282
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoAttributeNames;->call_duration:Ljava/lang/String;

    const-string v2, "$CALL$DURATION"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 283
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoAttributeNames;->call_starttimestamp:Ljava/lang/String;

    const-string v2, "$CALL$STARTTIMESTAMP"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 285
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoAttributeNames;->call_type:Ljava/lang/String;

    const-string v2, "$CALL$TYPE"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 287
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoAttributeNames;->participating_device:Ljava/lang/String;

    const-string v2, "$PARTICIPATING$DEVICE"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 289
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoAttributeNames;->disposition_type:Ljava/lang/String;

    const-string v2, "$DISPOSITION$TYPE"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 290
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoAttributeNames;->disposition_status:Ljava/lang/String;

    const-string v2, "$DISPOSITION$STATUS"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 291
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoAttributeNames;->disposition_original_message_iD:Ljava/lang/String;

    const-string v2, "$DISPOSITION$ORIGINAL$MESSAGEID"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 293
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoAttributeNames;->disposition_original_to:Ljava/lang/String;

    const-string v2, "$DISPOSITION$ORIGINAL$TO"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 295
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoAttributeNames;->multipartContentType:Ljava/lang/String;

    const-string v2, "$MULTIPARTCONTENTTYPE"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 297
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoAttributeNames;->message_id:Ljava/lang/String;

    const-string v2, "$MESSAGE$ID"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 298
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoAttributeNames;->client_correlator:Ljava/lang/String;

    const-string v2, "$CLIENT$CORRELATOR"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 299
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoAttributeNames;->report_requested:Ljava/lang/String;

    const-string v2, "$REPORT$REQUESTED"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 300
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoAttributeNames;->content_type:Ljava/lang/String;

    const-string v2, "$CONTENT$TYPE"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 301
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoAttributeNames;->mime_version:Ljava/lang/String;

    const-string v2, "$MIME$VERSION"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 302
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoAttributeNames;->pwd:Ljava/lang/String;

    const-string v2, "$PWD"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 303
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoAttributeNames;->old_pwd:Ljava/lang/String;

    const-string v2, "$OLD$PWD"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 304
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoAttributeNames;->x_cns_greeting_type:Ljava/lang/String;

    const-string v2, "$X$CNS$GREETING$TYPE"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 306
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoAttributeNames;->Content_Duration:Ljava/lang/String;

    const-string v2, "$CONTENT$DURATION"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 307
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoAttributeNames;->EmailAddress:Ljava/lang/String;

    const-string v2, "$EMAILADDRESS"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 308
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoAttributeNames;->VVMOn:Ljava/lang/String;

    const-string v2, "$VVMOn"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 309
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mMessageAttributeRegistration:Ljava/util/Map;

    .line 311
    return-void
.end method

.method private initStandardRetrySchedule()V
    .locals 3

    .line 237
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mStandardRetrySchedule:Ljava/util/Map;

    .line 239
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mStandardRetrySchedule:Ljava/util/Map;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 240
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mStandardRetrySchedule:Ljava/util/Map;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x1388

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 241
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mStandardRetrySchedule:Ljava/util/Map;

    const/4 v1, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x2711

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 260
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mStandardRetrySchedule:Ljava/util/Map;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mStandardRetrySchedule:Ljava/util/Map;

    .line 261
    return-void
.end method

.method private initSuccessfullCallFlowTranslator()V
    .locals 5

    .line 179
    invoke-virtual {p0}, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->initOmaSuccessCommonFlow()V

    .line 180
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->TAG:Ljava/lang/String;

    const-string v1, "init TMO OMA success call flow"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 183
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mOmaCallFlowTranslator:Ljava/util/Map;

    new-instance v1, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/OmaErrorKey;

    const-class v2, Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageCreateAllObjects;

    .line 185
    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    const-class v3, Lcom/sec/internal/ims/cmstore/omanetapi/devicedataupdateHandler/VvmHandler;

    .line 186
    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0xc9

    invoke-direct {v1, v4, v2, v3}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/OmaErrorKey;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    sget-object v2, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->VVM_CHANGE_SUCCEED:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    .line 187
    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 183
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 191
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mOmaCallFlowTranslator:Ljava/util/Map;

    new-instance v1, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/OmaErrorKey;

    const-class v2, Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageBulkDeletion;

    .line 193
    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    const-class v3, Lcom/sec/internal/ims/cmstore/omanetapi/devicedataupdateHandler/BaseDeviceDataUpdateHandler;

    .line 194
    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0xcc

    invoke-direct {v1, v4, v2, v3}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/OmaErrorKey;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    sget-object v2, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->UPDATE_ONE_SUCCESSFUL:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    .line 195
    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 191
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 197
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mOmaCallFlowTranslator:Ljava/util/Map;

    new-instance v1, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/OmaErrorKey;

    const-class v2, Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageBulkDeletion;

    .line 199
    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    const-class v3, Lcom/sec/internal/ims/cmstore/omanetapi/devicedataupdateHandler/VvmHandler;

    .line 200
    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v4, v2, v3}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/OmaErrorKey;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    sget-object v2, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->UPLOAD_GREETING:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    .line 201
    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 197
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 203
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mOmaCallFlowTranslator:Ljava/util/Map;

    new-instance v1, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/OmaErrorKey;

    const-class v2, Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageBulkDeletion;

    .line 205
    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    const-class v3, Lcom/sec/internal/ims/cmstore/omanetapi/devicedataupdateHandler/BaseDeviceDataUpdateHandler;

    .line 206
    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0xc8

    invoke-direct {v1, v4, v2, v3}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/OmaErrorKey;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    sget-object v2, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->UPDATE_ONE_SUCCESSFUL:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    .line 207
    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 203
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 209
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mOmaCallFlowTranslator:Ljava/util/Map;

    new-instance v1, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/OmaErrorKey;

    const-class v2, Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageBulkDeletion;

    .line 211
    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    const-class v3, Lcom/sec/internal/ims/cmstore/omanetapi/devicedataupdateHandler/VvmHandler;

    .line 212
    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v4, v2, v3}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/OmaErrorKey;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    sget-object v2, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->UPLOAD_GREETING:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    .line 213
    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 209
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 215
    return-void
.end method

.method private updateUserAgentIDHeader()V
    .locals 4

    .line 690
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 691
    .local v0, "builder":Ljava/lang/StringBuilder;
    const-string v1, "T-Mobile P20"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 692
    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 693
    sget-object v2, Landroid/os/Build$VERSION;->INCREMENTAL:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 694
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 695
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string/jumbo v3, "yyyy-MM-dd"

    invoke-direct {v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 696
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 697
    const-string v2, "Android"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 698
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 699
    sget-object v2, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 700
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 701
    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 702
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoHttpHeaderValues;->USER_AGENT_ID_VALUE:Ljava/lang/String;

    .line 703
    return-void
.end method


# virtual methods
.method public getFaxApiVersion()Ljava/lang/String;
    .locals 1

    .line 335
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->FAX_API_VERSION:Ljava/lang/String;

    return-object v0
.end method

.method public getFaxServerRoot()Ljava/lang/String;
    .locals 1

    .line 330
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->FAX_ROOT_URL:Ljava/lang/String;

    return-object v0
.end method

.method public getFaxServiceName()Ljava/lang/String;
    .locals 1

    .line 340
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->FAX_SERVICE:Ljava/lang/String;

    return-object v0
.end method

.method public getNativeLine()Ljava/lang/String;
    .locals 4

    .line 356
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mJanskyProviderAdapter:Lcom/sec/internal/ims/cmstore/adapters/JanskyProviderAdapter;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/adapters/JanskyProviderAdapter;->getNativeLine()Ljava/lang/String;

    move-result-object v0

    .line 357
    .local v0, "nativeLine":Ljava/lang/String;
    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "nativeLine is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 358
    return-object v0
.end method

.method public getNmsHost()Ljava/lang/String;
    .locals 1

    .line 325
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->MSTORE_SERVERROOT:Ljava/lang/String;

    return-object v0
.end method

.method public getOMAApiVersion()Ljava/lang/String;
    .locals 1

    .line 345
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->MSTORE_API_VERSION:Ljava/lang/String;

    return-object v0
.end method

.method public getStoreName()Ljava/lang/String;
    .locals 1

    .line 350
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->MSTORE_STORE_NAME:Ljava/lang/String;

    return-object v0
.end method

.method public getTypeUsingMessageContext(Ljava/lang/String;)I
    .locals 3
    .param p1, "value"    # Ljava/lang/String;

    .line 449
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getTypeUsingMessageContext value: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 450
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoMessageContextValues;->pagerMessage:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 451
    const/4 v0, 0x3

    return v0

    .line 452
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoMessageContextValues;->multiMediaMessage:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 453
    const/4 v0, 0x4

    return v0

    .line 454
    :cond_1
    const-string v0, "X-RCS-Chat"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/16 v1, 0xb

    if-eqz v0, :cond_2

    .line 455
    return v1

    .line 456
    :cond_2
    const-string v0, "X-RCS-FT"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/16 v2, 0xc

    if-eqz v0, :cond_3

    .line 457
    return v2

    .line 458
    :cond_3
    const-string v0, "X-RCS-PM"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 459
    return v1

    .line 460
    :cond_4
    const-string v0, "X-RCS-LM"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 461
    return v2

    .line 462
    :cond_5
    const-string v0, "imdn-message"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 463
    const/16 v0, 0xd

    return v0

    .line 464
    :cond_6
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoMessageContextValues;->voiceMessage:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 465
    const/16 v0, 0x11

    return v0

    .line 466
    :cond_7
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoMessageContextValues;->faxMessage:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 467
    const/16 v0, 0x15

    return v0

    .line 468
    :cond_8
    const-string v0, "X-Call-History"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 469
    const/16 v0, 0x10

    return v0

    .line 470
    :cond_9
    const-string/jumbo v0, "x-voice-grtng"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 471
    const/16 v0, 0x12

    return v0

    .line 472
    :cond_a
    const-string v0, "X-RCS-Chat-GSO"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c

    const-string v0, "X-RCS-Chat-Session"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_0

    .line 475
    :cond_b
    const/4 v0, 0x0

    return v0

    .line 473
    :cond_c
    :goto_0
    const/16 v0, 0x22

    return v0
.end method

.method public getValidTokenByLine(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "linenum"    # Ljava/lang/String;

    .line 315
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mJanskyProviderAdapter:Lcom/sec/internal/ims/cmstore/adapters/JanskyProviderAdapter;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/cmstore/adapters/JanskyProviderAdapter;->getSIT(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 316
    .local v0, "returnedToken":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 317
    const-string v1, ""

    return-object v1

    .line 319
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SIT "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method protected isCarrierStrategyDiffFromCommonRuleByCode(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;I)Z
    .locals 3
    .param p1, "callFlowListener"    # Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;
    .param p2, "api"    # Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    .param p3, "statusCode"    # I

    .line 656
    const/16 v0, 0x191

    if-ne p3, v0, :cond_0

    .line 657
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "API["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "], 401, CREDENTIAL_EXPIRED"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 658
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->CREDENTIAL_EXPIRED:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v0

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;->onFailedEvent(ILjava/lang/Object;)V

    .line 659
    const/4 v0, 0x1

    return v0

    .line 661
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isValidOMARequestUrl()Z
    .locals 2

    .line 675
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->MSTORE_API_VERSION:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->MSTORE_STORE_NAME:Ljava/lang/String;

    .line 676
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->MSTORE_SERVERROOT:Ljava/lang/String;

    .line 677
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 681
    :cond_0
    const/4 v0, 0x1

    return v0

    .line 678
    :cond_1
    :goto_0
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->TAG:Ljava/lang/String;

    const-string v1, "isValidOMARequestUrl: false"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 679
    const/4 v0, 0x0

    return v0
.end method

.method public makeParamNotificationType(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/cmstore/strategy/DefaultCloudMessageStrategy$NmsNotificationType;
    .locals 7
    .param p1, "pnsType"    # Ljava/lang/String;
    .param p2, "pnsSubtype"    # Ljava/lang/String;

    .line 364
    const-string v0, "SMS"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "MOMT"

    if-eqz v1, :cond_0

    .line 365
    invoke-virtual {v2, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 366
    new-instance v1, Lcom/sec/internal/ims/cmstore/strategy/DefaultCloudMessageStrategy$NmsNotificationType;

    const/4 v2, 0x3

    invoke-direct {v1, v0, v2}, Lcom/sec/internal/ims/cmstore/strategy/DefaultCloudMessageStrategy$NmsNotificationType;-><init>(Ljava/lang/String;I)V

    return-object v1

    .line 369
    :cond_0
    const-string v0, "MMS"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 370
    invoke-virtual {v2, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 371
    new-instance v1, Lcom/sec/internal/ims/cmstore/strategy/DefaultCloudMessageStrategy$NmsNotificationType;

    const/4 v2, 0x4

    invoke-direct {v1, v0, v2}, Lcom/sec/internal/ims/cmstore/strategy/DefaultCloudMessageStrategy$NmsNotificationType;-><init>(Ljava/lang/String;I)V

    return-object v1

    .line 374
    :cond_1
    const-string v0, "RCSSession"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "CHAT"

    const-string v3, "Chat"

    const/4 v4, 0x1

    if-eqz v1, :cond_2

    .line 375
    invoke-virtual {v3, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 376
    new-instance v0, Lcom/sec/internal/ims/cmstore/strategy/DefaultCloudMessageStrategy$NmsNotificationType;

    invoke-direct {v0, v2, v4}, Lcom/sec/internal/ims/cmstore/strategy/DefaultCloudMessageStrategy$NmsNotificationType;-><init>(Ljava/lang/String;I)V

    return-object v0

    .line 379
    :cond_2
    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    const-string v5, "FT"

    if-eqz v1, :cond_3

    .line 381
    const-string v1, "FileTransfer"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 382
    new-instance v0, Lcom/sec/internal/ims/cmstore/strategy/DefaultCloudMessageStrategy$NmsNotificationType;

    invoke-direct {v0, v5, v4}, Lcom/sec/internal/ims/cmstore/strategy/DefaultCloudMessageStrategy$NmsNotificationType;-><init>(Ljava/lang/String;I)V

    return-object v0

    .line 385
    :cond_3
    const-string v1, "RCSPage"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 386
    const-string v6, "LMM"

    invoke-virtual {v6, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 387
    new-instance v0, Lcom/sec/internal/ims/cmstore/strategy/DefaultCloudMessageStrategy$NmsNotificationType;

    invoke-direct {v0, v5, v4}, Lcom/sec/internal/ims/cmstore/strategy/DefaultCloudMessageStrategy$NmsNotificationType;-><init>(Ljava/lang/String;I)V

    return-object v0

    .line 390
    :cond_4
    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 391
    invoke-virtual {v3, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 392
    new-instance v0, Lcom/sec/internal/ims/cmstore/strategy/DefaultCloudMessageStrategy$NmsNotificationType;

    invoke-direct {v0, v2, v4}, Lcom/sec/internal/ims/cmstore/strategy/DefaultCloudMessageStrategy$NmsNotificationType;-><init>(Ljava/lang/String;I)V

    return-object v0

    .line 395
    :cond_5
    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 396
    const-string v1, "IMDN"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 397
    new-instance v0, Lcom/sec/internal/ims/cmstore/strategy/DefaultCloudMessageStrategy$NmsNotificationType;

    const/16 v2, 0xd

    invoke-direct {v0, v1, v2}, Lcom/sec/internal/ims/cmstore/strategy/DefaultCloudMessageStrategy$NmsNotificationType;-><init>(Ljava/lang/String;I)V

    return-object v0

    .line 400
    :cond_6
    const-string v1, "VM"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    const/16 v3, 0x11

    const-string v4, "VVMDATA"

    if-eqz v2, :cond_7

    .line 401
    const-string v2, "VVM"

    invoke-virtual {v2, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 402
    new-instance v0, Lcom/sec/internal/ims/cmstore/strategy/DefaultCloudMessageStrategy$NmsNotificationType;

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/cmstore/strategy/DefaultCloudMessageStrategy$NmsNotificationType;-><init>(Ljava/lang/String;I)V

    return-object v0

    .line 405
    :cond_7
    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 406
    const-string v2, "VVG"

    invoke-virtual {v2, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 407
    new-instance v0, Lcom/sec/internal/ims/cmstore/strategy/DefaultCloudMessageStrategy$NmsNotificationType;

    const/16 v1, 0x12

    const-string v2, "GREETING"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/cmstore/strategy/DefaultCloudMessageStrategy$NmsNotificationType;-><init>(Ljava/lang/String;I)V

    return-object v0

    .line 410
    :cond_8
    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 411
    const-string v2, "VVME"

    invoke-virtual {v2, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 412
    new-instance v0, Lcom/sec/internal/ims/cmstore/strategy/DefaultCloudMessageStrategy$NmsNotificationType;

    const/16 v1, 0x14

    const-string v2, "PROFILE"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/cmstore/strategy/DefaultCloudMessageStrategy$NmsNotificationType;-><init>(Ljava/lang/String;I)V

    return-object v0

    .line 415
    :cond_9
    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 416
    const-string v2, "VMTT"

    invoke-virtual {v2, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 417
    new-instance v0, Lcom/sec/internal/ims/cmstore/strategy/DefaultCloudMessageStrategy$NmsNotificationType;

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/cmstore/strategy/DefaultCloudMessageStrategy$NmsNotificationType;-><init>(Ljava/lang/String;I)V

    return-object v0

    .line 420
    :cond_a
    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 421
    const-string v1, "VVMP"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 422
    new-instance v0, Lcom/sec/internal/ims/cmstore/strategy/DefaultCloudMessageStrategy$NmsNotificationType;

    const/16 v1, 0x13

    const-string v2, "PIN"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/cmstore/strategy/DefaultCloudMessageStrategy$NmsNotificationType;-><init>(Ljava/lang/String;I)V

    return-object v0

    .line 425
    :cond_b
    const-string v1, "Fax"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_d

    .line 426
    invoke-virtual {v1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_c

    .line 427
    const-string v1, "FaxD"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 428
    :cond_c
    new-instance v0, Lcom/sec/internal/ims/cmstore/strategy/DefaultCloudMessageStrategy$NmsNotificationType;

    const/16 v1, 0x15

    const-string v2, "FAX"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/cmstore/strategy/DefaultCloudMessageStrategy$NmsNotificationType;-><init>(Ljava/lang/String;I)V

    return-object v0

    .line 431
    :cond_d
    const-string v1, "Call"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_e

    .line 432
    const-string v1, "History"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_e

    .line 433
    new-instance v0, Lcom/sec/internal/ims/cmstore/strategy/DefaultCloudMessageStrategy$NmsNotificationType;

    const/16 v1, 0x10

    const-string v2, "CALLLOGDATA"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/cmstore/strategy/DefaultCloudMessageStrategy$NmsNotificationType;-><init>(Ljava/lang/String;I)V

    return-object v0

    .line 436
    :cond_e
    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 437
    const-string v0, "GSO"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_f

    .line 438
    new-instance v1, Lcom/sec/internal/ims/cmstore/strategy/DefaultCloudMessageStrategy$NmsNotificationType;

    const/16 v2, 0x22

    invoke-direct {v1, v0, v2}, Lcom/sec/internal/ims/cmstore/strategy/DefaultCloudMessageStrategy$NmsNotificationType;-><init>(Ljava/lang/String;I)V

    return-object v1

    .line 442
    :cond_f
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->TAG:Ljava/lang/String;

    const-string v1, "notification not handled"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 444
    const/4 v0, 0x0

    return-object v0
.end method

.method public setDeviceConfigUsed(Ljava/util/Map;)V
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 481
    .local p1, "config":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->TAG:Ljava/lang/String;

    const-string/jumbo v3, "setDeviceConfigUsed"

    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 482
    const-string v0, "SiTUrl"

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Ljava/lang/String;

    .line 483
    .local v3, "SITUrl":Ljava/lang/String;
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 484
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->TAG:Ljava/lang/String;

    invoke-static {v3}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 486
    :try_start_0
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 487
    .local v0, "serverroot":Ljava/net/URL;
    invoke-virtual {v0}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    .line 489
    .local v4, "protocal":I
    add-int/lit8 v5, v4, 0x3

    invoke-virtual {v3, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->MSTORE_SERVERROOT:Ljava/lang/String;

    .line 490
    sget-object v5, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->TAG:Ljava/lang/String;

    iget-object v6, v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->MSTORE_SERVERROOT:Ljava/lang/String;

    invoke-static {v5, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_0

    .line 494
    nop

    .end local v0    # "serverroot":Ljava/net/URL;
    .end local v4    # "protocal":I
    goto :goto_0

    .line 491
    :catch_0
    move-exception v0

    .line 493
    .local v0, "e":Ljava/net/MalformedURLException;
    invoke-virtual {v0}, Ljava/net/MalformedURLException;->printStackTrace()V

    .line 497
    .end local v0    # "e":Ljava/net/MalformedURLException;
    :cond_0
    :goto_0
    const-string/jumbo v0, "rootURL"

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Ljava/lang/String;

    .line 498
    .local v4, "faxUrl":Ljava/lang/String;
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 499
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "faxRootUrl: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v4}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 501
    :try_start_1
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, v4}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 502
    .local v0, "serverroot":Ljava/net/URL;
    invoke-virtual {v0}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    .line 504
    .local v5, "protocal":I
    add-int/lit8 v6, v5, 0x3

    invoke-virtual {v4, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->FAX_ROOT_URL:Ljava/lang/String;

    .line 505
    sget-object v6, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "FAX_ROOT_URL: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->FAX_ROOT_URL:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/net/MalformedURLException; {:try_start_1 .. :try_end_1} :catch_1

    .line 509
    nop

    .end local v0    # "serverroot":Ljava/net/URL;
    .end local v5    # "protocal":I
    goto :goto_1

    .line 506
    :catch_1
    move-exception v0

    .line 508
    .local v0, "e":Ljava/net/MalformedURLException;
    invoke-virtual {v0}, Ljava/net/MalformedURLException;->printStackTrace()V

    .line 512
    .end local v0    # "e":Ljava/net/MalformedURLException;
    :cond_1
    :goto_1
    const-string v0, "faxApiVersion"

    invoke-interface {v2, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 513
    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->FAX_API_VERSION:Ljava/lang/String;

    .line 514
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "FAX_API_VERSION: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->FAX_API_VERSION:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 517
    :cond_2
    const-string/jumbo v0, "serviceName"

    invoke-interface {v2, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 518
    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->FAX_SERVICE:Ljava/lang/String;

    .line 519
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "FAX_SERVICE: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->FAX_SERVICE:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 522
    :cond_3
    const-string v0, "WSG_URI"

    invoke-interface {v2, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 523
    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->WSG_URI:Ljava/lang/String;

    .line 524
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "WSG_URI: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->WSG_URI:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 527
    :cond_4
    const-string v0, "apiVersion"

    invoke-interface {v2, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 528
    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->MSTORE_API_VERSION:Ljava/lang/String;

    .line 529
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "MSTORE_API_VERSION : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->MSTORE_API_VERSION:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 532
    :cond_5
    const-string/jumbo v0, "storeName"

    invoke-interface {v2, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 533
    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->MSTORE_STORE_NAME:Ljava/lang/String;

    .line 534
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "MSTORE_STORE_NAME : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->MSTORE_STORE_NAME:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 537
    :cond_6
    const-string v0, "MaxBulkDelete"

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 539
    .local v0, "maxBulkDelete":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_8

    .line 540
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    .line 541
    .local v5, "parsedValue":Ljava/lang/Integer;
    if-nez v5, :cond_7

    iget v6, v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mMaxBulkDelete:I

    goto :goto_2

    :cond_7
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v6

    :goto_2
    iput v6, v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mMaxBulkDelete:I

    .line 542
    sget-object v6, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "MAX_BULK_DELETE: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v8, v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mMaxBulkDelete:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 545
    .end local v5    # "parsedValue":Ljava/lang/Integer;
    :cond_8
    const-string v5, "MaxSearch"

    invoke-interface {v2, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 547
    .local v5, "maxSearch":Ljava/lang/String;
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_a

    .line 548
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v6

    .line 549
    .local v6, "parsedValue":Ljava/lang/Integer;
    if-nez v6, :cond_9

    iget v7, v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mMaxSearch:I

    goto :goto_3

    :cond_9
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v7

    :goto_3
    iput v7, v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mMaxSearch:I

    .line 550
    sget-object v7, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "MAX_SEARCH: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v9, v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->mMaxSearch:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 553
    .end local v6    # "parsedValue":Ljava/lang/Integer;
    :cond_a
    const-string v6, "CallHistory"

    invoke-interface {v2, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 555
    .local v6, "callId":Ljava/lang/String;
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_b

    .line 556
    sput-object v6, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoMessageFolderId;->mCallHistory:Ljava/lang/String;

    .line 557
    sget-object v7, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "TmoMessageFolderId.mCallHistory : "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v9, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoMessageFolderId;->mCallHistory:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 560
    :cond_b
    const-string v7, "Media/Fax"

    invoke-interface {v2, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 561
    .local v7, "faxId":Ljava/lang/String;
    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_c

    .line 562
    sput-object v7, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoMessageFolderId;->mMediaFax:Ljava/lang/String;

    .line 563
    sget-object v8, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "TmoMessageFolderId.mMediaFax : "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v10, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoMessageFolderId;->mMediaFax:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 566
    :cond_c
    const-string v8, "RCSMessageStore"

    invoke-interface {v2, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 568
    .local v8, "rcsId":Ljava/lang/String;
    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_d

    .line 569
    sput-object v8, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoMessageFolderId;->mRCSMessageStore:Ljava/lang/String;

    .line 570
    sget-object v9, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "TmoMessageFolderId.mRCSMessageStore : "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v11, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoMessageFolderId;->mRCSMessageStore:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 574
    :cond_d
    const-string v9, "VV-Mail/Greetings"

    invoke-interface {v2, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 576
    .local v9, "greetingId":Ljava/lang/String;
    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_e

    .line 577
    sput-object v9, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoMessageFolderId;->mVVMailGreeting:Ljava/lang/String;

    .line 578
    sget-object v10, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "TmoMessageFolderId.mVVMailGreeting : "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v12, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoMessageFolderId;->mVVMailGreeting:Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 582
    :cond_e
    const-string v10, "VV-Mail/Inbox"

    invoke-interface {v2, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    .line 583
    .local v10, "vmId":Ljava/lang/String;
    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_f

    .line 584
    sput-object v10, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoMessageFolderId;->mVVMailInbox:Ljava/lang/String;

    .line 585
    sget-object v11, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->TAG:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "TmoMessageFolderId.mVVMailInbox : "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v13, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoMessageFolderId;->mVVMailInbox:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 588
    :cond_f
    const-string v11, "CallLog"

    invoke-interface {v2, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 590
    .local v11, "calllog":Ljava/lang/String;
    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_10

    .line 591
    sget-object v12, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->TAG:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "calllog "

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 592
    sget-object v12, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    invoke-static {v11}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/Long;->longValue()J

    move-result-wide v13

    invoke-virtual {v12, v13, v14}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v12

    sput-wide v12, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoMessageSyncPeriod;->CALL_LOG:J

    goto :goto_4

    .line 594
    :cond_10
    sget-object v12, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v13, 0x7

    invoke-virtual {v12, v13, v14}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v17

    sput-wide v17, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoMessageSyncPeriod;->CALL_LOG:J

    .line 596
    :goto_4
    sget-object v12, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->TAG:Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "TmoMessageSyncPeriod.CALL_LOG "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-wide v14, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoMessageSyncPeriod;->CALL_LOG:J

    invoke-virtual {v13, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 598
    const-string v12, "Message"

    invoke-interface {v2, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    .line 599
    .local v12, "msg":Ljava/lang/String;
    invoke-static {v12}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v13

    if-nez v13, :cond_11

    .line 600
    sget-object v13, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->TAG:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "msg "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 601
    sget-object v13, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    invoke-static {v12}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/Long;->longValue()J

    move-result-wide v14

    invoke-virtual {v13, v14, v15}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v13

    sput-wide v13, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoMessageSyncPeriod;->MESSAGE:J

    goto :goto_5

    .line 603
    :cond_11
    sget-object v13, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v14, 0x7

    invoke-virtual {v13, v14, v15}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v17

    sput-wide v17, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoMessageSyncPeriod;->MESSAGE:J

    .line 605
    :goto_5
    sget-object v13, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->TAG:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "TmoMessageSyncPeriod.MESSAGE "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object v15, v0

    .end local v0    # "maxBulkDelete":Ljava/lang/String;
    .local v15, "maxBulkDelete":Ljava/lang/String;
    sget-wide v0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoMessageSyncPeriod;->MESSAGE:J

    invoke-virtual {v14, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v13, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 607
    const-string v0, "VVM"

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 608
    .local v0, "vvm":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_12

    .line 609
    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->TAG:Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v14, "vvm "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v1, v13}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 610
    sget-object v1, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    invoke-static {v0}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/Long;->longValue()J

    move-result-wide v13

    invoke-virtual {v1, v13, v14}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v13

    sput-wide v13, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoMessageSyncPeriod;->VVM:J

    goto :goto_6

    .line 612
    :cond_12
    sget-object v1, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v13, 0x7

    invoke-virtual {v1, v13, v14}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v17

    sput-wide v17, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoMessageSyncPeriod;->VVM:J

    .line 614
    :goto_6
    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->TAG:Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "TmoMessageSyncPeriod.VVM "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object v14, v3

    move-object/from16 v17, v4

    .end local v3    # "SITUrl":Ljava/lang/String;
    .end local v4    # "faxUrl":Ljava/lang/String;
    .local v14, "SITUrl":Ljava/lang/String;
    .local v17, "faxUrl":Ljava/lang/String;
    sget-wide v3, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoMessageSyncPeriod;->VVM:J

    invoke-virtual {v13, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 616
    const-string v1, "FAX"

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 617
    .local v1, "fax":Ljava/lang/String;
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_13

    .line 618
    sget-object v3, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "fax "

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 619
    sget-object v3, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    invoke-static {v1}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v4

    move-object v13, v0

    move-object/from16 v18, v1

    .end local v0    # "vvm":Ljava/lang/String;
    .end local v1    # "fax":Ljava/lang/String;
    .local v13, "vvm":Ljava/lang/String;
    .local v18, "fax":Ljava/lang/String;
    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-virtual {v3, v0, v1}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v0

    sput-wide v0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoMessageSyncPeriod;->FAX:J

    goto :goto_7

    .line 621
    .end local v13    # "vvm":Ljava/lang/String;
    .end local v18    # "fax":Ljava/lang/String;
    .restart local v0    # "vvm":Ljava/lang/String;
    .restart local v1    # "fax":Ljava/lang/String;
    :cond_13
    move-object v13, v0

    move-object/from16 v18, v1

    .end local v0    # "vvm":Ljava/lang/String;
    .end local v1    # "fax":Ljava/lang/String;
    .restart local v13    # "vvm":Ljava/lang/String;
    .restart local v18    # "fax":Ljava/lang/String;
    sget-object v0, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x7

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v0

    sput-wide v0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoMessageSyncPeriod;->FAX:J

    .line 623
    :goto_7
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "TmoMessageSyncPeriod.FAX "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-wide v3, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoMessageSyncPeriod;->FAX:J

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 625
    const-string v0, "VVMGreeting"

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 627
    .local v0, "greeting":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_14

    .line 628
    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "greeting "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 629
    sget-object v1, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    invoke-static {v0}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-virtual {v1, v3, v4}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v3

    sput-wide v3, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoMessageSyncPeriod;->GREETING:J

    goto :goto_8

    .line 631
    :cond_14
    sget-object v1, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0xb4

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-virtual {v1, v3, v4}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v3

    sput-wide v3, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoMessageSyncPeriod;->GREETING:J

    .line 633
    :goto_8
    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "TmoMessageSyncPeriod.GREETING "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v16, v5

    .end local v5    # "maxSearch":Ljava/lang/String;
    .local v16, "maxSearch":Ljava/lang/String;
    sget-wide v4, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoMessageSyncPeriod;->GREETING:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 635
    const-string v1, "PushSyncDelay"

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 637
    .local v1, "pushSyncDelay":Ljava/lang/String;
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_15

    .line 638
    sget-object v3, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "pushSyncDelay "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 639
    invoke-static {v1}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    sput-wide v3, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoMessageSyncPeriod;->PUSH_SYNC_DELAY:J

    goto :goto_9

    .line 641
    :cond_15
    const-wide/16 v3, 0x7d00

    sput-wide v3, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoMessageSyncPeriod;->PUSH_SYNC_DELAY:J

    .line 643
    :goto_9
    return-void
.end method

.method public shouldEnableNetAPIPutFlag(Ljava/lang/String;)Z
    .locals 1
    .param p1, "appType"    # Ljava/lang/String;

    .line 666
    const-string v0, "RCSDATA"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 667
    const/4 v0, 0x0

    return v0

    .line 669
    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public shouldEnableNetAPIWorking(ZZZZ)Z
    .locals 0
    .param p1, "mIsNetworkValid"    # Z
    .param p2, "mIsDefaultMsgAppNative"    # Z
    .param p3, "mIsUserDeleteAccount"    # Z
    .param p4, "mIsProvisionSuccess"    # Z

    .line 649
    return p1
.end method

.method public updateHTTPHeader()V
    .locals 0

    .line 707
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;->updateUserAgentIDHeader()V

    .line 708
    return-void
.end method
