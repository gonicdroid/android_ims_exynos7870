.class Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$ReadyState$1;
.super Ljava/lang/Object;
.source "HttpAdapterSecImsHttpClient.java"

# interfaces
.implements Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$ReadyState;->request()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$ReadyState;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$ReadyState;)V
    .locals 0
    .param p1, "this$1"    # Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$ReadyState;

    .line 182
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$ReadyState$1;->this$1:Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$ReadyState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)V
    .locals 1
    .param p1, "result"    # Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    .line 185
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$ReadyState$1;->this$1:Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$ReadyState;

    iget-object v0, v0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;

    invoke-static {v0, p1}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->access$802(Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    .line 186
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$ReadyState$1;->this$1:Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$ReadyState;

    iget-object v0, v0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->access$900(Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;)V

    .line 187
    return-void
.end method

.method public onFail(Ljava/io/IOException;)V
    .locals 1
    .param p1, "ie"    # Ljava/io/IOException;

    .line 191
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 192
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$ReadyState$1;->this$1:Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$ReadyState;

    iget-object v0, v0, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;->access$900(Lcom/sec/internal/ims/config/adapters/HttpAdapterSecImsHttpClient;)V

    .line 193
    return-void
.end method
