.class public interface abstract Lcom/sec/internal/ims/im/ImSessionListener;
.super Ljava/lang/Object;
.source "ImSessionListener.java"


# virtual methods
.method public abstract addToRevokingMessages(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract onAddParticipantsFailed(Ljava/lang/String;Ljava/util/List;Lcom/sec/internal/ims/im/ImErrorReason;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;",
            "Lcom/sec/internal/ims/im/ImErrorReason;",
            ")V"
        }
    .end annotation
.end method

.method public abstract onAddParticipantsSucceeded(Ljava/lang/String;Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract onBlockedMessageReceived(Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;)V
.end method

.method public abstract onChangeGroupAliasFailed(Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/im/ImErrorReason;)V
.end method

.method public abstract onChangeGroupAliasSucceeded(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract onChangeGroupChatIconFailed(Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/im/ImErrorReason;)V
.end method

.method public abstract onChangeGroupChatIconSuccess(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract onChangeGroupChatLeaderFailed(Ljava/lang/String;Ljava/util/List;Lcom/sec/internal/ims/im/ImErrorReason;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;",
            "Lcom/sec/internal/ims/im/ImErrorReason;",
            ")V"
        }
    .end annotation
.end method

.method public abstract onChangeGroupChatLeaderSucceeded(Ljava/lang/String;Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract onChangeGroupChatSubjectFailed(Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/im/ImErrorReason;)V
.end method

.method public abstract onChangeGroupChatSubjectSucceeded(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract onChatClosed(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/ImSession$ClosedReason;)V
.end method

.method public abstract onChatDeparted(Lcom/sec/internal/ims/im/ImSession;)V
.end method

.method public abstract onChatEstablished(Lcom/sec/internal/ims/im/ImSession;)V
.end method

.method public abstract onChatStatusUpdate(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/ImSession$SessionState;)V
.end method

.method public abstract onChatSubjectUpdated(Ljava/lang/String;Lcom/sec/internal/ims/im/ImSubjectData;)V
.end method

.method public abstract onComposingReceived(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;ZI)V
.end method

.method public abstract onGroupChatIconUpdated(Ljava/lang/String;Lcom/sec/internal/ims/im/ImIconData;)V
.end method

.method public abstract onGroupChatLeaderChanged(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
.end method

.method public abstract onGroupChatLeaderInformed(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
.end method

.method public abstract onImErrorReport(Lcom/sec/internal/ims/im/ImError;)V
.end method

.method public abstract onIncomingMessageProcessed(Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;Lcom/sec/internal/ims/im/ImSession;)V
.end method

.method public abstract onIncomingSessionProcessed(Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;Lcom/sec/internal/ims/im/ImSession;Z)V
.end method

.method public abstract onMessageRevocationDone(Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;Ljava/util/Collection;Lcom/sec/internal/ims/im/ImSession;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;",
            "Ljava/util/Collection<",
            "Lcom/sec/internal/ims/im/MessageBase;",
            ">;",
            "Lcom/sec/internal/ims/im/ImSession;",
            ")V"
        }
    .end annotation
.end method

.method public abstract onMessageRevokeTimerExpired(Ljava/lang/String;Ljava/util/Collection;Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation
.end method

.method public abstract onNotifyParticipantsAdded(Lcom/sec/internal/ims/im/ImSession;Ljava/util/Map;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/im/ImSession;",
            "Ljava/util/Map<",
            "Lcom/sec/internal/ims/im/ImParticipant;",
            "Ljava/util/Date;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract onNotifyParticipantsJoined(Lcom/sec/internal/ims/im/ImSession;Ljava/util/Map;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/im/ImSession;",
            "Ljava/util/Map<",
            "Lcom/sec/internal/ims/im/ImParticipant;",
            "Ljava/util/Date;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract onNotifyParticipantsKickedOut(Lcom/sec/internal/ims/im/ImSession;Ljava/util/Map;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/im/ImSession;",
            "Ljava/util/Map<",
            "Lcom/sec/internal/ims/im/ImParticipant;",
            "Ljava/util/Date;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract onNotifyParticipantsLeft(Lcom/sec/internal/ims/im/ImSession;Ljava/util/Map;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/im/ImSession;",
            "Ljava/util/Map<",
            "Lcom/sec/internal/ims/im/ImParticipant;",
            "Ljava/util/Date;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract onParticipantAliasUpdated(Ljava/lang/String;Lcom/sec/internal/ims/im/ImParticipant;)V
.end method

.method public abstract onParticipantsDeleted(Lcom/sec/internal/ims/im/ImSession;Ljava/util/Collection;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/im/ImSession;",
            "Ljava/util/Collection<",
            "Lcom/sec/internal/ims/im/ImParticipant;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract onParticipantsInserted(Lcom/sec/internal/ims/im/ImSession;Ljava/util/Collection;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/im/ImSession;",
            "Ljava/util/Collection<",
            "Lcom/sec/internal/ims/im/ImParticipant;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract onParticipantsUpdated(Lcom/sec/internal/ims/im/ImSession;Ljava/util/Collection;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/im/ImSession;",
            "Ljava/util/Collection<",
            "Lcom/sec/internal/ims/im/ImParticipant;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract onProcessingFileTransferChanged(Lcom/sec/internal/ims/im/ImSession;)V
.end method

.method public abstract onRemoveParticipantsFailed(Ljava/lang/String;Ljava/util/List;Lcom/sec/internal/ims/im/ImErrorReason;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;",
            "Lcom/sec/internal/ims/im/ImErrorReason;",
            ")V"
        }
    .end annotation
.end method

.method public abstract onRemoveParticipantsSucceeded(Ljava/lang/String;Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract onRequestSendMessage(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/MessageBase;)V
.end method

.method public abstract removeFromRevokingMessages(Ljava/util/Collection;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract setLegacyLatching(Lcom/sec/ims/util/ImsUri;ZLjava/lang/String;)V
.end method
