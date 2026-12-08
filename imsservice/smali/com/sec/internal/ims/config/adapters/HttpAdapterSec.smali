.class public Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;
.super Ljava/lang/Object;
.source "HttpAdapterSec.java"

# interfaces
.implements Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$ReadyState;,
        Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$IdleState;,
        Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$State;
    }
.end annotation


# static fields
.field public static final MAX_CHUNK_SIZE:I = 0x7d000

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

.field private mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$State;

.field private mURL:Ljava/net/URL;

.field private mURLConn:Ljava/net/URLConnection;

.field private mUrl:Ljava/lang/StringBuffer;


# direct methods
.method private static synthetic $closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    .locals 1
    .param p0, "x0"    # Ljava/lang/Throwable;
    .param p1, "x1"    # Ljava/lang/AutoCloseable;

    .line 419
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

    .line 76
    new-instance v0, Ljava/net/CookieManager;

    invoke-direct {v0}, Ljava/net/CookieManager;-><init>()V

    .line 78
    .local v0, "cookieManager":Ljava/net/CookieManager;
    invoke-static {v0}, Ljava/net/CookieHandler;->setDefault(Ljava/net/CookieHandler;)V

    .line 79
    invoke-virtual {v0}, Ljava/net/CookieManager;->getCookieStore()Ljava/net/CookieStore;

    move-result-object v1

    sput-object v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->sCookieStore:Ljava/net/CookieStore;

    .line 80
    .end local v0    # "cookieManager":Ljava/net/CookieManager;
    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    const-class v0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->LOG_TAG:Ljava/lang/String;

    .line 61
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->mUrl:Ljava/lang/StringBuffer;

    .line 62
    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->mURL:Ljava/net/URL;

    .line 63
    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->mURLConn:Ljava/net/URLConnection;

    .line 64
    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->mHttpURLConn:Ljava/net/HttpURLConnection;

    .line 66
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->mHeaders:Ljava/util/Map;

    .line 67
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->mParams:Ljava/util/Map;

    .line 73
    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->mNetwork:Landroid/net/Network;

    .line 84
    new-instance v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$IdleState;

    invoke-direct {v1, p0, v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$IdleState;-><init>(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$1;)V

    iput-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$State;

    .line 87
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Init HttpAdapterSec"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 88
    return-void
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;)Ljava/lang/StringBuffer;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;

    .line 59
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->mUrl:Ljava/lang/StringBuffer;

    return-object v0
.end method

.method static synthetic access$102(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;Ljava/lang/StringBuffer;)Ljava/lang/StringBuffer;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;
    .param p1, "x1"    # Ljava/lang/StringBuffer;

    .line 59
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->mUrl:Ljava/lang/StringBuffer;

    return-object p1
.end method

