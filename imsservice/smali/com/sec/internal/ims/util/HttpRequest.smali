.class public Lcom/sec/internal/ims/util/HttpRequest;
.super Ljava/lang/Object;
.source "HttpRequest.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/util/HttpRequest$RequestOutputStream;,
        Lcom/sec/internal/ims/util/HttpRequest$CloseOperation;,
        Lcom/sec/internal/ims/util/HttpRequest$Operation;,
        Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;,
        Lcom/sec/internal/ims/util/HttpRequest$Base64;,
        Lcom/sec/internal/ims/util/HttpRequest$UploadProgress;,
        Lcom/sec/internal/ims/util/HttpRequest$ConnectionFactory;
    }
.end annotation


# static fields
.field public static final BOUNDARY:Ljava/lang/String; = "00content0boundary00"

.field public static final CHARSET_UTF8:Ljava/lang/String; = "UTF-8"

.field private static CONNECTION_FACTORY:Lcom/sec/internal/ims/util/HttpRequest$ConnectionFactory; = null

.field private static final CONTENT_TYPE_MULTIPART:Ljava/lang/String; = "multipart/form-data; boundary=00content0boundary00"

.field private static final CRLF:Ljava/lang/String; = "\r\n"

.field public static final ENCODING_GZIP:Ljava/lang/String; = "gzip"

.field public static final HEADER_ACCEPT_ENCODING:Ljava/lang/String; = "Accept-Encoding"

.field public static final HEADER_AUTHORIZATION:Ljava/lang/String; = "Authorization"

.field public static final HEADER_CONTENT_ENCODING:Ljava/lang/String; = "Content-Encoding"

.field public static final HEADER_CONTENT_LENGTH:Ljava/lang/String; = "Content-Length"

.field public static final HEADER_CONTENT_RANGE:Ljava/lang/String; = "Content-Range"

.field public static final HEADER_CONTENT_TYPE:Ljava/lang/String; = "Content-Type"

.field public static final HEADER_RANGE:Ljava/lang/String; = "Range"

.field public static final HEADER_USER_AGENT:Ljava/lang/String; = "User-Agent"

.field public static final HEADER_WWW_AUTHENTICATE:Ljava/lang/String; = "WWW-Authenticate"

.field public static final METHOD_GET:Ljava/lang/String; = "GET"

.field public static final METHOD_POST:Ljava/lang/String; = "POST"

.field public static final METHOD_PUT:Ljava/lang/String; = "PUT"

.field public static final PARAM_CHARSET:Ljava/lang/String; = "charset"

.field private static TRUSTED_FACTORY:Ljavax/net/ssl/SSLSocketFactory;

.field private static TRUSTED_VERIFIER:Ljavax/net/ssl/HostnameVerifier;


# instance fields
.field private bufferSize:I

.field private connection:Ljava/net/HttpURLConnection;

.field private httpProxyHost:Ljava/lang/String;

.field private httpProxyPort:I

.field private ignoreCloseExceptions:Z

.field private multipart:Z

.field private network:Landroid/net/Network;

.field private output:Lcom/sec/internal/ims/util/HttpRequest$RequestOutputStream;

.field private progress:Lcom/sec/internal/ims/util/HttpRequest$UploadProgress;

.field private final requestMethod:Ljava/lang/String;

.field private totalSize:J

.field private totalWritten:J

.field private uncompress:Z

.field private final url:Ljava/net/URL;


# direct methods
.method private static synthetic $closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    .locals 1
    .param p0, "x0"    # Ljava/lang/Throwable;
    .param p1, "x1"    # Ljava/lang/AutoCloseable;

    .line 1381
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
    .locals 1

    .line 249
    const/4 v0, 0x0

    sput-object v0, Lcom/sec/internal/ims/util/HttpRequest;->TRUSTED_FACTORY:Ljavax/net/ssl/SSLSocketFactory;

    .line 251
    sput-object v0, Lcom/sec/internal/ims/util/HttpRequest;->TRUSTED_VERIFIER:Ljavax/net/ssl/HostnameVerifier;

    .line 354
    sget-object v0, Lcom/sec/internal/ims/util/HttpRequest$ConnectionFactory;->DEFAULT:Lcom/sec/internal/ims/util/HttpRequest$ConnectionFactory;

    sput-object v0, Lcom/sec/internal/ims/util/HttpRequest;->CONNECTION_FACTORY:Lcom/sec/internal/ims/util/HttpRequest$ConnectionFactory;

    return-void
.end method

.method public constructor <init>(Ljava/lang/CharSequence;Ljava/lang/String;)V
    .locals 2
    .param p1, "url"    # Ljava/lang/CharSequence;
    .param p2, "method"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 708
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 671
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/util/HttpRequest;->connection:Ljava/net/HttpURLConnection;

    .line 683
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/util/HttpRequest;->ignoreCloseExceptions:Z

    .line 685
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/util/HttpRequest;->uncompress:Z

    .line 687
    const/16 v0, 0x2000

    iput v0, p0, Lcom/sec/internal/ims/util/HttpRequest;->bufferSize:I

    .line 689
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/sec/internal/ims/util/HttpRequest;->totalSize:J

    .line 691
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/sec/internal/ims/util/HttpRequest;->totalWritten:J

    .line 699
    sget-object v0, Lcom/sec/internal/ims/util/HttpRequest$UploadProgress;->DEFAULT:Lcom/sec/internal/ims/util/HttpRequest$UploadProgress;

    iput-object v0, p0, Lcom/sec/internal/ims/util/HttpRequest;->progress:Lcom/sec/internal/ims/util/HttpRequest$UploadProgress;

    .line 710
    :try_start_0
    new-instance v0, Ljava/net/URL;

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/sec/internal/ims/util/HttpRequest;->url:Ljava/net/URL;
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_0

    .line 713
    nop

    .line 714
    iput-object p2, p0, Lcom/sec/internal/ims/util/HttpRequest;->requestMethod:Ljava/lang/String;

    .line 715
    return-void

    .line 711
    :catch_0
    move-exception v0

    .line 712
    .local v0, "e":Ljava/net/MalformedURLException;
    new-instance v1, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;

    invoke-direct {v1, v0}, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;-><init>(Ljava/io/IOException;)V

    throw v1
.end method

