.class Lcom/sec/internal/ims/euc/EucModule$2;
.super Ljava/lang/Object;
.source "EucModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/euc/EucModule;->handleEucTestSendResponse(Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/euc/EucModule;

.field final synthetic val$callback:Lcom/sec/internal/ims/euc/snf/IEucStoreAndForward$IResponseCallback;

.field final synthetic val$data:Lcom/sec/internal/ims/euc/data/IEucData;

.field final synthetic val$pin:Ljava/lang/String;

.field final synthetic val$response:Lcom/sec/internal/ims/euc/data/EucResponseData$Response;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/euc/EucModule;Ljava/lang/String;Lcom/sec/internal/ims/euc/data/IEucData;Lcom/sec/internal/ims/euc/data/EucResponseData$Response;Lcom/sec/internal/ims/euc/snf/IEucStoreAndForward$IResponseCallback;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/euc/EucModule;

    .line 277
    iput-object p1, p0, Lcom/sec/internal/ims/euc/EucModule$2;->this$0:Lcom/sec/internal/ims/euc/EucModule;

    iput-object p2, p0, Lcom/sec/internal/ims/euc/EucModule$2;->val$pin:Ljava/lang/String;

    iput-object p3, p0, Lcom/sec/internal/ims/euc/EucModule$2;->val$data:Lcom/sec/internal/ims/euc/data/IEucData;

    iput-object p4, p0, Lcom/sec/internal/ims/euc/EucModule$2;->val$response:Lcom/sec/internal/ims/euc/data/EucResponseData$Response;

    iput-object p5, p0, Lcom/sec/internal/ims/euc/EucModule$2;->val$callback:Lcom/sec/internal/ims/euc/snf/IEucStoreAndForward$IResponseCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 280
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule$2;->val$pin:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 281
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule$2;->this$0:Lcom/sec/internal/ims/euc/EucModule;

    invoke-static {v0}, Lcom/sec/internal/ims/euc/EucModule;->access$100(Lcom/sec/internal/ims/euc/EucModule;)Lcom/sec/internal/ims/euc/snf/IEucStoreAndForward;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/euc/EucModule$2;->val$data:Lcom/sec/internal/ims/euc/data/IEucData;

    iget-object v2, p0, Lcom/sec/internal/ims/euc/EucModule$2;->val$response:Lcom/sec/internal/ims/euc/data/EucResponseData$Response;

    iget-object v3, p0, Lcom/sec/internal/ims/euc/EucModule$2;->val$pin:Ljava/lang/String;

    iget-object v4, p0, Lcom/sec/internal/ims/euc/EucModule$2;->val$callback:Lcom/sec/internal/ims/euc/snf/IEucStoreAndForward$IResponseCallback;

    invoke-interface {v0, v1, v2, v3, v4}, Lcom/sec/internal/ims/euc/snf/IEucStoreAndForward;->sendResponse(Lcom/sec/internal/ims/euc/data/IEucData;Lcom/sec/internal/ims/euc/data/EucResponseData$Response;Ljava/lang/String;Lcom/sec/internal/ims/euc/snf/IEucStoreAndForward$IResponseCallback;)Lcom/sec/internal/ims/euc/snf/IEucStoreAndForward$IResponseHandle;

    goto :goto_0

    .line 283
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule$2;->this$0:Lcom/sec/internal/ims/euc/EucModule;

    invoke-static {v0}, Lcom/sec/internal/ims/euc/EucModule;->access$100(Lcom/sec/internal/ims/euc/EucModule;)Lcom/sec/internal/ims/euc/snf/IEucStoreAndForward;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/euc/EucModule$2;->val$data:Lcom/sec/internal/ims/euc/data/IEucData;

    iget-object v2, p0, Lcom/sec/internal/ims/euc/EucModule$2;->val$response:Lcom/sec/internal/ims/euc/data/EucResponseData$Response;

    iget-object v3, p0, Lcom/sec/internal/ims/euc/EucModule$2;->val$callback:Lcom/sec/internal/ims/euc/snf/IEucStoreAndForward$IResponseCallback;

    invoke-interface {v0, v1, v2, v3}, Lcom/sec/internal/ims/euc/snf/IEucStoreAndForward;->sendResponse(Lcom/sec/internal/ims/euc/data/IEucData;Lcom/sec/internal/ims/euc/data/EucResponseData$Response;Lcom/sec/internal/ims/euc/snf/IEucStoreAndForward$IResponseCallback;)Lcom/sec/internal/ims/euc/snf/IEucStoreAndForward$IResponseHandle;

    .line 285
    :goto_0
    return-void
.end method
