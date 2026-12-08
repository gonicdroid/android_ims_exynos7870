.class public final synthetic Lcom/sec/internal/ims/im/-$$Lambda$ImModule$9FyggerXfKE6MZFG2ZA79y4QPu4;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/sec/internal/ims/im/ImModule;

.field private final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/sec/internal/ims/im/ImModule;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$9FyggerXfKE6MZFG2ZA79y4QPu4;->f$0:Lcom/sec/internal/ims/im/ImModule;

    iput p2, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$9FyggerXfKE6MZFG2ZA79y4QPu4;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$9FyggerXfKE6MZFG2ZA79y4QPu4;->f$0:Lcom/sec/internal/ims/im/ImModule;

    iget v1, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$9FyggerXfKE6MZFG2ZA79y4QPu4;->f$1:I

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImModule;->lambda$cancelFileTransfer$30$ImModule(I)V

    return-void
.end method
