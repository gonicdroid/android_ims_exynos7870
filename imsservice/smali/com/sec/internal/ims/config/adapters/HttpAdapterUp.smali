.class public Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;
.super Ljava/lang/Object;
.source "HttpAdapterUp.java"

# interfaces
.implements Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$ReadyState;,
        Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$IdleState;,
        Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$State;
    }
.end annotation


# static fields
.field public static final MAX_CHUNK_SIZE:I = 0x7d000

.field public static final MIN_CHUNK_SIZE:I = 0xf000

.field private static final SSL_PROTOCOL:Ljava/lang/String; = "TLS"

.field private static sCookieStore:Ljava/net/CookieStore;


# instance fields
.field private LOG_TAG:Ljava/lang/String;

.field private final LOG_TAG_BASE:Ljava/lang/String;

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

.field private mPhoneId:I

.field private mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$State;

.field private mURL:Ljava/net/URL;

.field private mURLConn:Ljava/net/URLConnection;

.field private mUrl:Ljava/lang/StringBuffer;


# direct methods
.method private static synthetic $closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    .locals 1
    .param p0, "x0"    # Ljava/lang/Throwable;
    .param p1, "x1"    # Ljava/lang/AutoCloseable;

    .line 437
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

    .line 77
    new-instance v0, Ljava/net/CookieManager;

    invoke-direct {v0}, Ljava/net/CookieManager;-><init>()V

    .line 79
    .local v0, "cookieManager":Ljava/net/CookieManager;
    invoke-static {v0}, Ljava/net/CookieHandler;->setDefault(Ljava/net/CookieHandler;)V

    .line 80
    invoke-virtual {v0}, Ljava/net/CookieManager;->getCookieStore()Ljava/net/CookieStore;

    move-result-object v1

    sput-object v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->sCookieStore:Ljava/net/CookieStore;

    .line 81
    .end local v0    # "cookieManager":Ljava/net/CookieManager;
    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    const-class v0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->LOG_TAG_BASE:Ljava/lang/String;

    .line 60
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->LOG_TAG_BASE:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->LOG_TAG:Ljava/lang/String;

    .line 61
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->mUrl:Ljava/lang/StringBuffer;

    .line 62
    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->mURL:Ljava/net/URL;

    .line 63
    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->mURLConn:Ljava/net/URLConnection;

    .line 64
    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->mHttpURLConn:Ljava/net/HttpURLConnection;

    .line 65
    const/4 v1, 0x0

    iput v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->mPhoneId:I

    .line 67
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->mHeaders:Ljava/util/Map;

    .line 68
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->mParams:Ljava/util/Map;

    .line 74
    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->mNetwork:Landroid/net/Network;

    .line 85
    new-instance v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$IdleState;

    invoke-direct {v1, p0, v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$IdleState;-><init>(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$1;)V

    iput-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$State;

    .line 88
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Init HttpAdapterUp"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 89
    return-void
.end method

.method public constructor <init>(I)V
    .locals 2
    .param p1, "phoneId"    # I

    .line 90
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    const-class v0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->LOG_TAG_BASE:Ljava/lang/String;

    .line 60
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->LOG_TAG_BASE:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->LOG_TAG:Ljava/lang/String;

    .line 61
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->mUrl:Ljava/lang/StringBuffer;

    .line 62
    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->mURL:Ljava/net/URL;

    .line 63
    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->mURLConn:Ljava/net/URLConnection;

    .line 64
    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->mHttpURLConn:Ljava/net/HttpURLConnection;

    .line 65
    const/4 v1, 0x0

    iput v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->mPhoneId:I

    .line 67
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->mHeaders:Ljava/util/Map;

    .line 68
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->mParams:Ljava/util/Map;

    .line 74
    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->mNetwork:Landroid/net/Network;

    .line 85
    new-instance v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$IdleState;

    invoke-direct {v1, p0, v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$IdleState;-><init>(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$1;)V

    iput-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$State;

    .line 91
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->LOG_TAG:Ljava/lang/String;

    .line 92
    iput p1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->mPhoneId:I

    .line 93
    return-void
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;)Ljava/lang/StringBuffer;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;

    .line 58
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->mUrl:Ljava/lang/StringBuffer;

    return-object v0
.end method

.method static synthetic access$1002(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$State;)Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$State;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;
    .param p1, "x1"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$State;

    .line 58
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$State;

    return-object p1
.end method

.method static synthetic access$102(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;Ljava/lang/StringBuffer;)Ljava/lang/StringBuffer;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;
    .param p1, "x1"    # Ljava/lang/StringBuffer;

    .line 58
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->mUrl:Ljava/lang/StringBuffer;

    return-object p1
.end method

.method static synthetic access$1200(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;)Ljava/util/Map;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;

    .line 58
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->mHeaders:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$1300(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;Ljava/net/HttpURLConnection;Ljava/util/Map;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;
    .param p1, "x1"    # Ljava/net/HttpURLConnection;
    .param p2, "x2"    # Ljava/util/Map;

    .line 58
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->addReqHeader(Ljava/net/HttpURLConnection;Ljava/util/Map;)V

    return-void
.end method

.method static synthetic access$1400(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;Ljava/net/HttpURLConnection;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;
    .param p1, "x1"    # Ljava/net/HttpURLConnection;

    .line 58
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->getResStatusCode(Ljava/net/HttpURLConnection;)I

    move-result v0

    return v0
.end method

.method static synthetic access$1500(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;Ljava/net/HttpURLConnection;)Ljava/util/Map;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;
    .param p1, "x1"    # Ljava/net/HttpURLConnection;

    .line 58
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->getResHeader(Ljava/net/HttpURLConnection;)Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$1600(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;Ljava/net/HttpURLConnection;)[B
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;
    .param p1, "x1"    # Ljava/net/HttpURLConnection;

    .line 58
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->getResBody(Ljava/net/HttpURLConnection;)[B

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;)Ljava/util/Map;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;

    .line 58
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->mParams:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;Ljava/lang/StringBuffer;Ljava/util/Map;Z)Ljava/lang/StringBuffer;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;
    .param p1, "x1"    # Ljava/lang/StringBuffer;
    .param p2, "x2"    # Ljava/util/Map;
    .param p3, "x3"    # Z

    .line 58
    invoke-direct {p0, p1, p2, p3}, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->createReqUrl(Ljava/lang/StringBuffer;Ljava/util/Map;Z)Ljava/lang/StringBuffer;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;

    .line 58
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$500(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/util/Map;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;
    .param p1, "x1"    # Ljava/lang/StringBuffer;
    .param p2, "x2"    # Ljava/lang/String;
    .param p3, "x3"    # Ljava/util/Map;

    .line 58
    invoke-direct {p0, p1, p2, p3}, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->dumpAutoConfUrl(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method static synthetic access$600(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;)Ljava/net/URL;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;

    .line 58
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->mURL:Ljava/net/URL;

    return-object v0
.end method

.method static synthetic access$602(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;Ljava/net/URL;)Ljava/net/URL;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;
    .param p1, "x1"    # Ljava/net/URL;

    .line 58
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->mURL:Ljava/net/URL;

    return-object p1
.end method

.method static synthetic access$700(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;)Landroid/net/Network;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;

    .line 58
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->mNetwork:Landroid/net/Network;

    return-object v0
.end method

.method static synthetic access$702(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;Landroid/net/Network;)Landroid/net/Network;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;
    .param p1, "x1"    # Landroid/net/Network;

    .line 58
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->mNetwork:Landroid/net/Network;

    return-object p1
.end method

.method static synthetic access$800(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;)Ljava/net/URLConnection;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;

    .line 58
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->mURLConn:Ljava/net/URLConnection;

    return-object v0
.end method

.method static synthetic access$802(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;Ljava/net/URLConnection;)Ljava/net/URLConnection;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;
    .param p1, "x1"    # Ljava/net/URLConnection;

    .line 58
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->mURLConn:Ljava/net/URLConnection;

    return-object p1
.end method

.method static synthetic access$900(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;)Ljava/net/HttpURLConnection;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;

    .line 58
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->mHttpURLConn:Ljava/net/HttpURLConnection;

    return-object v0
.end method

.method static synthetic access$902(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;Ljava/net/HttpURLConnection;)Ljava/net/HttpURLConnection;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;
    .param p1, "x1"    # Ljava/net/HttpURLConnection;

    .line 58
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->mHttpURLConn:Ljava/net/HttpURLConnection;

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

    .line 350
    .local p2, "headers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->LOG_TAG:Ljava/lang/String;

    const-string v1, "+++ request header"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 351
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

    .line 352
    .local v1, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    const/4 v2, 0x1

    .line 353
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

    .line 354
    .local v4, "value":Ljava/lang/String;
    const/4 v5, 0x1

    if-ne v2, v5, :cond_0

    .line 355
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {p1, v5, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 357
    :cond_0
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {p1, v5, v4}, Ljava/net/HttpURLConnection;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 359
    :goto_2
    const/4 v2, 0x0

    .line 360
    iget-object v5, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->LOG_TAG:Ljava/lang/String;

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

    .line 361
    .end local v4    # "value":Ljava/lang/String;
    goto :goto_1

    .line 362
    .end local v1    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    .end local v2    # "first":Z
    :cond_1
    goto :goto_0

    .line 363
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->LOG_TAG:Ljava/lang/String;

    const-string v1, "--- request header"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 365
    sget-boolean v0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->IS_ENGG_BIN:Z

    if-eqz v0, :cond_7

    .line 366
    const/4 v0, 0x0

    .line 367
    .local v0, "httpHeaders":Ljava/lang/String;
    new-instance v1, Ljava/text/SimpleDateFormat;

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v3, "MM/dd/yyyy HH:mm:ss.SSS"

    invoke-direct {v1, v3, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 368
    .local v1, "sdf":Ljava/text/SimpleDateFormat;
    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    .line 369
    .local v2, "timestamp":Ljava/lang/String;
    instance-of v3, p1, Ljavax/net/ssl/HttpsURLConnection;

    if-eqz v3, :cond_3

    .line 370
    const-string v0, "HTTPS GET\n"

    goto :goto_3

    .line 372
    :cond_3
    const-string v0, "HTTP GET\n"

    .line 375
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

    .line 376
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

    .line 377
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

    .line 378
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->mUrl:Ljava/lang/StringBuffer;

    invoke-virtual {v9}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_6

    .line 380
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

    .line 382
    .end local v6    # "value":Ljava/lang/String;
    :goto_6
    goto :goto_5

    .line 383
    .end local v4    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    :cond_5
    goto :goto_4

    .line 385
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

    .line 390
    .end local v0    # "httpHeaders":Ljava/lang/String;
    .end local v1    # "sdf":Ljava/text/SimpleDateFormat;
    .end local v2    # "timestamp":Ljava/lang/String;
    :cond_7
    return-void
.end method

.method private createReqUrl(Ljava/lang/StringBuffer;Ljava/util/Map;Z)Ljava/lang/StringBuffer;
    .locals 16
    .param p1, "url"    # Ljava/lang/StringBuffer;
    .param p3, "needMask"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/StringBuffer;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;Z)",
            "Ljava/lang/StringBuffer;"
        }
    .end annotation

    .line 289
    .local p2, "params":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v3, "%"

    const-string v4, "&"

    if-eqz v2, :cond_b

    if-eqz p2, :cond_b

    invoke-interface/range {p2 .. p2}, Ljava/util/Map;->size()I

    move-result v0

    if-lez v0, :cond_b

    .line 290
    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->charAt(I)C

    move-result v0

    const/16 v5, 0x2f

    if-ne v0, v5, :cond_0

    .line 291
    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->deleteCharAt(I)Ljava/lang/StringBuffer;

    .line 293
    :cond_0
    const-string v0, "?"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 294
    invoke-interface/range {p2 .. p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Ljava/util/Map$Entry;

    .line 295
    .local v6, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Ljava/lang/String;

    .line 297
    .local v7, "key":Ljava/lang/String;
    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1

    .line 298
    iget-object v0, v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->LOG_TAG:Ljava/lang/String;

    const-string v8, "entry.getValue is empty"

    invoke-static {v0, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 299
    invoke-virtual {v2, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v0, "=&"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 300
    goto :goto_0

    .line 302
    :cond_1
    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v8, "\\|\\|"

    invoke-virtual {v0, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    .line 303
    .local v8, "paramVals":[Ljava/lang/String;
    array-length v9, v8

    const/4 v10, 0x0

    move v11, v10

    :goto_1
    if-ge v11, v9, :cond_9

    aget-object v12, v8, v11

    .line 305
    .local v12, "val":Ljava/lang/String;
    :try_start_0
    invoke-virtual {v2, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 306
    const-string v0, "="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 307
    invoke-virtual {v12, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 308
    iget-object v0, v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->LOG_TAG:Ljava/lang/String;

    const-string v13, "already encoded. use plain string"

    invoke-static {v0, v13}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 309
    move-object v0, v12

    .local v0, "value":Ljava/lang/String;
    goto :goto_2

    .line 311
    .end local v0    # "value":Ljava/lang/String;
    :cond_2
    const-string/jumbo v0, "utf-8"

    invoke-static {v12, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 314
    .restart local v0    # "value":Ljava/lang/String;
    :goto_2
    if-eqz p3, :cond_8

    .line 315
    const-string v13, "IMSI"

    invoke-virtual {v7, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    const-string/jumbo v14, "xxx"

    if-nez v13, :cond_4

    :try_start_1
    const-string v13, "msisdn"

    .line 316
    invoke-virtual {v7, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_4

    const-string v13, "OTP"

    .line 317
    invoke-virtual {v7, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_3

    goto :goto_3

    .line 332
    :cond_3
    move-object v0, v14

    goto :goto_4

    .line 318
    :cond_4
    :goto_3
    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v13

    if-eqz v13, :cond_6

    .line 319
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v13

    const/16 v15, 0x8

    if-le v13, v15, :cond_5

    .line 320
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v10, v15}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    move-object v0, v13

    goto :goto_4

    .line 322
    :cond_5
    move-object v0, v14

    goto :goto_4

    .line 325
    :cond_6
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v13

    const/4 v15, 0x5

    if-le v13, v15, :cond_7

    .line 326
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v10, v15}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    move-object v0, v13

    goto :goto_4

    .line 328
    :cond_7
    move-object v0, v14

    .line 335
    :cond_8
    :goto_4
    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 336
    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    :try_end_1
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_1 .. :try_end_1} :catch_0

    .line 340
    goto :goto_5

    .line 337
    .end local v0    # "value":Ljava/lang/String;
    :catch_0
    move-exception v0

    .line 338
    .local v0, "e":Ljava/io/UnsupportedEncodingException;
    iget-object v13, v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->LOG_TAG:Ljava/lang/String;

    const-string v14, "UnsupportedEncodingException occur. use plain string"

    invoke-static {v13, v14}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 339
    invoke-virtual {v2, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 303
    .end local v0    # "e":Ljava/io/UnsupportedEncodingException;
    .end local v12    # "val":Ljava/lang/String;
    :goto_5
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_1

    .line 343
    .end local v6    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v7    # "key":Ljava/lang/String;
    .end local v8    # "paramVals":[Ljava/lang/String;
    :cond_9
    goto/16 :goto_0

    .line 344
    :cond_a
    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->deleteCharAt(I)Ljava/lang/StringBuffer;

    .line 346
    :cond_b
    return-object v2
.end method

.method private dumpAutoConfUrl(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/util/Map;)V
    .locals 5
    .param p1, "reqUrl"    # Ljava/lang/StringBuffer;
    .param p2, "url"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/StringBuffer;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 491
    .local p3, "params":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    iget v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->mPhoneId:I

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 492
    .local v0, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    if-nez v0, :cond_0

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->DEFAULT:Lcom/sec/internal/ims/util/Mno;

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    .line 494
    .local v1, "mno":Lcom/sec/internal/ims/util/Mno;
    :goto_0
    invoke-virtual {v1}, Lcom/sec/internal/ims/util/Mno;->isVodafone()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 495
    invoke-static {}, Lcom/sec/internal/ims/util/IMSLog;->isShipBuild()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 496
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2, p2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x1

    invoke-direct {p0, v2, p3, v3}, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->createReqUrl(Ljava/lang/StringBuffer;Ljava/util/Map;Z)Ljava/lang/StringBuffer;

    move-result-object v2

    .line 497
    .local v2, "maskedUrl":Ljava/lang/StringBuffer;
    iget-object v3, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 498
    .end local v2    # "maskedUrl":Ljava/lang/StringBuffer;
    goto :goto_1

    .line 499
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 502
    :cond_2
    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 504
    :goto_1
    return-void
.end method

.method private getResBody(Ljava/net/HttpURLConnection;)[B
    .locals 16
    .param p1, "conn"    # Ljava/net/HttpURLConnection;

    .line 412
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const/4 v3, 0x0

    .line 414
    .local v3, "body":[B
    const-string v0, "Content-Length"

    invoke-virtual {v2, v0}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, -0x1

    const/4 v6, 0x0

    const-string v7, "fail to read body"

    const/4 v8, 0x0

    if-eqz v4, :cond_3

    .line 415
    iget-object v4, v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->LOG_TAG:Ljava/lang/String;

    const-string v9, "getResBody: Content-Length"

    invoke-static {v4, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 416
    invoke-virtual {v2, v0}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 417
    .local v4, "contentLength":I
    if-gtz v4, :cond_0

    .line 418
    return-object v3

    .line 421
    :cond_0
    :try_start_0
    new-instance v0, Ljava/io/BufferedInputStream;

    invoke-virtual/range {p1 .. p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v9

    invoke-direct {v0, v9}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    move-object v9, v0

    .line 422
    .local v9, "in":Ljava/io/InputStream;
    const/4 v0, 0x0

    .line 423
    .local v0, "bodyReadPartial":I
    const/4 v10, 0x0

    .line 424
    .local v10, "bodyReadTotal":I
    mul-int/lit8 v11, v4, 0x2

    :try_start_1
    new-array v11, v11, [B

    .line 425
    .local v11, "bodyTemp":[B
    new-array v12, v4, [B

    move-object v3, v12

    .line 427
    :goto_0
    array-length v12, v11

    sub-int/2addr v12, v10

    invoke-virtual {v9, v11, v10, v12}, Ljava/io/InputStream;->read([BII)I

    move-result v12

    move v0, v12

    if-eq v12, v5, :cond_1

    .line 429
    add-int/2addr v10, v0

    goto :goto_0

    .line 432
    :cond_1
    if-eq v4, v10, :cond_2

    .line 433
    iget-object v12, v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->LOG_TAG:Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v14, "wrong http header(header:"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v14, ",actual:"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v14, ")"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 436
    :cond_2
    invoke-static {v11, v8, v3, v8, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 437
    .end local v0    # "bodyReadPartial":I
    .end local v10    # "bodyReadTotal":I
    .end local v11    # "bodyTemp":[B
    :try_start_2
    invoke-static {v6, v9}, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    .line 440
    .end local v9    # "in":Ljava/io/InputStream;
    goto :goto_2

    .line 421
    .restart local v9    # "in":Ljava/io/InputStream;
    :catchall_0
    move-exception v0

    move-object v10, v3

    move-object v3, v0

    .end local v3    # "body":[B
    .end local v4    # "contentLength":I
    .end local v9    # "in":Ljava/io/InputStream;
    .end local p0    # "this":Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;
    .end local p1    # "conn":Ljava/net/HttpURLConnection;
    :try_start_3
    throw v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 437
    .restart local v4    # "contentLength":I
    .restart local v9    # "in":Ljava/io/InputStream;
    .local v10, "body":[B
    .restart local p0    # "this":Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;
    .restart local p1    # "conn":Ljava/net/HttpURLConnection;
    :catchall_1
    move-exception v0

    move-object v11, v0

    :try_start_4
    invoke-static {v3, v9}, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v4    # "contentLength":I
    .end local v10    # "body":[B
    .end local p0    # "this":Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;
    .end local p1    # "conn":Ljava/net/HttpURLConnection;
    throw v11
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    .end local v9    # "in":Ljava/io/InputStream;
    .restart local v4    # "contentLength":I
    .restart local v10    # "body":[B
    .restart local p0    # "this":Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;
    .restart local p1    # "conn":Ljava/net/HttpURLConnection;
    :catch_0
    move-exception v0

    move-object v3, v10

    goto :goto_1

    .end local v10    # "body":[B
    .restart local v3    # "body":[B
    :catch_1
    move-exception v0

    .line 438
    .local v0, "e":Ljava/io/IOException;
    :goto_1
    iget-object v9, v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->LOG_TAG:Ljava/lang/String;

    invoke-static {v9, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 439
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 443
    .end local v0    # "e":Ljava/io/IOException;
    .end local v4    # "contentLength":I
    :cond_3
    :goto_2
    const-string v0, "Transfer-Encoding"

    invoke-virtual {v2, v0}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "chunked"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 444
    iget-object v0, v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->LOG_TAG:Ljava/lang/String;

    const-string v4, "getResBody: Transfer-Encoding"

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 445
    :try_start_5
    new-instance v0, Ljava/io/BufferedInputStream;

    invoke-virtual/range {p1 .. p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_4

    move-object v4, v0

    .line 446
    .local v4, "in":Ljava/io/InputStream;
    const/4 v0, 0x0

    .line 447
    .local v0, "bodyReadPartial":I
    const/4 v9, 0x0

    .line 448
    .local v9, "bodyReadTotal":I
    const v10, 0xf000

    .line 449
    .local v10, "bytesTobeRead":I
    const v11, 0x7d000

    :try_start_6
    new-array v11, v11, [B
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 450
    .restart local v11    # "bodyTemp":[B
    const/4 v12, 0x0

    move v13, v0

    .line 454
    .end local v0    # "bodyReadPartial":I
    .local v12, "readError":Z
    .local v13, "bodyReadPartial":I
    :cond_4
    :try_start_7
    invoke-virtual {v4, v11, v9, v10}, Ljava/io/InputStream;->read([BII)I

    move-result v0
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_2
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    move v13, v0

    .line 459
    nop

    .line 460
    if-lez v13, :cond_5

    .line 461
    add-int/2addr v9, v13

    .line 463
    :cond_5
    :try_start_8
    iget-object v0, v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->LOG_TAG:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v15, "readn chunked "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v0, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 464
    if-gez v13, :cond_4

    goto :goto_3

    .line 455
    :catch_2
    move-exception v0

    move-object v14, v0

    move-object v0, v14

    .line 456
    .local v0, "e":Ljava/io/IOException;
    const/4 v12, 0x1

    .line 457
    iget-object v14, v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->LOG_TAG:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "error reading chunked input stream"

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v14, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 458
    nop

    .line 466
    .end local v0    # "e":Ljava/io/IOException;
    :goto_3
    if-ne v13, v5, :cond_6

    if-lez v9, :cond_6

    if-nez v12, :cond_6

    .line 469
    new-array v0, v9, [B

    move-object v3, v0

    .line 470
    invoke-static {v11, v8, v3, v8, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 471
    iget-object v0, v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Chunked response length ["

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 472
    invoke-static {v9}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "]"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 471
    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4

    .line 474
    :cond_6
    iget-object v0, v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->LOG_TAG:Ljava/lang/String;

    const-string v5, "chunked body empty or error"

    invoke-static {v0, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    .line 476
    .end local v9    # "bodyReadTotal":I
    .end local v10    # "bytesTobeRead":I
    .end local v11    # "bodyTemp":[B
    .end local v12    # "readError":Z
    .end local v13    # "bodyReadPartial":I
    :goto_4
    const/4 v5, 0x0

    :try_start_9
    invoke-static {v5, v4}, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_4

    .line 479
    .end local v4    # "in":Ljava/io/InputStream;
    goto :goto_6

    .line 445
    .restart local v4    # "in":Ljava/io/InputStream;
    :catchall_2
    move-exception v0

    move-object v5, v3

    move-object v3, v0

    .end local v3    # "body":[B
    .end local v4    # "in":Ljava/io/InputStream;
    .end local p0    # "this":Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;
    .end local p1    # "conn":Ljava/net/HttpURLConnection;
    :try_start_a
    throw v3
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    .line 476
    .restart local v4    # "in":Ljava/io/InputStream;
    .local v5, "body":[B
    .restart local p0    # "this":Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;
    .restart local p1    # "conn":Ljava/net/HttpURLConnection;
    :catchall_3
    move-exception v0

    move-object v6, v0

    :try_start_b
    invoke-static {v3, v4}, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v5    # "body":[B
    .end local p0    # "this":Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;
    .end local p1    # "conn":Ljava/net/HttpURLConnection;
    throw v6
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_3

    .end local v4    # "in":Ljava/io/InputStream;
    .restart local v5    # "body":[B
    .restart local p0    # "this":Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;
    .restart local p1    # "conn":Ljava/net/HttpURLConnection;
    :catch_3
    move-exception v0

    move-object v3, v5

    goto :goto_5

    .end local v5    # "body":[B
    .restart local v3    # "body":[B
    :catch_4
    move-exception v0

    .line 477
    .restart local v0    # "e":Ljava/io/IOException;
    :goto_5
    iget-object v4, v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->LOG_TAG:Ljava/lang/String;

    invoke-static {v4, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 478
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 481
    .end local v0    # "e":Ljava/io/IOException;
    :cond_7
    :goto_6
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

    .line 408
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method private getResStatusCode(Ljava/net/HttpURLConnection;)I
    .locals 4
    .param p1, "conn"    # Ljava/net/HttpURLConnection;

    .line 393
    const/4 v0, 0x0

    .line 395
    .local v0, "statusCode":I
    :try_start_0
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move v0, v1

    .line 403
    goto :goto_0

    .line 396
    :catch_0
    move-exception v1

    .line 397
    .local v1, "e":Ljava/io/IOException;
    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->LOG_TAG:Ljava/lang/String;

    const-string v3, "fail to read status code"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 398
    instance-of v2, v1, Ljavax/net/ssl/SSLHandshakeException;

    if-eqz v2, :cond_0

    .line 399
    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->LOG_TAG:Ljava/lang/String;

    const-string v3, "SSLHandshakeException : response code define 800"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 400
    const/16 v0, 0x320

    .line 402
    :cond_0
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    .line 404
    .end local v1    # "e":Ljava/io/IOException;
    :goto_0
    return v0
.end method


# virtual methods
.method public close()Z
    .locals 1

    .line 102
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$State;->close()Z

    move-result v0

    return v0
.end method

.method public open(Ljava/lang/String;)Z
    .locals 1
    .param p1, "url"    # Ljava/lang/String;

    .line 97
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$State;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$State;->open(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public removeOldCookies()V
    .locals 5

    .line 277
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->mURL:Ljava/net/URL;

    invoke-virtual {v0}, Ljava/net/URL;->toURI()Ljava/net/URI;

    move-result-object v0

    .line 278
    .local v0, "uri":Ljava/net/URI;
    sget-object v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->sCookieStore:Ljava/net/CookieStore;

    invoke-interface {v1, v0}, Ljava/net/CookieStore;->get(Ljava/net/URI;)Ljava/util/List;

    move-result-object v1

    .line 279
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

    .line 280
    .local v3, "cookie":Ljava/net/HttpCookie;
    sget-object v4, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->sCookieStore:Ljava/net/CookieStore;

    invoke-interface {v4, v0, v3}, Ljava/net/CookieStore;->remove(Ljava/net/URI;Ljava/net/HttpCookie;)Z
    :try_end_0
    .catch Ljava/net/URISyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    .line 281
    nop

    .end local v3    # "cookie":Ljava/net/HttpCookie;
    goto :goto_0

    .line 284
    .end local v0    # "uri":Ljava/net/URI;
    .end local v1    # "cookies":Ljava/util/List;, "Ljava/util/List<Ljava/net/HttpCookie;>;"
    :cond_0
    nop

    .line 285
    return-void

    .line 282
    :catch_0
    move-exception v0

    .line 283
    .local v0, "e":Ljava/net/URISyntaxException;
    new-instance v1, Ljava/lang/Error;

    invoke-direct {v1, v0}, Ljava/lang/Error;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public request()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;
    .locals 1

    .line 127
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$State;->request()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v0

    return-object v0
.end method

.method public setContext(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .line 117
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$State;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$State;->setContext(Landroid/content/Context;)V

    .line 118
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

    .line 107
    .local p1, "headers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$State;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$State;->setHeaders(Ljava/util/Map;)V

    .line 108
    return-void
.end method

.method public setNetwork(Landroid/net/Network;)V
    .locals 1
    .param p1, "network"    # Landroid/net/Network;

    .line 122
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$State;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$State;->setNetwork(Landroid/net/Network;)V

    .line 123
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

    .line 112
    .local p1, "params":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$State;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$State;->setParams(Ljava/util/Map;)V

    .line 113
    return-void
.end method
