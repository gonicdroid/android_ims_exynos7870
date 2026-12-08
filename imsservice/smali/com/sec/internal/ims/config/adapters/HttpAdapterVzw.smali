.class public Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;
.super Ljava/lang/Object;
.source "HttpAdapterVzw.java"

# interfaces
.implements Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw$ReadyState;,
        Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw$IdleState;,
        Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw$State;
    }
.end annotation


# static fields
.field public static final MAX_CHUNK_SIZE:I = 0x7d000

.field public static final MIN_CHUNK_SIZE:I = 0xf000

.field private static final SSL_PROTOCOL:Ljava/lang/String; = "TLS"

.field private static sCookieStore:Ljava/net/CookieStore;

.field private static sSocketFactory:Ljavax/net/ssl/SSLSocketFactory;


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

.field private mNetwork:Landroid/net/Network;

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

.field private mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw$State;

.field private mURL:Ljava/net/URL;

.field private mURLConn:Ljava/net/URLConnection;

.field private mUrl:Ljava/lang/StringBuffer;


# direct methods
.method private static synthetic $closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    .locals 1
    .param p0, "x0"    # Ljava/lang/Throwable;
    .param p1, "x1"    # Ljava/lang/AutoCloseable;

    .line 411
    if-eqz p0, :cond_0

    :try_start_0
    invoke-interface {p1}, Ljava/lang/AutoCloseable;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Ljava/lang/AutoCloseable;->close()V

    :goto_0
    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 67
    const/4 v0, 0x0

    sput-object v0, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->sSocketFactory:Ljavax/net/ssl/SSLSocketFactory;

    .line 75
    new-instance v0, Ljava/net/CookieManager;

    invoke-direct {v0}, Ljava/net/CookieManager;-><init>()V

    .line 77
    .local v0, "cookieManager":Ljava/net/CookieManager;
    invoke-static {v0}, Ljava/net/CookieHandler;->setDefault(Ljava/net/CookieHandler;)V

    .line 78
    invoke-virtual {v0}, Ljava/net/CookieManager;->getCookieStore()Ljava/net/CookieStore;

    move-result-object v1

    sput-object v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->sCookieStore:Ljava/net/CookieStore;

    .line 79
    .end local v0    # "cookieManager":Ljava/net/CookieManager;
    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    const-class v0, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->LOG_TAG:Ljava/lang/String;

    .line 59
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->mUrl:Ljava/lang/StringBuffer;

    .line 60
    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->mURL:Ljava/net/URL;

    .line 61
    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->mURLConn:Ljava/net/URLConnection;

    .line 62
    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->mHttpURLConn:Ljava/net/HttpURLConnection;

    .line 64
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->mHeaders:Ljava/util/Map;

    .line 65
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->mParams:Ljava/util/Map;

    .line 72
    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->mNetwork:Landroid/net/Network;

    .line 83
    new-instance v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw$IdleState;

    invoke-direct {v1, p0, v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw$IdleState;-><init>(Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw$1;)V

    iput-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw$State;

    .line 86
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Init HttpAdapterVzw"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 87
    return-void
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;)Ljava/lang/StringBuffer;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;

    .line 57
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->mUrl:Ljava/lang/StringBuffer;

    return-object v0
.end method

.method static synthetic access$1002(Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw$State;)Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw$State;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;
    .param p1, "x1"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw$State;

    .line 57
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw$State;

    return-object p1
.end method

.method static synthetic access$102(Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;Ljava/lang/StringBuffer;)Ljava/lang/StringBuffer;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;
    .param p1, "x1"    # Ljava/lang/StringBuffer;

    .line 57
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->mUrl:Ljava/lang/StringBuffer;

    return-object p1
.end method

