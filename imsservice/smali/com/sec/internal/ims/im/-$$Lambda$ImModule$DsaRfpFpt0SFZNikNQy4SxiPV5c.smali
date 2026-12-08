.class public final synthetic Lcom/sec/internal/ims/im/-$$Lambda$ImModule$DsaRfpFpt0SFZNikNQy4SxiPV5c;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/sec/internal/ims/im/ImModule;

.field private final synthetic f$1:J


# direct methods
.method public synthetic constructor <init>(Lcom/sec/internal/ims/im/ImModule;J)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$DsaRfpFpt0SFZNikNQy4SxiPV5c;->f$0:Lcom/sec/internal/ims/im/ImModule;

    iput-wide p2, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$DsaRfpFpt0SFZNikNQy4SxiPV5c;->f$1:J

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$DsaRfpFpt0SFZNikNQy4SxiPV5c;->f$0:Lcom/sec/internal/ims/im/ImModule;

    iget-wide v1, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$DsaRfpFpt0SFZNikNQy4SxiPV5c;->f$1:J

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/im/ImModule;->lambda$readFile$26$ImModule(J)V

    return-void
.end method
