.class Lcom/sec/internal/ims/scab/CABHttpTxn$1;
.super Ljava/lang/Object;
.source "CABHttpTxn.java"

# interfaces
.implements Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/scab/CABHttpTxn;->executeRequest(Landroid/os/Message;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/scab/CABHttpTxn;

.field final synthetic val$onComplete:Landroid/os/Message;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/scab/CABHttpTxn;Landroid/os/Message;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/scab/CABHttpTxn;

    .line 36
    iput-object p1, p0, Lcom/sec/internal/ims/scab/CABHttpTxn$1;->this$0:Lcom/sec/internal/ims/scab/CABHttpTxn;

    iput-object p2, p0, Lcom/sec/internal/ims/scab/CABHttpTxn$1;->val$onComplete:Landroid/os/Message;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)V
    .locals 2
    .param p1, "result"    # Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    .line 39
    invoke-static {}, Lcom/sec/internal/ims/scab/CABHttpTxn;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Http request completed"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 40
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABHttpTxn$1;->val$onComplete:Landroid/os/Message;

    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 41
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 42
    return-void
.end method

.method public onFail(Ljava/io/IOException;)V
    .locals 2
    .param p1, "ie"    # Ljava/io/IOException;

    .line 46
    invoke-static {}, Lcom/sec/internal/ims/scab/CABHttpTxn;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Http request failed"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 47
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABHttpTxn$1;->val$onComplete:Landroid/os/Message;

    new-instance v1, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    invoke-direct {v1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;-><init>()V

    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 48
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABHttpTxn$1;->val$onComplete:Landroid/os/Message;

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 49
    return-void
.end method
