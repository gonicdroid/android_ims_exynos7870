.class public Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation;
.super Landroid/os/Handler;
.source "SPPPnsDeliveryConfirmation.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation$SPPResponse;
    }
.end annotation


# static fields
.field private static final CONFIRM_PNS_DELIVERY:I = 0x0

.field private static final HEADER_X_GUARANTEED_PROTOCOL_VERSION:Ljava/lang/String; = "x-guaranteedprotocol-version"

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final MAX_RETRY_COUNT:I = 0x3

.field private static final RESPONSE_CONFIRM_PNS_DELIVERY:I = 0x1

.field private static final RETRY_INTERVAL:[J

.field private static final SPP_CONTENT_LENGTH:Ljava/lang/String; = "0"

.field private static final X_GRT_PTC_VER:Ljava/lang/String; = "1.0"


# instance fields
.field private mCountRetry:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 20
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation;->LOG_TAG:Ljava/lang/String;

    .line 31
    const/4 v0, 0x3

    new-array v0, v0, [J

    fill-array-data v0, :array_0

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation;->RETRY_INTERVAL:[J

    return-void

    nop

    :array_0
    .array-data 8
        0x5
        0xa
        0x1e
    .end array-data
.end method

.method public constructor <init>(Landroid/os/Looper;)V
    .locals 2
    .param p1, "looper"    # Landroid/os/Looper;

    .line 36
    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 33
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation;->mCountRetry:I

    .line 37
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "created."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 38
    return-void
.end method

.method private buildReqestHeaders()Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 90
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 92
    .local v0, "headers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v1, "Accept"

    const-string v2, "application/json"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 93
    const-string v1, "Content-Length"

    const-string v2, "0"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 94
    const-string/jumbo v1, "x-guaranteedprotocol-version"

    const-string v2, "1.0"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    return-object v0
.end method

.method private executeSppRequest(Ljava/lang/String;)V
    .locals 8
    .param p1, "url"    # Ljava/lang/String;

    .line 61
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "executeSppRequest: url "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 62
    new-instance v2, Lcom/sec/internal/ims/entitlement/util/HttpHelper;

    invoke-direct {v2}, Lcom/sec/internal/ims/entitlement/util/HttpHelper;-><init>()V

    .line 63
    .local v2, "httpHelper":Lcom/sec/internal/ims/entitlement/util/HttpHelper;
    sget-object v3, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;->POST:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    .line 64
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation;->buildReqestHeaders()Ljava/util/Map;

    move-result-object v5

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation;->obtainMessage(I)Landroid/os/Message;

    move-result-object v7

    .line 63
    const/4 v6, 0x0

    move-object v4, p1

    invoke-virtual/range {v2 .. v7}, Lcom/sec/internal/ims/entitlement/util/HttpHelper;->executeRequest(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Landroid/os/Message;)V

    .line 65
    return-void
.end method

.method private handleSppResponse(Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation$SPPResponse;)V
    .locals 3
    .param p1, "sppResponse"    # Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation$SPPResponse;

    .line 68
    if-eqz p1, :cond_2

    .line 69
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleSppResponse: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation$SPPResponse;->responseCode:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 70
    iget v0, p1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation$SPPResponse;->responseCode:I

    const/16 v1, 0xc8

    if-eq v0, v1, :cond_0

    iget v0, p1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation$SPPResponse;->responseCode:I

    const/16 v1, 0xc9

    if-ne v0, v1, :cond_1

    .line 71
    :cond_0
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation;->mCountRetry:I

    .line 73
    :cond_1
    iget v0, p1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation$SPPResponse;->responseCode:I

    const/16 v1, 0x1f4

    if-ne v0, v1, :cond_3

    .line 74
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation;->retryConfirmationDelivery()V

    goto :goto_0

    .line 77
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleSppResponse: sppResponse is NULL!!!"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 79
    :cond_3
    :goto_0
    return-void
.end method

.method private parseSppResponse(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation$SPPResponse;
    .locals 6
    .param p1, "responseParams"    # Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    .line 100
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation$SPPResponse;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation$SPPResponse;-><init>(Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation;)V

    .line 101
    .local v0, "sppResponse":Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation$SPPResponse;
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getStatusCode()I

    move-result v1

    const/16 v2, 0xc8

    if-eq v1, v2, :cond_2

    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getStatusCode()I

    move-result v1

    const/16 v2, 0xc9

    if-ne v1, v2, :cond_0

    goto :goto_0

    .line 106
    :cond_0
    :try_start_0
    new-instance v1, Lcom/google/gson/Gson;

    invoke-direct {v1}, Lcom/google/gson/Gson;-><init>()V

    .line 107
    .local v1, "gson":Lcom/google/gson/Gson;
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getDataString()Ljava/lang/String;

    move-result-object v2

    .line 108
    .local v2, "json":Ljava/lang/String;
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 109
    const-class v3, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation$SPPResponse;

    invoke-virtual {v1, v2, v3}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation$SPPResponse;

    move-object v0, v3

    .line 110
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getStatusCode()I

    move-result v3

    iput v3, v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation$SPPResponse;->responseCode:I

    .line 111
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "parseSppResponse: errorCode "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation$SPPResponse;->errorCode:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " errorMessage "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    .line 117
    .end local v1    # "gson":Lcom/google/gson/Gson;
    .end local v2    # "json":Ljava/lang/String;
    :cond_1
    goto :goto_1

    .line 114
    :catch_0
    move-exception v1

    .line 115
    .local v1, "e":Lcom/google/gson/JsonSyntaxException;
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "parseSppResponse: cannot parse result"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 116
    invoke-virtual {v1}, Lcom/google/gson/JsonSyntaxException;->printStackTrace()V

    goto :goto_1

    .line 102
    .end local v1    # "e":Lcom/google/gson/JsonSyntaxException;
    :cond_2
    :goto_0
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "parseSppResponse: success"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 103
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getStatusCode()I

    move-result v1

    iput v1, v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation$SPPResponse;->responseCode:I

    .line 119
    :goto_1
    return-object v0
.end method

.method private retryConfirmationDelivery()V
    .locals 6

    .line 82
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "retryConfirmationDelivery: mCountRetry "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation;->mCountRetry:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 83
    iget v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation;->mCountRetry:I

    const/4 v1, 0x3

    if-ge v0, v1, :cond_0

    .line 84
    const/4 v1, 0x0

    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation;->RETRY_INTERVAL:[J

    aget-wide v2, v2, v0

    const-wide/16 v4, 0x3e8

    mul-long/2addr v2, v4

    invoke-virtual {p0, v1, v2, v3}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation;->sendEmptyMessageDelayed(IJ)Z

    .line 85
    iget v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation;->mCountRetry:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation;->mCountRetry:I

    .line 87
    :cond_0
    return-void
.end method


# virtual methods
.method public confirmPnsDelivery(Ljava/lang/String;)V
    .locals 1
    .param p1, "url"    # Ljava/lang/String;

    .line 41
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation;->removeMessages(I)V

    .line 42
    iput v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation;->mCountRetry:I

    .line 43
    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation;->sendMessage(Landroid/os/Message;)Z

    .line 44
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 48
    iget v0, p1, Landroid/os/Message;->what:I

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    .line 56
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown flow request: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 53
    :cond_0
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation;->parseSppResponse(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation$SPPResponse;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation;->handleSppResponse(Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation$SPPResponse;)V

    .line 54
    goto :goto_0

    .line 50
    :cond_1
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation;->executeSppRequest(Ljava/lang/String;)V

    .line 51
    nop

    .line 58
    :goto_0
    return-void
.end method