.method public constructor <init>(Ljava/net/URL;Ljava/lang/String;)V
    .locals 2
    .param p1, "url"    # Ljava/net/URL;
    .param p2, "method"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 724
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 671
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/util/HttpRequest;->connection:Ljava/net/HttpURLConnection;

    .line 683
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/util/HttpRequest;->ignoreCloseExceptions:Z

    .line 685
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/util/HttpRequest;->uncompress:Z

    .line 687
    const/16 v0, 0x2000

    iput v0, p0, Lcom/sec/internal/ims/util/HttpRequest;->bufferSize:I

    .line 689
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/sec/internal/ims/util/HttpRequest;->totalSize:J

    .line 691
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/sec/internal/ims/util/HttpRequest;->totalWritten:J

    .line 699
    sget-object v0, Lcom/sec/internal/ims/util/HttpRequest$UploadProgress;->DEFAULT:Lcom/sec/internal/ims/util/HttpRequest$UploadProgress;

    iput-object v0, p0, Lcom/sec/internal/ims/util/HttpRequest;->progress:Lcom/sec/internal/ims/util/HttpRequest$UploadProgress;

    .line 725
    iput-object p1, p0, Lcom/sec/internal/ims/util/HttpRequest;->url:Ljava/net/URL;

    .line 726
    iput-object p2, p0, Lcom/sec/internal/ims/util/HttpRequest;->requestMethod:Ljava/lang/String;

    .line 727
    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Ljava/lang/String;

    .line 73
    invoke-static {p0}, Lcom/sec/internal/ims/util/HttpRequest;->getValidCharset(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/util/HttpRequest;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/util/HttpRequest;

    .line 73
    iget v0, p0, Lcom/sec/internal/ims/util/HttpRequest;->bufferSize:I

    return v0
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/util/HttpRequest;)J
    .locals 2
    .param p0, "x0"    # Lcom/sec/internal/ims/util/HttpRequest;

    .line 73
    iget-wide v0, p0, Lcom/sec/internal/ims/util/HttpRequest;->totalWritten:J

    return-wide v0
.end method

.method static synthetic access$214(Lcom/sec/internal/ims/util/HttpRequest;J)J
    .locals 2
    .param p0, "x0"    # Lcom/sec/internal/ims/util/HttpRequest;
    .param p1, "x1"    # J

    .line 73
    iget-wide v0, p0, Lcom/sec/internal/ims/util/HttpRequest;->totalWritten:J

    add-long/2addr v0, p1

    iput-wide v0, p0, Lcom/sec/internal/ims/util/HttpRequest;->totalWritten:J

    return-wide v0
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/util/HttpRequest;)J
    .locals 2
    .param p0, "x0"    # Lcom/sec/internal/ims/util/HttpRequest;

    .line 73
    iget-wide v0, p0, Lcom/sec/internal/ims/util/HttpRequest;->totalSize:J

    return-wide v0
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/util/HttpRequest;)Lcom/sec/internal/ims/util/HttpRequest$UploadProgress;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/util/HttpRequest;

    .line 73
    iget-object v0, p0, Lcom/sec/internal/ims/util/HttpRequest;->progress:Lcom/sec/internal/ims/util/HttpRequest$UploadProgress;

    return-object v0
.end method

.method private createConnection()Ljava/net/HttpURLConnection;
    .locals 4

    .line 736
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/util/HttpRequest;->httpProxyHost:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 737
    sget-object v0, Lcom/sec/internal/ims/util/HttpRequest;->CONNECTION_FACTORY:Lcom/sec/internal/ims/util/HttpRequest$ConnectionFactory;

    iget-object v1, p0, Lcom/sec/internal/ims/util/HttpRequest;->url:Ljava/net/URL;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/HttpRequest;->createProxy()Ljava/net/Proxy;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/util/HttpRequest;->network:Landroid/net/Network;

    invoke-interface {v0, v1, v2, v3}, Lcom/sec/internal/ims/util/HttpRequest$ConnectionFactory;->create(Ljava/net/URL;Ljava/net/Proxy;Landroid/net/Network;)Ljava/net/HttpURLConnection;

    move-result-object v0

    .local v0, "connection":Ljava/net/HttpURLConnection;
    goto :goto_0

    .line 739
    .end local v0    # "connection":Ljava/net/HttpURLConnection;
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/util/HttpRequest;->CONNECTION_FACTORY:Lcom/sec/internal/ims/util/HttpRequest$ConnectionFactory;

    iget-object v1, p0, Lcom/sec/internal/ims/util/HttpRequest;->url:Ljava/net/URL;

    iget-object v2, p0, Lcom/sec/internal/ims/util/HttpRequest;->network:Landroid/net/Network;

    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/util/HttpRequest$ConnectionFactory;->create(Ljava/net/URL;Landroid/net/Network;)Ljava/net/HttpURLConnection;

    move-result-object v0

    .line 741
    .restart local v0    # "connection":Ljava/net/HttpURLConnection;
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/util/HttpRequest;->requestMethod:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 742
    return-object v0

    .line 743
    .end local v0    # "connection":Ljava/net/HttpURLConnection;
    :catch_0
    move-exception v0

    .line 744
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;

    invoke-direct {v1, v0}, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;-><init>(Ljava/io/IOException;)V

    throw v1
.end method

.method private createProxy()Ljava/net/Proxy;
    .locals 5

    .line 730
    new-instance v0, Ljava/net/Proxy;

    sget-object v1, Ljava/net/Proxy$Type;->HTTP:Ljava/net/Proxy$Type;

    new-instance v2, Ljava/net/InetSocketAddress;

    iget-object v3, p0, Lcom/sec/internal/ims/util/HttpRequest;->httpProxyHost:Ljava/lang/String;

    iget v4, p0, Lcom/sec/internal/ims/util/HttpRequest;->httpProxyPort:I

    invoke-direct {v2, v3, v4}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    invoke-direct {v0, v1, v2}, Ljava/net/Proxy;-><init>(Ljava/net/Proxy$Type;Ljava/net/SocketAddress;)V

    return-object v0
.end method

.method public static get(Ljava/lang/CharSequence;)Lcom/sec/internal/ims/util/HttpRequest;
    .locals 2
    .param p0, "url"    # Ljava/lang/CharSequence;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 639
    new-instance v0, Lcom/sec/internal/ims/util/HttpRequest;

    const-string v1, "GET"

    invoke-direct {v0, p0, v1}, Lcom/sec/internal/ims/util/HttpRequest;-><init>(Ljava/lang/CharSequence;Ljava/lang/String;)V

    return-object v0
.end method

