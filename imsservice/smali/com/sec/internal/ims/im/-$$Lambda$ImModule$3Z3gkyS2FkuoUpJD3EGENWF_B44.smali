.class public final synthetic Lcom/sec/internal/ims/im/-$$Lambda$ImModule$3Z3gkyS2FkuoUpJD3EGENWF_B44;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field private final synthetic f$0:Lcom/sec/internal/ims/im/ImModule;

.field private final synthetic f$1:Ljava/lang/String;

.field private final synthetic f$10:Z

.field private final synthetic f$11:Ljava/lang/String;

.field private final synthetic f$2:Ljava/lang/String;

.field private final synthetic f$3:Ljava/util/Set;

.field private final synthetic f$4:Ljava/lang/String;

.field private final synthetic f$5:Z

.field private final synthetic f$6:Ljava/lang/String;

.field private final synthetic f$7:Z

.field private final synthetic f$8:Z

.field private final synthetic f$9:Lcom/sec/internal/ims/im/FileDisposition;


# direct methods
.method public synthetic constructor <init>(Lcom/sec/internal/ims/im/ImModule;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;Ljava/lang/String;ZLjava/lang/String;ZZLcom/sec/internal/ims/im/FileDisposition;ZLjava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$3Z3gkyS2FkuoUpJD3EGENWF_B44;->f$0:Lcom/sec/internal/ims/im/ImModule;

    iput-object p2, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$3Z3gkyS2FkuoUpJD3EGENWF_B44;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$3Z3gkyS2FkuoUpJD3EGENWF_B44;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$3Z3gkyS2FkuoUpJD3EGENWF_B44;->f$3:Ljava/util/Set;

    iput-object p5, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$3Z3gkyS2FkuoUpJD3EGENWF_B44;->f$4:Ljava/lang/String;

    iput-boolean p6, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$3Z3gkyS2FkuoUpJD3EGENWF_B44;->f$5:Z

    iput-object p7, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$3Z3gkyS2FkuoUpJD3EGENWF_B44;->f$6:Ljava/lang/String;

    iput-boolean p8, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$3Z3gkyS2FkuoUpJD3EGENWF_B44;->f$7:Z

    iput-boolean p9, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$3Z3gkyS2FkuoUpJD3EGENWF_B44;->f$8:Z

    iput-object p10, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$3Z3gkyS2FkuoUpJD3EGENWF_B44;->f$9:Lcom/sec/internal/ims/im/FileDisposition;

    iput-boolean p11, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$3Z3gkyS2FkuoUpJD3EGENWF_B44;->f$10:Z

    iput-object p12, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$3Z3gkyS2FkuoUpJD3EGENWF_B44;->f$11:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 12

    iget-object v0, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$3Z3gkyS2FkuoUpJD3EGENWF_B44;->f$0:Lcom/sec/internal/ims/im/ImModule;

    iget-object v1, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$3Z3gkyS2FkuoUpJD3EGENWF_B44;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$3Z3gkyS2FkuoUpJD3EGENWF_B44;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$3Z3gkyS2FkuoUpJD3EGENWF_B44;->f$3:Ljava/util/Set;

    iget-object v4, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$3Z3gkyS2FkuoUpJD3EGENWF_B44;->f$4:Ljava/lang/String;

    iget-boolean v5, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$3Z3gkyS2FkuoUpJD3EGENWF_B44;->f$5:Z

    iget-object v6, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$3Z3gkyS2FkuoUpJD3EGENWF_B44;->f$6:Ljava/lang/String;

    iget-boolean v7, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$3Z3gkyS2FkuoUpJD3EGENWF_B44;->f$7:Z

    iget-boolean v8, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$3Z3gkyS2FkuoUpJD3EGENWF_B44;->f$8:Z

    iget-object v9, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$3Z3gkyS2FkuoUpJD3EGENWF_B44;->f$9:Lcom/sec/internal/ims/im/FileDisposition;

    iget-boolean v10, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$3Z3gkyS2FkuoUpJD3EGENWF_B44;->f$10:Z

    iget-object v11, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$3Z3gkyS2FkuoUpJD3EGENWF_B44;->f$11:Ljava/lang/String;

    invoke-virtual/range {v0 .. v11}, Lcom/sec/internal/ims/im/ImModule;->lambda$attachFileToGroupChat$24$ImModule(Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;Ljava/lang/String;ZLjava/lang/String;ZZLcom/sec/internal/ims/im/FileDisposition;ZLjava/lang/String;)Lcom/sec/internal/ims/im/FtMessage;

    move-result-object v0

    return-object v0
.end method
