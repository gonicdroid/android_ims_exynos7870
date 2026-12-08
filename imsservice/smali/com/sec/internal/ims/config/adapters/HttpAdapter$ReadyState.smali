.class Lcom/sec/internal/ims/config/adapters/HttpAdapter$ReadyState;
.super Ljava/lang/Object;
.source "HttpAdapter.java"

# interfaces
.implements Lcom/sec/internal/ims/config/adapters/HttpAdapter$State;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/config/adapters/HttpAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ReadyState"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)V
    .locals 0

    .line 286
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/config/adapters/HttpAdapter;Lcom/sec/internal/ims/config/adapters/HttpAdapter$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapter;
    .param p2, "x1"    # Lcom/sec/internal/ims/config/adapters/HttpAdapter$1;

    .line 286
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapter$ReadyState;-><init>(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)V

    return-void
.end method


# virtual methods
.method public close()Z
    .locals 3

    .line 295
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$800(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Ljava/net/HttpURLConnection;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 296
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    new-instance v1, Lcom/sec/internal/ims/config/adapters/HttpAdapter$IdleState;

    const/4 v2, 0x0

    invoke-direct {v1, v0, v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapter$IdleState;-><init>(Lcom/sec/internal/ims/config/adapters/HttpAdapter;Lcom/sec/internal/ims/config/adapters/HttpAdapter$1;)V

    invoke-static {v0, v1}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$902(Lcom/sec/internal/ims/config/adapters/HttpAdapter;Lcom/sec/internal/ims/config/adapters/HttpAdapter$State;)Lcom/sec/internal/ims/config/adapters/HttpAdapter$State;

    .line 297
    const/4 v0, 0x1

    return v0
.end method

.method public open(Ljava/lang/String;)Z
    .locals 2
    .param p1, "url"    # Ljava/lang/String;

    .line 289
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "ready state. do nothing"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 290
    const/4 v0, 0x0

    return v0
.end method

.method public request()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;
    .locals 13

    .line 322
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    .line 323
    .local v0, "startTime":J
    const-wide/16 v2, 0x0

    .line 324
    .local v2, "endTime":J
    const-wide/16 v4, 0x7530

    .line 325
    .local v4, "retryTime":J
    invoke-static {}, Landroid/os/Process;->myTid()I

    move-result v6

    .line 326
    .local v6, "threadId":I
    invoke-static {v6}, Landroid/net/TrafficStats;->setThreadStatsTag(I)V

    .line 330
    :goto_0
    const-wide/16 v7, 0x7530

    cmp-long v9, v4, v7

    if-gez v9, :cond_2

    .line 331
    :try_start_0
    iget-object v9, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    new-instance v10, Ljava/net/URL;

    iget-object v11, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v11}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$100(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Ljava/lang/StringBuffer;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v10, v11}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-static {v9, v10}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$502(Lcom/sec/internal/ims/config/adapters/HttpAdapter;Ljava/net/URL;)Ljava/net/URL;

    .line 332
    iget-object v9, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v9}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$600(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Landroid/net/Network;

    move-result-object v9

    if-eqz v9, :cond_0

    .line 333
    iget-object v9, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    iget-object v10, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v10}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$600(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Landroid/net/Network;

    move-result-object v10

    iget-object v11, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v11}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$500(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Ljava/net/URL;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/net/Network;->openConnection(Ljava/net/URL;)Ljava/net/URLConnection;

    move-result-object v10

    invoke-static {v9, v10}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$702(Lcom/sec/internal/ims/config/adapters/HttpAdapter;Ljava/net/URLConnection;)Ljava/net/URLConnection;

    goto :goto_1

    .line 335
    :cond_0
    iget-object v9, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    iget-object v10, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v10}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$500(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Ljava/net/URL;

    move-result-object v10

    invoke-virtual {v10}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v10

    invoke-static {v9, v10}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$702(Lcom/sec/internal/ims/config/adapters/HttpAdapter;Ljava/net/URLConnection;)Ljava/net/URLConnection;

    .line 338
    :goto_1
    iget-object v9, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v9}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$700(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Ljava/net/URLConnection;

    move-result-object v9

    instance-of v9, v9, Ljavax/net/ssl/HttpsURLConnection;
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2

    if-eqz v9, :cond_1

    .line 341
    :try_start_1
    const-string v9, "TLS"

    invoke-static {v9}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object v9

    .line 342
    .local v9, "sc":Ljavax/net/ssl/SSLContext;
    const/4 v10, 0x0

    invoke-virtual {v9, v10, v10, v10}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    .line 343
    invoke-virtual {v9}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v10
    :try_end_1
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/security/KeyManagementException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/net/MalformedURLException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2

    move-object v9, v10

    .line 348
    .local v9, "socketFactory":Ljavax/net/ssl/SSLSocketFactory;
    nop

    .line 349
    :try_start_2
    iget-object v10, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v10}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Ljava/lang/String;

    move-result-object v10

    const-string/jumbo v11, "set TLS for HTTPS (retry)"

    invoke-static {v10, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 350
    iget-object v10, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v10}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$700(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Ljava/net/URLConnection;

    move-result-object v10

    check-cast v10, Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v10, v9}, Ljavax/net/ssl/HttpsURLConnection;->setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    .line 351
    .end local v9    # "socketFactory":Ljavax/net/ssl/SSLSocketFactory;
    goto :goto_2

    .line 346
    :catch_0
    move-exception v9

    .line 347
    .local v9, "e":Ljava/security/KeyManagementException;
    new-instance v10, Ljava/lang/Error;

    invoke-direct {v10, v9}, Ljava/lang/Error;-><init>(Ljava/lang/Throwable;)V

    .end local v0    # "startTime":J
    .end local v2    # "endTime":J
    .end local v4    # "retryTime":J
    .end local v6    # "threadId":I
    .end local p0    # "this":Lcom/sec/internal/ims/config/adapters/HttpAdapter$ReadyState;
    throw v10

    .line 344
    .end local v9    # "e":Ljava/security/KeyManagementException;
    .restart local v0    # "startTime":J
    .restart local v2    # "endTime":J
    .restart local v4    # "retryTime":J
    .restart local v6    # "threadId":I
    .restart local p0    # "this":Lcom/sec/internal/ims/config/adapters/HttpAdapter$ReadyState;
    :catch_1
    move-exception v9

    .line 345
    .local v9, "e":Ljava/security/NoSuchAlgorithmException;
    new-instance v10, Ljava/lang/Error;

    invoke-direct {v10, v9}, Ljava/lang/Error;-><init>(Ljava/lang/Throwable;)V

    .end local v0    # "startTime":J
    .end local v2    # "endTime":J
    .end local v4    # "retryTime":J
    .end local v6    # "threadId":I
    .end local p0    # "this":Lcom/sec/internal/ims/config/adapters/HttpAdapter$ReadyState;
    throw v10

    .line 352
    .end local v9    # "e":Ljava/security/NoSuchAlgorithmException;
    .restart local v0    # "startTime":J
    .restart local v2    # "endTime":J
    .restart local v4    # "retryTime":J
    .restart local v6    # "threadId":I
    .restart local p0    # "this":Lcom/sec/internal/ims/config/adapters/HttpAdapter$ReadyState;
    :cond_1
    iget-object v9, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v9}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Ljava/lang/String;

    move-result-object v9

    const-string/jumbo v10, "remove old cookies for HTTP request"

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 353
    iget-object v9, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-virtual {v9}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->removeOldCookies()V

    .line 355
    :goto_2
    iget-object v9, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    iget-object v10, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v10}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$700(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Ljava/net/URLConnection;

    move-result-object v10

    check-cast v10, Ljava/net/HttpURLConnection;

    invoke-static {v9, v10}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$802(Lcom/sec/internal/ims/config/adapters/HttpAdapter;Ljava/net/HttpURLConnection;)Ljava/net/HttpURLConnection;

    .line 357
    :cond_2
    iget-object v9, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v9}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$800(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Ljava/net/HttpURLConnection;

    move-result-object v9

    const/16 v10, 0x7530

    invoke-virtual {v9, v10}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 358
    iget-object v9, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v9}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$800(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Ljava/net/HttpURLConnection;

    move-result-object v9

    const v10, 0xea60

    invoke-virtual {v9, v10}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 359
    iget-object v9, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v9}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$800(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Ljava/net/HttpURLConnection;

    move-result-object v9

    const-string v10, "GET"

    invoke-virtual {v9, v10}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 360
    iget-object v9, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v9}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$800(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Ljava/net/HttpURLConnection;

    move-result-object v9

    const/4 v10, 0x0

    invoke-virtual {v9, v10}, Ljava/net/HttpURLConnection;->setChunkedStreamingMode(I)V

    .line 362
    iget-object v9, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    iget-object v10, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v10}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$800(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Ljava/net/HttpURLConnection;

    move-result-object v10

    iget-object v11, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v11}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$1100(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Ljava/util/Map;

    move-result-object v11

    invoke-static {v9, v10, v11}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$1200(Lcom/sec/internal/ims/config/adapters/HttpAdapter;Ljava/net/HttpURLConnection;Ljava/util/Map;)V

    .line 364
    iget-object v9, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v9}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$800(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Ljava/net/HttpURLConnection;

    move-result-object v9

    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->connect()V
    :try_end_2
    .catch Ljava/net/MalformedURLException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    .line 365
    const-wide/16 v4, 0x7530

    goto :goto_3

    .line 368
    :catch_2
    move-exception v9

    .line 369
    .local v9, "e":Ljava/io/IOException;
    invoke-virtual {v9}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_3

    .line 370
    iget-object v10, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v10}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 372
    :cond_3
    iget-object v10, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v10}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$800(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Ljava/net/HttpURLConnection;

    move-result-object v10

    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 374
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v10

    invoke-virtual {v10}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v2

    .line 375
    sub-long v4, v2, v0

    goto :goto_4

    .line 366
    .end local v9    # "e":Ljava/io/IOException;
    :catch_3
    move-exception v9

    .line 367
    .local v9, "e":Ljava/net/MalformedURLException;
    invoke-virtual {v9}, Ljava/net/MalformedURLException;->printStackTrace()V

    .line 376
    .end local v9    # "e":Ljava/net/MalformedURLException;
    :goto_3
    nop

    .line 378
    :goto_4
    cmp-long v9, v4, v7

    if-gez v9, :cond_4

    .line 379
    iget-object v9, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    const-wide/16 v10, 0x7d0

    invoke-static {v9, v10, v11}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$1300(Lcom/sec/internal/ims/config/adapters/HttpAdapter;J)V

    .line 382
    :cond_4
    cmp-long v7, v4, v7

    if-ltz v7, :cond_5

    .line 384
    new-instance v7, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    iget-object v8, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v8}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$100(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Ljava/lang/StringBuffer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v8

    iget-object v9, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v9}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$800(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Ljava/net/HttpURLConnection;

    move-result-object v10

    invoke-static {v9, v10}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$1400(Lcom/sec/internal/ims/config/adapters/HttpAdapter;Ljava/net/HttpURLConnection;)I

    move-result v9

    iget-object v10, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    .line 385
    invoke-static {v10}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$800(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Ljava/net/HttpURLConnection;

    move-result-object v11

    invoke-static {v10, v11}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$1500(Lcom/sec/internal/ims/config/adapters/HttpAdapter;Ljava/net/HttpURLConnection;)Ljava/util/Map;

    move-result-object v10

    iget-object v11, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v11}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$800(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Ljava/net/HttpURLConnection;

    move-result-object v12

    invoke-static {v11, v12}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$1600(Lcom/sec/internal/ims/config/adapters/HttpAdapter;Ljava/net/HttpURLConnection;)[B

    move-result-object v11

    invoke-direct {v7, v8, v9, v10, v11}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;-><init>(Ljava/lang/String;ILjava/util/Map;[B)V

    .line 384
    return-object v7

    .line 382
    :cond_5
    goto/16 :goto_0
.end method

.method public setContext(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .line 312
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "this method can\'t run in ready state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 313
    return-void
.end method

.method public setHeaders(Ljava/util/Map;)V
    .locals 2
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

    .line 302
    .local p1, "headers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "this method can\'t run in ready state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 303
    return-void
.end method

.method public setNetwork(Landroid/net/Network;)V
    .locals 2
    .param p1, "network"    # Landroid/net/Network;

    .line 317
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "setNetwork: this method can\'t run in ready state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 318
    return-void
.end method

.method public setParams(Ljava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 307
    .local p1, "params":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "this method can\'t run in ready state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 308
    return-void
.end method
