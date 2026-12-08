.class public final synthetic Lcom/sec/internal/ims/im/-$$Lambda$ImModule$rYRwF1N6_0TD5FL7snSJIzseXmY;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/sec/internal/ims/im/ImModule;

.field private final synthetic f$1:I

.field private final synthetic f$2:Lcom/sec/internal/ims/im/ImSession;

.field private final synthetic f$3:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lcom/sec/internal/ims/im/ImModule;ILcom/sec/internal/ims/im/ImSession;Ljava/util/List;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$rYRwF1N6_0TD5FL7snSJIzseXmY;->f$0:Lcom/sec/internal/ims/im/ImModule;

    iput p2, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$rYRwF1N6_0TD5FL7snSJIzseXmY;->f$1:I

    iput-object p3, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$rYRwF1N6_0TD5FL7snSJIzseXmY;->f$2:Lcom/sec/internal/ims/im/ImSession;

    iput-object p4, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$rYRwF1N6_0TD5FL7snSJIzseXmY;->f$3:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$rYRwF1N6_0TD5FL7snSJIzseXmY;->f$0:Lcom/sec/internal/ims/im/ImModule;

    iget v1, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$rYRwF1N6_0TD5FL7snSJIzseXmY;->f$1:I

    iget-object v2, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$rYRwF1N6_0TD5FL7snSJIzseXmY;->f$2:Lcom/sec/internal/ims/im/ImSession;

    iget-object v3, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$rYRwF1N6_0TD5FL7snSJIzseXmY;->f$3:Ljava/util/List;

    invoke-virtual {v0, v1, v2, v3}, Lcom/sec/internal/ims/im/ImModule;->lambda$handleMessage$32$ImModule(ILcom/sec/internal/ims/im/ImSession;Ljava/util/List;)V

    return-void
.end method
