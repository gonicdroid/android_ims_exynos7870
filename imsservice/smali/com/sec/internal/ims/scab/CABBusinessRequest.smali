.class public Lcom/sec/internal/ims/scab/CABBusinessRequest;
.super Ljava/lang/Object;
.source "CABBusinessRequest.java"


# instance fields
.field public mAction:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

.field public mFileName:Ljava/lang/String;

.field public mIMPU:Ljava/lang/String;

.field public mMSISDN:Ljava/lang/String;

.field public mRequestId:I

.field public mRowId:J

.field public mXDMAction:I

.field public mXDMContactId:Ljava/lang/String;

.field public mXDMContactPosition:I


# direct methods
.method public constructor <init>(IJLjava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .locals 1
    .param p1, "requestId"    # I
    .param p2, "rowId"    # J
    .param p4, "msisdn"    # Ljava/lang/String;
    .param p5, "xdmAction"    # I
    .param p6, "impu"    # Ljava/lang/String;
    .param p7, "fileName"    # Ljava/lang/String;
    .param p8, "contactPosition"    # I
    .param p9, "xdmContactId"    # Ljava/lang/String;

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-wide p2, p0, Lcom/sec/internal/ims/scab/CABBusinessRequest;->mRowId:J

    .line 21
    iput p1, p0, Lcom/sec/internal/ims/scab/CABBusinessRequest;->mRequestId:I

    .line 22
    iput-object p4, p0, Lcom/sec/internal/ims/scab/CABBusinessRequest;->mMSISDN:Ljava/lang/String;

    .line 23
    iput p5, p0, Lcom/sec/internal/ims/scab/CABBusinessRequest;->mXDMAction:I

    .line 24
    iput-object p6, p0, Lcom/sec/internal/ims/scab/CABBusinessRequest;->mIMPU:Ljava/lang/String;

    .line 25
    iput-object p7, p0, Lcom/sec/internal/ims/scab/CABBusinessRequest;->mFileName:Ljava/lang/String;

    .line 26
    iput p8, p0, Lcom/sec/internal/ims/scab/CABBusinessRequest;->mXDMContactPosition:I

    .line 27
    invoke-static {p5}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->fromXdmAction(I)Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/scab/CABBusinessRequest;->mAction:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    .line 28
    iput-object p9, p0, Lcom/sec/internal/ims/scab/CABBusinessRequest;->mXDMContactId:Ljava/lang/String;

    .line 29
    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 3

    .line 33
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CABBusinessRequest:[ rowid:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/sec/internal/ims/scab/CABBusinessRequest;->mRowId:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", requestid: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/scab/CABBusinessRequest;->mRequestId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", MSISDN: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABBusinessRequest;->mMSISDN:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", action:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/scab/CABBusinessRequest;->mXDMAction:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",impu: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABBusinessRequest;->mIMPU:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", filename:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABBusinessRequest;->mFileName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", xdmContactid: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABBusinessRequest;->mXDMContactId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mXDMContactPosition:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/scab/CABBusinessRequest;->mXDMContactPosition:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " ]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
