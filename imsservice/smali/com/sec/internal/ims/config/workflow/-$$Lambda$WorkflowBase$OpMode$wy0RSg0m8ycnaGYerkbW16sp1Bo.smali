.class public final synthetic Lcom/sec/internal/ims/config/workflow/-$$Lambda$WorkflowBase$OpMode$wy0RSg0m8ycnaGYerkbW16sp1Bo;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field private final synthetic f$0:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;


# direct methods
.method public synthetic constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/sec/internal/ims/config/workflow/-$$Lambda$WorkflowBase$OpMode$wy0RSg0m8ycnaGYerkbW16sp1Bo;->f$0:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 1

    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/-$$Lambda$WorkflowBase$OpMode$wy0RSg0m8ycnaGYerkbW16sp1Bo;->f$0:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    check-cast p1, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->lambda$isOneOf$0$WorkflowBase$OpMode(Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;)Z

    move-result p1

    return p1
.end method
