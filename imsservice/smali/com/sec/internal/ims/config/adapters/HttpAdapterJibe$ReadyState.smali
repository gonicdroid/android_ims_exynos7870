.class Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe$ReadyState;
.super Ljava/lang/Object;
.source "HttpAdapterJibe.java"

# interfaces
.implements Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe$State;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ReadyState"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;)V
    .locals 0

    .line 207
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;
    .param p2, "x1"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe$1;

    .line 207
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe$ReadyState;-><init>(Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;)V

    return-void
.end method


# virtual methods
.method public close()Z
    .locals 3

    .line 216
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;->access$800(Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;)Ljava/net/HttpURLConnection;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 217
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;

    new-instance v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe$IdleState;

    const/4 v2, 0x0

    invoke-direct {v1, v0, v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe$IdleState;-><init>(Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe$1;)V

    invoke-static {v0, v1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;->access$902(Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe$State;)Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe$State;

    .line 218
    const/4 v0, 0x1

    return v0
.end method

.method public open(Ljava/lang/String;)Z
    .locals 2
    .param p1, "url"    # Ljava/lang/String;

    .line 210
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "ready state. do nothing"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 211
    const/4 v0, 0x0

    return v0
.end method

.method public request()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;
    .locals 7

    .line 243
    invoke-static {}, Landroid/os/Process;->myTid()I

    move-result v0

    .line 244
    .local v0, "threadId":I
    invoke-static {v0}, Landroid/net/TrafficStats;->setThreadStatsTag(I)V

    .line 247
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;

    invoke-static {v1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;->access$800(Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;)Ljava/net/HttpURLConnection;

    move-result-object v1

    const/16 v2, 0x7530

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 248
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;

    invoke-static {v1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;->access$800(Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;)Ljava/net/HttpURLConnection;

    move-result-object v1

    const v2, 0xea60

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 249
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;

    invoke-static {v1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;->access$800(Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;)Ljava/net/HttpURLConnection;

    move-result-object v1

    const-string v2, "GET"

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 250
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;

    invoke-static {v1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;->access$800(Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;)Ljava/net/HttpURLConnection;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setChunkedStreamingMode(I)V

    .line 251
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;

    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;

    invoke-static {v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;->access$800(Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;)Ljava/net/HttpURLConnection;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;

    invoke-static {v3}, Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;->access$1100(Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;)Ljava/util/Map;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;->access$1200(Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;Ljava/net/HttpURLConnection;Ljava/util/Map;)V

    .line 252
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;

    invoke-static {v1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;->access$800(Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;)Ljava/net/HttpURLConnection;

    move-result-object v1

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->connect()V
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 255
    :catch_0
    move-exception v1

    .line 256
    .local v1, "e":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 257
    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;

    invoke-static {v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 259
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;

    invoke-static {v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;->access$800(Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;)Ljava/net/HttpURLConnection;

    move-result-object v2

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_1

    .line 253
    .end local v1    # "e":Ljava/io/IOException;
    :catch_1
    move-exception v1

    .line 254
    .local v1, "e":Ljava/net/MalformedURLException;
    invoke-virtual {v1}, Ljava/net/MalformedURLException;->printStackTrace()V

    .line 260
    .end local v1    # "e":Ljava/net/MalformedURLException;
    :goto_0
    nop

    .line 261
    :goto_1
    new-instance v1, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;

    invoke-static {v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;->access$100(Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;

    invoke-static {v3}, Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;->access$800(Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;)Ljava/net/HttpURLConnection;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;->access$1300(Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;Ljava/net/HttpURLConnection;)I

    move-result v3

    iget-object v4, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;

    .line 262
    invoke-static {v4}, Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;->access$800(Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;)Ljava/net/HttpURLConnection;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;->access$1400(Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;Ljava/net/HttpURLConnection;)Ljava/util/Map;

    move-result-object v4

    iget-object v5, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;

    invoke-static {v5}, Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;->access$800(Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;)Ljava/net/HttpURLConnection;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;->access$1500(Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;Ljava/net/HttpURLConnection;)[B

    move-result-object v5

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;-><init>(Ljava/lang/String;ILjava/util/Map;[B)V

    .line 261
    return-object v1
.end method

.method public setContext(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .line 233
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "this method can\'t run in ready state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 234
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

    .line 223
    .local p1, "headers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "this method can\'t run in ready state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 224
    return-void
.end method

.method public setNetwork(Landroid/net/Network;)V
    .locals 2
    .param p1, "network"    # Landroid/net/Network;

    .line 238
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "this method can\'t run in ready state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 239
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

    .line 228
    .local p1, "params":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapterJibe;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "this method can\'t run in ready state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 229
    return-void
.end method
