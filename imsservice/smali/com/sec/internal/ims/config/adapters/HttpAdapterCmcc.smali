.class public Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;
.super Ljava/lang/Object;
.source "HttpAdapterCmcc.java"

# interfaces
.implements Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$miTM;,
        Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$ReadyState;,
        Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$IdleState;,
        Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$State;
    }
.end annotation


# static fields
.field public static final DO_NOT_VERIFY:Ljavax/net/ssl/HostnameVerifier;

.field public static final MAX_CHUNK_SIZE:I = 0x7d000

.field private static final MAX_TIMEOUT:J = 0x7530L

.field public static final MIN_CHUNK_SIZE:I = 0xf000

.field private static final SSL_PROTOCOL:Ljava/lang/String; = "TLS"

.field private static sCookieStore:Ljava/net/CookieStore;


# instance fields
.field private final LOG_TAG:Ljava/lang/String;

.field private final mHeaders:Ljava/util/Map;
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

.field private mHttpURLConn:Ljava/net/HttpURLConnection;

.field private final mParams:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$State;

.field private mURL:Ljava/net/URL;

.field private mURLConn:Ljava/net/URLConnection;

.field private mUrl:Ljava/lang/StringBuffer;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 71
    new-instance v0, Ljava/net/CookieManager;

    invoke-direct {v0}, Ljava/net/CookieManager;-><init>()V

    .line 73
    .local v0, "cookieManager":Ljava/net/CookieManager;
    invoke-static {v0}, Ljava/net/CookieHandler;->setDefault(Ljava/net/CookieHandler;)V

    .line 74
    invoke-virtual {v0}, Ljava/net/CookieManager;->getCookieStore()Ljava/net/CookieStore;

    move-result-object v1

    sput-object v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->sCookieStore:Ljava/net/CookieStore;

    .line 336
    .end local v0    # "cookieManager":Ljava/net/CookieManager;
    new-instance v0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$1;

    invoke-direct {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$1;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->DO_NOT_VERIFY:Ljavax/net/ssl/HostnameVerifier;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    const-class v0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->LOG_TAG:Ljava/lang/String;

    .line 57
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->mUrl:Ljava/lang/StringBuffer;

    .line 58
    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->mURL:Ljava/net/URL;

    .line 59
    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->mURLConn:Ljava/net/URLConnection;

    .line 60
    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->mHttpURLConn:Ljava/net/HttpURLConnection;

    .line 62
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->mHeaders:Ljava/util/Map;

    .line 63
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->mParams:Ljava/util/Map;

    .line 81
    new-instance v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$IdleState;

    invoke-direct {v1, p0, v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$IdleState;-><init>(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$1;)V

    iput-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$State;

    .line 84
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Init HttpAdapterCmcc"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    return-void
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/lang/StringBuffer;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    .line 55
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->mUrl:Ljava/lang/StringBuffer;

    return-object v0
.end method

.method static synthetic access$1000(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/util/Map;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    .line 55
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->mHeaders:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$102(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;Ljava/lang/StringBuffer;)Ljava/lang/StringBuffer;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;
    .param p1, "x1"    # Ljava/lang/StringBuffer;

    .line 55
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->mUrl:Ljava/lang/StringBuffer;

    return-object p1
.end method

.method static synthetic access$1100(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;Ljava/net/HttpURLConnection;Ljava/util/Map;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;
    .param p1, "x1"    # Ljava/net/HttpURLConnection;
    .param p2, "x2"    # Ljava/util/Map;

    .line 55
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->addReqHeader(Ljava/net/HttpURLConnection;Ljava/util/Map;)V

    return-void
.end method

.method static synthetic access$1200(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;J)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;
    .param p1, "x1"    # J

    .line 55
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->sleep(J)V

    return-void
.end method

.method static synthetic access$1300(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;Ljava/net/HttpURLConnection;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;
    .param p1, "x1"    # Ljava/net/HttpURLConnection;

    .line 55
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->getResStatusCode(Ljava/net/HttpURLConnection;)I

    move-result v0

    return v0
.end method

.method static synthetic access$1400(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;Ljava/net/HttpURLConnection;)Ljava/util/Map;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;
    .param p1, "x1"    # Ljava/net/HttpURLConnection;

    .line 55
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->getResHeader(Ljava/net/HttpURLConnection;)Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$1500(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;Ljava/net/HttpURLConnection;)[B
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;
    .param p1, "x1"    # Ljava/net/HttpURLConnection;

    .line 55
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->getResBody(Ljava/net/HttpURLConnection;)[B

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/util/Map;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    .line 55
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->mParams:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;Ljava/lang/StringBuffer;Ljava/util/Map;)Ljava/lang/StringBuffer;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;
    .param p1, "x1"    # Ljava/lang/StringBuffer;
    .param p2, "x2"    # Ljava/util/Map;

    .line 55
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->createReqUrl(Ljava/lang/StringBuffer;Ljava/util/Map;)Ljava/lang/StringBuffer;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    .line 55
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$500(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/net/URL;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    .line 55
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->mURL:Ljava/net/URL;

    return-object v0
.end method

.method static synthetic access$502(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;Ljava/net/URL;)Ljava/net/URL;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;
    .param p1, "x1"    # Ljava/net/URL;

    .line 55
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->mURL:Ljava/net/URL;

    return-object p1
.end method

.method static synthetic access$600(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/net/URLConnection;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    .line 55
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->mURLConn:Ljava/net/URLConnection;

    return-object v0
.end method

.method static synthetic access$602(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;Ljava/net/URLConnection;)Ljava/net/URLConnection;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;
    .param p1, "x1"    # Ljava/net/URLConnection;

    .line 55
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->mURLConn:Ljava/net/URLConnection;

    return-object p1
.end method

.method static synthetic access$700(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/net/HttpURLConnection;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    .line 55
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->mHttpURLConn:Ljava/net/HttpURLConnection;

    return-object v0
.end method

.method static synthetic access$702(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;Ljava/net/HttpURLConnection;)Ljava/net/HttpURLConnection;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;
    .param p1, "x1"    # Ljava/net/HttpURLConnection;

    .line 55
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->mHttpURLConn:Ljava/net/HttpURLConnection;

    return-object p1
.end method

.method static synthetic access$802(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$State;)Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$State;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;
    .param p1, "x1"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$State;

    .line 55
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$State;

    return-object p1
.end method

.method private addReqHeader(Ljava/net/HttpURLConnection;Ljava/util/Map;)V
    .locals 12
    .param p1, "conn"    # Ljava/net/HttpURLConnection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/net/HttpURLConnection;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;)V"
        }
    .end annotation

    .line 390
    .local p2, "headers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->LOG_TAG:Ljava/lang/String;

    const-string v1, "+++ request header"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 391
    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 392
    .local v1, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    const/4 v2, 0x1

    .line 393
    .local v2, "first":Z
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 394
    .local v4, "value":Ljava/lang/String;
    const/4 v5, 0x1

    if-ne v2, v5, :cond_0

    .line 395
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {p1, v5, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 397
    :cond_0
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {p1, v5, v4}, Ljava/net/HttpURLConnection;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 399
    :goto_2
    const/4 v2, 0x0

    .line 400
    iget-object v5, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ":"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 401
    .end local v4    # "value":Ljava/lang/String;
    goto :goto_1

    .line 402
    .end local v1    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    .end local v2    # "first":Z
    :cond_1
    goto :goto_0

    .line 403
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->LOG_TAG:Ljava/lang/String;

    const-string v1, "--- request header"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 405
    sget-boolean v0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->IS_ENGG_BIN:Z

    if-eqz v0, :cond_7

    .line 406
    const/4 v0, 0x0

    .line 407
    .local v0, "httpHeaders":Ljava/lang/String;
    new-instance v1, Ljava/text/SimpleDateFormat;

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v3, "MM/dd/yyyy HH:mm:ss.SSS"

    invoke-direct {v1, v3, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 408
    .local v1, "sdf":Ljava/text/SimpleDateFormat;
    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    .line 409
    .local v2, "timestamp":Ljava/lang/String;
    instance-of v3, p1, Ljavax/net/ssl/HttpsURLConnection;

    if-eqz v3, :cond_3

    .line 410
    const-string v0, "HTTPS GET\n"

    goto :goto_3

    .line 412
    :cond_3
    const-string v0, "HTTP GET\n"

    .line 415
    :goto_3
    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 416
    .local v4, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_5
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 417
    .local v6, "value":Ljava/lang/String;
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    const-string v8, "Host"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const-string v8, "\n"

    const-string v9, ": "

    if-eqz v7, :cond_4

    .line 418
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->mUrl:Ljava/lang/StringBuffer;

    invoke-virtual {v9}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_6

    .line 420
    :cond_4
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 422
    .end local v6    # "value":Ljava/lang/String;
    :goto_6
    goto :goto_5

    .line 423
    .end local v4    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    :cond_5
    goto :goto_4

    .line 425
    :cond_6
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getImsDiagMonitor()Lcom/sec/internal/ims/imsservice/imslogger/ImsDiagnosticMonitorNotificationManager;

    move-result-object v3

    const/4 v4, 0x1

    const/16 v6, 0x64

    const/4 v7, 0x0

    const-string v9, ""

    const-string v10, ""

    const-string v11, ""

    move-object v5, v0

    move-object v8, v2

    invoke-virtual/range {v3 .. v11}, Lcom/sec/internal/ims/imsservice/imslogger/ImsDiagnosticMonitorNotificationManager;->onIndication(ILjava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 430
    .end local v0    # "httpHeaders":Ljava/lang/String;
    .end local v1    # "sdf":Ljava/text/SimpleDateFormat;
    .end local v2    # "timestamp":Ljava/lang/String;
    :cond_7
    return-void
.end method

.method private createReqUrl(Ljava/lang/StringBuffer;Ljava/util/Map;)Ljava/lang/StringBuffer;
    .locals 6
    .param p1, "url"    # Ljava/lang/StringBuffer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/StringBuffer;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/StringBuffer;"
        }
    .end annotation

    .line 358
    .local p2, "params":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v0, "&"

    if-eqz p1, :cond_4

    if-eqz p2, :cond_4

    invoke-interface {p2}, Ljava/util/Map;->size()I

    move-result v1

    if-lez v1, :cond_4

    .line 359
    invoke-virtual {p1}, Ljava/lang/StringBuffer;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->charAt(I)C

    move-result v1

    const/16 v2, 0x2f

    if-ne v1, v2, :cond_0

    .line 360
    invoke-virtual {p1}, Ljava/lang/StringBuffer;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->deleteCharAt(I)Ljava/lang/StringBuffer;

    .line 362
    :cond_0
    const-string v1, "?"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 363
    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 364
    .local v2, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 365
    const-string v3, "="

    invoke-virtual {p1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 367
    :try_start_0
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_1

    .line 368
    iget-object v3, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->LOG_TAG:Ljava/lang/String;

    const-string v4, "entry.getValue is empty"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 369
    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 370
    goto :goto_0

    .line 372
    :cond_1
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v4, "%"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 373
    iget-object v3, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->LOG_TAG:Ljava/lang/String;

    const-string v4, "already encoded. use plain string"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 374
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1

    .line 376
    :cond_2
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string/jumbo v4, "utf-8"

    invoke-static {v3, v4}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    .line 381
    :goto_1
    goto :goto_2

    .line 378
    :catch_0
    move-exception v3

    .line 379
    .local v3, "e":Ljava/io/UnsupportedEncodingException;
    iget-object v4, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->LOG_TAG:Ljava/lang/String;

    const-string v5, "UnsupportedEncodingException occur. use plain string"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 380
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 382
    .end local v3    # "e":Ljava/io/UnsupportedEncodingException;
    :goto_2
    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 383
    .end local v2    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    goto :goto_0

    .line 384
    :cond_3
    invoke-virtual {p1}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->deleteCharAt(I)Ljava/lang/StringBuffer;

    .line 386
    :cond_4
    return-object p1
.end method

.method private getResBody(Ljava/net/HttpURLConnection;)[B
    .locals 16
    .param p1, "conn"    # Ljava/net/HttpURLConnection;

    .line 448
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const/4 v3, 0x0

    .line 449
    .local v3, "in":Ljava/io/InputStream;
    const/4 v0, 0x0

    .line 450
    .local v0, "bodyReadTotal":I
    const/4 v4, 0x0

    .line 451
    .local v4, "bodyReadPartial":I
    const/4 v5, 0x0

    .line 452
    .local v5, "bodyTemp":[B
    const/4 v6, 0x0

    .line 454
    .local v6, "body":[B
    const-string v7, "Content-Length"

    invoke-virtual {v2, v7}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const/4 v9, -0x1

    const-string v10, "fail to read body"

    const/4 v11, 0x0

    const-string v12, "Error closing input stream: "

    if-eqz v8, :cond_5

    .line 455
    invoke-virtual {v2, v7}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    .line 456
    .local v7, "contentLength":I
    if-gtz v7, :cond_0

    .line 457
    return-object v6

    .line 460
    :cond_0
    mul-int/lit8 v8, v7, 0x2

    new-array v5, v8, [B

    .line 461
    new-array v6, v7, [B

    .line 462
    const/4 v8, 0x0

    .line 463
    .end local v0    # "bodyReadTotal":I
    .local v8, "bodyReadTotal":I
    const/4 v4, 0x0

    .line 466
    :try_start_0
    new-instance v0, Ljava/io/BufferedInputStream;

    invoke-virtual/range {p1 .. p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v13

    invoke-direct {v0, v13}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    move-object v3, v0

    .line 468
    :goto_0
    array-length v0, v5

    sub-int/2addr v0, v8

    invoke-virtual {v3, v5, v8, v0}, Ljava/io/InputStream;->read([BII)I

    move-result v0

    move v4, v0

    if-eq v0, v9, :cond_1

    .line 470
    add-int/2addr v8, v4

    goto :goto_0

    .line 473
    :cond_1
    if-eq v7, v8, :cond_2

    .line 474
    iget-object v0, v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->LOG_TAG:Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v14, "wrong http header(header:"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v14, ",actual:"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v14, ")"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v0, v13}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 477
    :cond_2
    invoke-static {v5, v11, v6, v11, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 483
    nop

    .line 484
    :try_start_1
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 488
    :cond_3
    :goto_1
    goto/16 :goto_6

    .line 486
    :catch_0
    move-exception v0

    move-object v13, v0

    move-object v0, v13

    .line 487
    .local v0, "e":Ljava/io/IOException;
    iget-object v13, v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->LOG_TAG:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    :goto_2
    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 489
    .end local v0    # "e":Ljava/io/IOException;
    goto :goto_6

    .line 482
    :catchall_0
    move-exception v0

    move v9, v4

    move-object v4, v3

    move-object v3, v0

    goto :goto_3

    .line 478
    :catch_1
    move-exception v0

    .line 479
    .restart local v0    # "e":Ljava/io/IOException;
    :try_start_2
    iget-object v13, v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->LOG_TAG:Ljava/lang/String;

    invoke-static {v13, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 480
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 483
    .end local v0    # "e":Ljava/io/IOException;
    if-eqz v3, :cond_3

    .line 484
    :try_start_3
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_1

    .line 486
    :catch_2
    move-exception v0

    move-object v13, v0

    move-object v0, v13

    .line 487
    .restart local v0    # "e":Ljava/io/IOException;
    iget-object v13, v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->LOG_TAG:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    goto :goto_2

    .line 483
    .end local v0    # "e":Ljava/io/IOException;
    .end local v3    # "in":Ljava/io/InputStream;
    .local v4, "in":Ljava/io/InputStream;
    .local v9, "bodyReadPartial":I
    :goto_3
    if-eqz v4, :cond_4

    .line 484
    :try_start_4
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_3

    goto :goto_4

    .line 486
    :catch_3
    move-exception v0

    move-object v10, v0

    move-object v0, v10

    .line 487
    .restart local v0    # "e":Ljava/io/IOException;
    iget-object v10, v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->LOG_TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5

    .line 488
    .end local v0    # "e":Ljava/io/IOException;
    :cond_4
    :goto_4
    nop

    :goto_5
    throw v3

    .line 454
    .end local v7    # "contentLength":I
    .end local v8    # "bodyReadTotal":I
    .end local v9    # "bodyReadPartial":I
    .local v0, "bodyReadTotal":I
    .restart local v3    # "in":Ljava/io/InputStream;
    .local v4, "bodyReadPartial":I
    :cond_5
    move v8, v0

    .line 492
    .end local v0    # "bodyReadTotal":I
    .restart local v8    # "bodyReadTotal":I
    :goto_6
    const-string v0, "Transfer-Encoding"

    invoke-virtual {v2, v0}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v7, "chunked"

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 493
    iget-object v0, v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->LOG_TAG:Ljava/lang/String;

    const-string v7, "Chunked response"

    invoke-static {v0, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 495
    const v7, 0xf000

    .line 496
    .local v7, "bytesTobeRead":I
    const v0, 0x7d000

    new-array v5, v0, [B

    .line 497
    const/4 v8, 0x0

    .line 498
    const/4 v4, 0x0

    .line 501
    :try_start_5
    new-instance v0, Ljava/io/BufferedInputStream;

    invoke-virtual/range {p1 .. p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v13

    invoke-direct {v0, v13}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_6
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    move-object v3, v0

    .line 502
    const/4 v13, 0x0

    .line 505
    .local v13, "readError":Z
    :cond_6
    :try_start_6
    invoke-virtual {v3, v5, v8, v7}, Ljava/io/InputStream;->read([BII)I

    move-result v0
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_4
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    move v4, v0

    .line 510
    nop

    .line 511
    if-lez v4, :cond_7

    .line 512
    add-int/2addr v8, v4

    .line 514
    :cond_7
    :try_start_7
    iget-object v0, v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->LOG_TAG:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v15, "readn chunked "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v0, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 515
    if-gez v4, :cond_6

    goto :goto_7

    .line 506
    :catch_4
    move-exception v0

    move-object v14, v0

    move-object v0, v14

    .line 507
    .local v0, "e":Ljava/io/IOException;
    const/4 v13, 0x1

    .line 508
    iget-object v14, v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->LOG_TAG:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "error reading chunked input stream"

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v14, v11}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 509
    nop

    .line 516
    .end local v0    # "e":Ljava/io/IOException;
    :goto_7
    if-ne v4, v9, :cond_8

    if-lez v8, :cond_8

    if-nez v13, :cond_8

    .line 520
    new-array v0, v8, [B

    move-object v6, v0

    .line 521
    const/4 v9, 0x0

    invoke-static {v5, v9, v6, v9, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 522
    iget-object v0, v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Chunked response length ["

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 523
    invoke-static {v8}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, "]"

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 522
    invoke-static {v0, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_8

    .line 525
    :cond_8
    iget-object v0, v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->LOG_TAG:Ljava/lang/String;

    const-string v9, "chunked body empty or error"

    invoke-static {v0, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_6
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 532
    .end local v13    # "readError":Z
    :goto_8
    nop

    .line 533
    :try_start_8
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_5

    .line 537
    :cond_9
    :goto_9
    goto/16 :goto_e

    .line 535
    :catch_5
    move-exception v0

    move-object v9, v0

    move-object v0, v9

    .line 536
    .restart local v0    # "e":Ljava/io/IOException;
    iget-object v9, v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->LOG_TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    :goto_a
    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 538
    .end local v0    # "e":Ljava/io/IOException;
    goto :goto_e

    .line 531
    :catchall_1
    move-exception v0

    move-object v9, v6

    move v6, v4

    move-object v4, v3

    move-object v3, v0

    goto :goto_b

    .line 527
    :catch_6
    move-exception v0

    .line 528
    .restart local v0    # "e":Ljava/io/IOException;
    :try_start_9
    iget-object v9, v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->LOG_TAG:Ljava/lang/String;

    invoke-static {v9, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 529
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    .line 532
    .end local v0    # "e":Ljava/io/IOException;
    if-eqz v3, :cond_9

    .line 533
    :try_start_a
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_7

    goto :goto_9

    .line 535
    :catch_7
    move-exception v0

    move-object v9, v0

    move-object v0, v9

    .line 536
    .restart local v0    # "e":Ljava/io/IOException;
    iget-object v9, v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->LOG_TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    goto :goto_a

    .line 532
    .end local v0    # "e":Ljava/io/IOException;
    .end local v3    # "in":Ljava/io/InputStream;
    .local v4, "in":Ljava/io/InputStream;
    .local v6, "bodyReadPartial":I
    .local v9, "body":[B
    :goto_b
    if-eqz v4, :cond_a

    .line 533
    :try_start_b
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_8

    goto :goto_c

    .line 535
    :catch_8
    move-exception v0

    move-object v10, v0

    move-object v0, v10

    .line 536
    .restart local v0    # "e":Ljava/io/IOException;
    iget-object v10, v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->LOG_TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_d

    .line 537
    .end local v0    # "e":Ljava/io/IOException;
    :cond_a
    :goto_c
    nop

    :goto_d
    throw v3

    .line 540
    .end local v7    # "bytesTobeRead":I
    .end local v9    # "body":[B
    .restart local v3    # "in":Ljava/io/InputStream;
    .local v4, "bodyReadPartial":I
    .local v6, "body":[B
    :cond_b
    :goto_e
    return-object v6
.end method

.method private getResHeader(Ljava/net/HttpURLConnection;)Ljava/util/Map;
    .locals 1
    .param p1, "conn"    # Ljava/net/HttpURLConnection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/net/HttpURLConnection;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 444
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method private getResStatusCode(Ljava/net/HttpURLConnection;)I
    .locals 4
    .param p1, "conn"    # Ljava/net/HttpURLConnection;

    .line 433
    const/4 v0, 0x0

    .line 435
    .local v0, "statusCode":I
    :try_start_0
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move v0, v1

    .line 439
    goto :goto_0

    .line 436
    :catch_0
    move-exception v1

    .line 437
    .local v1, "e":Ljava/io/IOException;
    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->LOG_TAG:Ljava/lang/String;

    const-string v3, "fail to read status code"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 438
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    .line 440
    .end local v1    # "e":Ljava/io/IOException;
    :goto_0
    return v0
.end method

.method private sleep(J)V
    .locals 1
    .param p1, "time"    # J

    .line 545
    :try_start_0
    invoke-static {p1, p2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 548
    goto :goto_0

    .line 546
    :catch_0
    move-exception v0

    .line 547
    .local v0, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 549
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :goto_0
    return-void
.end method


# virtual methods
.method public close()Z
    .locals 1

    .line 94
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$State;->close()Z

    move-result v0

    return v0
.end method

.method public open(Ljava/lang/String;)Z
    .locals 1
    .param p1, "url"    # Ljava/lang/String;

    .line 89
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$State;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$State;->open(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public removeOldCookies()V
    .locals 5

    .line 346
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->mURL:Ljava/net/URL;

    invoke-virtual {v0}, Ljava/net/URL;->toURI()Ljava/net/URI;

    move-result-object v0

    .line 347
    .local v0, "uri":Ljava/net/URI;
    sget-object v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->sCookieStore:Ljava/net/CookieStore;

    invoke-interface {v1, v0}, Ljava/net/CookieStore;->get(Ljava/net/URI;)Ljava/util/List;

    move-result-object v1

    .line 348
    .local v1, "cookies":Ljava/util/List;, "Ljava/util/List<Ljava/net/HttpCookie;>;"
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/net/HttpCookie;

    .line 349
    .local v3, "cookie":Ljava/net/HttpCookie;
    sget-object v4, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->sCookieStore:Ljava/net/CookieStore;

    invoke-interface {v4, v0, v3}, Ljava/net/CookieStore;->remove(Ljava/net/URI;Ljava/net/HttpCookie;)Z
    :try_end_0
    .catch Ljava/net/URISyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    .line 350
    nop

    .end local v3    # "cookie":Ljava/net/HttpCookie;
    goto :goto_0

    .line 353
    .end local v0    # "uri":Ljava/net/URI;
    .end local v1    # "cookies":Ljava/util/List;, "Ljava/util/List<Ljava/net/HttpCookie;>;"
    :cond_0
    nop

    .line 354
    return-void

    .line 351
    :catch_0
    move-exception v0

    .line 352
    .local v0, "e":Ljava/net/URISyntaxException;
    new-instance v1, Ljava/lang/Error;

    invoke-direct {v1, v0}, Ljava/lang/Error;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public request()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;
    .locals 1

    .line 119
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$State;->request()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v0

    return-object v0
.end method

.method public setContext(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .line 109
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$State;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$State;->setContext(Landroid/content/Context;)V

    .line 110
    return-void
.end method

.method public setHeaders(Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;)V"
        }
    .end annotation

    .line 99
    .local p1, "headers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$State;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$State;->setHeaders(Ljava/util/Map;)V

    .line 100
    return-void
.end method

.method public setNetwork(Landroid/net/Network;)V
    .locals 1
    .param p1, "network"    # Landroid/net/Network;

    .line 114
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$State;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$State;->setNetwork(Landroid/net/Network;)V

    .line 115
    return-void
.end method

.method public setParams(Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 104
    .local p1, "params":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$State;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$State;->setParams(Ljava/util/Map;)V

    .line 105
    return-void
.end method
