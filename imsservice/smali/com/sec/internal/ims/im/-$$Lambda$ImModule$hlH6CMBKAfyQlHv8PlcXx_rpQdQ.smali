.class public final synthetic Lcom/sec/internal/ims/im/-$$Lambda$ImModule$hlH6CMBKAfyQlHv8PlcXx_rpQdQ;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field private final synthetic f$0:Lcom/sec/internal/ims/im/ImModule;

.field private final synthetic f$1:I

.field private final synthetic f$10:Z

.field private final synthetic f$11:Z

.field private final synthetic f$12:Lcom/sec/internal/ims/im/FileDisposition;

.field private final synthetic f$13:Ljava/lang/String;

.field private final synthetic f$2:Ljava/lang/String;

.field private final synthetic f$3:Lcom/sec/ims/util/ImsUri;

.field private final synthetic f$4:Ljava/util/Set;

.field private final synthetic f$5:Ljava/lang/String;

.field private final synthetic f$6:Ljava/lang/String;

.field private final synthetic f$7:Z

.field private final synthetic f$8:Z

.field private final synthetic f$9:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/sec/internal/ims/im/ImModule;ILjava/lang/String;Lcom/sec/ims/util/ImsUri;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;ZZLcom/sec/internal/ims/im/FileDisposition;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$hlH6CMBKAfyQlHv8PlcXx_rpQdQ;->f$0:Lcom/sec/internal/ims/im/ImModule;

    iput p2, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$hlH6CMBKAfyQlHv8PlcXx_rpQdQ;->f$1:I

    iput-object p3, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$hlH6CMBKAfyQlHv8PlcXx_rpQdQ;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$hlH6CMBKAfyQlHv8PlcXx_rpQdQ;->f$3:Lcom/sec/ims/util/ImsUri;

    iput-object p5, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$hlH6CMBKAfyQlHv8PlcXx_rpQdQ;->f$4:Ljava/util/Set;

    iput-object p6, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$hlH6CMBKAfyQlHv8PlcXx_rpQdQ;->f$5:Ljava/lang/String;

    iput-object p7, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$hlH6CMBKAfyQlHv8PlcXx_rpQdQ;->f$6:Ljava/lang/String;

    iput-boolean p8, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$hlH6CMBKAfyQlHv8PlcXx_rpQdQ;->f$7:Z

    iput-boolean p9, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$hlH6CMBKAfyQlHv8PlcXx_rpQdQ;->f$8:Z

    iput-object p10, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$hlH6CMBKAfyQlHv8PlcXx_rpQdQ;->f$9:Ljava/lang/String;

    iput-boolean p11, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$hlH6CMBKAfyQlHv8PlcXx_rpQdQ;->f$10:Z

    iput-boolean p12, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$hlH6CMBKAfyQlHv8PlcXx_rpQdQ;->f$11:Z

    iput-object p13, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$hlH6CMBKAfyQlHv8PlcXx_rpQdQ;->f$12:Lcom/sec/internal/ims/im/FileDisposition;

    iput-object p14, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$hlH6CMBKAfyQlHv8PlcXx_rpQdQ;->f$13:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 14

    iget-object v0, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$hlH6CMBKAfyQlHv8PlcXx_rpQdQ;->f$0:Lcom/sec/internal/ims/im/ImModule;

    iget v1, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$hlH6CMBKAfyQlHv8PlcXx_rpQdQ;->f$1:I

    iget-object v2, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$hlH6CMBKAfyQlHv8PlcXx_rpQdQ;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$hlH6CMBKAfyQlHv8PlcXx_rpQdQ;->f$3:Lcom/sec/ims/util/ImsUri;

    iget-object v4, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$hlH6CMBKAfyQlHv8PlcXx_rpQdQ;->f$4:Ljava/util/Set;

    iget-object v5, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$hlH6CMBKAfyQlHv8PlcXx_rpQdQ;->f$5:Ljava/lang/String;

    iget-object v6, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$hlH6CMBKAfyQlHv8PlcXx_rpQdQ;->f$6:Ljava/lang/String;

    iget-boolean v7, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$hlH6CMBKAfyQlHv8PlcXx_rpQdQ;->f$7:Z

    iget-boolean v8, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$hlH6CMBKAfyQlHv8PlcXx_rpQdQ;->f$8:Z

    iget-object v9, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$hlH6CMBKAfyQlHv8PlcXx_rpQdQ;->f$9:Ljava/lang/String;

    iget-boolean v10, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$hlH6CMBKAfyQlHv8PlcXx_rpQdQ;->f$10:Z

    iget-boolean v11, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$hlH6CMBKAfyQlHv8PlcXx_rpQdQ;->f$11:Z

    iget-object v12, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$hlH6CMBKAfyQlHv8PlcXx_rpQdQ;->f$12:Lcom/sec/internal/ims/im/FileDisposition;

    iget-object v13, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$hlH6CMBKAfyQlHv8PlcXx_rpQdQ;->f$13:Ljava/lang/String;

    invoke-virtual/range {v0 .. v13}, Lcom/sec/internal/ims/im/ImModule;->lambda$attachFileToSingleChat$23$ImModule(ILjava/lang/String;Lcom/sec/ims/util/ImsUri;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;ZZLcom/sec/internal/ims/im/FileDisposition;Ljava/lang/String;)Lcom/sec/internal/ims/im/FtMessage;

    move-result-object v0

    return-object v0
.end method
