.class public interface abstract Lcom/sec/internal/ims/volte2/IVolteServiceModule;
.super Ljava/lang/Object;
.source "IVolteServiceModule.java"


# virtual methods
.method public abstract convertEccCatToUrn(I)Ljava/lang/String;
.end method

.method public abstract convertEccCatToUrnSpecificKor(I)Ljava/lang/String;
.end method

.method public abstract convertUrnToEccCat(Ljava/lang/String;)I
.end method

.method public abstract getActiveCmcCallEstablishTime()J
.end method

.method public abstract getActiveImpu()Lcom/sec/ims/util/ImsUri;
.end method

.method public abstract getAutomaticMode()Z
.end method

.method public abstract getCallCount()[I
.end method

.method public abstract getCallCount(I)[I
.end method

.method public abstract getCmcCallEstablishTime(Ljava/lang/String;)J
.end method

.method public abstract getDefaultPhoneId()I
.end method

.method public abstract getEpdgManager()Lcom/sec/epdg/EpdgManager;
.end method

.method public abstract getForegroundSession()Lcom/sec/internal/ims/volte2/ImsCallSession;
.end method

.method public abstract getForegroundSession(I)Lcom/sec/internal/ims/volte2/ImsCallSession;
.end method

.method public abstract getImsMediaController()Lcom/sec/internal/ims/volte2/util/IImsMediaController;
.end method

.method public abstract getLastRegiErrorCode(I)I
.end method

.method public abstract getLteEpsOnlyAttached(I)Z
.end method

.method public abstract getMdecTypeWithRegId(I)I
.end method

.method public abstract getMdecTypeWithSessionId(I)I
.end method

.method public abstract getMergeCallType(IZ)I
.end method

.method public abstract getNetwork()Lcom/sec/internal/ims/net/NetworkEvent;
.end method

.method public abstract getNetwork(I)Lcom/sec/internal/ims/net/NetworkEvent;
.end method

.method public abstract getPSDataDetails(I)Landroid/content/ContentValues;
.end method

.method public abstract getRttDbrTimer(I)J
.end method

.method public abstract getRttMode()I
.end method

.method public abstract getRttMode(I)I
.end method

.method public abstract getSession(I)Lcom/sec/internal/ims/volte2/ImsCallSession;
.end method

.method public abstract getSessionByCallId(I)Lcom/sec/internal/ims/volte2/ImsCallSession;
.end method

.method public abstract getSessionByCallType(I)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/volte2/ImsCallSession;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getSessionByCallType(II)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/volte2/ImsCallSession;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getSessionByMdecType(I)Lcom/sec/internal/ims/volte2/ImsCallSession;
.end method

.method public abstract getSessionByMdecTypeAndState(ILcom/sec/internal/ims/volte2/ImsCallSession$STATE;)Lcom/sec/internal/ims/volte2/ImsCallSession;
.end method

.method public abstract getSessionBySipCallId(Ljava/lang/String;)Lcom/sec/internal/ims/volte2/ImsCallSession;
.end method

.method public abstract getSessionByState(ILcom/sec/internal/ims/volte2/ImsCallSession$STATE;)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;",
            ")",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/volte2/ImsCallSession;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getSessionByState(Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;",
            ")",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/volte2/ImsCallSession;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getSessionCount()I
.end method

.method public abstract getSessionCount(I)I
.end method

.method public abstract getSessionCountByMdecType(II)I
.end method

.method public abstract getSessionList()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/volte2/ImsCallSession;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getSessionList(I)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/volte2/ImsCallSession;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getSrvccVersion(I)I
.end method

.method public abstract getTtyMode()I
.end method

.method public abstract getTtyMode(I)I
.end method

.method public abstract hasActiveCall(I)Z
.end method

.method public abstract hasRingingCall()Z
.end method

.method public abstract hasRingingCall(I)Z
.end method

.method public abstract isCallBarredBySSAC(II)Z
.end method

.method public abstract isCallBarringByNetwork(I)Z
.end method

.method public abstract isCallServiceAvailable(ILjava/lang/String;)Z
.end method

.method public abstract isCsfbErrorCode(IILcom/sec/ims/util/SipError;)Z
.end method

.method public abstract isCsfbErrorCode(IILcom/sec/ims/util/SipError;I)Z
.end method

.method public abstract isEcbmMode(I)Z
.end method

.method public abstract isEmergencyRegistered(I)Z
.end method

.method public abstract isMdecChild(Lcom/sec/ims/ImsRegistration;)Z
.end method

.method public abstract isMdecRegExist(I)Z
.end method

.method public abstract isProhibited(I)Z
.end method

.method public abstract isRegisteredOverLte(I)Z
.end method

.method public abstract isRoaming(I)Z
.end method

.method public abstract isRttCall(I)Z
.end method

.method public abstract notifyMediaEvent(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;)V
.end method

.method public abstract onCallEnded(III)V
.end method

.method public abstract onCallModifyRequested(I)V
.end method

.method public abstract onConferenceParticipantAdded(ILjava/lang/String;)V
.end method

.method public abstract onConferenceParticipantRemoved(ILjava/lang/String;)V
.end method

.method public abstract onEpdnSetupFail(I)V
.end method

.method public abstract onSendRttSessionModifyRequest(IZ)V
.end method

.method public abstract onSendRttSessionModifyResponse(IZZ)V
.end method

.method public abstract pushCallInternal()V
.end method

.method public abstract releaseSessionByState(ILcom/sec/internal/ims/volte2/ImsCallSession$STATE;)V
.end method

.method public abstract sendMobileCareEvent(IIILjava/lang/String;)V
.end method

.method public abstract sendPublishDialogInternal(I)V
.end method

.method public abstract sendQualityStatisticsEvent()V
.end method

.method public abstract setCallEstablishTimeExtra(J)V
.end method

.method public abstract setRttMode(II)V
.end method

.method public abstract setTtyMode(II)V
.end method

.method public abstract setUiTTYMode(IILandroid/os/Message;)V
.end method

.method public abstract transfer(ILjava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract triggerPsRedial(III)Z
.end method

.method public abstract updateEccUrn(ILjava/lang/String;)Ljava/lang/String;
.end method
