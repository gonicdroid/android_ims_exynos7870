.class public Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;
.super Ljava/lang/Object;
.source "IMSMediaEvent.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$AudioRtpStats;,
        Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;
    }
.end annotation


# static fields
.field public static final AUDIO_FIRST_RTPRX_RECV:I = 0x1d

.field public static final AUDIO_FIRST_RTPTX_SEND:I = 0x12

.field public static final AUDIO_RTCP_TIMEOUT:I = 0x3d

.field public static final AUDIO_RTP_STATS:I = 0x20

.field public static final AUDIO_RTP_TIMEOUT:I = 0x1c

.field public static final AUDIO_RTP_TIMEOUT_CLEAR:I = 0x1f

.field public static final CAM_DISABLED_ERROR:I = 0x10

.field public static final DTMF_RECEIVED:I = 0x0

.field public static final EPDG_DL_INFO:I = 0x4e

.field public static final EVENT_TYPE_AUDIO:I = 0x0

.field public static final EVENT_TYPE_DTMF:I = 0x4

.field public static final EVENT_TYPE_RELAY_STREAM:I = 0x3

.field public static final EVENT_TYPE_TEXT:I = 0x2

.field public static final EVENT_TYPE_VIDEO:I = 0x1

.field public static final RECORD_ERROR_FILEOPEARTION:I = 0x2

.field public static final RECORD_ERROR_NO_SPACE:I = 0x1

.field public static final RELAY_CHANNEL_ESTABLISHED:I = 0x0

.field public static final RELAY_CHANNEL_HOLDED:I = 0x4

.field public static final RELAY_CHANNEL_RESUMED:I = 0x5

.field public static final RELAY_CHANNEL_STARTED:I = 0x2

.field public static final RELAY_CHANNEL_STOPED:I = 0x3

.field public static final RELAY_CHANNEL_TERMINATED:I = 0x1

.field public static final RELAY_ECHOLOCATE_RESULT:I = 0x5

.field public static final RELAY_HOLD_STREAM:I = 0xa

.field public static final RELAY_RESUME_STREAM:I = 0xb

.field public static final RELAY_RTCP_TIMEOUT:I = 0x4

.field public static final RELAY_RTP_TIMEOUT:I = 0x3

.field public static final RELAY_STREAM_CREATED:I = 0x0

.field public static final RELAY_STREAM_DELETED:I = 0x1

.field public static final RELAY_STREAM_UPDATED:I = 0x2

.field public static final TEXT_PACKET_RECEIVED:I = 0x1

.field public static final TEXT_RTP_TIMEOUT:I = 0x2

.field public static final VIDEO_RESP_RTCP_REPORT:I = 0x75

.field public static final VIDEO_RTCP_TIMEOUT:I = 0x15

.field public static final VIDEO_RTCP_TIMEOUT_CLEAR:I = 0x17

.field public static final VIDEO_RTP_TIMEOUT:I = 0x14

.field public static final VIDEO_RTP_TIMEOUT_CLEAR:I = 0x16


# instance fields
.field private mAudioEvent:I

.field private mAudioRtpStats:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$AudioRtpStats;

.field private mCameraId:I

.field private mChannelId:I

.field private mDtmKey:I

.field private mDtmfEvent:I

.field private mFileName:Ljava/lang/String;

.field private mHeight:I

.field private mIsHeldCall:Z

.field private mIsNearEnd:Z

.field private mPhoneId:I

.field private mRelayChannelEvent:I

.field private mRelayChannelId:I

.field private mRelayRtpStats:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$AudioRtpStats;

.field private mRelayStreamEvent:I

.field private mRtpLossRate:Lcom/sec/internal/ims/volte2/data/RtpLossRateNoti;

.field private mRttText:Ljava/lang/String;

.field private mRttTextLen:I

.field private mSessionID:I

.field private mState:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

.field private mStreamId:I

.field private mTextEvent:I

.field private mVideoEvent:I

.field private mWidth:I


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 194
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    sget-object v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->NOT_INITIALIZED:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mState:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    .line 8
    const/4 v0, -0x1

    iput v0, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mPhoneId:I

    .line 9
    iput v0, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mSessionID:I

    .line 10
    iput v0, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mCameraId:I

    .line 11
    iput v0, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mChannelId:I

    .line 12
    iput v0, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mStreamId:I

    .line 13
    iput v0, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mRelayChannelId:I

    .line 14
    iput v0, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mAudioEvent:I

    .line 15
    iput v0, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mVideoEvent:I

    .line 16
    iput v0, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mTextEvent:I

    .line 17
    iput v0, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mRelayStreamEvent:I

    .line 18
    iput v0, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mRelayChannelEvent:I

    .line 19
    iput v0, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mDtmfEvent:I

    .line 20
    iput v0, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mDtmKey:I

    .line 21
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mIsNearEnd:Z

    .line 22
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mFileName:Ljava/lang/String;

    .line 23
    iput-boolean v1, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mIsHeldCall:Z

    .line 24
    iput v0, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mWidth:I

    .line 25
    iput v0, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mHeight:I

    .line 26
    iput-object v2, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mRttText:Ljava/lang/String;

    .line 27
    iput v0, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mRttTextLen:I

    .line 187
    iput-object v2, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mRtpLossRate:Lcom/sec/internal/ims/volte2/data/RtpLossRateNoti;

    .line 188
    iput-object v2, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mAudioRtpStats:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$AudioRtpStats;

    .line 189
    iput-object v2, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mRelayRtpStats:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$AudioRtpStats;

    .line 196
    return-void
