.class public Lcom/sec/internal/ims/volte2/data/CallParams;
.super Ljava/lang/Object;
.source "CallParams.java"


# instance fields
.field private composerData:Landroid/os/Bundle;

.field private mAlertInfo:Ljava/lang/String;

.field private mAudioCodec:Ljava/lang/String;

.field private mAudioEarlyMediaDir:I

.field private mAudioRxTrackId:I

.field private mCmcDeviceId:Ljava/lang/String;

.field private mConferenceSupported:Ljava/lang/String;

.field private mFeatureCaps:Ljava/lang/String;

.field private mHistoryInfo:Ljava/lang/String;

.field private mIndicationFlag:I

.field private mIsFocus:Ljava/lang/String;

.field private mLocalHoldTone:Z

.field private mLocalVideoRTCPPort:I

.field private mLocalVideoRTPPort:I

.field private mModifySupported:Ljava/lang/String;

.field private mNumberPlus:Ljava/lang/String;

.field private mPLettering:Ljava/lang/String;

.field private mPhotoRing:Ljava/lang/String;

.field private mReferredBy:Ljava/lang/String;

.field private mRemoteVideoRTCPPort:I

.field private mRemoteVideoRTPPort:I

.field private mReplaces:Ljava/lang/String;

.field private mRetryAfter:I

.field private mSipCallId:Ljava/lang/String;

.field private mSipInviteMsg:Ljava/lang/String;

.field private mTTYModeType:Ljava/lang/String;

.field private mTerminatingId:Lcom/sec/ims/util/ImsUri;

.field private mVerstat:Ljava/lang/String;

.field private mVideoCrbtType:I

.field private mVideoHeight:I

.field private mVideoOrientation:I

.field private mVideoWidth:I

.field private misHDIcon:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    const/16 v0, 0x1e0

    iput v0, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mVideoWidth:I

    .line 36
    const/16 v0, 0x280

    iput v0, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mVideoHeight:I

    .line 45
    return-void
.end method


# virtual methods
.method public getAlertInfo()Ljava/lang/String;
    .locals 1

    .line 185
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mAlertInfo:Ljava/lang/String;

    return-object v0
.end method

.method public getAudioCodec()Ljava/lang/String;
    .locals 1

    .line 81
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mAudioCodec:Ljava/lang/String;

    return-object v0
.end method

.method public getAudioEarlyMediaDir()I
    .locals 1

    .line 308
    iget v0, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mAudioEarlyMediaDir:I

    return v0
.end method

.method public getAudioRxTrackId()I
    .locals 1

    .line 292
    iget v0, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mAudioRxTrackId:I

    return v0
.end method

.method public getCmcDeviceId()Ljava/lang/String;
    .locals 1

    .line 280
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mCmcDeviceId:Ljava/lang/String;

    return-object v0
.end method

.method public getComposerData()Landroid/os/Bundle;
    .locals 1

    .line 49
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->composerData:Landroid/os/Bundle;

    return-object v0
.end method

.method public getConferenceSupported()Ljava/lang/String;
    .locals 1

    .line 105
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mConferenceSupported:Ljava/lang/String;

    return-object v0
.end method

.method public getFeatureCaps()Ljava/lang/String;
    .locals 1

    .line 304
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mFeatureCaps:Ljava/lang/String;

    return-object v0
.end method

.method public getHistoryInfo()Ljava/lang/String;
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mHistoryInfo:Ljava/lang/String;

    return-object v0
.end method

.method public getIndicationFlag()I
    .locals 1

    .line 153
    iget v0, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mIndicationFlag:I

    return v0
.end method

.method public getIsFocus()Ljava/lang/String;
    .locals 1

    .line 113
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mIsFocus:Ljava/lang/String;

    return-object v0
.end method

.method public getLocalHoldTone()Z
    .locals 1

    .line 256
    iget-boolean v0, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mLocalHoldTone:Z

    return v0
.end method

.method public getLocalVideoRTCPPort()I
    .locals 1

    .line 129
    iget v0, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mLocalVideoRTCPPort:I

    return v0
.end method

.method public getLocalVideoRTPPort()I
    .locals 1

    .line 121
    iget v0, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mLocalVideoRTPPort:I

    return v0
.end method

.method public getModifyHeader()Ljava/lang/String;
    .locals 1

    .line 73
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mModifySupported:Ljava/lang/String;

    return-object v0
.end method

.method public getNumberPlus()Ljava/lang/String;
    .locals 1

    .line 89
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mNumberPlus:Ljava/lang/String;

    return-object v0
.end method

.method public getPLettering()Ljava/lang/String;
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mPLettering:Ljava/lang/String;

    return-object v0
.end method

.method public getPhotoRing()Ljava/lang/String;
    .locals 1

    .line 177
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mPhotoRing:Ljava/lang/String;

    return-object v0
.end method

.method public getRemoteVideoRTCPPort()I
    .locals 1

    .line 145
    iget v0, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mRemoteVideoRTCPPort:I

    return v0
.end method

.method public getRemoteVideoRTPPort()I
    .locals 1

    .line 137
    iget v0, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mRemoteVideoRTPPort:I

    return v0
