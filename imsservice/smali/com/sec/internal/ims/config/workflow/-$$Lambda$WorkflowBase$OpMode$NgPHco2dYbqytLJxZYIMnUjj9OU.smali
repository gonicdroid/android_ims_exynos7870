.class public final synthetic Lcom/sec/internal/ims/config/workflow/-$$Lambda$WorkflowBase$OpMode$NgPHco2dYbqytLJxZYIMnUjj9OU;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field private final synthetic f$0:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/sec/internal/ims/config/workflow/-$$Lambda$WorkflowBase$OpMode$NgPHco2dYbqytLJxZYIMnUjj9OU;->f$0:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 1

    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/-$$Lambda$WorkflowBase$OpMode$NgPHco2dYbqytLJxZYIMnUjj9OU;->f$0:Ljava/lang/String;

    check-cast p1, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-static {v0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->lambda$fromValueOfSubset$1(Ljava/lang/String;Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;)Z

    move-result p1

    return p1
.end method
