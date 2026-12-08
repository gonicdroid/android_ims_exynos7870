.class public Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;
.super Ljava/lang/Object;
.source "WSGClient.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;

.field private static final mWsgMethodMessageIdForParsingResponseMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final mWsgRequestHttpMethodMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;",
            ">;"
        }
    .end annotation
.end field

.field private static sResponseLooper:Landroid/os/Looper;


# instance fields
.field private mContext:Landroid/content/Context;

.field private mDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

.field private mDeviceUid:Ljava/lang/String;

.field private mImei:Ljava/lang/String;

.field private mImsi:Ljava/lang/String;

.field private mNativeMsisdn:Ljava/lang/String;

.field private mWsgRequestUrlMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mWsgResponseHandler:Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGResponseHandler;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 29
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->LOG_TAG:Ljava/lang/String;

    .line 45
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mWsgRequestHttpMethodMap:Ljava/util/Map;

    .line 48
    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->initWsgRequestHttpMethodMap()V

    .line 49
    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->initWsgResponseLooper()V

    .line 77
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mWsgMethodMessageIdForParsingResponseMap:Ljava/util/Map;

    .line 80
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mWsgMethodMessageIdForParsingResponseMap:Ljava/util/Map;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "getTRN"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 81
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mWsgMethodMessageIdForParsingResponseMap:Ljava/util/Map;

    const/4 v1, 0x3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "getLineAttributes"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mWsgMethodMessageIdForParsingResponseMap:Ljava/util/Map;

    const/16 v1, 0x8

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "getLineType"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 83
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mWsgMethodMessageIdForParsingResponseMap:Ljava/util/Map;

    const/4 v1, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string/jumbo v2, "queryServiceSubscription"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 84
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mWsgMethodMessageIdForParsingResponseMap:Ljava/util/Map;

    const/4 v1, 0x4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "addToHuntGroup"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mWsgMethodMessageIdForParsingResponseMap:Ljava/util/Map;

    const/4 v1, 0x5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string/jumbo v2, "removeFromHuntGroup"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mWsgMethodMessageIdForParsingResponseMap:Ljava/util/Map;

    const/4 v1, 0x6

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "akaRequest"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 87
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mWsgMethodMessageIdForParsingResponseMap:Ljava/util/Map;

    const/4 v1, 0x7

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "akaChallenge"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "deviceUid"    # Ljava/lang/String;
    .param p3, "imsi"    # Ljava/lang/String;
    .param p4, "imei"    # Ljava/lang/String;

    .line 90
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mWsgRequestUrlMap:Ljava/util/Map;

    .line 91
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mContext:Landroid/content/Context;

    .line 92
    iput-object p2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mDeviceUid:Ljava/lang/String;

    .line 93
    iput-object p3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mImsi:Ljava/lang/String;

    .line 94
    iput-object p4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mImei:Ljava/lang/String;

    .line 95
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    .line 96
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGResponseHandler;

    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->sResponseLooper:Landroid/os/Looper;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGResponseHandler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mWsgResponseHandler:Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGResponseHandler;

    .line 99
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->populateWsgRequestUrlMap(Landroid/content/Context;)V

    .line 100
    return-void
.end method

