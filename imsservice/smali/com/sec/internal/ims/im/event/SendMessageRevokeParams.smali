.class public final Lcom/sec/internal/ims/im/event/SendMessageRevokeParams;
.super Ljava/lang/Object;
.source "SendMessageRevokeParams.java"


# instance fields
.field public final mCallback:Landroid/os/Message;

.field public mContributionId:Ljava/lang/String;

.field public mConversationId:Ljava/lang/String;

.field public final mImdnId:Ljava/lang/String;

.field public mOwnImsi:Ljava/lang/String;

.field public final mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

.field public final mUri:Lcom/sec/ims/util/ImsUri;


# direct methods
.method public constructor <init>(Lcom/sec/ims/util/ImsUri;Ljava/lang/String;Lcom/sec/ims/util/ImsUri;Landroid/os/Message;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p2, "imdnId"    # Ljava/lang/String;
    .param p3, "preferredLineUri"    # Lcom/sec/ims/util/ImsUri;
    .param p4, "callback"    # Landroid/os/Message;
    .param p5, "conversationId"    # Ljava/lang/String;
    .param p6, "contributionId"    # Ljava/lang/String;
    .param p7, "ownImsi"    # Ljava/lang/String;

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-object p1, p0, Lcom/sec/internal/ims/im/event/SendMessageRevokeParams;->mUri:Lcom/sec/ims/util/ImsUri;

    .line 31
    iput-object p2, p0, Lcom/sec/internal/ims/im/event/SendMessageRevokeParams;->mImdnId:Ljava/lang/String;

    .line 32
    iput-object p3, p0, Lcom/sec/internal/ims/im/event/SendMessageRevokeParams;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    .line 33
    iput-object p4, p0, Lcom/sec/internal/ims/im/event/SendMessageRevokeParams;->mCallback:Landroid/os/Message;

    .line 34
    iput-object p5, p0, Lcom/sec/internal/ims/im/event/SendMessageRevokeParams;->mConversationId:Ljava/lang/String;

    .line 35
    iput-object p6, p0, Lcom/sec/internal/ims/im/event/SendMessageRevokeParams;->mContributionId:Ljava/lang/String;

    .line 36
    iput-object p7, p0, Lcom/sec/internal/ims/im/event/SendMessageRevokeParams;->mOwnImsi:Ljava/lang/String;

    .line 37
    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 41
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SendRevokeParams [mUri="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/SendMessageRevokeParams;->mUri:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mImdnId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/SendMessageRevokeParams;->mImdnId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mPreferredLineUri="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/SendMessageRevokeParams;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    .line 43
    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mCallback="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/SendMessageRevokeParams;->mCallback:Landroid/os/Message;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mConversationId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/SendMessageRevokeParams;->mConversationId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mContributionId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/SendMessageRevokeParams;->mContributionId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 41
    return-object v0
.end method
