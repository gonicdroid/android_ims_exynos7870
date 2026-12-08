.class public Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;
.super Ljava/lang/Object;
.source "HttpAdapterSecImsHttpClient.java"

# interfaces
.implements Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$ReadyState;,
        Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$IdleState;,
        Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$State;
    }
.end annotation


# static fields
.field public static final LOG_TAG:Ljava/lang/String;

.field private static final MAX_TIMEOUT:I = 0x1e


# instance fields
.field private mContext:Landroid/content/Context;

.field private mHeaders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mHttpResponse:Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

.field private final mLock:Ljava/lang/Object;

.field private mParams:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$State;

.field private mUrl:Ljava/lang/StringBuffer;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 32
    const-class v0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->mUrl:Ljava/lang/StringBuffer;

    .line 35
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->mHeaders:Ljava/util/Map;

    .line 36
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->mParams:Ljava/util/Map;

    .line 41
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->mLock:Ljava/lang/Object;

    .line 44
    new-instance v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$IdleState;

    invoke-direct {v1, p0, v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$IdleState;-><init>(Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$1;)V

    iput-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$State;

    .line 47
    sget-object v0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Init HttpAdapterSecImsHttpClient"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 48
    return-void
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;)Ljava/lang/StringBuffer;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;

    .line 31
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->mUrl:Ljava/lang/StringBuffer;

    return-object v0
.end method

.method static synthetic access$1000(Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;
    .param p1, "x1"    # I

    .line 31
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->waitForUpdate(I)V

    return-void
.end method

.method static synthetic access$102(Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;Ljava/lang/StringBuffer;)Ljava/lang/StringBuffer;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;
    .param p1, "x1"    # Ljava/lang/StringBuffer;

    .line 31
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->mUrl:Ljava/lang/StringBuffer;

    return-object p1
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;)Ljava/util/Map;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;

    .line 31
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->mParams:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;Ljava/lang/StringBuffer;Ljava/util/Map;)Ljava/lang/StringBuffer;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;
    .param p1, "x1"    # Ljava/lang/StringBuffer;
    .param p2, "x2"    # Ljava/util/Map;

    .line 31
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->createReqUrl(Ljava/lang/StringBuffer;Ljava/util/Map;)Ljava/lang/StringBuffer;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$402(Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$State;)Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$State;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;
    .param p1, "x1"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$State;

    .line 31
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$State;

    return-object p1
.end method

.method static synthetic access$600(Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;)Ljava/util/Map;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;

    .line 31
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->mHeaders:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$700(Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;)Landroid/content/Context;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;

    .line 31
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$702(Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;Landroid/content/Context;)Landroid/content/Context;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;
    .param p1, "x1"    # Landroid/content/Context;

    .line 31
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->mContext:Landroid/content/Context;

    return-object p1
.end method

.method static synthetic access$800(Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;)Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;

    .line 31
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->mHttpResponse:Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    return-object v0
.end method

.method static synthetic access$802(Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    .line 31
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->mHttpResponse:Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    return-object p1
.end method

.method static synthetic access$900(Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;

    .line 31
    invoke-direct {p0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->wakeup()V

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

    .line 216
    .local p2, "params":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v0, "&"

    if-eqz p1, :cond_4

    if-eqz p2, :cond_4

    invoke-interface {p2}, Ljava/util/Map;->size()I

    move-result v1

    if-lez v1, :cond_4

    .line 217
    invoke-virtual {p1}, Ljava/lang/StringBuffer;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->charAt(I)C

    move-result v1

    const/16 v2, 0x2f

    if-ne v1, v2, :cond_0

    .line 218
    invoke-virtual {p1}, Ljava/lang/StringBuffer;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->deleteCharAt(I)Ljava/lang/StringBuffer;

    .line 220
    :cond_0
    const-string v1, "?"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 221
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

    .line 222
    .local v2, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 223
    const-string v3, "="

    invoke-virtual {p1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 225
    :try_start_0
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_1

    .line 226
    sget-object v3, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->LOG_TAG:Ljava/lang/String;

    const-string v4, "entry.getValue is empty"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 227
    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 228
    goto :goto_0

    .line 230
    :cond_1
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v4, "%"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 231
    sget-object v3, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->LOG_TAG:Ljava/lang/String;

    const-string v4, "already encoded. use plain string"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 232
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1

    .line 234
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

    .line 239
    :goto_1
    goto :goto_2

    .line 236
    :catch_0
    move-exception v3

    .line 237
    .local v3, "e":Ljava/io/UnsupportedEncodingException;
    sget-object v4, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->LOG_TAG:Ljava/lang/String;

    const-string v5, "UnsupportedEncodingException occur. use plain string"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 238
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 240
    .end local v3    # "e":Ljava/io/UnsupportedEncodingException;
    :goto_2
    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 241
    .end local v2    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    goto :goto_0

    .line 242
    :cond_3
    invoke-virtual {p1}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->deleteCharAt(I)Ljava/lang/StringBuffer;

    .line 244
    :cond_4
    return-object p1
.end method

.method private waitForUpdate(I)V
    .locals 6
    .param p1, "timeout"    # I

    .line 248
    sget-object v0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "waitForUpdate"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 250
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->mLock:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 252
    :try_start_1
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->mLock:Ljava/lang/Object;

    int-to-long v2, p1

    const-wide/16 v4, 0x3e8

    mul-long/2addr v2, v4

    invoke-virtual {v1, v2, v3}, Ljava/lang/Object;->wait(J)V

    .line 253
    sget-object v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "timeout: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo v3, "s"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 254
    monitor-exit v0

    .line 257
    goto :goto_0

    .line 254
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .end local p0    # "this":Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;
    .end local p1    # "timeout":I
    :try_start_2
    throw v1
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0

    .line 255
    .restart local p0    # "this":Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;
    .restart local p1    # "timeout":I
    :catch_0
    move-exception v0

    .line 256
    .local v0, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 258
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :goto_0
    return-void
.end method

.method private wakeup()V
    .locals 2

    .line 261
    sget-object v0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "wakeup"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 262
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 263
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->mLock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notify()V

    .line 264
    monitor-exit v0

    .line 265
    return-void

    .line 264
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method


# virtual methods
.method public close()Z
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$State;->close()Z

    move-result v0

    return v0
.end method

.method public open(Ljava/lang/String;)Z
    .locals 1
    .param p1, "url"    # Ljava/lang/String;

    .line 52
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$State;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$State;->open(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public request()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;
    .locals 1

    .line 82
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$State;->request()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v0

    return-object v0
.end method

.method public setContext(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .line 72
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$State;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$State;->setContext(Landroid/content/Context;)V

    .line 73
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

    .line 62
    .local p1, "headers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$State;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$State;->setHeaders(Ljava/util/Map;)V

    .line 63
    return-void
.end method

.method public setNetwork(Landroid/net/Network;)V
    .locals 1
    .param p1, "network"    # Landroid/net/Network;

    .line 77
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$State;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$State;->setNetwork(Landroid/net/Network;)V

    .line 78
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

    .line 67
    .local p1, "params":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->mState:Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$State;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$State;->setParams(Ljava/util/Map;)V

    .line 68
    return-void
.end method
