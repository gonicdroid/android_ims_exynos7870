.class Lcom/sec/internal/ims/config/workflow/WorkflowTmo$Initialize;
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
    name = "Initialize"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTmo;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowTmo;)V
    .locals 0

    .line 165
    iput-object p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTmo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowTmo;Lcom/sec/internal/ims/config/workflow/WorkflowTmo$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowTmo;
    .param p2, "x1"    # Lcom/sec/internal/ims/config/workflow/WorkflowTmo$1;

    .line 165
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$Initialize;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowTmo;)V

    return-void
.end method


# virtual methods
.method public run()Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 168
    const/4 v0, 0x0

    .line 170
    .local v0, "next":Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$1;->$SwitchMap$com$sec$internal$ims$config$workflow$WorkflowBase$OpMode:[I

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTmo;

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->getOpMode()Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v1, v3, :cond_1

    const/4 v4, 0x2

    if-eq v1, v4, :cond_1

    const/4 v4, 0x3

    if-eq v1, v4, :cond_1

    const/4 v4, 0x4

    if-eq v1, v4, :cond_0

    const/4 v4, 0x5

    if-eq v1, v4, :cond_0

    goto :goto_0

    .line 179
    :cond_0
    const/4 v0, 0x0

    goto :goto_0

    .line 174
    :cond_1
    new-instance v1, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$Fetch;

    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTmo;

    invoke-direct {v1, v4, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$Fetch;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowTmo;Lcom/sec/internal/ims/config/workflow/WorkflowTmo$1;)V

    move-object v0, v1

    .line 175
    nop

    .line 183
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTmo;

    iget-boolean v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->mStartForce:Z

    if-ne v1, v3, :cond_2

    new-instance v1, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$Fetch;

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTmo;

    invoke-direct {v1, v3, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$Fetch;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowTmo;Lcom/sec/internal/ims/config/workflow/WorkflowTmo$1;)V

    move-object v0, v1

    .line 185
    :cond_2
    return-object v0
.end method