.end method


# virtual methods
.method public getAudioEvent()I
    .locals 1

    .line 279
    iget v0, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mAudioEvent:I

    return v0
.end method

.method public getAudioRtpStats()Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$AudioRtpStats;
    .locals 1

    .line 291
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mAudioRtpStats:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$AudioRtpStats;

    return-object v0
.end method

.method public getCameraId()I
    .locals 1

    .line 223
    iget v0, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mCameraId:I

    return v0
.end method

.method public getChannelId()I
    .locals 1

    .line 255
    iget v0, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mChannelId:I

    return v0
.end method

.method public getDtmfEvent()I
    .locals 1

    .line 395
    iget v0, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mDtmfEvent:I

    return v0
.end method

.method public getDtmfKey()I
    .locals 1

    .line 407
    iget v0, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mDtmKey:I

    return v0
.end method

.method public getFileName()Ljava/lang/String;
    .locals 1

    .line 239
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mFileName:Ljava/lang/String;

    return-object v0
.end method

.method public getHeight()I
    .locals 1

    .line 371
    iget v0, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mHeight:I

    return v0
.end method

.method public getIsNearEnd()Z
    .locals 1

    .line 231
    iget-boolean v0, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mIsNearEnd:Z

    return v0
.end method

.method public getPhoneId()I
    .locals 1

    .line 211
    iget v0, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mPhoneId:I

    return v0
.end method

.method public getRelayChannelEvent()I
    .locals 1

    .line 351
    iget v0, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mRelayChannelEvent:I

    return v0
.end method

.method public getRelayChannelId()I
    .locals 1

    .line 271
    iget v0, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mRelayChannelId:I

    return v0
.end method

.method public getRelayRtpStats()Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$AudioRtpStats;
    .locals 1

    .line 343
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mRelayRtpStats:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$AudioRtpStats;

    return-object v0
.end method

.method public getRelayStreamEvent()I
    .locals 1

    .line 331
    iget v0, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mRelayStreamEvent:I

    return v0
.end method

.method public getRtpLossRate()Lcom/sec/internal/ims/volte2/data/RtpLossRateNoti;
    .locals 1

    .line 299
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mRtpLossRate:Lcom/sec/internal/ims/volte2/data/RtpLossRateNoti;

    return-object v0
.end method

.method public getRttText()Ljava/lang/String;
    .locals 1

    .line 379
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mRttText:Ljava/lang/String;

    return-object v0
.end method

.method public getRttTextLen()I
    .locals 1

    .line 387
    iget v0, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mRttTextLen:I

    return v0
.end method

.method public getSessionID()I
    .locals 1

    .line 219
    iget v0, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mSessionID:I

    return v0
.end method

.method public getState()Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;
    .locals 1

    .line 203
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mState:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    return-object v0
.end method

.method public getStreamId()I
    .locals 1

    .line 263
    iget v0, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mStreamId:I

    return v0
.end method

.method public getTextEvent()I
    .locals 1

    .line 311
    iget v0, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mTextEvent:I

    return v0
.end method

.method public getVideoEvent()I
    .locals 1

    .line 319
    iget v0, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mVideoEvent:I

    return v0
.end method

.method public getWidth()I
    .locals 1

    .line 363
    iget v0, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mWidth:I

    return v0
.end method

.method public isAudioEvent()Z
    .locals 2

    .line 283
    iget v0, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mAudioEvent:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isDtmfEvent()Z
    .locals 2

    .line 399
    iget v0, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mDtmfEvent:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isHeldCall()Z
    .locals 1

    .line 247
    iget-boolean v0, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mIsHeldCall:Z

    return v0
.end method

.method public isRelayChannelEvent()Z
    .locals 2

    .line 355
    iget v0, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mRelayChannelEvent:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isRelayStreamEvent()Z
    .locals 2

    .line 335
    iget v0, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mRelayStreamEvent:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isTextEvent()Z
    .locals 2

    .line 315
    iget v0, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mTextEvent:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isVideoEvent()Z
    .locals 2

    .line 323
    iget v0, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mVideoEvent:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public setAudioEvent(I)V
    .locals 0
    .param p1, "audioEvent"    # I

    .line 275
    iput p1, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mAudioEvent:I

    .line 276
    return-void
