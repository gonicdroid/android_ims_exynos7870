.class public interface abstract Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
.super Ljava/lang/Object;
.source "IMnoStrategy.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;,
        Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;,
        Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;,
        Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;
    }
.end annotation


# virtual methods
.method public abstract boolSetting(Ljava/lang/String;)Z
.end method

.method public abstract calSubscribeDelayTime(Lcom/sec/internal/ims/presence/PresenceModule$Subscription;)J
.end method

.method public abstract calThrottledPublishRetryDelayTime(JJ)J
.end method

.method public abstract canSkipEmptyFtHttpPOST(Ljava/lang/String;)Z
.end method

.method public abstract changeServiceDescription()V
.end method

.method public abstract checkCapDiscoveryOption()Z
.end method

.method public abstract checkCapability(Ljava/util/Set;J)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;J)",
            "Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;"
        }
    .end annotation
.end method

.method public abstract checkCapability(Ljava/util/Set;JLcom/sec/internal/ims/im/ChatData$ChatType;Z)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;J",
            "Lcom/sec/internal/ims/im/ChatData$ChatType;",
            "Z)",
            "Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;"
        }
    .end annotation
.end method

.method public abstract checkChatbotMessagingTech(Lcom/sec/internal/ims/im/ImConfig;ZLjava/util/Set;)Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/im/ImConfig;",
            "Z",
            "Ljava/util/Set<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;)",
            "Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;"
        }
    .end annotation
.end method

.method public abstract checkImsiBasedRegi(Lcom/sec/ims/ImsRegistration;)Z
.end method

.method public abstract checkMasterSwitchOff(Landroid/content/Context;I)Z
.end method

