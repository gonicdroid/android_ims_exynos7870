.class final Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
.super Ljava/lang/Object;
.source "ResipImHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ImSession"
.end annotation


# instance fields
.field private mAcceptCallback:Landroid/os/Message;

.field private mAddParticipantsCallbacks:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/os/Message;",
            ">;"
        }
    .end annotation
.end field

.field private mChangeGCAliasCallbacks:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/os/Message;",
            ">;"
        }
    .end annotation
.end field

.field private mChangeGCIconCallbacks:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/os/Message;",
            ">;"
        }
    .end annotation
.end field

.field private mChangeGCLeaderCallbacks:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/os/Message;",
            ">;"
        }
    .end annotation
.end field

.field private mChangeGCSubjectCallbacks:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/os/Message;",
            ">;"
        }
    .end annotation
.end field

.field private mChatId:Ljava/lang/String;

.field private mFirstMessageCallback:Landroid/os/Message;

.field private mIsSnF:Z

.field private mRejectCallback:Landroid/os/Message;

.field private mRemoveParticipantsCallbacks:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/os/Message;",
            ">;"
        }
    .end annotation
.end field

.field private mSendMessageCallbacks:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/os/Message;",
            ">;"
        }
    .end annotation
.end field

.field private mSessionHandle:Ljava/lang/Integer;

.field private mStartCallback:Landroid/os/Message;

.field private mStartProvisionalCallback:Landroid/os/Message;

.field private mStartSyncCallback:Landroid/os/Message;

.field private mStopParams:Lcom/sec/internal/ims/im/event/StopImSessionParams;

.field private final mUaHandle:I


# direct methods
.method private constructor <init>(IZI)V
    .locals 7
    .param p1, "handle"    # I
    .param p2, "isSnf"    # Z
    .param p3, "uaHandle"    # I

    .line 456
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move v5, p2

    move v6, p3

    invoke-direct/range {v0 .. v6}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;-><init>(Ljava/lang/String;Landroid/os/Message;Landroid/os/Message;Landroid/os/Message;ZI)V

    .line 457
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->mSessionHandle:Ljava/lang/Integer;

    .line 458
    return-void
.end method

.method synthetic constructor <init>(IZILcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$1;)V
    .locals 0
    .param p1, "x0"    # I
    .param p2, "x1"    # Z
    .param p3, "x2"    # I
    .param p4, "x3"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$1;

    .line 417
    invoke-direct {p0, p1, p2, p3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;-><init>(IZI)V

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Landroid/os/Message;Landroid/os/Message;Landroid/os/Message;ZI)V
    .locals 1
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "startCallback"    # Landroid/os/Message;
    .param p3, "startSyncCallback"    # Landroid/os/Message;
    .param p4, "startProvisionalCallback"    # Landroid/os/Message;
    .param p5, "isSnF"    # Z
    .param p6, "uaHandle"    # I

    .line 446
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 432
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->mChangeGCLeaderCallbacks:Ljava/util/Map;

    .line 433
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->mChangeGCSubjectCallbacks:Ljava/util/Map;

    .line 434
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->mChangeGCAliasCallbacks:Ljava/util/Map;

    .line 435
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->mChangeGCIconCallbacks:Ljava/util/Map;

    .line 436
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->mAddParticipantsCallbacks:Ljava/util/Map;

    .line 437
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->mRemoveParticipantsCallbacks:Ljava/util/Map;

    .line 439
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->mSendMessageCallbacks:Ljava/util/Map;

    .line 447
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->mChatId:Ljava/lang/String;

    .line 448
    iput-object p2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->mStartCallback:Landroid/os/Message;

    .line 449
    iput-object p3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->mStartSyncCallback:Landroid/os/Message;

    .line 450
    iput-object p4, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->mStartProvisionalCallback:Landroid/os/Message;

    .line 451
    iput-boolean p5, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->mIsSnF:Z

    .line 452
    iput p6, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->mUaHandle:I

    .line 453
    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;Landroid/os/Message;Landroid/os/Message;Landroid/os/Message;ZILcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$1;)V
    .locals 0
    .param p1, "x0"    # Ljava/lang/String;
    .param p2, "x1"    # Landroid/os/Message;
    .param p3, "x2"    # Landroid/os/Message;
    .param p4, "x3"    # Landroid/os/Message;
    .param p5, "x4"    # Z
    .param p6, "x5"    # I
    .param p7, "x6"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$1;

    .line 417
    invoke-direct/range {p0 .. p6}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;-><init>(Ljava/lang/String;Landroid/os/Message;Landroid/os/Message;Landroid/os/Message;ZI)V

    return-void
.end method

