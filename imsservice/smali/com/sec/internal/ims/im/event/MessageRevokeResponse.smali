.class public Lcom/sec/internal/ims/im/event/MessageRevokeResponse;
.super Ljava/lang/Object;
.source "MessageRevokeResponse.java"


# instance fields
.field public final mImdnId:Ljava/lang/String;

.field public final mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

.field public final mRemoteUri:Lcom/sec/ims/util/ImsUri;

.field public final mResult:Z


# direct methods
.method public constructor <init>(Lcom/sec/ims/util/ImsUri;Ljava/lang/String;ZLcom/sec/ims/util/ImsUri;)V
    .locals 0
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p2, "imdnId"    # Ljava/lang/String;
    .param p3, "result"    # Z
    .param p4, "preferredLineUri"    # Lcom/sec/ims/util/ImsUri;

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lcom/sec/internal/ims/im/event/MessageRevokeResponse;->mRemoteUri:Lcom/sec/ims/util/ImsUri;

    .line 25
    iput-object p2, p0, Lcom/sec/internal/ims/im/event/MessageRevokeResponse;->mImdnId:Ljava/lang/String;

    .line 26
    iput-boolean p3, p0, Lcom/sec/internal/ims/im/event/MessageRevokeResponse;->mResult:Z

    .line 27
    iput-object p4, p0, Lcom/sec/internal/ims/im/event/MessageRevokeResponse;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    .line 28
    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 32
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MessageRevokeResponse [mRemoteUri="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/MessageRevokeResponse;->mRemoteUri:Lcom/sec/ims/util/ImsUri;

    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mImdnId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/MessageRevokeResponse;->mImdnId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mResult="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/event/MessageRevokeResponse;->mResult:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mPreferredLineUri="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/MessageRevokeResponse;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    .line 35
    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 32
    return-object v0
.end method
