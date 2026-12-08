.class public final synthetic Lcom/sec/internal/ims/im/-$$Lambda$ImModule$PIFTZV_Za6pa1k2VJvudQzv_hkQ;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/sec/internal/ims/im/ImModule;

.field private final synthetic f$1:Ljava/lang/String;

.field private final synthetic f$2:Z

.field private final synthetic f$3:Z


# direct methods
.method public synthetic constructor <init>(Lcom/sec/internal/ims/im/ImModule;Ljava/lang/String;ZZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$PIFTZV_Za6pa1k2VJvudQzv_hkQ;->f$0:Lcom/sec/internal/ims/im/ImModule;

    iput-object p2, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$PIFTZV_Za6pa1k2VJvudQzv_hkQ;->f$1:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$PIFTZV_Za6pa1k2VJvudQzv_hkQ;->f$2:Z

    iput-boolean p4, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$PIFTZV_Za6pa1k2VJvudQzv_hkQ;->f$3:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$PIFTZV_Za6pa1k2VJvudQzv_hkQ;->f$0:Lcom/sec/internal/ims/im/ImModule;

    iget-object v1, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$PIFTZV_Za6pa1k2VJvudQzv_hkQ;->f$1:Ljava/lang/String;

    iget-boolean v2, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$PIFTZV_Za6pa1k2VJvudQzv_hkQ;->f$2:Z

    iget-boolean v3, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$PIFTZV_Za6pa1k2VJvudQzv_hkQ;->f$3:Z

    invoke-virtual {v0, v1, v2, v3}, Lcom/sec/internal/ims/im/ImModule;->lambda$closeChat$22$ImModule(Ljava/lang/String;ZZ)V

    return-void
.end method
