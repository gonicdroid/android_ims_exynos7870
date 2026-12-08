.class Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$ReadyState;
.super Ljava/lang/Object;
.source "HttpAdapterSecImsHttpClient.java"

# interfaces
.implements Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$State;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ReadyState"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;)V
    .locals 0

    .line 147
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;
    .param p2, "x1"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$1;

    .line 147
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$ReadyState;-><init>(Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;)V

    return-void
.end method


# virtual methods
.method public close()Z
    .locals 3

    .line 156
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;

    new-instance v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$IdleState;

    const/4 v2, 0x0

    invoke-direct {v1, v0, v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$IdleState;-><init>(Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$1;)V

    invoke-static {v0, v1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->access$402(Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$State;)Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$State;

    .line 157
    const/4 v0, 0x1

    return v0
.end method

.method public open(Ljava/lang/String;)Z
    .locals 2
    .param p1, "url"    # Ljava/lang/String;

    .line 150
    sget-object v0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "ready state. do nothing"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 151
    const/4 v0, 0x0

    return v0
.end method

.method public request()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;
    .locals 7

    .line 181
    new-instance v0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$ReadyState$1;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$ReadyState$1;-><init>(Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$ReadyState;)V

    .line 196
    .local v0, "callback":Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;
    new-instance v1, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    sget-object v2, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;->GET:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    iget-object v3, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;

    .line 197
    invoke-static {v3}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->access$100(Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;

    invoke-static {v4}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->access$600(Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;)Ljava/util/Map;

    move-result-object v4

    invoke-direct {v1, v2, v3, v4, v0}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;-><init>(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;Ljava/lang/String;Ljava/util/Map;Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;)V

    .line 198
    .local v1, "requestParams":Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;
    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;

    invoke-static {v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->access$700(Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->setContext(Landroid/content/Context;)V

    .line 199
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->setFollowRedirects(Z)V

    .line 201
    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->access$802(Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    .line 202
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->getInstance()Lcom/sec/internal/ims/util/httpclient/GbaHttpController;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->execute(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V

    .line 203
    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;

    const/16 v4, 0x1e

    invoke-static {v2, v4}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->access$1000(Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;I)V

    .line 205
    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;

    invoke-static {v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->access$800(Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;)Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 206
    new-instance v2, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    iget-object v3, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;

    invoke-static {v3}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->access$100(Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;

    invoke-static {v4}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->access$800(Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;)Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getStatusCode()I

    move-result v4

    iget-object v5, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;

    .line 207
    invoke-static {v5}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->access$800(Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;)Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getHeaders()Ljava/util/Map;

    move-result-object v5

    iget-object v6, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;

    .line 208
    invoke-static {v6}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->access$800(Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;)Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getDataBinary()[B

    move-result-object v6

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;-><init>(Ljava/lang/String;ILjava/util/Map;[B)V

    .line 206
    return-object v2

    .line 210
    :cond_0
    new-instance v2, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    iget-object v4, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;

    invoke-static {v4}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->access$100(Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, -0x1

    invoke-direct {v2, v4, v5, v3, v3}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;-><init>(Ljava/lang/String;ILjava/util/Map;[B)V

    return-object v2
.end method

.method public setContext(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .line 172
    sget-object v0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "this method can\'t run in ready state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 173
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

    .line 162
    .local p1, "headers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    sget-object v0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "this method can\'t run in ready state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 163
    return-void
.end method

.method public setNetwork(Landroid/net/Network;)V
    .locals 0
    .param p1, "network"    # Landroid/net/Network;

    .line 177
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

    .line 167
    .local p1, "params":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    sget-object v0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "this method can\'t run in ready state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    return-void
.end method