.method private static getTrustedFactory()Ljavax/net/ssl/SSLSocketFactory;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 264
    const-class v0, Lcom/sec/internal/ims/util/HttpRequest;

    monitor-enter v0

    .line 265
    :try_start_0
    sget-object v1, Lcom/sec/internal/ims/util/HttpRequest;->TRUSTED_FACTORY:Ljavax/net/ssl/SSLSocketFactory;

    if-nez v1, :cond_0

    .line 266
    const/4 v1, 0x1

    new-array v1, v1, [Ljavax/net/ssl/TrustManager;

    const/4 v2, 0x0

    new-instance v3, Lcom/sec/internal/ims/util/HttpRequest$1;

    invoke-direct {v3}, Lcom/sec/internal/ims/util/HttpRequest$1;-><init>()V

    aput-object v3, v1, v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 287
    .local v1, "trustAllCerts":[Ljavax/net/ssl/TrustManager;
    :try_start_1
    const-string v2, "TLS"

    invoke-static {v2}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object v2

    .line 288
    .local v2, "context":Ljavax/net/ssl/SSLContext;
    const/4 v3, 0x0

    new-instance v4, Ljava/security/SecureRandom;

    invoke-direct {v4}, Ljava/security/SecureRandom;-><init>()V

    invoke-virtual {v2, v3, v1, v4}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    .line 289
    invoke-virtual {v2}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v3

    sput-object v3, Lcom/sec/internal/ims/util/HttpRequest;->TRUSTED_FACTORY:Ljavax/net/ssl/SSLSocketFactory;
    :try_end_1
    .catch Ljava/security/GeneralSecurityException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 295
    .end local v2    # "context":Ljavax/net/ssl/SSLContext;
    goto :goto_0

    .line 290
    :catch_0
    move-exception v2

    .line 291
    .local v2, "e":Ljava/security/GeneralSecurityException;
    :try_start_2
    new-instance v3, Ljava/io/IOException;

    const-string v4, "Security exception configuring SSL context"

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 293
    .local v3, "ioException":Ljava/io/IOException;
    invoke-virtual {v3, v2}, Ljava/io/IOException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 294
    new-instance v4, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;

    invoke-direct {v4, v3}, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;-><init>(Ljava/io/IOException;)V

    throw v4

    .line 298
    .end local v1    # "trustAllCerts":[Ljavax/net/ssl/TrustManager;
    .end local v2    # "e":Ljava/security/GeneralSecurityException;
    .end local v3    # "ioException":Ljava/io/IOException;
    :cond_0
    :goto_0
    sget-object v1, Lcom/sec/internal/ims/util/HttpRequest;->TRUSTED_FACTORY:Ljavax/net/ssl/SSLSocketFactory;

    monitor-exit v0

    return-object v1

    .line 299
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method private static getTrustedVerifier()Ljavax/net/ssl/HostnameVerifier;
    .locals 2

    .line 303
    const-class v0, Lcom/sec/internal/ims/util/HttpRequest;

    monitor-enter v0

    .line 304
    :try_start_0
    sget-object v1, Lcom/sec/internal/ims/util/HttpRequest;->TRUSTED_VERIFIER:Ljavax/net/ssl/HostnameVerifier;

    if-nez v1, :cond_0

    .line 305
    new-instance v1, Lcom/sec/internal/ims/util/HttpRequest$2;

    invoke-direct {v1}, Lcom/sec/internal/ims/util/HttpRequest$2;-><init>()V

    sput-object v1, Lcom/sec/internal/ims/util/HttpRequest;->TRUSTED_VERIFIER:Ljavax/net/ssl/HostnameVerifier;

    .line 313
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/util/HttpRequest;->TRUSTED_VERIFIER:Ljavax/net/ssl/HostnameVerifier;

    monitor-exit v0

    return-object v1

    .line 314
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private static getValidCharset(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p0, "charset"    # Ljava/lang/String;

    .line 254
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    .line 255
    return-object p0

    .line 257
    :cond_0
    const-string v0, "UTF-8"

    return-object v0
.end method

.method private incrementTotalSize(J)Lcom/sec/internal/ims/util/HttpRequest;
    .locals 4
    .param p1, "size"    # J

    .line 1249
    iget-wide v0, p0, Lcom/sec/internal/ims/util/HttpRequest;->totalSize:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    .line 1250
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/sec/internal/ims/util/HttpRequest;->totalSize:J

    .line 1252
    :cond_0
    iget-wide v0, p0, Lcom/sec/internal/ims/util/HttpRequest;->totalSize:J

    add-long/2addr v0, p1

    iput-wide v0, p0, Lcom/sec/internal/ims/util/HttpRequest;->totalSize:J

    .line 1253
    return-object p0
.end method

.method public static post(Ljava/lang/CharSequence;)Lcom/sec/internal/ims/util/HttpRequest;
    .locals 2
    .param p0, "url"    # Ljava/lang/CharSequence;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 649
    new-instance v0, Lcom/sec/internal/ims/util/HttpRequest;

    const-string v1, "POST"

    invoke-direct {v0, p0, v1}, Lcom/sec/internal/ims/util/HttpRequest;-><init>(Ljava/lang/CharSequence;Ljava/lang/String;)V

    return-object v0
.end method

.method public static put(Ljava/lang/CharSequence;)Lcom/sec/internal/ims/util/HttpRequest;
    .locals 2
    .param p0, "url"    # Ljava/lang/CharSequence;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 659
    new-instance v0, Lcom/sec/internal/ims/util/HttpRequest;

    const-string v1, "PUT"

    invoke-direct {v0, p0, v1}, Lcom/sec/internal/ims/util/HttpRequest;-><init>(Ljava/lang/CharSequence;Ljava/lang/String;)V

    return-object v0
.end method

.method public static put(Ljava/net/URL;)Lcom/sec/internal/ims/util/HttpRequest;
    .locals 2
    .param p0, "url"    # Ljava/net/URL;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 668
    new-instance v0, Lcom/sec/internal/ims/util/HttpRequest;

    const-string v1, "PUT"

    invoke-direct {v0, p0, v1}, Lcom/sec/internal/ims/util/HttpRequest;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public acceptEncoding(Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;
    .locals 1
    .param p1, "acceptEncoding"    # Ljava/lang/String;

    .line 1095
    const-string v0, "Accept-Encoding"

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/util/HttpRequest;->header(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v0

    return-object v0
.end method

.method public authorization(Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;
    .locals 1
    .param p1, "authorization"    # Ljava/lang/String;

    .line 1113
    const-string v0, "Authorization"

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/util/HttpRequest;->header(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v0

    return-object v0
.end method

.method public body()Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 876
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/HttpRequest;->charset()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/util/HttpRequest;->body(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public body(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "charset"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 861
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/HttpRequest;->byteStream()Ljava/io/ByteArrayOutputStream;

    move-result-object v0

    .line 863
    .local v0, "output":Ljava/io/ByteArrayOutputStream;
    :try_start_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/HttpRequest;->buffer()Ljava/io/BufferedInputStream;

    move-result-object v1

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/util/HttpRequest;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)Lcom/sec/internal/ims/util/HttpRequest;

    .line 864
    invoke-static {p1}, Lcom/sec/internal/ims/util/HttpRequest;->getValidCharset(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    .line 865
    :catch_0
    move-exception v1

    .line 866
    .local v1, "e":Ljava/io/IOException;
    new-instance v2, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;

    invoke-direct {v2, v1}, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;-><init>(Ljava/io/IOException;)V

    throw v2
.end method

.method public buffer()Ljava/io/BufferedInputStream;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 886
    new-instance v0, Ljava/io/BufferedInputStream;

    invoke-virtual {p0}, Lcom/sec/internal/ims/util/HttpRequest;->stream()Ljava/io/InputStream;

    move-result-object v1

    iget v2, p0, Lcom/sec/internal/ims/util/HttpRequest;->bufferSize:I

    invoke-direct {v0, v1, v2}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    return-object v0
.end method

.method public bufferSize(I)Lcom/sec/internal/ims/util/HttpRequest;
    .locals 2
    .param p1, "size"    # I

    .line 832
    const/4 v0, 0x1

    if-lt p1, v0, :cond_0

    .line 835
    iput p1, p0, Lcom/sec/internal/ims/util/HttpRequest;->bufferSize:I

    .line 836
    return-object p0

    .line 833
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Size must be greater than zero"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected byteStream()Ljava/io/ByteArrayOutputStream;
    .locals 2

    .line 845
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/HttpRequest;->contentLength()I

    move-result v0

    .line 846
    .local v0, "size":I
    if-lez v0, :cond_0

    .line 847
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1, v0}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    return-object v1

    .line 849
    :cond_0
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    return-object v1
.end method

.method public charset()Ljava/lang/String;
    .locals 2

    .line 1067
    const-string v0, "Content-Type"

    const-string v1, "charset"

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/util/HttpRequest;->parameter(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public chunk(I)Lcom/sec/internal/ims/util/HttpRequest;
    .locals 1
    .param p1, "size"    # I

    .line 818
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/HttpRequest;->getConnection()Ljava/net/HttpURLConnection;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/net/HttpURLConnection;->setChunkedStreamingMode(I)V

    .line 819
    return-object p0
.end method

.method protected closeOutput()Lcom/sec/internal/ims/util/HttpRequest;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1262
    iget-object v0, p0, Lcom/sec/internal/ims/util/HttpRequest;->output:Lcom/sec/internal/ims/util/HttpRequest$RequestOutputStream;

    if-nez v0, :cond_0

    .line 1263
    return-object p0

    .line 1265
    :cond_0
    iget-boolean v1, p0, Lcom/sec/internal/ims/util/HttpRequest;->multipart:Z

    if-eqz v1, :cond_1

    .line 1266
    const-string v1, "\r\n--00content0boundary00--\r\n"

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/HttpRequest$RequestOutputStream;->write(Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest$RequestOutputStream;

    .line 1268
    :cond_1
    iget-boolean v0, p0, Lcom/sec/internal/ims/util/HttpRequest;->ignoreCloseExceptions:Z

    if-eqz v0, :cond_2

    .line 1270
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/util/HttpRequest;->output:Lcom/sec/internal/ims/util/HttpRequest$RequestOutputStream;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/HttpRequest$RequestOutputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 1271
    :catch_0
    move-exception v0

    .line 1273
    :goto_0
    goto :goto_1

    .line 1275
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/util/HttpRequest;->output:Lcom/sec/internal/ims/util/HttpRequest$RequestOutputStream;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/HttpRequest$RequestOutputStream;->close()V

    .line 1277
    :goto_1
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/util/HttpRequest;->output:Lcom/sec/internal/ims/util/HttpRequest$RequestOutputStream;

    .line 1278
    return-object p0
.end method

.method protected closeOutputQuietly()Lcom/sec/internal/ims/util/HttpRequest;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 1289
    :try_start_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/HttpRequest;->closeOutput()Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 1290
    :catch_0
    move-exception v0

    .line 1291
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;

    invoke-direct {v1, v0}, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;-><init>(Ljava/io/IOException;)V

    throw v1
.end method

.method public code()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 772
    :try_start_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/HttpRequest;->closeOutput()Lcom/sec/internal/ims/util/HttpRequest;

    .line 773
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/HttpRequest;->getConnection()Ljava/net/HttpURLConnection;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 774
    :catch_0
    move-exception v0

    .line 775
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;

    invoke-direct {v1, v0}, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;-><init>(Ljava/io/IOException;)V

    throw v1
.end method

.method public connectTimeout(I)Lcom/sec/internal/ims/util/HttpRequest;
    .locals 1
    .param p1, "timeout"    # I

    .line 958
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/HttpRequest;->getConnection()Ljava/net/HttpURLConnection;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 959
    return-object p0
.end method

.method public contentEncoding()Ljava/lang/String;
    .locals 1

    .line 1104
    const-string v0, "Content-Encoding"

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/util/HttpRequest;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public contentLength()I
    .locals 1

    .line 1145
    const-string v0, "Content-Length"

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/util/HttpRequest;->intHeader(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public contentLength(I)Lcom/sec/internal/ims/util/HttpRequest;
    .locals 1
    .param p1, "contentLength"    # I

    .line 1163
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/HttpRequest;->getConnection()Ljava/net/HttpURLConnection;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    .line 1164
    return-object p0
.end method

.method public contentLength(Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;
    .locals 1
    .param p1, "contentLength"    # Ljava/lang/String;

    .line 1154
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/util/HttpRequest;->contentLength(I)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v0

    return-object v0
.end method

.method public contentRange(JJJ)Lcom/sec/internal/ims/util/HttpRequest;
    .locals 3
    .param p1, "first"    # J
    .param p3, "last"    # J
    .param p5, "size"    # J

    .line 1199
    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_0

    cmp-long v0, p3, v0

    if-ltz v0, :cond_0

    cmp-long v0, p1, p3

    if-gtz v0, :cond_0

    .line 1203
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x1

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x2

    invoke-static {p5, p6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    aput-object v2, v0, v1

    const-string v1, "bytes %s-%s/%s"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Content-Range"

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/util/HttpRequest;->header(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v0

    return-object v0

    .line 1200
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid argument: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public contentType(Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;
    .locals 1
    .param p1, "contentType"    # Ljava/lang/String;

    .line 1122
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/sec/internal/ims/util/HttpRequest;->contentType(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v0

    return-object v0
.end method

.method public contentType(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;
    .locals 4
    .param p1, "contentType"    # Ljava/lang/String;
    .param p2, "charset"    # Ljava/lang/String;

    .line 1131
    const-string v0, "Content-Type"

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    .line 1132
    const-string v1, "; charset="

    .line 1133
    .local v1, "separator":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "; charset="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v2}, Lcom/sec/internal/ims/util/HttpRequest;->header(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v0

    return-object v0

    .line 1135
    .end local v1    # "separator":Ljava/lang/String;
    :cond_0
    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/util/HttpRequest;->header(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v0

    return-object v0
.end method

.method protected copy(Ljava/io/InputStream;Ljava/io/OutputStream;)Lcom/sec/internal/ims/util/HttpRequest;
    .locals 8
    .param p1, "input"    # Ljava/io/InputStream;
    .param p2, "output"    # Ljava/io/OutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1213
    new-instance v7, Lcom/sec/internal/ims/util/HttpRequest$3;

    iget-boolean v3, p0, Lcom/sec/internal/ims/util/HttpRequest;->ignoreCloseExceptions:Z

    const/4 v4, 0x0

    move-object v0, v7

    move-object v1, p0

    move-object v2, p1

    move-object v5, p1

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/sec/internal/ims/util/HttpRequest$3;-><init>(Lcom/sec/internal/ims/util/HttpRequest;Ljava/io/Closeable;ZLjava/io/FileOutputStream;Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 1230
    invoke-virtual {v7}, Lcom/sec/internal/ims/util/HttpRequest$3;->call()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/util/HttpRequest;

    .line 1213
    return-object v0
.end method

.method public disconnect()Lcom/sec/internal/ims/util/HttpRequest;
    .locals 1

    .line 808
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/HttpRequest;->getConnection()Ljava/net/HttpURLConnection;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 809
    return-object p0
.end method

.method public getConnection()Ljava/net/HttpURLConnection;
    .locals 1

    .line 759
    iget-object v0, p0, Lcom/sec/internal/ims/util/HttpRequest;->connection:Ljava/net/HttpURLConnection;

    if-nez v0, :cond_0

    .line 760
    invoke-direct {p0}, Lcom/sec/internal/ims/util/HttpRequest;->createConnection()Ljava/net/HttpURLConnection;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/util/HttpRequest;->connection:Ljava/net/HttpURLConnection;

    .line 762
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/util/HttpRequest;->connection:Ljava/net/HttpURLConnection;

    return-object v0
.end method

.method protected getParam(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 10
    .param p1, "value"    # Ljava/lang/String;
    .param p2, "paramName"    # Ljava/lang/String;

    .line 1020
    const/4 v0, 0x0

    if-eqz p1, :cond_8

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_2

    .line 1024
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    .line 1025
    .local v1, "length":I
    const/16 v2, 0x3b

    invoke-virtual {p1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    const/4 v4, 0x1

    add-int/2addr v3, v4

    .line 1026
    .local v3, "start":I
    if-eqz v3, :cond_7

    if-ne v3, v1, :cond_1

    goto :goto_1

    .line 1030
    :cond_1
    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->indexOf(II)I

    move-result v5

    .line 1031
    .local v5, "end":I
    const/4 v6, -0x1

    if-ne v5, v6, :cond_2

    .line 1032
    move v5, v1

    .line 1035
    :cond_2
    :goto_0
    if-ge v3, v5, :cond_6

    .line 1036
    const/16 v7, 0x3d

    invoke-virtual {p1, v7, v3}, Ljava/lang/String;->indexOf(II)I

    move-result v7

    .line 1037
    .local v7, "nameEnd":I
    if-eq v7, v6, :cond_4

    if-ge v7, v5, :cond_4

    .line 1038
    invoke-virtual {p1, v3, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4

    .line 1039
    add-int/lit8 v8, v7, 0x1

    invoke-virtual {p1, v8, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 1040
    .local v8, "paramValue":Ljava/lang/String;
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    .line 1041
    .local v9, "valueLength":I
    if-eqz v9, :cond_4

    .line 1042
    const/4 v0, 0x2

    if-le v9, v0, :cond_3

    const/4 v0, 0x0

    invoke-virtual {v8, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x22

    if-ne v2, v0, :cond_3

    add-int/lit8 v0, v9, -0x1

    .line 1043
    invoke-virtual {v8, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v2, v0, :cond_3

    .line 1044
    add-int/lit8 v0, v9, -0x1

    invoke-virtual {v8, v4, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1046
    :cond_3
    return-object v8

    .line 1051
    .end local v8    # "paramValue":Ljava/lang/String;
    .end local v9    # "valueLength":I
    :cond_4
    add-int/lit8 v3, v5, 0x1

    .line 1052
    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->indexOf(II)I

    move-result v5

    .line 1053
    if-ne v5, v6, :cond_5

    .line 1054
    move v5, v1

    .line 1056
    .end local v7    # "nameEnd":I
    :cond_5
    goto :goto_0

    .line 1058
    :cond_6
    return-object v0

    .line 1027
    .end local v5    # "end":I
    :cond_7
    :goto_1
    return-object v0

    .line 1021
    .end local v1    # "length":I
    .end local v3    # "start":I
    :cond_8
    :goto_2
    return-object v0
.end method

.method public getPartHeaderLength(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)J
    .locals 5
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "filename"    # Ljava/lang/String;
    .param p3, "contentType"    # Ljava/lang/String;
    .param p4, "firstPart"    # Z

    .line 1516
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1517
    .local v0, "header":Ljava/lang/StringBuilder;
    if-eqz p4, :cond_0

    .line 1518
    const-string v1, "--00content0boundary00\r\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 1520
    :cond_0
    const-string v1, "\r\n--00content0boundary00\r\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1523
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1524
    .local v1, "partBuffer":Ljava/lang/StringBuilder;
    const-string v2, "form-data; name=\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1525
    if-eqz p2, :cond_1

    .line 1526
    const-string v2, "\"; filename=\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1527
    :cond_1
    const/16 v2, 0x22

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1529
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Content-Disposition: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\r\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1531
    if-eqz p3, :cond_2

    .line 1532
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Content-Type: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1534
    :cond_2
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1535
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "The length of header: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "HttpRequest"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1536
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    int-to-long v2, v2

    return-wide v2
.end method

.method public header(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;
    .locals 1
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .line 968
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/HttpRequest;->getConnection()Ljava/net/HttpURLConnection;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 969
    return-object p0
.end method

.method public header(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 978
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/HttpRequest;->closeOutputQuietly()Lcom/sec/internal/ims/util/HttpRequest;

    .line 979
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/HttpRequest;->getConnection()Ljava/net/HttpURLConnection;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public intHeader(Ljava/lang/String;)I
    .locals 1
    .param p1, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 990
    const/4 v0, -0x1

    invoke-virtual {p0, p1, v0}, Lcom/sec/internal/ims/util/HttpRequest;->intHeader(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public intHeader(Ljava/lang/String;I)I
    .locals 1
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "defaultValue"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 1001
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/HttpRequest;->closeOutputQuietly()Lcom/sec/internal/ims/util/HttpRequest;

    .line 1002
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/HttpRequest;->getConnection()Ljava/net/HttpURLConnection;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/net/HttpURLConnection;->getHeaderFieldInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public message()Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 795
    :try_start_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/HttpRequest;->closeOutput()Lcom/sec/internal/ims/util/HttpRequest;

    .line 796
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/HttpRequest;->getConnection()Ljava/net/HttpURLConnection;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseMessage()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 797
    :catch_0
    move-exception v0

    .line 798
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;

    invoke-direct {v1, v0}, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;-><init>(Ljava/io/IOException;)V

    throw v1
.end method

.method public method()Ljava/lang/String;
    .locals 1

    .line 1501
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/HttpRequest;->getConnection()Ljava/net/HttpURLConnection;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getRequestMethod()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public ok()Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 785
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/HttpRequest;->code()I

    move-result v0

    const/16 v1, 0xc8

    if-ne v1, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected openOutput()Lcom/sec/internal/ims/util/HttpRequest;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1301
    iget-object v0, p0, Lcom/sec/internal/ims/util/HttpRequest;->output:Lcom/sec/internal/ims/util/HttpRequest$RequestOutputStream;

    if-eqz v0, :cond_0

    .line 1302
    return-object p0

    .line 1304
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/HttpRequest;->getConnection()Ljava/net/HttpURLConnection;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 1305
    nop

    .line 1306
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/HttpRequest;->getConnection()Ljava/net/HttpURLConnection;

    move-result-object v0

    const-string v1, "Content-Type"

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->getRequestProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1305
    const-string v1, "charset"

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/util/HttpRequest;->getParam(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1307
    .local v0, "charset":Ljava/lang/String;
    new-instance v1, Lcom/sec/internal/ims/util/HttpRequest$RequestOutputStream;

    invoke-virtual {p0}, Lcom/sec/internal/ims/util/HttpRequest;->getConnection()Ljava/net/HttpURLConnection;

    move-result-object v2

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2

    iget v3, p0, Lcom/sec/internal/ims/util/HttpRequest;->bufferSize:I

    invoke-direct {v1, v2, v0, v3}, Lcom/sec/internal/ims/util/HttpRequest$RequestOutputStream;-><init>(Ljava/io/OutputStream;Ljava/lang/String;I)V

    iput-object v1, p0, Lcom/sec/internal/ims/util/HttpRequest;->output:Lcom/sec/internal/ims/util/HttpRequest$RequestOutputStream;

    .line 1309
    return-object p0
.end method

.method public parameter(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "headerName"    # Ljava/lang/String;
    .param p2, "paramName"    # Ljava/lang/String;

    .line 1011
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/util/HttpRequest;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p2}, Lcom/sec/internal/ims/util/HttpRequest;->getParam(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public part(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Lcom/sec/internal/ims/util/HttpRequest;
    .locals 4
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "filename"    # Ljava/lang/String;
    .param p3, "contentType"    # Ljava/lang/String;
    .param p4, "part"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 1375
    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p4}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1376
    .local v0, "fileStream":Ljava/io/InputStream;
    :try_start_1
    new-instance v1, Ljava/io/BufferedInputStream;

    invoke-direct {v1, v0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 1375
    .local v1, "stream":Ljava/io/InputStream;
    nop

    .line 1378
    :try_start_2
    invoke-virtual {p4}, Ljava/io/File;->length()J

    move-result-wide v2

    invoke-direct {p0, v2, v3}, Lcom/sec/internal/ims/util/HttpRequest;->incrementTotalSize(J)Lcom/sec/internal/ims/util/HttpRequest;

    .line 1379
    invoke-virtual {p0, p1, p2, p3, v1}, Lcom/sec/internal/ims/util/HttpRequest;->part(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)Lcom/sec/internal/ims/util/HttpRequest;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1381
    const/4 v2, 0x0

    :try_start_3
    invoke-static {v2, v1}, Lcom/sec/internal/ims/util/HttpRequest;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .end local v1    # "stream":Ljava/io/InputStream;
    :try_start_4
    invoke-static {v2, v0}, Lcom/sec/internal/ims/util/HttpRequest;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    .line 1383
    .end local v0    # "fileStream":Ljava/io/InputStream;
    nop

    .line 1384
    return-object p0

    .line 1375
    .restart local v0    # "fileStream":Ljava/io/InputStream;
    .restart local v1    # "stream":Ljava/io/InputStream;
    :catchall_0
    move-exception v2

    .end local v0    # "fileStream":Ljava/io/InputStream;
    .end local v1    # "stream":Ljava/io/InputStream;
    .end local p0    # "this":Lcom/sec/internal/ims/util/HttpRequest;
    .end local p1    # "name":Ljava/lang/String;
    .end local p2    # "filename":Ljava/lang/String;
    .end local p3    # "contentType":Ljava/lang/String;
    .end local p4    # "part":Ljava/io/File;
    :try_start_5
    throw v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 1381
    .restart local v0    # "fileStream":Ljava/io/InputStream;
    .restart local v1    # "stream":Ljava/io/InputStream;
    .restart local p0    # "this":Lcom/sec/internal/ims/util/HttpRequest;
    .restart local p1    # "name":Ljava/lang/String;
    .restart local p2    # "filename":Ljava/lang/String;
    .restart local p3    # "contentType":Ljava/lang/String;
    .restart local p4    # "part":Ljava/io/File;
    :catchall_1
    move-exception v3

    :try_start_6
    invoke-static {v2, v1}, Lcom/sec/internal/ims/util/HttpRequest;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v0    # "fileStream":Ljava/io/InputStream;
    .end local p0    # "this":Lcom/sec/internal/ims/util/HttpRequest;
    .end local p1    # "name":Ljava/lang/String;
    .end local p2    # "filename":Ljava/lang/String;
    .end local p3    # "contentType":Ljava/lang/String;
    .end local p4    # "part":Ljava/io/File;
    throw v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 1375
    .end local v1    # "stream":Ljava/io/InputStream;
    .restart local v0    # "fileStream":Ljava/io/InputStream;
    .restart local p0    # "this":Lcom/sec/internal/ims/util/HttpRequest;
    .restart local p1    # "name":Ljava/lang/String;
    .restart local p2    # "filename":Ljava/lang/String;
    .restart local p3    # "contentType":Ljava/lang/String;
    .restart local p4    # "part":Ljava/io/File;
    :catchall_2
    move-exception v1

    .end local v0    # "fileStream":Ljava/io/InputStream;
    .end local p0    # "this":Lcom/sec/internal/ims/util/HttpRequest;
    .end local p1    # "name":Ljava/lang/String;
    .end local p2    # "filename":Ljava/lang/String;
    .end local p3    # "contentType":Ljava/lang/String;
    .end local p4    # "part":Ljava/io/File;
    :try_start_7
    throw v1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 1381
    .restart local v0    # "fileStream":Ljava/io/InputStream;
    .restart local p0    # "this":Lcom/sec/internal/ims/util/HttpRequest;
    .restart local p1    # "name":Ljava/lang/String;
    .restart local p2    # "filename":Ljava/lang/String;
    .restart local p3    # "contentType":Ljava/lang/String;
    .restart local p4    # "part":Ljava/io/File;
    :catchall_3
    move-exception v2

    :try_start_8
    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/HttpRequest;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local p0    # "this":Lcom/sec/internal/ims/util/HttpRequest;
    .end local p1    # "name":Ljava/lang/String;
    .end local p2    # "filename":Ljava/lang/String;
    .end local p3    # "contentType":Ljava/lang/String;
    .end local p4    # "part":Ljava/io/File;
    throw v2
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_0

    .end local v0    # "fileStream":Ljava/io/InputStream;
    .restart local p0    # "this":Lcom/sec/internal/ims/util/HttpRequest;
    .restart local p1    # "name":Ljava/lang/String;
    .restart local p2    # "filename":Ljava/lang/String;
    .restart local p3    # "contentType":Ljava/lang/String;
    .restart local p4    # "part":Ljava/io/File;
    :catch_0
    move-exception v0

    .line 1382
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;

    invoke-direct {v1, v0}, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;-><init>(Ljava/io/IOException;)V

    throw v1
.end method

.method public part(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)Lcom/sec/internal/ims/util/HttpRequest;
    .locals 2
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "filename"    # Ljava/lang/String;
    .param p3, "contentType"    # Ljava/lang/String;
    .param p4, "part"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 1397
    :try_start_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/HttpRequest;->startPart()Lcom/sec/internal/ims/util/HttpRequest;

    .line 1398
    invoke-virtual {p0, p1, p2, p3}, Lcom/sec/internal/ims/util/HttpRequest;->writePartHeader(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;

    .line 1399
    iget-object v0, p0, Lcom/sec/internal/ims/util/HttpRequest;->output:Lcom/sec/internal/ims/util/HttpRequest$RequestOutputStream;

    invoke-virtual {p0, p4, v0}, Lcom/sec/internal/ims/util/HttpRequest;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)Lcom/sec/internal/ims/util/HttpRequest;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1402
    nop

    .line 1403
    return-object p0

    .line 1400
    :catch_0
    move-exception v0

    .line 1401
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;

    invoke-direct {v1, v0}, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;-><init>(Ljava/io/IOException;)V

    throw v1
.end method

.method public part(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;
    .locals 2
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "filename"    # Ljava/lang/String;
    .param p3, "contentType"    # Ljava/lang/String;
    .param p4, "part"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 1357
    :try_start_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/HttpRequest;->startPart()Lcom/sec/internal/ims/util/HttpRequest;

    .line 1358
    invoke-virtual {p0, p1, p2, p3}, Lcom/sec/internal/ims/util/HttpRequest;->writePartHeader(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;

    .line 1359
    iget-object v0, p0, Lcom/sec/internal/ims/util/HttpRequest;->output:Lcom/sec/internal/ims/util/HttpRequest$RequestOutputStream;

    invoke-virtual {v0, p4}, Lcom/sec/internal/ims/util/HttpRequest$RequestOutputStream;->write(Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest$RequestOutputStream;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1362
    nop

    .line 1363
    return-object p0

    .line 1360
    :catch_0
    move-exception v0

    .line 1361
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;

    invoke-direct {v1, v0}, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;-><init>(Ljava/io/IOException;)V

    throw v1
.end method

.method public partHeader(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;
    .locals 2
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 1413
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/util/HttpRequest;->send(Ljava/lang/CharSequence;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/HttpRequest;->send(Ljava/lang/CharSequence;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/util/HttpRequest;->send(Ljava/lang/CharSequence;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v0

    const-string v1, "\r\n"

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/HttpRequest;->send(Ljava/lang/CharSequence;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v0

    return-object v0
.end method

.method public progress(Lcom/sec/internal/ims/util/HttpRequest$UploadProgress;)Lcom/sec/internal/ims/util/HttpRequest;
    .locals 2
    .param p1, "callback"    # Lcom/sec/internal/ims/util/HttpRequest$UploadProgress;

    .line 1239
    if-nez p1, :cond_0

    .line 1240
    sget-object v0, Lcom/sec/internal/ims/util/HttpRequest$UploadProgress;->DEFAULT:Lcom/sec/internal/ims/util/HttpRequest$UploadProgress;

    iput-object v0, p0, Lcom/sec/internal/ims/util/HttpRequest;->progress:Lcom/sec/internal/ims/util/HttpRequest$UploadProgress;

    goto :goto_0

    .line 1242
    :cond_0
    iput-object p1, p0, Lcom/sec/internal/ims/util/HttpRequest;->progress:Lcom/sec/internal/ims/util/HttpRequest$UploadProgress;

    .line 1244
    :goto_0
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/sec/internal/ims/util/HttpRequest;->totalWritten:J

    .line 1245
    return-object p0
.end method

.method public range(JJ)Lcom/sec/internal/ims/util/HttpRequest;
    .locals 5
    .param p1, "start"    # J
    .param p3, "end"    # J

    .line 1182
    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_1

    .line 1186
    cmp-long v0, p3, v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const-string v3, "Range"

    if-gez v0, :cond_0

    .line 1187
    new-array v0, v1, [Ljava/lang/Object;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    aput-object v1, v0, v2

    const-string v1, "bytes=%s-"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v3, v0}, Lcom/sec/internal/ims/util/HttpRequest;->header(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v0

    return-object v0

    .line 1189
    :cond_0
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    aput-object v4, v0, v2

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    aput-object v2, v0, v1

    const-string v1, "bytes=%s-%s"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v3, v0}, Lcom/sec/internal/ims/util/HttpRequest;->header(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v0

    return-object v0

    .line 1183
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Cannot have negative start: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public readTimeout(I)Lcom/sec/internal/ims/util/HttpRequest;
    .locals 1
    .param p1, "timeout"    # I

    .line 948
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/HttpRequest;->getConnection()Ljava/net/HttpURLConnection;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 949
    return-object p0
.end method

.method public receive(Ljava/io/OutputStream;)Lcom/sec/internal/ims/util/HttpRequest;
    .locals 2
    .param p1, "output"    # Ljava/io/OutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 936
    :try_start_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/HttpRequest;->buffer()Ljava/io/BufferedInputStream;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/util/HttpRequest;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 937
    :catch_0
    move-exception v0

    .line 938
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;

    invoke-direct {v1, v0}, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;-><init>(Ljava/io/IOException;)V

    throw v1
.end method

.method public send(Ljava/io/InputStream;)Lcom/sec/internal/ims/util/HttpRequest;
    .locals 2
    .param p1, "input"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 1425
    :try_start_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/HttpRequest;->openOutput()Lcom/sec/internal/ims/util/HttpRequest;

    .line 1426
    iget-object v0, p0, Lcom/sec/internal/ims/util/HttpRequest;->output:Lcom/sec/internal/ims/util/HttpRequest$RequestOutputStream;

    invoke-virtual {p0, p1, v0}, Lcom/sec/internal/ims/util/HttpRequest;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)Lcom/sec/internal/ims/util/HttpRequest;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1429
    nop

    .line 1430
    return-object p0

    .line 1427
    :catch_0
    move-exception v0

    .line 1428
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;

    invoke-direct {v1, v0}, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;-><init>(Ljava/io/IOException;)V

    throw v1
.end method

.method public send(Ljava/lang/CharSequence;)Lcom/sec/internal/ims/util/HttpRequest;
    .locals 2
    .param p1, "value"    # Ljava/lang/CharSequence;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 1443
    :try_start_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/HttpRequest;->openOutput()Lcom/sec/internal/ims/util/HttpRequest;

    .line 1444
    iget-object v0, p0, Lcom/sec/internal/ims/util/HttpRequest;->output:Lcom/sec/internal/ims/util/HttpRequest$RequestOutputStream;

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/HttpRequest$RequestOutputStream;->write(Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest$RequestOutputStream;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1447
    nop

    .line 1448
    return-object p0

    .line 1445
    :catch_0
    move-exception v0

    .line 1446
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;

    invoke-direct {v1, v0}, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;-><init>(Ljava/io/IOException;)V

    throw v1
.end method

.method protected startPart()Lcom/sec/internal/ims/util/HttpRequest;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1318
    iget-boolean v0, p0, Lcom/sec/internal/ims/util/HttpRequest;->multipart:Z

    if-nez v0, :cond_0

    .line 1319
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/util/HttpRequest;->multipart:Z

    .line 1320
    const-string v0, "multipart/form-data; boundary=00content0boundary00"

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/util/HttpRequest;->contentType(Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/HttpRequest;->openOutput()Lcom/sec/internal/ims/util/HttpRequest;

    .line 1321
    iget-object v0, p0, Lcom/sec/internal/ims/util/HttpRequest;->output:Lcom/sec/internal/ims/util/HttpRequest$RequestOutputStream;

    const-string v1, "--00content0boundary00\r\n"

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/HttpRequest$RequestOutputStream;->write(Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest$RequestOutputStream;

    goto :goto_0

    .line 1323
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/util/HttpRequest;->output:Lcom/sec/internal/ims/util/HttpRequest$RequestOutputStream;

    const-string v1, "\r\n--00content0boundary00\r\n"

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/HttpRequest$RequestOutputStream;->write(Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest$RequestOutputStream;

    .line 1325
    :goto_0
    return-object p0
.end method

.method public stream()Ljava/io/InputStream;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 896
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/HttpRequest;->code()I

    move-result v0

    const/16 v1, 0x190

    if-ge v0, v1, :cond_0

    .line 898
    :try_start_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/HttpRequest;->getConnection()Ljava/net/HttpURLConnection;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 901
    .local v0, "stream":Ljava/io/InputStream;
    goto :goto_0

    .line 899
    .end local v0    # "stream":Ljava/io/InputStream;
    :catch_0
    move-exception v0

    .line 900
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;

    invoke-direct {v1, v0}, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;-><init>(Ljava/io/IOException;)V

    throw v1

    .line 903
    .end local v0    # "e":Ljava/io/IOException;
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/HttpRequest;->getConnection()Ljava/net/HttpURLConnection;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v0

    .line 904
    .local v0, "stream":Ljava/io/InputStream;
    if-nez v0, :cond_2

    .line 906
    :try_start_1
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/HttpRequest;->getConnection()Ljava/net/HttpURLConnection;

    move-result-object v1

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    move-object v0, v1

    .line 913
    goto :goto_0

    .line 907
    :catch_1
    move-exception v1

    .line 908
    .local v1, "e":Ljava/io/IOException;
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/HttpRequest;->contentLength()I

    move-result v2

    if-gtz v2, :cond_1

    .line 911
    new-instance v2, Ljava/io/ByteArrayInputStream;

    const/4 v3, 0x0

    new-array v3, v3, [B

    invoke-direct {v2, v3}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    move-object v0, v2

    goto :goto_0

    .line 909
    :cond_1
    new-instance v2, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;

    invoke-direct {v2, v1}, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;-><init>(Ljava/io/IOException;)V

    throw v2

    .line 917
    .end local v1    # "e":Ljava/io/IOException;
    :cond_2
    :goto_0
    iget-boolean v1, p0, Lcom/sec/internal/ims/util/HttpRequest;->uncompress:Z

    if-eqz v1, :cond_4

    invoke-virtual {p0}, Lcom/sec/internal/ims/util/HttpRequest;->contentEncoding()Ljava/lang/String;

    move-result-object v1

    const-string v2, "gzip"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    goto :goto_1

    .line 921
    :cond_3
    :try_start_2
    new-instance v1, Ljava/util/zip/GZIPInputStream;

    invoke-direct {v1, v0}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    return-object v1

    .line 922
    :catch_2
    move-exception v1

    .line 923
    .restart local v1    # "e":Ljava/io/IOException;
    new-instance v2, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;

    invoke-direct {v2, v1}, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;-><init>(Ljava/io/IOException;)V

    throw v2

    .line 918
    .end local v1    # "e":Ljava/io/IOException;
    :cond_4
    :goto_1
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 750
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/sec/internal/ims/util/HttpRequest;->method()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/util/HttpRequest;->url()Ljava/net/URL;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public trustAllCerts()Lcom/sec/internal/ims/util/HttpRequest;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 1459
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/HttpRequest;->getConnection()Ljava/net/HttpURLConnection;

    move-result-object v0

    .line 1460
    .local v0, "connection":Ljava/net/HttpURLConnection;
    instance-of v1, v0, Ljavax/net/ssl/HttpsURLConnection;

    if-eqz v1, :cond_0

    .line 1461
    move-object v1, v0

    check-cast v1, Ljavax/net/ssl/HttpsURLConnection;

    .line 1462
    invoke-static {}, Lcom/sec/internal/ims/util/HttpRequest;->getTrustedFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljavax/net/ssl/HttpsURLConnection;->setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    .line 1464
    :cond_0
    return-object p0
.end method

.method public trustAllHosts()Lcom/sec/internal/ims/util/HttpRequest;
    .locals 3

    .line 1476
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/HttpRequest;->getConnection()Ljava/net/HttpURLConnection;

    move-result-object v0

    .line 1477
    .local v0, "connection":Ljava/net/HttpURLConnection;
    instance-of v1, v0, Ljavax/net/ssl/HttpsURLConnection;

    if-eqz v1, :cond_0

    .line 1478
    const-string v1, "HttpRequest"

    const-string/jumbo v2, "trustAllHosts() - this connections is instance of HttpsURLConnection "

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1480
    move-object v1, v0

    check-cast v1, Ljavax/net/ssl/HttpsURLConnection;

    .line 1481
    invoke-static {}, Lcom/sec/internal/ims/util/HttpRequest;->getTrustedVerifier()Ljavax/net/ssl/HostnameVerifier;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljavax/net/ssl/HttpsURLConnection;->setHostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)V

    .line 1483
    :cond_0
    return-object p0
.end method

.method public url()Ljava/net/URL;
    .locals 1

    .line 1492
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/HttpRequest;->getConnection()Ljava/net/HttpURLConnection;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getURL()Ljava/net/URL;

    move-result-object v0

    return-object v0
.end method

.method public useCaches(Z)Lcom/sec/internal/ims/util/HttpRequest;
    .locals 1
    .param p1, "useCaches"    # Z

    .line 1085
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/HttpRequest;->getConnection()Ljava/net/HttpURLConnection;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 1086
    return-object p0
.end method

.method public useNetwork(Landroid/net/Network;)Lcom/sec/internal/ims/util/HttpRequest;
    .locals 0
    .param p1, "network"    # Landroid/net/Network;

    .line 1510
    iput-object p1, p0, Lcom/sec/internal/ims/util/HttpRequest;->network:Landroid/net/Network;

    .line 1511
    return-object p0
.end method

.method public userAgent(Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;
    .locals 1
    .param p1, "userAgent"    # Ljava/lang/String;

    .line 1076
    const-string v0, "User-Agent"

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/util/HttpRequest;->header(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v0

    return-object v0
.end method

.method protected writePartHeader(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;
    .locals 3
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "filename"    # Ljava/lang/String;
    .param p3, "contentType"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1335
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1336
    .local v0, "partBuffer":Ljava/lang/StringBuilder;
    const-string v1, "form-data; name=\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1337
    if-eqz p2, :cond_0

    .line 1338
    const-string v1, "\"; filename=\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1340
    :cond_0
    const/16 v1, 0x22

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1341
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Content-Disposition"

    invoke-virtual {p0, v2, v1}, Lcom/sec/internal/ims/util/HttpRequest;->partHeader(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;

    .line 1342
    if-eqz p3, :cond_1

    .line 1343
    const-string v1, "Content-Type"

    invoke-virtual {p0, v1, p3}, Lcom/sec/internal/ims/util/HttpRequest;->partHeader(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;

    .line 1345
    :cond_1
    const-string v1, "\r\n"

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/util/HttpRequest;->send(Ljava/lang/CharSequence;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v1

    return-object v1
.end method

.method public wwwAuthenticate()Ljava/lang/String;
    .locals 1

    .line 1173
    const-string v0, "WWW-Authenticate"

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/util/HttpRequest;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