.method public abstract checkNeedParsing(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public abstract checkSlmFileType(Ljava/lang/String;)Z
.end method

.method public abstract convertToImDirection(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImDirection;
.end method

.method public abstract dropUnsupportedCharacter(Ljava/lang/String;)Z
.end method

.method public abstract forceRefreshCapability(Ljava/util/Set;ZLcom/sec/internal/ims/im/ImError;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;Z",
            "Lcom/sec/internal/ims/im/ImError;",
            ")V"
        }
    .end annotation
.end method

.method public abstract getErrorReasonForStrategyResponse(Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;)Ljava/lang/String;
.end method

.method public abstract getFileNameLengthLimitInServer()I
.end method

.method public abstract getFtHttpCsUri(Lcom/sec/internal/ims/im/ImConfig;Ljava/util/Set;ZZ)Landroid/net/Uri;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/im/ImConfig;",
            "Ljava/util/Set<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;ZZ)",
            "Landroid/net/Uri;"
        }
    .end annotation
.end method

.method public abstract getFtHttpRetryInterval(II)I
.end method

.method public abstract getFtHttpSessionRetryTimer(ILcom/sec/internal/ims/im/ImError;)I
.end method

.method public abstract getFtHttpUserAgent(Lcom/sec/internal/ims/im/ImConfig;Lcom/sec/ims/util/ImsUri;)Ljava/lang/String;
.end method

.method public abstract getFtMsrpRetryStrategy(ILcom/sec/internal/ims/im/ImError;ILcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;
.end method

.method public abstract getMsgRoutingType(Lcom/sec/ims/util/ImsUri;Lcom/sec/ims/util/ImsUri;Lcom/sec/ims/util/ImsUri;Lcom/sec/ims/util/ImsUri;Z)Lcom/sec/internal/ims/im/MessageBase$RoutingType;
.end method

.method public abstract getNetworkPreferredUri(Lcom/sec/internal/ims/util/UriGenerator;Ljava/util/Set;)Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/util/UriGenerator;",
            "Ljava/util/Set<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;)",
            "Ljava/util/Set<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getNextFileTransferAutoResumeTimer(Lcom/sec/internal/ims/im/ImDirection;I)I
.end method

.method public abstract getNsdsServiceStatus()V
.end method

.method public abstract getPolicyType()Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;
.end method

.method public abstract getRetryStrategy(ILcom/sec/internal/ims/im/ImError;ILcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/im/ChatData$ChatType;)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;
.end method

.method public abstract getServiceInstanceToken(Lcom/sec/ims/util/ImsUri;)Ljava/lang/String;
.end method

.method public abstract getSessionStopReason(Z)Lcom/sec/internal/ims/im/ImSessionStopReason;
.end method

.method public abstract getThrottledDelay(J)J
.end method

.method public abstract getUploadedFileFallbackSLMTech()Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
.end method

.method public abstract getftResumableOption(Lcom/sec/internal/ims/im/CancelReason;ZLcom/sec/internal/ims/im/ImDirection;I)Lcom/sec/internal/ims/im/FtResumableOption;
.end method

.method public abstract handleAttachFileFailure(Lcom/sec/internal/ims/im/ImSession$ClosedReason;)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
.end method

.method public abstract handleFtFailure(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/ChatData$ChatType;)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
.end method

.method public abstract handleFtHttpRequestFailure(Lcom/sec/internal/ims/im/CancelReason;Lcom/sec/internal/ims/im/ImDirection;Z)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
.end method

.method public abstract handleFtMsrpInterruption(Lcom/sec/internal/ims/im/ImError;)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
.end method

.method public abstract handleImFailure(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/ChatData$ChatType;)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
.end method

.method public abstract handlePresenceFailure(Lcom/sec/internal/ims/presence/PresenceFailureReason;Z)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;
.end method

.method public abstract handleSendingFtMsrpMessageFailure(Lcom/sec/internal/ims/im/ImError;IILcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/im/ChatData$ChatType;Z)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
.end method

.method public abstract handleSendingMessageFailure(Lcom/sec/internal/ims/im/ImError;IILcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/im/ChatData$ChatType;ZZ)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
.end method

.method public abstract handleSendingMessageFailure(Lcom/sec/internal/ims/im/ImError;IILcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/im/ChatData$ChatType;ZZZ)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
.end method

.method public abstract handleSessionFailure(Lcom/sec/internal/ims/im/ImError;)Lcom/sec/internal/ims/im/ImSession$ClosedReason;
.end method

.method public abstract handleSlmFailure(Lcom/sec/internal/ims/im/ImError;)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
.end method

.method public abstract intSetting(Ljava/lang/String;)I
.end method

.method public abstract isBMode(Z)Z
.end method

.method public abstract isCapabilityValidUri(Lcom/sec/ims/util/ImsUri;)Z
.end method

.method public abstract isCloseSessionNeeded(Lcom/sec/internal/ims/im/ImError;)Z
.end method

.method public abstract isCustomizedFeature(J)Z
.end method

.method public abstract isDeleteSessionSupported(Lcom/sec/internal/ims/im/ChatData$ChatType;I)Z
.end method

.method public abstract isDisplayBotError()Z
.end method

.method public abstract isDisplayWarnText()Z
.end method

.method public abstract isFTHTTPAutoResumeAndCancelPerConnectionChange()Z
.end method

.method public abstract isFTViaHttp(Lcom/sec/internal/ims/im/ImConfig;Ljava/util/Set;Lcom/sec/internal/ims/im/ChatData$ChatType;)Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/im/ImConfig;",
            "Ljava/util/Set<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;",
            "Lcom/sec/internal/ims/im/ChatData$ChatType;",
            ")Z"
        }
    .end annotation
.end method

.method public abstract isFirstMsgInvite(Z)Z
.end method

.method public abstract isFtHttpOnlySupported(Z)Z
.end method

.method public abstract isHTTPUsedForEmptyFtHttpPOST()Z
.end method

.method public abstract isLocalConfigUsed()Z
.end method

.method public abstract isNeedToReportToRegiGvn(Lcom/sec/internal/ims/im/ImError;I)Z
.end method

.method public abstract isPreferredLineSupported()Z
.end method

.method public abstract isPresenceReadyToRequest(ZZ)Z
.end method

.method public abstract isResendFTResume(Z)Z
.end method

.method public abstract isRevocationAvailableMessage(Lcom/sec/internal/ims/im/MessageBase;)Z
.end method

.method public abstract isSubjectChanged(Lcom/sec/internal/ims/im/ImSubjectData;Lcom/sec/internal/ims/im/ImSubjectData;)Z
.end method

.method public abstract isSubscribeThrottled(Lcom/sec/internal/ims/presence/PresenceModule$Subscription;JZZ)Z
.end method

.method public abstract isSupportRevokeMessageFor486Response()Z
.end method

.method public abstract isTdelay(J)J
.end method

.method public abstract isWarnSizeFile(Landroid/net/Network;JJ)Z
.end method

.method public abstract needCapabilitiesUpdate(Lcom/sec/internal/ims/options/CapExResult;Lcom/sec/ims/options/Capabilities;JJ)Z
.end method

.method public abstract needPoll(Lcom/sec/ims/options/Capabilities;J)Z
.end method

.method public abstract needRefresh(Lcom/sec/ims/options/Capabilities;Lcom/sec/ims/options/CapabilityRefreshType;JJ)Z
.end method

.method public abstract needRefresh(Lcom/sec/ims/options/Capabilities;Lcom/sec/ims/options/CapabilityRefreshType;JJJJ)Z
.end method

.method public abstract needStopAutoRejoin(Lcom/sec/internal/ims/im/ImError;)Z
.end method

.method public abstract needToCapabilityCheckForImdn(Z)Z
.end method

.method public abstract needUnpublish(I)Z
.end method

.method public abstract needUnpublish(Lcom/sec/ims/ImsRegistration;Lcom/sec/ims/ImsRegistration;)Z
.end method

.method public abstract setPolicyType(Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;)V
.end method

.method public abstract shouldRestartSession(Lcom/sec/internal/ims/im/ImError;)Z
.end method

.method public abstract startServiceBasedOnOmaDmNodes(I)V
.end method

.method public abstract stringSetting(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public abstract updateAvailableFeatures(Lcom/sec/ims/options/Capabilities;JLcom/sec/internal/ims/options/CapExResult;)J
.end method

.method public abstract updateCapDiscoveryOption()V
.end method

.method public abstract updateFeatures(Lcom/sec/ims/options/Capabilities;JLcom/sec/internal/ims/options/CapExResult;)J
.end method

.method public abstract updateLocalConfigUsedState(Z)V
.end method

.method public abstract updateOmaDmNodes(I)V
.end method
