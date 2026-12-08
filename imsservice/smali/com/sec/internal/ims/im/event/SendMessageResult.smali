.class public Lcom/sec/internal/ims/im/event/SendMessageResult;
.super Ljava/lang/Object;
.source "SendMessageResult.java"


# instance fields
.field public mIsProvisional:Z

.field public mRawHandle:Ljava/lang/Object;

.field public final mResult:Lcom/sec/internal/ims/im/event/Result;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Lcom/sec/internal/ims/im/event/Result;)V
    .locals 1
    .param p1, "rawHandle"    # Ljava/lang/Object;
    .param p2, "result"    # Lcom/sec/internal/ims/im/event/Result;

    .line 22
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/sec/internal/ims/im/event/SendMessageResult;-><init>(Ljava/lang/Object;Lcom/sec/internal/ims/im/event/Result;Z)V

    .line 23
    return-void
.end method

.method public constructor <init>(Ljava/lang/Object;Lcom/sec/internal/ims/im/event/Result;Z)V
    .locals 1
    .param p1, "rawHandle"    # Ljava/lang/Object;
    .param p2, "result"    # Lcom/sec/internal/ims/im/event/Result;
    .param p3, "isProvisional"    # Z

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-object p1, p0, Lcom/sec/internal/ims/im/event/SendMessageResult;->mRawHandle:Ljava/lang/Object;

    .line 27
    invoke-static {p2}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/event/Result;

    iput-object v0, p0, Lcom/sec/internal/ims/im/event/SendMessageResult;->mResult:Lcom/sec/internal/ims/im/event/Result;

    .line 28
    iput-boolean p3, p0, Lcom/sec/internal/ims/im/event/SendMessageResult;->mIsProvisional:Z

    .line 29
    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 33
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SendMessageParams [mRawHandle="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/SendMessageResult;->mRawHandle:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mResult="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/SendMessageResult;->mResult:Lcom/sec/internal/ims/im/event/Result;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mIsProvisional="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/event/SendMessageResult;->mIsProvisional:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