.method static synthetic access$2300(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Landroid/os/Message;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 417
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->mFirstMessageCallback:Landroid/os/Message;

    return-object v0
.end method

.method static synthetic access$2302(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;Landroid/os/Message;)Landroid/os/Message;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    .param p1, "x1"    # Landroid/os/Message;

    .line 417
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->mFirstMessageCallback:Landroid/os/Message;

    return-object p1
.end method

.method static synthetic access$2400(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/lang/Integer;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 417
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->mSessionHandle:Ljava/lang/Integer;

    return-object v0
.end method

.method static synthetic access$2402(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;Ljava/lang/Integer;)Ljava/lang/Integer;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    .param p1, "x1"    # Ljava/lang/Integer;

    .line 417
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->mSessionHandle:Ljava/lang/Integer;

    return-object p1
.end method

.method static synthetic access$2500(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Landroid/os/Message;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 417
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->mStartSyncCallback:Landroid/os/Message;

    return-object v0
.end method

.method static synthetic access$2502(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;Landroid/os/Message;)Landroid/os/Message;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    .param p1, "x1"    # Landroid/os/Message;

    .line 417
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->mStartSyncCallback:Landroid/os/Message;

    return-object p1
.end method

.method static synthetic access$2600(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Landroid/os/Message;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 417
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->mStartProvisionalCallback:Landroid/os/Message;

    return-object v0
.end method

.method static synthetic access$2602(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;Landroid/os/Message;)Landroid/os/Message;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    .param p1, "x1"    # Landroid/os/Message;

    .line 417
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->mStartProvisionalCallback:Landroid/os/Message;

    return-object p1
.end method

.method static synthetic access$2700(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Landroid/os/Message;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 417
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->mStartCallback:Landroid/os/Message;

    return-object v0
.end method

.method static synthetic access$2702(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;Landroid/os/Message;)Landroid/os/Message;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    .param p1, "x1"    # Landroid/os/Message;

    .line 417
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->mStartCallback:Landroid/os/Message;

    return-object p1
.end method

.method static synthetic access$2800(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 417
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->mChatId:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$2802(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 417
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->mChatId:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$2900(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Landroid/os/Message;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 417
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->mAcceptCallback:Landroid/os/Message;

    return-object v0
.end method

.method static synthetic access$2902(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;Landroid/os/Message;)Landroid/os/Message;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    .param p1, "x1"    # Landroid/os/Message;

    .line 417
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->mAcceptCallback:Landroid/os/Message;

    return-object p1
.end method

.method static synthetic access$3002(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    .param p1, "x1"    # Z

    .line 417
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->mIsSnF:Z

    return p1
.end method

.method static synthetic access$3100(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 417
    iget v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->mUaHandle:I

    return v0
.end method

.method static synthetic access$3200(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Landroid/os/Message;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 417
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->mRejectCallback:Landroid/os/Message;

    return-object v0
.end method

.method static synthetic access$3202(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;Landroid/os/Message;)Landroid/os/Message;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    .param p1, "x1"    # Landroid/os/Message;

    .line 417
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->mRejectCallback:Landroid/os/Message;

    return-object p1
.end method

.method static synthetic access$3300(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Lcom/sec/internal/ims/im/event/StopImSessionParams;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 417
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->mStopParams:Lcom/sec/internal/ims/im/event/StopImSessionParams;

    return-object v0
.end method

.method static synthetic access$3302(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;Lcom/sec/internal/ims/im/event/StopImSessionParams;)Lcom/sec/internal/ims/im/event/StopImSessionParams;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    .param p1, "x1"    # Lcom/sec/internal/ims/im/event/StopImSessionParams;

    .line 417
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->mStopParams:Lcom/sec/internal/ims/im/event/StopImSessionParams;

    return-object p1
.end method

.method static synthetic access$3400(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/util/Map;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 417
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->mSendMessageCallbacks:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$3500(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;Ljava/lang/String;)Landroid/os/Message;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 417
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->findAndRemoveCallback(Ljava/lang/String;)Landroid/os/Message;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$3600(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/util/Map;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 417
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->mAddParticipantsCallbacks:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$3700(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/util/Map;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 417
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->mRemoveParticipantsCallbacks:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$3800(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/util/Map;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 417
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->mChangeGCLeaderCallbacks:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$3900(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/util/Map;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 417
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->mChangeGCSubjectCallbacks:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$4000(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/util/Map;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 417
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->mChangeGCIconCallbacks:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$4100(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/util/Map;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 417
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->mChangeGCAliasCallbacks:Ljava/util/Map;

    return-object v0
.end method

.method private findAndRemoveCallback(Ljava/lang/String;)Landroid/os/Message;
    .locals 2
    .param p1, "id"    # Ljava/lang/String;

    .line 461
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->mSendMessageCallbacks:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Message;

    .line 462
    .local v0, "callBack":Landroid/os/Message;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->mSendMessageCallbacks:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 463
    return-object v0
.end method
