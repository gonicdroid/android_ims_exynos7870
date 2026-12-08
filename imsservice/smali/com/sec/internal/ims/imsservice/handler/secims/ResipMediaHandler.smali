.class public Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;
.super Lcom/sec/internal/ims/imsservice/handler/MediaHandler;
.source "ResipMediaHandler.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$RingBackToneHandler;
    }
.end annotation


# static fields
.field private static final DTMF_VOLUME:I = 0x55

.field private static final EVENT_CONNECT_TO_SVE:I = 0x12c

.field private static final EVENT_HOLD_VIDEO_RESPONSE:I = 0xc9

.field private static final EVENT_MODIFY_VIDEO:I = 0x6b

.field private static final EVENT_RESUME_VIDEO_RESPONSE:I = 0xca

.field private static final EVENT_SVE_CONNECTED:I = 0x12d

.field private static final EVENT_VIDEO_EVENT:I = 0x6c

.field public static final MAX_VIDEO_CODEC_LIST_CHAR_SIZE:I = 0x100

.field private static final NOTIFY_CAM_CAPTURE_FAILURE:I = 0xd

.field private static final NOTIFY_CAM_CAPTURE_SUCCESS:I = 0xc

.field private static final NOTIFY_CAM_DISABLED_ERROR:I = 0x10

.field private static final NOTIFY_CAM_FIRST_FRAME_READY:I = 0x8

.field private static final NOTIFY_CAM_START_FAILURE:I = 0x7

.field private static final NOTIFY_CAM_START_SUCCESS:I = 0x6

.field private static final NOTIFY_CAM_STOP_SUCCESS:I = 0x9

.field private static final NOTIFY_CAM_SWITCH_FAILURE:I = 0xb

.field private static final NOTIFY_CAM_SWITCH_SUCCESS:I = 0xa

.field private static final NOTIFY_CHANGE_PEER_DIMENSION:I = 0xf

.field private static final NOTIFY_EMOJI_START_FAILURE:I = 0x47

.field private static final NOTIFY_EMOJI_START_SUCCESS:I = 0x46

.field private static final NOTIFY_EMOJI_STOP_FAILURE:I = 0x49

.field private static final NOTIFY_EMOJI_STOP_SUCCESS:I = 0x48

.field private static final NOTIFY_FAR_FRAME_READY:I = 0x5

.field private static final NOTIFY_LCL_CAPTURE_FAILURE:I = 0x2

.field private static final NOTIFY_LCL_CAPTURE_SUCCESS:I = 0x1

.field private static final NOTIFY_NO_FAR_FRAME:I = 0xe

.field private static final NOTIFY_RECORD_START_FAILURE:I = 0x33

.field private static final NOTIFY_RECORD_START_FAILURE_NO_MEMORY:I = 0x34

.field private static final NOTIFY_RECORD_START_SUCCESS:I = 0x32

.field private static final NOTIFY_RECORD_STOP_FAILURE:I = 0x3d

.field private static final NOTIFY_RECORD_STOP_NO_MEMORY:I = 0x3e

.field private static final NOTIFY_RECORD_STOP_SUCCESS:I = 0x3c

.field public static final NOTIFY_RELAY_MEDIA_PAUSE:I = 0x4

.field public static final NOTIFY_RELAY_MEDIA_RESUME:I = 0x3

.field public static final NOTIFY_RELAY_MEDIA_START:I = 0x1

.field public static final NOTIFY_RELAY_MEDIA_STOP:I = 0x2

.field private static final NOTIFY_RMT_CAPTURE_FAILURE:I = 0x4

.field private static final NOTIFY_RMT_CAPTURE_SUCCESS:I = 0x3

.field public static final NOTIFY_VIDEO_ATTEMPTED:I = 0x28

.field public static final NOTIFY_VIDEO_FAIR_QUALITY:I = 0x1f

.field public static final NOTIFY_VIDEO_GOOD_QUALITY:I = 0x20

.field public static final NOTIFY_VIDEO_MAX_QUALITY:I = 0x22

.field public static final NOTIFY_VIDEO_POOR_QUALITY:I = 0x1e

.field public static final NOTIFY_VIDEO_RTCP_CLEAR:I = 0x17

.field public static final NOTIFY_VIDEO_RTCP_TIMEOUT:I = 0x15

.field public static final NOTIFY_VIDEO_RTP_CLEAR:I = 0x16

.field public static final NOTIFY_VIDEO_RTP_TIMEOUT:I = 0x14

.field public static final NOTIFY_VIDEO_VERYPOOR_QUALITY:I = 0x21


# instance fields
.field private mContext:Landroid/content/Context;

.field public mHwSupportedVideoCodecList:Ljava/lang/String;

.field private mMediaEventlistener:Lcom/sec/sve/IImsMediaEventListener;

.field private mRingBackToneHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$RingBackToneHandler;

.field private mRingBackToneThread:Landroid/os/HandlerThread;

.field private mStackIf:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

.field private mSveConnected:Z

.field private mSveConnecting:Z

.field private mSveManager:Lcom/sec/sve/SecVideoEngineManager;

.field private mToneGenerator:Landroid/media/ToneGenerator;


