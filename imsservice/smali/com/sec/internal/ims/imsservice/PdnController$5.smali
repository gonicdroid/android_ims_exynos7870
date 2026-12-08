.class Lcom/sec/internal/ims/imsservice/PdnController$5;
.super Ljava/lang/Object;
.source "PdnController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/imsservice/PdnController;->requestNetwork(IILcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/imsservice/PdnController;

.field final synthetic val$callback:Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;

.field final synthetic val$listener:Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;

.field final synthetic val$networkType:I


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/imsservice/PdnController;Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;ILcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/imsservice/PdnController;

    .line 1341
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/PdnController$5;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    iput-object p2, p0, Lcom/sec/internal/ims/imsservice/PdnController$5;->val$listener:Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;

    iput p3, p0, Lcom/sec/internal/ims/imsservice/PdnController$5;->val$networkType:I

    iput-object p4, p0, Lcom/sec/internal/ims/imsservice/PdnController$5;->val$callback:Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1345
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$5;->val$listener:Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/PdnController$5;->val$networkType:I

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/PdnController$5;->val$callback:Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->access$1600(Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;)Landroid/net/Network;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;->onConnected(ILandroid/net/Network;)V

    .line 1347
    return-void
.end method
