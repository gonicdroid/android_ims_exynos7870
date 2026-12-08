.class public Lcom/sec/internal/ims/config/SharedInfo;
.super Ljava/lang/Object;
.source "SharedInfo.java"


# instance fields
.field private final LOG_TAG:Ljava/lang/String;

.field private mClientVersion:Ljava/lang/String;

.field private mHttpHeader:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private mHttpParam:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mHttpResponse:Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

.field private mHttpUrl:Ljava/lang/String;

.field private mInternal503ErrRetryCount:I

.field private mInternal511ErrRetryCount:I

.field private mInternalErrRetryCount:I

.field private mIsRcsByUser:Z

.field private mOtp:Ljava/lang/String;

.field private mParsedXml:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mRcsAppList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mRcsProfile:Ljava/lang/String;

.field private mRcsProvisioningVersion:Ljava/lang/String;

.field private mRcsState:Ljava/lang/String;

.field private mRcsVersion:Ljava/lang/String;

.field private mUserImsi:Ljava/lang/String;

.field private mUserMsisdn:Ljava/lang/String;

.field private mXml:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "rcsProfile"    # Ljava/lang/String;
    .param p3, "rcsVersion"    # Ljava/lang/String;
    .param p4, "clientVersion"    # Ljava/lang/String;
    .param p5, "provisioningVersion"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 68
    .local p6, "appList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    const-class v0, Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->LOG_TAG:Ljava/lang/String;

    .line 34
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->mHttpUrl:Ljava/lang/String;

    .line 35
    new-instance v1, Ljava/util/TreeMap;

    sget-object v2, Ljava/lang/String;->CASE_INSENSITIVE_ORDER:Ljava/util/Comparator;

    invoke-direct {v1, v2}, Ljava/util/TreeMap;-><init>(Ljava/util/Comparator;)V

    iput-object v1, p0, Lcom/sec/internal/ims/config/SharedInfo;->mHttpHeader:Ljava/util/Map;

    .line 37
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/config/SharedInfo;->mHttpParam:Ljava/util/Map;

    .line 39
    iput-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->mHttpResponse:Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    .line 40
    iput-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->mOtp:Ljava/lang/String;

    .line 41
    const-string v1, ""

    iput-object v1, p0, Lcom/sec/internal/ims/config/SharedInfo;->mUserMsisdn:Ljava/lang/String;

    .line 43
    iput-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->mXml:Ljava/lang/String;

    .line 44
    iput-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->mParsedXml:Ljava/util/Map;

    .line 46
    iput-object v1, p0, Lcom/sec/internal/ims/config/SharedInfo;->mUserImsi:Ljava/lang/String;

    .line 48
    iput-object v1, p0, Lcom/sec/internal/ims/config/SharedInfo;->mRcsState:Ljava/lang/String;

    .line 50
    iput-object v1, p0, Lcom/sec/internal/ims/config/SharedInfo;->mRcsProfile:Ljava/lang/String;

    .line 52
    iput-object v1, p0, Lcom/sec/internal/ims/config/SharedInfo;->mRcsVersion:Ljava/lang/String;

    .line 54
    iput-object v1, p0, Lcom/sec/internal/ims/config/SharedInfo;->mRcsProvisioningVersion:Ljava/lang/String;

    .line 56
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->mRcsAppList:Ljava/util/List;

    .line 58
    iput-object v1, p0, Lcom/sec/internal/ims/config/SharedInfo;->mClientVersion:Ljava/lang/String;

    .line 60
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->mInternalErrRetryCount:I

    .line 62
    iput-boolean v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->mIsRcsByUser:Z

    .line 64
    iput v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->mInternal503ErrRetryCount:I

    .line 66
    iput v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->mInternal511ErrRetryCount:I

    .line 69
    iput-object p2, p0, Lcom/sec/internal/ims/config/SharedInfo;->mRcsProfile:Ljava/lang/String;

    .line 70
    iput-object p3, p0, Lcom/sec/internal/ims/config/SharedInfo;->mRcsVersion:Ljava/lang/String;

    .line 71
    iput-object p4, p0, Lcom/sec/internal/ims/config/SharedInfo;->mClientVersion:Ljava/lang/String;

    .line 72
    iput-object p5, p0, Lcom/sec/internal/ims/config/SharedInfo;->mRcsProvisioningVersion:Ljava/lang/String;

    .line 73
    iput-object p6, p0, Lcom/sec/internal/ims/config/SharedInfo;->mRcsAppList:Ljava/util/List;

    .line 74
    iget-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SharedInfo: rcsProfile = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 75
    return-void
