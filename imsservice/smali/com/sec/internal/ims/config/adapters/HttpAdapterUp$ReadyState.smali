.class Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$ReadyState;
.super Ljava/lang/Object;
.source "HttpAdapterUp.java"

# interfaces
.implements Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$State;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ReadyState"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;)V
    .locals 0

    .line 216
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;
    .param p2, "x1"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$1;

    .line 216
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$ReadyState;-><init>(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;)V

    return-void
.end method


# virtual methods
.method public close()Z
    .locals 3

    .line 225
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->access$900(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;)Ljava/net/HttpURLConnection;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 226
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;

    new-instance v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$IdleState;

    const/4 v2, 0x0

    invoke-direct {v1, v0, v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$IdleState;-><init>(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$1;)V

    invoke-static {v0, v1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->access$1002(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$State;)Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$State;

    .line 227
    const/4 v0, 0x1

    return v0
.end method

.method public open(Ljava/lang/String;)Z
    .locals 2
    .param p1, "url"    # Ljava/lang/String;

    .line 219
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "ready state. do nothing"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 220
    const/4 v0, 0x0

    return v0
.end method

.method public request()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;
    .locals 7

    .line 252
    invoke-static {}, Landroid/os/Process;->myTid()I

    move-result v0

    .line 253
    .local v0, "threadId":I
    invoke-static {v0}, Landroid/net/TrafficStats;->setThreadStatsTag(I)V

    .line 256
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;

    invoke-static {v1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->access$900(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;)Ljava/net/HttpURLConnection;

    move-result-object v1

    const/16 v2, 0x7530

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 257
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;

    invoke-static {v1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->access$900(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;)Ljava/net/HttpURLConnection;

    move-result-object v1

    const v2, 0xea60

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 258
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;

    invoke-static {v1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->access$900(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;)Ljava/net/HttpURLConnection;

    move-result-object v1

    const-string v2, "GET"

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 259
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;

    invoke-static {v1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->access$900(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;)Ljava/net/HttpURLConnection;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setChunkedStreamingMode(I)V

    .line 260
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;

    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;

    invoke-static {v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->access$900(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;)Ljava/net/HttpURLConnection;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;

    invoke-static {v3}, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->access$1200(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;)Ljava/util/Map;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->access$1300(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;Ljava/net/HttpURLConnection;Ljava/util/Map;)V

    .line 261
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;

    invoke-static {v1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->access$900(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;)Ljava/net/HttpURLConnection;

    move-result-object v1

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->connect()V
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 264
    :catch_0
    move-exception v1

    .line 265
    .local v1, "e":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 266
    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;

    invoke-static {v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 268
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;

    invoke-static {v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->access$900(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;)Ljava/net/HttpURLConnection;

    move-result-object v2

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_1

    .line 262
    .end local v1    # "e":Ljava/io/IOException;
    :catch_1
    move-exception v1

    .line 263
    .local v1, "e":Ljava/net/MalformedURLException;
    invoke-virtual {v1}, Ljava/net/MalformedURLException;->printStackTrace()V

    .line 269
    .end local v1    # "e":Ljava/net/MalformedURLException;
    :goto_0
    nop

    .line 270
    :goto_1
    new-instance v1, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;

    invoke-static {v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->access$100(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;

    invoke-static {v3}, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->access$900(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;)Ljava/net/HttpURLConnection;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->access$1400(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;Ljava/net/HttpURLConnection;)I

    move-result v3

    iget-object v4, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;

    .line 271
    invoke-static {v4}, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->access$900(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;)Ljava/net/HttpURLConnection;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->access$1500(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;Ljava/net/HttpURLConnection;)Ljava/util/Map;

    move-result-object v4

    iget-object v5, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;

    invoke-static {v5}, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->access$900(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;)Ljava/net/HttpURLConnection;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->access$1600(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;Ljava/net/HttpURLConnection;)[B

    move-result-object v5

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;-><init>(Ljava/lang/String;ILjava/util/Map;[B)V

    .line 270
    return-object v1
.end method

.method public setContext(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .line 242
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "this method can\'t run in ready state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 243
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

    .line 232
    .local p1, "headers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "this method can\'t run in ready state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 233
    return-void
.end method

.method public setNetwork(Landroid/net/Network;)V
    .locals 2
    .param p1, "network"    # Landroid/net/Network;

    .line 247
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "this method can\'t run in ready state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 248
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

    .line 237
    .local p1, "params":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;->access$400(Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "this method can\'t run in ready state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 238
    return-void
.end method
