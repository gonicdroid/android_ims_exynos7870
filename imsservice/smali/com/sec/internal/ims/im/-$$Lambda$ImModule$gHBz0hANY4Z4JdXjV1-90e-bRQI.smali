.class public final synthetic Lcom/sec/internal/ims/im/-$$Lambda$ImModule$gHBz0hANY4Z4JdXjV1-90e-bRQI;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/sec/internal/ims/im/ImModule;

.field private final synthetic f$1:Lcom/sec/internal/ims/im/FtMessage;


# direct methods
.method public synthetic constructor <init>(Lcom/sec/internal/ims/im/ImModule;Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$gHBz0hANY4Z4JdXjV1-90e-bRQI;->f$0:Lcom/sec/internal/ims/im/ImModule;

    iput-object p2, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$gHBz0hANY4Z4JdXjV1-90e-bRQI;->f$1:Lcom/sec/internal/ims/im/FtMessage;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$gHBz0hANY4Z4JdXjV1-90e-bRQI;->f$0:Lcom/sec/internal/ims/im/ImModule;

    iget-object v1, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$gHBz0hANY4Z4JdXjV1-90e-bRQI;->f$1:Lcom/sec/internal/ims/im/FtMessage;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImModule;->lambda$onSendDeliveredNotification$39$ImModule(Lcom/sec/internal/ims/im/FtMessage;)V

    return-void
.end method
