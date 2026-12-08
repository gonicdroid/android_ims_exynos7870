.class public Lcom/sec/internal/ims/scab/data/CABRequest;
.super Ljava/lang/Object;
.source "CABRequest.java"


# instance fields
.field public final mAssociatedIds:Ljava/lang/String;

.field public final mBody:Ljava/lang/String;

.field public final mContactId:Ljava/lang/String;

.field public final mEntity:Ljava/lang/String;

.field public final mEtag:Ljava/lang/String;

.field public final mName:Ljava/lang/String;

.field public final mRid:I

.field public final mSIT:Ljava/lang/String;

.field public final mUuid:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 10
    .param p1, "rid"    # I
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "entity"    # Ljava/lang/String;
    .param p4, "sit"    # Ljava/lang/String;

    .line 15
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v9}, Lcom/sec/internal/ims/scab/data/CABRequest;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 16
    return-void
.end method

.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "rid"    # I
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "entity"    # Ljava/lang/String;
    .param p4, "sit"    # Ljava/lang/String;
    .param p5, "contactId"    # Ljava/lang/String;
    .param p6, "body"    # Ljava/lang/String;
    .param p7, "associatedIds"    # Ljava/lang/String;
    .param p8, "clientUid"    # Ljava/lang/String;
    .param p9, "etag"    # Ljava/lang/String;

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput p1, p0, Lcom/sec/internal/ims/scab/data/CABRequest;->mRid:I

    .line 27
    iput-object p2, p0, Lcom/sec/internal/ims/scab/data/CABRequest;->mName:Ljava/lang/String;

    .line 28
    iput-object p3, p0, Lcom/sec/internal/ims/scab/data/CABRequest;->mEntity:Ljava/lang/String;

    .line 29
    iput-object p4, p0, Lcom/sec/internal/ims/scab/data/CABRequest;->mSIT:Ljava/lang/String;

    .line 30
    iput-object p5, p0, Lcom/sec/internal/ims/scab/data/CABRequest;->mContactId:Ljava/lang/String;

    .line 31
    iput-object p6, p0, Lcom/sec/internal/ims/scab/data/CABRequest;->mBody:Ljava/lang/String;

    .line 32
    iput-object p7, p0, Lcom/sec/internal/ims/scab/data/CABRequest;->mAssociatedIds:Ljava/lang/String;

    .line 33
    iput-object p8, p0, Lcom/sec/internal/ims/scab/data/CABRequest;->mUuid:Ljava/lang/String;

    .line 34
    iput-object p9, p0, Lcom/sec/internal/ims/scab/data/CABRequest;->mEtag:Ljava/lang/String;

    .line 35
    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 39
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CABRequest [mRid = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/scab/data/CABRequest;->mRid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mName = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/data/CABRequest;->mName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mEntity = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/data/CABRequest;->mEntity:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mSIT = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/data/CABRequest;->mSIT:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mContactId = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/data/CABRequest;->mContactId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mBody = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/data/CABRequest;->mBody:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mAssociatedIds = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/data/CABRequest;->mAssociatedIds:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mUuid = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/data/CABRequest;->mUuid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mEtag = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/data/CABRequest;->mEtag:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
