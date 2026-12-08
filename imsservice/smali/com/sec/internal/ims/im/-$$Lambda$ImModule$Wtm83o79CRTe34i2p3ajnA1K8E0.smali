.class public final synthetic Lcom/sec/internal/ims/im/-$$Lambda$ImModule$Wtm83o79CRTe34i2p3ajnA1K8E0;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field private final synthetic f$0:Lcom/sec/internal/ims/im/ImModule;


# direct methods
.method public synthetic constructor <init>(Lcom/sec/internal/ims/im/ImModule;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$Wtm83o79CRTe34i2p3ajnA1K8E0;->f$0:Lcom/sec/internal/ims/im/ImModule;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$Wtm83o79CRTe34i2p3ajnA1K8E0;->f$0:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImModule;->lambda$deleteAllChats$10$ImModule()Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method
