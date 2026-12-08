.class public Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;
.super Ljava/lang/Object;
.source "CABConsumerRequest.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/scab/CABConsumerRequest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Range"
.end annotation


# instance fields
.field public mHighId:J

.field public mLowId:J

.field public mSize:Ljava/lang/Long;


# direct methods
.method public constructor <init>(JJ)V
    .locals 4
    .param p1, "lowId"    # J
    .param p3, "highId"    # J

    .line 144
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 145
    iput-wide p1, p0, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;->mLowId:J

    .line 146
    iput-wide p3, p0, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;->mHighId:J

    .line 147
    iget-wide v0, p0, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;->mHighId:J

    iget-wide v2, p0, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;->mLowId:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;->mSize:Ljava/lang/Long;

    .line 148
    return-void
.end method


# virtual methods
.method public getSize()J
    .locals 2

    .line 151
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;->mSize:Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 156
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v1, p0, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;->mLowId:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string/jumbo v1, "~"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;->mHighId:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
