.class public Lcom/sec/internal/ims/im/event/RemoveParticipantsParams;
.super Ljava/lang/Object;
.source "RemoveParticipantsParams.java"


# instance fields
.field public final mCallback:Landroid/os/Message;

.field public final mPreferredUri:Lcom/sec/ims/util/ImsUri;

.field public final mRawHandle:Ljava/lang/Object;

.field public final mRemovedParticipants:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;"
        }
    .end annotation
.end field

.field public final mReqKey:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Ljava/util/List;Landroid/os/Message;Lcom/sec/ims/util/ImsUri;)V
    .locals 1
    .param p1, "mRawHandle"    # Ljava/lang/Object;
    .param p3, "mCallback"    # Landroid/os/Message;
    .param p4, "preferredUri"    # Lcom/sec/ims/util/ImsUri;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;",
            "Landroid/os/Message;",
            "Lcom/sec/ims/util/ImsUri;",
            ")V"
        }
    .end annotation

    .line 19
    .local p2, "removedParticipants":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    invoke-static {}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateUuid()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/event/RemoveParticipantsParams;->mReqKey:Ljava/lang/String;

    .line 20
    iput-object p1, p0, Lcom/sec/internal/ims/im/event/RemoveParticipantsParams;->mRawHandle:Ljava/lang/Object;

    .line 21
    iput-object p2, p0, Lcom/sec/internal/ims/im/event/RemoveParticipantsParams;->mRemovedParticipants:Ljava/util/List;

    .line 22
    iput-object p3, p0, Lcom/sec/internal/ims/im/event/RemoveParticipantsParams;->mCallback:Landroid/os/Message;

    .line 23
    iput-object p4, p0, Lcom/sec/internal/ims/im/event/RemoveParticipantsParams;->mPreferredUri:Lcom/sec/ims/util/ImsUri;

    .line 24
    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 28
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RemoveParticipantParams [mRawHandle="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/RemoveParticipantsParams;->mRawHandle:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mRemovedParticipants="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/RemoveParticipantsParams;->mRemovedParticipants:Ljava/util/List;

    .line 29
    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mCallback="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/RemoveParticipantsParams;->mCallback:Landroid/os/Message;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mReqKey="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/RemoveParticipantsParams;->mReqKey:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mPreferredUri="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/RemoveParticipantsParams;->mPreferredUri:Lcom/sec/ims/util/ImsUri;

    .line 32
    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 28
    return-object v0
.end method
