.class public final synthetic Lcom/sec/internal/ims/im/-$$Lambda$ImModule$4PFYpNK_8QiYw3vDOD_v_EGS1vw;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/sec/internal/ims/im/ImModule;

.field private final synthetic f$1:Ljava/lang/String;

.field private final synthetic f$2:Z

.field private final synthetic f$3:I

.field private final synthetic f$4:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lcom/sec/internal/ims/im/ImModule;Ljava/lang/String;ZILjava/util/List;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$4PFYpNK_8QiYw3vDOD_v_EGS1vw;->f$0:Lcom/sec/internal/ims/im/ImModule;

    iput-object p2, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$4PFYpNK_8QiYw3vDOD_v_EGS1vw;->f$1:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$4PFYpNK_8QiYw3vDOD_v_EGS1vw;->f$2:Z

    iput p4, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$4PFYpNK_8QiYw3vDOD_v_EGS1vw;->f$3:I

    iput-object p5, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$4PFYpNK_8QiYw3vDOD_v_EGS1vw;->f$4:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    iget-object v0, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$4PFYpNK_8QiYw3vDOD_v_EGS1vw;->f$0:Lcom/sec/internal/ims/im/ImModule;

    iget-object v1, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$4PFYpNK_8QiYw3vDOD_v_EGS1vw;->f$1:Ljava/lang/String;

    iget-boolean v2, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$4PFYpNK_8QiYw3vDOD_v_EGS1vw;->f$2:Z

    iget v3, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$4PFYpNK_8QiYw3vDOD_v_EGS1vw;->f$3:I

    iget-object v4, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$4PFYpNK_8QiYw3vDOD_v_EGS1vw;->f$4:Ljava/util/List;

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/sec/internal/ims/im/ImModule;->lambda$requestMessageRevocation$46$ImModule(Ljava/lang/String;ZILjava/util/List;)V

    return-void
.end method