.method static synthetic access$1100(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;)Ljava/util/Map;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;

    .line 59
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->mHeaders:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$1200(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;Ljava/net/HttpURLConnection;Ljava/util/Map;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;
    .param p1, "x1"    # Ljava/net/HttpURLConnection;
    .param p2, "x2"    # Ljava/util/Map;

    .line 59
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->addReqHeader(Ljava/net/HttpURLConnection;Ljava/util/Map;)V

    return-void
.end method

.method static synthetic access$1300(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;Ljava/net/HttpURLConnection;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;
    .param p1, "x1"    # Ljava/net/HttpURLConnection;

    .line 59
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->getResStatusCode(Ljava/net/HttpURLConnection;)I

    move-result v0

    return v0
.end method

.method static synthetic access$1400(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;Ljava/net/HttpURLConnection;)Ljava/util/Map;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;
    .param p1, "x1"    # Ljava/net/HttpURLConnection;

    .line 59
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->getResHeader(Ljava/net/HttpURLConnection;)Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$1500(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;Ljava/net/HttpURLConnection;)[B
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;
    .param p1, "x1"    # Ljava/net/HttpURLConnection;

    .line 59
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->getResBody(Ljava/net/HttpURLConnection;)[B

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;)Ljava/util/Map;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;

    .line 59
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->mParams:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;Ljava/lang/StringBuffer;Ljava/util/Map;)Ljava/lang/StringBuffer;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;
    .param p1, "x1"    # Ljava/lang/StringBuffer;
    .param p2, "x2"    # Ljava/util/Map;

    .line 59
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->createReqUrl(Ljava/lang/StringBuffer;Ljava/util/Map;)Ljava/lang/StringBuffer;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;

    .line 59
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$500(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;)Ljava/net/URL;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;

    .line 59
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->mURL:Ljava/net/URL;

    return-object v0
.end method

.method static synthetic access$502(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;Ljava/net/URL;)Ljava/net/URL;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;
    .param p1, "x1"    # Ljava/net/URL;

    .line 59
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->mURL:Ljava/net/URL;

    return-object p1
.end method

.method static synthetic access$600(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;)Landroid/net/Network;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;

    .line 59
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->mNetwork:Landroid/net/Network;

    return-object v0
.end method

.method static synthetic access$602(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;Landroid/net/Network;)Landroid/net/Network;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;
    .param p1, "x1"    # Landroid/net/Network;

    .line 59
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->mNetwork:Landroid/net/Network;

    return-object p1
.end method

.method static synthetic access$700(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;)Ljava/net/URLConnection;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;

    .line 59
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->mURLConn:Ljava/net/URLConnection;

    return-object v0
.end method

.method static synthetic access$702(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;Ljava/net/URLConnection;)Ljava/net/URLConnection;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;
    .param p1, "x1"    # Ljava/net/URLConnection;

    .line 59
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->mURLConn:Ljava/net/URLConnection;

    return-object p1
.end method

.method static synthetic access$800(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;)Ljava/net/HttpURLConnection;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;

    .line 59
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->mHttpURLConn:Ljava/net/HttpURLConnection;

    return-object v0
.end method

.method static synthetic access$802(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;Ljava/net/HttpURLConnection;)Ljava/net/HttpURLConnection;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;
    .param p1, "x1"    # Ljava/net/HttpURLConnection;

    .line 59
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->mHttpURLConn:Ljava/net/HttpURLConnection;

    return-object p1
.end method

.method static synthetic access$902(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$State;)Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$State;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;
    .param p1, "x1"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$State;

    .line 59
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$State;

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

    .line 317
    .local p2, "headers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->LOG_TAG:Ljava/lang/String;

    const-string v1, "+++ request header"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 318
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

    .line 319
    .local v1, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    const/4 v2, 0x1

    .line 320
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

    .line 321
    .local v4, "value":Ljava/lang/String;
    const/4 v5, 0x1

    if-ne v2, v5, :cond_0

    .line 322
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {p1, v5, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 324
    :cond_0
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {p1, v5, v4}, Ljava/net/HttpURLConnection;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 326
    :goto_2
    const/4 v2, 0x0

    .line 327
    iget-object v5, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->LOG_TAG:Ljava/lang/String;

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

    .line 328
    .end local v4    # "value":Ljava/lang/String;
    goto :goto_1

    .line 329
    .end local v1    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    .end local v2    # "first":Z
    :cond_1
    goto :goto_0

    .line 330
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->LOG_TAG:Ljava/lang/String;

    const-string v1, "--- request header"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 332
    sget-boolean v0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->IS_ENGG_BIN:Z

    if-eqz v0, :cond_7

    .line 333
    const/4 v0, 0x0

    .line 334
    .local v0, "httpHeaders":Ljava/lang/String;
    new-instance v1, Ljava/text/SimpleDateFormat;

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v3, "MM/dd/yyyy HH:mm:ss.SSS"

    invoke-direct {v1, v3, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 335
    .local v1, "sdf":Ljava/text/SimpleDateFormat;
    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    .line 336
    .local v2, "timestamp":Ljava/lang/String;
    instance-of v3, p1, Ljavax/net/ssl/HttpsURLConnection;

    if-eqz v3, :cond_3

    .line 337
    const-string v0, "HTTPS GET\n"

    goto :goto_3

    .line 339
    :cond_3
    const-string v0, "HTTP GET\n"

    .line 342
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

    .line 343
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

    .line 344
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

    .line 345
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->mUrl:Ljava/lang/StringBuffer;

    invoke-virtual {v9}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_6

    .line 347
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

    .line 349
    .end local v6    # "value":Ljava/lang/String;
    :goto_6
    goto :goto_5

    .line 350
    .end local v4    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    :cond_5
    goto :goto_4

    .line 352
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

    .line 357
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

    .line 285
    .local p2, "params":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v0, "&"

    if-eqz p1, :cond_4

    if-eqz p2, :cond_4

    invoke-interface {p2}, Ljava/util/Map;->size()I

    move-result v1

    if-lez v1, :cond_4

    .line 286
    invoke-virtual {p1}, Ljava/lang/StringBuffer;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->charAt(I)C

    move-result v1

    const/16 v2, 0x2f

    if-ne v1, v2, :cond_0

    .line 287
    invoke-virtual {p1}, Ljava/lang/StringBuffer;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->deleteCharAt(I)Ljava/lang/StringBuffer;

    .line 289
    :cond_0
    const-string v1, "?"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 290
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

    .line 291
    .local v2, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 292
    const-string v3, "="

    invoke-virtual {p1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 294
    :try_start_0
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_1

    .line 295
    iget-object v3, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->LOG_TAG:Ljava/lang/String;

    const-string v4, "entry.getValue is empty"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 296
    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 297
    goto :goto_0

    .line 299
    :cond_1
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v4, "%"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 300
    iget-object v3, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->LOG_TAG:Ljava/lang/String;

    const-string v4, "already encoded. use plain string"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 301
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1

    .line 303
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

    .line 308
    :goto_1
    goto :goto_2

    .line 305
    :catch_0
    move-exception v3

    .line 306
    .local v3, "e":Ljava/io/UnsupportedEncodingException;
    iget-object v4, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->LOG_TAG:Ljava/lang/String;

    const-string v5, "UnsupportedEncodingException occur. use plain string"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 307
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 309
    .end local v3    # "e":Ljava/io/UnsupportedEncodingException;
    :goto_2
    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 310
    .end local v2    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    goto :goto_0

    .line 311
    :cond_3
    invoke-virtual {p1}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->deleteCharAt(I)Ljava/lang/StringBuffer;

    .line 313
    :cond_4
    return-object p1
.end method

.method private getResBody(Ljava/net/HttpURLConnection;)[B
    .locals 16
    .param p1, "conn"    # Ljava/net/HttpURLConnection;

    .line 394
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const/4 v3, 0x0

    .line 396
    .local v3, "body":[B
    const-string v0, "Content-Length"

    invoke-virtual {v2, v0}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, -0x1

    const/4 v6, 0x0

    const-string v7, "fail to read body"

    const-string v8, "file not found"

    const/4 v9, 0x0

    if-eqz v4, :cond_3

    .line 397
    iget-object v4, v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->LOG_TAG:Ljava/lang/String;

    const-string v10, "getResBody: Content-Length"

    invoke-static {v4, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 398
    invoke-virtual {v2, v0}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 399
    .local v4, "contentLength":I
    if-gtz v4, :cond_0

    .line 400
    return-object v3

    .line 403
    :cond_0
    :try_start_0
    new-instance v0, Ljava/io/BufferedInputStream;

    invoke-virtual/range {p1 .. p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v10

    invoke-direct {v0, v10}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2

    move-object v10, v0

    .line 404
    .local v10, "in":Ljava/io/InputStream;
    const/4 v0, 0x0

    .line 405
    .local v0, "bodyReadPartial":I
    const/4 v11, 0x0

    .line 406
    .local v11, "bodyReadTotal":I
    mul-int/lit8 v12, v4, 0x2

    :try_start_1
    new-array v12, v12, [B

    .line 407
    .local v12, "bodyTemp":[B
    new-array v13, v4, [B

    move-object v3, v13

    .line 409
    :goto_0
    array-length v13, v12

    sub-int/2addr v13, v11

    invoke-virtual {v10, v12, v11, v13}, Ljava/io/InputStream;->read([BII)I

    move-result v13

    move v0, v13

    if-eq v13, v5, :cond_1

    .line 411
    add-int/2addr v11, v0

    goto :goto_0

    .line 414
    :cond_1
    if-eq v4, v11, :cond_2

    .line 415
    iget-object v13, v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->LOG_TAG:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v15, "wrong http header(header:"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v15, ",actual:"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v15, ")"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 418
    :cond_2
    invoke-static {v12, v9, v3, v9, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 419
    .end local v0    # "bodyReadPartial":I
    .end local v11    # "bodyReadTotal":I
    .end local v12    # "bodyTemp":[B
    :try_start_2
    invoke-static {v6, v10}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_2
    .catch Ljava/io/FileNotFoundException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_3

    .line 403
    :catchall_0
    move-exception v0

    move-object v11, v3

    move-object v3, v0

    .end local v3    # "body":[B
    .end local v4    # "contentLength":I
    .end local v10    # "in":Ljava/io/InputStream;
    .end local p0    # "this":Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;
    .end local p1    # "conn":Ljava/net/HttpURLConnection;
    :try_start_3
    throw v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 419
    .restart local v4    # "contentLength":I
    .restart local v10    # "in":Ljava/io/InputStream;
    .local v11, "body":[B
    .restart local p0    # "this":Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;
    .restart local p1    # "conn":Ljava/net/HttpURLConnection;
    :catchall_1
    move-exception v0

    move-object v12, v0

    :try_start_4
    invoke-static {v3, v10}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v4    # "contentLength":I
    .end local v11    # "body":[B
    .end local p0    # "this":Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;
    .end local p1    # "conn":Ljava/net/HttpURLConnection;
    throw v12
    :try_end_4
    .catch Ljava/io/FileNotFoundException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    .line 421
    .end local v10    # "in":Ljava/io/InputStream;
    .restart local v4    # "contentLength":I
    .restart local v11    # "body":[B
    .restart local p0    # "this":Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;
    .restart local p1    # "conn":Ljava/net/HttpURLConnection;
    :catch_0
    move-exception v0

    move-object v3, v11

    goto :goto_1

    .line 419
    :catch_1
    move-exception v0

    move-object v3, v11

    goto :goto_2

    .line 421
    .end local v11    # "body":[B
    .restart local v3    # "body":[B
    :catch_2
    move-exception v0

    .line 422
    .local v0, "e":Ljava/io/IOException;
    :goto_1
    iget-object v10, v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->LOG_TAG:Ljava/lang/String;

    invoke-static {v10, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 423
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_3

    .line 419
    .end local v0    # "e":Ljava/io/IOException;
    :catch_3
    move-exception v0

    .line 420
    .local v0, "e":Ljava/io/FileNotFoundException;
    :goto_2
    iget-object v10, v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->LOG_TAG:Ljava/lang/String;

    invoke-static {v10, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 427
    .end local v0    # "e":Ljava/io/FileNotFoundException;
    .end local v4    # "contentLength":I
    :cond_3
    :goto_3
    const-string v0, "Transfer-Encoding"

    invoke-virtual {v2, v0}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "chunked"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 428
    iget-object v0, v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->LOG_TAG:Ljava/lang/String;

    const-string v4, "getResBody: Transfer-Encoding"

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 429
    :try_start_5
    new-instance v0, Ljava/io/BufferedInputStream;

    invoke-virtual/range {p1 .. p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_5
    .catch Ljava/io/FileNotFoundException; {:try_start_5 .. :try_end_5} :catch_8
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_7

    move-object v4, v0

    .line 430
    .local v4, "in":Ljava/io/InputStream;
    const/4 v0, 0x0

    .line 431
    .local v0, "bodyReadPartial":I
    const/4 v10, 0x0

    .line 432
    .local v10, "bodyReadTotal":I
    const v11, 0xf000

    .line 433
    .local v11, "bytesTobeRead":I
    const v12, 0x7d000

    :try_start_6
    new-array v12, v12, [B
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 434
    .restart local v12    # "bodyTemp":[B
    const/4 v13, 0x0

    move v14, v0

    .line 438
    .end local v0    # "bodyReadPartial":I
    .local v13, "readError":Z
    .local v14, "bodyReadPartial":I
    :goto_4
    :try_start_7
    invoke-virtual {v4, v12, v10, v11}, Ljava/io/InputStream;->read([BII)I

    move-result v0
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_4
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    move v14, v0

    .line 443
    nop

    .line 444
    if-lez v14, :cond_4

    .line 445
    add-int/2addr v10, v14

    .line 447
    :cond_4
    :try_start_8
    iget-object v0, v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->LOG_TAG:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "readn chunked "

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 448
    if-gez v14, :cond_5

    goto :goto_5

    :cond_5
    const/4 v6, 0x0

    goto :goto_4

    .line 439
    :catch_4
    move-exception v0

    move-object v6, v0

    move-object v0, v6

    .line 440
    .local v0, "e":Ljava/io/IOException;
    const/4 v13, 0x1

    .line 441
    iget-object v6, v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->LOG_TAG:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "error reading chunked input stream"

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v6, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 442
    nop

    .line 450
    .end local v0    # "e":Ljava/io/IOException;
    :goto_5
    if-ne v14, v5, :cond_6

    if-lez v10, :cond_6

    if-nez v13, :cond_6

    .line 453
    new-array v0, v10, [B

    move-object v3, v0

    .line 454
    const/4 v5, 0x0

    invoke-static {v12, v5, v3, v5, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 455
    iget-object v0, v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Chunked response length ["

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 456
    invoke-static {v10}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "]"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 455
    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_6

    .line 458
    :cond_6
    iget-object v0, v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->LOG_TAG:Ljava/lang/String;

    const-string v5, "chunked body empty or error"

    invoke-static {v0, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    .line 460
    .end local v10    # "bodyReadTotal":I
    .end local v11    # "bytesTobeRead":I
    .end local v12    # "bodyTemp":[B
    .end local v13    # "readError":Z
    .end local v14    # "bodyReadPartial":I
    :goto_6
    const/4 v5, 0x0

    :try_start_9
    invoke-static {v5, v4}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_9
    .catch Ljava/io/FileNotFoundException; {:try_start_9 .. :try_end_9} :catch_8
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_7

    goto :goto_9

    .line 429
    :catchall_2
    move-exception v0

    move-object v5, v3

    move-object v3, v0

    .end local v3    # "body":[B
    .end local v4    # "in":Ljava/io/InputStream;
    .end local p0    # "this":Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;
    .end local p1    # "conn":Ljava/net/HttpURLConnection;
    :try_start_a
    throw v3
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    .line 460
    .restart local v4    # "in":Ljava/io/InputStream;
    .local v5, "body":[B
    .restart local p0    # "this":Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;
    .restart local p1    # "conn":Ljava/net/HttpURLConnection;
    :catchall_3
    move-exception v0

    move-object v6, v0

    :try_start_b
    invoke-static {v3, v4}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v5    # "body":[B
    .end local p0    # "this":Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;
    .end local p1    # "conn":Ljava/net/HttpURLConnection;
    throw v6
    :try_end_b
    .catch Ljava/io/FileNotFoundException; {:try_start_b .. :try_end_b} :catch_6
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_5

    .line 462
    .end local v4    # "in":Ljava/io/InputStream;
    .restart local v5    # "body":[B
    .restart local p0    # "this":Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;
    .restart local p1    # "conn":Ljava/net/HttpURLConnection;
    :catch_5
    move-exception v0

    move-object v3, v5

    goto :goto_7

    .line 460
    :catch_6
    move-exception v0

    move-object v3, v5

    goto :goto_8

    .line 462
    .end local v5    # "body":[B
    .restart local v3    # "body":[B
    :catch_7
    move-exception v0

    .line 463
    .restart local v0    # "e":Ljava/io/IOException;
    :goto_7
    iget-object v4, v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->LOG_TAG:Ljava/lang/String;

    invoke-static {v4, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 464
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_9

    .line 460
    .end local v0    # "e":Ljava/io/IOException;
    :catch_8
    move-exception v0

    .line 461
    .local v0, "e":Ljava/io/FileNotFoundException;
    :goto_8
    iget-object v4, v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->LOG_TAG:Ljava/lang/String;

    invoke-static {v4, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 467
    .end local v0    # "e":Ljava/io/FileNotFoundException;
    :cond_7
    :goto_9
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

    .line 390
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method private getResStatusCode(Ljava/net/HttpURLConnection;)I
    .locals 4
    .param p1, "conn"    # Ljava/net/HttpURLConnection;

    .line 360
    const/4 v0, 0x0

    .line 362
    .local v0, "statusCode":I
    :try_start_0
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move v0, v1

    .line 385
    goto :goto_1

    .line 363
    :catch_0
    move-exception v1

    .line 364
    .local v1, "e":Ljava/io/IOException;
    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->LOG_TAG:Ljava/lang/String;

    const-string v3, "fail to read status code"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 365
    instance-of v2, v1, Ljavax/net/ssl/SSLHandshakeException;

    if-eqz v2, :cond_0

    .line 366
    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->LOG_TAG:Ljava/lang/String;

    const-string v3, "SSLHandshakeException : response code define 800"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 367
    const/16 v0, 0x320

    goto :goto_0

    .line 368
    :cond_0
    instance-of v2, v1, Ljavax/net/ssl/SSLException;

    if-eqz v2, :cond_1

    .line 369
    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->LOG_TAG:Ljava/lang/String;

    const-string v3, "SSLException: response code define 801"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 370
    const/16 v0, 0x321

    goto :goto_0

    .line 371
    :cond_1
    instance-of v2, v1, Ljava/net/ConnectException;

    if-eqz v2, :cond_2

    .line 372
    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->LOG_TAG:Ljava/lang/String;

    const-string v3, "ConnectException: response code define 802"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 373
    const/16 v0, 0x322

    goto :goto_0

    .line 374
    :cond_2
    instance-of v2, v1, Ljava/net/SocketException;

    if-eqz v2, :cond_3

    .line 375
    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->LOG_TAG:Ljava/lang/String;

    const-string v3, "SocketException: response code define 803"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 376
    const/16 v0, 0x323

    goto :goto_0

    .line 377
    :cond_3
    instance-of v2, v1, Ljava/net/SocketTimeoutException;

    if-eqz v2, :cond_4

    .line 378
    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->LOG_TAG:Ljava/lang/String;

    const-string v3, "SocketTimeoutException: response code define 804"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 379
    const/16 v0, 0x324

    goto :goto_0

    .line 380
    :cond_4
    instance-of v2, v1, Ljava/net/UnknownHostException;

    if-eqz v2, :cond_5

    .line 381
    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->LOG_TAG:Ljava/lang/String;

    const-string v3, "UnknownHostException: response code define 805"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 382
    const/16 v0, 0x325

    .line 384
    :cond_5
    :goto_0
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    .line 386
    .end local v1    # "e":Ljava/io/IOException;
    :goto_1
    return v0
.end method


# virtual methods
.method public close()Z
    .locals 1

    .line 97
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$State;->close()Z

    move-result v0

    return v0
.end method

.method public open(Ljava/lang/String;)Z
    .locals 1
    .param p1, "url"    # Ljava/lang/String;

    .line 92
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$State;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$State;->open(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public removeOldCookies()V
    .locals 5

    .line 273
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->mURL:Ljava/net/URL;

    invoke-virtual {v0}, Ljava/net/URL;->toURI()Ljava/net/URI;

    move-result-object v0

    .line 274
    .local v0, "uri":Ljava/net/URI;
    sget-object v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->sCookieStore:Ljava/net/CookieStore;

    invoke-interface {v1, v0}, Ljava/net/CookieStore;->get(Ljava/net/URI;)Ljava/util/List;

    move-result-object v1

    .line 275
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

    .line 276
    .local v3, "cookie":Ljava/net/HttpCookie;
    sget-object v4, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->sCookieStore:Ljava/net/CookieStore;

    invoke-interface {v4, v0, v3}, Ljava/net/CookieStore;->remove(Ljava/net/URI;Ljava/net/HttpCookie;)Z
    :try_end_0
    .catch Ljava/net/URISyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    .line 277
    nop

    .end local v3    # "cookie":Ljava/net/HttpCookie;
    goto :goto_0

    .line 280
    .end local v0    # "uri":Ljava/net/URI;
    .end local v1    # "cookies":Ljava/util/List;, "Ljava/util/List<Ljava/net/HttpCookie;>;"
    :cond_0
    nop

    .line 281
    return-void

    .line 278
    :catch_0
    move-exception v0

    .line 279
    .local v0, "e":Ljava/net/URISyntaxException;
    new-instance v1, Ljava/lang/Error;

    invoke-direct {v1, v0}, Ljava/lang/Error;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public request()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;
    .locals 1

    .line 122
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$State;->request()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v0

    return-object v0
.end method

.method public setContext(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .line 112
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$State;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$State;->setContext(Landroid/content/Context;)V

    .line 113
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

    .line 102
    .local p1, "headers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$State;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$State;->setHeaders(Ljava/util/Map;)V

    .line 103
    return-void
.end method

.method public setNetwork(Landroid/net/Network;)V
    .locals 1
    .param p1, "network"    # Landroid/net/Network;

    .line 117
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$State;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$State;->setNetwork(Landroid/net/Network;)V

    .line 118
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

    .line 107
    .local p1, "params":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$State;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$State;->setParams(Ljava/util/Map;)V

    .line 108
    return-void
.end method
