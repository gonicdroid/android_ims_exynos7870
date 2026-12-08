.class public Lcom/sec/internal/ims/util/httpclient/HttpController;
.super Ljava/lang/Object;
.source "HttpController.java"


# static fields
.field public static final CHARSET_UTF8:Ljava/lang/String; = "UTF-8"

.field public static final CONTENT_TYPE_CAB_XML:Ljava/lang/String; = "application/vnd.oma.cab-address-book+xml"

.field public static final CONTENT_TYPE_FORM:Ljava/lang/String; = "application/x-www-form-urlencoded"

.field public static final CONTENT_TYPE_JSON:Ljava/lang/String; = "application/json"

.field public static final CONTENT_TYPE_XCAP_EL_XML:Ljava/lang/String; = "application/xcap-el+xml"

.field public static final CONTENT_TYPE_XML:Ljava/lang/String; = "application/xml"

.field public static final ENCODING_GZIP:Ljava/lang/String; = "gzip"

.field public static final HEADER_ACCEPT:Ljava/lang/String; = "Accept"

.field public static final HEADER_ACCEPT_CHARSET:Ljava/lang/String; = "Accept-Charset"

.field public static final HEADER_ACCEPT_ENCODING:Ljava/lang/String; = "Accept-Encoding"

.field public static final HEADER_AUTHENTICATION_INFO:Ljava/lang/String; = "Authentication-Info"

.field public static final HEADER_AUTHORIZATION:Ljava/lang/String; = "Authorization"

.field public static final HEADER_CACHE_CONTROL:Ljava/lang/String; = "Cache-Control"

.field public static final HEADER_CONTENT_DISPOSITION:Ljava/lang/String; = "Content-Disposition"

.field public static final HEADER_CONTENT_ENCODING:Ljava/lang/String; = "Content-Encoding"

.field public static final HEADER_CONTENT_ID:Ljava/lang/String; = "Content-ID"

.field public static final HEADER_CONTENT_LENGTH:Ljava/lang/String; = "Content-Length"

.field public static final HEADER_CONTENT_RANGE:Ljava/lang/String; = "Content-Range"

.field public static final HEADER_CONTENT_TRANSFER_ENCODING:Ljava/lang/String; = "Content-Transfer-Encoding"

.field public static final HEADER_CONTENT_TYPE:Ljava/lang/String; = "Content-Type"

.field public static final HEADER_COOKIE:Ljava/lang/String; = "Cookie"

.field public static final HEADER_DATE:Ljava/lang/String; = "Date"

.field public static final HEADER_DEVICE_AGENT:Ljava/lang/String; = "Device-Agent"

.field public static final HEADER_ETAG:Ljava/lang/String; = "ETag"

.field public static final HEADER_EXPIRES:Ljava/lang/String; = "Expires"

.field public static final HEADER_FILE_ICON:Ljava/lang/String; = "File-Icon"

.field public static final HEADER_HOST:Ljava/lang/String; = "Host"

.field public static final HEADER_IF_NONE_MATCH:Ljava/lang/String; = "If-None-Match"

.field public static final HEADER_LAST_MODIFIED:Ljava/lang/String; = "Last-Modified"

.field public static final HEADER_LOCATION:Ljava/lang/String; = "Location"

.field public static final HEADER_PROXY_AUTHORIZATION:Ljava/lang/String; = "Proxy-Authorization"

.field public static final HEADER_RANGE:Ljava/lang/String; = "Range"

.field public static final HEADER_REFERER:Ljava/lang/String; = "Referer"

.field public static final HEADER_SERVER:Ljava/lang/String; = "Server"

.field public static final HEADER_USER_AGENT:Ljava/lang/String; = "User-Agent"

.field public static final HEADER_WWW_AUTHENTICATE:Ljava/lang/String; = "WWW-Authenticate"

.field public static final HEADER_X_TMUS_IMEI:Ljava/lang/String; = "X-TMUS-IMEI"

.field public static final METHOD_DELETE:Ljava/lang/String; = "DELETE"

.field public static final METHOD_GET:Ljava/lang/String; = "GET"

.field public static final METHOD_HEAD:Ljava/lang/String; = "HEAD"