# direct methods
.method public constructor <init>(Landroid/os/Looper;)V
    .locals 3
    .param p1, "looper"    # Landroid/os/Looper;

    .line 374
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/MediaHandler;-><init>(Landroid/os/Looper;)V

    .line 96
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveConnected:Z

    .line 97
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveConnecting:Z

    .line 98
    const-string v0, ""

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mHwSupportedVideoCodecList:Ljava/lang/String;

    .line 100
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mToneGenerator:Landroid/media/ToneGenerator;

    .line 102
    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mRingBackToneHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$RingBackToneHandler;

    .line 103
    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mRingBackToneThread:Landroid/os/HandlerThread;

    .line 105
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$1;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$1;-><init>(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mMediaEventlistener:Lcom/sec/sve/IImsMediaEventListener;

    .line 375
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mContext:Landroid/content/Context;

    .line 376
    new-instance v0, Lcom/sec/sve/SecVideoEngineManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mContext:Landroid/content/Context;

    new-instance v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$2;

    invoke-direct {v2, p0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$2;-><init>(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)V

    invoke-direct {v0, v1, v2}, Lcom/sec/sve/SecVideoEngineManager;-><init>(Landroid/content/Context;Lcom/sec/sve/SecVideoEngineManager$ConnectionListener;)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    .line 394
    return-void
.end method

.method static synthetic access$000(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    .line 35
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Lcom/sec/internal/ims/util/RegistrantList;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    .line 35
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mMediaEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    return-object v0
.end method

.method static synthetic access$1000(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    .line 35
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1100(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Lcom/sec/internal/ims/util/RegistrantList;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    .line 35
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mMediaEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    return-object v0
.end method

.method static synthetic access$1200(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    .line 35
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1300(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    .line 35
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1400(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    .line 35
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mStackIf:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    return-object v0
.end method

.method static synthetic access$1500(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    .line 35
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1600(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Lcom/sec/internal/ims/util/RegistrantList;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    .line 35
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mMediaEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    return-object v0
.end method

.method static synthetic access$1700(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Lcom/sec/internal/ims/util/RegistrantList;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    .line 35
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mMediaEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    return-object v0
.end method

.method static synthetic access$1800(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    .line 35
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1900(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Lcom/sec/internal/ims/util/RegistrantList;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    .line 35
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mMediaEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    return-object v0
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Lcom/sec/internal/ims/util/RegistrantList;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    .line 35
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mMediaEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    return-object v0
.end method

.method static synthetic access$2000(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    .line 35
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$2100(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Lcom/sec/internal/ims/util/RegistrantList;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    .line 35
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mMediaEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    return-object v0
.end method

.method static synthetic access$2200(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    .line 35
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$2300(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Lcom/sec/internal/ims/util/RegistrantList;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    .line 35
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mMediaEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    return-object v0
.end method

.method static synthetic access$2400(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    .line 35
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$2502(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;
    .param p1, "x1"    # Z

    .line 35
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveConnected:Z

    return p1
.end method

.method static synthetic access$2602(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;
    .param p1, "x1"    # Z

    .line 35
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveConnecting:Z

    return p1
.end method

.method static synthetic access$2700(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    .line 35
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Lcom/sec/internal/ims/util/RegistrantList;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    .line 35
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mMediaEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    return-object v0
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    .line 35
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$500(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    .line 35
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$600(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    .line 35
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$700(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Lcom/sec/internal/ims/util/RegistrantList;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    .line 35
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mMediaEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    return-object v0
.end method

.method static synthetic access$800(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    .line 35
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$900(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Lcom/sec/internal/ims/util/RegistrantList;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    .line 35
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mMediaEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    return-object v0
.end method

.method private connectToSve()V
    .locals 3

    .line 791
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SVE is not connected ? "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveConnected:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 792
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveConnected:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveConnecting:Z

    if-nez v0, :cond_0

    .line 793
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "connectToSve"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 794
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0}, Lcom/sec/sve/SecVideoEngineManager;->connectService()V

    .line 795
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveConnecting:Z

    .line 797
    :cond_0
    return-void
.end method

.method private getEmergencyUa(I)Lcom/sec/internal/ims/imsservice/UserAgent;
    .locals 2
    .param p1, "phoneId"    # I

    .line 591
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    .line 592
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 594
    .local v0, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    const/16 v1, 0xf

    invoke-virtual {v0, v1, p1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgentOnPdn(II)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v1

    return-object v1
.end method

.method private getUa(I)Lcom/sec/internal/ims/imsservice/UserAgent;
    .locals 3
    .param p1, "phoneId"    # I

    .line 548
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    .line 549
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 551
    .local v0, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    const-string v1, "mmtel-video"

    invoke-virtual {v0, v1, p1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgent(Ljava/lang/String;I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v1

    .line 553
    .local v1, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v1, :cond_0

    .line 554
    const-string/jumbo v2, "vs"

    invoke-virtual {v0, v2, p1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgent(Ljava/lang/String;I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v1

    .line 557
    :cond_0
    return-object v1
.end method

.method private getUaForMediaEvent(III)Lcom/sec/internal/ims/imsservice/UserAgent;
    .locals 2
    .param p1, "phoneId"    # I
    .param p2, "target"    # I
    .param p3, "eventType"    # I

    .line 575
    const/4 v0, 0x0

    .line 577
    .local v0, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    const/4 v1, 0x1

    if-ne p3, v1, :cond_2

    .line 578
    if-eqz p2, :cond_1

    if-ne p2, v1, :cond_0

    goto :goto_0

    .line 581
    :cond_0
    const-string v1, "mmtel-video"

    invoke-direct {p0, p1, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->getUaWithService(ILjava/lang/String;)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v0

    goto :goto_1

    .line 579
    :cond_1
    :goto_0
    const-string/jumbo v1, "vs"

    invoke-direct {p0, p1, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->getUaWithService(ILjava/lang/String;)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v0

    goto :goto_1

    .line 584
    :cond_2
    const-string v1, "mmtel"

    invoke-direct {p0, p1, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->getUaWithService(ILjava/lang/String;)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v0

    .line 587
    :goto_1
    return-object v0
.end method

.method private getUaWithService(ILjava/lang/String;)Lcom/sec/internal/ims/imsservice/UserAgent;
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "service"    # Ljava/lang/String;

    .line 561
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    .line 562
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 563
    .local v0, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    const/4 v1, 0x0

    .line 565
    .local v1, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    const/4 v2, -0x1

    if-eq p1, v2, :cond_0

    .line 566
    invoke-virtual {v0, p2, p1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgent(Ljava/lang/String;I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v1

    goto :goto_0

    .line 568
    :cond_0
    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgent(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v1

    .line 571
    :goto_0
    return-object v1
.end method

.method private onHoldVideoResponse(Lcom/sec/internal/ims/util/AsyncResult;)V
    .locals 3
    .param p1, "result"    # Lcom/sec/internal/ims/util/AsyncResult;

    .line 735
    iget-object v0, p1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CallResponse;

    .line 737
    .local v0, "response":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CallResponse;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CallResponse;->result()I

    move-result v1

    if-eqz v1, :cond_0

    .line 738
    new-instance v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;

    invoke-direct {v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;-><init>()V

    .line 739
    .local v1, "event":Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;
    iget-object v2, p1, Lcom/sec/internal/ims/util/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setSessionID(I)V

    .line 741
    sget-object v2, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_HOLD_FAILED:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 743
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mMediaEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 745
    .end local v1    # "event":Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;
    :cond_0
    return-void
.end method

.method private onModifyVideo(Lcom/sec/internal/ims/util/AsyncResult;)V
    .locals 7
    .param p1, "result"    # Lcom/sec/internal/ims/util/AsyncResult;

    .line 598
    iget-object v0, p1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ModifyVideoData;

    .line 599
    .local v0, "modifyData":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ModifyVideoData;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ModifyVideoData;->session()J

    move-result-wide v1

    long-to-int v1, v1

    .line 600
    .local v1, "sessionId":I
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ModifyVideoData;->direction()J

    move-result-wide v2

    long-to-int v2, v2

    .line 601
    .local v2, "direction":I
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ModifyVideoData;->isHeldCall()Z

    move-result v3

    .line 603
    .local v3, "isHeldCall":Z
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onModifyVideo() session: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", direction: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", isHoldCall: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 606
    new-instance v4, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;

    invoke-direct {v4}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;-><init>()V

    .line 607
    .local v4, "event":Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;
    invoke-virtual {v4, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setSessionID(I)V

    .line 609
    if-nez v2, :cond_0

    .line 610
    sget-object v5, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_HELD:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    goto :goto_0

    .line 612
    :cond_0
    sget-object v5, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_RESUMED:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 615
    :goto_0
    invoke-virtual {v4, v3}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setIsHeldCall(Z)V

    .line 617
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mMediaEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 618
    return-void
.end method

.method private onResumeVideoResponse(Lcom/sec/internal/ims/util/AsyncResult;)V
    .locals 3
    .param p1, "result"    # Lcom/sec/internal/ims/util/AsyncResult;

    .line 748
    iget-object v0, p1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CallResponse;

    .line 750
    .local v0, "response":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CallResponse;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CallResponse;->result()I

    move-result v1

    if-eqz v1, :cond_0

    .line 751
    new-instance v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;

    invoke-direct {v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;-><init>()V

    .line 752
    .local v1, "event":Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;
    iget-object v2, p1, Lcom/sec/internal/ims/util/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setSessionID(I)V

    .line 754
    sget-object v2, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_RESUME_FAILED:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 756
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mMediaEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 758
    .end local v1    # "event":Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;
    :cond_0
    return-void
.end method

.method private onSveConnected()V
    .locals 3

    .line 800
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveConnected:Z

    if-eqz v0, :cond_0

    .line 801
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->registerMediaEventListener()V

    .line 802
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    const/4 v1, 0x0

    const-string v2, ""

    invoke-virtual {v0, v1, v1, v1, v2}, Lcom/sec/sve/SecVideoEngineManager;->sveSendGeneralEvent(IIILjava/lang/String;)I

    .line 803
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0}, Lcom/sec/sve/SecVideoEngineManager;->saeTerminate()V

    .line 804
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    const/16 v1, 0x100

    invoke-virtual {v0, v1}, Lcom/sec/sve/SecVideoEngineManager;->sveGetCodecCapacity(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mHwSupportedVideoCodecList:Ljava/lang/String;

    .line 805
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onSveConnected hwSupportedVideoCodecList : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mHwSupportedVideoCodecList:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 807
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "SVE was not connected!!!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 809
    :goto_0
    return-void
.end method

.method private onVideoEvent(Lcom/sec/internal/ims/util/AsyncResult;)V
    .locals 9
    .param p1, "result"    # Lcom/sec/internal/ims/util/AsyncResult;

    .line 621
    iget-object v0, p1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/NotifyVideoEventData;

    .line 622
    .local v0, "videoEvent":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/NotifyVideoEventData;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/NotifyVideoEventData;->phoneId()J

    move-result-wide v1

    long-to-int v1, v1

    .line 623
    .local v1, "phoneId":I
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/NotifyVideoEventData;->session()J

    move-result-wide v2

    long-to-int v2, v2

    .line 624
    .local v2, "sessionId":I
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/NotifyVideoEventData;->event()J

    move-result-wide v3

    long-to-int v3, v3

    .line 625
    .local v3, "event":I
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/NotifyVideoEventData;->arg1()J

    move-result-wide v4

    long-to-int v4, v4

    .line 626
    .local v4, "arg1":I
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/NotifyVideoEventData;->arg2()J

    move-result-wide v5

    long-to-int v5, v5

    .line 628
    .local v5, "arg2":I
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "onVideoEvent() session: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ", event: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 630
    new-instance v6, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;

    invoke-direct {v6}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;-><init>()V

    .line 631
    .local v6, "me":Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;
    invoke-virtual {v6, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setPhoneId(I)V

    .line 632
    invoke-virtual {v6, v2}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setSessionID(I)V

    .line 634
    const/16 v7, 0x14

    if-eq v3, v7, :cond_6

    const/16 v7, 0x15

    if-eq v3, v7, :cond_5

    const/16 v7, 0x28

    if-eq v3, v7, :cond_4

    const/16 v7, 0x32

    if-eq v3, v7, :cond_3

    const/16 v7, 0x33

    if-eq v3, v7, :cond_2

    const/16 v7, 0x3c

    if-eq v3, v7, :cond_1

    const/16 v7, 0x3d

    if-eq v3, v7, :cond_0

    packed-switch v3, :pswitch_data_0

    packed-switch v3, :pswitch_data_1

    packed-switch v3, :pswitch_data_2

    goto/16 :goto_0

    .line 727
    :pswitch_0
    sget-object v7, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->EMOJI_STOP_FAILURE:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    goto/16 :goto_0

    .line 724
    :pswitch_1
    sget-object v7, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->EMOJI_STOP_SUCCESS:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 725
    goto/16 :goto_0

    .line 721
    :pswitch_2
    sget-object v7, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->EMOJI_START_FAILURE:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 722
    goto/16 :goto_0

    .line 718
    :pswitch_3
    sget-object v7, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->EMOJI_START_SUCCESS:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 719
    goto/16 :goto_0

    .line 666
    :pswitch_4
    sget-object v7, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_MAX_QUALITY:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 667
    goto/16 :goto_0

    .line 663
    :pswitch_5
    sget-object v7, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_VERYPOOR_QUALITY:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 664
    goto/16 :goto_0

    .line 660
    :pswitch_6
    sget-object v7, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_GOOD_QUALITY:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 661
    goto/16 :goto_0

    .line 657
    :pswitch_7
    sget-object v7, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_FAIR_QUALITY:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 658
    goto/16 :goto_0

    .line 654
    :pswitch_8
    sget-object v7, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_POOR_QUALITY:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 655
    goto/16 :goto_0

    .line 699
    :pswitch_9
    sget-object v7, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CAMERA_DISABLED_ERROR:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 700
    goto/16 :goto_0

    .line 694
    :pswitch_a
    invoke-virtual {v6, v4}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setWidth(I)V

    .line 695
    invoke-virtual {v6, v5}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setHeight(I)V

    .line 696
    sget-object v7, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CHANGE_PEER_DIMENSION:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 697
    goto/16 :goto_0

    .line 688
    :pswitch_b
    sget-object v7, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->NO_FAR_FRAME:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 689
    goto/16 :goto_0

    .line 651
    :pswitch_c
    sget-object v7, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CAMERA_SWITCH_FAIL:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 652
    goto/16 :goto_0

    .line 648
    :pswitch_d
    sget-object v7, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CAMERA_SWITCH_SUCCESS:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 649
    goto :goto_0

    .line 675
    :pswitch_e
    sget-object v7, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CAMERA_STOP_SUCCESS:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 676
    goto :goto_0

    .line 636
    :pswitch_f
    sget-object v7, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CAMERA_FIRST_FRAME_READY:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 637
    goto :goto_0

    .line 669
    :pswitch_10
    sget-object v7, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CAMERA_START_FAIL:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 670
    goto :goto_0

    .line 672
    :pswitch_11
    sget-object v7, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CAMERA_START_SUCCESS:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 673
    goto :goto_0

    .line 639
    :pswitch_12
    sget-object v7, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_AVAILABLE:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 640
    goto :goto_0

    .line 685
    :pswitch_13
    sget-object v7, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CAPTURE_FAILED:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 686
    goto :goto_0

    .line 680
    :pswitch_14
    sget-object v7, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CAPTURE_SUCCEEDED:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 681
    goto :goto_0

    .line 714
    :cond_0
    sget-object v7, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->RECORD_STOP_FAILURE:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 715
    invoke-virtual {v6, v3}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setVideoEvent(I)V

    .line 716
    goto :goto_0

    .line 710
    :cond_1
    sget-object v7, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->RECORD_STOP_SUCCESS:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 711
    invoke-virtual {v6, v3}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setVideoEvent(I)V

    .line 712
    goto :goto_0

    .line 706
    :cond_2
    sget-object v7, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->RECORD_START_FAILURE:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 707
    invoke-virtual {v6, v3}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setVideoEvent(I)V

    .line 708
    goto :goto_0

    .line 702
    :cond_3
    sget-object v7, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->RECORD_START_SUCCESS:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 703
    invoke-virtual {v6, v3}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setVideoEvent(I)V

    .line 704
    goto :goto_0

    .line 691
    :cond_4
    sget-object v7, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_ATTEMPTED:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 692
    goto :goto_0

    .line 645
    :cond_5
    sget-object v7, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_RTCP_TIMEOUT:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 646
    goto :goto_0

    .line 642
    :cond_6
    sget-object v7, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_RTP_TIMEOUT:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 643
    nop

    .line 731
    :goto_0
    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mMediaEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v7, v6}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 732
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_14
        :pswitch_13
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_14
        :pswitch_13
        :pswitch_b
        :pswitch_a
        :pswitch_9
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1e
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x46
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public bindToNetwork(Landroid/net/Network;)V
    .locals 3
    .param p1, "network"    # Landroid/net/Network;

    .line 543
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "bindToNetwork : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 544
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1}, Lcom/sec/sve/SecVideoEngineManager;->bindToNetwork(Landroid/net/Network;)V

    .line 545
    return-void
.end method

.method public deinitToneGenerator()V
    .locals 2

    .line 1240
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mToneGenerator:Landroid/media/ToneGenerator;

    if-eqz v0, :cond_0

    .line 1241
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "deinit ToneGenerator"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1242
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mToneGenerator:Landroid/media/ToneGenerator;

    invoke-virtual {v0}, Landroid/media/ToneGenerator;->release()V

    .line 1243
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mToneGenerator:Landroid/media/ToneGenerator;

    .line 1245
    :cond_0
    return-void
.end method

.method public getHwSupportedVideoCodecs(Ljava/lang/String;)Ljava/lang/String;
    .locals 12
    .param p1, "profileCodecs"    # Ljava/lang/String;

    .line 1493
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mHwSupportedVideoCodecList:Ljava/lang/String;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_3

    .line 1498
    :cond_0
    const-string v0, ","

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 1499
    .local v1, "profileList":[Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mHwSupportedVideoCodecList:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 1500
    .local v2, "supportedCodecList":[Ljava/lang/String;
    const-string v3, ""

    .line 1501
    .local v3, "filteredCodecs":Ljava/lang/String;
    array-length v4, v1

    const/4 v5, 0x0

    move-object v6, v3

    move v3, v5

    .end local v3    # "filteredCodecs":Ljava/lang/String;
    .local v6, "filteredCodecs":Ljava/lang/String;
    :goto_0
    if-ge v3, v4, :cond_4

    aget-object v7, v1, v3

    .line 1502
    .local v7, "profileCodec":Ljava/lang/String;
    array-length v8, v2

    move-object v9, v6

    move v6, v5

    .end local v6    # "filteredCodecs":Ljava/lang/String;
    .local v9, "filteredCodecs":Ljava/lang/String;
    :goto_1
    if-ge v6, v8, :cond_3

    aget-object v10, v2, v6

    .line 1503
    .local v10, "supportedCodec":Ljava/lang/String;
    invoke-virtual {v10, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_2

    .line 1504
    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_1

    .line 1505
    move-object v9, v7

    goto :goto_2

    .line 1507
    :cond_1
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 1502
    .end local v10    # "supportedCodec":Ljava/lang/String;
    :cond_2
    :goto_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 1501
    .end local v7    # "profileCodec":Ljava/lang/String;
    :cond_3
    add-int/lit8 v3, v3, 0x1

    move-object v6, v9

    goto :goto_0

    .line 1512
    .end local v9    # "filteredCodecs":Ljava/lang/String;
    .restart local v6    # "filteredCodecs":Ljava/lang/String;
    :cond_4
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getHwSupportedVideoCodecs filteredCodecs : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1513
    return-object v6

    .line 1494
    .end local v1    # "profileList":[Ljava/lang/String;
    .end local v2    # "supportedCodecList":[Ljava/lang/String;
    .end local v6    # "filteredCodecs":Ljava/lang/String;
    :cond_5
    :goto_3
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getHwSupportedVideoCodecs - fails to get HW supported codec"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1495
    return-object p1
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 2
    .param p1, "msg"    # Landroid/os/Message;

    .line 762
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0x6b

    if-eq v0, v1, :cond_5

    const/16 v1, 0x6c

    if-eq v0, v1, :cond_4

    const/16 v1, 0xc9

    if-eq v0, v1, :cond_3

    const/16 v1, 0xca

    if-eq v0, v1, :cond_2

    const/16 v1, 0x12c

    if-eq v0, v1, :cond_1

    const/16 v1, 0x12d

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 785
    :cond_0
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->onSveConnected()V

    goto :goto_0

    .line 781
    :cond_1
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->connectToSve()V

    .line 782
    goto :goto_0

    .line 777
    :cond_2
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->onResumeVideoResponse(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 778
    goto :goto_0

    .line 773
    :cond_3
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->onHoldVideoResponse(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 774
    goto :goto_0

    .line 769
    :cond_4
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->onVideoEvent(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 770
    goto :goto_0

    .line 765
    :cond_5
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->onModifyVideo(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 766
    nop

    .line 788
    :goto_0
    return-void
.end method

.method public holdVideo(II)V
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "sessionId"    # I

    .line 421
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "holdVideo: sessionId "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 423
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->getUa(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v0

    .line 424
    .local v0, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v0, :cond_0

    .line 425
    return-void

    .line 427
    :cond_0
    const/16 v1, 0xc9

    .line 428
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 427
    invoke-virtual {v0, p2, v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->holdVideo(ILandroid/os/Message;)V

    .line 429
    return-void
.end method

.method public init()V
    .locals 3

    .line 398
    invoke-super {p0}, Lcom/sec/internal/ims/imsservice/handler/MediaHandler;->init()V

    .line 400
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->getInstance()Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mStackIf:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    .line 402
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mStackIf:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    const/4 v1, 0x0

    const/16 v2, 0x6b

    invoke-virtual {v0, p0, v2, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->registerModifyVideoEvent(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 403
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mStackIf:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    const/16 v2, 0x6c

    invoke-virtual {v0, p0, v2, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->registerVideoEvent(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 405
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveConnected:Z

    .line 406
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveConnecting:Z

    .line 407
    const/16 v0, 0x12c

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->sendEmptyMessage(I)Z

    .line 409
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "RingBackToneThread"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mRingBackToneThread:Landroid/os/HandlerThread;

    .line 410
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mRingBackToneThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 411
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$RingBackToneHandler;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mRingBackToneThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$RingBackToneHandler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mRingBackToneHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$RingBackToneHandler;

    .line 412
    return-void
.end method

.method public initToneGenerator()V
    .locals 3

    .line 1232
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mToneGenerator:Landroid/media/ToneGenerator;

    if-nez v0, :cond_0

    .line 1233
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "init ToneGenerator"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1234
    new-instance v0, Landroid/media/ToneGenerator;

    const/16 v1, 0x8

    const/16 v2, 0x55

    invoke-direct {v0, v1, v2}, Landroid/media/ToneGenerator;-><init>(II)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mToneGenerator:Landroid/media/ToneGenerator;

    .line 1236
    :cond_0
    return-void
.end method

.method public isSupportingCameraMotor()Z
    .locals 4

    .line 1518
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0}, Lcom/sec/sve/SecVideoEngineManager;->isSupportingCameraMotor()Z

    move-result v0

    .line 1519
    .local v0, "cameraMotor":Z
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isSupportingCameraMotor : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1520
    return v0
.end method

.method public muteLocalRingBackTone()Z
    .locals 3

    .line 1371
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mRingBackToneHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$RingBackToneHandler;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$RingBackToneHandler;->isPlayingRingBackTone()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mRingBackToneHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$RingBackToneHandler;

    .line 1372
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$RingBackToneHandler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1377
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 1373
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mRingBackToneHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$RingBackToneHandler;

    const/4 v2, 0x3

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$RingBackToneHandler;->sendEmptyMessage(I)Z

    .line 1374
    return v1
.end method

.method public registerMediaEventListener()V
    .locals 2

    .line 1382
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mMediaEventlistener:Lcom/sec/sve/IImsMediaEventListener;

    invoke-virtual {v0, v1}, Lcom/sec/sve/SecVideoEngineManager;->registerForMediaEventListener(Lcom/sec/sve/IImsMediaEventListener;)V

    .line 1383
    return-void
.end method

.method public resumeVideo(II)V
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "sessionId"    # I

    .line 433
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "resumeVideo: sessionId "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 435
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->getUa(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v0

    .line 436
    .local v0, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v0, :cond_0

    .line 437
    return-void

    .line 439
    :cond_0
    const/16 v1, 0xca

    .line 440
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 439
    invoke-virtual {v0, p2, v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->resumeVideo(ILandroid/os/Message;)V

    .line 441
    return-void
.end method

.method public saeCreateChannel(IILjava/lang/String;ILjava/lang/String;IIILjava/lang/String;ZZ)I
    .locals 13
    .param p1, "channel"    # I
    .param p2, "mno"    # I
    .param p3, "localIp"    # Ljava/lang/String;
    .param p4, "localPort"    # I
    .param p5, "remoteIp"    # Ljava/lang/String;
    .param p6, "remotePort"    # I
    .param p7, "localRTCPPort"    # I
    .param p8, "remoteRTCPPort"    # I
    .param p9, "pdn"    # Ljava/lang/String;
    .param p10, "xqEnabled"    # Z
    .param p11, "ttyChannel"    # Z

    .line 838
    move-object v0, p0

    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    move v2, p1

    move v3, p2

    move-object/from16 v4, p3

    move/from16 v5, p4

    move-object/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move-object/from16 v10, p9

    move/from16 v11, p10

    move/from16 v12, p11

    invoke-virtual/range {v1 .. v12}, Lcom/sec/sve/SecVideoEngineManager;->saeCreateChannel(IILjava/lang/String;ILjava/lang/String;IIILjava/lang/String;ZZ)I

    move-result v1

    return v1
.end method

.method public saeDeleteChannel(I)I
    .locals 1
    .param p1, "channel"    # I

    .line 865
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1}, Lcom/sec/sve/SecVideoEngineManager;->saeDeleteChannel(I)I

    move-result v0

    return v0
.end method

.method public saeEnableSRTP(III[BI)I
    .locals 6
    .param p1, "channel"    # I
    .param p2, "direction"    # I
    .param p3, "profile"    # I
    .param p4, "key"    # [B
    .param p5, "keylen"    # I

    .line 880
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    move v1, p1

    move v2, p2

    move v3, p3

    move-object v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lcom/sec/sve/SecVideoEngineManager;->saeEnableSRTP(III[BI)I

    move-result v0

    return v0
.end method

.method public saeGetAudioRxTrackId(I)I
    .locals 1
    .param p1, "channel"    # I

    .line 925
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1}, Lcom/sec/sve/SecVideoEngineManager;->saeGetAudioRxTrackId(I)I

    move-result v0

    return v0
.end method

.method public saeGetLastPlayedVoiceTime(I)Ljava/lang/Object;
    .locals 1
    .param p1, "channel"    # I

    .line 905
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1}, Lcom/sec/sve/SecVideoEngineManager;->saeGetLastPlayedVoiceTime(I)Lcom/sec/sve/TimeInfo;

    move-result-object v0

    return-object v0
.end method

.method public saeGetVersion([BI)I
    .locals 1
    .param p1, "version"    # [B
    .param p2, "bufflen"    # I

    .line 920
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1, p2}, Lcom/sec/sve/SecVideoEngineManager;->saeGetVersion([BI)I

    move-result v0

    return v0
.end method

.method public saeHandleDtmf(IIII)I
    .locals 1
    .param p1, "channel"    # I
    .param p2, "code"    # I
    .param p3, "mode"    # I
    .param p4, "operation"    # I

    .line 870
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/sec/sve/SecVideoEngineManager;->saeHandleDtmf(IIII)I

    move-result v0

    return v0
.end method

.method public saeInitialize(III)V
    .locals 3
    .param p1, "convertedMno"    # I
    .param p2, "dtmfMode"    # I
    .param p3, "sas"    # I

    .line 814
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "saeInitialize convertedMno = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 816
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/sve/SecVideoEngineManager;->saeInitialize(III)V

    .line 817
    return-void
.end method

.method public saeModifyChannel(II)I
    .locals 1
    .param p1, "channel"    # I
    .param p2, "direction"    # I

    .line 860
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1, p2}, Lcom/sec/sve/SecVideoEngineManager;->saeModifyChannel(II)I

    move-result v0

    return v0
.end method

.method public saeSetAudioPath(II)I
    .locals 1
    .param p1, "dir_in"    # I
    .param p2, "dir_out"    # I

    .line 930
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1, p2}, Lcom/sec/sve/SecVideoEngineManager;->saeSetAudioPath(II)I

    move-result v0

    return v0
.end method

.method public saeSetCodecInfo(ILjava/lang/String;IIIIIIZIIIIICCCCCCIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .locals 33
    .param p1, "channel"    # I
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "type"    # I
    .param p4, "rx_type"    # I
    .param p5, "freq"    # I
    .param p6, "bitrate"    # I
    .param p7, "ptime"    # I
    .param p8, "maxptime"    # I
    .param p9, "octectAligned"    # Z
    .param p10, "mode_set"    # I
    .param p11, "nchannel"    # I
    .param p12, "dtxEnable"    # I
    .param p13, "red_level"    # I
    .param p14, "red_pt"    # I
    .param p15, "dtx"    # C
    .param p16, "dtxRecv"    # C
    .param p17, "hfOnly"    # C
    .param p18, "evsModeSwitch"    # C
    .param p19, "chSend"    # C
    .param p20, "chRecv"    # C
    .param p21, "chAwareRecv"    # I
    .param p22, "cmr"    # I
    .param p23, "brSendMin"    # Ljava/lang/String;
    .param p24, "brSendMax"    # Ljava/lang/String;
    .param p25, "brRecvMin"    # Ljava/lang/String;
    .param p26, "brRecvMax"    # Ljava/lang/String;
    .param p27, "sendBwRange"    # Ljava/lang/String;
    .param p28, "recvBwRange"    # Ljava/lang/String;
    .param p29, "defaultBr"    # Ljava/lang/String;
    .param p30, "defaultBw"    # Ljava/lang/String;

    move/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    move/from16 v11, p11

    move/from16 v12, p12

    move/from16 v13, p13

    move/from16 v14, p14

    move/from16 v15, p15

    move/from16 v16, p16

    move/from16 v17, p17

    move/from16 v18, p18

    move/from16 v19, p19

    move/from16 v20, p20

    move-object/from16 v23, p23

    move-object/from16 v24, p24

    move-object/from16 v25, p25

    move-object/from16 v26, p26

    move-object/from16 v27, p27

    move-object/from16 v28, p28

    move-object/from16 v29, p29

    move-object/from16 v30, p30

    .line 826
    move-object/from16 v0, p0

    move/from16 v31, v1

    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    move-object v0, v1

    move/from16 v1, p21

    move-object/from16 v32, v0

    int-to-short v0, v1

    move/from16 v21, v0

    move/from16 v0, p22

    int-to-short v1, v0

    move/from16 v22, v1

    move/from16 v1, v31

    move-object/from16 v0, v32

    invoke-virtual/range {v0 .. v30}, Lcom/sec/sve/SecVideoEngineManager;->saeSetCodecInfo(ILjava/lang/String;IIIIIIZIIIIICCCCCCIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public saeSetDtmfCodecInfo(IIIII)I
    .locals 6
    .param p1, "channel"    # I
    .param p2, "type"    # I
    .param p3, "rxtype"    # I
    .param p4, "bitrate"    # I
    .param p5, "inband"    # I

    .line 875
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lcom/sec/sve/SecVideoEngineManager;->saeSetDtmfCodecInfo(IIIII)I

    move-result v0

    return v0
.end method

.method public saeSetRtcpOnCall(III)I
    .locals 1
    .param p1, "channel"    # I
    .param p2, "rr"    # I
    .param p3, "rs"    # I

    .line 885
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/sve/SecVideoEngineManager;->saeSetRtcpOnCall(III)I

    move-result v0

    return v0
.end method

.method public saeSetRtcpTimeout(IJ)I
    .locals 1
    .param p1, "channel"    # I
    .param p2, "sec"    # J

    .line 895
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/sve/SecVideoEngineManager;->saeSetRtcpTimeout(IJ)I

    move-result v0

    return v0
.end method

.method public saeSetRtcpXr(IIIII[I)I
    .locals 7
    .param p1, "channel"    # I
    .param p2, "flag"    # I
    .param p3, "blocks"    # I
    .param p4, "statflags"    # I
    .param p5, "rttmode"    # I
    .param p6, "maxsizesInt"    # [I

    .line 900
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move-object v6, p6

    invoke-virtual/range {v0 .. v6}, Lcom/sec/sve/SecVideoEngineManager;->saeSetRtcpXr(IIIII[I)I

    move-result v0

    return v0
.end method

.method public saeSetRtpTimeout(IJ)I
    .locals 1
    .param p1, "channel"    # I
    .param p2, "sec"    # J

    .line 890
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/sve/SecVideoEngineManager;->saeSetRtpTimeout(IJ)I

    move-result v0

    return v0
.end method

.method public saeSetTOS(II)I
    .locals 1
    .param p1, "channel"    # I
    .param p2, "tos"    # I

    .line 915
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1, p2}, Lcom/sec/sve/SecVideoEngineManager;->saeSetTOS(II)I

    move-result v0

    return v0
.end method

.method public saeSetVoicePlayDelay(II)I
    .locals 1
    .param p1, "channel"    # I
    .param p2, "delayTime"    # I

    .line 910
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1, p2}, Lcom/sec/sve/SecVideoEngineManager;->saeSetVoicePlayDelay(II)I

    move-result v0

    return v0
.end method

.method public saeStartChannel(IIZ)I
    .locals 1
    .param p1, "channel"    # I
    .param p2, "direction"    # I
    .param p3, "enableIpv6"    # Z

    .line 844
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/sve/SecVideoEngineManager;->saeStartChannel(IIZ)I

    move-result v0

    return v0
.end method

.method public saeStartRecording(IIIZ)I
    .locals 1
    .param p1, "channel"    # I
    .param p2, "direction"    # I
    .param p3, "samplingRate"    # I
    .param p4, "isApVoice"    # Z

    .line 1040
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/sec/sve/SecVideoEngineManager;->saeStartRecording(IIIZ)I

    move-result v0

    return v0
.end method

.method public saeStopChannel(I)I
    .locals 1
    .param p1, "channel"    # I

    .line 855
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1}, Lcom/sec/sve/SecVideoEngineManager;->saeStopChannel(I)I

    move-result v0

    return v0
.end method

.method public saeStopRecording(IZ)I
    .locals 1
    .param p1, "channel"    # I
    .param p2, "isApVoice"    # Z

    .line 1045
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1, p2}, Lcom/sec/sve/SecVideoEngineManager;->saeStopRecording(IZ)I

    move-result v0

    return v0
.end method

.method public saeUpdateChannel(IILjava/lang/String;ILjava/lang/String;III)I
    .locals 10
    .param p1, "channel"    # I
    .param p2, "dir"    # I
    .param p3, "localIp"    # Ljava/lang/String;
    .param p4, "localPort"    # I
    .param p5, "remoteIp"    # Ljava/lang/String;
    .param p6, "remotePort"    # I
    .param p7, "localRTCPPort"    # I
    .param p8, "remoteRTCPPort"    # I

    .line 850
    move-object v0, p0

    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    move v2, p1

    move v3, p2

    move-object v4, p3

    move v5, p4

    move-object v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    invoke-virtual/range {v1 .. v9}, Lcom/sec/sve/SecVideoEngineManager;->saeUpdateChannel(IILjava/lang/String;ILjava/lang/String;III)I

    move-result v1

    return v1
.end method

.method public sendMediaEvent(IIII)V
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "target"    # I
    .param p3, "event"    # I
    .param p4, "eventType"    # I

    .line 1391
    invoke-direct {p0, p1, p2, p4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->getUaForMediaEvent(III)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v0

    .line 1393
    .local v0, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v0, :cond_0

    .line 1394
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "User Agent was empty!"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1395
    return-void

    .line 1398
    :cond_0
    invoke-virtual {v0, p2, p3, p4}, Lcom/sec/internal/ims/imsservice/UserAgent;->sendMediaEvent(III)V

    .line 1399
    return-void
.end method

.method public sendRtpStatsToStack(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$AudioRtpStats;)V
    .locals 1
    .param p1, "rtpStats"    # Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$AudioRtpStats;

    .line 416
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mStackIf:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRtpStatsToStack(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$AudioRtpStats;)V

    .line 417
    return-void
.end method

.method public sendStillImage(IZLjava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "sessionId"    # I
    .param p2, "enable"    # Z
    .param p3, "filePath"    # Ljava/lang/String;
    .param p4, "frameSize"    # Ljava/lang/String;

    .line 503
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/sec/sve/SecVideoEngineManager;->sendStillImage(IZLjava/lang/String;Ljava/lang/String;)V

    .line 504
    return-void
.end method

.method public setCamera(I)V
    .locals 0
    .param p1, "cameraId"    # I

    .line 494
    return-void
.end method

.method public setCameraEffect(I)V
    .locals 1
    .param p1, "value"    # I

    .line 508
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1}, Lcom/sec/sve/SecVideoEngineManager;->setCameraEffect(I)V

    .line 509
    return-void
.end method

.method public setDisplaySurface(Ljava/lang/Object;I)V
    .locals 3
    .param p1, "windowHandle"    # Ljava/lang/Object;
    .param p2, "color"    # I

    .line 467
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setDisplaySurface() color : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 468
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    move-object v1, p1

    check-cast v1, Landroid/view/Surface;

    invoke-virtual {v0, v1, p2}, Lcom/sec/sve/SecVideoEngineManager;->setDisplaySurface(Landroid/view/Surface;I)V

    .line 469
    return-void
.end method

.method public setOrientation(I)V
    .locals 1
    .param p1, "orientation"    # I

    .line 483
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1}, Lcom/sec/sve/SecVideoEngineManager;->setOrientation(I)V

    .line 484
    return-void
.end method

.method public setPreviewResolution(II)V
    .locals 1
    .param p1, "width"    # I
    .param p2, "height"    # I

    .line 456
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1, p2}, Lcom/sec/sve/SecVideoEngineManager;->setPreviewResolution(II)V

    .line 457
    return-void
.end method

.method public setPreviewSurface(Ljava/lang/Object;I)V
    .locals 3
    .param p1, "windowHandle"    # Ljava/lang/Object;
    .param p2, "color"    # I

    .line 461
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setPreviewSurface() color : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 462
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    move-object v1, p1

    check-cast v1, Landroid/view/Surface;

    invoke-virtual {v0, v1, p2}, Lcom/sec/sve/SecVideoEngineManager;->setPreviewSurface(Landroid/view/Surface;I)V

    .line 463
    return-void
.end method

.method public setZoom(F)V
    .locals 1
    .param p1, "value"    # F

    .line 488
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1}, Lcom/sec/sve/SecVideoEngineManager;->setZoom(F)V

    .line 489
    return-void
.end method

.method public sreCreateChannel(IIILjava/lang/String;ILjava/lang/String;IZZIILjava/lang/String;ZZ)I
    .locals 16
    .param p1, "phoneId"    # I
    .param p2, "sessionId"    # I
    .param p3, "mno"    # I
    .param p4, "localIp"    # Ljava/lang/String;
    .param p5, "localPort"    # I
    .param p6, "remoteIp"    # Ljava/lang/String;
    .param p7, "remotePort"    # I
    .param p8, "isIpv6"    # Z
    .param p9, "isMdmn"    # Z
    .param p10, "localRTCPPort"    # I
    .param p11, "remoteRTCPPort"    # I
    .param p12, "pdn"    # Ljava/lang/String;
    .param p13, "xqEnabled"    # Z
    .param p14, "ttyChannel"    # Z

    .line 1098
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    move/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move-object/from16 v5, p4

    move/from16 v6, p5

    move-object/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p10

    move/from16 v12, p11

    move-object/from16 v13, p12

    move/from16 v14, p13

    move/from16 v15, p14

    invoke-virtual/range {v1 .. v15}, Lcom/sec/sve/SecVideoEngineManager;->sreCreateChannel(IIILjava/lang/String;ILjava/lang/String;IZZIILjava/lang/String;ZZ)I

    move-result v1

    return v1
.end method

.method public sreCreateRelayChannel(II)I
    .locals 1
    .param p1, "lhs_stream"    # I
    .param p2, "rhs_stream"    # I

    .line 1120
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1, p2}, Lcom/sec/sve/SecVideoEngineManager;->sreCreateRelayChannel(II)I

    move-result v0

    return v0
.end method

.method public sreDeleteChannel(I)I
    .locals 1
    .param p1, "channel"    # I

    .line 1110
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1}, Lcom/sec/sve/SecVideoEngineManager;->sreDeleteChannel(I)I

    move-result v0

    return v0
.end method

.method public sreDeleteRelayChannel(I)I
    .locals 1
    .param p1, "channel"    # I

    .line 1125
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1}, Lcom/sec/sve/SecVideoEngineManager;->sreDeleteRelayChannel(I)I

    move-result v0

    return v0
.end method

.method public sreEnableSRTP(III[BI)I
    .locals 6
    .param p1, "channel"    # I
    .param p2, "direction"    # I
    .param p3, "profile"    # I
    .param p4, "key"    # [B
    .param p5, "keylen"    # I

    .line 1180
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    move v1, p1

    move v2, p2

    move v3, p3

    move-object v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lcom/sec/sve/SecVideoEngineManager;->sreEnableSRTP(III[BI)I

    move-result v0

    return v0
.end method

.method public sreGetChannelId(I)I
    .locals 1
    .param p1, "streamId"    # I

    .line 1226
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1}, Lcom/sec/sve/SecVideoEngineManager;->sreGetChannelId(I)I

    move-result v0

    return v0
.end method

.method public sreGetMdmn(I)Z
    .locals 1
    .param p1, "channel"    # I

    .line 1086
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1}, Lcom/sec/sve/SecVideoEngineManager;->sreGetMdmn(I)Z

    move-result v0

    return v0
.end method

.method public sreGetVersion()Ljava/lang/String;
    .locals 1

    .line 1076
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0}, Lcom/sec/sve/SecVideoEngineManager;->sreGetVersion()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public sreHoldRelayChannel(I)I
    .locals 1
    .param p1, "channel"    # I

    .line 1159
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1}, Lcom/sec/sve/SecVideoEngineManager;->sreHoldRelayChannel(I)I

    move-result v0

    return v0
.end method

.method public sreHoldRelaySession(I)I
    .locals 2
    .param p1, "sessionId"    # I

    .line 1140
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;

    invoke-direct {v0}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;-><init>()V

    .line 1141
    .local v0, "me":Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;
    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setRelayStreamEvent(I)V

    .line 1142
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setSessionID(I)V

    .line 1144
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mMediaEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 1145
    const/4 v1, 0x0

    return v1
.end method

.method public sreInitialize()V
    .locals 1

    .line 1071
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0}, Lcom/sec/sve/SecVideoEngineManager;->sreInitialize()V

    .line 1072
    return-void
.end method

.method public sreResumeRelayChannel(I)I
    .locals 1
    .param p1, "channel"    # I

    .line 1163
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1}, Lcom/sec/sve/SecVideoEngineManager;->sreResumeRelayChannel(I)I

    move-result v0

    return v0
.end method

.method public sreResumeRelaySession(I)I
    .locals 2
    .param p1, "sessionId"    # I

    .line 1150
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;

    invoke-direct {v0}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;-><init>()V

    .line 1151
    .local v0, "me":Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;
    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setRelayStreamEvent(I)V

    .line 1152
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setSessionID(I)V

    .line 1154
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mMediaEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 1155
    const/4 v1, 0x0

    return v1
.end method

.method public sreSetCodecInfo(ILjava/lang/String;IIIIIIZIIIIICCCCCCIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)I
    .locals 34
    .param p1, "channel"    # I
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "type"    # I
    .param p4, "rx_type"    # I
    .param p5, "freq"    # I
    .param p6, "bitrate"    # I
    .param p7, "ptime"    # I
    .param p8, "maxptime"    # I
    .param p9, "octectAligned"    # Z
    .param p10, "mode_set"    # I
    .param p11, "nchannel"    # I
    .param p12, "dtxEnable"    # I
    .param p13, "red_level"    # I
    .param p14, "red_pt"    # I
    .param p15, "dtx"    # C
    .param p16, "dtxRecv"    # C
    .param p17, "hfOnly"    # C
    .param p18, "evsModeSwitch"    # C
    .param p19, "chSend"    # C
    .param p20, "chRecv"    # C
    .param p21, "chAwareRecv"    # I
    .param p22, "cmr"    # I
    .param p23, "brSendMin"    # Ljava/lang/String;
    .param p24, "brSendMax"    # Ljava/lang/String;
    .param p25, "brRecvMin"    # Ljava/lang/String;
    .param p26, "brRecvMax"    # Ljava/lang/String;
    .param p27, "sendBwRange"    # Ljava/lang/String;
    .param p28, "recvBwRange"    # Ljava/lang/String;
    .param p29, "defaultBr"    # Ljava/lang/String;
    .param p30, "defaultBw"    # Ljava/lang/String;
    .param p31, "protocol"    # I

    move/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    move/from16 v11, p11

    move/from16 v12, p12

    move/from16 v13, p13

    move/from16 v14, p14

    move/from16 v15, p15

    move/from16 v16, p16

    move/from16 v17, p17

    move/from16 v18, p18

    move/from16 v19, p19

    move/from16 v20, p20

    move-object/from16 v23, p23

    move-object/from16 v24, p24

    move-object/from16 v25, p25

    move-object/from16 v26, p26

    move-object/from16 v27, p27

    move-object/from16 v28, p28

    move-object/from16 v29, p29

    move-object/from16 v30, p30

    move/from16 v31, p31

    .line 1211
    move-object/from16 v0, p0

    move/from16 v32, v1

    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    move-object v0, v1

    move/from16 v1, p21

    move-object/from16 v33, v0

    int-to-short v0, v1

    move/from16 v21, v0

    move/from16 v0, p22

    int-to-short v1, v0

    move/from16 v22, v1

    move/from16 v1, v32

    move-object/from16 v0, v33

    invoke-virtual/range {v0 .. v31}, Lcom/sec/sve/SecVideoEngineManager;->sreSetCodecInfo(ILjava/lang/String;IIIIIIZIIIIICCCCCCIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public sreSetConnection(ILjava/lang/String;ILjava/lang/String;IIII)I
    .locals 10
    .param p1, "channel"    # I
    .param p2, "localIp"    # Ljava/lang/String;
    .param p3, "localPort"    # I
    .param p4, "remoteIp"    # Ljava/lang/String;
    .param p5, "remotePort"    # I
    .param p6, "localRTCPPort"    # I
    .param p7, "remoteRTCPPort"    # I
    .param p8, "crbtType"    # I

    .line 1174
    move-object v0, p0

    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    move v2, p1

    move-object v3, p2

    move v4, p3

    move-object v5, p4

    move v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    invoke-virtual/range {v1 .. v9}, Lcom/sec/sve/SecVideoEngineManager;->sreSetConnection(ILjava/lang/String;ILjava/lang/String;IIII)I

    move-result v1

    return v1
.end method

.method public sreSetDtmfCodecInfo(IIIIII)I
    .locals 7
    .param p1, "phoneId"    # I
    .param p2, "channel"    # I
    .param p3, "type"    # I
    .param p4, "rxtype"    # I
    .param p5, "bitrate"    # I
    .param p6, "inband"    # I

    .line 1221
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    invoke-virtual/range {v0 .. v6}, Lcom/sec/sve/SecVideoEngineManager;->sreSetDtmfCodecInfo(IIIIII)I

    move-result v0

    return v0
.end method

.method public sreSetMdmn(IZ)I
    .locals 1
    .param p1, "channel"    # I
    .param p2, "isMdmn"    # Z

    .line 1081
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1, p2}, Lcom/sec/sve/SecVideoEngineManager;->sreSetMdmn(IZ)I

    move-result v0

    return v0
.end method

.method public sreSetNetId(IJ)I
    .locals 1
    .param p1, "channel"    # I
    .param p2, "netId"    # J

    .line 1091
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/sve/SecVideoEngineManager;->sreSetNetId(IJ)I

    move-result v0

    return v0
.end method

.method public sreSetRtcpOnCall(IIIII)I
    .locals 6
    .param p1, "channel"    # I
    .param p2, "rr"    # I
    .param p3, "rs"    # I
    .param p4, "rtpTimer"    # I
    .param p5, "rtcpTimer"    # I

    .line 1185
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lcom/sec/sve/SecVideoEngineManager;->sreSetRtcpOnCall(IIIII)I

    move-result v0

    return v0
.end method

.method public sreSetRtcpTimeout(II)I
    .locals 1
    .param p1, "channel"    # I
    .param p2, "sec"    # I

    .line 1195
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1, p2}, Lcom/sec/sve/SecVideoEngineManager;->sreSetRtcpTimeout(II)I

    move-result v0

    return v0
.end method

.method public sreSetRtcpXr(IIIII[I)I
    .locals 7
    .param p1, "channel"    # I
    .param p2, "flag"    # I
    .param p3, "blocks"    # I
    .param p4, "statflags"    # I
    .param p5, "rttmode"    # I
    .param p6, "maxsizesInt"    # [I

    .line 1200
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move-object v6, p6

    invoke-virtual/range {v0 .. v6}, Lcom/sec/sve/SecVideoEngineManager;->sreSetRtcpXr(IIIII[I)I

    move-result v0

    return v0
.end method

.method public sreSetRtpTimeout(II)I
    .locals 1
    .param p1, "channel"    # I
    .param p2, "sec"    # I

    .line 1190
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1, p2}, Lcom/sec/sve/SecVideoEngineManager;->sreSetRtpTimeout(II)I

    move-result v0

    return v0
.end method

.method public sreStartChannel(III)I
    .locals 1
    .param p1, "channel"    # I
    .param p2, "oldDirection"    # I
    .param p3, "newDirection"    # I

    .line 1105
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/sve/SecVideoEngineManager;->sreStartChannel(III)I

    move-result v0

    return v0
.end method

.method public sreStartRelayChannel(II)I
    .locals 1
    .param p1, "channel"    # I
    .param p2, "direction"    # I

    .line 1130
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1, p2}, Lcom/sec/sve/SecVideoEngineManager;->sreStartRelayChannel(II)I

    move-result v0

    return v0
.end method

.method public sreStopRelayChannel(I)I
    .locals 1
    .param p1, "channel"    # I

    .line 1135
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1}, Lcom/sec/sve/SecVideoEngineManager;->sreStopRelayChannel(I)I

    move-result v0

    return v0
.end method

.method public sreUpdateRelayChannel(II)I
    .locals 1
    .param p1, "channel"    # I
    .param p2, "stream"    # I

    .line 1168
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1, p2}, Lcom/sec/sve/SecVideoEngineManager;->sreUpdateRelayChannel(II)I

    move-result v0

    return v0
.end method

.method public sreUpdateStream(I)I
    .locals 1
    .param p1, "channel"    # I

    .line 1115
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1}, Lcom/sec/sve/SecVideoEngineManager;->sreUpdateStream(I)I

    move-result v0

    return v0
.end method

.method public startCamera(III)V
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "sessionId"    # I
    .param p3, "cameraId"    # I

    .line 446
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->getUa(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v0

    .line 447
    .local v0, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v0, :cond_0

    .line 448
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "startCamera: can\'t find UserAgent for mmtel-video."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 449
    return-void

    .line 451
    :cond_0
    invoke-virtual {v0, p2, p3}, Lcom/sec/internal/ims/imsservice/UserAgent;->startCamera(II)V

    .line 452
    return-void
.end method

.method public startEmoji(IILjava/lang/String;)V
    .locals 1
    .param p1, "phoneId"    # I
    .param p2, "sessionId"    # I
    .param p3, "emojiInfo"    # Ljava/lang/String;

    .line 533
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p3}, Lcom/sec/sve/SecVideoEngineManager;->startEmoji(Ljava/lang/String;)V

    .line 534
    return-void
.end method

.method public startLocalRingBackTone(III)I
    .locals 3
    .param p1, "streamType"    # I
    .param p2, "volume"    # I
    .param p3, "toneType"    # I

    .line 1354
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "start RBT with st"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " v-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " tt-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1355
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mRingBackToneHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$RingBackToneHandler;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$RingBackToneHandler;->setRingBackToneData(III)V

    .line 1357
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mRingBackToneHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$RingBackToneHandler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$RingBackToneHandler;->sendEmptyMessage(I)Z

    .line 1359
    const/4 v0, 0x0

    return v0
.end method

.method public startRecord(IILjava/lang/String;)V
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "sessionId"    # I
    .param p3, "filePath"    # Ljava/lang/String;

    .line 513
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->getUa(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v0

    .line 514
    .local v0, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v0, :cond_0

    .line 515
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "startRecord: can\'t find UserAgent for mmtel-video."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 516
    return-void

    .line 518
    :cond_0
    invoke-virtual {v0, p2, p3}, Lcom/sec/internal/ims/imsservice/UserAgent;->startRecord(ILjava/lang/String;)V

    .line 519
    return-void
.end method

.method public steCreateChannel(ILjava/lang/String;ILjava/lang/String;IIILjava/lang/String;ZZ)I
    .locals 12
    .param p1, "mno"    # I
    .param p2, "localIp"    # Ljava/lang/String;
    .param p3, "localPort"    # I
    .param p4, "remoteIp"    # Ljava/lang/String;
    .param p5, "remotePort"    # I
    .param p6, "localRTCPPort"    # I
    .param p7, "remoteRTCPPort"    # I
    .param p8, "pdn"    # Ljava/lang/String;
    .param p9, "xqEnabled"    # Z
    .param p10, "ttyChannel"    # Z

    .line 1426
    move-object v0, p0

    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    move v2, p1

    move-object v3, p2

    move v4, p3

    move-object/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move-object/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p10

    invoke-virtual/range {v1 .. v11}, Lcom/sec/sve/SecVideoEngineManager;->steCreateChannel(ILjava/lang/String;ILjava/lang/String;IIILjava/lang/String;ZZ)I

    move-result v1

    return v1
.end method

.method public steDeleteChannel(I)I
    .locals 1
    .param p1, "channel"    # I

    .line 1442
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1}, Lcom/sec/sve/SecVideoEngineManager;->steDeleteChannel(I)I

    move-result v0

    return v0
.end method

.method public steEnableSRTP(III[BI)I
    .locals 6
    .param p1, "channel"    # I
    .param p2, "direction"    # I
    .param p3, "profile"    # I
    .param p4, "key"    # [B
    .param p5, "keylen"    # I

    .line 1483
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    move v1, p1

    move v2, p2

    move v3, p3

    move-object v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lcom/sec/sve/SecVideoEngineManager;->steEnableSRTP(III[BI)I

    move-result v0

    return v0
.end method

.method public steInitialize()V
    .locals 1

    .line 1404
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0}, Lcom/sec/sve/SecVideoEngineManager;->steInitialize()V

    .line 1405
    return-void
.end method

.method public steModifyChannel(II)I
    .locals 1
    .param p1, "channel"    # I
    .param p2, "direction"    # I

    .line 1453
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1, p2}, Lcom/sec/sve/SecVideoEngineManager;->steModifyChannel(II)I

    move-result v0

    return v0
.end method

.method public steSendText(ILjava/lang/String;I)I
    .locals 1
    .param p1, "channel"    # I
    .param p2, "text"    # Ljava/lang/String;
    .param p3, "len"    # I

    .line 1468
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/sve/SecVideoEngineManager;->steSendText(ILjava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public steSetCallOptions(IZ)I
    .locals 1
    .param p1, "channel"    # I
    .param p2, "isRtcpOnCall"    # Z

    .line 1473
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1, p2}, Lcom/sec/sve/SecVideoEngineManager;->steSetCallOptions(IZ)I

    move-result v0

    return v0
.end method

.method public steSetCodecInfo(ILjava/lang/String;IIIIIIZIIIIICCCCCCIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .locals 33
    .param p1, "channel"    # I
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "type"    # I
    .param p4, "rx_type"    # I
    .param p5, "freq"    # I
    .param p6, "bitrate"    # I
    .param p7, "ptime"    # I
    .param p8, "maxptime"    # I
    .param p9, "octectAligned"    # Z
    .param p10, "mode_set"    # I
    .param p11, "nchannel"    # I
    .param p12, "dtxEnable"    # I
    .param p13, "red_level"    # I
    .param p14, "red_pt"    # I
    .param p15, "dtx"    # C
    .param p16, "dtxRecv"    # C
    .param p17, "hfOnly"    # C
    .param p18, "evsModeSwitch"    # C
    .param p19, "chSend"    # C
    .param p20, "chRecv"    # C
    .param p21, "chAwareRecv"    # I
    .param p22, "cmr"    # I
    .param p23, "brSendMin"    # Ljava/lang/String;
    .param p24, "brSendMax"    # Ljava/lang/String;
    .param p25, "brRecvMin"    # Ljava/lang/String;
    .param p26, "brRecvMax"    # Ljava/lang/String;
    .param p27, "sendBwRange"    # Ljava/lang/String;
    .param p28, "recvBwRange"    # Ljava/lang/String;
    .param p29, "defaultBr"    # Ljava/lang/String;
    .param p30, "defaultBw"    # Ljava/lang/String;

    move/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    move/from16 v11, p11

    move/from16 v12, p12

    move/from16 v13, p13

    move/from16 v14, p14

    move/from16 v15, p15

    move/from16 v16, p16

    move/from16 v17, p17

    move/from16 v18, p18

    move/from16 v19, p19

    move/from16 v20, p20

    move-object/from16 v23, p23

    move-object/from16 v24, p24

    move-object/from16 v25, p25

    move-object/from16 v26, p26

    move-object/from16 v27, p27

    move-object/from16 v28, p28

    move-object/from16 v29, p29

    move-object/from16 v30, p30

    .line 1414
    move-object/from16 v0, p0

    move/from16 v31, v1

    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    move-object v0, v1

    move/from16 v1, p21

    move-object/from16 v32, v0

    int-to-short v0, v1

    move/from16 v21, v0

    move/from16 v0, p22

    int-to-short v1, v0

    move/from16 v22, v1

    move/from16 v1, v31

    move-object/from16 v0, v32

    invoke-virtual/range {v0 .. v30}, Lcom/sec/sve/SecVideoEngineManager;->steSetCodecInfo(ILjava/lang/String;IIIIIIZIIIIICCCCCCIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public steSetNetId(II)I
    .locals 1
    .param p1, "channel"    # I
    .param p2, "netId"    # I

    .line 1458
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1, p2}, Lcom/sec/sve/SecVideoEngineManager;->steSetNetId(II)I

    move-result v0

    return v0
.end method

.method public steSetRtcpOnCall(III)I
    .locals 1
    .param p1, "channel"    # I
    .param p2, "rr"    # I
    .param p3, "rs"    # I

    .line 1488
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/sve/SecVideoEngineManager;->steSetRtcpOnCall(III)I

    move-result v0

    return v0
.end method

.method public steSetRtcpTimeout(IJ)I
    .locals 1
    .param p1, "channel"    # I
    .param p2, "sec"    # J

    .line 1478
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/sve/SecVideoEngineManager;->steSetRtcpTimeout(IJ)I

    move-result v0

    return v0
.end method

.method public steSetSessionId(II)I
    .locals 1
    .param p1, "channel"    # I
    .param p2, "sessionId"    # I

    .line 1463
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1, p2}, Lcom/sec/sve/SecVideoEngineManager;->steSetSessionId(II)I

    move-result v0

    return v0
.end method

.method public steStartChannel(IIZ)I
    .locals 1
    .param p1, "channel"    # I
    .param p2, "direction"    # I
    .param p3, "enableIpv6"    # Z

    .line 1432
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/sve/SecVideoEngineManager;->steStartChannel(IIZ)I

    move-result v0

    return v0
.end method

.method public steStopChannel(I)I
    .locals 1
    .param p1, "channel"    # I

    .line 1437
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1}, Lcom/sec/sve/SecVideoEngineManager;->steStopChannel(I)I

    move-result v0

    return v0
.end method

.method public steUpdateChannel(IILjava/lang/String;ILjava/lang/String;III)I
    .locals 10
    .param p1, "channel"    # I
    .param p2, "dir"    # I
    .param p3, "localIp"    # Ljava/lang/String;
    .param p4, "localPort"    # I
    .param p5, "remoteIp"    # Ljava/lang/String;
    .param p6, "remotePort"    # I
    .param p7, "localRTCPPort"    # I
    .param p8, "remoteRTCPPort"    # I

    .line 1448
    move-object v0, p0

    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    move v2, p1

    move v3, p2

    move-object v4, p3

    move v5, p4

    move-object v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    invoke-virtual/range {v1 .. v9}, Lcom/sec/sve/SecVideoEngineManager;->steUpdateChannel(IILjava/lang/String;ILjava/lang/String;III)I

    move-result v1

    return v1
.end method

.method public stopCamera(I)V
    .locals 3
    .param p1, "phoneId"    # I

    .line 473
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->getUa(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v0

    .line 474
    .local v0, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v0, :cond_0

    .line 475
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "stopCamera: can\'t find UserAgent for mmtel-video."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 476
    return-void

    .line 478
    :cond_0
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->stopCamera()V

    .line 479
    return-void
.end method

.method public stopEmoji(II)V
    .locals 1
    .param p1, "phoneId"    # I
    .param p2, "sessionId"    # I

    .line 538
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0}, Lcom/sec/sve/SecVideoEngineManager;->stopEmoji()V

    .line 539
    return-void
.end method

.method public stopLocalRingBackTone()I
    .locals 2

    .line 1364
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mRingBackToneHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$RingBackToneHandler;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$RingBackToneHandler;->sendEmptyMessage(I)Z

    .line 1366
    const/4 v0, 0x0

    return v0
.end method

.method public stopRecord(II)V
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "sessionId"    # I

    .line 523
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->getUa(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v0

    .line 524
    .local v0, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v0, :cond_0

    .line 525
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "stopRecord: can\'t find UserAgent for mmtel-video."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 526
    return-void

    .line 528
    :cond_0
    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/imsservice/UserAgent;->stopRecord(I)V

    .line 529
    return-void
.end method

.method public sveCreateChannel()I
    .locals 1

    .line 936
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0}, Lcom/sec/sve/SecVideoEngineManager;->sveCreateChannel()I

    move-result v0

    return v0
.end method

.method public sveGetCodecCapacity(I)Ljava/lang/String;
    .locals 1
    .param p1, "codecMaxLen"    # I

    .line 1005
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1}, Lcom/sec/sve/SecVideoEngineManager;->sveGetCodecCapacity(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public sveGetLastPlayedVideoTime(I)Ljava/lang/Object;
    .locals 1
    .param p1, "sessionId"    # I

    .line 1001
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1}, Lcom/sec/sve/SecVideoEngineManager;->sveGetLastPlayedVideoTime(I)Lcom/sec/sve/TimeInfo;

    move-result-object v0

    return-object v0
.end method

.method public sveGetRtcpTimeInfo(I)Ljava/lang/Object;
    .locals 1
    .param p1, "sessionId"    # I

    .line 1025
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1}, Lcom/sec/sve/SecVideoEngineManager;->sveGetRtcpTimeInfo(I)Lcom/sec/sve/TimeInfo;

    move-result-object v0

    return-object v0
.end method

.method public sveRecorderCreate(ILjava/lang/String;IILjava/lang/String;I)I
    .locals 7
    .param p1, "sessionId"    # I
    .param p2, "filename"    # Ljava/lang/String;
    .param p3, "audioId"    # I
    .param p4, "audioSampleRate"    # I
    .param p5, "audioCodec"    # Ljava/lang/String;
    .param p6, "videoId"    # I

    .line 1051
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    move v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    move v6, p6

    invoke-virtual/range {v0 .. v6}, Lcom/sec/sve/SecVideoEngineManager;->sveRecorderCreate(ILjava/lang/String;IILjava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public sveRecorderDelete(I)I
    .locals 1
    .param p1, "sessionId"    # I

    .line 1056
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1}, Lcom/sec/sve/SecVideoEngineManager;->sveRecorderDelete(I)I

    move-result v0

    return v0
.end method

.method public sveRecorderStart(I)I
    .locals 1
    .param p1, "sessionId"    # I

    .line 1061
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1}, Lcom/sec/sve/SecVideoEngineManager;->sveRecorderStart(I)I

    move-result v0

    return v0
.end method

.method public sveRecorderStop(IZ)I
    .locals 1
    .param p1, "sessionId"    # I
    .param p2, "saveFile"    # Z

    .line 1066
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1, p2}, Lcom/sec/sve/SecVideoEngineManager;->sveRecorderStop(IZ)I

    move-result v0

    return v0
.end method

.method public sveSendGeneralEvent(IIILjava/lang/String;)I
    .locals 1
    .param p1, "event"    # I
    .param p2, "arg1"    # I
    .param p3, "arg2"    # I
    .param p4, "arg3"    # Ljava/lang/String;

    .line 1020
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/sec/sve/SecVideoEngineManager;->sveSendGeneralEvent(IIILjava/lang/String;)I

    move-result v0

    return v0
.end method

.method public sveSetCodecInfo(IIIIIILjava/lang/String;IIIIIZIZIIIII[B[B[BIII)I
    .locals 28
    .param p1, "channel"    # I
    .param p2, "as"    # I
    .param p3, "rs"    # I
    .param p4, "rr"    # I
    .param p5, "recvCodecPT"    # I
    .param p6, "sendCodecPT"    # I
    .param p7, "name"    # Ljava/lang/String;
    .param p8, "dir"    # I
    .param p9, "width"    # I
    .param p10, "height"    # I
    .param p11, "frameRate"    # I
    .param p12, "maxBitrate"    # I
    .param p13, "enableAVPF"    # Z
    .param p14, "supportAVPFType"    # I
    .param p15, "enableOrientation"    # Z
    .param p16, "CVOGranularity"    # I
    .param p17, "H264Profile"    # I
    .param p18, "H264Level"    # I
    .param p19, "H264ConstraintInfo"    # I
    .param p20, "H264PackMode"    # I
    .param p21, "sps"    # [B
    .param p22, "pps"    # [B
    .param p23, "vps"    # [B
    .param p24, "spsLen"    # I
    .param p25, "ppsLen"    # I
    .param p26, "vpsLen"    # I

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move-object/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    move/from16 v11, p11

    move/from16 v12, p12

    move/from16 v13, p13

    move/from16 v14, p14

    move/from16 v15, p15

    move/from16 v16, p16

    move/from16 v17, p17

    move/from16 v18, p18

    move/from16 v19, p19

    move/from16 v20, p20

    move-object/from16 v21, p21

    move-object/from16 v22, p22

    move-object/from16 v23, p23

    move/from16 v24, p24

    move/from16 v25, p25

    move/from16 v26, p26

    .line 962
    move-object/from16 v0, p0

    move/from16 v27, v1

    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    move-object v0, v1

    move/from16 v1, v27

    invoke-virtual/range {v0 .. v26}, Lcom/sec/sve/SecVideoEngineManager;->sveSetCodecInfo(IIIIIILjava/lang/String;IIIIIZIZIIIII[B[B[BIII)I

    move-result v0

    return v0
.end method

.method public sveSetConnection(ILjava/lang/String;ILjava/lang/String;IIII)I
    .locals 10
    .param p1, "channel"    # I
    .param p2, "localIp"    # Ljava/lang/String;
    .param p3, "localPort"    # I
    .param p4, "remoteIp"    # Ljava/lang/String;
    .param p5, "remotePort"    # I
    .param p6, "localRTCPPort"    # I
    .param p7, "remoteRTCPPort"    # I
    .param p8, "crbtType"    # I

    .line 952
    move-object v0, p0

    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    move v2, p1

    move-object v3, p2

    move v4, p3

    move-object v5, p4

    move v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    invoke-virtual/range {v1 .. v9}, Lcom/sec/sve/SecVideoEngineManager;->sveSetConnection(ILjava/lang/String;ILjava/lang/String;IIII)I

    move-result v1

    return v1
.end method

.method public sveSetHeldInfo(IZZ)I
    .locals 1
    .param p1, "sessionId"    # I
    .param p2, "isLocal"    # Z
    .param p3, "isHeld"    # Z

    .line 996
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/sve/SecVideoEngineManager;->sveSetHeldInfo(IZZ)I

    move-result v0

    return v0
.end method

.method public sveSetMediaConfig(IZIZIII)I
    .locals 8
    .param p1, "sessionId"    # I
    .param p2, "timeOutOnBoth"    # Z
    .param p3, "rtpTimeout"    # I
    .param p4, "rtpKeepAlive"    # Z
    .param p5, "rtcpTimeout"    # I
    .param p6, "mtuSize"    # I
    .param p7, "mno"    # I

    .line 981
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    move v7, p7

    invoke-virtual/range {v0 .. v7}, Lcom/sec/sve/SecVideoEngineManager;->sveSetMediaConfig(IZIZIII)I

    move-result v0

    return v0
.end method

.method public sveSetNetworkQoS(IIII)I
    .locals 1
    .param p1, "sessionId"    # I
    .param p2, "ul_bler"    # I
    .param p3, "dl_bler"    # I
    .param p4, "grant"    # I

    .line 1015
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/sec/sve/SecVideoEngineManager;->sveSetNetworkQoS(IIII)I

    move-result v0

    return v0
.end method

.method public sveSetSRTPParams(ILjava/lang/String;[BIIIILjava/lang/String;[BIIII)I
    .locals 15
    .param p1, "sessionId"    # I
    .param p2, "offerSuite"    # Ljava/lang/String;
    .param p3, "aucTagKeyLocal"    # [B
    .param p4, "sendKeySize"    # I
    .param p5, "ucTagKeyLenLocal"    # I
    .param p6, "uiTimetoLiveLocal"    # I
    .param p7, "uiMKILocal"    # I
    .param p8, "answerSuite"    # Ljava/lang/String;
    .param p9, "aucTagKeyRemote"    # [B
    .param p10, "recvKeySize"    # I
    .param p11, "ucTagKeyLenRemote"    # I
    .param p12, "uiTimetoLiveRemote"    # I
    .param p13, "uiMKIRemote"    # I

    .line 974
    move-object v0, p0

    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    move/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    move/from16 v11, p10

    move/from16 v12, p11

    move/from16 v13, p12

    move/from16 v14, p13

    invoke-virtual/range {v1 .. v14}, Lcom/sec/sve/SecVideoEngineManager;->sveSetSRTPParams(ILjava/lang/String;[BIIIILjava/lang/String;[BIIII)I

    move-result v1

    return v1
.end method

.method public sveSetVideoPlayDelay(II)I
    .locals 1
    .param p1, "sessionId"    # I
    .param p2, "delayTime"    # I

    .line 1010
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1, p2}, Lcom/sec/sve/SecVideoEngineManager;->sveSetVideoPlayDelay(II)I

    move-result v0

    return v0
.end method

.method public sveStartCamera(II)I
    .locals 1
    .param p1, "sessionId"    # I
    .param p2, "cameraId"    # I

    .line 986
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1, p2}, Lcom/sec/sve/SecVideoEngineManager;->sveStartCamera(II)I

    move-result v0

    return v0
.end method

.method public sveStartChannel(III)I
    .locals 1
    .param p1, "channel"    # I
    .param p2, "oldDirection"    # I
    .param p3, "newDirection"    # I

    .line 941
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/sve/SecVideoEngineManager;->sveStartChannel(III)I

    move-result v0

    return v0
.end method

.method public sveStartRecording(II)I
    .locals 1
    .param p1, "sessionId"    # I
    .param p2, "direction"    # I

    .line 1030
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1, p2}, Lcom/sec/sve/SecVideoEngineManager;->sveStartRecording(II)I

    move-result v0

    return v0
.end method

.method public sveStopCamera()I
    .locals 1

    .line 991
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0}, Lcom/sec/sve/SecVideoEngineManager;->sveStopCamera()I

    move-result v0

    return v0
.end method

.method public sveStopChannel(I)I
    .locals 1
    .param p1, "channel"    # I

    .line 946
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1}, Lcom/sec/sve/SecVideoEngineManager;->sveStopChannel(I)I

    move-result v0

    return v0
.end method

.method public sveStopRecording(I)I
    .locals 1
    .param p1, "sessionId"    # I

    .line 1035
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0, p1}, Lcom/sec/sve/SecVideoEngineManager;->sveStopRecording(I)I

    move-result v0

    return v0
.end method

.method public switchCamera()V
    .locals 1

    .line 498
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0}, Lcom/sec/sve/SecVideoEngineManager;->switchCamera()V

    .line 499
    return-void
.end method

.method public triggerTone(ZII)V
    .locals 3
    .param p1, "isStart"    # Z
    .param p2, "tone"    # I
    .param p3, "duration"    # I

    .line 1249
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mToneGenerator:Landroid/media/ToneGenerator;

    if-nez v0, :cond_0

    .line 1250
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "ToneGenerator was not initialized"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1251
    return-void

    .line 1254
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Tone #"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_1

    const-string v2, " start"

    goto :goto_0

    :cond_1
    const-string/jumbo v2, "stop"

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1256
    if-ltz p2, :cond_2

    const/16 v0, 0xf

    if-le p2, v0, :cond_3

    .line 1257
    :cond_2
    const/4 p2, 0x0

    .line 1260
    :cond_3
    if-eqz p1, :cond_4

    .line 1261
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mToneGenerator:Landroid/media/ToneGenerator;

    invoke-virtual {v0, p2, p3}, Landroid/media/ToneGenerator;->startTone(II)Z

    goto :goto_1

    .line 1263
    :cond_4
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mToneGenerator:Landroid/media/ToneGenerator;

    invoke-virtual {v0}, Landroid/media/ToneGenerator;->stopTone()V

    .line 1265
    :goto_1
    return-void
.end method

.method public unregisterMediaEventListener()V
    .locals 2

    .line 1386
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->mMediaEventlistener:Lcom/sec/sve/IImsMediaEventListener;

    invoke-virtual {v0, v1}, Lcom/sec/sve/SecVideoEngineManager;->unregisterForMediaEventListener(Lcom/sec/sve/IImsMediaEventListener;)V

    .line 1387
    return-void
.end method
