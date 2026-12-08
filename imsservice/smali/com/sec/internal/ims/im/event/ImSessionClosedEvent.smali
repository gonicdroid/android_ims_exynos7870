.class public Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;
.super Ljava/lang/Object;
.source "ImSessionClosedEvent.java"


# instance fields
.field public final mChatId:Ljava/lang/String;

.field public final mRawHandle:Ljava/lang/Object;

.field public final mReferredBy:Lcom/sec/ims/util/ImsUri;

.field public final mResult:Lcom/sec/internal/ims/im/event/Result;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Ljava/lang/String;Lcom/sec/internal/ims/im/event/Result;)V
    .locals 1
    .param p1, "rawHandle"    # Ljava/lang/Object;
    .param p2, "chatId"    # Ljava/lang/String;
    .param p3, "result"    # Lcom/sec/internal/ims/im/event/Result;

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;->mRawHandle:Ljava/lang/Object;

    .line 25
    iput-object p2, p0, Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;->mChatId:Ljava/lang/String;

    .line 26
    invoke-static {p3}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/event/Result;

    iput-object v0, p0, Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;->mResult:Lcom/sec/internal/ims/im/event/Result;

    .line 27
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;->mReferredBy:Lcom/sec/ims/util/ImsUri;

    .line 28
    return-void
.end method

.method public constructor <init>(Ljava/lang/Object;Ljava/lang/String;Lcom/sec/internal/ims/im/event/Result;Lcom/sec/ims/util/ImsUri;)V
    .locals 1
    .param p1, "rawHandle"    # Ljava/lang/Object;
    .param p2, "chatId"    # Ljava/lang/String;
    .param p3, "result"    # Lcom/sec/internal/ims/im/event/Result;
    .param p4, "referredBy"    # Lcom/sec/ims/util/ImsUri;

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;->mRawHandle:Ljava/lang/Object;

    .line 32
    iput-object p2, p0, Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;->mChatId:Ljava/lang/String;

    .line 33
    invoke-static {p3}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/event/Result;

    iput-object v0, p0, Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;->mResult:Lcom/sec/internal/ims/im/event/Result;

    .line 34
    iput-object p4, p0, Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;->mReferredBy:Lcom/sec/ims/util/ImsUri;

    .line 35
    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 39
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ImSessionClosedEvent [mRawHandle= "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;->mRawHandle:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mChatId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;->mChatId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mResult="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;->mResult:Lcom/sec/internal/ims/im/event/Result;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
