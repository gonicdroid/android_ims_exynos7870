.class Lcom/sec/internal/ims/util/httpclient/GbaHttpController$2$1;
.super Ljava/lang/Object;
.source "GbaHttpController.java"

# interfaces
.implements Lcom/sec/internal/ims/gba/GbaServiceModule$GbaCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/util/httpclient/GbaHttpController$2;->onComplete(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/util/httpclient/GbaHttpController$2;

.field final synthetic val$result:Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/util/httpclient/GbaHttpController$2;Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)V
    .locals 0
    .param p1, "this$1"    # Lcom/sec/internal/ims/util/httpclient/GbaHttpController$2;

    .line 373
    iput-object p1, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$2$1;->this$1:Lcom/sec/internal/ims/util/httpclient/GbaHttpController$2;

    iput-object p2, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$2$1;->val$result:Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Ljava/lang/String;Ljava/lang/String;ZLcom/sec/internal/ims/util/httpclient/HttpResponseParams;)V
    .locals 8
    .param p1, "btid"    # Ljava/lang/String;
    .param p2, "gbaKey"    # Ljava/lang/String;
    .param p3, "gbaUicc"    # Z
    .param p4, "gbaResult"    # Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    .line 376
    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    .line 381
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$2$1;->this$1:Lcom/sec/internal/ims/util/httpclient/GbaHttpController$2;

    iget-object v1, v0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$2;->this$0:Lcom/sec/internal/ims/util/httpclient/GbaHttpController;

    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$2$1;->this$1:Lcom/sec/internal/ims/util/httpclient/GbaHttpController$2;

    iget-object v2, v0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$2;->val$url:Ljava/net/URL;

    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$2$1;->this$1:Lcom/sec/internal/ims/util/httpclient/GbaHttpController$2;

    iget-object v3, v0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$2;->val$requestParams:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    iget-object v4, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$2$1;->val$result:Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    move-object v5, p1

    move-object v6, p2

    move v7, p3

    invoke-static/range {v1 .. v7}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->access$700(Lcom/sec/internal/ims/util/httpclient/GbaHttpController;Ljava/net/URL;Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 382
    return-void

    .line 377
    :cond_1
    :goto_0
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "sendRequestWithAuthorization:  cannot get username and password for GBA"

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 378
    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$2$1;->this$1:Lcom/sec/internal/ims/util/httpclient/GbaHttpController$2;

    iget-object v0, v0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$2;->val$requestParams:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getCallback()Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;

    move-result-object v0

    invoke-interface {v0, p4}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;->onComplete(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)V

    .line 379
    return-void
.end method

.method public onFail(Ljava/io/IOException;)V
    .locals 1
    .param p1, "arg1"    # Ljava/io/IOException;

    .line 386
    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$2$1;->this$1:Lcom/sec/internal/ims/util/httpclient/GbaHttpController$2;

    iget-object v0, v0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$2;->val$requestParams:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getCallback()Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;->onFail(Ljava/io/IOException;)V

    .line 387
    return-void
.end method
