.class public Lcom/sec/internal/ims/volte2/util/ImsMediaController;
.super Lcom/sec/ims/volte2/IImsMediaCallProvider$Stub;
.source "ImsMediaController.java"

# interfaces
.implements Lcom/sec/internal/ims/volte2/util/IImsMediaController;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;
    }
.end annotation


# static fields
.field public static final CAMERA_ID_DEFAULT:I = 0x2

.field public static final CAMERA_ID_FRONT:I = 0x1

.field public static final CAMERA_ID_REAR:I = 0x0

.field private static final EVENT_IMS_MEDIA_EVENT:I = 0x1

.field private static final EVENT_RETRY_CREATE_RELAY_CHANNEL:I = 0x2

.field private static final LOG_TAG:Ljava/lang/String;

.field private static volatile mInstance:Lcom/sec/internal/ims/volte2/util/ImsMediaController;


# instance fields
.field private mCallSessions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/volte2/ImsCallSession;",
            ">;"
        }
    .end annotation
.end field

.field private final mCallbacks:Landroid/os/RemoteCallbackList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/RemoteCallbackList<",
            "Lcom/sec/ims/volte2/IVideoServiceEventListener;",
            ">;"
        }
    .end annotation
.end field

.field private mCaptureNearEnd:Z

.field private mCapturePath:Ljava/lang/String;

.field private mDefaultCameraId:I

.field private mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

.field private mExtStream:I

.field private mIntStream:I

.field private mIsUsingCamera:Z

.field private mMediaEventHandler:Landroid/os/Handler;

.field private mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

.field private mPendingCameraId:I

.field private mPendingCameraRequestor:I

.field private mPendingRelayChannelCreation:Z

.field private mRelayDirection:I

.field private mRelayStreamMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 58
    const-class v0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    .line 84
    const/4 v0, 0x0

    sput-object v0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mInstance:Lcom/sec/internal/ims/volte2/util/ImsMediaController;

    return-void
.end method

.method private constructor <init>(Landroid/os/Looper;)V
    .locals 5
    .param p1, "looper"    # Landroid/os/Looper;

    .line 128
    invoke-direct {p0}, Lcom/sec/ims/volte2/IImsMediaCallProvider$Stub;-><init>()V

    .line 63
    new-instance v0, Landroid/os/RemoteCallbackList;

    invoke-direct {v0}, Landroid/os/RemoteCallbackList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallbacks:Landroid/os/RemoteCallbackList;

    .line 65
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallSessions:Ljava/util/List;

    .line 66
    iput-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    .line 67
    iput-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaEventHandler:Landroid/os/Handler;

    .line 69
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mRelayStreamMap:Ljava/util/HashMap;

    .line 70
    const/4 v1, -0x1

    iput v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mExtStream:I

    .line 71
    iput v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mIntStream:I

    .line 72
    const/4 v2, 0x0

    iput v2, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mRelayDirection:I

    .line 73
    iput-boolean v2, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mPendingRelayChannelCreation:Z

    .line 75
    iput v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mDefaultCameraId:I

    .line 77
    iput v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mPendingCameraRequestor:I

    .line 78
    iput v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mPendingCameraId:I

    .line 86
    new-instance v1, Lcom/sec/internal/ims/util/SimpleEventLog;

    sget-object v3, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    const/16 v4, 0x12c

    invoke-direct {v1, v3, v4}, Lcom/sec/internal/ims/util/SimpleEventLog;-><init>(Ljava/lang/String;I)V

    iput-object v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    .line 87
    iput-boolean v2, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mIsUsingCamera:Z

    .line 88
    iput-boolean v2, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCaptureNearEnd:Z

    .line 89
    iput-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCapturePath:Ljava/lang/String;

    .line 129
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallSessions:Ljava/util/List;

    .line 131
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getInstance()Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getMediaHandler()Lcom/sec/internal/ims/imsservice/handler/MediaHandler;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    .line 133
    new-instance v0, Lcom/sec/internal/ims/volte2/util/ImsMediaController$1;

    invoke-direct {v0, p0, p1}, Lcom/sec/internal/ims/volte2/util/ImsMediaController$1;-><init>(Lcom/sec/internal/ims/volte2/util/ImsMediaController;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaEventHandler:Landroid/os/Handler;

    .line 175
    return-void
.end method

.method static synthetic access$000(Lcom/sec/internal/ims/volte2/util/ImsMediaController;Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/util/ImsMediaController;
    .param p1, "x1"    # Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;

    .line 57
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->onImsMediaEvent(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;)V

    return-void
.end method

.method static synthetic access$100()Ljava/lang/String;
    .locals 1

    .line 57
    sget-object v0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/volte2/util/ImsMediaController;)Ljava/util/HashMap;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/util/ImsMediaController;

    .line 57
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mRelayStreamMap:Ljava/util/HashMap;

    return-object v0
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/volte2/util/ImsMediaController;I)Lcom/sec/internal/ims/volte2/ImsCallSession;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/util/ImsMediaController;
    .param p1, "x1"    # I

    .line 57
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->getSession(I)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/volte2/util/ImsMediaController;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/util/ImsMediaController;

    .line 57
    iget-boolean v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mPendingRelayChannelCreation:Z

    return v0
.end method

.method static synthetic access$500(Lcom/sec/internal/ims/volte2/util/ImsMediaController;)Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/util/ImsMediaController;

    .line 57
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    return-object v0
.end method

