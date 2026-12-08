.class Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;
.super Ljava/lang/Object;
.source "ImsMediaController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/volte2/util/ImsMediaController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "RelayStreams"
.end annotation


# instance fields
.field private mBoundStreamId:I

.field private mRelayChannelId:I

.field private mSessionId:I

.field private mStreamId:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1453
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1448
    const/4 v0, -0x1

    iput v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->mStreamId:I

    .line 1449
    iput v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->mSessionId:I

    .line 1450
    iput v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->mBoundStreamId:I

    .line 1451
    iput v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->mRelayChannelId:I

    .line 1454
    invoke-static {}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->access$100()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RelayStreams"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1455
    return-void
.end method

.method public constructor <init>(II)V
    .locals 3
    .param p1, "streamId"    # I
    .param p2, "sessionId"    # I

    .line 1457
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1448
    const/4 v0, -0x1

    iput v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->mStreamId:I

    .line 1449
    iput v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->mSessionId:I

    .line 1450
    iput v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->mBoundStreamId:I

    .line 1451
    iput v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->mRelayChannelId:I

    .line 1458
    invoke-static {}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->access$100()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "RelayStreams id: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " sessionId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1459
    iput p1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->mStreamId:I

    .line 1460
    iput p2, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->mSessionId:I

    .line 1461
    return-void
.end method

.method public constructor <init>(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;)V
    .locals 3
    .param p1, "relayStreamEvent"    # Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;

    .line 1463
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1448
    const/4 v0, -0x1

    iput v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->mStreamId:I

    .line 1449
    iput v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->mSessionId:I

    .line 1450
    iput v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->mBoundStreamId:I

    .line 1451
    iput v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->mRelayChannelId:I

    .line 1464
    invoke-static {}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->access$100()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "RelayStreams id: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getStreamId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " sessionId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1465
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getSessionID()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " state: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1466
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getRelayStreamEvent()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1464
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1467
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getStreamId()I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->mStreamId:I

    .line 1468
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getSessionID()I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->mSessionId:I

    .line 1469
    return-void
.end method


# virtual methods
.method public getBoundStreamId()I
    .locals 1

    .line 1484
    iget v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->mBoundStreamId:I

    return v0
.end method

.method public getRelayChannelId()I
    .locals 1

    .line 1492
    iget v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->mRelayChannelId:I

    return v0
.end method

.method public getSessionId()I
    .locals 1

    .line 1476
    iget v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->mSessionId:I

    return v0
.end method

.method public getStreamId()I
    .locals 1

    .line 1472
    iget v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->mStreamId:I

    return v0
.end method

.method public setBoundStreamId(I)V
    .locals 0
    .param p1, "boundStreamId"    # I

    .line 1480
    iput p1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->mBoundStreamId:I

    .line 1481
    return-void
.end method

.method public setRelayChannelId(I)V
    .locals 0
    .param p1, "relayChannelId"    # I

    .line 1488
    iput p1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->mRelayChannelId:I

    .line 1489
    return-void
.end method
