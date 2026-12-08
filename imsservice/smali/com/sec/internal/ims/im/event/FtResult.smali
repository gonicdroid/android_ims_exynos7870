.class public Lcom/sec/internal/ims/im/event/FtResult;
.super Ljava/lang/Object;
.source "FtResult.java"


# instance fields
.field public final mRawHandle:Ljava/lang/Object;

.field public final mResult:Lcom/sec/internal/ims/im/event/Result;

.field public final mRetryTimer:I


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/im/event/Result;Ljava/lang/Object;)V
    .locals 1
    .param p1, "result"    # Lcom/sec/internal/ims/im/event/Result;
    .param p2, "rawHandle"    # Ljava/lang/Object;

    .line 22
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/sec/internal/ims/im/event/FtResult;-><init>(Lcom/sec/internal/ims/im/event/Result;Ljava/lang/Object;I)V

    .line 23
    return-void
.end method

.method public constructor <init>(Lcom/sec/internal/ims/im/event/Result;Ljava/lang/Object;I)V
    .locals 0
    .param p1, "result"    # Lcom/sec/internal/ims/im/event/Result;
    .param p2, "rawHandle"    # Ljava/lang/Object;
    .param p3, "retryTimer"    # I

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-object p1, p0, Lcom/sec/internal/ims/im/event/FtResult;->mResult:Lcom/sec/internal/ims/im/event/Result;

    .line 27
    iput-object p2, p0, Lcom/sec/internal/ims/im/event/FtResult;->mRawHandle:Ljava/lang/Object;

    .line 28
    iput p3, p0, Lcom/sec/internal/ims/im/event/FtResult;->mRetryTimer:I

    .line 29
    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 33
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "FtResult [mResult="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/FtResult;->mResult:Lcom/sec/internal/ims/im/event/Result;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mRawHandle="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/FtResult;->mRawHandle:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mRetryTimer="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/im/event/FtResult;->mRetryTimer:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