.method static synthetic access$600(Lcom/sec/internal/ims/volte2/util/ImsMediaController;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/util/ImsMediaController;

    .line 57
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->resetCreateRelayChannelParams()V

    return-void
.end method

.method private getActiveCall()Lcom/sec/internal/ims/volte2/ImsCallSession;
    .locals 4

    .line 656
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallSessions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 657
    .local v1, "s":Lcom/sec/internal/ims/volte2/ImsCallSession;
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v2

    sget-object v3, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->InCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-ne v2, v3, :cond_0

    .line 658
    return-object v1

    .line 660
    .end local v1    # "s":Lcom/sec/internal/ims/volte2/ImsCallSession;
    :cond_0
    goto :goto_0

    .line 662
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method private getActiveExcept(I)Lcom/sec/internal/ims/volte2/ImsCallSession;
    .locals 4
    .param p1, "session"    # I

    .line 630
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallSessions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 631
    .local v1, "s":Lcom/sec/internal/ims/volte2/ImsCallSession;
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v2

    if-eq v2, p1, :cond_0

    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v2

    sget-object v3, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->IncomingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-eq v2, v3, :cond_1

    .line 632
    goto :goto_0

    .line 635
    :cond_1
    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallProfile()Lcom/sec/ims/volte2/data/CallProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v2

    .line 636
    .local v2, "callType":I
    invoke-static {v2}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isVideoCall(I)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 637
    return-object v1

    .line 639
    .end local v1    # "s":Lcom/sec/internal/ims/volte2/ImsCallSession;
    .end local v2    # "callType":I
    :cond_2
    goto :goto_0

    .line 641
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallSessions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_4
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 642
    .restart local v1    # "s":Lcom/sec/internal/ims/volte2/ImsCallSession;
    if-eqz v1, :cond_4

    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v2

    if-eq v2, p1, :cond_4

    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v2

    sget-object v3, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->InCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-eq v2, v3, :cond_5

    .line 643
    goto :goto_1

    .line 646
    :cond_5
    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallProfile()Lcom/sec/ims/volte2/data/CallProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v2

    .line 647
    .restart local v2    # "callType":I
    invoke-static {v2}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isCameraUsingCall(I)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 648
    return-object v1

    .line 650
    .end local v1    # "s":Lcom/sec/internal/ims/volte2/ImsCallSession;
    .end local v2    # "callType":I
    :cond_6
    goto :goto_1

    .line 652
    :cond_7
    const/4 v0, 0x0

    return-object v0
.end method

.method private getCameraUsingSession()Lcom/sec/internal/ims/volte2/ImsCallSession;
    .locals 3

    .line 620
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallSessions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 621
    .local v1, "s":Lcom/sec/internal/ims/volte2/ImsCallSession;
    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getUsingCamera()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 622
    return-object v1

    .line 624
    .end local v1    # "s":Lcom/sec/internal/ims/volte2/ImsCallSession;
    :cond_0
    goto :goto_0

    .line 626
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method private getFrameSize()Ljava/lang/String;
    .locals 3

    .line 611
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->getActiveCall()Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v0

    .line 612
    .local v0, "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    const-string v1, "VGA"

    .line 613
    .local v1, "frameSize":Ljava/lang/String;
    if-eqz v0, :cond_0

    .line 614
    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallProfile()Lcom/sec/ims/volte2/data/CallProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getMediaProfile()Lcom/sec/ims/volte2/data/MediaProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/MediaProfile;->getVideoSize()Ljava/lang/String;

    move-result-object v1

    .line 616
    :cond_0
    return-object v1
.end method

.method public static getInstance(Landroid/os/Looper;)Lcom/sec/internal/ims/volte2/util/ImsMediaController;
    .locals 2
    .param p0, "looper"    # Landroid/os/Looper;

    .line 92
    sget-object v0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mInstance:Lcom/sec/internal/ims/volte2/util/ImsMediaController;

    if-nez v0, :cond_1

    .line 93
    const-class v0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;

    monitor-enter v0

    .line 94
    :try_start_0
    sget-object v1, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mInstance:Lcom/sec/internal/ims/volte2/util/ImsMediaController;

    if-nez v1, :cond_0

    .line 95
    new-instance v1, Lcom/sec/internal/ims/volte2/util/ImsMediaController;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;-><init>(Landroid/os/Looper;)V

    sput-object v1, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mInstance:Lcom/sec/internal/ims/volte2/util/ImsMediaController;

    .line 96
    sget-object v1, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mInstance:Lcom/sec/internal/ims/volte2/util/ImsMediaController;

    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->init()V

    .line 98
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 100
    :cond_1
    :goto_0
    sget-object v0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mInstance:Lcom/sec/internal/ims/volte2/util/ImsMediaController;

    return-object v0
.end method

.method private getSession(I)Lcom/sec/internal/ims/volte2/ImsCallSession;
    .locals 4
    .param p1, "sessionId"    # I

    .line 1119
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallSessions:Ljava/util/List;

    monitor-enter v0

    .line 1120
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallSessions:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 1121
    .local v2, "s":Lcom/sec/internal/ims/volte2/ImsCallSession;
    if-eqz v2, :cond_0

    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v3

    if-ne v3, p1, :cond_0

    .line 1122
    monitor-exit v0

    return-object v2

    .line 1124
    .end local v2    # "s":Lcom/sec/internal/ims/volte2/ImsCallSession;
    :cond_0
    goto :goto_0

    .line 1126
    :cond_1
    const/4 v1, 0x0

    monitor-exit v0

    return-object v1

    .line 1127
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private handleRelayChannel()V
    .locals 14

    .line 991
    sget-object v0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleRelayChannel"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 992
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mRelayStreamMap:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 993
    .local v0, "keys":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/Integer;>;"
    const/4 v1, -0x1

    .line 994
    .local v1, "extStream":I
    const/4 v2, -0x1

    .line 995
    .local v2, "intStream":I
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    const/4 v5, -0x1

    if-eqz v3, :cond_5

    .line 996
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 997
    .local v3, "key":I
    iget-object v6, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mRelayStreamMap:Ljava/util/HashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;

    .line 998
    .local v6, "rs":Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;
    invoke-virtual {v6}, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->getSessionId()I

    move-result v7

    invoke-direct {p0, v7}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->getSession(I)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v7

    .line 999
    .local v7, "relaySession":Lcom/sec/internal/ims/volte2/ImsCallSession;
    sget-object v8, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Streamid : "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->getStreamId()I

    move-result v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " SessionId : "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->getSessionId()I

    move-result v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1001
    if-nez v7, :cond_0

    .line 1002
    sget-object v4, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    const-string v5, "Session is null"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1003
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mRelayStreamMap:Ljava/util/HashMap;

    invoke-virtual {v6}, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->getStreamId()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1004
    goto :goto_0

    .line 1007
    :cond_0
    invoke-virtual {v7}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getMdecType()I

    move-result v8

    if-nez v8, :cond_2

    .line 1008
    invoke-virtual {v7}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallProfile()Lcom/sec/ims/volte2/data/CallProfile;

    move-result-object v8

    invoke-virtual {v8}, Lcom/sec/ims/volte2/data/CallProfile;->getMdecBoundSessionId()I

    move-result v8

    if-le v8, v5, :cond_2

    .line 1009
    invoke-virtual {v6}, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->getRelayChannelId()I

    move-result v8

    if-ne v8, v5, :cond_2

    .line 1010
    if-le v1, v5, :cond_1

    .line 1011
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mRelayStreamMap:Ljava/util/HashMap;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1013
    :cond_1
    invoke-virtual {v6}, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->getStreamId()I

    move-result v1

    goto :goto_1

    .line 1014
    :cond_2
    invoke-virtual {v7}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getMdecType()I

    move-result v8

    if-ne v8, v4, :cond_4

    .line 1015
    invoke-virtual {v7}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallProfile()Lcom/sec/ims/volte2/data/CallProfile;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/ims/volte2/data/CallProfile;->getMdecBoundSessionId()I

    move-result v4

    if-le v4, v5, :cond_4

    .line 1016
    invoke-virtual {v6}, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->getRelayChannelId()I

    move-result v4

    if-ne v4, v5, :cond_4

    .line 1017
    if-le v2, v5, :cond_3

    .line 1018
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mRelayStreamMap:Ljava/util/HashMap;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1020
    :cond_3
    invoke-virtual {v6}, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->getStreamId()I

    move-result v2

    .line 1022
    .end local v3    # "key":I
    .end local v6    # "rs":Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;
    .end local v7    # "relaySession":Lcom/sec/internal/ims/volte2/ImsCallSession;
    :cond_4
    :goto_1
    goto/16 :goto_0

    .line 1024
    :cond_5
    if-eq v1, v5, :cond_c

    if-eq v2, v5, :cond_c

    .line 1025
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mRelayStreamMap:Ljava/util/HashMap;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;

    .line 1026
    .local v3, "extRS":Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;
    iget-object v6, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mRelayStreamMap:Ljava/util/HashMap;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;

    .line 1027
    .local v6, "intRS":Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;
    if-eqz v3, :cond_c

    if-eqz v6, :cond_c

    .line 1028
    invoke-virtual {v3}, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->getRelayChannelId()I

    move-result v7

    if-ne v7, v5, :cond_c

    invoke-virtual {v6}, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->getRelayChannelId()I

    move-result v7

    if-ne v7, v5, :cond_c

    .line 1029
    invoke-virtual {v3}, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->getSessionId()I

    move-result v7

    invoke-direct {p0, v7}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->getSession(I)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v7

    .line 1030
    .local v7, "extSession":Lcom/sec/internal/ims/volte2/ImsCallSession;
    invoke-virtual {v6}, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->getSessionId()I

    move-result v8

    invoke-direct {p0, v8}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->getSession(I)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v8

    .line 1031
    .local v8, "intSession":Lcom/sec/internal/ims/volte2/ImsCallSession;
    if-eqz v7, :cond_b

    if-nez v8, :cond_6

    goto/16 :goto_4

    .line 1036
    :cond_6
    invoke-virtual {v7}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallProfile()Lcom/sec/ims/volte2/data/CallProfile;

    move-result-object v9

    invoke-virtual {v9}, Lcom/sec/ims/volte2/data/CallProfile;->getMdecBoundSessionId()I

    move-result v9

    invoke-virtual {v6}, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->getSessionId()I

    move-result v10

    if-eq v9, v10, :cond_7

    .line 1037
    invoke-virtual {v8}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallProfile()Lcom/sec/ims/volte2/data/CallProfile;

    move-result-object v9

    invoke-virtual {v9}, Lcom/sec/ims/volte2/data/CallProfile;->getMdecBoundSessionId()I

    move-result v9

    invoke-virtual {v3}, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->getSessionId()I

    move-result v10

    if-ne v9, v10, :cond_c

    .line 1038
    :cond_7
    invoke-virtual {v3, v2}, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->setBoundStreamId(I)V

    .line 1039
    invoke-virtual {v6, v1}, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->setBoundStreamId(I)V

    .line 1040
    iget-object v9, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    invoke-interface {v9, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->sreCreateRelayChannel(II)I

    move-result v9

    .line 1041
    .local v9, "relayChannel":I
    invoke-virtual {v7}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v10

    sget-object v11, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->HeldCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-eq v10, v11, :cond_9

    invoke-virtual {v8}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v10

    sget-object v11, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->HeldCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-ne v10, v11, :cond_8

    goto :goto_2

    :cond_8
    const/4 v10, 0x0

    goto :goto_3

    :cond_9
    :goto_2
    move v10, v4

    .line 1042
    .local v10, "relayDirection":I
    :goto_3
    sget-object v11, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Start Relay Channel "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v13, " with direction "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1043
    if-le v9, v5, :cond_a

    .line 1044
    const v4, 0x70000004

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, ","

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 1045
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    invoke-interface {v4, v9, v10}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->sreStartRelayChannel(II)I

    .line 1046
    invoke-virtual {v3, v9}, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->setRelayChannelId(I)V

    .line 1047
    invoke-virtual {v6, v9}, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->setRelayChannelId(I)V

    .line 1048
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->resetCreateRelayChannelParams()V

    goto :goto_5

    .line 1050
    :cond_a
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaEventHandler:Landroid/os/Handler;

    const/4 v11, 0x2

    invoke-virtual {v5, v11, v1, v2}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v11

    const-wide/16 v12, 0xc8

    invoke-virtual {v5, v11, v12, v13}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 1051
    iput-boolean v4, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mPendingRelayChannelCreation:Z

    .line 1052
    iput v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mExtStream:I

    .line 1053
    iput v2, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mIntStream:I

    .line 1054
    iput v10, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mRelayDirection:I

    goto :goto_5

    .line 1032
    .end local v9    # "relayChannel":I
    .end local v10    # "relayDirection":I
    :cond_b
    :goto_4
    sget-object v4, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    const-string v5, "extSession or intSession is null"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1033
    return-void

    .line 1059
    .end local v3    # "extRS":Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;
    .end local v6    # "intRS":Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;
    .end local v7    # "extSession":Lcom/sec/internal/ims/volte2/ImsCallSession;
    .end local v8    # "intSession":Lcom/sec/internal/ims/volte2/ImsCallSession;
    :cond_c
    :goto_5
    return-void
.end method

.method private declared-synchronized logCamera(ZIIZ)V
    .locals 4
    .param p1, "isStart"    # Z
    .param p2, "sessionId"    # I
    .param p3, "camera"    # I
    .param p4, "isNotification"    # Z

    monitor-enter p0

    .line 275
    :try_start_0
    iget-boolean v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mIsUsingCamera:Z

    if-eq v0, p1, :cond_2

    .line 276
    const-string v0, "null"

    .line 277
    .local v0, "state":Ljava/lang/String;
    if-ltz p2, :cond_0

    .line 278
    invoke-direct {p0, p2}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->getSession(I)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v1

    .line 279
    .local v1, "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 280
    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->name()Ljava/lang/String;

    move-result-object v2

    move-object v0, v2

    .line 284
    .end local v1    # "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    .end local p0    # "this":Lcom/sec/internal/ims/volte2/util/ImsMediaController;
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p1, :cond_1

    const-string/jumbo v3, "start"

    goto :goto_0

    :cond_1
    const-string/jumbo v3, "stop"

    :goto_0
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "Camera: sessionId="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "), camera="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " noti="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->add(Ljava/lang/String;)V

    .line 286
    iput-boolean p1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mIsUsingCamera:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 288
    .end local v0    # "state":Ljava/lang/String;
    :cond_2
    monitor-exit p0

    return-void

    .line 274
    .end local p1    # "isStart":Z
    .end local p2    # "sessionId":I
    .end local p3    # "camera":I
    .end local p4    # "isNotification":Z
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private declared-synchronized onCameraEvent(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;)V
    .locals 5
    .param p1, "event"    # Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;

    monitor-enter p0

    .line 698
    :try_start_0
    sget-object v0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onCameraEvent "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getState()Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 699
    const/4 v0, -0x1

    .line 701
    .local v0, "state":I
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getState()Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CAMERA_START_SUCCESS:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    if-ne v1, v2, :cond_0

    .line 702
    const/4 v0, 0x1

    .line 703
    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getState()Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CAMERA_STOP_SUCCESS:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    if-ne v1, v2, :cond_1

    .line 704
    const/4 v0, 0x3

    .line 705
    :cond_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getState()Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CAMERA_START_FAIL:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    if-ne v1, v2, :cond_2

    .line 706
    const/4 v0, 0x2

    .line 707
    :cond_2
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getState()Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CAMERA_SWITCH_SUCCESS:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    if-ne v1, v2, :cond_3

    .line 708
    const/4 v0, 0x5

    .line 709
    :cond_3
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getState()Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CAMERA_SWITCH_FAIL:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    if-ne v1, v2, :cond_4

    .line 710
    const/4 v0, 0x6

    .line 711
    :cond_4
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getState()Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CAMERA_DISABLED_ERROR:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    if-ne v1, v2, :cond_5

    .line 712
    const/4 v0, 0x7

    .line 714
    :cond_5
    const/4 v1, -0x1

    if-ne v0, v1, :cond_6

    .line 715
    sget-object v1, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    const-string v2, "camera state not supported"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 716
    monitor-exit p0

    return-void

    .line 719
    .end local p0    # "this":Lcom/sec/internal/ims/volte2/util/ImsMediaController;
    :cond_6
    :try_start_1
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v1

    .line 720
    .local v1, "length":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v1, :cond_7

    .line 721
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v3, v2}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v3

    check-cast v3, Lcom/sec/ims/volte2/IVideoServiceEventListener;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 723
    .local v3, "listener":Lcom/sec/ims/volte2/IVideoServiceEventListener;
    :try_start_2
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getSessionID()I

    move-result v4

    invoke-interface {v3, v4, v0}, Lcom/sec/ims/volte2/IVideoServiceEventListener;->onCameraState(II)V
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 726
    goto :goto_1

    .line 724
    :catch_0
    move-exception v4

    .line 725
    .local v4, "e":Landroid/os/RemoteException;
    :try_start_3
    invoke-virtual {v4}, Landroid/os/RemoteException;->printStackTrace()V

    .line 720
    .end local v3    # "listener":Lcom/sec/ims/volte2/IVideoServiceEventListener;
    .end local v4    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 728
    .end local v2    # "i":I
    :cond_7
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 729
    monitor-exit p0

    return-void

    .line 697
    .end local v0    # "state":I
    .end local v1    # "length":I
    .end local p1    # "event":Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private declared-synchronized onCameraFirstFrameReady(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;)V
    .locals 5
    .param p1, "event"    # Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;

    monitor-enter p0

    .line 908
    :try_start_0
    sget-object v0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onCameraFirstFrameReady"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 909
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 910
    .local v0, "length":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 911
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/volte2/IVideoServiceEventListener;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 913
    .local v2, "listener":Lcom/sec/ims/volte2/IVideoServiceEventListener;
    :try_start_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getSessionID()I

    move-result v3

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4}, Lcom/sec/ims/volte2/IVideoServiceEventListener;->onCameraState(II)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 916
    goto :goto_1

    .line 914
    .end local p0    # "this":Lcom/sec/internal/ims/volte2/util/ImsMediaController;
    :catch_0
    move-exception v3

    .line 915
    .local v3, "e":Landroid/os/RemoteException;
    :try_start_2
    invoke-virtual {v3}, Landroid/os/RemoteException;->printStackTrace()V

    .line 910
    .end local v2    # "listener":Lcom/sec/ims/volte2/IVideoServiceEventListener;
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 918
    .end local v1    # "i":I
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 919
    monitor-exit p0

    return-void

    .line 907
    .end local v0    # "length":I
    .end local p1    # "event":Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private onCaptureEvent(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;Z)V
    .locals 9
    .param p1, "event"    # Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;
    .param p2, "success"    # Z

    .line 666
    sget-object v0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onCaptureEvent: success="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 668
    const/4 v0, 0x0

    if-eqz p2, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCapturePath:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 669
    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/String;

    .line 670
    .local v2, "path":[Ljava/lang/String;
    new-array v3, v1, [Ljava/lang/String;

    .line 671
    .local v3, "mimetype":[Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getContext()Landroid/content/Context;

    move-result-object v4

    .line 672
    .local v4, "mContext":Landroid/content/Context;
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCapturePath:Ljava/lang/String;

    aput-object v5, v2, v0

    .line 673
    new-instance v5, Lcom/sec/internal/ims/volte2/util/ImsMediaController$2;

    invoke-direct {v5, p0}, Lcom/sec/internal/ims/volte2/util/ImsMediaController$2;-><init>(Lcom/sec/internal/ims/volte2/util/ImsMediaController;)V

    invoke-static {v4, v2, v3, v5}, Landroid/media/MediaScannerConnection;->scanFile(Landroid/content/Context;[Ljava/lang/String;[Ljava/lang/String;Landroid/media/MediaScannerConnection$OnScanCompletedListener;)V

    .line 681
    iget-boolean v5, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCaptureNearEnd:Z

    if-eqz v5, :cond_0

    .line 682
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getSessionID()I

    move-result v6

    iget-object v7, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCapturePath:Ljava/lang/String;

    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->getFrameSize()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v5, v6, v1, v7, v8}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->sendStillImage(IZLjava/lang/String;Ljava/lang/String;)V

    .line 685
    .end local v2    # "path":[Ljava/lang/String;
    .end local v3    # "mimetype":[Ljava/lang/String;
    .end local v4    # "mContext":Landroid/content/Context;
    :cond_0
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCapturePath:Ljava/lang/String;

    .line 686
    iput-boolean v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCaptureNearEnd:Z

    .line 695
    return-void
.end method

.method private declared-synchronized onChangePeerDimension(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;)V
    .locals 6
    .param p1, "event"    # Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;

    monitor-enter p0

    .line 922
    :try_start_0
    sget-object v0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onChangePeerDimension"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 923
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 924
    .local v0, "length":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 925
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/volte2/IVideoServiceEventListener;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 927
    .local v2, "listener":Lcom/sec/ims/volte2/IVideoServiceEventListener;
    :try_start_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getSessionID()I

    move-result v3

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getWidth()I

    move-result v4

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getHeight()I

    move-result v5

    invoke-interface {v2, v3, v4, v5}, Lcom/sec/ims/volte2/IVideoServiceEventListener;->onChangePeerDimension(III)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 930
    goto :goto_1

    .line 928
    .end local p0    # "this":Lcom/sec/internal/ims/volte2/util/ImsMediaController;
    :catch_0
    move-exception v3

    .line 929
    .local v3, "e":Landroid/os/RemoteException;
    :try_start_2
    invoke-virtual {v3}, Landroid/os/RemoteException;->printStackTrace()V

    .line 924
    .end local v2    # "listener":Lcom/sec/ims/volte2/IVideoServiceEventListener;
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 932
    .end local v1    # "i":I
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 933
    monitor-exit p0

    return-void

    .line 921
    .end local v0    # "length":I
    .end local p1    # "event":Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private declared-synchronized onEmojiEvent(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;)V
    .locals 5
    .param p1, "event"    # Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;

    monitor-enter p0

    .line 800
    :try_start_0
    sget-object v0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onEmojiEvent "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getState()Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 801
    const/4 v0, -0x1

    .line 803
    .local v0, "state":I
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getState()Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->EMOJI_START_SUCCESS:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    if-ne v1, v2, :cond_0

    .line 804
    const/4 v0, 0x0

    .line 805
    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getState()Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->EMOJI_START_FAILURE:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    if-ne v1, v2, :cond_1

    .line 806
    const/4 v0, 0x1

    .line 807
    :cond_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getState()Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->EMOJI_STOP_SUCCESS:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    if-ne v1, v2, :cond_2

    .line 808
    const/4 v0, 0x2

    .line 809
    :cond_2
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getState()Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->EMOJI_STOP_FAILURE:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    if-ne v1, v2, :cond_3

    .line 810
    const/4 v0, 0x3

    .line 811
    :cond_3
    const/4 v1, -0x1

    if-ne v0, v1, :cond_4

    .line 812
    sget-object v1, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "unknown emoji event"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 813
    monitor-exit p0

    return-void

    .line 816
    .end local p0    # "this":Lcom/sec/internal/ims/volte2/util/ImsMediaController;
    :cond_4
    :try_start_1
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v1

    .line 817
    .local v1, "length":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v1, :cond_5

    .line 818
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v3, v2}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v3

    check-cast v3, Lcom/sec/ims/volte2/IVideoServiceEventListener;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 820
    .local v3, "listener":Lcom/sec/ims/volte2/IVideoServiceEventListener;
    :try_start_2
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getSessionID()I

    move-result v4

    invoke-interface {v3, v4, v0}, Lcom/sec/ims/volte2/IVideoServiceEventListener;->onEmojiState(II)V
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 823
    goto :goto_1

    .line 821
    :catch_0
    move-exception v4

    .line 822
    .local v4, "e":Landroid/os/RemoteException;
    :try_start_3
    invoke-virtual {v4}, Landroid/os/RemoteException;->printStackTrace()V

    .line 817
    .end local v3    # "listener":Lcom/sec/ims/volte2/IVideoServiceEventListener;
    .end local v4    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 825
    .end local v2    # "i":I
    :cond_5
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 826
    monitor-exit p0

    return-void

    .line 799
    .end local v0    # "state":I
    .end local v1    # "length":I
    .end local p1    # "event":Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private onImsMediaEvent(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;)V
    .locals 10
    .param p1, "event"    # Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;

    .line 1131
    const/4 v0, 0x0

    .line 1133
    .local v0, "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->isAudioEvent()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_4

    .line 1134
    sget-object v1, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    const-string v3, "handling Audio Event"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1136
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getAudioEvent()I

    move-result v1

    const/16 v3, 0x12

    if-eq v1, v3, :cond_2

    const/16 v3, 0x3d

    if-eq v1, v3, :cond_2

    const/16 v3, 0x4e

    if-eq v1, v3, :cond_1

    const/16 v3, 0x1c

    if-eq v1, v3, :cond_2

    const/16 v3, 0x1d

    if-eq v1, v3, :cond_2

    const/16 v3, 0x1f

    if-eq v1, v3, :cond_2

    const/16 v2, 0x20

    if-eq v1, v2, :cond_0

    goto :goto_0

    .line 1148
    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getAudioRtpStats()Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$AudioRtpStats;

    move-result-object v1

    .line 1149
    .local v1, "rtpStats":Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$AudioRtpStats;
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    invoke-interface {v2, v1}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->sendRtpStatsToStack(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$AudioRtpStats;)V

    .line 1150
    goto :goto_0

    .line 1153
    .end local v1    # "rtpStats":Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$AudioRtpStats;
    :cond_1
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/volte2/VolteServiceModule;->NAME:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/volte2/VolteServiceModule;

    .line 1154
    .local v1, "vm":Lcom/sec/internal/ims/volte2/VolteServiceModule;
    if-eqz v1, :cond_3

    .line 1155
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getPhoneId()I

    move-result v2

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getRtpLossRate()Lcom/sec/internal/ims/volte2/data/RtpLossRateNoti;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->sendRtpLossRate(ILcom/sec/internal/ims/volte2/data/RtpLossRateNoti;)V

    goto :goto_0

    .line 1142
    .end local v1    # "vm":Lcom/sec/internal/ims/volte2/VolteServiceModule;
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getPhoneId()I

    move-result v3

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getChannelId()I

    move-result v4

    .line 1143
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getAudioEvent()I

    move-result v5

    .line 1142
    invoke-interface {v1, v3, v4, v5, v2}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->sendMediaEvent(IIII)V

    .line 1144
    nop

    .line 1161
    :cond_3
    :goto_0
    return-void

    .line 1162
    :cond_4
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->isTextEvent()Z

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_8

    .line 1163
    sget-object v1, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    const-string v2, "handling Text Event"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1165
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getTextEvent()I

    move-result v1

    if-eq v1, v3, :cond_6

    const/4 v2, 0x2

    if-eq v1, v2, :cond_5

    goto :goto_1

    .line 1174
    :cond_5
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getPhoneId()I

    move-result v3

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getChannelId()I

    move-result v4

    .line 1175
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getTextEvent()I

    move-result v5

    .line 1174
    invoke-interface {v1, v3, v4, v5, v2}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->sendMediaEvent(IIII)V

    goto :goto_1

    .line 1167
    :cond_6
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/volte2/VolteServiceModule;->NAME:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/volte2/VolteServiceModule;

    .line 1168
    .restart local v1    # "vm":Lcom/sec/internal/ims/volte2/VolteServiceModule;
    if-eqz v1, :cond_7

    .line 1169
    new-instance v2, Lcom/sec/internal/ims/volte2/data/TextInfo;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getSessionID()I

    move-result v3

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getRttText()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getRttTextLen()I

    move-result v5

    invoke-direct {v2, v3, v4, v5}, Lcom/sec/internal/ims/volte2/data/TextInfo;-><init>(ILjava/lang/String;I)V

    .line 1170
    .local v2, "textInfo":Lcom/sec/internal/ims/volte2/data/TextInfo;
    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->onTextReceived(Lcom/sec/internal/ims/volte2/data/TextInfo;)V

    .line 1180
    .end local v1    # "vm":Lcom/sec/internal/ims/volte2/VolteServiceModule;
    .end local v2    # "textInfo":Lcom/sec/internal/ims/volte2/data/TextInfo;
    :cond_7
    :goto_1
    return-void

    .line 1181
    :cond_8
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->isVideoEvent()Z

    move-result v1

    const/4 v4, -0x1

    if-eqz v1, :cond_c

    .line 1182
    sget-object v1, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    const-string v5, "handling Video Event"

    invoke-static {v1, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1184
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getVideoEvent()I

    move-result v1

    const/16 v5, 0x10

    if-eq v1, v5, :cond_9

    const/16 v5, 0x75

    if-eq v1, v5, :cond_a

    packed-switch v1, :pswitch_data_0

    goto :goto_2

    .line 1186
    :cond_9
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getSessionID()I

    move-result v1

    if-eqz v1, :cond_a

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getSessionID()I

    move-result v1

    if-eq v1, v3, :cond_a

    .line 1187
    goto :goto_2

    .line 1194
    :cond_a
    :pswitch_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getPhoneId()I

    move-result v5

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getSessionID()I

    move-result v6

    .line 1195
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getVideoEvent()I

    move-result v7

    .line 1194
    invoke-interface {v1, v5, v6, v7, v3}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->sendMediaEvent(IIII)V

    .line 1196
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getVideoEvent()I

    move-result v1

    const/16 v5, 0x14

    if-eq v1, v5, :cond_b

    .line 1197
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getVideoEvent()I

    move-result v1

    const/16 v5, 0x15

    if-eq v1, v5, :cond_b

    .line 1199
    return-void

    .line 1201
    :cond_b
    :goto_2
    goto/16 :goto_4

    .line 1203
    :cond_c
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->isDtmfEvent()Z

    move-result v1

    if-eqz v1, :cond_f

    .line 1204
    sget-object v1, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    const-string v2, "handling DTMF Event"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1206
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getDtmfEvent()I

    move-result v1

    if-eqz v1, :cond_d

    goto :goto_3

    .line 1208
    :cond_d
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/volte2/VolteServiceModule;->NAME:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/volte2/VolteServiceModule;

    .line 1209
    .restart local v1    # "vm":Lcom/sec/internal/ims/volte2/VolteServiceModule;
    if-eqz v1, :cond_e

    .line 1210
    new-instance v2, Lcom/sec/internal/ims/volte2/data/DtmfInfo;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getDtmfKey()I

    move-result v3

    invoke-direct {v2, v3, v4, v4, v4}, Lcom/sec/internal/ims/volte2/data/DtmfInfo;-><init>(IIII)V

    .line 1211
    .local v2, "dtmfInfo":Lcom/sec/internal/ims/volte2/data/DtmfInfo;
    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->onCmcDtmfInfo(Lcom/sec/internal/ims/volte2/data/DtmfInfo;)V

    .line 1215
    .end local v1    # "vm":Lcom/sec/internal/ims/volte2/VolteServiceModule;
    .end local v2    # "dtmfInfo":Lcom/sec/internal/ims/volte2/data/DtmfInfo;
    :cond_e
    :goto_3
    return-void

    .line 1216
    :cond_f
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->isRelayChannelEvent()Z

    move-result v1

    if-eqz v1, :cond_12

    .line 1217
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getRelayChannelEvent()I

    move-result v1

    if-ne v1, v3, :cond_11

    .line 1218
    iget-boolean v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mPendingRelayChannelCreation:Z

    if-eqz v1, :cond_10

    iget v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mExtStream:I

    if-eq v1, v4, :cond_10

    iget v2, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mIntStream:I

    if-eq v2, v4, :cond_10

    .line 1219
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mRelayStreamMap:Ljava/util/HashMap;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;

    .line 1220
    .local v1, "extRS":Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mRelayStreamMap:Ljava/util/HashMap;

    iget v3, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mIntStream:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;

    .line 1221
    .local v2, "intRS":Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;
    if-eqz v1, :cond_10

    if-eqz v2, :cond_10

    .line 1222
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    iget v4, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mExtStream:I

    iget v5, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mIntStream:I

    invoke-interface {v3, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->sreCreateRelayChannel(II)I

    move-result v3

    .line 1223
    .local v3, "relayChannel":I
    sget-object v4, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Retry Start Relay Channel : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1224
    const v4, 0x70000004

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ","

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mRelayDirection:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 1225
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    iget v5, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mRelayDirection:I

    invoke-interface {v4, v3, v5}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->sreStartRelayChannel(II)I

    .line 1226
    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->setRelayChannelId(I)V

    .line 1227
    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->setRelayChannelId(I)V

    .line 1228
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Retry StartRelayChannel "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " with direction "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mRelayDirection:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/util/SimpleEventLog;->add(Ljava/lang/String;)V

    .line 1231
    .end local v1    # "extRS":Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;
    .end local v2    # "intRS":Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;
    .end local v3    # "relayChannel":I
    :cond_10
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->resetCreateRelayChannelParams()V

    .line 1233
    :cond_11
    return-void

    .line 1236
    :cond_12
    :goto_4
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallSessions:Ljava/util/List;

    monitor-enter v1

    .line 1237
    :try_start_0
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallSessions:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_5
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_16

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 1238
    .local v6, "s":Lcom/sec/internal/ims/volte2/ImsCallSession;
    if-nez v6, :cond_13

    .line 1239
    goto :goto_5

    .line 1242
    :cond_13
    invoke-virtual {v6}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getPhoneId()I

    move-result v7

    invoke-static {v7}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v7

    .line 1243
    .local v7, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v8, Lcom/sec/internal/ims/util/Mno;->SKT:Lcom/sec/internal/ims/util/Mno;

    if-ne v7, v8, :cond_14

    .line 1244
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->isRelayStreamEvent()Z

    move-result v8

    if-nez v8, :cond_14

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->isRelayChannelEvent()Z

    move-result v8

    if-nez v8, :cond_14

    .line 1245
    sget-object v5, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Find conference call session : "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1246
    move-object v0, v6

    .line 1247
    goto :goto_6

    .line 1249
    :cond_14
    invoke-virtual {v6}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v8

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getSessionID()I

    move-result v9

    if-ne v8, v9, :cond_15

    .line 1250
    move-object v0, v6

    .line 1251
    goto :goto_6

    .line 1254
    .end local v6    # "s":Lcom/sec/internal/ims/volte2/ImsCallSession;
    .end local v7    # "mno":Lcom/sec/internal/ims/util/Mno;
    :cond_15
    goto :goto_5

    .line 1255
    :cond_16
    :goto_6
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 1257
    if-nez v0, :cond_18

    .line 1258
    sget-object v1, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onImsMediaEvent: session "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getSessionID()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " not found."

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1260
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getSessionID()I

    move-result v1

    if-eqz v1, :cond_17

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getSessionID()I

    move-result v1

    if-eq v1, v3, :cond_17

    .line 1261
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getState()Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CAMERA_START_SUCCESS:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    if-ne v1, v2, :cond_17

    .line 1262
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getSessionID()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->stopCamera(I)V

    .line 1265
    :cond_17
    return-void

    .line 1267
    :cond_18
    sget-object v1, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onImsMediaEvent: session="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1270
    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setSessionID(I)V

    .line 1271
    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getPhoneId()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setPhoneId(I)V

    .line 1273
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->isRelayStreamEvent()Z

    move-result v1

    if-eqz v1, :cond_19

    .line 1274
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->onRelayStreamEvent(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;)V

    .line 1275
    return-void

    .line 1278
    :cond_19
    sget-object v1, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onImsMediaEvent: state="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getState()Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, " phoneId="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getPhoneId()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1280
    sget-object v1, Lcom/sec/internal/ims/volte2/util/ImsMediaController$4;->$SwitchMap$com$sec$internal$ims$volte2$data$IMSMediaEvent$MEDIA_STATE:[I

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getState()Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->ordinal()I

    move-result v5

    aget v1, v1, v5

    packed-switch v1, :pswitch_data_1

    goto/16 :goto_a

    .line 1422
    :pswitch_1
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->onEmojiEvent(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;)V

    .line 1423
    goto/16 :goto_a

    .line 1415
    :pswitch_2
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->onRecordEvent(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;)V

    .line 1416
    goto/16 :goto_a

    .line 1406
    :pswitch_3
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->onVideoQuality(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;)V

    .line 1407
    goto/16 :goto_a

    .line 1398
    :pswitch_4
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->onChangePeerDimension(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;)V

    .line 1399
    goto/16 :goto_a

    .line 1394
    :pswitch_5
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->onCameraEvent(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;)V

    .line 1395
    goto/16 :goto_a

    .line 1387
    :pswitch_6
    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->onSwitchCamera()V

    .line 1388
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->onCameraEvent(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;)V

    .line 1389
    goto/16 :goto_a

    .line 1373
    :pswitch_7
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallSessions:Ljava/util/List;

    monitor-enter v1

    .line 1374
    :try_start_1
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallSessions:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_7
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1b

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 1375
    .local v4, "s":Lcom/sec/internal/ims/volte2/ImsCallSession;
    if-eqz v4, :cond_1a

    .line 1376
    invoke-virtual {v4, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->setUsingCamera(Z)V

    .line 1378
    .end local v4    # "s":Lcom/sec/internal/ims/volte2/ImsCallSession;
    :cond_1a
    goto :goto_7

    .line 1379
    :cond_1b
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1381
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->setStartCameraState(Z)V

    .line 1383
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->onCameraEvent(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;)V

    .line 1384
    goto/16 :goto_a

    .line 1379
    :catchall_0
    move-exception v2

    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v2

    .line 1337
    :pswitch_8
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallSessions:Ljava/util/List;

    monitor-enter v1

    .line 1338
    :try_start_3
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallSessions:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_8
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1d

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 1339
    .restart local v6    # "s":Lcom/sec/internal/ims/volte2/ImsCallSession;
    if-eqz v6, :cond_1c

    .line 1340
    invoke-virtual {v6, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->setUsingCamera(Z)V

    .line 1342
    .end local v6    # "s":Lcom/sec/internal/ims/volte2/ImsCallSession;
    :cond_1c
    goto :goto_8

    .line 1343
    :cond_1d
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 1344
    iget v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mPendingCameraRequestor:I

    if-lez v1, :cond_1f

    .line 1345
    sget-object v1, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "CAMERA_STOP_SUCCESS: start camera for pending session "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mPendingCameraRequestor:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1347
    iget v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mPendingCameraRequestor:I

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->getSession(I)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v1

    .line 1348
    .local v1, "pendingSession":Lcom/sec/internal/ims/volte2/ImsCallSession;
    if-eqz v1, :cond_1e

    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v5

    sget-object v6, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->ReadyToCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-eq v5, v6, :cond_1e

    .line 1349
    iget v5, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mPendingCameraRequestor:I

    iget v6, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mPendingCameraId:I

    invoke-direct {p0, v3, v5, v6, v2}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->logCamera(ZIIZ)V

    .line 1350
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getPhoneId()I

    move-result v6

    iget v7, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mPendingCameraRequestor:I

    iget v8, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mPendingCameraId:I

    invoke-interface {v5, v6, v7, v8}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->startCamera(III)V

    .line 1351
    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->setUsingCamera(Z)V

    .line 1353
    :cond_1e
    iput v4, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mPendingCameraRequestor:I

    .line 1354
    iput v4, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mPendingCameraId:I

    .line 1356
    .end local v1    # "pendingSession":Lcom/sec/internal/ims/volte2/ImsCallSession;
    :cond_1f
    invoke-direct {p0, v2, v4, v4, v3}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->logCamera(ZIIZ)V

    .line 1358
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/volte2/VolteServiceModule;->NAME:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v1

    .line 1360
    .local v1, "vmHandler":Landroid/os/Handler;
    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v2

    .line 1361
    .local v2, "sessionId":I
    if-eqz v1, :cond_20

    .line 1362
    new-instance v3, Lcom/sec/internal/ims/volte2/util/ImsMediaController$3;

    invoke-direct {v3, p0, v2}, Lcom/sec/internal/ims/volte2/util/ImsMediaController$3;-><init>(Lcom/sec/internal/ims/volte2/util/ImsMediaController;I)V

    invoke-virtual {v1, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1369
    :cond_20
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->onCameraEvent(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;)V

    .line 1370
    goto :goto_a

    .line 1343
    .end local v1    # "vmHandler":Landroid/os/Handler;
    .end local v2    # "sessionId":I
    :catchall_1
    move-exception v2

    :try_start_4
    monitor-exit v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw v2

    .line 1319
    :pswitch_9
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallSessions:Ljava/util/List;

    monitor-enter v1

    .line 1322
    :try_start_5
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallSessions:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_9
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_22

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 1323
    .restart local v6    # "s":Lcom/sec/internal/ims/volte2/ImsCallSession;
    if-eqz v6, :cond_21

    .line 1324
    invoke-virtual {v6, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->setUsingCamera(Z)V

    .line 1326
    .end local v6    # "s":Lcom/sec/internal/ims/volte2/ImsCallSession;
    :cond_21
    goto :goto_9

    .line 1327
    :cond_22
    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 1329
    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->setUsingCamera(Z)V

    .line 1330
    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->setStartCameraState(Z)V

    .line 1332
    invoke-direct {p0, v3, v4, v4, v3}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->logCamera(ZIIZ)V

    .line 1333
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->onCameraEvent(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;)V

    .line 1334
    goto :goto_a

    .line 1327
    :catchall_2
    move-exception v2

    :try_start_6
    monitor-exit v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    throw v2

    .line 1315
    :pswitch_a
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->onCameraFirstFrameReady(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;)V

    .line 1316
    goto :goto_a

    .line 1311
    :pswitch_b
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->onVideoHold(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;)V

    .line 1312
    goto :goto_a

    .line 1308
    :pswitch_c
    goto :goto_a

    .line 1304
    :pswitch_d
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->onVideoOrientationChanged(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;)V

    .line 1305
    goto :goto_a

    .line 1300
    :pswitch_e
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->onVideoAvailable(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;)V

    .line 1301
    goto :goto_a

    .line 1296
    :pswitch_f
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->onVideoResumed(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;)V

    .line 1297
    goto :goto_a

    .line 1292
    :pswitch_10
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->onVideoHold(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;)V

    .line 1293
    goto :goto_a

    .line 1288
    :pswitch_11
    invoke-direct {p0, p1, v2}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->onCaptureEvent(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;Z)V

    .line 1289
    goto :goto_a

    .line 1282
    :pswitch_12
    iget-boolean v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCaptureNearEnd:Z

    invoke-virtual {p1, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setIsNearEnd(Z)V

    .line 1283
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCapturePath:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setFileName(Ljava/lang/String;)V

    .line 1284
    invoke-direct {p0, p1, v3}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->onCaptureEvent(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;Z)V

    .line 1285
    nop

    .line 1429
    :goto_a
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->notifyImsMediaEvent(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;)V

    .line 1430
    return-void

    .line 1255
    :catchall_3
    move-exception v2

    :try_start_7
    monitor-exit v1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    throw v2

    :pswitch_data_0
    .packed-switch 0x14
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method

.method private declared-synchronized onRecordEvent(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;)V
    .locals 5
    .param p1, "event"    # Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;

    monitor-enter p0

    .line 765
    :try_start_0
    sget-object v0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onRecordEvent "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getState()Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 766
    const/4 v0, -0x1

    .line 768
    .local v0, "state":I
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getState()Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->RECORD_START_SUCCESS:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    if-ne v1, v2, :cond_0

    .line 769
    const/4 v0, 0x0

    .line 770
    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getState()Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->RECORD_START_FAILURE:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    if-ne v1, v2, :cond_1

    .line 771
    const/4 v0, 0x1

    .line 772
    :cond_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getState()Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->RECORD_START_FAILURE_NO_SPACE:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    if-ne v1, v2, :cond_2

    .line 773
    const/4 v0, 0x2

    .line 774
    :cond_2
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getState()Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->RECORD_STOP_SUCCESS:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    if-ne v1, v2, :cond_3

    .line 775
    const/4 v0, 0x3

    .line 776
    :cond_3
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getState()Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->RECORD_STOP_FAILURE:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    if-ne v1, v2, :cond_4

    .line 777
    const/4 v0, 0x4

    .line 778
    :cond_4
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getState()Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->RECORD_STOP_NO_SPACE:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    if-ne v1, v2, :cond_5

    .line 779
    const/4 v0, 0x5

    .line 782
    :cond_5
    const/4 v1, -0x1

    if-ne v0, v1, :cond_6

    .line 783
    sget-object v1, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "unknwon record event"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 784
    monitor-exit p0

    return-void

    .line 787
    .end local p0    # "this":Lcom/sec/internal/ims/volte2/util/ImsMediaController;
    :cond_6
    :try_start_1
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v1

    .line 788
    .local v1, "length":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v1, :cond_7

    .line 789
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v3, v2}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v3

    check-cast v3, Lcom/sec/ims/volte2/IVideoServiceEventListener;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 791
    .local v3, "listener":Lcom/sec/ims/volte2/IVideoServiceEventListener;
    :try_start_2
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getSessionID()I

    move-result v4

    invoke-interface {v3, v4, v0}, Lcom/sec/ims/volte2/IVideoServiceEventListener;->onRecordState(II)V
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 794
    goto :goto_1

    .line 792
    :catch_0
    move-exception v4

    .line 793
    .local v4, "e":Landroid/os/RemoteException;
    :try_start_3
    invoke-virtual {v4}, Landroid/os/RemoteException;->printStackTrace()V

    .line 788
    .end local v3    # "listener":Lcom/sec/ims/volte2/IVideoServiceEventListener;
    .end local v4    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 796
    .end local v2    # "i":I
    :cond_7
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 797
    monitor-exit p0

    return-void

    .line 764
    .end local v0    # "state":I
    .end local v1    # "length":I
    .end local p1    # "event":Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private declared-synchronized onRelayStreamEvent(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;)V
    .locals 8
    .param p1, "event"    # Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;

    monitor-enter p0

    .line 936
    :try_start_0
    sget-object v0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onRelayStreamEvent"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 937
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getRelayStreamEvent()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    .line 938
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getPhoneId()I

    move-result v2

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getSessionID()I

    move-result v3

    const/16 v4, 0x1c

    invoke-interface {v0, v2, v3, v4, v1}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->sendMediaEvent(IIII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 940
    monitor-exit p0

    return-void

    .line 941
    .end local p0    # "this":Lcom/sec/internal/ims/volte2/util/ImsMediaController;
    :cond_0
    :try_start_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getRelayStreamEvent()I

    move-result v0

    const/4 v2, 0x4

    if-ne v0, v2, :cond_2

    .line 942
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getSessionID()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->getSession(I)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v0

    .line 943
    .local v0, "tmpSession":Lcom/sec/internal/ims/volte2/ImsCallSession;
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->isLocalHold()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 944
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getPhoneId()I

    move-result v3

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getSessionID()I

    move-result v4

    const/16 v5, 0x3d

    invoke-interface {v2, v3, v4, v5, v1}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->sendMediaEvent(IIII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 947
    :cond_1
    monitor-exit p0

    return-void

    .line 948
    .end local v0    # "tmpSession":Lcom/sec/internal/ims/volte2/ImsCallSession;
    :cond_2
    :try_start_2
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getRelayStreamEvent()I

    move-result v0

    const/4 v1, 0x5

    if-ne v0, v1, :cond_3

    .line 949
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getRelayRtpStats()Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$AudioRtpStats;

    move-result-object v0

    .line 950
    .local v0, "rtpStats":Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$AudioRtpStats;
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    invoke-interface {v1, v0}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->sendRtpStatsToStack(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$AudioRtpStats;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 951
    monitor-exit p0

    return-void

    .line 952
    .end local v0    # "rtpStats":Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$AudioRtpStats;
    :cond_3
    :try_start_3
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getRelayStreamEvent()I

    move-result v0

    const/16 v1, 0xb

    const/16 v2, 0xa

    if-eq v0, v2, :cond_8

    .line 953
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getRelayStreamEvent()I

    move-result v0

    if-ne v0, v1, :cond_4

    goto :goto_0

    .line 969
    :cond_4
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getRelayStreamEvent()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_6

    .line 970
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->resetCreateRelayChannelParams()V

    .line 971
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mRelayStreamMap:Ljava/util/HashMap;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getStreamId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;

    .line 972
    .local v0, "tmpRelayStr":Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;
    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->getBoundStreamId()I

    move-result v1

    const/4 v2, -0x1

    if-le v1, v2, :cond_5

    .line 973
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mRelayStreamMap:Ljava/util/HashMap;

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->getBoundStreamId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;

    .line 974
    .local v1, "tmpBoundRelayStr":Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;
    if-eqz v1, :cond_5

    .line 975
    sget-object v3, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "reset bound stream "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->getStreamId()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 976
    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->setRelayChannelId(I)V

    .line 977
    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->setBoundStreamId(I)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 980
    .end local v1    # "tmpBoundRelayStr":Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;
    :cond_5
    monitor-exit p0

    return-void

    .line 983
    .end local v0    # "tmpRelayStr":Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;
    :cond_6
    :try_start_4
    new-instance v0, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;

    invoke-direct {v0, p1}, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;-><init>(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;)V

    .line 984
    .local v0, "relayStream":Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mRelayStreamMap:Ljava/util/HashMap;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getStreamId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 985
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mRelayStreamMap:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->size()I

    move-result v1

    const/4 v2, 0x2

    if-lt v1, v2, :cond_7

    .line 986
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->handleRelayChannel()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 988
    :cond_7
    monitor-exit p0

    return-void

    .line 954
    .end local v0    # "relayStream":Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;
    :cond_8
    :goto_0
    :try_start_5
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mRelayStreamMap:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 955
    .local v0, "keys":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/Integer;>;"
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_b

    .line 956
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 957
    .local v3, "key":I
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mRelayStreamMap:Ljava/util/HashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;

    .line 958
    .local v4, "rs":Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;
    invoke-virtual {v4}, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->getSessionId()I

    move-result v5

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getSessionID()I

    move-result v6

    if-ne v5, v6, :cond_a

    .line 959
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getRelayStreamEvent()I

    move-result v5

    if-ne v5, v2, :cond_9

    .line 960
    sget-object v5, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "hold relay channel : "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->getRelayChannelId()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 961
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    invoke-virtual {v4}, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->getRelayChannelId()I

    move-result v6

    invoke-interface {v5, v6}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->sreHoldRelayChannel(I)I

    goto :goto_2

    .line 962
    :cond_9
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getRelayStreamEvent()I

    move-result v5

    if-ne v5, v1, :cond_a

    .line 963
    sget-object v5, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "resume relay channel : "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->getRelayChannelId()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 964
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    invoke-virtual {v4}, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->getRelayChannelId()I

    move-result v6

    invoke-interface {v5, v6}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->sreResumeRelayChannel(I)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 967
    .end local v3    # "key":I
    .end local v4    # "rs":Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;
    :cond_a
    :goto_2
    goto :goto_1

    .line 968
    :cond_b
    monitor-exit p0

    return-void

    .line 935
    .end local v0    # "keys":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/Integer;>;"
    .end local p1    # "event":Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private declared-synchronized onVideoAvailable(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;)V
    .locals 5
    .param p1, "event"    # Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;

    monitor-enter p0

    .line 866
    :try_start_0
    sget-object v0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "onVideoAvailable"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 867
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 868
    .local v0, "length":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 869
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/volte2/IVideoServiceEventListener;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 871
    .local v2, "listener":Lcom/sec/ims/volte2/IVideoServiceEventListener;
    :try_start_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getSessionID()I

    move-result v3

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4}, Lcom/sec/ims/volte2/IVideoServiceEventListener;->onVideoState(II)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 874
    goto :goto_1

    .line 872
    .end local p0    # "this":Lcom/sec/internal/ims/volte2/util/ImsMediaController;
    :catch_0
    move-exception v3

    .line 873
    .local v3, "e":Landroid/os/RemoteException;
    :try_start_2
    invoke-virtual {v3}, Landroid/os/RemoteException;->printStackTrace()V

    .line 868
    .end local v2    # "listener":Lcom/sec/ims/volte2/IVideoServiceEventListener;
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 876
    .end local v1    # "i":I
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 877
    monitor-exit p0

    return-void

    .line 865
    .end local v0    # "length":I
    .end local p1    # "event":Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private declared-synchronized onVideoHold(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;)V
    .locals 6
    .param p1, "event"    # Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;

    monitor-enter p0

    .line 829
    :try_start_0
    sget-object v0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "onVideoHold or no far frame"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 830
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->isHeldCall()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 831
    monitor-exit p0

    return-void

    .line 834
    :cond_0
    :try_start_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getSessionID()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->getSession(I)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v0

    .line 835
    .local v0, "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v2

    sget-object v3, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->HoldingVideo:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ne v2, v3, :cond_1

    .line 836
    monitor-exit p0

    return-void

    .line 839
    .end local p0    # "this":Lcom/sec/internal/ims/volte2/util/ImsMediaController;
    :cond_1
    :try_start_2
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v2

    .line 840
    .local v2, "length":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    if-ge v3, v2, :cond_2

    .line 841
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v4, v3}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v4

    check-cast v4, Lcom/sec/ims/volte2/IVideoServiceEventListener;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 843
    .local v4, "listener":Lcom/sec/ims/volte2/IVideoServiceEventListener;
    :try_start_3
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getSessionID()I

    move-result v5

    invoke-interface {v4, v5, v1}, Lcom/sec/ims/volte2/IVideoServiceEventListener;->onVideoState(II)V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 846
    goto :goto_1

    .line 844
    :catch_0
    move-exception v5

    .line 845
    .local v5, "e":Landroid/os/RemoteException;
    :try_start_4
    invoke-virtual {v5}, Landroid/os/RemoteException;->printStackTrace()V

    .line 840
    .end local v4    # "listener":Lcom/sec/ims/volte2/IVideoServiceEventListener;
    .end local v5    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 848
    .end local v3    # "i":I
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 849
    monitor-exit p0

    return-void

    .line 828
    .end local v0    # "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    .end local v2    # "length":I
    .end local p1    # "event":Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private declared-synchronized onVideoOrientationChanged(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;)V
    .locals 4
    .param p1, "event"    # Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;

    monitor-enter p0

    .line 894
    :try_start_0
    sget-object v0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "onVideoOrientationChanged"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 895
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 896
    .local v0, "length":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 897
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/volte2/IVideoServiceEventListener;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 899
    .local v2, "listener":Lcom/sec/ims/volte2/IVideoServiceEventListener;
    :try_start_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getSessionID()I

    move-result v3

    invoke-interface {v2, v3}, Lcom/sec/ims/volte2/IVideoServiceEventListener;->onVideoOrientChanged(I)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 902
    goto :goto_1

    .line 900
    .end local p0    # "this":Lcom/sec/internal/ims/volte2/util/ImsMediaController;
    :catch_0
    move-exception v3

    .line 901
    .local v3, "e":Landroid/os/RemoteException;
    :try_start_2
    invoke-virtual {v3}, Landroid/os/RemoteException;->printStackTrace()V

    .line 896
    .end local v2    # "listener":Lcom/sec/ims/volte2/IVideoServiceEventListener;
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 904
    .end local v1    # "i":I
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 905
    monitor-exit p0

    return-void

    .line 893
    .end local v0    # "length":I
    .end local p1    # "event":Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private declared-synchronized onVideoQuality(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;)V
    .locals 5
    .param p1, "event"    # Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;

    monitor-enter p0

    .line 732
    :try_start_0
    sget-object v0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onVideoQuality "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getState()Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 733
    const/4 v0, -0x1

    .line 735
    .local v0, "quality":I
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getState()Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_VERYPOOR_QUALITY:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    if-ne v1, v2, :cond_0

    .line 736
    const/4 v0, 0x0

    .line 737
    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getState()Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_POOR_QUALITY:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    if-ne v1, v2, :cond_1

    .line 738
    const/4 v0, 0x0

    .line 739
    :cond_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getState()Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_FAIR_QUALITY:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    if-ne v1, v2, :cond_2

    .line 740
    const/4 v0, 0x1

    .line 741
    :cond_2
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getState()Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_GOOD_QUALITY:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    if-ne v1, v2, :cond_3

    .line 742
    const/4 v0, 0x2

    .line 743
    :cond_3
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getState()Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_MAX_QUALITY:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    if-ne v1, v2, :cond_4

    .line 744
    const/4 v0, 0x2

    .line 746
    :cond_4
    const/4 v1, -0x1

    if-ne v0, v1, :cond_5

    .line 747
    sget-object v1, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "video quality not supported"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 748
    monitor-exit p0

    return-void

    .line 751
    .end local p0    # "this":Lcom/sec/internal/ims/volte2/util/ImsMediaController;
    :cond_5
    :try_start_1
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v1

    .line 752
    .local v1, "length":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v1, :cond_6

    .line 753
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v3, v2}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v3

    check-cast v3, Lcom/sec/ims/volte2/IVideoServiceEventListener;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 755
    .local v3, "listener":Lcom/sec/ims/volte2/IVideoServiceEventListener;
    :try_start_2
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getSessionID()I

    move-result v4

    invoke-interface {v3, v4, v0}, Lcom/sec/ims/volte2/IVideoServiceEventListener;->onVideoQualityChanged(II)V
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 758
    goto :goto_1

    .line 756
    :catch_0
    move-exception v4

    .line 757
    .local v4, "e":Landroid/os/RemoteException;
    :try_start_3
    invoke-virtual {v4}, Landroid/os/RemoteException;->printStackTrace()V

    .line 752
    .end local v3    # "listener":Lcom/sec/ims/volte2/IVideoServiceEventListener;
    .end local v4    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 760
    .end local v2    # "i":I
    :cond_6
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 761
    monitor-exit p0

    return-void

    .line 731
    .end local v0    # "quality":I
    .end local v1    # "length":I
    .end local p1    # "event":Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private declared-synchronized onVideoResumed(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;)V
    .locals 5
    .param p1, "event"    # Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;

    monitor-enter p0

    .line 852
    :try_start_0
    sget-object v0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "onVideoResumed or far frame ready"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 853
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 854
    .local v0, "length":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 855
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/volte2/IVideoServiceEventListener;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 857
    .local v2, "listener":Lcom/sec/ims/volte2/IVideoServiceEventListener;
    :try_start_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getSessionID()I

    move-result v3

    const/4 v4, 0x2

    invoke-interface {v2, v3, v4}, Lcom/sec/ims/volte2/IVideoServiceEventListener;->onVideoState(II)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 860
    goto :goto_1

    .line 858
    .end local p0    # "this":Lcom/sec/internal/ims/volte2/util/ImsMediaController;
    :catch_0
    move-exception v3

    .line 859
    .local v3, "e":Landroid/os/RemoteException;
    :try_start_2
    invoke-virtual {v3}, Landroid/os/RemoteException;->printStackTrace()V

    .line 854
    .end local v2    # "listener":Lcom/sec/ims/volte2/IVideoServiceEventListener;
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 862
    .end local v1    # "i":I
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 863
    monitor-exit p0

    return-void

    .line 851
    .end local v0    # "length":I
    .end local p1    # "event":Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private resetCreateRelayChannelParams()V
    .locals 2

    .line 1438
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaEventHandler:Landroid/os/Handler;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1439
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaEventHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 1441
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mPendingRelayChannelCreation:Z

    .line 1442
    const/4 v1, -0x1

    iput v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mExtStream:I

    .line 1443
    iput v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mIntStream:I

    .line 1444
    iput v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mRelayDirection:I

    .line 1445
    return-void
.end method


# virtual methods
.method public bindToNetwork(Landroid/net/Network;)V
    .locals 3
    .param p1, "network"    # Landroid/net/Network;

    .line 605
    sget-object v0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "bindToNetwork() "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 606
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->bindToNetwork(Landroid/net/Network;)V

    .line 607
    return-void
.end method

.method public declared-synchronized changeCameraCapabilities(III)V
    .locals 4
    .param p1, "sessionId"    # I
    .param p2, "width"    # I
    .param p3, "height"    # I

    monitor-enter p0

    .line 1062
    :try_start_0
    sget-object v0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    const-string v1, "changeCameraCapabilities"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1063
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 1064
    .local v0, "length":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 1065
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/volte2/IVideoServiceEventListener;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1067
    .local v2, "listener":Lcom/sec/ims/volte2/IVideoServiceEventListener;
    :try_start_1
    invoke-interface {v2, p1, p2, p3}, Lcom/sec/ims/volte2/IVideoServiceEventListener;->changeCameraCapabilities(III)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1070
    goto :goto_1

    .line 1068
    .end local p0    # "this":Lcom/sec/internal/ims/volte2/util/ImsMediaController;
    :catch_0
    move-exception v3

    .line 1069
    .local v3, "e":Landroid/os/RemoteException;
    :try_start_2
    invoke-virtual {v3}, Landroid/os/RemoteException;->printStackTrace()V

    .line 1064
    .end local v2    # "listener":Lcom/sec/ims/volte2/IVideoServiceEventListener;
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1072
    .end local v1    # "i":I
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1073
    monitor-exit p0

    return-void

    .line 1061
    .end local v0    # "length":I
    .end local p1    # "sessionId":I
    .end local p2    # "width":I
    .end local p3    # "height":I
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public deinitSurface(Z)V
    .locals 1
    .param p1, "isNearEnd"    # Z

    .line 493
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->deinitSurface(Z)V

    .line 494
    return-void
.end method

.method public dump()V
    .locals 1

    .line 1497
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/SimpleEventLog;->dump()V

    .line 1498
    return-void
.end method

.method public getCameraInfo(I)V
    .locals 1
    .param p1, "id"    # I

    .line 462
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->getCameraInfo(I)V

    .line 463
    return-void
.end method

.method public getDefaultCameraId()I
    .locals 1

    .line 510
    iget v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mDefaultCameraId:I

    return v0
.end method

.method public getMaxZoom()V
    .locals 1

    .line 501
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    invoke-interface {v0}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->getMaxZoom()V

    .line 502
    return-void
.end method

.method public getZoom()V
    .locals 1

    .line 506
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    invoke-interface {v0}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->getZoom()V

    .line 507
    return-void
.end method

.method public holdVideo(I)V
    .locals 5
    .param p1, "sessionId"    # I

    .line 243
    sget-object v0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "holdVideo: sessionId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 244
    const/4 v0, 0x0

    .line 245
    .local v0, "phoneId":I
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->getSession(I)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v1

    .line 246
    .local v1, "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 247
    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getPhoneId()I

    move-result v0

    .line 249
    :cond_0
    const v2, 0x3000002e

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ","

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 250
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    invoke-interface {v2, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->holdVideo(II)V

    .line 251
    const/4 v2, 0x1

    invoke-virtual {p0, p1, v2}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->setVideoPause(IZ)V

    .line 252
    return-void
.end method

.method public init()V
    .locals 4

    .line 178
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaEventHandler:Landroid/os/Handler;

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-interface {v0, v1, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->registerForMediaEvent(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 179
    return-void
.end method

.method public isSupportingCameraMotor()Z
    .locals 1

    .line 1434
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    invoke-interface {v0}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->isSupportingCameraMotor()Z

    move-result v0

    return v0
.end method

.method public declared-synchronized onCallDowngraded(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;)V
    .locals 5
    .param p1, "event"    # Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;

    monitor-enter p0

    .line 881
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 882
    .local v0, "length":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 883
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/volte2/IVideoServiceEventListener;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 885
    .local v2, "listener":Lcom/sec/ims/volte2/IVideoServiceEventListener;
    :try_start_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->getSessionID()I

    move-result v3

    const/4 v4, 0x3

    invoke-interface {v2, v3, v4}, Lcom/sec/ims/volte2/IVideoServiceEventListener;->onVideoState(II)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 888
    goto :goto_1

    .line 886
    .end local p0    # "this":Lcom/sec/internal/ims/volte2/util/ImsMediaController;
    :catch_0
    move-exception v3

    .line 887
    .local v3, "e":Landroid/os/RemoteException;
    :try_start_2
    invoke-virtual {v3}, Landroid/os/RemoteException;->printStackTrace()V

    .line 882
    .end local v2    # "listener":Lcom/sec/ims/volte2/IVideoServiceEventListener;
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 890
    .end local v1    # "i":I
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 891
    monitor-exit p0

    return-void

    .line 880
    .end local v0    # "length":I
    .end local p1    # "event":Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized receiveSessionModifyRequest(ILcom/sec/ims/volte2/data/CallProfile;)V
    .locals 4
    .param p1, "sessionId"    # I
    .param p2, "profile"    # Lcom/sec/ims/volte2/data/CallProfile;

    monitor-enter p0

    .line 1076
    :try_start_0
    sget-object v0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "receiveSessionModifyRequest"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1077
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 1078
    .local v0, "length":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 1079
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/volte2/IVideoServiceEventListener;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1081
    .local v2, "listener":Lcom/sec/ims/volte2/IVideoServiceEventListener;
    :try_start_1
    invoke-interface {v2, p1, p2}, Lcom/sec/ims/volte2/IVideoServiceEventListener;->receiveSessionModifyRequest(ILcom/sec/ims/volte2/data/CallProfile;)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1084
    goto :goto_1

    .line 1082
    .end local p0    # "this":Lcom/sec/internal/ims/volte2/util/ImsMediaController;
    :catch_0
    move-exception v3

    .line 1083
    .local v3, "e":Landroid/os/RemoteException;
    :try_start_2
    invoke-virtual {v3}, Landroid/os/RemoteException;->printStackTrace()V

    .line 1078
    .end local v2    # "listener":Lcom/sec/ims/volte2/IVideoServiceEventListener;
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1086
    .end local v1    # "i":I
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1087
    monitor-exit p0

    return-void

    .line 1075
    .end local v0    # "length":I
    .end local p1    # "sessionId":I
    .end local p2    # "profile":Lcom/sec/ims/volte2/data/CallProfile;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized receiveSessionModifyResponse(IILcom/sec/ims/volte2/data/CallProfile;Lcom/sec/ims/volte2/data/CallProfile;)V
    .locals 4
    .param p1, "sessionId"    # I
    .param p2, "status"    # I
    .param p3, "requestedProfile"    # Lcom/sec/ims/volte2/data/CallProfile;
    .param p4, "responseProfile"    # Lcom/sec/ims/volte2/data/CallProfile;

    monitor-enter p0

    .line 1091
    :try_start_0
    sget-object v0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "receiveSessionModifyResponse"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1092
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 1093
    .local v0, "length":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 1094
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/volte2/IVideoServiceEventListener;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1096
    .local v2, "listener":Lcom/sec/ims/volte2/IVideoServiceEventListener;
    :try_start_1
    invoke-interface {v2, p1, p2, p3, p4}, Lcom/sec/ims/volte2/IVideoServiceEventListener;->receiveSessionModifyResponse(IILcom/sec/ims/volte2/data/CallProfile;Lcom/sec/ims/volte2/data/CallProfile;)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1099
    goto :goto_1

    .line 1097
    .end local p0    # "this":Lcom/sec/internal/ims/volte2/util/ImsMediaController;
    :catch_0
    move-exception v3

    .line 1098
    .local v3, "e":Landroid/os/RemoteException;
    :try_start_2
    invoke-virtual {v3}, Landroid/os/RemoteException;->printStackTrace()V

    .line 1093
    .end local v2    # "listener":Lcom/sec/ims/volte2/IVideoServiceEventListener;
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1101
    .end local v1    # "i":I
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1102
    monitor-exit p0

    return-void

    .line 1090
    .end local v0    # "length":I
    .end local p1    # "sessionId":I
    .end local p2    # "status":I
    .end local p3    # "requestedProfile":Lcom/sec/ims/volte2/data/CallProfile;
    .end local p4    # "responseProfile":Lcom/sec/ims/volte2/data/CallProfile;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public registerForMediaEvent(Lcom/sec/internal/ims/volte2/ImsCallSession;)V
    .locals 3
    .param p1, "session"    # Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 104
    if-eqz p1, :cond_0

    .line 105
    sget-object v0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "registerForMediaEvent: session "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 106
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallSessions:Ljava/util/List;

    monitor-enter v0

    .line 107
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallSessions:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 108
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 110
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "registerForMediaEvent: session null!!!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 112
    :goto_0
    return-void
.end method

.method public registerForVideoServiceEvent(Lcom/sec/ims/volte2/IVideoServiceEventListener;)V
    .locals 2
    .param p1, "listener"    # Lcom/sec/ims/volte2/IVideoServiceEventListener;

    .line 187
    sget-object v0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "registerForVideoServiceEvent"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 188
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    .line 189
    return-void
.end method

.method public requestCallDataUsage()V
    .locals 1

    .line 239
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    invoke-interface {v0}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->requestCallDataUsage()V

    .line 240
    return-void
.end method

.method public resetCameraId()V
    .locals 2

    .line 455
    sget-object v0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "resetCameraId:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 456
    const/4 v0, -0x1

    iput v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mDefaultCameraId:I

    .line 457
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    invoke-interface {v0}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->resetCameraId()V

    .line 458
    return-void
.end method

.method public resumeVideo(I)V
    .locals 5
    .param p1, "sessionId"    # I

    .line 255
    sget-object v0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "resumeVideo: sessionId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 256
    const/4 v0, 0x0

    .line 257
    .local v0, "phoneId":I
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->getSession(I)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v1

    .line 258
    .local v1, "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 259
    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getPhoneId()I

    move-result v0

    .line 261
    :cond_0
    const v2, 0x3000002f

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ","

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 262
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    invoke-interface {v2, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->resumeVideo(II)V

    .line 263
    return-void
.end method

.method public sendLiveVideo(I)V
    .locals 3
    .param p1, "sessionId"    # I

    .line 586
    sget-object v0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "sendStillImage() disable"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 587
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-interface {v0, p1, v2, v1, v1}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->sendStillImage(IZLjava/lang/String;Ljava/lang/String;)V

    .line 588
    return-void
.end method

.method public sendStillImage(ILjava/lang/String;ILjava/lang/String;I)V
    .locals 3
    .param p1, "sessionId"    # I
    .param p2, "filePath"    # Ljava/lang/String;
    .param p3, "imageFormat"    # I
    .param p4, "frameSize"    # Ljava/lang/String;
    .param p5, "toFlip"    # I

    .line 592
    sget-object v0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "sendStillImage() enable filePath: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " frameSize: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 594
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    const/4 v1, 0x1

    invoke-interface {v0, p1, v1, p2, p4}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->sendStillImage(IZLjava/lang/String;Ljava/lang/String;)V

    .line 595
    return-void
.end method

.method public setCamera(Ljava/lang/String;)V
    .locals 4
    .param p1, "cameraId"    # Ljava/lang/String;

    .line 200
    :try_start_0
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mDefaultCameraId:I

    .line 201
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    iget v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mDefaultCameraId:I

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->setCamera(I)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 204
    goto :goto_0

    .line 202
    :catch_0
    move-exception v0

    .line 203
    .local v0, "e":Ljava/lang/NumberFormatException;
    sget-object v1, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Invalid for ImsVideoCall : setCamera- "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 205
    .end local v0    # "e":Ljava/lang/NumberFormatException;
    :goto_0
    return-void
.end method

.method public setCameraEffect(I)V
    .locals 3
    .param p1, "value"    # I

    .line 599
    sget-object v0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setCameraEffect() value: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 600
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->setCameraEffect(I)V

    .line 601
    return-void
.end method

.method public setDeviceOrientation(I)V
    .locals 1
    .param p1, "rotation"    # I

    .line 229
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->setOrientation(I)V

    .line 230
    return-void
.end method

.method public setDisplaySurface(Landroid/view/Surface;)V
    .locals 2
    .param p1, "surface"    # Landroid/view/Surface;

    .line 219
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->setDisplaySurface(Ljava/lang/Object;I)V

    .line 220
    return-void
.end method

.method public setDisplaySurfaceForPhoneId(ILandroid/view/Surface;)V
    .locals 2
    .param p1, "phoneId"    # I
    .param p2, "surface"    # Landroid/view/Surface;

    .line 224
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    const/4 v1, 0x0

    invoke-interface {v0, p2, v1}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->setDisplaySurface(Ljava/lang/Object;I)V

    .line 225
    return-void
.end method

.method public setPreviewResolution(II)V
    .locals 3
    .param p1, "width"    # I
    .param p2, "height"    # I

    .line 266
    sget-object v0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setPreviewResolution width : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " height : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 267
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    invoke-interface {v0, p1, p2}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->setPreviewResolution(II)V

    .line 268
    return-void
.end method

.method public setPreviewSurface(Landroid/view/Surface;)V
    .locals 2
    .param p1, "surface"    # Landroid/view/Surface;

    .line 209
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->setPreviewSurface(Ljava/lang/Object;I)V

    .line 210
    return-void
.end method

.method public setPreviewSurfaceForPhoneId(ILandroid/view/Surface;)V
    .locals 2
    .param p1, "phoneId"    # I
    .param p2, "surface"    # Landroid/view/Surface;

    .line 214
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    const/4 v1, 0x0

    invoke-interface {v0, p2, v1}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->setPreviewSurface(Ljava/lang/Object;I)V

    .line 215
    return-void
.end method

.method public declared-synchronized setVideoPause(IZ)V
    .locals 4
    .param p1, "sessionId"    # I
    .param p2, "isVideoPause"    # Z

    monitor-enter p0

    .line 1105
    :try_start_0
    sget-object v0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setVideoPause : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1106
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 1107
    .local v0, "length":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 1108
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/volte2/IVideoServiceEventListener;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1110
    .local v2, "listener":Lcom/sec/ims/volte2/IVideoServiceEventListener;
    :try_start_1
    invoke-interface {v2, p1, p2}, Lcom/sec/ims/volte2/IVideoServiceEventListener;->setVideoPause(IZ)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1113
    goto :goto_1

    .line 1111
    .end local p0    # "this":Lcom/sec/internal/ims/volte2/util/ImsMediaController;
    :catch_0
    move-exception v3

    .line 1112
    .local v3, "e":Landroid/os/RemoteException;
    :try_start_2
    invoke-virtual {v3}, Landroid/os/RemoteException;->printStackTrace()V

    .line 1107
    .end local v2    # "listener":Lcom/sec/ims/volte2/IVideoServiceEventListener;
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1115
    .end local v1    # "i":I
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1116
    monitor-exit p0

    return-void

    .line 1104
    .end local v0    # "length":I
    .end local p1    # "sessionId":I
    .end local p2    # "isVideoPause":Z
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public setZoom(F)V
    .locals 1
    .param p1, "value"    # F

    .line 234
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->setZoom(F)V

    .line 235
    return-void
.end method

.method public startCamera(II)V
    .locals 9
    .param p1, "sessionId"    # I
    .param p2, "camera"    # I

    .line 299
    sget-object v0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "startCamera: sessionId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " camera="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 300
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->getSession(I)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v0

    .line 302
    .local v0, "cameraSession":Lcom/sec/internal/ims/volte2/ImsCallSession;
    if-gez p1, :cond_0

    .line 303
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->getActiveCall()Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v1

    .line 304
    .local v1, "activeSession":Lcom/sec/internal/ims/volte2/ImsCallSession;
    if-eqz v1, :cond_0

    .line 305
    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result p1

    .line 306
    sget-object v3, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "startCamera: using active sessionId="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 314
    .end local v1    # "activeSession":Lcom/sec/internal/ims/volte2/ImsCallSession;
    :cond_0
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->getCameraUsingSession()Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v1

    .line 315
    .local v1, "s":Lcom/sec/internal/ims/volte2/ImsCallSession;
    const/4 v2, 0x0

    const/4 v3, -0x1

    if-eqz v1, :cond_5

    .line 316
    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v4

    if-ne v4, p1, :cond_2

    .line 317
    sget-object v2, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "startCamera: camera already active for session "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 318
    iget v2, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mDefaultCameraId:I

    if-ne v2, v3, :cond_1

    .line 319
    iput p2, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mDefaultCameraId:I

    .line 321
    :cond_1
    return-void

    .line 324
    :cond_2
    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v4

    sget-object v5, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->VideoHeld:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-ne v4, v5, :cond_3

    .line 325
    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->stopCamera()V

    goto :goto_0

    .line 327
    :cond_3
    sget-object v3, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "startCamera: camera in use. pending sesssion "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 328
    iput p1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mPendingCameraRequestor:I

    .line 329
    iput p2, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mPendingCameraId:I

    .line 330
    if-eqz v0, :cond_4

    .line 331
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->setUsingCamera(Z)V

    .line 333
    :cond_4
    return-void

    .line 338
    :cond_5
    :goto_0
    iput v3, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mPendingCameraRequestor:I

    .line 339
    iput v3, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mPendingCameraId:I

    .line 341
    const/4 v3, 0x2

    if-eq p2, v3, :cond_6

    if-ltz p2, :cond_6

    .line 342
    iput p2, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mDefaultCameraId:I

    .line 345
    :cond_6
    const/4 v3, 0x1

    if-eqz v0, :cond_7

    .line 346
    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->setUsingCamera(Z)V

    .line 349
    :cond_7
    const/4 v4, 0x0

    .line 350
    .local v4, "phoneId":I
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->getSession(I)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v5

    .line 351
    .local v5, "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    if-eqz v5, :cond_8

    .line 352
    invoke-virtual {v5}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getPhoneId()I

    move-result v4

    .line 355
    :cond_8
    const v6, 0x3000002c

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ","

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 356
    invoke-direct {p0, v3, p1, p2, v2}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->logCamera(ZIIZ)V

    .line 357
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    iget v3, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mDefaultCameraId:I

    invoke-interface {v2, v4, p1, v3}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->startCamera(III)V

    .line 358
    return-void
.end method

.method public startCamera(Landroid/view/Surface;)V
    .locals 3
    .param p1, "surface"    # Landroid/view/Surface;

    .line 292
    sget-object v0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "startCamera:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 294
    const/4 v0, -0x1

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {p0, v1, v0, v0, v2}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->logCamera(ZIIZ)V

    .line 295
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->startCamera(Landroid/view/Surface;)V

    .line 296
    return-void
.end method

.method public startCameraForActiveExcept(I)V
    .locals 3
    .param p1, "session"    # I

    .line 361
    sget-object v0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "startCameraForActiveExcept: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 363
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->getActiveExcept(I)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v0

    .line 364
    .local v0, "s":Lcom/sec/internal/ims/volte2/ImsCallSession;
    if-eqz v0, :cond_0

    .line 365
    sget-object v1, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    const-string v2, "active VT session found"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 366
    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->startLastUsedCamera()V

    .line 368
    :cond_0
    return-void
.end method

.method public declared-synchronized startEmoji(Ljava/lang/String;)V
    .locals 4
    .param p1, "emojiInfo"    # Ljava/lang/String;

    monitor-enter p0

    .line 560
    :try_start_0
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->getActiveCall()Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v0

    .line 561
    .local v0, "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    if-eqz v0, :cond_0

    .line 562
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getPhoneId()I

    move-result v2

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v3

    invoke-interface {v1, v2, v3, p1}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->startEmoji(IILjava/lang/String;)V

    goto :goto_0

    .line 564
    .end local p0    # "this":Lcom/sec/internal/ims/volte2/util/ImsMediaController;
    :cond_0
    new-instance v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;

    invoke-direct {v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;-><init>()V

    .line 565
    .local v1, "event":Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;
    sget-object v2, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->EMOJI_START_FAILURE:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 566
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->onEmojiEvent(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 568
    .end local v1    # "event":Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;
    :goto_0
    monitor-exit p0

    return-void

    .line 559
    .end local v0    # "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    .end local p1    # "emojiInfo":Ljava/lang/String;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized startRecord(Ljava/lang/String;)V
    .locals 6
    .param p1, "filePath"    # Ljava/lang/String;

    monitor-enter p0

    .line 519
    :try_start_0
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->getActiveCall()Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v0

    .line 520
    .local v0, "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    if-nez v0, :cond_0

    .line 521
    new-instance v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;

    invoke-direct {v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;-><init>()V

    .line 522
    .local v1, "event":Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;
    sget-object v2, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->RECORD_START_FAILURE:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 523
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->onRecordEvent(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 524
    monitor-exit p0

    return-void

    .line 528
    .end local v1    # "event":Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;
    .end local p0    # "this":Lcom/sec/internal/ims/volte2/util/ImsMediaController;
    :cond_0
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "VideoCall"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 529
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/VideoCall"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object p1, v1

    .line 531
    :cond_2
    const-string v1, ".mp4"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 532
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string/jumbo v2, "yyMMdd_HHmmss"

    invoke-direct {v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 533
    .local v1, "dateFormat":Ljava/text/SimpleDateFormat;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".mp4"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object p1, v2

    .line 536
    .end local v1    # "dateFormat":Ljava/text/SimpleDateFormat;
    :cond_3
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 537
    .local v1, "file":Ljava/io/File;
    new-instance v2, Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_4
    invoke-virtual {v1}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v3

    :goto_0
    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 538
    .local v2, "dir":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 540
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getPhoneId()I

    move-result v4

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v5

    invoke-interface {v3, v4, v5, p1}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->startRecord(IILjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 541
    monitor-exit p0

    return-void

    .line 518
    .end local v0    # "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    .end local v1    # "file":Ljava/io/File;
    .end local v2    # "dir":Ljava/io/File;
    .end local p1    # "filePath":Ljava/lang/String;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public startRender(Z)V
    .locals 1
    .param p1, "isNearEnd"    # Z

    .line 470
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->startRender(Z)V

    .line 471
    return-void
.end method

.method public startVideoRenderer(Landroid/view/Surface;)V
    .locals 1
    .param p1, "surface"    # Landroid/view/Surface;

    .line 475
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->startVideoRenderer(Landroid/view/Surface;)V

    .line 476
    return-void
.end method

.method public stopActiveCamera()V
    .locals 3

    .line 384
    sget-object v0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "stopActiveCamera:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 386
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->getCameraUsingSession()Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v0

    .line 387
    .local v0, "s":Lcom/sec/internal/ims/volte2/ImsCallSession;
    if-eqz v0, :cond_0

    .line 388
    sget-object v1, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    const-string v2, "active VT session found"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 389
    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->stopCamera()V

    .line 391
    :cond_0
    return-void
.end method

.method public stopCamera()V
    .locals 4

    .line 372
    const/4 v0, 0x0

    .line 373
    .local v0, "phoneId":I
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallSessions:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 374
    .local v2, "s":Lcom/sec/internal/ims/volte2/ImsCallSession;
    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->setUsingCamera(Z)V

    .line 375
    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getPhoneId()I

    move-result v0

    .line 376
    .end local v2    # "s":Lcom/sec/internal/ims/volte2/ImsCallSession;
    goto :goto_0

    .line 377
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "stopCamera:"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 378
    const/4 v1, -0x1

    invoke-direct {p0, v3, v1, v1, v3}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->logCamera(ZIIZ)V

    .line 379
    const v1, 0x3000002d

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 380
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    invoke-interface {v1, v0}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->stopCamera(I)V

    .line 381
    return-void
.end method

.method public stopCamera(I)V
    .locals 9
    .param p1, "sessionId"    # I

    .line 394
    sget-object v0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "stopCamera: sessionId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 396
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->getSession(I)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v0

    .line 397
    .local v0, "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getUsingCamera()Z

    move-result v1

    if-nez v1, :cond_0

    .line 398
    sget-object v1, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Do not call stopCamera multiple times"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 399
    return-void

    .line 402
    :cond_0
    iget v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mPendingCameraRequestor:I

    const/4 v2, -0x1

    if-ne v1, p1, :cond_1

    .line 403
    iput v2, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mPendingCameraRequestor:I

    .line 404
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->getCameraUsingSession()Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v1

    .line 405
    .local v1, "s":Lcom/sec/internal/ims/volte2/ImsCallSession;
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v3

    if-eq v3, p1, :cond_1

    .line 406
    sget-object v2, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "stopCamera: cancel pending camera."

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 407
    return-void

    .line 411
    .end local v1    # "s":Lcom/sec/internal/ims/volte2/ImsCallSession;
    :cond_1
    const/4 v1, 0x0

    .line 412
    .local v1, "phoneId":I
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallSessions:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 413
    .local v4, "s":Lcom/sec/internal/ims/volte2/ImsCallSession;
    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/volte2/ImsCallSession;->setUsingCamera(Z)V

    .line 414
    invoke-virtual {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v5

    if-ne v5, p1, :cond_2

    .line 415
    invoke-virtual {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getPhoneId()I

    move-result v1

    .line 417
    .end local v4    # "s":Lcom/sec/internal/ims/volte2/ImsCallSession;
    :cond_2
    goto :goto_0

    .line 419
    :cond_3
    invoke-direct {p0, v5, p1, v2, v5}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->logCamera(ZIIZ)V

    .line 420
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    invoke-interface {v3, v1}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->stopCamera(I)V

    .line 422
    iget v3, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mPendingCameraRequestor:I

    if-lez v3, :cond_5

    .line 423
    sget-object v3, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "stopCamera: start camera for pending session "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mPendingCameraRequestor:I

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 425
    iget v3, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mPendingCameraRequestor:I

    invoke-direct {p0, v3}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->getSession(I)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v3

    .line 426
    .local v3, "pendingSession":Lcom/sec/internal/ims/volte2/ImsCallSession;
    if-eqz v3, :cond_4

    invoke-virtual {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v4

    sget-object v6, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->ReadyToCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-eq v4, v6, :cond_4

    .line 427
    iget v4, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mPendingCameraRequestor:I

    iget v6, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mPendingCameraId:I

    const/4 v7, 0x1

    invoke-direct {p0, v7, v4, v6, v5}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->logCamera(ZIIZ)V

    .line 428
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    invoke-virtual {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getPhoneId()I

    move-result v5

    iget v6, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mPendingCameraRequestor:I

    iget v8, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mPendingCameraId:I

    invoke-interface {v4, v5, v6, v8}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->startCamera(III)V

    .line 429
    invoke-virtual {v3, v7}, Lcom/sec/internal/ims/volte2/ImsCallSession;->setUsingCamera(Z)V

    .line 431
    :cond_4
    iput v2, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mPendingCameraRequestor:I

    .line 432
    iput v2, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mPendingCameraId:I

    .line 434
    .end local v3    # "pendingSession":Lcom/sec/internal/ims/volte2/ImsCallSession;
    :cond_5
    return-void
.end method

.method public declared-synchronized stopEmoji()V
    .locals 4

    monitor-enter p0

    .line 572
    :try_start_0
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->getActiveCall()Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v0

    .line 573
    .local v0, "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    if-eqz v0, :cond_0

    .line 574
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getPhoneId()I

    move-result v2

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v3

    invoke-interface {v1, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->stopEmoji(II)V

    goto :goto_0

    .line 576
    .end local p0    # "this":Lcom/sec/internal/ims/volte2/util/ImsMediaController;
    :cond_0
    new-instance v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;

    invoke-direct {v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;-><init>()V

    .line 577
    .local v1, "event":Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;
    sget-object v2, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->EMOJI_STOP_FAILURE:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 578
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->onEmojiEvent(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 580
    .end local v1    # "event":Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;
    :goto_0
    monitor-exit p0

    return-void

    .line 571
    .end local v0    # "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized stopRecord()V
    .locals 4

    monitor-enter p0

    .line 545
    :try_start_0
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->getActiveCall()Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v0

    .line 546
    .local v0, "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    if-eqz v0, :cond_0

    .line 547
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getPhoneId()I

    move-result v2

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v3

    invoke-interface {v1, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->stopRecord(II)V

    goto :goto_0

    .line 549
    .end local p0    # "this":Lcom/sec/internal/ims/volte2/util/ImsMediaController;
    :cond_0
    new-instance v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;

    invoke-direct {v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;-><init>()V

    .line 550
    .local v1, "event":Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;
    sget-object v2, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->RECORD_STOP_FAILURE:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 551
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->onRecordEvent(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 553
    .end local v1    # "event":Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;
    :goto_0
    monitor-exit p0

    return-void

    .line 544
    .end local v0    # "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public stopVideoRenderer()V
    .locals 1

    .line 480
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    invoke-interface {v0}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->stopVideoRenderer()V

    .line 481
    return-void
.end method

.method public swipeVideoSurface()V
    .locals 1

    .line 488
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    invoke-interface {v0}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->swipeVideoSurface()V

    .line 489
    return-void
.end method

.method public switchCamera()V
    .locals 3

    .line 438
    sget-object v0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "switchCamera: current camera "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mDefaultCameraId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 440
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->getCameraUsingSession()Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v0

    .line 441
    .local v0, "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->IncomingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-eq v1, v2, :cond_1

    .line 442
    iget v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mDefaultCameraId:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    .line 443
    const/4 v1, 0x0

    iput v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mDefaultCameraId:I

    goto :goto_0

    .line 445
    :cond_0
    iput v2, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mDefaultCameraId:I

    .line 447
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mMediaSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    invoke-interface {v1}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->switchCamera()V

    goto :goto_1

    .line 449
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "switchCamera: skip because incoming vtcall state"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 451
    :goto_1
    return-void
.end method

.method public unregisterForMediaEvent(Lcom/sec/internal/ims/volte2/ImsCallSession;)V
    .locals 3
    .param p1, "session"    # Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 115
    if-eqz p1, :cond_0

    .line 116
    sget-object v0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "unregisterForMediaEvent: session "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 117
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallSessions:Ljava/util/List;

    monitor-enter v0

    .line 118
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallSessions:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 119
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 121
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "unregisterForMediaEvent: session null!!!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 123
    :goto_0
    return-void
.end method

.method public unregisterForVideoServiceEvent(Lcom/sec/ims/volte2/IVideoServiceEventListener;)V
    .locals 2
    .param p1, "listener"    # Lcom/sec/ims/volte2/IVideoServiceEventListener;

    .line 193
    sget-object v0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "unregisterForVideoServiceEvent"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 194
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    .line 195
    return-void
.end method
