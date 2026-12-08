.class Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$1;
.super Ljava/lang/Object;
.source "CapabilityDiscoveryModule.java"

# interfaces
.implements Lcom/sec/internal/ims/options/ContactCache$ContactEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 182
    iput-object p1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$1;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged()V
    .locals 4

    .line 186
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$1;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->removeMessages(I)V

    .line 187
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$1;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 189
    return-void
.end method
