.class public final synthetic Lcom/sec/internal/ims/im/-$$Lambda$ImModule$nshPLofdVcYFKB29t3s_-fxCjpo;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field private final synthetic f$0:Lcom/sec/internal/ims/im/ImModule;

.field private final synthetic f$1:Ljava/util/List;

.field private final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Lcom/sec/internal/ims/im/ImModule;Ljava/util/List;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$nshPLofdVcYFKB29t3s_-fxCjpo;->f$0:Lcom/sec/internal/ims/im/ImModule;

    iput-object p2, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$nshPLofdVcYFKB29t3s_-fxCjpo;->f$1:Ljava/util/List;

    iput-boolean p3, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$nshPLofdVcYFKB29t3s_-fxCjpo;->f$2:Z

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 3

    iget-object v0, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$nshPLofdVcYFKB29t3s_-fxCjpo;->f$0:Lcom/sec/internal/ims/im/ImModule;

    iget-object v1, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$nshPLofdVcYFKB29t3s_-fxCjpo;->f$1:Ljava/util/List;

    iget-boolean v2, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$nshPLofdVcYFKB29t3s_-fxCjpo;->f$2:Z

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/im/ImModule;->lambda$deleteMessages$16$ImModule(Ljava/util/List;Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method
