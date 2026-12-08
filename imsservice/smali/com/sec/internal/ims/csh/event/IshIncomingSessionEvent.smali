.class public Lcom/sec/internal/ims/csh/event/IshIncomingSessionEvent;
.super Ljava/lang/Object;
.source "IshIncomingSessionEvent.java"


# instance fields
.field public mFt:Lcom/sec/internal/ims/csh/IshFileTransfer;

.field public mRemoteUri:Lcom/sec/ims/util/ImsUri;

.field public mSessionId:I

.field public mUserAlias:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILcom/sec/ims/util/ImsUri;Ljava/lang/String;Lcom/sec/internal/ims/csh/IshFileTransfer;)V
    .locals 0
    .param p1, "sessionId"    # I
    .param p2, "remoteUri"    # Lcom/sec/ims/util/ImsUri;
    .param p3, "userAlias"    # Ljava/lang/String;
    .param p4, "ft"    # Lcom/sec/internal/ims/csh/IshFileTransfer;

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput p1, p0, Lcom/sec/internal/ims/csh/event/IshIncomingSessionEvent;->mSessionId:I

    .line 27
    iput-object p2, p0, Lcom/sec/internal/ims/csh/event/IshIncomingSessionEvent;->mRemoteUri:Lcom/sec/ims/util/ImsUri;

    .line 28
    iput-object p3, p0, Lcom/sec/internal/ims/csh/event/IshIncomingSessionEvent;->mUserAlias:Ljava/lang/String;

    .line 29
    iput-object p4, p0, Lcom/sec/internal/ims/csh/event/IshIncomingSessionEvent;->mFt:Lcom/sec/internal/ims/csh/IshFileTransfer;

    .line 30
    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 34
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "IshIncomingSessionEvent [mSessionId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/csh/event/IshIncomingSessionEvent;->mSessionId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mRemoteUri="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/csh/event/IshIncomingSessionEvent;->mRemoteUri:Lcom/sec/ims/util/ImsUri;

    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mUserAlias="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/csh/event/IshIncomingSessionEvent;->mUserAlias:Ljava/lang/String;

    .line 35
    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mFt="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/csh/event/IshIncomingSessionEvent;->mFt:Lcom/sec/internal/ims/csh/IshFileTransfer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 34
    return-object v0
.end method
