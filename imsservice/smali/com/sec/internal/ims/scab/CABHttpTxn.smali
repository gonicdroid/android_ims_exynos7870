.class Lcom/sec/internal/ims/scab/CABHttpTxn;
.super Ljava/lang/Object;
.source "CABHttpTxn.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private mHeader:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mMethod:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

.field private mStringBody:Ljava/lang/String;

.field private mURL:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 19
    const-class v0, Lcom/sec/internal/ims/scab/CABHttpTxn;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/scab/CABHttpTxn;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/scab/CABHttpTxn;->mHeader:Ljava/util/Map;

    .line 27
    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 18
    sget-object v0, Lcom/sec/internal/ims/scab/CABHttpTxn;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method private buildHttpRequestParams(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;)Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;
    .locals 4
    .param p1, "callback"    # Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;

    .line 58
    new-instance v0, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABHttpTxn;->mMethod:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    iget-object v2, p0, Lcom/sec/internal/ims/scab/CABHttpTxn;->mURL:Ljava/lang/String;

    iget-object v3, p0, Lcom/sec/internal/ims/scab/CABHttpTxn;->mHeader:Ljava/util/Map;

    invoke-direct {v0, v1, v2, v3, p1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;-><init>(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;Ljava/lang/String;Ljava/util/Map;Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;)V

    .line 59
    .local v0, "requestParams":Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABHttpTxn;->mStringBody:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 60
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->setPostBody(Ljava/lang/String;)V

    .line 62
    :cond_0
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->setFollowRedirects(Z)V

    .line 63
    return-object v0
.end method

.method private executeRequest(Landroid/os/Message;)V
    .locals 3
    .param p1, "onComplete"    # Landroid/os/Message;

    .line 36
    new-instance v0, Lcom/sec/internal/ims/scab/CABHttpTxn$1;

    invoke-direct {v0, p0, p1}, Lcom/sec/internal/ims/scab/CABHttpTxn$1;-><init>(Lcom/sec/internal/ims/scab/CABHttpTxn;Landroid/os/Message;)V

    .line 52
    .local v0, "callback":Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/scab/CABHttpTxn;->buildHttpRequestParams(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;)Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    move-result-object v1

    .line 54
    .local v1, "requestParams":Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/HttpController;->getInstance()Lcom/sec/internal/ims/util/httpclient/HttpController;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/util/httpclient/HttpController;->execute(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V

    .line 55
    return-void
.end method


# virtual methods
.method executeRequest(Ljava/lang/String;Landroid/os/Message;)V
    .locals 0
    .param p1, "body"    # Ljava/lang/String;
    .param p2, "onComplete"    # Landroid/os/Message;

    .line 30
    iput-object p1, p0, Lcom/sec/internal/ims/scab/CABHttpTxn;->mStringBody:Ljava/lang/String;

    .line 32
    invoke-direct {p0, p2}, Lcom/sec/internal/ims/scab/CABHttpTxn;->executeRequest(Landroid/os/Message;)V

    .line 33
    return-void
.end method

.method public setRequestHeaders(Ljava/util/Map;)V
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

    .line 75
    .local p1, "header":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/scab/CABHttpTxn;->mHeader:Ljava/util/Map;

    .line 76
    return-void
.end method

.method public setRequestMethod(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;)V
    .locals 0
    .param p1, "method"    # Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    .line 71
    iput-object p1, p0, Lcom/sec/internal/ims/scab/CABHttpTxn;->mMethod:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    .line 72
    return-void
.end method

.method public setRequestURL(Ljava/lang/String;)V
    .locals 0
    .param p1, "url"    # Ljava/lang/String;

    .line 67
    iput-object p1, p0, Lcom/sec/internal/ims/scab/CABHttpTxn;->mURL:Ljava/lang/String;

    .line 68
    return-void
.end method
