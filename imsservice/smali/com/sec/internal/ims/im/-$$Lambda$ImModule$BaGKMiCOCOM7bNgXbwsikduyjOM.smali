.class public final synthetic Lcom/sec/internal/ims/im/-$$Lambda$ImModule$BaGKMiCOCOM7bNgXbwsikduyjOM;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field private final synthetic f$0:Lcom/sec/internal/ims/im/ImModule;

.field private final synthetic f$1:I

.field private final synthetic f$10:Ljava/lang/String;

.field private final synthetic f$2:Ljava/util/List;

.field private final synthetic f$3:Ljava/lang/String;

.field private final synthetic f$4:Ljava/lang/String;

.field private final synthetic f$5:Ljava/lang/String;

.field private final synthetic f$6:I

.field private final synthetic f$7:Ljava/lang/String;

.field private final synthetic f$8:Z

.field private final synthetic f$9:Z


# direct methods
.method public synthetic constructor <init>(Lcom/sec/internal/ims/im/ImModule;ILjava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;ZZLjava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$BaGKMiCOCOM7bNgXbwsikduyjOM;->f$0:Lcom/sec/internal/ims/im/ImModule;

    iput p2, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$BaGKMiCOCOM7bNgXbwsikduyjOM;->f$1:I

    iput-object p3, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$BaGKMiCOCOM7bNgXbwsikduyjOM;->f$2:Ljava/util/List;

    iput-object p4, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$BaGKMiCOCOM7bNgXbwsikduyjOM;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$BaGKMiCOCOM7bNgXbwsikduyjOM;->f$4:Ljava/lang/String;

    iput-object p6, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$BaGKMiCOCOM7bNgXbwsikduyjOM;->f$5:Ljava/lang/String;

    iput p7, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$BaGKMiCOCOM7bNgXbwsikduyjOM;->f$6:I

    iput-object p8, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$BaGKMiCOCOM7bNgXbwsikduyjOM;->f$7:Ljava/lang/String;

    iput-boolean p9, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$BaGKMiCOCOM7bNgXbwsikduyjOM;->f$8:Z

    iput-boolean p10, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$BaGKMiCOCOM7bNgXbwsikduyjOM;->f$9:Z

    iput-object p11, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$BaGKMiCOCOM7bNgXbwsikduyjOM;->f$10:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 11

    iget-object v0, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$BaGKMiCOCOM7bNgXbwsikduyjOM;->f$0:Lcom/sec/internal/ims/im/ImModule;

    iget v1, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$BaGKMiCOCOM7bNgXbwsikduyjOM;->f$1:I

    iget-object v2, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$BaGKMiCOCOM7bNgXbwsikduyjOM;->f$2:Ljava/util/List;

    iget-object v3, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$BaGKMiCOCOM7bNgXbwsikduyjOM;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$BaGKMiCOCOM7bNgXbwsikduyjOM;->f$4:Ljava/lang/String;

    iget-object v5, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$BaGKMiCOCOM7bNgXbwsikduyjOM;->f$5:Ljava/lang/String;

    iget v6, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$BaGKMiCOCOM7bNgXbwsikduyjOM;->f$6:I

    iget-object v7, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$BaGKMiCOCOM7bNgXbwsikduyjOM;->f$7:Ljava/lang/String;

    iget-boolean v8, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$BaGKMiCOCOM7bNgXbwsikduyjOM;->f$8:Z

    iget-boolean v9, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$BaGKMiCOCOM7bNgXbwsikduyjOM;->f$9:Z

    iget-object v10, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$BaGKMiCOCOM7bNgXbwsikduyjOM;->f$10:Ljava/lang/String;

    invoke-virtual/range {v0 .. v10}, Lcom/sec/internal/ims/im/ImModule;->lambda$createChat$0$ImModule(ILjava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;ZZLjava/lang/String;)Lcom/sec/internal/ims/im/ImSession;

    move-result-object v0

    return-object v0
.end method