.field public static final METHOD_OPTIONS:Ljava/lang/String; = "OPTIONS"

.field public static final METHOD_POST:Ljava/lang/String; = "POST"

.field public static final METHOD_PUT:Ljava/lang/String; = "PUT"

.field public static final METHOD_TRACE:Ljava/lang/String; = "TRACE"

.field public static final PARAM_CHARSET:Ljava/lang/String; = "charset"

.field private static final TAG:Ljava/lang/String;

.field public static final VAL_3GPP_GBA:Ljava/lang/String; = "3gpp-gba"

.field private static mCipherSuite:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile random:Ljava/util/Random;

.field private static volatile sInstance:Lcom/sec/internal/ims/util/httpclient/HttpController;


# instance fields
.field private final API_SIGNATURE_MAX_INT:I

.field private mIsDebugHttps:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 37
    const-class v0, Lcom/sec/internal/ims/util/httpclient/HttpController;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/util/httpclient/HttpController;->TAG:Ljava/lang/String;

    .line 270
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/util/httpclient/HttpController;->mCipherSuite:Ljava/util/List;

    .line 272
    new-instance v0, Lcom/sec/internal/ims/util/httpclient/HttpController;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/httpclient/HttpController;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/util/httpclient/HttpController;->sInstance:Lcom/sec/internal/ims/util/httpclient/HttpController;

    .line 274
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/util/httpclient/HttpController;->random:Ljava/util/Random;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 281
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    const v0, 0x186a0

    iput v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpController;->API_SIGNATURE_MAX_INT:I

    .line 276
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/util/httpclient/HttpController;->mIsDebugHttps:Z

    .line 282
    return-void
.end method

