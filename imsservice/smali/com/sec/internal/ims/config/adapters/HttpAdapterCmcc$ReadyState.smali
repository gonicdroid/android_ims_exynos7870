.class Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$ReadyState;
.super Ljava/lang/Object;
.source "HttpAdapterCmcc.java"

# interfaces
.implements Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$State;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ReadyState"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)V
    .locals 0

    .line 205
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;
    .param p2, "x1"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$1;

    .line 205
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$ReadyState;-><init>(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)V

    return-void
.end method


# virtual methods
.method public close()Z
    .locals 3

    .line 214
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$700(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/net/HttpURLConnection;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 215
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    new-instance v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$IdleState;

    const/4 v2, 0x0

    invoke-direct {v1, v0, v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$IdleState;-><init>(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$1;)V

    invoke-static {v0, v1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$802(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$State;)Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$State;

    .line 216
    const/4 v0, 0x1

    return v0
.end method

.method public open(Ljava/lang/String;)Z
    .locals 2
    .param p1, "url"    # Ljava/lang/String;

    .line 208
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "ready state. do nothing"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 209
    const/4 v0, 0x0

    return v0
.end method

.method public request()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;
    .locals 15

    .line 240
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    .line 241
    .local v0, "startTime":J
    const-wide/16 v2, 0x0

    .line 242
    .local v2, "endTime":J
    const-wide/16 v4, 0x7530

    .line 243
    .local v4, "retryTime":J
    invoke-static {}, Landroid/os/Process;->myTid()I

    move-result v6

    .line 244
    .local v6, "threadId":I
    invoke-static {v6}, Landroid/net/TrafficStats;->setThreadStatsTag(I)V

    .line 248
    :goto_0
    const-wide/16 v7, 0x7530

    cmp-long v9, v4, v7

    const/4 v10, 0x0

    if-gez v9, :cond_1

    .line 249
    :try_start_0
    iget-object v9, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    new-instance v11, Ljava/net/URL;

    iget-object v12, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-static {v12}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$100(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/lang/StringBuffer;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-direct {v11, v12}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-static {v9, v11}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$502(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;Ljava/net/URL;)Ljava/net/URL;

    .line 250
    iget-object v9, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    iget-object v11, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-static {v11}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$500(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/net/URL;

    move-result-object v11

    invoke-virtual {v11}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v11

    invoke-static {v9, v11}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$602(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;Ljava/net/URLConnection;)Ljava/net/URLConnection;

    .line 252
    iget-object v9, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-static {v9}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$600(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/net/URLConnection;

    move-result-object v9

    instance-of v9, v9, Ljavax/net/ssl/HttpsURLConnection;
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2

    if-eqz v9, :cond_0

    .line 255
    :try_start_1
    const-string v9, "TLS"

    invoke-static {v9}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object v9

    .line 256
    .local v9, "sc":Ljavax/net/ssl/SSLContext;
    const/4 v11, 0x1

    new-array v11, v11, [Ljavax/net/ssl/TrustManager;

    .line 257
    .local v11, "trustAllCerts":[Ljavax/net/ssl/TrustManager;
    new-instance v12, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$miTM;

    invoke-direct {v12}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$miTM;-><init>()V

    .line 258
    .local v12, "tm":Ljavax/net/ssl/TrustManager;
    aput-object v12, v11, v10

    .line 259
    const/4 v13, 0x0

    new-instance v14, Ljava/security/SecureRandom;

    invoke-direct {v14}, Ljava/security/SecureRandom;-><init>()V

    invoke-virtual {v9, v13, v11, v14}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    .line 260
    invoke-virtual {v9}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v13
    :try_end_1
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/security/KeyManagementException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/net/MalformedURLException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2

    move-object v9, v13

    .line 265
    .end local v11    # "trustAllCerts":[Ljavax/net/ssl/TrustManager;
    .end local v12    # "tm":Ljavax/net/ssl/TrustManager;
    .local v9, "socketFactory":Ljavax/net/ssl/SSLSocketFactory;
    nop

    .line 266
    :try_start_2
    iget-object v11, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-static {v11}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/lang/String;

    move-result-object v11

    const-string/jumbo v12, "set TLS for HTTPS (retry)"

    invoke-static {v11, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 267
    iget-object v11, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-static {v11}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$600(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/net/URLConnection;

    move-result-object v11

    check-cast v11, Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v11, v9}, Ljavax/net/ssl/HttpsURLConnection;->setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    .line 268
    iget-object v11, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-static {v11}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$600(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/net/URLConnection;

    move-result-object v11

    check-cast v11, Ljavax/net/ssl/HttpsURLConnection;

    sget-object v12, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->DO_NOT_VERIFY:Ljavax/net/ssl/HostnameVerifier;

    invoke-virtual {v11, v12}, Ljavax/net/ssl/HttpsURLConnection;->setHostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)V

    .line 269
    .end local v9    # "socketFactory":Ljavax/net/ssl/SSLSocketFactory;
    goto :goto_1

    .line 263
    :catch_0
    move-exception v9

    .line 264
    .local v9, "e":Ljava/security/KeyManagementException;
    new-instance v10, Ljava/lang/Error;

    invoke-direct {v10, v9}, Ljava/lang/Error;-><init>(Ljava/lang/Throwable;)V

    .end local v0    # "startTime":J
    .end local v2    # "endTime":J
    .end local v4    # "retryTime":J
    .end local v6    # "threadId":I
    .end local p0    # "this":Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$ReadyState;
    throw v10

    .line 261
    .end local v9    # "e":Ljava/security/KeyManagementException;
    .restart local v0    # "startTime":J
    .restart local v2    # "endTime":J
    .restart local v4    # "retryTime":J
    .restart local v6    # "threadId":I
    .restart local p0    # "this":Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$ReadyState;
    :catch_1
    move-exception v9

    .line 262
    .local v9, "e":Ljava/security/NoSuchAlgorithmException;
    new-instance v10, Ljava/lang/Error;

    invoke-direct {v10, v9}, Ljava/lang/Error;-><init>(Ljava/lang/Throwable;)V

    .end local v0    # "startTime":J
    .end local v2    # "endTime":J
    .end local v4    # "retryTime":J
    .end local v6    # "threadId":I
    .end local p0    # "this":Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$ReadyState;
    throw v10

    .line 270
    .end local v9    # "e":Ljava/security/NoSuchAlgorithmException;
    .restart local v0    # "startTime":J
    .restart local v2    # "endTime":J
    .restart local v4    # "retryTime":J
    .restart local v6    # "threadId":I
    .restart local p0    # "this":Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$ReadyState;
    :cond_0
    iget-object v9, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-static {v9}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/lang/String;

    move-result-object v9

    const-string/jumbo v11, "remove old cookies for HTTP request"

    invoke-static {v9, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 271
    iget-object v9, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-virtual {v9}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->removeOldCookies()V

    .line 273
    :goto_1
    iget-object v9, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    iget-object v11, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-static {v11}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$600(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/net/URLConnection;

    move-result-object v11

    check-cast v11, Ljava/net/HttpURLConnection;

    invoke-static {v9, v11}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$702(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;Ljava/net/HttpURLConnection;)Ljava/net/HttpURLConnection;

    .line 275
    :cond_1
    iget-object v9, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-static {v9}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$700(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/net/HttpURLConnection;

    move-result-object v9

    const/16 v11, 0x7530

    invoke-virtual {v9, v11}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 276
    iget-object v9, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-static {v9}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$700(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/net/HttpURLConnection;

    move-result-object v9

    const v11, 0xea60

    invoke-virtual {v9, v11}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 277
    iget-object v9, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-static {v9}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$700(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/net/HttpURLConnection;

    move-result-object v9

    const-string v11, "GET"

    invoke-virtual {v9, v11}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 278
    iget-object v9, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-static {v9}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$700(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/net/HttpURLConnection;

    move-result-object v9

    invoke-virtual {v9, v10}, Ljava/net/HttpURLConnection;->setChunkedStreamingMode(I)V

    .line 279
    iget-object v9, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-static {v9}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$700(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/net/HttpURLConnection;

    move-result-object v9

    invoke-virtual {v9, v10}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 281
    iget-object v9, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    iget-object v10, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-static {v10}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$700(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/net/HttpURLConnection;

    move-result-object v10

    iget-object v11, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-static {v11}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$1000(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/util/Map;

    move-result-object v11

    invoke-static {v9, v10, v11}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$1100(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;Ljava/net/HttpURLConnection;Ljava/util/Map;)V

    .line 283
    iget-object v9, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-static {v9}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$700(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/net/HttpURLConnection;

    move-result-object v9

    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->connect()V
    :try_end_2
    .catch Ljava/net/MalformedURLException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    .line 284
    const-wide/16 v4, 0x7530

    goto :goto_2

    .line 287
    :catch_2
    move-exception v9

    .line 288
    .local v9, "e":Ljava/io/IOException;
    invoke-virtual {v9}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_2

    .line 289
    iget-object v10, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-static {v10}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 291
    :cond_2
    iget-object v10, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-static {v10}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$700(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/net/HttpURLConnection;

    move-result-object v10

    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 293
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v10

    invoke-virtual {v10}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v2

    .line 294
    sub-long v4, v2, v0

    goto :goto_3

    .line 285
    .end local v9    # "e":Ljava/io/IOException;
    :catch_3
    move-exception v9

    .line 286
    .local v9, "e":Ljava/net/MalformedURLException;
    invoke-virtual {v9}, Ljava/net/MalformedURLException;->printStackTrace()V

    .line 295
    .end local v9    # "e":Ljava/net/MalformedURLException;
    :goto_2
    nop

    .line 297
    :goto_3
    cmp-long v9, v4, v7

    if-gez v9, :cond_3

    .line 298
    iget-object v9, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    const-wide/16 v10, 0x7d0

    invoke-static {v9, v10, v11}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$1200(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;J)V

    .line 300
    :cond_3
    cmp-long v7, v4, v7

    if-ltz v7, :cond_4

    .line 302
    new-instance v7, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    iget-object v8, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-static {v8}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$100(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/lang/StringBuffer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v8

    iget-object v9, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-static {v9}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$700(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/net/HttpURLConnection;

    move-result-object v10

    invoke-static {v9, v10}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$1300(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;Ljava/net/HttpURLConnection;)I

    move-result v9

    iget-object v10, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    .line 303
    invoke-static {v10}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$700(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/net/HttpURLConnection;

    move-result-object v11

    invoke-static {v10, v11}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$1400(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;Ljava/net/HttpURLConnection;)Ljava/util/Map;

    move-result-object v10

    iget-object v11, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-static {v11}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$700(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/net/HttpURLConnection;

    move-result-object v12

    invoke-static {v11, v12}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$1500(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;Ljava/net/HttpURLConnection;)[B

    move-result-object v11

    invoke-direct {v7, v8, v9, v10, v11}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;-><init>(Ljava/lang/String;ILjava/util/Map;[B)V

    .line 302
    return-object v7

    .line 300
    :cond_4
    goto/16 :goto_0
.end method

.method public setContext(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .line 231
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "this method can\'t run in ready state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 232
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

    .line 221
    .local p1, "headers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "this method can\'t run in ready state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 222
    return-void
.end method

.method public setNetwork(Landroid/net/Network;)V
    .locals 0
    .param p1, "network"    # Landroid/net/Network;

    .line 236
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

    .line 226
    .local p1, "params":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "this method can\'t run in ready state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 227
    return-void
.end method
