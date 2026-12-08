.class Lcom/sec/internal/ims/volte2/util/ImsMediaController$3;
.super Ljava/lang/Object;
.source "ImsMediaController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/volte2/util/ImsMediaController;->onImsMediaEvent(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/volte2/util/ImsMediaController;

.field final synthetic val$sessionId:I


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/volte2/util/ImsMediaController;I)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/volte2/util/ImsMediaController;

    .line 1362
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController$3;->this$0:Lcom/sec/internal/ims/volte2/util/ImsMediaController;

    iput p2, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController$3;->val$sessionId:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1365
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController$3;->this$0:Lcom/sec/internal/ims/volte2/util/ImsMediaController;

    iget v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController$3;->val$sessionId:I

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->startCameraForActiveExcept(I)V

    .line 1366
    return-void
.end method
