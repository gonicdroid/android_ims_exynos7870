.class Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$IdleState;
.super Ljava/lang/Object;
.source "HttpAdapterSec.java"

# interfaces
.implements Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$State;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "IdleState"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;)V
    .locals 0

    .line 128
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;
    .param p2, "x1"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$1;

    .line 128
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$IdleState;-><init>(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;)V

    return-void
.end method


# virtual methods
.method public close()Z
    .locals 2

    .line 180
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "idle state. do nothing"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 181
    const/4 v0, 0x0

    return v0
.end method

.method public open(Ljava/lang/String;)Z
    .locals 4
    .param p1, "url"    # Ljava/lang/String;

    .line 131
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1, p1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;

    invoke-static {v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->access$200(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;)Ljava/util/Map;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->access$300(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;Ljava/lang/StringBuffer;Ljava/util/Map;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->access$102(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;Ljava/lang/StringBuffer;)Ljava/lang/StringBuffer;

    .line 133
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 134
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;

    invoke-static {v1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->access$100(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 137
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;

    new-instance v2, Ljava/net/URL;

    iget-object v3, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;

    invoke-static {v3}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->access$100(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->access$502(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;Ljava/net/URL;)Ljava/net/URL;

    .line 139
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;

    invoke-static {v1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->access$600(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;)Landroid/net/Network;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 140
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;

    invoke-static {v1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "network openConnection"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 141
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;

    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;

    invoke-static {v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->access$600(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;)Landroid/net/Network;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;

    invoke-static {v3}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->access$500(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;)Ljava/net/URL;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/net/Network;->openConnection(Ljava/net/URL;)Ljava/net/URLConnection;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->access$702(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;Ljava/net/URLConnection;)Ljava/net/URLConnection;

    goto :goto_0

    .line 143
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;

    invoke-static {v1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;)Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "url openConnection"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 144
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;

    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;

    invoke-static {v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->access$500(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;)Ljava/net/URL;

    move-result-object v2

    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->access$702(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;Ljava/net/URLConnection;)Ljava/net/URLConnection;
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2

    .line 154
    :goto_0
    nop

    .line 156
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->access$700(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;)Ljava/net/URLConnection;

    move-result-object v0

    instance-of v0, v0, Ljavax/net/ssl/HttpsURLConnection;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 159
    :try_start_1
    const-string v0, "TLS"

    invoke-static {v0}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object v0

    .line 160
    .local v0, "sc":Ljavax/net/ssl/SSLContext;
    invoke-virtual {v0, v1, v1, v1}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    .line 161
    invoke-virtual {v0}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v2
    :try_end_1
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/security/KeyManagementException; {:try_start_1 .. :try_end_1} :catch_0

    move-object v0, v2

    .line 166
    .local v0, "socketFactory":Ljavax/net/ssl/SSLSocketFactory;
    nop

    .line 167
    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;

    invoke-static {v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "set TLS for HTTPS"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;

    invoke-static {v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->access$700(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;)Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v2, v0}, Ljavax/net/ssl/HttpsURLConnection;->setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    .line 169
    .end local v0    # "socketFactory":Ljavax/net/ssl/SSLSocketFactory;
    goto :goto_1

    .line 164
    :catch_0
    move-exception v0

    .line 165
    .local v0, "e":Ljava/security/KeyManagementException;
    new-instance v1, Ljava/lang/Error;

    invoke-direct {v1, v0}, Ljava/lang/Error;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 162
    .end local v0    # "e":Ljava/security/KeyManagementException;
    :catch_1
    move-exception v0

    .line 163
    .local v0, "e":Ljava/security/NoSuchAlgorithmException;
    new-instance v1, Ljava/lang/Error;

    invoke-direct {v1, v0}, Ljava/lang/Error;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 170
    .end local v0    # "e":Ljava/security/NoSuchAlgorithmException;
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v2, "remove old cookies for HTTP request"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 171
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->removeOldCookies()V

    .line 173
    :goto_1
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->access$700(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;)Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;

    invoke-static {v0, v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->access$802(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;Ljava/net/HttpURLConnection;)Ljava/net/HttpURLConnection;

    .line 174
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;

    new-instance v2, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$ReadyState;

    invoke-direct {v2, v0, v1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$ReadyState;-><init>(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$1;)V

    invoke-static {v0, v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->access$902(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$State;)Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$State;

    .line 175
    const/4 v0, 0x1

    return v0

    .line 150
    :catch_2
    move-exception v1

    .line 151
    .local v1, "e":Ljava/io/IOException;
    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;

    invoke-static {v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "can open connection"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 152
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    .line 153
    return v0

    .line 146
    .end local v1    # "e":Ljava/io/IOException;
    :catch_3
    move-exception v1

    .line 147
    .local v1, "e":Ljava/net/MalformedURLException;
    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;

    invoke-static {v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "wrong url"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 148
    invoke-virtual {v1}, Ljava/net/MalformedURLException;->printStackTrace()V

    .line 149
    return v0
.end method

.method public request()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;
    .locals 2

    .line 207
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "this method can\'t run in idle state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 208
    const/4 v0, 0x0

    return-object v0
.end method

.method public setContext(Landroid/content/Context;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;

    .line 198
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

    .line 186
    .local p1, "headers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->access$1100(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 187
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->access$1100(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 188
    return-void
.end method

.method public setNetwork(Landroid/net/Network;)V
    .locals 1
    .param p1, "network"    # Landroid/net/Network;

    .line 202
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;

    invoke-static {v0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->access$602(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;Landroid/net/Network;)Landroid/net/Network;

    .line 203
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

    .line 192
    .local p1, "params":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->access$200(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 193
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;->access$200(Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 194
    return-void
.end method