.end method

.method public getReplaces()Ljava/lang/String;
    .locals 1

    .line 248
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mReplaces:Ljava/lang/String;

    return-object v0
.end method

.method public getRetryAfter()I
    .locals 1

    .line 169
    iget v0, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mRetryAfter:I

    return v0
.end method

.method public getSipCallId()Ljava/lang/String;
    .locals 1

    .line 217
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mSipCallId:Ljava/lang/String;

    return-object v0
.end method

.method public getSipInviteMsg()Ljava/lang/String;
    .locals 1

    .line 228
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mSipInviteMsg:Ljava/lang/String;

    return-object v0
.end method

.method public getTerminatingId()Lcom/sec/ims/util/ImsUri;
    .locals 1

    .line 236
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mTerminatingId:Lcom/sec/ims/util/ImsUri;

    return-object v0
.end method

.method public getVerstat()Ljava/lang/String;
    .locals 1

    .line 261
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mVerstat:Ljava/lang/String;

    return-object v0
.end method

.method public getVideoCrbtType()I
    .locals 1

    .line 193
    iget v0, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mVideoCrbtType:I

    return v0
.end method

.method public getVideoHeight()I
    .locals 1

    .line 276
    iget v0, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mVideoHeight:I

    return v0
.end method

.method public getVideoOrientation()I
    .locals 1

    .line 201
    iget v0, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mVideoOrientation:I

    return v0
.end method

.method public getVideoWidth()I
    .locals 1

    .line 268
    iget v0, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mVideoWidth:I

    return v0
.end method

.method public getisHDIcon()I
    .locals 1

    .line 161
    iget v0, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->misHDIcon:I

    return v0
.end method

.method public getttyType()Ljava/lang/String;
    .locals 1

    .line 97
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mTTYModeType:Ljava/lang/String;

    return-object v0
.end method

.method public setAlertInfo(Ljava/lang/String;)V
    .locals 0
    .param p1, "alertInfo"    # Ljava/lang/String;

    .line 189
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mAlertInfo:Ljava/lang/String;

    .line 190
    return-void
.end method

.method public setAudioCodec(Ljava/lang/String;)V
    .locals 0
    .param p1, "codec"    # Ljava/lang/String;

    .line 85
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mAudioCodec:Ljava/lang/String;

    .line 86
    return-void
.end method

.method public setAudioEarlyMediaDir(I)V
    .locals 0
    .param p1, "audioEarlyMediaDir"    # I

    .line 300
    iput p1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mAudioEarlyMediaDir:I

    .line 301
    return-void
.end method

.method public setAudioRxTrackId(I)V
    .locals 0
    .param p1, "value"    # I

    .line 288
    iput p1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mAudioRxTrackId:I

    .line 289
    return-void
.end method

.method public setCmcDeviceId(Ljava/lang/String;)V
    .locals 0
    .param p1, "cmcDeviceId"    # Ljava/lang/String;

    .line 284
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mCmcDeviceId:Ljava/lang/String;

    .line 285
    return-void
.end method

.method public setComposerData(Landroid/os/Bundle;)V
    .locals 0
    .param p1, "composerData"    # Landroid/os/Bundle;

    .line 53
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->composerData:Landroid/os/Bundle;

    .line 54
    return-void
.end method

.method public setConferenceSupported(Ljava/lang/String;)V
    .locals 0
    .param p1, "confSupported"    # Ljava/lang/String;

    .line 109
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mConferenceSupported:Ljava/lang/String;

    .line 110
    return-void
.end method

.method public setFeatureCaps(Ljava/lang/String;)V
    .locals 0
    .param p1, "featureCaps"    # Ljava/lang/String;

    .line 296
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mFeatureCaps:Ljava/lang/String;

    .line 297
    return-void
.end method

.method public setHistoryInfo(Ljava/lang/String;)V
    .locals 0
    .param p1, "text"    # Ljava/lang/String;

    .line 69
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mHistoryInfo:Ljava/lang/String;

    .line 70
    return-void
.end method

.method public setIndicationFlag(I)V
    .locals 0
    .param p1, "flag"    # I

    .line 157
    iput p1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mIndicationFlag:I

    .line 158
    return-void
.end method

.method public setIsFocus(Ljava/lang/String;)V
    .locals 0
    .param p1, "isFocus"    # Ljava/lang/String;

    .line 117
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mIsFocus:Ljava/lang/String;

    .line 118
    return-void
.end method

.method public setLocalHoldTone(Z)V
    .locals 0
    .param p1, "value"    # Z

    .line 252
    iput-boolean p1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mLocalHoldTone:Z

    .line 253
    return-void
.end method

.method public setLocalVideoRTCPPort(I)V
    .locals 0
    .param p1, "port"    # I

    .line 133
    iput p1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mLocalVideoRTCPPort:I

    .line 134
    return-void
.end method

.method public setLocalVideoRTPPort(I)V
    .locals 0
    .param p1, "port"    # I

    .line 125
    iput p1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mLocalVideoRTPPort:I

    .line 126
    return-void