.method static synthetic access$1200(Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;)Ljava/util/Map;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;

    .line 57
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->mHeaders:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$1300(Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;Ljava/net/HttpURLConnection;Ljava/util/Map;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;
    .param p1, "x1"    # Ljava/net/HttpURLConnection;
    .param p2, "x2"    # Ljava/util/Map;

    .line 57
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->addReqHeader(Ljava/net/HttpURLConnection;Ljava/util/Map;)V

    return-void
.end method

.method static synthetic access$1400(Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;Ljava/net/HttpURLConnection;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;
    .param p1, "x1"    # Ljava/net/HttpURLConnection;

    .line 57
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->getResStatusCode(Ljava/net/HttpURLConnection;)I

    move-result v0

    return v0
.end method

.method static synthetic access$1500(Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;Ljava/net/HttpURLConnection;)Ljava/util/Map;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;
    .param p1, "x1"    # Ljava/net/HttpURLConnection;

    .line 57
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->getResHeader(Ljava/net/HttpURLConnection;)Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$1600(Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;Ljava/net/HttpURLConnection;)[B
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;
    .param p1, "x1"    # Ljava/net/HttpURLConnection;

    .line 57
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->getResBody(Ljava/net/HttpURLConnection;)[B

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;)Ljava/util/Map;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;

    .line 57
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->mParams:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;Ljava/lang/StringBuffer;Ljava/util/Map;)Ljava/lang/StringBuffer;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;
    .param p1, "x1"    # Ljava/lang/StringBuffer;
    .param p2, "x2"    # Ljava/util/Map;

    .line 57
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->createReqUrl(Ljava/lang/StringBuffer;Ljava/util/Map;)Ljava/lang/StringBuffer;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;

    .line 57
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$500(Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;)Ljava/net/URL;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;

    .line 57
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->mURL:Ljava/net/URL;

    return-object v0
.end method

.method static synthetic access$502(Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;Ljava/net/URL;)Ljava/net/URL;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;
    .param p1, "x1"    # Ljava/net/URL;

    .line 57
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->mURL:Ljava/net/URL;

    return-object p1
.end method

.method static synthetic access$600(Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;)Landroid/net/Network;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;

    .line 57
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->mNetwork:Landroid/net/Network;

    return-object v0
.end method

.method static synthetic access$602(Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;Landroid/net/Network;)Landroid/net/Network;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;
    .param p1, "x1"    # Landroid/net/Network;

    .line 57
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->mNetwork:Landroid/net/Network;

    return-object p1
.end method

.method static synthetic access$700(Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;)Ljava/net/URLConnection;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;

    .line 57
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->mURLConn:Ljava/net/URLConnection;

    return-object v0
.end method

.method static synthetic access$702(Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;Ljava/net/URLConnection;)Ljava/net/URLConnection;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;
    .param p1, "x1"    # Ljava/net/URLConnection;

    .line 57
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->mURLConn:Ljava/net/URLConnection;

    return-object p1
.end method

.method static synthetic access$800()Ljavax/net/ssl/SSLSocketFactory;
    .locals 1

    .line 57
    sget-object v0, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->sSocketFactory:Ljavax/net/ssl/SSLSocketFactory;

    return-object v0
.end method

.method static synthetic access$802(Ljavax/net/ssl/SSLSocketFactory;)Ljavax/net/ssl/SSLSocketFactory;
    .locals 0
    .param p0, "x0"    # Ljavax/net/ssl/SSLSocketFactory;

    .line 57
    sput-object p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->sSocketFactory:Ljavax/net/ssl/SSLSocketFactory;

    return-object p0
.end method

.method static synthetic access$900(Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;)Ljava/net/HttpURLConnection;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;

    .line 57
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->mHttpURLConn:Ljava/net/HttpURLConnection;

    return-object v0
.end method

.method static synthetic access$902(Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;Ljava/net/HttpURLConnection;)Ljava/net/HttpURLConnection;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;
    .param p1, "x1"    # Ljava/net/HttpURLConnection;

    .line 57
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->mHttpURLConn:Ljava/net/HttpURLConnection;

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

    .line 324
    .local p2, "headers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->LOG_TAG:Ljava/lang/String;

    const-string v1, "+++ request header"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 325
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

    .line 326
    .local v1, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    const/4 v2, 0x1

    .line 327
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

    .line 328
    .local v4, "value":Ljava/lang/String;
    const/4 v5, 0x1

    if-ne v2, v5, :cond_0

    .line 329
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {p1, v5, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 331
    :cond_0
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {p1, v5, v4}, Ljava/net/HttpURLConnection;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 333
    :goto_2
    const/4 v2, 0x0

    .line 334
    iget-object v5, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->LOG_TAG:Ljava/lang/String;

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

    .line 335
    .end local v4    # "value":Ljava/lang/String;
    goto :goto_1

    .line 336
    .end local v1    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    .end local v2    # "first":Z
    :cond_1
    goto :goto_0

    .line 337
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->LOG_TAG:Ljava/lang/String;

    const-string v1, "--- request header"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 339
    sget-boolean v0, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->IS_ENGG_BIN:Z

    if-eqz v0, :cond_7

    .line 340
    const/4 v0, 0x0

    .line 341
    .local v0, "httpHeaders":Ljava/lang/String;
    new-instance v1, Ljava/text/SimpleDateFormat;

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v3, "MM/dd/yyyy HH:mm:ss.SSS"

    invoke-direct {v1, v3, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 342
    .local v1, "sdf":Ljava/text/SimpleDateFormat;
    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    .line 343
    .local v2, "timestamp":Ljava/lang/String;
    instance-of v3, p1, Ljavax/net/ssl/HttpsURLConnection;

    if-eqz v3, :cond_3

    .line 344
    const-string v0, "HTTPS GET\n"

    goto :goto_3

    .line 346
    :cond_3
    const-string v0, "HTTP GET\n"

    .line 349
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

    .line 350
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

    .line 351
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

    .line 352
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->mUrl:Ljava/lang/StringBuffer;

    invoke-virtual {v9}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_6

    .line 354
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

    .line 356
    .end local v6    # "value":Ljava/lang/String;
    :goto_6
    goto :goto_5

    .line 357
    .end local v4    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    :cond_5
    goto :goto_4

    .line 359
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

    .line 364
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

    .line 292
    .local p2, "params":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v0, "&"

    if-eqz p1, :cond_4

    if-eqz p2, :cond_4

    invoke-interface {p2}, Ljava/util/Map;->size()I

    move-result v1

    if-lez v1, :cond_4

    .line 293
    invoke-virtual {p1}, Ljava/lang/StringBuffer;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->charAt(I)C

    move-result v1

    const/16 v2, 0x2f

    if-ne v1, v2, :cond_0

    .line 294
    invoke-virtual {p1}, Ljava/lang/StringBuffer;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->deleteCharAt(I)Ljava/lang/StringBuffer;

    .line 296
    :cond_0
    const-string v1, "?"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 297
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

    .line 298
    .local v2, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 299
    const-string v3, "="

    invoke-virtual {p1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 301
    :try_start_0
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_1

    .line 302
    iget-object v3, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->LOG_TAG:Ljava/lang/String;

    const-string v4, "entry.getValue is empty"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 303
    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 304
    goto :goto_0

    .line 306
    :cond_1
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v4, "%"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 307
    iget-object v3, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->LOG_TAG:Ljava/lang/String;

    const-string v4, "already encoded. use plain string"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 308
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1

    .line 310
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

    .line 315
    :goto_1
    goto :goto_2

    .line 312
    :catch_0
    move-exception v3

    .line 313
    .local v3, "e":Ljava/io/UnsupportedEncodingException;
    iget-object v4, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->LOG_TAG:Ljava/lang/String;

    const-string v5, "UnsupportedEncodingException occur. use plain string"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 314
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 316
    .end local v3    # "e":Ljava/io/UnsupportedEncodingException;
    :goto_2
    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 317
    .end local v2    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    goto :goto_0

    .line 318
    :cond_3
    invoke-virtual {p1}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->deleteCharAt(I)Ljava/lang/StringBuffer;

    .line 320
    :cond_4
    return-object p1
.end method

.method private getResBody(Ljava/net/HttpURLConnection;)[B
    .locals 16
    .param p1, "conn"    # Ljava/net/HttpURLConnection;

    .line 386
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const/4 v3, 0x0

    .line 388
    .local v3, "body":[B
    const-string v0, "Content-Length"

    invoke-virtual {v2, v0}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "fail to read body"

    const-string v6, "file not found"

    const/4 v7, 0x0

    const/4 v8, 0x0

    if-eqz v4, :cond_3

    .line 389
    iget-object v4, v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->LOG_TAG:Ljava/lang/String;

    const-string v9, "getResBody: Content-Length"

    invoke-static {v4, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 390
    invoke-virtual {v2, v0}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 391
    .local v4, "contentLength":I
    if-gtz v4, :cond_0

    .line 392
    return-object v3

    .line 395
    :cond_0
    invoke-virtual/range {p1 .. p1}, Ljava/net/HttpURLConnection;->getContentEncoding()Ljava/lang/String;

    move-result-object v9

    .line 396
    .local v9, "encoding":Ljava/lang/String;
    iget-object v0, v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->LOG_TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "encoding: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v0, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 398
    if-eqz v9, :cond_1

    :try_start_0
    const-string v0, "gzip"

    invoke-virtual {v9, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 399
    new-instance v0, Ljava/util/zip/GZIPInputStream;

    invoke-virtual/range {p1 .. p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v10

    invoke-direct {v0, v10}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V

    goto :goto_0

    .line 400
    :cond_1
    new-instance v0, Ljava/io/BufferedInputStream;

    invoke-virtual/range {p1 .. p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v10

    invoke-direct {v0, v10}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2

    :goto_0
    move-object v10, v0

    .line 397
    .local v10, "in":Ljava/io/InputStream;
    nop

    .line 401
    :try_start_1
    new-instance v0, Ljava/io/InputStreamReader;

    invoke-direct {v0, v10}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_6

    move-object v11, v0

    .line 397
    .local v11, "inputStreamReader":Ljava/io/InputStreamReader;
    nop

    .line 402
    :try_start_2
    new-instance v0, Ljava/io/BufferedReader;

    invoke-direct {v0, v11}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    move-object v12, v0

    .line 397
    .local v12, "bufferReader":Ljava/io/BufferedReader;
    nop

    .line 404
    const/4 v0, 0x0

    .line 405
    .local v0, "read":Ljava/lang/String;
    :try_start_3
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    .line 406
    .local v13, "sb":Ljava/lang/StringBuilder;
    :goto_1
    invoke-virtual {v12}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v14

    move-object v0, v14

    if-eqz v14, :cond_2

    .line 407
    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 409
    :cond_2
    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v14

    new-array v14, v14, [B

    move-object v3, v14

    .line 410
    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/String;->getBytes()[B

    move-result-object v14

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v15

    invoke-static {v14, v7, v3, v7, v15}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 411
    .end local v0    # "read":Ljava/lang/String;
    .end local v13    # "sb":Ljava/lang/StringBuilder;
    :try_start_4
    invoke-static {v8, v12}, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .end local v12    # "bufferReader":Ljava/io/BufferedReader;
    :try_start_5
    invoke-static {v8, v11}, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_6

    .end local v11    # "inputStreamReader":Ljava/io/InputStreamReader;
    :try_start_6
    invoke-static {v8, v10}, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_6
    .catch Ljava/io/FileNotFoundException; {:try_start_6 .. :try_end_6} :catch_3
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_2

    goto :goto_6

    .line 397
    .restart local v11    # "inputStreamReader":Ljava/io/InputStreamReader;
    .restart local v12    # "bufferReader":Ljava/io/BufferedReader;
    :catchall_0
    move-exception v0

    move-object v13, v3

    move-object v3, v0

    .end local v3    # "body":[B
    .end local v4    # "contentLength":I
    .end local v9    # "encoding":Ljava/lang/String;
    .end local v10    # "in":Ljava/io/InputStream;
    .end local v11    # "inputStreamReader":Ljava/io/InputStreamReader;
    .end local v12    # "bufferReader":Ljava/io/BufferedReader;
    .end local p0    # "this":Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;
    .end local p1    # "conn":Ljava/net/HttpURLConnection;
    :try_start_7
    throw v3
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 411
    .restart local v4    # "contentLength":I
    .restart local v9    # "encoding":Ljava/lang/String;
    .restart local v10    # "in":Ljava/io/InputStream;
    .restart local v11    # "inputStreamReader":Ljava/io/InputStreamReader;
    .restart local v12    # "bufferReader":Ljava/io/BufferedReader;
    .local v13, "body":[B
    .restart local p0    # "this":Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;
    .restart local p1    # "conn":Ljava/net/HttpURLConnection;
    :catchall_1
    move-exception v0

    move-object v14, v0

    :try_start_8
    invoke-static {v3, v12}, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v4    # "contentLength":I
    .end local v9    # "encoding":Ljava/lang/String;
    .end local v10    # "in":Ljava/io/InputStream;
    .end local v11    # "inputStreamReader":Ljava/io/InputStreamReader;
    .end local v13    # "body":[B
    .end local p0    # "this":Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;
    .end local p1    # "conn":Ljava/net/HttpURLConnection;
    throw v14
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    .line 397
    .end local v12    # "bufferReader":Ljava/io/BufferedReader;
    .restart local v4    # "contentLength":I
    .restart local v9    # "encoding":Ljava/lang/String;
    .restart local v10    # "in":Ljava/io/InputStream;
    .restart local v11    # "inputStreamReader":Ljava/io/InputStreamReader;
    .restart local v13    # "body":[B
    .restart local p0    # "this":Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;
    .restart local p1    # "conn":Ljava/net/HttpURLConnection;
    :catchall_2
    move-exception v0

    move-object v3, v0

    goto :goto_2

    .end local v13    # "body":[B
    .restart local v3    # "body":[B
    :catchall_3
    move-exception v0

    move-object v13, v3

    move-object v3, v0

    .end local v3    # "body":[B
    .end local v4    # "contentLength":I
    .end local v9    # "encoding":Ljava/lang/String;
    .end local v10    # "in":Ljava/io/InputStream;
    .end local v11    # "inputStreamReader":Ljava/io/InputStreamReader;
    .end local p0    # "this":Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;
    .end local p1    # "conn":Ljava/net/HttpURLConnection;
    :goto_2
    :try_start_9
    throw v3
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 411
    .restart local v4    # "contentLength":I
    .restart local v9    # "encoding":Ljava/lang/String;
    .restart local v10    # "in":Ljava/io/InputStream;
    .restart local v11    # "inputStreamReader":Ljava/io/InputStreamReader;
    .restart local v13    # "body":[B
    .restart local p0    # "this":Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;
    .restart local p1    # "conn":Ljava/net/HttpURLConnection;
    :catchall_4
    move-exception v0

    move-object v12, v0

    :try_start_a
    invoke-static {v3, v11}, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v4    # "contentLength":I
    .end local v9    # "encoding":Ljava/lang/String;
    .end local v10    # "in":Ljava/io/InputStream;
    .end local v13    # "body":[B
    .end local p0    # "this":Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;
    .end local p1    # "conn":Ljava/net/HttpURLConnection;
    throw v12
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    .line 397
    .end local v11    # "inputStreamReader":Ljava/io/InputStreamReader;
    .restart local v4    # "contentLength":I
    .restart local v9    # "encoding":Ljava/lang/String;
    .restart local v10    # "in":Ljava/io/InputStream;
    .restart local v13    # "body":[B
    .restart local p0    # "this":Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;
    .restart local p1    # "conn":Ljava/net/HttpURLConnection;
    :catchall_5
    move-exception v0

    move-object v3, v0

    goto :goto_3

    .end local v13    # "body":[B
    .restart local v3    # "body":[B
    :catchall_6
    move-exception v0

    move-object v13, v3

    move-object v3, v0

    .end local v3    # "body":[B
    .end local v4    # "contentLength":I
    .end local v9    # "encoding":Ljava/lang/String;
    .end local v10    # "in":Ljava/io/InputStream;
    .end local p0    # "this":Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;
    .end local p1    # "conn":Ljava/net/HttpURLConnection;
    :goto_3
    :try_start_b
    throw v3
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_7

    .line 411
    .restart local v4    # "contentLength":I
    .restart local v9    # "encoding":Ljava/lang/String;
    .restart local v10    # "in":Ljava/io/InputStream;
    .restart local v13    # "body":[B
    .restart local p0    # "this":Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;
    .restart local p1    # "conn":Ljava/net/HttpURLConnection;
    :catchall_7
    move-exception v0

    move-object v11, v0

    :try_start_c
    invoke-static {v3, v10}, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v4    # "contentLength":I
    .end local v9    # "encoding":Ljava/lang/String;
    .end local v13    # "body":[B
    .end local p0    # "this":Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;
    .end local p1    # "conn":Ljava/net/HttpURLConnection;
    throw v11
    :try_end_c
    .catch Ljava/io/FileNotFoundException; {:try_start_c .. :try_end_c} :catch_1
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_0

    .line 413
    .end local v10    # "in":Ljava/io/InputStream;
    .restart local v4    # "contentLength":I
    .restart local v9    # "encoding":Ljava/lang/String;
    .restart local v13    # "body":[B
    .restart local p0    # "this":Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;
    .restart local p1    # "conn":Ljava/net/HttpURLConnection;
    :catch_0
    move-exception v0

    move-object v3, v13

    goto :goto_4

    .line 411
    :catch_1
    move-exception v0

    move-object v3, v13

    goto :goto_5

    .line 413
    .end local v13    # "body":[B
    .restart local v3    # "body":[B
    :catch_2
    move-exception v0

    .line 414
    .local v0, "e":Ljava/io/IOException;
    :goto_4
    iget-object v10, v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->LOG_TAG:Ljava/lang/String;

    invoke-static {v10, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 415
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_6

    .line 411
    .end local v0    # "e":Ljava/io/IOException;
    :catch_3
    move-exception v0

    .line 412
    .local v0, "e":Ljava/io/FileNotFoundException;
    :goto_5
    iget-object v10, v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->LOG_TAG:Ljava/lang/String;

    invoke-static {v10, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 419
    .end local v0    # "e":Ljava/io/FileNotFoundException;
    .end local v4    # "contentLength":I
    .end local v9    # "encoding":Ljava/lang/String;
    :cond_3
    :goto_6
    const-string v0, "Transfer-Encoding"

    invoke-virtual {v2, v0}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "chunked"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 420
    iget-object v0, v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->LOG_TAG:Ljava/lang/String;

    const-string v4, "getResBody: Transfer-Encoding"

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 421
    :try_start_d
    new-instance v0, Ljava/io/BufferedInputStream;

    invoke-virtual/range {p1 .. p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_d
    .catch Ljava/io/FileNotFoundException; {:try_start_d .. :try_end_d} :catch_8
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_d} :catch_7

    move-object v4, v0

    .line 422
    .local v4, "in":Ljava/io/InputStream;
    const/4 v0, 0x0

    .line 423
    .local v0, "bodyReadPartial":I
    const/4 v9, 0x0

    .line 424
    .local v9, "bodyReadTotal":I
    const v10, 0xf000

    .line 425
    .local v10, "bytesTobeRead":I
    const v11, 0x7d000

    :try_start_e
    new-array v11, v11, [B
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_8

    .line 426
    .local v11, "bodyTemp":[B
    const/4 v12, 0x0

    move v13, v0

    .line 430
    .end local v0    # "bodyReadPartial":I
    .local v12, "readError":Z
    .local v13, "bodyReadPartial":I
    :cond_4
    :try_start_f
    invoke-virtual {v4, v11, v9, v10}, Ljava/io/InputStream;->read([BII)I

    move-result v0
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_f} :catch_4
    .catchall {:try_start_f .. :try_end_f} :catchall_8

    move v13, v0

    .line 435
    nop

    .line 436
    if-lez v13, :cond_5

    .line 437
    add-int/2addr v9, v13

    .line 439
    :cond_5
    :try_start_10
    iget-object v0, v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->LOG_TAG:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v15, "readn chunked "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v0, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 440
    if-gez v13, :cond_4

    goto :goto_7

    .line 431
    :catch_4
    move-exception v0

    move-object v14, v0

    move-object v0, v14

    .line 432
    .local v0, "e":Ljava/io/IOException;
    const/4 v12, 0x1

    .line 433
    iget-object v14, v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->LOG_TAG:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "error reading chunked input stream"

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v14, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 434
    nop

    .line 442
    .end local v0    # "e":Ljava/io/IOException;
    :goto_7
    const/4 v0, -0x1

    if-ne v13, v0, :cond_6

    if-lez v9, :cond_6

    if-nez v12, :cond_6

    .line 445
    new-array v0, v9, [B

    move-object v3, v0

    .line 446
    invoke-static {v11, v7, v3, v7, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 447
    iget-object v0, v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Chunked response length ["

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 448
    invoke-static {v9}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "]"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 447
    invoke-static {v0, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_8

    .line 450
    :cond_6
    iget-object v0, v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->LOG_TAG:Ljava/lang/String;

    const-string v7, "chunked body empty or error"

    invoke-static {v0, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_8

    .line 452
    .end local v9    # "bodyReadTotal":I
    .end local v10    # "bytesTobeRead":I
    .end local v11    # "bodyTemp":[B
    .end local v12    # "readError":Z
    .end local v13    # "bodyReadPartial":I
    :goto_8
    const/4 v7, 0x0

    :try_start_11
    invoke-static {v7, v4}, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_11
    .catch Ljava/io/FileNotFoundException; {:try_start_11 .. :try_end_11} :catch_8
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_11} :catch_7

    goto :goto_b

    .line 421
    :catchall_8
    move-exception v0

    move-object v7, v3

    move-object v3, v0

    .end local v3    # "body":[B
    .end local v4    # "in":Ljava/io/InputStream;
    .end local p0    # "this":Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;
    .end local p1    # "conn":Ljava/net/HttpURLConnection;
    :try_start_12
    throw v3
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_9

    .line 452
    .restart local v4    # "in":Ljava/io/InputStream;
    .local v7, "body":[B
    .restart local p0    # "this":Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;
    .restart local p1    # "conn":Ljava/net/HttpURLConnection;
    :catchall_9
    move-exception v0

    move-object v8, v0

    :try_start_13
    invoke-static {v3, v4}, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v7    # "body":[B
    .end local p0    # "this":Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;
    .end local p1    # "conn":Ljava/net/HttpURLConnection;
    throw v8
    :try_end_13
    .catch Ljava/io/FileNotFoundException; {:try_start_13 .. :try_end_13} :catch_6
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_13} :catch_5

    .line 454
    .end local v4    # "in":Ljava/io/InputStream;
    .restart local v7    # "body":[B
    .restart local p0    # "this":Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;
    .restart local p1    # "conn":Ljava/net/HttpURLConnection;
    :catch_5
    move-exception v0

    move-object v3, v7

    goto :goto_9

    .line 452
    :catch_6
    move-exception v0

    move-object v3, v7

    goto :goto_a

    .line 454
    .end local v7    # "body":[B
    .restart local v3    # "body":[B
    :catch_7
    move-exception v0

    .line 455
    .restart local v0    # "e":Ljava/io/IOException;
    :goto_9
    iget-object v4, v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->LOG_TAG:Ljava/lang/String;

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 456
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_b

    .line 452
    .end local v0    # "e":Ljava/io/IOException;
    :catch_8
    move-exception v0

    .line 453
    .local v0, "e":Ljava/io/FileNotFoundException;
    :goto_a
    iget-object v4, v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->LOG_TAG:Ljava/lang/String;

    invoke-static {v4, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 459
    .end local v0    # "e":Ljava/io/FileNotFoundException;
    :cond_7
    :goto_b
    return-object v3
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

    .line 382
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method private getResStatusCode(Ljava/net/HttpURLConnection;)I
    .locals 4
    .param p1, "conn"    # Ljava/net/HttpURLConnection;

    .line 367
    const/4 v0, 0x0

    .line 369
    .local v0, "statusCode":I
    :try_start_0
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move v0, v1

    .line 377
    goto :goto_0

    .line 370
    :catch_0
    move-exception v1

    .line 371
    .local v1, "e":Ljava/io/IOException;
    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->LOG_TAG:Ljava/lang/String;

    const-string v3, "fail to read status code"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 372
    instance-of v2, v1, Ljavax/net/ssl/SSLHandshakeException;

    if-eqz v2, :cond_0

    .line 373
    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->LOG_TAG:Ljava/lang/String;

    const-string v3, "SSLHandshakeException : response code define 800"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 374
    const/16 v0, 0x320

    .line 376
    :cond_0
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    .line 378
    .end local v1    # "e":Ljava/io/IOException;
    :goto_0
    return v0
.end method


# virtual methods
.method public close()Z
    .locals 1

    .line 96
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw$State;->close()Z

    move-result v0

    return v0
.end method

.method public open(Ljava/lang/String;)Z
    .locals 1
    .param p1, "url"    # Ljava/lang/String;

    .line 91
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw$State;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw$State;->open(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public removeOldCookies()V
    .locals 5

    .line 280
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->mURL:Ljava/net/URL;

    invoke-virtual {v0}, Ljava/net/URL;->toURI()Ljava/net/URI;

    move-result-object v0

    .line 281
    .local v0, "uri":Ljava/net/URI;
    sget-object v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->sCookieStore:Ljava/net/CookieStore;

    invoke-interface {v1, v0}, Ljava/net/CookieStore;->get(Ljava/net/URI;)Ljava/util/List;

    move-result-object v1

    .line 282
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

    .line 283
    .local v3, "cookie":Ljava/net/HttpCookie;
    sget-object v4, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->sCookieStore:Ljava/net/CookieStore;

    invoke-interface {v4, v0, v3}, Ljava/net/CookieStore;->remove(Ljava/net/URI;Ljava/net/HttpCookie;)Z
    :try_end_0
    .catch Ljava/net/URISyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    .line 284
    nop

    .end local v3    # "cookie":Ljava/net/HttpCookie;
    goto :goto_0

    .line 287
    .end local v0    # "uri":Ljava/net/URI;
    .end local v1    # "cookies":Ljava/util/List;, "Ljava/util/List<Ljava/net/HttpCookie;>;"
    :cond_0
    nop

    .line 288
    return-void

    .line 285
    :catch_0
    move-exception v0

    .line 286
    .local v0, "e":Ljava/net/URISyntaxException;
    new-instance v1, Ljava/lang/Error;

    invoke-direct {v1, v0}, Ljava/lang/Error;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public request()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;
    .locals 1

    .line 121
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw$State;->request()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v0

    return-object v0
.end method

.method public setContext(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .line 111
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw$State;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw$State;->setContext(Landroid/content/Context;)V

    .line 112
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

    .line 101
    .local p1, "headers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw$State;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw$State;->setHeaders(Ljava/util/Map;)V

    .line 102
    return-void
.end method

.method public setNetwork(Landroid/net/Network;)V
    .locals 1
    .param p1, "network"    # Landroid/net/Network;

    .line 116
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw$State;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw$State;->setNetwork(Landroid/net/Network;)V

    .line 117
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

    .line 106
    .local p1, "params":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw;->mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw$State;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterVzw$State;->setParams(Ljava/util/Map;)V

    .line 107
    return-void
.end method
