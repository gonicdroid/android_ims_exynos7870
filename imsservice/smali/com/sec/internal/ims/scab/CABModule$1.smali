.class Lcom/sec/internal/ims/scab/CABModule$1;
.super Ljava/lang/Object;
.source "CABModule.java"

# interfaces
.implements Lcom/sec/ims/scab/CABManager$CABServiceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/scab/CABModule;->onProfileReady()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/scab/CABModule;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/scab/CABModule;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/scab/CABModule;

    .line 94
    iput-object p1, p0, Lcom/sec/internal/ims/scab/CABModule$1;->this$0:Lcom/sec/internal/ims/scab/CABModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConnected()V
    .locals 1

    .line 97
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABModule$1;->this$0:Lcom/sec/internal/ims/scab/CABModule;

    invoke-static {v0}, Lcom/sec/internal/ims/scab/CABModule;->access$000(Lcom/sec/internal/ims/scab/CABModule;)Lcom/sec/ims/scab/CABManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/scab/CABManager;->enableService()V

    .line 98
    return-void
.end method

.method public onDisconnected()V
    .locals 2

    .line 102
    invoke-static {}, Lcom/sec/internal/ims/scab/CABModule;->access$100()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CABService disconnected"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 103
    return-void
.end method
