.class public final synthetic Lcom/sec/internal/ims/im/-$$Lambda$ImModule$cqBgSQRCH-JgwgcZNM2091AHK0k;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/sec/internal/ims/im/ImModule;

.field private final synthetic f$1:Lcom/sec/ims/util/ImsUri;

.field private final synthetic f$2:Ljava/lang/String;

.field private final synthetic f$3:Ljava/lang/String;

.field private final synthetic f$4:I


# direct methods
.method public synthetic constructor <init>(Lcom/sec/internal/ims/im/ImModule;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$cqBgSQRCH-JgwgcZNM2091AHK0k;->f$0:Lcom/sec/internal/ims/im/ImModule;

    iput-object p2, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$cqBgSQRCH-JgwgcZNM2091AHK0k;->f$1:Lcom/sec/ims/util/ImsUri;

    iput-object p3, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$cqBgSQRCH-JgwgcZNM2091AHK0k;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$cqBgSQRCH-JgwgcZNM2091AHK0k;->f$3:Ljava/lang/String;

    iput p5, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$cqBgSQRCH-JgwgcZNM2091AHK0k;->f$4:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    iget-object v0, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$cqBgSQRCH-JgwgcZNM2091AHK0k;->f$0:Lcom/sec/internal/ims/im/ImModule;

    iget-object v1, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$cqBgSQRCH-JgwgcZNM2091AHK0k;->f$1:Lcom/sec/ims/util/ImsUri;

    iget-object v2, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$cqBgSQRCH-JgwgcZNM2091AHK0k;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$cqBgSQRCH-JgwgcZNM2091AHK0k;->f$3:Ljava/lang/String;

    iget v4, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$cqBgSQRCH-JgwgcZNM2091AHK0k;->f$4:I

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/sec/internal/ims/im/ImModule;->lambda$requestChatbotAnonymize$47$ImModule(Lcom/sec/ims/util/ImsUri;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method
