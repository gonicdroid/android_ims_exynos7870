.class public final synthetic Lcom/sec/internal/ims/im/-$$Lambda$ImModule$sQjn6S1pGh5T8aDzOAf-r2KyFRw;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/sec/internal/ims/im/ImModule;

.field private final synthetic f$1:Lcom/sec/ims/util/ImsUri;

.field private final synthetic f$2:Ljava/lang/String;

.field private final synthetic f$3:Ljava/util/List;

.field private final synthetic f$4:Ljava/lang/String;

.field private final synthetic f$5:Ljava/lang/String;

.field private final synthetic f$6:I


# direct methods
.method public synthetic constructor <init>(Lcom/sec/internal/ims/im/ImModule;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$sQjn6S1pGh5T8aDzOAf-r2KyFRw;->f$0:Lcom/sec/internal/ims/im/ImModule;

    iput-object p2, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$sQjn6S1pGh5T8aDzOAf-r2KyFRw;->f$1:Lcom/sec/ims/util/ImsUri;

    iput-object p3, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$sQjn6S1pGh5T8aDzOAf-r2KyFRw;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$sQjn6S1pGh5T8aDzOAf-r2KyFRw;->f$3:Ljava/util/List;

    iput-object p5, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$sQjn6S1pGh5T8aDzOAf-r2KyFRw;->f$4:Ljava/lang/String;

    iput-object p6, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$sQjn6S1pGh5T8aDzOAf-r2KyFRw;->f$5:Ljava/lang/String;

    iput p7, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$sQjn6S1pGh5T8aDzOAf-r2KyFRw;->f$6:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    iget-object v0, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$sQjn6S1pGh5T8aDzOAf-r2KyFRw;->f$0:Lcom/sec/internal/ims/im/ImModule;

    iget-object v1, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$sQjn6S1pGh5T8aDzOAf-r2KyFRw;->f$1:Lcom/sec/ims/util/ImsUri;

    iget-object v2, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$sQjn6S1pGh5T8aDzOAf-r2KyFRw;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$sQjn6S1pGh5T8aDzOAf-r2KyFRw;->f$3:Ljava/util/List;

    iget-object v4, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$sQjn6S1pGh5T8aDzOAf-r2KyFRw;->f$4:Ljava/lang/String;

    iget-object v5, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$sQjn6S1pGh5T8aDzOAf-r2KyFRw;->f$5:Ljava/lang/String;

    iget v6, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$sQjn6S1pGh5T8aDzOAf-r2KyFRw;->f$6:I

    invoke-virtual/range {v0 .. v6}, Lcom/sec/internal/ims/im/ImModule;->lambda$reportChatbotAsSpam$48$ImModule(Lcom/sec/ims/util/ImsUri;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method
