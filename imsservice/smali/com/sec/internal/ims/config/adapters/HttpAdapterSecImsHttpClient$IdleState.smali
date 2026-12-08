.class Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$IdleState;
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
    name = "IdleState"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;)V
    .locals 0

    .line 88
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;
    .param p2, "x1"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$1;

    .line 88
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$IdleState;-><init>(Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;)V

    return-void
.end method


# virtual methods
.method public close()Z
    .locals 2

    .line 102
    sget-object v0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->LOG_TAG:Ljava/lang/String;

    const-string v1, "idle state. do nothing"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 103
    const/4 v0, 0x0

    return v0
.end method

.method public open(Ljava/lang/String;)Z
    .locals 3
    .param p1, "url"    # Ljava/lang/String;

    .line 91
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1, p1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;

    invoke-static {v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->access$200(Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;)Ljava/util/Map;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->access$300(Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;Ljava/lang/StringBuffer;Ljava/util/Map;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->access$102(Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;Ljava/lang/StringBuffer;)Ljava/lang/StringBuffer;

    .line 93
    sget-object v0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->LOG_TAG:Ljava/lang/String;

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 94
    sget-object v0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->LOG_TAG:Ljava/lang/String;

    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;

    invoke-static {v1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->access$100(Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 96
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;

    new-instance v1, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$ReadyState;

    const/4 v2, 0x0

    invoke-direct {v1, v0, v2}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$ReadyState;-><init>(Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$1;)V

    invoke-static {v0, v1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->access$402(Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$State;)Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$State;

    .line 97
    const/4 v0, 0x1

    return v0
.end method

.method public request()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;
    .locals 2

    .line 142
    sget-object v0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "this method can\'t run in idle state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 143
    const/4 v0, 0x0

    return-object v0
.end method

.method public setContext(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .line 133
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;

    invoke-static {v0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->access$702(Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;Landroid/content/Context;)Landroid/content/Context;

    .line 134
    return-void
.end method

.method public setHeaders(Ljava/util/Map;)V
    .locals 5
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

    .line 108
    .local p1, "headers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->access$600(Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 109
    if-eqz p1, :cond_3

    .line 110
    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 111
    .local v1, "key":Ljava/lang/String;
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 112
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    .line 113
    .local v2, "values":Ljava/lang/StringBuffer;
    const/4 v3, 0x0

    .local v3, "number":I
    :goto_1
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_1

    .line 114
    if-lez v3, :cond_0

    .line 115
    const-string v4, ", "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 117
    :cond_0
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 113
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 119
    .end local v3    # "number":I
    :cond_1
    iget-object v3, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;

    invoke-static {v3}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->access$600(Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;)Ljava/util/Map;

    move-result-object v3

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 121
    .end local v1    # "key":Ljava/lang/String;
    .end local v2    # "values":Ljava/lang/StringBuffer;
    :cond_2
    goto :goto_0

    .line 123
    :cond_3
    return-void
.end method

.method public setNetwork(Landroid/net/Network;)V
    .locals 0
    .param p1, "network"    # Landroid/net/Network;

    .line 138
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

    .line 127
    .local p1, "params":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->access$200(Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 128
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$IdleState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->access$200(Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 129
    return-void
.end method