.end method

.method private getCMCCInitHttpHeaders()Ljava/util/Map;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 296
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    .line 297
    .local v0, "currentLocale":Ljava/util/Locale;
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 299
    .local v1, "headers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/String;

    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/sec/internal/ims/config/SharedInfo;->getHost(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    const-string v4, "Host"

    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 300
    new-array v3, v2, [Ljava/lang/String;

    invoke-direct {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUserAgent()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v5

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    const-string v4, "User-Agent"

    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 301
    const-string v3, "Keep-Alive"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    const-string v4, "Connection"

    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 303
    if-eqz v0, :cond_0

    .line 304
    new-array v2, v2, [Ljava/lang/String;

    .line 305
    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v3

    const-string v4, "-"

    invoke-virtual {v3, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v5

    .line 304
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    const-string v3, "Accept-Language"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 307
    :cond_0
    const-string v2, "max-age=0"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    const-string v3, "Cache-Control"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 308
    return-object v1
.end method

.method private getCMCCInitHttpsHeaders()Ljava/util/Map;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 335
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    .line 336
    .local v0, "currentLocale":Ljava/util/Locale;
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 338
    .local v1, "headers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/String;

    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/sec/internal/ims/config/SharedInfo;->getHost(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    const-string v4, "Host"

    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 339
    new-array v3, v2, [Ljava/lang/String;

    invoke-direct {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUserAgent()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v5

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    const-string v4, "User-Agent"

    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 340
    const-string v3, "Keep-Alive"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    const-string v4, "Connection"

    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 342
    if-eqz v0, :cond_0

    .line 343
    new-array v2, v2, [Ljava/lang/String;

    .line 344
    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v3

    const-string v4, "-"

    invoke-virtual {v3, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v5

    .line 343
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    const-string v3, "Accept-Language"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 348
    :cond_0
    return-object v1
.end method

.method private getHost(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "url"    # Ljava/lang/String;

    .line 369
    const-string v0, ""

    if-nez p1, :cond_0

    .line 370
    return-object v0

    .line 372
    :cond_0
    const-string v1, "https?://"

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 373
    .local v0, "host":Ljava/lang/String;
    const/16 v1, 0x2f

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 374
    .local v1, "indexOfSlash":I
    if-lez v1, :cond_1

    .line 375
    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 377
    :cond_1
    return-object v0
.end method

.method private getInitHttpHeaders()Ljava/util/Map;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 278
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    .line 279
    .local v0, "currentLocale":Ljava/util/Locale;
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 281
    .local v1, "headers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/String;

    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/sec/internal/ims/config/SharedInfo;->getHost(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    const-string v4, "Host"

    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 282
    new-array v3, v2, [Ljava/lang/String;

    invoke-direct {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUserAgent()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v5

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    const-string v4, "User-Agent"

    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 283
    const-string v3, "Keep-Alive"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    const-string v4, "Connection"

    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 285
    if-eqz v0, :cond_0

    .line 286
    new-array v2, v2, [Ljava/lang/String;

    .line 288
    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v3

    const-string v4, "-"

    invoke-virtual {v3, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 289
    invoke-virtual {v0}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v5

    .line 288
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 286
    const-string v3, "Accept-Language"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 291
    :cond_0
    const-string v2, "max-age=0"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    const-string v3, "Cache-Control"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 292
    return-object v1
.end method

.method private getInitHttpParams()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 312
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 313
    .local v0, "params":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    return-object v0
.end method

.method private getInitHttpsHeaders()Ljava/util/Map;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 317
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    .line 318
    .local v0, "currentLocale":Ljava/util/Locale;
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 320
    .local v1, "headers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/String;

    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/sec/internal/ims/config/SharedInfo;->getHost(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    const-string v4, "Host"

    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 321
    new-array v3, v2, [Ljava/lang/String;

    invoke-direct {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUserAgent()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v5

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    const-string v4, "User-Agent"

    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 322
    const-string v3, "Keep-Alive"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    const-string v4, "Connection"

    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 324
    if-eqz v0, :cond_0

    .line 325
    new-array v2, v2, [Ljava/lang/String;

    .line 327
    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v3

    const-string v4, "-"

    invoke-virtual {v3, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 328
    invoke-virtual {v0}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v5

    .line 327
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 325
    const-string v3, "Accept-Language"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 330
    :cond_0
    const-string v2, "max-age=0"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    const-string v3, "Cache-Control"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 331
    return-object v1
.end method

.method private getInitHttpsParams()Ljava/util/Map;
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

    .line 352
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 355
    .local v0, "params":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    const-string/jumbo v1, "vers"

    const-string v2, "0"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 356
    iget-object v1, p0, Lcom/sec/internal/ims/config/SharedInfo;->mRcsVersion:Ljava/lang/String;

    const-string/jumbo v2, "rcs_version"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 357
    iget-object v1, p0, Lcom/sec/internal/ims/config/SharedInfo;->mRcsProfile:Ljava/lang/String;

    const-string/jumbo v2, "rcs_profile"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 358
    const-string v1, "client_vendor"

    const-string v2, "SEC"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 359
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "RCSAndr-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/config/SharedInfo;->mClientVersion:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "client_version"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 360
    return-object v0
.end method

.method private getInitHttpsParamsSPR()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 364
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 365
    .local v0, "params":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    return-object v0
.end method

.method private getUserAgent()Ljava/lang/String;
    .locals 11

    .line 383
    iget-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->mRcsProfile:Ljava/lang/String;

    invoke-static {v0}, Lcom/sec/internal/ims/config/ConfigContract$BUILD;->getTerminalModel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 384
    .local v0, "model":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/config/SharedInfo;->mRcsProfile:Ljava/lang/String;

    invoke-static {v1}, Lcom/sec/internal/ims/config/ConfigContract$BUILD;->getTerminalSwVersion(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 386
    .local v1, "version":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v2

    .line 387
    .local v2, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    if-nez v2, :cond_0

    .line 388
    iget-object v3, p0, Lcom/sec/internal/ims/config/SharedInfo;->LOG_TAG:Ljava/lang/String;

    const-string v4, "getUserAgent: SimManager is null, return"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 389
    const-string v3, ""

    return-object v3

    .line 391
    :cond_0
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v3

    .line 392
    .local v3, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v4, Lcom/sec/internal/ims/util/Mno;->TMOBILE:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x3

    if-nez v4, :cond_3

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->SFR:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->TMOBILE_CZ:Lcom/sec/internal/ims/util/Mno;

    .line 393
    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_1

    .line 397
    :cond_1
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-le v4, v5, :cond_2

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v5

    .line 398
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v6

    .line 397
    invoke-virtual {v1, v4, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    goto :goto_0

    .line 398
    :cond_2
    move-object v4, v1

    :goto_0
    move-object v1, v4

    goto :goto_3

    .line 394
    :cond_3
    :goto_1
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v6, 0x8

    if-le v4, v6, :cond_4

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v6

    .line 395
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v6

    .line 394
    invoke-virtual {v1, v4, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    goto :goto_2

    .line 395
    :cond_4
    move-object v4, v1

    :goto_2
    move-object v1, v4

    .line 401
    :goto_3
    invoke-virtual {v3}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v4

    const/4 v6, 0x2

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-eqz v4, :cond_9

    .line 402
    sget-object v4, Lcom/sec/internal/ims/config/ConfigContract$BUILD;->TERMINAL_OS_VERSION:Ljava/lang/String;

    .line 403
    .local v4, "osVersion":Ljava/lang/String;
    const-string v9, ""

    .line 404
    .local v9, "omcCode":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->isSKTOmcCode()Z

    move-result v10

    if-eqz v10, :cond_5

    .line 405
    const-string v9, "SKT"

    goto :goto_4

    .line 406
    :cond_5
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->isKTTOmcCode()Z

    move-result v10

    if-eqz v10, :cond_6

    .line 407
    const-string v9, "KT"

    goto :goto_4

    .line 408
    :cond_6
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->isLGTOmcCode()Z

    move-result v10

    if-eqz v10, :cond_7

    .line 409
    const-string v9, "LGU"

    goto :goto_4

    .line 410
    :cond_7
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->isKorOpenOmcCode()Z

    move-result v10

    if-eqz v10, :cond_8

    .line 411
    const-string v9, "OMD"

    .line 414
    :cond_8
    :goto_4
    new-array v5, v5, [Ljava/lang/Object;

    aput-object v0, v5, v8

    aput-object v1, v5, v7

    aput-object v9, v5, v6

    const-string v6, "TTA-RCS/1.0 %s/%s Device_Type/RCS_Android_Phone %s"

    invoke-static {v6, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    return-object v5

    .line 416
    .end local v4    # "osVersion":Ljava/lang/String;
    .end local v9    # "omcCode":Ljava/lang/String;
    :cond_9
    new-array v4, v5, [Ljava/lang/Object;

    aput-object v0, v4, v8

    aput-object v1, v4, v7

    iget-object v5, p0, Lcom/sec/internal/ims/config/SharedInfo;->mClientVersion:Ljava/lang/String;

    aput-object v5, v4, v6

    const-string v5, "IM-client/OMA1.0 Samsung/%s-%s Samsung-RCS/%s"

    invoke-static {v5, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    return-object v4
.end method


# virtual methods
.method public addHttpHeader(Ljava/lang/String;Ljava/util/List;)V
    .locals 1
    .param p1, "field"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 216
    .local p2, "values":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->mHttpHeader:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 217
    return-void
.end method

.method public addHttpParam(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .line 224
    iget-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->mHttpParam:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 225
    return-void
.end method

.method public changeConfigProxyUriForHttp()V
    .locals 3

    .line 188
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    const-string v1, "/cookie/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 189
    iget-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->LOG_TAG:Ljava/lang/String;

    const-string v1, "ConfigProxyUri: change cookie -> conf"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 190
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    const-string v1, "cookie"

    const-string v2, "conf"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/SharedInfo;->setUrl(Ljava/lang/String;)V

    .line 192
    :cond_0
    return-void
.end method

.method public getHttpHeaders()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 212
    iget-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->mHttpHeader:Ljava/util/Map;

    return-object v0
.end method

.method public getHttpParams()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 220
    iget-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->mHttpParam:Ljava/util/Map;

    return-object v0
.end method

.method public getHttpResponse()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;
    .locals 1

    .line 232
    iget-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->mHttpResponse:Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    return-object v0
.end method

.method public getInternal503ErrRetryCount()I
    .locals 1

    .line 445
    iget v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->mInternal503ErrRetryCount:I

    return v0
.end method

.method public getInternal511ErrRetryCount()I
    .locals 1

    .line 453
    iget v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->mInternal511ErrRetryCount:I

    return v0
.end method

.method public getInternalErrRetryCount()I
    .locals 1

    .line 429
    iget v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->mInternalErrRetryCount:I

    return v0
.end method

.method public getOtp()Ljava/lang/String;
    .locals 1

    .line 256
    iget-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->mOtp:Ljava/lang/String;

    return-object v0
.end method

.method public getParsedXml()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 248
    iget-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->mParsedXml:Ljava/util/Map;

    return-object v0
.end method

.method public getRcsState()Ljava/lang/String;
    .locals 1

    .line 421
    iget-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->mRcsState:Ljava/lang/String;

    return-object v0
.end method

.method public getUrl()Ljava/lang/String;
    .locals 1

    .line 204
    iget-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->mHttpUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getUserMsisdn()Ljava/lang/String;
    .locals 1

    .line 264
    iget-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->mUserMsisdn:Ljava/lang/String;

    return-object v0
.end method

.method public getXml()Ljava/lang/String;
    .locals 1

    .line 240
    iget-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->mXml:Ljava/lang/String;

    return-object v0
.end method

.method public isRcsByUser()Z
    .locals 1

    .line 437
    iget-boolean v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->mIsRcsByUser:Z

    return v0
.end method

.method public resetHttpSPR()V
    .locals 4

    .line 119
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    const-string v1, "http://"

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    const-string v2, "https://"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 120
    iget-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->LOG_TAG:Ljava/lang/String;

    const-string v3, "change https -> http"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 121
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/SharedInfo;->setUrl(Ljava/lang/String;)V

    .line 123
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 124
    iget-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->LOG_TAG:Ljava/lang/String;

    const-string v2, "change enriched header -> http"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 125
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    const-string v2, "http://oap7.sprintpcs.com/http://"

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/SharedInfo;->setUrl(Ljava/lang/String;)V

    .line 127
    :cond_1
    invoke-direct {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getInitHttpHeaders()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->mHttpHeader:Ljava/util/Map;

    .line 128
    invoke-direct {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getInitHttpParams()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->mHttpParam:Ljava/util/Map;

    .line 129
    return-void
.end method

.method public setHttpCMCC()V
    .locals 3

    .line 93
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    const-string v1, "https://"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 94
    iget-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->LOG_TAG:Ljava/lang/String;

    const-string v2, "change https -> http"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 95
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    const-string v2, "http://"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/SharedInfo;->setUrl(Ljava/lang/String;)V

    .line 97
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    const-string v1, ":443"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 98
    iget-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->LOG_TAG:Ljava/lang/String;

    const-string v2, "change port 443 -> 80"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 99
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    const-string v2, ":80"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/SharedInfo;->setUrl(Ljava/lang/String;)V

    .line 101
    :cond_1
    invoke-direct {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getCMCCInitHttpHeaders()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->mHttpHeader:Ljava/util/Map;

    .line 102
    invoke-direct {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getInitHttpParams()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->mHttpParam:Ljava/util/Map;

    .line 103
    return-void
.end method

.method public setHttpClean()V
    .locals 1

    .line 79
    invoke-direct {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getInitHttpHeaders()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->mHttpHeader:Ljava/util/Map;

    .line 80
    invoke-direct {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getInitHttpParams()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->mHttpParam:Ljava/util/Map;

    .line 81
    return-void
.end method

.method public setHttpDefault()V
    .locals 3

    .line 84
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    const-string v1, "https://"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 85
    iget-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->LOG_TAG:Ljava/lang/String;

    const-string v2, "change https -> http"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 86
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    const-string v2, "http://"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/SharedInfo;->setUrl(Ljava/lang/String;)V

    .line 88
    :cond_0
    invoke-direct {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getInitHttpHeaders()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->mHttpHeader:Ljava/util/Map;

    .line 89
    invoke-direct {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getInitHttpParams()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->mHttpParam:Ljava/util/Map;

    .line 90
    return-void
.end method

.method public setHttpProxyDefault()V
    .locals 3

    .line 195
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    const-string v1, "https://"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 196
    iget-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->LOG_TAG:Ljava/lang/String;

    const-string v2, "change https -> http"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 197
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    const-string v2, "http://"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/SharedInfo;->setUrl(Ljava/lang/String;)V

    .line 199
    :cond_0
    invoke-direct {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getInitHttpsHeaders()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->mHttpHeader:Ljava/util/Map;

    .line 200
    invoke-direct {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getInitHttpsParams()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->mHttpParam:Ljava/util/Map;

    .line 201
    return-void
.end method

.method public setHttpResponse(Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;)V
    .locals 0
    .param p1, "response"    # Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    .line 236
    iput-object p1, p0, Lcom/sec/internal/ims/config/SharedInfo;->mHttpResponse:Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    .line 237
    return-void
.end method

.method public setHttpSPR()V
    .locals 4

    .line 106
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    const-string v1, "http://"

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    const-string v2, "https://"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 107
    iget-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->LOG_TAG:Ljava/lang/String;

    const-string v3, "change https -> http"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 108
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/SharedInfo;->setUrl(Ljava/lang/String;)V

    .line 110
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 111
    iget-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->LOG_TAG:Ljava/lang/String;

    const-string v2, "change http -> enriched header"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 112
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    const-string v2, "http://oap7.sprintpcs.com/http://"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/SharedInfo;->setUrl(Ljava/lang/String;)V

    .line 114
    :cond_1
    invoke-direct {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getInitHttpHeaders()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->mHttpHeader:Ljava/util/Map;

    .line 115
    invoke-direct {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getInitHttpParams()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->mHttpParam:Ljava/util/Map;

    .line 116
    return-void
.end method

.method public setHttpsCMCC()V
    .locals 4

    .line 156
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    const-string v1, "http://"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 157
    iget-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->LOG_TAG:Ljava/lang/String;

    const-string v2, "change http -> https"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 158
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    const-string v2, "https://"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/SharedInfo;->setUrl(Ljava/lang/String;)V

    .line 161
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    const-string v1, ":443"

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    const-string v2, ":8080"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 162
    iget-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->LOG_TAG:Ljava/lang/String;

    const-string v3, "change port 8080 -> 443"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 163
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/SharedInfo;->setUrl(Ljava/lang/String;)V

    .line 166
    :cond_1
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    const-string v2, ":80"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 167
    iget-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->LOG_TAG:Ljava/lang/String;

    const-string v3, "change port 80 -> 443"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/SharedInfo;->setUrl(Ljava/lang/String;)V

    .line 170
    :cond_2
    invoke-direct {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getCMCCInitHttpsHeaders()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->mHttpHeader:Ljava/util/Map;

    .line 171
    invoke-direct {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getInitHttpsParams()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->mHttpParam:Ljava/util/Map;

    .line 172
    return-void
.end method

.method public setHttpsDefault()V
    .locals 3

    .line 132
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    const-string v1, "http://"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 133
    iget-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->LOG_TAG:Ljava/lang/String;

    const-string v2, "change http -> https"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 134
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    const-string v2, "https://"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/SharedInfo;->setUrl(Ljava/lang/String;)V

    .line 136
    :cond_0
    invoke-direct {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getInitHttpsHeaders()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->mHttpHeader:Ljava/util/Map;

    .line 137
    invoke-direct {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getInitHttpsParams()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->mHttpParam:Ljava/util/Map;

    .line 138
    return-void
.end method

.method public setHttpsSPR()V
    .locals 4

    .line 175
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    const-string v1, "https://"

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    const-string v2, "http://"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 176
    iget-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->LOG_TAG:Ljava/lang/String;

    const-string v3, "change http -> https"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 177
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/SharedInfo;->setUrl(Ljava/lang/String;)V

    .line 179
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    const-string v2, "https://oap7.sprintpcs.com/https://"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 180
    iget-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->LOG_TAG:Ljava/lang/String;

    const-string v3, "change enriched header -> https"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 181
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/SharedInfo;->setUrl(Ljava/lang/String;)V

    .line 183
    :cond_1
    invoke-direct {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getInitHttpsHeaders()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->mHttpHeader:Ljava/util/Map;

    .line 184
    invoke-direct {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getInitHttpsParamsSPR()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->mHttpParam:Ljava/util/Map;

    .line 185
    return-void
.end method

.method public setHttpsWithPreviousCookies()V
    .locals 2

    .line 148
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->getHttpHeaders()Ljava/util/Map;

    move-result-object v0

    const-string v1, "Cookie"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 149
    .local v0, "lastCookies":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/SharedInfo;->setHttpsDefault()V

    .line 150
    if-eqz v0, :cond_0

    .line 151
    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpHeader(Ljava/lang/String;Ljava/util/List;)V

    .line 153
    :cond_0
    return-void
.end method

.method public setInternal503ErrRetryCount(I)V
    .locals 0
    .param p1, "count"    # I

    .line 449
    iput p1, p0, Lcom/sec/internal/ims/config/SharedInfo;->mInternal503ErrRetryCount:I

    .line 450
    return-void
.end method

.method public setInternal511ErrRetryCount(I)V
    .locals 0
    .param p1, "count"    # I

    .line 457
    iput p1, p0, Lcom/sec/internal/ims/config/SharedInfo;->mInternal511ErrRetryCount:I

    .line 458
    return-void
.end method

.method public setInternalErrRetryCount(I)V
    .locals 0
    .param p1, "count"    # I

    .line 433
    iput p1, p0, Lcom/sec/internal/ims/config/SharedInfo;->mInternalErrRetryCount:I

    .line 434
    return-void
.end method

.method public setOtp(Ljava/lang/String;)V
    .locals 0
    .param p1, "otp"    # Ljava/lang/String;

    .line 260
    iput-object p1, p0, Lcom/sec/internal/ims/config/SharedInfo;->mOtp:Ljava/lang/String;

    .line 261
    return-void
.end method

.method public setParsedXml(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 252
    .local p1, "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/config/SharedInfo;->mParsedXml:Ljava/util/Map;

    .line 253
    return-void
.end method

.method public setRcsByUser(Z)V
    .locals 0
    .param p1, "isRcsByUser"    # Z

    .line 441
    iput-boolean p1, p0, Lcom/sec/internal/ims/config/SharedInfo;->mIsRcsByUser:Z

    .line 442
    return-void
.end method

.method public setRcsState(Ljava/lang/String;)V
    .locals 0
    .param p1, "rcsState"    # Ljava/lang/String;

    .line 425
    iput-object p1, p0, Lcom/sec/internal/ims/config/SharedInfo;->mRcsState:Ljava/lang/String;

    .line 426
    return-void
.end method

.method public setUrl(Ljava/lang/String;)V
    .locals 0
    .param p1, "url"    # Ljava/lang/String;

    .line 208
    iput-object p1, p0, Lcom/sec/internal/ims/config/SharedInfo;->mHttpUrl:Ljava/lang/String;

    .line 209
    return-void
.end method

.method public setUserImsi(Ljava/lang/String;)V
    .locals 3
    .param p1, "mimsi"    # Ljava/lang/String;

    .line 272
    iput-object p1, p0, Lcom/sec/internal/ims/config/SharedInfo;->mUserImsi:Ljava/lang/String;

    .line 273
    iget-object v0, p0, Lcom/sec/internal/ims/config/SharedInfo;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setUserImsi:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/config/SharedInfo;->mUserImsi:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 274
    return-void
.end method

.method public setUserMsisdn(Ljava/lang/String;)V
    .locals 0
    .param p1, "msisdn"    # Ljava/lang/String;

    .line 268
    iput-object p1, p0, Lcom/sec/internal/ims/config/SharedInfo;->mUserMsisdn:Ljava/lang/String;

    .line 269
    return-void
.end method

.method public setXml(Ljava/lang/String;)V
    .locals 0
    .param p1, "xml"    # Ljava/lang/String;

    .line 244
    iput-object p1, p0, Lcom/sec/internal/ims/config/SharedInfo;->mXml:Ljava/lang/String;

    .line 245
    return-void
.end method