.method private buildRequestHeaders(Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;)Ljava/util/Map;
    .locals 10
    .param p1, "wsgRequest"    # Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 237
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 241
    .local v0, "headers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mImei:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/entitlement/util/TmoUaHeaderHelper;->addTmoUaHeaders(Ljava/util/Map;Ljava/lang/String;)V

    .line 243
    iget-object v1, p1, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;->method:Ljava/lang/String;

    .line 244
    .local v1, "methodName":Ljava/lang/String;
    const-string v2, "addToHuntGroup"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    const-string v4, "getTRN"

    const-string/jumbo v5, "queryServiceSubscription"

    const-string/jumbo v6, "removeFromHuntGroup"

    if-nez v3, :cond_0

    .line 245
    invoke-virtual {v6, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 246
    invoke-virtual {v5, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 247
    invoke-virtual {v4, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 248
    const-string v3, "getLineType"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 250
    :cond_0
    iget-object v3, p1, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;->mSIT:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 251
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-wide v7, p1, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;->mLineId:J

    iget-object v9, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mDeviceUid:Ljava/lang/String;

    invoke-virtual {v3, v7, v8, v9}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getServiceInstanceForLocalDevice(JLjava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;

    move-result-object v3

    .line 253
    .local v3, "serviceInstanceDetail":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;
    iget-object v7, v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;->serviceInstanceToken:Ljava/lang/String;

    iput-object v7, p1, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;->mSIT:Ljava/lang/String;

    .line 256
    .end local v3    # "serviceInstanceDetail":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;
    :cond_1
    iget-object v3, p1, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;->mSIT:Ljava/lang/String;

    if-eqz v3, :cond_3

    .line 257
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "SIT="

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p1, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;->mSIT:Ljava/lang/String;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v7, "Authorization"

    invoke-interface {v0, v7, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 259
    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 260
    invoke-virtual {v6, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 261
    :cond_2
    move-object v2, p1

    check-cast v2, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupRequest;

    iget-object v2, v2, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupRequest;->smsCode:Ljava/lang/String;

    .line 262
    .local v2, "smsCode":Ljava/lang/String;
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 263
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "code="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ", SIT="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p1, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;->mSIT:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v7, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 270
    .end local v2    # "smsCode":Ljava/lang/String;
    :cond_3
    const-string v2, "getLineAttributes"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    const-string v3, "Accept"

    const-string v6, "Content-Type"

    const-string v7, "application/json"

    if-nez v2, :cond_4

    .line 271
    const-string v2, "akaRequest"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 272
    const-string v2, "akaChallenge"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 273
    :cond_4
    invoke-interface {v0, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 274
    invoke-interface {v0, v3, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 277
    :cond_5
    invoke-virtual {v5, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 278
    invoke-interface {v0, v3, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 281
    :cond_6
    invoke-virtual {v4, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 282
    const-string v2, "multipart/mixed; boundary=b_30244701-000a349a"

    invoke-interface {v0, v6, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 285
    :cond_7
    return-object v0
.end method

.method private getHttpRequestMethod(Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;)Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;
    .locals 2
    .param p1, "wsgRequest"    # Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;

    .line 227
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mWsgRequestHttpMethodMap:Ljava/util/Map;

    iget-object v1, p1, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;->method:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    return-object v0
.end method

.method private getRequestUrl(Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;)Ljava/lang/String;
    .locals 8
    .param p1, "wsgRequest"    # Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;

    .line 196
    iget-object v0, p1, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;->method:Ljava/lang/String;

    .line 197
    .local v0, "methodName":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mWsgRequestUrlMap:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 198
    .local v1, "url":Ljava/lang/String;
    if-eqz v1, :cond_7

    .line 202
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mWsgRequestUrlMap:Ljava/util/Map;

    const-string/jumbo v3, "queryServiceSubscription"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 203
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "?msisdn="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p1, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;->msisdn:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 205
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mNativeMsisdn:Ljava/lang/String;

    if-nez v2, :cond_1

    .line 206
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mDeviceUid:Ljava/lang/String;

    invoke-virtual {v2, v4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getNativeMsisdn(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mNativeMsisdn:Ljava/lang/String;

    .line 208
    :cond_1
    new-instance v2, Ljava/util/Formatter;

    invoke-direct {v2}, Ljava/util/Formatter;-><init>()V

    .line 210
    .local v2, "formatter":Ljava/util/Formatter;
    :try_start_0
    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mWsgRequestUrlMap:Ljava/util/Map;

    const-string v5, "addToHuntGroup"

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-nez v4, :cond_6

    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mWsgRequestUrlMap:Ljava/util/Map;

    const-string/jumbo v7, "removeFromHuntGroup"

    .line 211
    invoke-interface {v4, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_0

    .line 213
    :cond_2
    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mWsgRequestUrlMap:Ljava/util/Map;

    const-string v7, "getLineAttributes"

    invoke-interface {v4, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 214
    new-array v3, v5, [Ljava/lang/Object;

    iget-object v4, p1, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;->msisdn:Ljava/lang/String;

    aput-object v4, v3, v6

    invoke-virtual {v2, v1, v3}, Ljava/util/Formatter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/util/Formatter;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Formatter;->toString()Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 221
    invoke-virtual {v2}, Ljava/util/Formatter;->close()V

    .line 214
    return-object v3

    .line 215
    :cond_3
    :try_start_1
    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mWsgRequestUrlMap:Ljava/util/Map;

    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 216
    new-array v3, v5, [Ljava/lang/Object;

    iget-object v4, p1, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;->msisdn:Ljava/lang/String;

    aput-object v4, v3, v6

    invoke-virtual {v2, v1, v3}, Ljava/util/Formatter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/util/Formatter;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Formatter;->toString()Ljava/lang/String;

    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 221
    invoke-virtual {v2}, Ljava/util/Formatter;->close()V

    .line 216
    return-object v3

    .line 217
    :cond_4
    :try_start_2
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mWsgRequestUrlMap:Ljava/util/Map;

    const-string v4, "getLineType"

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 218
    new-array v3, v5, [Ljava/lang/Object;

    iget-object v4, p1, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;->msisdn:Ljava/lang/String;

    aput-object v4, v3, v6

    invoke-virtual {v2, v1, v3}, Ljava/util/Formatter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/util/Formatter;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Formatter;->toString()Ljava/lang/String;

    move-result-object v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 221
    invoke-virtual {v2}, Ljava/util/Formatter;->close()V

    .line 218
    return-object v3

    .line 221
    :cond_5
    invoke-virtual {v2}, Ljava/util/Formatter;->close()V

    .line 222
    nop

    .line 223
    return-object v1

    .line 212
    :cond_6
    :goto_0
    const/4 v3, 0x2

    :try_start_3
    new-array v3, v3, [Ljava/lang/Object;

    iget-object v4, p1, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;->msisdn:Ljava/lang/String;

    aput-object v4, v3, v6

    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mNativeMsisdn:Ljava/lang/String;

    aput-object v4, v3, v5

    invoke-virtual {v2, v1, v3}, Ljava/util/Formatter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/util/Formatter;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Formatter;->toString()Ljava/lang/String;

    move-result-object v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 221
    invoke-virtual {v2}, Ljava/util/Formatter;->close()V

    .line 212
    return-object v3

    .line 221
    :catchall_0
    move-exception v3

    invoke-virtual {v2}, Ljava/util/Formatter;->close()V

    throw v3

    .line 199
    .end local v2    # "formatter":Ljava/util/Formatter;
    :cond_7
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "No url is there for methodName:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " update it in WSGSettings and map"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method private static initWsgRequestHttpMethodMap()V
    .locals 3

    .line 59
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mWsgRequestHttpMethodMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;->POST:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    const-string v2, "akaRequest"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 60
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mWsgRequestHttpMethodMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;->POST:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    const-string v2, "akaChallenge"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 61
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mWsgRequestHttpMethodMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;->POST:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    const-string v2, "getTRN"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 62
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mWsgRequestHttpMethodMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;->GET:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    const-string v2, "getLineAttributes"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 63
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mWsgRequestHttpMethodMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;->GET:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    const-string v2, "getLineType"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mWsgRequestHttpMethodMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;->GET:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    const-string/jumbo v2, "queryServiceSubscription"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mWsgRequestHttpMethodMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;->PUT:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    const-string v2, "addToHuntGroup"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mWsgRequestHttpMethodMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;->DELETE:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    const-string/jumbo v2, "removeFromHuntGroup"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 67
    return-void
.end method

.method private static initWsgResponseLooper()V
    .locals 2

    .line 53
    new-instance v0, Landroid/os/HandlerThread;

    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->LOG_TAG:Ljava/lang/String;

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 54
    .local v0, "ht":Landroid/os/HandlerThread;
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 55
    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    sput-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->sResponseLooper:Landroid/os/Looper;

    .line 56
    return-void
.end method

.method private obtainParseResponseMessage(Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;Landroid/os/Message;)Landroid/os/Message;
    .locals 2
    .param p1, "wsgRequest"    # Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;
    .param p2, "callback"    # Landroid/os/Message;

    .line 290
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mWsgMethodMessageIdForParsingResponseMap:Ljava/util/Map;

    iget-object v1, p1, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;->method:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 291
    .local v0, "messageId":I
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mWsgResponseHandler:Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGResponseHandler;

    invoke-virtual {v1, v0, p2}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGResponseHandler;->obtainParsesponseMessage(ILandroid/os/Message;)Landroid/os/Message;

    move-result-object v1

    return-object v1
.end method

.method private populateWsgRequestUrlMap(Landroid/content/Context;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;

    .line 103
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mWsgRequestUrlMap:Ljava/util/Map;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mImsi:Ljava/lang/String;

    .line 104
    const-string/jumbo v2, "wsgAkaRequestUrl"

    invoke-static {p1, v1, v2}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->getConfigValue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 103
    const-string v2, "akaRequest"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 105
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mWsgRequestUrlMap:Ljava/util/Map;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mImsi:Ljava/lang/String;

    .line 106
    const-string/jumbo v2, "wsgAkaChallengeRequestUrl"

    invoke-static {p1, v1, v2}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->getConfigValue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 105
    const-string v2, "akaChallenge"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 107
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mWsgRequestUrlMap:Ljava/util/Map;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mImsi:Ljava/lang/String;

    .line 108
    const-string/jumbo v2, "trnUrl"

    invoke-static {p1, v1, v2}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->getConfigValue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 107
    const-string v2, "getTRN"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 109
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mWsgRequestUrlMap:Ljava/util/Map;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mImsi:Ljava/lang/String;

    .line 110
    const-string v2, "getLineAttributesUrl"

    invoke-static {p1, v1, v2}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->getConfigValue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 109
    const-string v2, "getLineAttributes"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 111
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mWsgRequestUrlMap:Ljava/util/Map;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mImsi:Ljava/lang/String;

    .line 112
    const-string v2, "getLineTypeUrl"

    invoke-static {p1, v1, v2}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->getConfigValue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 111
    const-string v2, "getLineType"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 113
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mWsgRequestUrlMap:Ljava/util/Map;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mImsi:Ljava/lang/String;

    .line 114
    const-string/jumbo v2, "wsgGetServiceAttributesUrl"

    invoke-static {p1, v1, v2}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->getConfigValue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 113
    const-string/jumbo v2, "queryServiceSubscription"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 115
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mWsgRequestUrlMap:Ljava/util/Map;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mImsi:Ljava/lang/String;

    .line 116
    const-string/jumbo v2, "wsgAddHuntGroupUrl"

    invoke-static {p1, v1, v2}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->getConfigValue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 115
    const-string v2, "addToHuntGroup"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 117
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mWsgRequestUrlMap:Ljava/util/Map;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mImsi:Ljava/lang/String;

    .line 118
    const-string/jumbo v2, "wsgRemoveHuntGroupUrl"

    invoke-static {p1, v1, v2}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->getConfigValue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 117
    const-string/jumbo v2, "removeFromHuntGroup"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 119
    return-void
.end method

.method private replacePlaceHolderWithValue(Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .param p1, "wsgRequest"    # Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;
    .param p2, "url"    # Ljava/lang/String;

    .line 167
    new-instance v0, Ljava/util/Formatter;

    invoke-direct {v0}, Ljava/util/Formatter;-><init>()V

    .line 169
    .local v0, "formatter":Ljava/util/Formatter;
    :try_start_0
    const-string v1, "addToHuntGroup"

    iget-object v2, p1, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;->method:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_4

    const-string/jumbo v1, "removeFromHuntGroup"

    iget-object v4, p1, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;->method:Ljava/lang/String;

    .line 170
    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 172
    :cond_0
    const-string v1, "getLineAttributes"

    iget-object v4, p1, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;->method:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 173
    new-array v1, v2, [Ljava/lang/Object;

    iget-object v2, p1, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;->msisdn:Ljava/lang/String;

    aput-object v2, v1, v3

    invoke-virtual {v0, p2, v1}, Ljava/util/Formatter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/util/Formatter;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Formatter;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 180
    invoke-virtual {v0}, Ljava/util/Formatter;->close()V

    .line 173
    return-object v1

    .line 174
    :cond_1
    :try_start_1
    const-string/jumbo v1, "queryServiceSubscription"

    iget-object v4, p1, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;->method:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 175
    new-array v1, v2, [Ljava/lang/Object;

    iget-object v2, p1, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;->msisdn:Ljava/lang/String;

    aput-object v2, v1, v3

    invoke-virtual {v0, p2, v1}, Ljava/util/Formatter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/util/Formatter;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Formatter;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 180
    invoke-virtual {v0}, Ljava/util/Formatter;->close()V

    .line 175
    return-object v1

    .line 176
    :cond_2
    :try_start_2
    const-string v1, "getLineType"

    iget-object v4, p1, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;->method:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 177
    new-array v1, v2, [Ljava/lang/Object;

    iget-object v2, p1, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;->msisdn:Ljava/lang/String;

    aput-object v2, v1, v3

    invoke-virtual {v0, p2, v1}, Ljava/util/Formatter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/util/Formatter;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Formatter;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 180
    invoke-virtual {v0}, Ljava/util/Formatter;->close()V

    .line 177
    return-object v1

    .line 180
    :cond_3
    invoke-virtual {v0}, Ljava/util/Formatter;->close()V

    .line 181
    nop

    .line 182
    return-object p2

    .line 171
    :cond_4
    :goto_0
    const/4 v1, 0x2

    :try_start_3
    new-array v1, v1, [Ljava/lang/Object;

    iget-object v4, p1, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;->msisdn:Ljava/lang/String;

    aput-object v4, v1, v3

    iget-object v3, p1, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;->mNativeMsisdn:Ljava/lang/String;

    aput-object v3, v1, v2

    invoke-virtual {v0, p2, v1}, Ljava/util/Formatter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/util/Formatter;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Formatter;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 180
    invoke-virtual {v0}, Ljava/util/Formatter;->close()V

    .line 171
    return-object v1

    .line 180
    :catchall_0
    move-exception v1

    invoke-virtual {v0}, Ljava/util/Formatter;->close()V

    throw v1
.end method


# virtual methods
.method public executeMultipartRequest(Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;Ljava/util/List;Landroid/os/Message;)V
    .locals 7
    .param p1, "wsgRequest"    # Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;
    .param p3, "callback"    # Landroid/os/Message;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/util/httpclient/HttpPostBody;",
            ">;",
            "Landroid/os/Message;",
            ")V"
        }
    .end annotation

    .line 189
    .local p2, "multiparts":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;"
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->getRequestUrl(Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;)Ljava/lang/String;

    move-result-object v6

    .line 190
    .local v6, "requestUrl":Ljava/lang/String;
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "request url:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 191
    new-instance v0, Lcom/sec/internal/ims/entitlement/util/HttpHelper;

    invoke-direct {v0}, Lcom/sec/internal/ims/entitlement/util/HttpHelper;-><init>()V

    .line 192
    .local v0, "httpHelper":Lcom/sec/internal/ims/entitlement/util/HttpHelper;
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->getHttpRequestMethod(Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;)Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    move-result-object v1

    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->buildRequestHeaders(Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;)Ljava/util/Map;

    move-result-object v3

    move-object v2, v6

    move-object v4, p2

    move-object v5, p3

    invoke-virtual/range {v0 .. v5}, Lcom/sec/internal/ims/entitlement/util/HttpHelper;->executeMultipartRequest(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Landroid/os/Message;)V

    .line 193
    return-void
.end method

.method public executeRequest(Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;Ljava/lang/String;Landroid/os/Message;)V
    .locals 7
    .param p1, "wsgRequest"    # Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;
    .param p2, "postBody"    # Ljava/lang/String;
    .param p3, "callback"    # Landroid/os/Message;

    .line 130
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->getRequestUrl(Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;)Ljava/lang/String;

    move-result-object v6

    .line 131
    .local v6, "requestUrl":Ljava/lang/String;
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "request url:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 132
    new-instance v0, Lcom/sec/internal/ims/entitlement/util/HttpHelper;

    invoke-direct {v0}, Lcom/sec/internal/ims/entitlement/util/HttpHelper;-><init>()V

    .line 133
    .local v0, "httpHelper":Lcom/sec/internal/ims/entitlement/util/HttpHelper;
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->getHttpRequestMethod(Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;)Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    move-result-object v1

    .line 134
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->buildRequestHeaders(Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;)Ljava/util/Map;

    move-result-object v3

    invoke-direct {p0, p1, p3}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->obtainParseResponseMessage(Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;Landroid/os/Message;)Landroid/os/Message;

    move-result-object v5

    .line 133
    move-object v2, v6

    move-object v4, p2

    invoke-virtual/range {v0 .. v5}, Lcom/sec/internal/ims/entitlement/util/HttpHelper;->executeRequest(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Landroid/os/Message;)V

    .line 135
    return-void
.end method

.method public executeRequest(Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;Ljava/lang/String;Landroid/os/Message;Ljava/util/Map;)V
    .locals 8
    .param p1, "wsgRequest"    # Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;
    .param p2, "postBody"    # Ljava/lang/String;
    .param p3, "callback"    # Landroid/os/Message;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;",
            "Ljava/lang/String;",
            "Landroid/os/Message;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 147
    .local p4, "pHeaders":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v0, p1, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;->mRequestUrl:Ljava/lang/String;

    .line 148
    .local v0, "requestUrl":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 149
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->getRequestUrl(Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;)Ljava/lang/String;

    move-result-object v0

    .line 151
    :cond_0
    invoke-direct {p0, p1, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->replacePlaceHolderWithValue(Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 153
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "request url:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 154
    move-object v1, p4

    .line 155
    .local v1, "headers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    if-eqz p4, :cond_2

    invoke-interface {p4}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    .line 159
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->mImei:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/sec/internal/ims/entitlement/util/TmoUaHeaderHelper;->addTmoUaHeaders(Ljava/util/Map;Ljava/lang/String;)V

    move-object v7, v1

    goto :goto_1

    .line 156
    :cond_2
    :goto_0
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->buildRequestHeaders(Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;)Ljava/util/Map;

    move-result-object v1

    move-object v7, v1

    .line 161
    .end local v1    # "headers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .local v7, "headers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    :goto_1
    new-instance v1, Lcom/sec/internal/ims/entitlement/util/HttpHelper;

    invoke-direct {v1}, Lcom/sec/internal/ims/entitlement/util/HttpHelper;-><init>()V

    .line 162
    .local v1, "httpHelper":Lcom/sec/internal/ims/entitlement/util/HttpHelper;
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->getHttpRequestMethod(Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;)Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    move-result-object v2

    .line 163
    invoke-direct {p0, p1, p3}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->obtainParseResponseMessage(Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;Landroid/os/Message;)Landroid/os/Message;

    move-result-object v6

    .line 162
    move-object v3, v0

    move-object v4, v7

    move-object v5, p2

    invoke-virtual/range {v1 .. v6}, Lcom/sec/internal/ims/entitlement/util/HttpHelper;->executeRequest(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Landroid/os/Message;)V

    .line 164
    return-void
.end method
