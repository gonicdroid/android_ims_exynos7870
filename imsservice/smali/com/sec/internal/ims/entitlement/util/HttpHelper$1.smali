.class Lcom/sec/internal/ims/entitlement/util/HttpHelper$1;
.super Ljava/lang/Object;
.source "HttpHelper.java"

# interfaces
.implements Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/entitlement/util/HttpHelper;->buildHttpRequestCallback(Landroid/os/Message;)Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/entitlement/util/HttpHelper;

.field final synthetic val$OnComplete:Landroid/os/Message;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/entitlement/util/HttpHelper;Landroid/os/Message;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/entitlement/util/HttpHelper;

    .line 107
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/util/HttpHelper$1;->this$0:Lcom/sec/internal/ims/entitlement/util/HttpHelper;

    iput-object p2, p0, Lcom/sec/internal/ims/entitlement/util/HttpHelper$1;->val$OnComplete:Landroid/os/Message;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)V
    .locals 2
    .param p1, "result"    # Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    .line 110
    invoke-static {}, Lcom/sec/internal/ims/entitlement/util/HttpHelper;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Http request 200 ok"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 111
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/util/HttpHelper$1;->val$OnComplete:Landroid/os/Message;

    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 112
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 113
    return-void
.end method

.method public onFail(Ljava/io/IOException;)V
    .locals 2
    .param p1, "ie"    # Ljava/io/IOException;

    .line 117
    invoke-static {}, Lcom/sec/internal/ims/entitlement/util/HttpHelper;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Http request failed"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 118
    new-instance v0, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;-><init>()V

    .line 119
    .local v0, "result":Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;
    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->setStatusReason(Ljava/lang/String;)V

    .line 120
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/util/HttpHelper$1;->val$OnComplete:Landroid/os/Message;

    iput-object v0, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 121
    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    .line 122
    return-void
.end method
