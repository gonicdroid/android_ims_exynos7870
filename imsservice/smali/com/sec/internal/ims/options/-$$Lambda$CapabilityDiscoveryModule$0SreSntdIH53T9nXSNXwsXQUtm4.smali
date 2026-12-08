.class public final synthetic Lcom/sec/internal/ims/options/-$$Lambda$CapabilityDiscoveryModule$0SreSntdIH53T9nXSNXwsXQUtm4;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

.field private final synthetic f$1:I

.field private final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;IZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/sec/internal/ims/options/-$$Lambda$CapabilityDiscoveryModule$0SreSntdIH53T9nXSNXwsXQUtm4;->f$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iput p2, p0, Lcom/sec/internal/ims/options/-$$Lambda$CapabilityDiscoveryModule$0SreSntdIH53T9nXSNXwsXQUtm4;->f$1:I

    iput-boolean p3, p0, Lcom/sec/internal/ims/options/-$$Lambda$CapabilityDiscoveryModule$0SreSntdIH53T9nXSNXwsXQUtm4;->f$2:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lcom/sec/internal/ims/options/-$$Lambda$CapabilityDiscoveryModule$0SreSntdIH53T9nXSNXwsXQUtm4;->f$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget v1, p0, Lcom/sec/internal/ims/options/-$$Lambda$CapabilityDiscoveryModule$0SreSntdIH53T9nXSNXwsXQUtm4;->f$1:I

    iget-boolean v2, p0, Lcom/sec/internal/ims/options/-$$Lambda$CapabilityDiscoveryModule$0SreSntdIH53T9nXSNXwsXQUtm4;->f$2:Z

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->lambda$fillPollingList$0$CapabilityDiscoveryModule(IZ)V

    return-void
.end method
