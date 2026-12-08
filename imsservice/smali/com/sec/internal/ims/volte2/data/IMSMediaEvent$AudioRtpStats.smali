.class public Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$AudioRtpStats;
.super Ljava/lang/Object;
.source "IMSMediaEvent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AudioRtpStats"
.end annotation


# instance fields
.field public mChannelId:I

.field public mDelay:I

.field public mDirection:I

.field public mJitter:I

.field public mLossData:I

.field public mMeasuredPeriod:I


# direct methods
.method public constructor <init>(IIIIII)V
    .locals 0
    .param p1, "channelId"    # I
    .param p2, "lossdata"    # I
    .param p3, "delay"    # I
    .param p4, "jitter"    # I
    .param p5, "measuredPeriod"    # I
    .param p6, "direction"    # I

    .line 177
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 178
    iput p1, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$AudioRtpStats;->mChannelId:I

    .line 179
    iput p2, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$AudioRtpStats;->mLossData:I

    .line 180
    iput p3, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$AudioRtpStats;->mDelay:I

    .line 181
    iput p4, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$AudioRtpStats;->mJitter:I

    .line 182
    iput p5, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$AudioRtpStats;->mMeasuredPeriod:I

    .line 183
    iput p6, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$AudioRtpStats;->mDirection:I

    .line 184
    return-void
.end method
