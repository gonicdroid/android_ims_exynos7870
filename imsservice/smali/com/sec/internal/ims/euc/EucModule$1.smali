.class Lcom/sec/internal/ims/euc/EucModule$1;
.super Ljava/lang/Object;
.source "EucModule.java"

# interfaces
.implements Lcom/sec/internal/ims/euc/snf/IEucStoreAndForward$IResponseCallback;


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

.field final synthetic val$data:Lcom/sec/internal/ims/euc/data/IEucData;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/euc/EucModule;Lcom/sec/internal/ims/euc/data/IEucData;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/euc/EucModule;

    .line 269
    iput-object p1, p0, Lcom/sec/internal/ims/euc/EucModule$1;->this$0:Lcom/sec/internal/ims/euc/EucModule;

    iput-object p2, p0, Lcom/sec/internal/ims/euc/EucModule$1;->val$data:Lcom/sec/internal/ims/euc/data/IEucData;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onStatus(Lcom/sec/internal/ims/euc/data/EucSendResponseStatus;)V
    .locals 3
    .param p1, "status"    # Lcom/sec/internal/ims/euc/data/EucSendResponseStatus;

    .line 272
    invoke-static {}, Lcom/sec/internal/ims/euc/EucModule;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Test send response request key="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/euc/EucModule$1;->val$data:Lcom/sec/internal/ims/euc/data/IEucData;

    invoke-interface {v2}, Lcom/sec/internal/ims/euc/data/IEucData;->getKey()Lcom/sec/internal/ims/euc/data/EucMessageKey;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", send response status="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 274
    return-void
.end method
