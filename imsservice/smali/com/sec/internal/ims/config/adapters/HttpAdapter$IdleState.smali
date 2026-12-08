.class Lcom/sec/internal/ims/config/adapters/HttpAdapter$IdleState;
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
    name = "IdleState"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)V
    .locals 0

    .line 204
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/config/adapters/HttpAdapter;Lcom/sec/internal/ims/config/adapters/HttpAdapter$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapter;
    .param p2, "x1"    # Lcom/sec/internal/ims/config/adapters/HttpAdapter$1;

    .line 204
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapter$IdleState;-><init>(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)V

    return-void
.end method


# virtual methods
.method public close()Z
    .locals 2

    .line 253
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "idle state. do nothing"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 254
    const/4 v0, 0x0

    return v0
.end method

.method public open(Ljava/lang/String;)Z
    .locals 4
    .param p1, "url"    # Ljava/lang/String;

    .line 207
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1, p1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$200(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Ljava/util/Map;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$300(Lcom/sec/internal/ims/config/adapters/HttpAdapter;Ljava/lang/StringBuffer;Ljava/util/Map;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$102(Lcom/sec/internal/ims/config/adapters/HttpAdapter;Ljava/lang/StringBuffer;)Ljava/lang/StringBuffer;

    .line 209
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 210
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v1}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$100(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 213
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    new-instance v2, Ljava/net/URL;

    iget-object v3, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v3}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$100(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$502(Lcom/sec/internal/ims/config/adapters/HttpAdapter;Ljava/net/URL;)Ljava/net/URL;

    .line 214
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v1}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$600(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Landroid/net/Network;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 215
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$600(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Landroid/net/Network;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v3}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$500(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Ljava/net/URL;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/net/Network;->openConnection(Ljava/net/URL;)Ljava/net/URLConnection;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$702(Lcom/sec/internal/ims/config/adapters/HttpAdapter;Ljava/net/URLConnection;)Ljava/net/URLConnection;

    goto :goto_0

    .line 217
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$500(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Ljava/net/URL;

    move-result-object v2

    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$702(Lcom/sec/internal/ims/config/adapters/HttpAdapter;Ljava/net/URLConnection;)Ljava/net/URLConnection;
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2

    .line 227
    :goto_0
    nop

    .line 229
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$700(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Ljava/net/URLConnection;

    move-result-object v0

    instance-of v0, v0, Ljavax/net/ssl/HttpsURLConnection;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 232
    :try_start_1
    const-string v0, "TLS"

    invoke-static {v0}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object v0

    .line 233
    .local v0, "sc":Ljavax/net/ssl/SSLContext;
    invoke-virtual {v0, v1, v1, v1}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    .line 234
    invoke-virtual {v0}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v2
    :try_end_1
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/security/KeyManagementException; {:try_start_1 .. :try_end_1} :catch_0

    move-object v0, v2

    .line 239
    .local v0, "socketFactory":Ljavax/net/ssl/SSLSocketFactory;
    nop

    .line 240
    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "set TLS for HTTPS"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 241
    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$700(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v2, v0}, Ljavax/net/ssl/HttpsURLConnection;->setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    .line 242
    .end local v0    # "socketFactory":Ljavax/net/ssl/SSLSocketFactory;
    goto :goto_1

    .line 237
    :catch_0
    move-exception v0

    .line 238
    .local v0, "e":Ljava/security/KeyManagementException;
    new-instance v1, Ljava/lang/Error;

    invoke-direct {v1, v0}, Ljava/lang/Error;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 235
    .end local v0    # "e":Ljava/security/KeyManagementException;
    :catch_1
    move-exception v0

    .line 236
    .local v0, "e":Ljava/security/NoSuchAlgorithmException;
    new-instance v1, Ljava/lang/Error;

    invoke-direct {v1, v0}, Ljava/lang/Error;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 243
    .end local v0    # "e":Ljava/security/NoSuchAlgorithmException;
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v2, "remove old cookies for HTTP request"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 244
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->removeOldCookies()V

    .line 246
    :goto_1
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$700(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;

    invoke-static {v0, v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$802(Lcom/sec/internal/ims/config/adapters/HttpAdapter;Ljava/net/HttpURLConnection;)Ljava/net/HttpURLConnection;

    .line 247
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    new-instance v2, Lcom/sec/internal/ims/config/adapters/HttpAdapter$ReadyState;

    invoke-direct {v2, v0, v1}, Lcom/sec/internal/ims/config/adapters/HttpAdapter$ReadyState;-><init>(Lcom/sec/internal/ims/config/adapters/HttpAdapter;Lcom/sec/internal/ims/config/adapters/HttpAdapter$1;)V

    invoke-static {v0, v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$902(Lcom/sec/internal/ims/config/adapters/HttpAdapter;Lcom/sec/internal/ims/config/adapters/HttpAdapter$State;)Lcom/sec/internal/ims/config/adapters/HttpAdapter$State;

    .line 248
    const/4 v0, 0x1

    return v0

    .line 223
    :catch_2
    move-exception v1

    .line 224
    .local v1, "e":Ljava/io/IOException;
    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "can open connection"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 225
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    .line 226
    return v0

    .line 219
    .end local v1    # "e":Ljava/io/IOException;
    :catch_3
    move-exception v1

    .line 220
    .local v1, "e":Ljava/net/MalformedURLException;
    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "wrong url"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 221
    invoke-virtual {v1}, Ljava/net/MalformedURLException;->printStackTrace()V

    .line 222
    return v0
.end method

.method public request()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;
    .locals 2

    .line 281
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "this method can\'t run in idle state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 282
    const/4 v0, 0x0

    return-object v0
.end method

.method public setContext(Landroid/content/Context;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;

    .line 271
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

    .line 259
    .local p1, "headers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$1100(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 260
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$1100(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 261
    return-void
.end method

.method public setNetwork(Landroid/net/Network;)V
    .locals 3
    .param p1, "network"    # Landroid/net/Network;

    .line 275
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setNetwork: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 276
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$602(Lcom/sec/internal/ims/config/adapters/HttpAdapter;Landroid/net/Network;)Landroid/net/Network;

    .line 277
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

    .line 265
    .local p1, "params":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$200(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 266
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapter$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;->access$200(Lcom/sec/internal/ims/config/adapters/HttpAdapter;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 267
    return-void
.end method