.end method

.method public setAudioRtpStats(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$AudioRtpStats;)V
    .locals 0
    .param p1, "audioRtpStats"    # Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$AudioRtpStats;

    .line 287
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mAudioRtpStats:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$AudioRtpStats;

    .line 288
    return-void
.end method

.method public setChannelId(I)V
    .locals 0
    .param p1, "channelId"    # I

    .line 251
    iput p1, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mChannelId:I

    .line 252
    return-void
.end method

.method public setDtmfEvent(I)V
    .locals 0
    .param p1, "dtmfEvent"    # I

    .line 391
    iput p1, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mDtmfEvent:I

    .line 392
    return-void
.end method

.method public setDtmfKey(I)V
    .locals 0
    .param p1, "dtmfKey"    # I

    .line 403
    iput p1, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mDtmKey:I

    .line 404
    return-void
.end method

.method public setFileName(Ljava/lang/String;)V
    .locals 0
    .param p1, "fileName"    # Ljava/lang/String;

    .line 235
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mFileName:Ljava/lang/String;

    .line 236
    return-void
.end method

.method public setHeight(I)V
    .locals 0
    .param p1, "height"    # I

    .line 367
    iput p1, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mHeight:I

    .line 368
    return-void
.end method

.method public setIsHeldCall(Z)V
    .locals 0
    .param p1, "isHeldCall"    # Z

    .line 243
    iput-boolean p1, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mIsHeldCall:Z

    .line 244
    return-void
.end method

.method public setIsNearEnd(Z)V
    .locals 0
    .param p1, "isNearEnd"    # Z

    .line 227
    iput-boolean p1, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mIsNearEnd:Z

    .line 228
    return-void
.end method

.method public setPhoneId(I)V
    .locals 0
    .param p1, "phoneId"    # I

    .line 207
    iput p1, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mPhoneId:I

    .line 208
    return-void
.end method

.method public setRelayChannelEvent(I)V
    .locals 0
    .param p1, "relayChannelEvent"    # I

    .line 347
    iput p1, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mRelayChannelEvent:I

    .line 348
    return-void
.end method

.method public setRelayChannelId(I)V
    .locals 0
    .param p1, "relayChannelId"    # I

    .line 267
    iput p1, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mRelayChannelId:I

    .line 268
    return-void
.end method

.method public setRelayRtpStats(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$AudioRtpStats;)V
    .locals 0
    .param p1, "relayRtpStats"    # Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$AudioRtpStats;

    .line 339
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mRelayRtpStats:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$AudioRtpStats;

    .line 340
    return-void
.end method

.method public setRelayStreamEvent(I)V
    .locals 0
    .param p1, "relayStreamEvent"    # I

    .line 327
    iput p1, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mRelayStreamEvent:I

    .line 328
    return-void
.end method

.method public setRtpLossRate(Lcom/sec/internal/ims/volte2/data/RtpLossRateNoti;)V
    .locals 0
    .param p1, "rtpLossRate"    # Lcom/sec/internal/ims/volte2/data/RtpLossRateNoti;

    .line 295
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mRtpLossRate:Lcom/sec/internal/ims/volte2/data/RtpLossRateNoti;

    .line 296
    return-void
.end method

.method public setRttText(Ljava/lang/String;)V
    .locals 0
    .param p1, "text"    # Ljava/lang/String;

    .line 375
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mRttText:Ljava/lang/String;

    .line 376
    return-void
.end method

.method public setRttTextLen(I)V
    .locals 0
    .param p1, "len"    # I

    .line 383
    iput p1, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mRttTextLen:I

    .line 384
    return-void
.end method

.method public setSessionID(I)V
    .locals 0
    .param p1, "sessionID"    # I

    .line 215
    iput p1, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mSessionID:I

    .line 216
    return-void
.end method

.method public setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V
    .locals 0
    .param p1, "state"    # Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    .line 199
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mState:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    .line 200
    return-void
.end method

.method public setStreamId(I)V
    .locals 0
    .param p1, "streamId"    # I

    .line 259
    iput p1, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mStreamId:I

    .line 260
    return-void
.end method

.method public setTextEvent(I)V
    .locals 0
    .param p1, "textEvent"    # I

    .line 307
    iput p1, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mTextEvent:I

    .line 308
    return-void
.end method

.method public setVideoEvent(I)V
    .locals 0
    .param p1, "videoEvent"    # I

    .line 303
    iput p1, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mVideoEvent:I

    .line 304
    return-void
.end method

.method public setWidth(I)V
    .locals 0
    .param p1, "width"    # I

    .line 359
    iput p1, p0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->mWidth:I

    .line 360
    return-void
.end method
