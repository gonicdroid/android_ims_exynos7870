.class Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$IdleState;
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
    name = "IdleState"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)V
    .locals 0

    .line 125
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;
    .param p2, "x1"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$1;

    .line 125
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$IdleState;-><init>(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)V

    return-void
.end method


# virtual methods
.method public close()Z
    .locals 2

    .line 174
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "idle state. do nothing"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 175
    const/4 v0, 0x0

    return v0
.end method

.method public open(Ljava/lang/String;)Z
    .locals 6
    .param p1, "url"    # Ljava/lang/String;

    .line 128
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1, p1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-static {v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$200(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/util/Map;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$300(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;Ljava/lang/StringBuffer;Ljava/util/Map;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$102(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;Ljava/lang/StringBuffer;)Ljava/lang/StringBuffer;

    .line 130
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 131
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-static {v1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$100(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 134
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    new-instance v2, Ljava/net/URL;

    iget-object v3, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-static {v3}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$100(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$502(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;Ljava/net/URL;)Ljava/net/URL;

    .line 135
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-static {v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$500(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/net/URL;

    move-result-object v2

    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$602(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;Ljava/net/URLConnection;)Ljava/net/URLConnection;
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2

    .line 144
    nop

    .line 146
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-static {v1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$600(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/net/URLConnection;

    move-result-object v1

    instance-of v1, v1, Ljavax/net/ssl/HttpsURLConnection;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    .line 149
    :try_start_1
    const-string v1, "TLS"

    invoke-static {v1}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object v1

    .line 150
    .local v1, "sc":Ljavax/net/ssl/SSLContext;
    new-array v4, v2, [Ljavax/net/ssl/TrustManager;

    .line 151
    .local v4, "trustAllCerts":[Ljavax/net/ssl/TrustManager;
    new-instance v5, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$miTM;

    invoke-direct {v5}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$miTM;-><init>()V

    .line 152
    .local v5, "tm":Ljavax/net/ssl/TrustManager;
    aput-object v5, v4, v0

    .line 153
    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    invoke-virtual {v1, v3, v4, v0}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    .line 154
    invoke-virtual {v1}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v0
    :try_end_1
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/security/KeyManagementException; {:try_start_1 .. :try_end_1} :catch_0

    .line 159
    .end local v1    # "sc":Ljavax/net/ssl/SSLContext;
    .end local v4    # "trustAllCerts":[Ljavax/net/ssl/TrustManager;
    .end local v5    # "tm":Ljavax/net/ssl/TrustManager;
    .local v0, "socketFactory":Ljavax/net/ssl/SSLSocketFactory;
    nop

    .line 160
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-static {v1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v4, "set TLS for HTTPS"

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 161
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-static {v1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$600(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/net/URLConnection;

    move-result-object v1

    check-cast v1, Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v1, v0}, Ljavax/net/ssl/HttpsURLConnection;->setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    .line 162
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-static {v1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$600(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/net/URLConnection;

    move-result-object v1

    check-cast v1, Ljavax/net/ssl/HttpsURLConnection;

    sget-object v4, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->DO_NOT_VERIFY:Ljavax/net/ssl/HostnameVerifier;

    invoke-virtual {v1, v4}, Ljavax/net/ssl/HttpsURLConnection;->setHostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)V

    .line 163
    .end local v0    # "socketFactory":Ljavax/net/ssl/SSLSocketFactory;
    goto :goto_0

    .line 157
    :catch_0
    move-exception v0

    .line 158
    .local v0, "e":Ljava/security/KeyManagementException;
    new-instance v1, Ljava/lang/Error;

    invoke-direct {v1, v0}, Ljava/lang/Error;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 155
    .end local v0    # "e":Ljava/security/KeyManagementException;
    :catch_1
    move-exception v0

    .line 156
    .local v0, "e":Ljava/security/NoSuchAlgorithmException;
    new-instance v1, Ljava/lang/Error;

    invoke-direct {v1, v0}, Ljava/lang/Error;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 164
    .end local v0    # "e":Ljava/security/NoSuchAlgorithmException;
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "remove old cookies for HTTP request"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 165
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->removeOldCookies()V

    .line 167
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$600(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/net/URLConnection;

    move-result-object v1

    check-cast v1, Ljava/net/HttpURLConnection;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$702(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;Ljava/net/HttpURLConnection;)Ljava/net/HttpURLConnection;

    .line 168
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    new-instance v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$ReadyState;

    invoke-direct {v1, v0, v3}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$ReadyState;-><init>(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$1;)V

    invoke-static {v0, v1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$802(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$State;)Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$State;

    .line 169
    return v2

    .line 140
    :catch_2
    move-exception v1

    .line 141
    .local v1, "e":Ljava/io/IOException;
    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-static {v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "can open connection"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 142
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    .line 143
    return v0

    .line 136
    .end local v1    # "e":Ljava/io/IOException;
    :catch_3
    move-exception v1

    .line 137
    .local v1, "e":Ljava/net/MalformedURLException;
    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-static {v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "wrong url"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 138
    invoke-virtual {v1}, Ljava/net/MalformedURLException;->printStackTrace()V

    .line 139
    return v0
.end method

.method public request()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;
    .locals 2

    .line 200
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "this method can\'t run in idle state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 201
    const/4 v0, 0x0

    return-object v0
.end method

.method public setContext(Landroid/content/Context;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;

    .line 192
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

    .line 180
    .local p1, "headers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$1000(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 181
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$1000(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 182
    return-void
.end method

.method public setNetwork(Landroid/net/Network;)V
    .locals 0
    .param p1, "network"    # Landroid/net/Network;

    .line 196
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

    .line 186
    .local p1, "params":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$200(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 187
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;->access$200(Lcom/sec/internal/ims/config/adapters/HttpAdapterCmcc;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 188
    return-void
.end method