.end method

.method public setModifyHeader(Ljava/lang/String;)V
    .locals 0
    .param p1, "text"    # Ljava/lang/String;

    .line 77
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mModifySupported:Ljava/lang/String;

    .line 78
    return-void
.end method

.method public setNumberPlus(Ljava/lang/String;)V
    .locals 0
    .param p1, "text"    # Ljava/lang/String;

    .line 93
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mNumberPlus:Ljava/lang/String;

    .line 94
    return-void
.end method

.method public setPhotoRing(Ljava/lang/String;)V
    .locals 0
    .param p1, "photoRing"    # Ljava/lang/String;

    .line 181
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mPhotoRing:Ljava/lang/String;

    .line 182
    return-void
.end method

.method public setReferredBy(Ljava/lang/String;)V
    .locals 0
    .param p1, "referredBy"    # Ljava/lang/String;

    .line 213
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mReferredBy:Ljava/lang/String;

    .line 214
    return-void
.end method

.method public setRemoteVideoRTCPPort(I)V
    .locals 0
    .param p1, "port"    # I

    .line 149
    iput p1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mRemoteVideoRTCPPort:I

    .line 150
    return-void
.end method

.method public setRemoteVideoRTPPort(I)V
    .locals 0
    .param p1, "port"    # I

    .line 141
    iput p1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mRemoteVideoRTPPort:I

    .line 142
    return-void
.end method

.method public setReplaces(Ljava/lang/String;)V
    .locals 0
    .param p1, "value"    # Ljava/lang/String;

    .line 244
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mReplaces:Ljava/lang/String;

    .line 245
    return-void
.end method

.method public setSipCallId(Ljava/lang/String;)V
    .locals 0
    .param p1, "sipCallId"    # Ljava/lang/String;

    .line 221
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mSipCallId:Ljava/lang/String;

    .line 222
    return-void
.end method

.method public setSipInviteMsg(Ljava/lang/String;)V
    .locals 0
    .param p1, "invite"    # Ljava/lang/String;

    .line 232
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mSipInviteMsg:Ljava/lang/String;

    .line 233
    return-void
.end method

.method public setTerminatingId(Lcom/sec/ims/util/ImsUri;)V
    .locals 0
    .param p1, "terminatingId"    # Lcom/sec/ims/util/ImsUri;

    .line 240
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mTerminatingId:Lcom/sec/ims/util/ImsUri;

    .line 241
    return-void
.end method

.method public setVerstat(Ljava/lang/String;)V
    .locals 0
    .param p1, "verstat"    # Ljava/lang/String;

    .line 259
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mVerstat:Ljava/lang/String;

    return-void
.end method

.method public setVideoCrbtType(I)V
    .locals 0
    .param p1, "videoCrbtType"    # I

    .line 197
    iput p1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mVideoCrbtType:I

    .line 198
    return-void
.end method

.method public setVideoHeight(I)V
    .locals 0
    .param p1, "value"    # I

    .line 272
    iput p1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mVideoHeight:I

    .line 273
    return-void
.end method

.method public setVideoOrientation(I)V
    .locals 0
    .param p1, "videoOrientation"    # I

    .line 205
    iput p1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mVideoOrientation:I

    .line 206
    return-void
.end method

.method public setVideoWidth(I)V
    .locals 0
    .param p1, "value"    # I

    .line 264
    iput p1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mVideoWidth:I

    .line 265
    return-void
.end method

.method public setisHDIcon(I)V
    .locals 0
    .param p1, "flag"    # I

    .line 165
    iput p1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->misHDIcon:I

    .line 166
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 313
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CallParams [mPLettering="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mPLettering:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mHistoryInfo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mHistoryInfo:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mModifySupported="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mModifySupported:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mAudioCodec="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mAudioCodec:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mNumberPlus="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mNumberPlus:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mTTYModeType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mTTYModeType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mConferenceSupported="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mConferenceSupported:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mIsFocus="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mIsFocus:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mIndicationFlag="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mIndicationFlag:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", misHDIcon="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->misHDIcon:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mPhotoRing="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mPhotoRing:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mLocalVideoRTPPort="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mLocalVideoRTPPort:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mLocalVideoRTCPPort="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mLocalVideoRTCPPort:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mRemoteVideoRTPPort="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mRemoteVideoRTPPort:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mRemoteVideoRTCPPort="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mRemoteVideoRTCPPort:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mRetryAfter="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mRetryAfter:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mAlertInfo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mAlertInfo:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mVideoOrientation="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mVideoOrientation:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mReferredBy="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mReferredBy:Ljava/lang/String;

    .line 323
    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mSipCallId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mSipCallId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mLocalHoldTone="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mLocalHoldTone:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mVideoWidth="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mVideoWidth:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mVideoHeight="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mVideoHeight:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mVideoCrbtType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mVideoCrbtType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mFeatureCaps="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mFeatureCaps:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mAudioEarlyMediaDir="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mAudioEarlyMediaDir:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mVerstat="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/data/CallParams;->mVerstat:Ljava/lang/String;

    .line 327
    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 313
    return-object v0
.end method