.method public static ConvertCipherSuite()[B
    .locals 5

    .line 346
    sget-object v0, Lcom/sec/internal/ims/util/httpclient/HttpController;->mCipherSuite:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 347
    .local v0, "cipher":Ljava/lang/String;
    sget-object v2, Lcom/sec/internal/ims/util/httpclient/HttpController;->mCipherSuite:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 349
    sget-object v2, Lcom/sec/internal/ims/util/httpclient/HttpController;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Cipher Suite: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 351
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v2

    const/4 v3, 0x2

    sparse-switch v2, :sswitch_data_0

    :cond_0
    goto/16 :goto_0

    :sswitch_0
    const-string v1, "TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x6

    goto/16 :goto_1

    :sswitch_1
    const-string v1, "TLS_DHE_RSA_WITH_AES_128_CBC_SHA"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x7

    goto/16 :goto_1

    :sswitch_2
    const-string v1, "TLS_RSA_WITH_AES_256_CBC_SHA"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0xb

    goto/16 :goto_1

    :sswitch_3
    const-string v1, "TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x5

    goto/16 :goto_1

    :sswitch_4
    const-string v1, "TLS_ECDHE_ECDSA_WITH_AES_256_CBC_SHA"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x3

    goto :goto_1

    :sswitch_5
    const-string v1, "TLS_RSA_WITH_AES_128_CBC_SHA"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0xa

    goto :goto_1

    :sswitch_6
    const-string v1, "TLS_RSA_WITH_AES_128_GCM_SHA256"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x9

    goto :goto_1

    :sswitch_7
    const-string v1, "TLS_ECDHE_ECDSA_WITH_AES_128_CBC_SHA"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    goto :goto_1

    :sswitch_8
    const-string v1, "TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_1

    :sswitch_9
    const-string v1, "TLS_RSA_WITH_3DES_EDE_CBC_SHA"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0xc

    goto :goto_1

    :sswitch_a
    const-string v2, "TLS_ECDHE_ECDSA_WITH_AES_128_GCM_SHA256"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    :sswitch_b
    const-string v1, "TLS_DHE_RSA_WITH_AES_256_CBC_SHA"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x8

    goto :goto_1

    :sswitch_c
    const-string v1, "TLS_DHE_RSA_WITH_AES_128_GCM_SHA256"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    move v1, v3

    goto :goto_1

    :sswitch_d
    const-string v1, "TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0xd

    goto :goto_1

    :goto_0
    const/4 v1, -0x1

    :goto_1
    packed-switch v1, :pswitch_data_0

    .line 395
    new-array v1, v3, [B

    .local v1, "result":[B
    goto :goto_2

    .line 392
    .end local v1    # "result":[B
    :pswitch_0
    new-array v1, v3, [B

    fill-array-data v1, :array_0

    .line 393
    .restart local v1    # "result":[B
    goto :goto_2

    .line 389
    .end local v1    # "result":[B
    :pswitch_1
    new-array v1, v3, [B

    fill-array-data v1, :array_1

    .line 390
    .restart local v1    # "result":[B
    goto :goto_2

    .line 386
    .end local v1    # "result":[B
    :pswitch_2
    new-array v1, v3, [B

    fill-array-data v1, :array_2

    .line 387
    .restart local v1    # "result":[B
    goto :goto_2

    .line 383
    .end local v1    # "result":[B
    :pswitch_3
    new-array v1, v3, [B

    fill-array-data v1, :array_3

    .line 384
    .restart local v1    # "result":[B
    goto :goto_2

    .line 380
    .end local v1    # "result":[B
    :pswitch_4
    new-array v1, v3, [B

    fill-array-data v1, :array_4

    .line 381
    .restart local v1    # "result":[B
    goto :goto_2

    .line 377
    .end local v1    # "result":[B
    :pswitch_5
    new-array v1, v3, [B

    fill-array-data v1, :array_5

    .line 378
    .restart local v1    # "result":[B
    goto :goto_2

    .line 374
    .end local v1    # "result":[B
    :pswitch_6
    new-array v1, v3, [B

    fill-array-data v1, :array_6

    .line 375
    .restart local v1    # "result":[B
    goto :goto_2

    .line 371
    .end local v1    # "result":[B
    :pswitch_7
    new-array v1, v3, [B

    fill-array-data v1, :array_7

    .line 372
    .restart local v1    # "result":[B
    goto :goto_2

    .line 368
    .end local v1    # "result":[B
    :pswitch_8
    new-array v1, v3, [B

    fill-array-data v1, :array_8

    .line 369
    .restart local v1    # "result":[B
    goto :goto_2

    .line 365
    .end local v1    # "result":[B
    :pswitch_9
    new-array v1, v3, [B

    fill-array-data v1, :array_9

    .line 366
    .restart local v1    # "result":[B
    goto :goto_2

    .line 362
    .end local v1    # "result":[B
    :pswitch_a
    new-array v1, v3, [B

    fill-array-data v1, :array_a

    .line 363
    .restart local v1    # "result":[B
    goto :goto_2

    .line 359
    .end local v1    # "result":[B
    :pswitch_b
    new-array v1, v3, [B

    fill-array-data v1, :array_b

    .line 360
    .restart local v1    # "result":[B
    goto :goto_2

    .line 356
    .end local v1    # "result":[B
    :pswitch_c
    new-array v1, v3, [B

    fill-array-data v1, :array_c

    .line 357
    .restart local v1    # "result":[B
    goto :goto_2

    .line 353
    .end local v1    # "result":[B
    :pswitch_d
    new-array v1, v3, [B

    fill-array-data v1, :array_d

    .line 354
    .restart local v1    # "result":[B
    nop

    .line 399
    :goto_2
    return-object v1

    nop

    :sswitch_data_0
    .sparse-switch
        -0x7d25cc59 -> :sswitch_d
        -0x6c6f0f7b -> :sswitch_c
        -0x6472b983 -> :sswitch_b
        -0x2e6258c5 -> :sswitch_a
        -0x2413cc72 -> :sswitch_9
        -0x1b2962d9 -> :sswitch_8
        -0x19cb2c95 -> :sswitch_7
        -0x14382a7d -> :sswitch_6
        -0x130575dd -> :sswitch_5
        0x2f6cfb87 -> :sswitch_4
        0x33b584ff -> :sswitch_3
        0x3632b23f -> :sswitch_2
        0x52551e61 -> :sswitch_1
        0x7cedad1b -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :array_0
    .array-data 1
        -0x40t
        0x30t
    .end array-data

    nop

    :array_1
    .array-data 1
        0x0t
        0xat
    .end array-data

    nop

    :array_2
    .array-data 1
        0x0t
        0x35t
    .end array-data

    nop

    :array_3
    .array-data 1
        0x0t
        0x2ft
    .end array-data

    nop

    :array_4
    .array-data 1
        0x0t
        -0x64t
    .end array-data

    nop

    :array_5
    .array-data 1
        0x0t
        0x39t
    .end array-data

    nop

    :array_6
    .array-data 1
        0x0t
        0x33t
    .end array-data

    nop

    :array_7
    .array-data 1
        -0x40t
        0x14t
    .end array-data

    nop

    :array_8
    .array-data 1
        -0x40t
        0x13t
    .end array-data

    nop

    :array_9
    .array-data 1
        -0x40t
        0x9t
    .end array-data

    nop

    :array_a
    .array-data 1
        -0x40t
        0xat
    .end array-data

    nop

    :array_b
    .array-data 1
        0x0t
        -0x62t
    .end array-data

    nop

    :array_c
    .array-data 1
        -0x40t
        0x2ft
    .end array-data

    nop

    :array_d
    .array-data 1
        -0x40t
        0x2bt
    .end array-data
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 35
    sget-object v0, Lcom/sec/internal/ims/util/httpclient/HttpController;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100()Ljava/util/List;
    .locals 1

    .line 35
    sget-object v0, Lcom/sec/internal/ims/util/httpclient/HttpController;->mCipherSuite:Ljava/util/List;

    return-object v0
.end method

.method private static configConnectionSpec()Lcom/squareup/okhttp/ConnectionSpec;
    .locals 4

    .line 506
    new-instance v0, Lcom/squareup/okhttp/ConnectionSpec$Builder;

    sget-object v1, Lcom/squareup/okhttp/ConnectionSpec;->MODERN_TLS:Lcom/squareup/okhttp/ConnectionSpec;

    invoke-direct {v0, v1}, Lcom/squareup/okhttp/ConnectionSpec$Builder;-><init>(Lcom/squareup/okhttp/ConnectionSpec;)V

    const/16 v1, 0xe

    new-array v1, v1, [Lcom/squareup/okhttp/CipherSuite;

    sget-object v2, Lcom/squareup/okhttp/CipherSuite;->TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384:Lcom/squareup/okhttp/CipherSuite;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    sget-object v2, Lcom/squareup/okhttp/CipherSuite;->TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256:Lcom/squareup/okhttp/CipherSuite;

    const/4 v3, 0x1

    aput-object v2, v1, v3

    sget-object v2, Lcom/squareup/okhttp/CipherSuite;->TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA:Lcom/squareup/okhttp/CipherSuite;

    const/4 v3, 0x2

    aput-object v2, v1, v3

    sget-object v2, Lcom/squareup/okhttp/CipherSuite;->TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA:Lcom/squareup/okhttp/CipherSuite;

    const/4 v3, 0x3

    aput-object v2, v1, v3

    sget-object v2, Lcom/squareup/okhttp/CipherSuite;->TLS_ECDHE_ECDSA_WITH_AES_256_CBC_SHA:Lcom/squareup/okhttp/CipherSuite;

    const/4 v3, 0x4

    aput-object v2, v1, v3

    sget-object v2, Lcom/squareup/okhttp/CipherSuite;->TLS_ECDHE_ECDSA_WITH_AES_128_CBC_SHA:Lcom/squareup/okhttp/CipherSuite;

    const/4 v3, 0x5

    aput-object v2, v1, v3

    sget-object v2, Lcom/squareup/okhttp/CipherSuite;->TLS_ECDHE_ECDSA_WITH_AES_128_GCM_SHA256:Lcom/squareup/okhttp/CipherSuite;

    const/4 v3, 0x6

    aput-object v2, v1, v3

    sget-object v2, Lcom/squareup/okhttp/CipherSuite;->TLS_DHE_RSA_WITH_AES_128_CBC_SHA:Lcom/squareup/okhttp/CipherSuite;

    const/4 v3, 0x7

    aput-object v2, v1, v3

    sget-object v2, Lcom/squareup/okhttp/CipherSuite;->TLS_DHE_RSA_WITH_AES_256_CBC_SHA:Lcom/squareup/okhttp/CipherSuite;

    const/16 v3, 0x8

    aput-object v2, v1, v3

    sget-object v2, Lcom/squareup/okhttp/CipherSuite;->TLS_DHE_RSA_WITH_AES_128_GCM_SHA256:Lcom/squareup/okhttp/CipherSuite;

    const/16 v3, 0x9

    aput-object v2, v1, v3

    sget-object v2, Lcom/squareup/okhttp/CipherSuite;->TLS_RSA_WITH_AES_128_GCM_SHA256:Lcom/squareup/okhttp/CipherSuite;

    const/16 v3, 0xa

    aput-object v2, v1, v3

    sget-object v2, Lcom/squareup/okhttp/CipherSuite;->TLS_RSA_WITH_AES_128_CBC_SHA:Lcom/squareup/okhttp/CipherSuite;

    const/16 v3, 0xb

    aput-object v2, v1, v3

    sget-object v2, Lcom/squareup/okhttp/CipherSuite;->TLS_RSA_WITH_AES_256_CBC_SHA:Lcom/squareup/okhttp/CipherSuite;

    const/16 v3, 0xc

    aput-object v2, v1, v3

    sget-object v2, Lcom/squareup/okhttp/CipherSuite;->TLS_RSA_WITH_3DES_EDE_CBC_SHA:Lcom/squareup/okhttp/CipherSuite;

    const/16 v3, 0xd

    aput-object v2, v1, v3

    .line 507
    invoke-virtual {v0, v1}, Lcom/squareup/okhttp/ConnectionSpec$Builder;->cipherSuites([Lcom/squareup/okhttp/CipherSuite;)Lcom/squareup/okhttp/ConnectionSpec$Builder;

    move-result-object v0

    .line 522
    invoke-virtual {v0}, Lcom/squareup/okhttp/ConnectionSpec$Builder;->build()Lcom/squareup/okhttp/ConnectionSpec;

    move-result-object v0

    .line 523
    .local v0, "spec":Lcom/squareup/okhttp/ConnectionSpec;
    return-object v0
.end method

.method private static createSslSocketFactory()Ljavax/net/ssl/SSLSocketFactory;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 527
    const/4 v0, 0x1

    new-array v0, v0, [Ljavax/net/ssl/TrustManager;

    new-instance v1, Lcom/sec/internal/ims/util/httpclient/HttpController$3;

    invoke-direct {v1}, Lcom/sec/internal/ims/util/httpclient/HttpController$3;-><init>()V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 538
    .local v0, "byPassTrustManagers":[Ljavax/net/ssl/TrustManager;
    const-string v1, "TLS"

    invoke-static {v1}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object v1

    .line 539
    .local v1, "sslContext":Ljavax/net/ssl/SSLContext;
    new-instance v2, Ljava/security/SecureRandom;

    invoke-direct {v2}, Ljava/security/SecureRandom;-><init>()V

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v0, v2}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    .line 540
    invoke-virtual {v1}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v2

    return-object v2
.end method

.method private generateRandomString(I)Ljava/lang/String;
    .locals 2
    .param p1, "length"    # I

    .line 563
    sget-object v0, Lcom/sec/internal/ims/util/httpclient/HttpController;->random:Ljava/util/Random;

    invoke-virtual {v0, p1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    .line 564
    .local v0, "index":I
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private getCall(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)Lcom/squareup/okhttp/Call;
    .locals 3
    .param p1, "requestParams"    # Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    .line 440
    invoke-static {p1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestBuilder;->buildRequest(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)Lcom/squareup/okhttp/Request;

    move-result-object v0

    .line 442
    .local v0, "request":Lcom/squareup/okhttp/Request;
    if-nez v0, :cond_0

    .line 443
    sget-object v1, Lcom/sec/internal/ims/util/httpclient/HttpController;->TAG:Ljava/lang/String;

    const-string v2, "getCall(): okhttp request build failure"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 444
    const/4 v1, 0x0

    return-object v1

    .line 447
    :cond_0
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/util/httpclient/HttpController;->getOkHttpClient(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)Lcom/squareup/okhttp/OkHttpClient;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/squareup/okhttp/OkHttpClient;->newCall(Lcom/squareup/okhttp/Request;)Lcom/squareup/okhttp/Call;

    move-result-object v1

    return-object v1
.end method

.method public static getInstance()Lcom/sec/internal/ims/util/httpclient/HttpController;
    .locals 1

    .line 286
    sget-object v0, Lcom/sec/internal/ims/util/httpclient/HttpController;->sInstance:Lcom/sec/internal/ims/util/httpclient/HttpController;

    return-object v0
.end method

.method private getOkHttpClient(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)Lcom/squareup/okhttp/OkHttpClient;
    .locals 8
    .param p1, "requestParams"    # Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    .line 451
    new-instance v0, Lcom/squareup/okhttp/OkHttpClient;

    invoke-direct {v0}, Lcom/squareup/okhttp/OkHttpClient;-><init>()V

    .line 454
    .local v0, "okClient":Lcom/squareup/okhttp/OkHttpClient;
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getConnectionTimeout()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    const-wide/32 v5, 0x7fffffff

    if-ltz v1, :cond_0

    .line 455
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getConnectionTimeout()J

    move-result-wide v1

    cmp-long v1, v1, v5

    if-gtz v1, :cond_0

    .line 456
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getConnectionTimeout()J

    move-result-wide v1

    sget-object v7, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2, v7}, Lcom/squareup/okhttp/OkHttpClient;->setConnectTimeout(JLjava/util/concurrent/TimeUnit;)V

    .line 458
    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getReadTimeout()J

    move-result-wide v1

    cmp-long v1, v1, v3

    if-ltz v1, :cond_1

    .line 459
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getReadTimeout()J

    move-result-wide v1

    cmp-long v1, v1, v5

    if-gtz v1, :cond_1

    .line 460
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getReadTimeout()J

    move-result-wide v1

    sget-object v7, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2, v7}, Lcom/squareup/okhttp/OkHttpClient;->setReadTimeout(JLjava/util/concurrent/TimeUnit;)V

    .line 462
    :cond_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getWriteTimeout()J

    move-result-wide v1

    cmp-long v1, v1, v3

    if-ltz v1, :cond_2

    .line 463
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getWriteTimeout()J

    move-result-wide v1

    cmp-long v1, v1, v5

    if-gtz v1, :cond_2

    .line 464
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getWriteTimeout()J

    move-result-wide v1

    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2, v3}, Lcom/squareup/okhttp/OkHttpClient;->setWriteTimeout(JLjava/util/concurrent/TimeUnit;)V

    .line 467
    :cond_2
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getDns()Lcom/squareup/okhttp/Dns;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 468
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getDns()Lcom/squareup/okhttp/Dns;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/squareup/okhttp/OkHttpClient;->setDns(Lcom/squareup/okhttp/Dns;)Lcom/squareup/okhttp/OkHttpClient;

    .line 471
    :cond_3
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getSocketFactory()Ljavax/net/SocketFactory;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 472
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getSocketFactory()Ljavax/net/SocketFactory;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/squareup/okhttp/OkHttpClient;->setSocketFactory(Ljavax/net/SocketFactory;)Lcom/squareup/okhttp/OkHttpClient;

    .line 475
    :cond_4
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getFollowRedirects()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/squareup/okhttp/OkHttpClient;->setFollowRedirects(Z)V

    .line 476
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getRetryOnConnectionFailure()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/squareup/okhttp/OkHttpClient;->setRetryOnConnectionFailure(Z)V

    .line 481
    :try_start_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getUrl()Ljava/lang/String;

    move-result-object v1

    const-string v2, "https://wsg"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_6

    iget-boolean v1, p0, Lcom/sec/internal/ims/util/httpclient/HttpController;->mIsDebugHttps:Z

    if-eqz v1, :cond_5

    goto :goto_0

    .line 484
    :cond_5
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getUseTls()Z

    move-result v1

    if-eqz v1, :cond_7

    .line 485
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/HttpController;->createSslSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/squareup/okhttp/OkHttpClient;->setSslSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)Lcom/squareup/okhttp/OkHttpClient;

    .line 486
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/HttpController;->configConnectionSpec()Lcom/squareup/okhttp/ConnectionSpec;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/squareup/okhttp/OkHttpClient;->setConnectionSpecs(Ljava/util/List;)Lcom/squareup/okhttp/OkHttpClient;

    .line 487
    new-instance v1, Lcom/sec/internal/ims/util/httpclient/HttpController$2;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/util/httpclient/HttpController$2;-><init>(Lcom/sec/internal/ims/util/httpclient/HttpController;)V

    invoke-virtual {v0, v1}, Lcom/squareup/okhttp/OkHttpClient;->setHostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)Lcom/squareup/okhttp/OkHttpClient;

    goto :goto_1

    .line 483
    :cond_6
    :goto_0
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/HttpController;->createSslSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/squareup/okhttp/OkHttpClient;->setSslSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)Lcom/squareup/okhttp/OkHttpClient;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 496
    :cond_7
    :goto_1
    nop

    .line 498
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getUseProxy()Z

    move-result v1

    if-eqz v1, :cond_8

    .line 499
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getProxy()Ljava/net/Proxy;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/squareup/okhttp/OkHttpClient;->setProxy(Ljava/net/Proxy;)Lcom/squareup/okhttp/OkHttpClient;

    .line 502
    :cond_8
    return-object v0

    .line 493
    :catch_0
    move-exception v1

    .line 494
    .local v1, "e":Ljava/lang/Exception;
    sget-object v2, Lcom/sec/internal/ims/util/httpclient/HttpController;->TAG:Ljava/lang/String;

    const-string v3, "Could not load keystore "

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 495
    return-object v0
.end method

.method private isValidRequestParam(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;Z)Z
    .locals 4
    .param p1, "reqParams"    # Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;
    .param p2, "async"    # Z

    .line 544
    const/4 v0, 0x0

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getMethod()Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 549
    :cond_0
    if-eqz p2, :cond_1

    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getCallback()Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;

    move-result-object v1

    if-nez v1, :cond_1

    .line 550
    sget-object v1, Lcom/sec/internal/ims/util/httpclient/HttpController;->TAG:Ljava/lang/String;

    const-string v2, "isValidRequestParam(): callback is null for async call"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 551
    return v0

    .line 554
    :cond_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/webkit/URLUtil;->isValidUrl(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 555
    sget-object v1, Lcom/sec/internal/ims/util/httpclient/HttpController;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isValidRequestParam(): invalid uri: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getUrl()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 556
    return v0

    .line 559
    :cond_2
    const/4 v0, 0x1

    return v0

    .line 545
    :cond_3
    :goto_0
    sget-object v1, Lcom/sec/internal/ims/util/httpclient/HttpController;->TAG:Ljava/lang/String;

    const-string v2, "isValidRequestParam(): invalid param, vail"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 546
    return v0
.end method


# virtual methods
.method public execute(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V
    .locals 7
    .param p1, "requestParams"    # Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    .line 290
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/sec/internal/ims/util/httpclient/HttpController;->isValidRequestParam(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;Z)Z

    move-result v0

    if-nez v0, :cond_0

    .line 291
    return-void

    .line 294
    :cond_0
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/util/httpclient/HttpController;->getCall(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)Lcom/squareup/okhttp/Call;

    move-result-object v0

    .line 295
    .local v0, "call":Lcom/squareup/okhttp/Call;
    if-nez v0, :cond_1

    .line 296
    sget-object v1, Lcom/sec/internal/ims/util/httpclient/HttpController;->TAG:Ljava/lang/String;

    const-string v2, "execute(): fail to create call"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 297
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getCallback()Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;

    move-result-object v1

    new-instance v2, Ljava/io/IOException;

    const-string v3, "okhttp fail to create call"

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;->onFail(Ljava/io/IOException;)V

    .line 298
    return-void

    .line 301
    :cond_1
    const v1, 0x186a0

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/util/httpclient/HttpController;->generateRandomString(I)Ljava/lang/String;

    move-result-object v1

    .line 302
    .local v1, "signature":Ljava/lang/String;
    sget-object v2, Lcom/sec/internal/ims/util/httpclient/HttpController;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "HTTP Request "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " ================================"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 303
    sget-object v2, Lcom/sec/internal/ims/util/httpclient/HttpController;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 304
    sget-object v2, Lcom/sec/internal/ims/util/httpclient/HttpController;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 307
    :try_start_0
    new-instance v2, Lcom/sec/internal/ims/util/httpclient/HttpController$1;

    invoke-direct {v2, p0, v1, p1}, Lcom/sec/internal/ims/util/httpclient/HttpController$1;-><init>(Lcom/sec/internal/ims/util/httpclient/HttpController;Ljava/lang/String;Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V

    invoke-virtual {v0, v2}, Lcom/squareup/okhttp/Call;->enqueue(Lcom/squareup/okhttp/Callback;)V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 341
    goto :goto_0

    .line 337
    :catch_0
    move-exception v2

    .line 338
    .local v2, "e":Ljava/lang/IllegalStateException;
    sget-object v3, Lcom/sec/internal/ims/util/httpclient/HttpController;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "HTTP response: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " malformed response"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 339
    invoke-virtual {v2}, Ljava/lang/IllegalStateException;->printStackTrace()V

    .line 340
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getCallback()Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;

    move-result-object v3

    new-instance v4, Ljava/io/IOException;

    const-string v5, "okhttp malformed response"

    invoke-direct {v4, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    invoke-interface {v3, v4}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;->onFail(Ljava/io/IOException;)V

    .line 342
    .end local v2    # "e":Ljava/lang/IllegalStateException;
    :goto_0
    return-void
.end method

.method public setDebugHttps(Z)V
    .locals 0
    .param p1, "isDebugHttps"    # Z

    .line 278
    iput-boolean p1, p0, Lcom/sec/internal/ims/util/httpclient/HttpController;->mIsDebugHttps:Z

    .line 279
    return-void
.end method

.method public syncExecute(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;
    .locals 9
    .param p1, "requestParams"    # Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    .line 403
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/sec/internal/ims/util/httpclient/HttpController;->isValidRequestParam(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;Z)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 404
    return-object v1

    .line 407
    :cond_0
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/util/httpclient/HttpController;->getCall(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)Lcom/squareup/okhttp/Call;

    move-result-object v0

    .line 408
    .local v0, "call":Lcom/squareup/okhttp/Call;
    if-nez v0, :cond_1

    .line 409
    return-object v1

    .line 412
    :cond_1
    const v2, 0x186a0

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/util/httpclient/HttpController;->generateRandomString(I)Ljava/lang/String;

    move-result-object v2

    .line 413
    .local v2, "signature":Ljava/lang/String;
    sget-object v3, Lcom/sec/internal/ims/util/httpclient/HttpController;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "HTTP Request "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " ================================"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 414
    sget-object v3, Lcom/sec/internal/ims/util/httpclient/HttpController;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 415
    sget-object v3, Lcom/sec/internal/ims/util/httpclient/HttpController;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 417
    const/4 v3, 0x0

    .line 419
    .local v3, "response":Lcom/squareup/okhttp/Response;
    :try_start_0
    invoke-virtual {v0}, Lcom/squareup/okhttp/Call;->execute()Lcom/squareup/okhttp/Response;

    move-result-object v4
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v3, v4

    .line 422
    goto :goto_0

    .line 420
    :catch_0
    move-exception v4

    .line 421
    .local v4, "e":Ljava/io/IOException;
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V

    .line 424
    .end local v4    # "e":Ljava/io/IOException;
    :goto_0
    const-string v4, "HTTP response: "

    if-eqz v3, :cond_2

    .line 425
    nop

    .line 426
    invoke-static {v3}, Lcom/sec/internal/ims/util/httpclient/HttpResponseBuilder;->buildResponse(Lcom/squareup/okhttp/Response;)Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    move-result-object v1

    .line 428
    .local v1, "result":Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;
    sget-object v5, Lcom/sec/internal/ims/util/httpclient/HttpController;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v8}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 429
    sget-object v5, Lcom/sec/internal/ims/util/httpclient/HttpController;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 430
    sget-object v4, Lcom/sec/internal/ims/util/httpclient/HttpController;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "HTTP response "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 432
    return-object v1

    .line 434
    .end local v1    # "result":Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;
    :cond_2
    sget-object v5, Lcom/sec/internal/ims/util/httpclient/HttpController;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " null"

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 435
    return-object v1
.end method
