.class public Lcom/sec/internal/ims/im/event/SendMessageFailedEvent;
.super Ljava/lang/Object;
.source "SendMessageFailedEvent.java"


# instance fields
.field public final mChatId:Ljava/lang/String;

.field public final mImdnId:Ljava/lang/String;

.field public final mRawHandle:Ljava/lang/Object;

.field public final mResult:Lcom/sec/internal/ims/im/event/Result;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/im/event/Result;)V
    .locals 1
    .param p1, "rawHandle"    # Ljava/lang/Object;
    .param p2, "chatId"    # Ljava/lang/String;
    .param p3, "imdnId"    # Ljava/lang/String;
    .param p4, "result"    # Lcom/sec/internal/ims/im/event/Result;

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput-object p1, p0, Lcom/sec/internal/ims/im/event/SendMessageFailedEvent;->mRawHandle:Ljava/lang/Object;

    .line 24
    iput-object p2, p0, Lcom/sec/internal/ims/im/event/SendMessageFailedEvent;->mChatId:Ljava/lang/String;

    .line 25
    iput-object p3, p0, Lcom/sec/internal/ims/im/event/SendMessageFailedEvent;->mImdnId:Ljava/lang/String;

    .line 26
    invoke-static {p4}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/event/Result;

    iput-object v0, p0, Lcom/sec/internal/ims/im/event/SendMessageFailedEvent;->mResult:Lcom/sec/internal/ims/im/event/Result;

    .line 27
    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 31
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SendMessageFailedEvent [mRawHandle="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/SendMessageFailedEvent;->mRawHandle:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mChatId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/SendMessageFailedEvent;->mChatId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mImdnId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/SendMessageFailedEvent;->mImdnId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mResult="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/SendMessageFailedEvent;->mResult:Lcom/sec/internal/ims/im/event/Result;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
