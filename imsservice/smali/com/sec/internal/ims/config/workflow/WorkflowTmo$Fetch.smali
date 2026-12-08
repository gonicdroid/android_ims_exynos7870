.class Lcom/sec/internal/ims/config/workflow/WorkflowTmo$Fetch;
.super Ljava/lang/Object;
.source "WorkflowTmo.java"

# interfaces
.implements Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/config/workflow/WorkflowTmo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Fetch"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTmo;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowTmo;)V
    .locals 0

    .line 189
    iput-object p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$Fetch;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTmo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowTmo;Lcom/sec/internal/ims/config/workflow/WorkflowTmo$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowTmo;
    .param p2, "x1"    # Lcom/sec/internal/ims/config/workflow/WorkflowTmo$1;

    .line 189
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$Fetch;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowTmo;)V

    return-void
.end method


# virtual methods
.method public run()Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 192
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$Fetch;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTmo;

    invoke-static {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->access$200(Lcom/sec/internal/ims/config/workflow/WorkflowTmo;)Lcom/sec/internal/ims/config/workflow/WorkflowTmo$ConfigurationParamObserver;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$ConfigurationParamObserver;->access$300(Lcom/sec/internal/ims/config/workflow/WorkflowTmo$ConfigurationParamObserver;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 193
    new-instance v0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$Parse;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$Fetch;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTmo;

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$Parse;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowTmo;Lcom/sec/internal/ims/config/workflow/WorkflowTmo$1;)V

    return-object v0

    .line 195
    :cond_0
    return-object v1
.end method
