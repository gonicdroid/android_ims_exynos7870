.class public Lcom/sec/internal/ims/csh/ImageShareModule;
.super Lcom/sec/internal/ims/csh/CshModuleBase;
.source "ImageShareModule.java"


# static fields
.field private static final EVENT_INCOMING_SESSION:I = 0x2

.field private static final EVENT_SESSION_ESTABLISHED:I = 0x3

.field private static final EVENT_TRANSFER_COMPLETE:I = 0x4

.field private static final EVENT_TRANSFER_FAILED:I = 0x6

.field private static final EVENT_TRANSFER_PROGRESS:I = 0x5

.field private static LOG_TAG:Ljava/lang/String;

.field public static final NAME:Ljava/lang/String;


# instance fields
.field private mActiveCallLists:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;",
            ">;>;"
        }
    .end annotation
.end field

.field private mCallPhoneId:I

.field private mHasImageShareSupport:[Z

.field private mImageShareSwitchOn:Z

.field private mImsService:Lcom/sec/internal/ims/csh/IIshServiceInterface;

.field private mIshTranslation:Lcom/sec/internal/ims/csh/IshTranslation;

.field private mMaxSize:[J

.field private mRegistrationId:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 68
    const-class v0, Lcom/sec/internal/ims/csh/ImageShareModule;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/csh/ImageShareModule;->NAME:Ljava/lang/String;

    .line 69
    const-class v0, Lcom/sec/internal/ims/csh/ImageShareModule;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/csh/ImageShareModule;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;)V
    .locals 2
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;

    .line 89
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/csh/CshModuleBase;-><init>(Landroid/os/Looper;Landroid/content/Context;)V

    .line 74
    const/4 v0, 0x2

    new-array v1, v0, [J

    fill-array-data v1, :array_0

    iput-object v1, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mMaxSize:[J

    .line 75
    new-array v0, v0, [Z

    fill-array-data v0, :array_1

    iput-object v0, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mHasImageShareSupport:[Z

    .line 76
    const/4 v0, -0x1

    iput v0, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mRegistrationId:I

    .line 77
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mImageShareSwitchOn:Z

    .line 78
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mCallPhoneId:I

    .line 79
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mActiveCallLists:Ljava/util/Map;

    .line 90
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getInstance()Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getIshHandler()Lcom/sec/internal/ims/csh/IIshServiceInterface;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mImsService:Lcom/sec/internal/ims/csh/IIshServiceInterface;

    .line 91
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mImsService:Lcom/sec/internal/ims/csh/IIshServiceInterface;

    invoke-static {v0}, Lcom/sec/internal/ims/csh/CshCache;->getInstance(Lcom/sec/internal/ims/csh/IIshServiceInterface;)Lcom/sec/internal/ims/csh/CshCache;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mCache:Lcom/sec/internal/ims/csh/CshCache;

    .line 92
    new-instance v0, Lcom/sec/internal/ims/csh/IshTranslation;

    iget-object v1, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1, p0}, Lcom/sec/internal/ims/csh/IshTranslation;-><init>(Landroid/content/Context;Lcom/sec/internal/ims/csh/ImageShareModule;)V

    iput-object v0, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mIshTranslation:Lcom/sec/internal/ims/csh/IshTranslation;

    .line 93
    return-void

    :array_0
    .array-data 8
        0x0
        0x0
    .end array-data

    :array_1
    .array-data 1
        0x0t
        0x0t
    .end array-data
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 67
    sget-object v0, Lcom/sec/internal/ims/csh/ImageShareModule;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/csh/ImageShareModule;)Lcom/sec/internal/ims/csh/IshTranslation;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/ImageShareModule;

    .line 67
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mIshTranslation:Lcom/sec/internal/ims/csh/IshTranslation;

    return-object v0
.end method

.method private disableIshFeature()V
    .locals 3

    .line 478
    sget-object v0, Lcom/sec/internal/ims/csh/ImageShareModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "disableIshFeature"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 480
    const-string v0, "CapabilityDiscoveryModule"

    invoke-static {v0, p0}, Lcom/sec/internal/ims/util/ModuleChannel;->createChannel(Ljava/lang/String;Landroid/os/Handler;)Lcom/sec/internal/ims/util/ModuleChannel;

    move-result-object v0

    .line 481
    .local v0, "chan":Lcom/sec/internal/ims/util/ModuleChannel;
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_ISH:I

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/ModuleChannel;->disableFeature(J)V

    .line 482
    return-void
.end method

.method private getCall(Ljava/util/List;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    .locals 3
    .param p2, "number"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;"
        }
    .end annotation

    .line 238
    .local p1, "activeCalls":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;>;"
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;

    .line 239
    .local v1, "call":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    iget-object v2, v1, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->mNumber:Ljava/lang/String;

    invoke-static {v2, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 240
    return-object v1

    .line 242
    .end local v1    # "call":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    :cond_0
    goto :goto_0

    .line 243
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method private ishReasonTranslator(Lcom/sec/internal/ims/csh/CshErrorReason;)I
    .locals 2
    .param p1, "value"    # Lcom/sec/internal/ims/csh/CshErrorReason;

    .line 485
    sget-object v0, Lcom/sec/internal/ims/csh/ImageShareModule$3;->$SwitchMap$com$sec$internal$ims$csh$CshErrorReason:[I

    invoke-virtual {p1}, Lcom/sec/internal/ims/csh/CshErrorReason;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 514
    const/16 v0, 0x9

    return v0

    .line 509
    :pswitch_0
    const/16 v0, 0xc

    return v0

    .line 506
    :pswitch_1
    const/4 v0, 0x6

    return v0

    .line 502
    :pswitch_2
    const/4 v0, 0x3

    return v0

    .line 494
    :pswitch_3
    const/4 v0, 0x4

    return v0

    .line 488
    :pswitch_4
    const/16 v0, 0xa

    return v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_4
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
        :pswitch_0
    .end packed-switch
.end method

.method private readConfig(I)V
    .locals 6
    .param p1, "phoneId"    # I

    .line 554
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mHasImageShareSupport:[Z

    iget-object v1, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mContext:Landroid/content/Context;

    .line 555
    const-string v2, "isAuth"

    invoke-static {v2, p1}, Lcom/sec/internal/ims/config/ImsUtil;->getPathWithPhoneId(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    .line 554
    invoke-static {v1, v2, v4}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->readBoolParam(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    aput-boolean v1, v0, p1

    .line 556
    sget-object v0, Lcom/sec/internal/ims/csh/ImageShareModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "readConfig: ImageShare enable "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mHasImageShareSupport:[Z

    aget-boolean v2, v2, p1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 557
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mMaxSize:[J

    iget-object v1, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mContext:Landroid/content/Context;

    .line 558
    const-string v2, "maxsizeimageshare"

    invoke-static {v2, p1}, Lcom/sec/internal/ims/config/ImsUtil;->getPathWithPhoneId(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 557
    invoke-static {v1, v2, v4}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->readIntParam(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    int-to-long v1, v1

    aput-wide v1, v0, p1

    .line 559
    sget-object v0, Lcom/sec/internal/ims/csh/ImageShareModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "readConfig: ImageShare Max size "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mMaxSize:[J

    aget-wide v4, v2, p1

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 560
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 561
    .local v0, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    .line 563
    .local v1, "mMno":Lcom/sec/internal/ims/util/Mno;
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->SPRINT:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v2, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mHasImageShareSupport:[Z

    aget-boolean v2, v2, p1

    if-eqz v2, :cond_0

    .line 564
    sget-object v2, Lcom/sec/internal/ims/csh/ImageShareModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v4, "readconfig: isauth true but forced disable for SPRINT"

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 565
    invoke-direct {p0}, Lcom/sec/internal/ims/csh/ImageShareModule;->disableIshFeature()V

    .line 566
    iget-object v2, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mHasImageShareSupport:[Z

    aput-boolean v3, v2, p1

    .line 568
    :cond_0
    return-void
.end method

.method private updateFeatures(I)V
    .locals 4
    .param p1, "phoneId"    # I

    .line 598
    sget-object v0, Lcom/sec/internal/ims/csh/ImageShareModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updateFeatures: phoneId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 599
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/csh/ImageShareModule;->readConfig(I)V

    .line 601
    sget-object v0, Lcom/sec/internal/ims/csh/ImageShareModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updateFeatures: ImageShareSupport = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mHasImageShareSupport:[Z

    aget-boolean v2, v2, p1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 602
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mContext:Landroid/content/Context;

    const-string/jumbo v1, "rcs"

    invoke-static {v0, v1, p1}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 605
    .local v0, "isRcsEnabled":Z
    :goto_0
    iget-object v2, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mHasImageShareSupport:[Z

    aget-boolean v2, v2, p1

    if-eqz v2, :cond_1

    if-eqz v0, :cond_1

    iget-object v2, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mContext:Landroid/content/Context;

    .line 606
    const-string v3, "is"

    invoke-static {v2, v3, p1}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    if-ne v2, v1, :cond_1

    .line 607
    iget-object v1, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mEnabledFeatures:[J

    sget v2, Lcom/sec/ims/options/Capabilities;->FEATURE_ISH:I

    int-to-long v2, v2

    aput-wide v2, v1, p1

    goto :goto_1

    .line 609
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/csh/ImageShareModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "updateFeatures: RCS is disabled."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 610
    iget-object v1, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mEnabledFeatures:[J

    const-wide/16 v2, 0x0

    aput-wide v2, v1, p1

    .line 612
    :goto_1
    return-void
.end method


# virtual methods
.method public acceptShare(J)V
    .locals 4
    .param p1, "sharedId"    # J

    .line 281
    sget-object v0, Lcom/sec/internal/ims/csh/ImageShareModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "acceptShare sharedId "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 282
    invoke-virtual {p0, p1, p2}, Lcom/sec/internal/ims/csh/ImageShareModule;->getSession(J)Lcom/sec/internal/ims/csh/ImageShare;

    move-result-object v0

    .line 283
    .local v0, "session":Lcom/sec/internal/ims/csh/ImageShare;
    if-eqz v0, :cond_1

    .line 284
    invoke-virtual {v0}, Lcom/sec/internal/ims/csh/ImageShare;->getFileSize()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/StorageEnvironment;->isSdCardStateFine(J)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 285
    invoke-virtual {v0}, Lcom/sec/internal/ims/csh/ImageShare;->acceptIncomingSession()V

    goto :goto_0

    .line 287
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/csh/ImageShareModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Not enough memory, pre-reject"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 288
    invoke-virtual {v0}, Lcom/sec/internal/ims/csh/ImageShare;->incomingSessionPreReject()V

    goto :goto_0

    .line 291
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/csh/ImageShareModule;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Detected illegal share id passed from intent. Was "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 292
    iget-object v1, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mIshTranslation:Lcom/sec/internal/ims/csh/IshTranslation;

    invoke-virtual {v1}, Lcom/sec/internal/ims/csh/IshTranslation;->broadcastCommunicationError()V

    .line 294
    :goto_0
    return-void
.end method

.method public cancelShare(J)V
    .locals 4
    .param p1, "sharedId"    # J

    .line 297
    sget-object v0, Lcom/sec/internal/ims/csh/ImageShareModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "cancelShare sharedId "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 298
    invoke-virtual {p0, p1, p2}, Lcom/sec/internal/ims/csh/ImageShareModule;->getSession(J)Lcom/sec/internal/ims/csh/ImageShare;

    move-result-object v0

    .line 299
    .local v0, "session":Lcom/sec/internal/ims/csh/ImageShare;
    if-eqz v0, :cond_0

    .line 300
    invoke-virtual {v0}, Lcom/sec/internal/ims/csh/ImageShare;->cancelByLocalSession()V

    goto :goto_0

    .line 302
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/csh/ImageShareModule;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Detected illegal share id passed from intent. Was "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 303
    iget-object v1, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mIshTranslation:Lcom/sec/internal/ims/csh/IshTranslation;

    invoke-virtual {v1}, Lcom/sec/internal/ims/csh/IshTranslation;->broadcastCommunicationError()V

    .line 305
    :goto_0
    return-void
.end method

.method public createShare(Lcom/sec/ims/util/ImsUri;Ljava/lang/String;)Ljava/util/concurrent/Future;
    .locals 2
    .param p1, "contactUri"    # Lcom/sec/ims/util/ImsUri;
    .param p2, "filePath"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/ims/util/ImsUri;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/concurrent/Future<",
            "Lcom/sec/internal/ims/csh/ImageShare;",
            ">;"
        }
    .end annotation

    .line 259
    new-instance v0, Ljava/util/concurrent/FutureTask;

    new-instance v1, Lcom/sec/internal/ims/csh/ImageShareModule$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/sec/internal/ims/csh/ImageShareModule$1;-><init>(Lcom/sec/internal/ims/csh/ImageShareModule;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    .line 276
    .local v0, "future":Ljava/util/concurrent/FutureTask;, "Ljava/util/concurrent/FutureTask<Lcom/sec/internal/ims/csh/ImageShare;>;"
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/csh/ImageShareModule;->post(Ljava/lang/Runnable;)Z

    .line 277
    return-object v0
.end method

.method public getImsRegistration()Lcom/sec/ims/ImsRegistration;
    .locals 2

    .line 590
    iget v0, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mRegistrationId:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 591
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    iget v1, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mRegistrationId:I

    .line 592
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getRegistrationInfo(I)Lcom/sec/ims/ImsRegistration;

    move-result-object v0

    .line 591
    return-object v0

    .line 594
    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getMaxSize()J
    .locals 2

    .line 247
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mMaxSize:[J

    iget v1, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mCallPhoneId:I

    aget-wide v0, v0, v1

    return-wide v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 97
    sget-object v0, Lcom/sec/internal/ims/csh/ImageShareModule;->NAME:Ljava/lang/String;

    return-object v0
.end method

.method public getServicesRequiring()[Ljava/lang/String;
    .locals 1

    .line 102
    const-string v0, "is"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getSession(J)Lcom/sec/internal/ims/csh/IContentShare;
    .locals 0

    .line 67
    invoke-virtual {p0, p1, p2}, Lcom/sec/internal/ims/csh/ImageShareModule;->getSession(J)Lcom/sec/internal/ims/csh/ImageShare;

    move-result-object p1

    return-object p1
.end method

.method public getSession(J)Lcom/sec/internal/ims/csh/ImageShare;
    .locals 4
    .param p1, "sharedId"    # J

    .line 310
    :try_start_0
    invoke-super {p0, p1, p2}, Lcom/sec/internal/ims/csh/CshModuleBase;->getSession(J)Lcom/sec/internal/ims/csh/IContentShare;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/csh/ImageShare;
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    .line 311
    .local v0, "session":Lcom/sec/internal/ims/csh/ImageShare;
    return-object v0

    .line 312
    .end local v0    # "session":Lcom/sec/internal/ims/csh/ImageShare;
    :catch_0
    move-exception v0

    .line 313
    .local v0, "e":Ljava/lang/ClassCastException;
    sget-object v1, Lcom/sec/internal/ims/csh/ImageShareModule;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " is not Image Share"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 315
    .end local v0    # "e":Ljava/lang/ClassCastException;
    const/4 v0, 0x0

    return-object v0
.end method

.method public getWarnSize()J
    .locals 2

    .line 252
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public handleIntent(Landroid/content/Intent;)V
    .locals 1
    .param p1, "intent"    # Landroid/content/Intent;

    .line 550
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mIshTranslation:Lcom/sec/internal/ims/csh/IshTranslation;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/csh/IshTranslation;->handleIntent(Landroid/content/Intent;)V

    .line 551
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 2
    .param p1, "msg"    # Landroid/os/Message;

    .line 519
    invoke-super {p0, p1}, Lcom/sec/internal/ims/csh/CshModuleBase;->handleMessage(Landroid/os/Message;)V

    .line 522
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_4

    const/4 v1, 0x3

    if-eq v0, v1, :cond_3

    const/4 v1, 0x4

    if-eq v0, v1, :cond_2

    const/4 v1, 0x5

    if-eq v0, v1, :cond_1

    const/4 v1, 0x6

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 540
    :cond_0
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    .line 541
    .local v0, "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v1, v0, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/csh/event/IshTransferFailedEvent;

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/csh/ImageShareModule;->ishTransferFailedEvent(Lcom/sec/internal/ims/csh/event/IshTransferFailedEvent;)V

    .line 542
    goto :goto_0

    .line 536
    .end local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    :cond_1
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    .line 537
    .restart local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v1, v0, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/csh/event/IshTransferProgressEvent;

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/csh/ImageShareModule;->ishTransferProgressEvent(Lcom/sec/internal/ims/csh/event/IshTransferProgressEvent;)V

    .line 538
    goto :goto_0

    .line 532
    .end local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    :cond_2
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    .line 533
    .restart local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v1, v0, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/csh/event/IshTransferCompleteEvent;

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/csh/ImageShareModule;->ishTransferCompleteEvent(Lcom/sec/internal/ims/csh/event/IshTransferCompleteEvent;)V

    .line 534
    goto :goto_0

    .line 528
    .end local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    :cond_3
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    .line 529
    .restart local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v1, v0, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/csh/event/IshSessionEstablishedEvent;

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/csh/ImageShareModule;->ishSessionEstablishedEvent(Lcom/sec/internal/ims/csh/event/IshSessionEstablishedEvent;)V

    .line 530
    goto :goto_0

    .line 524
    .end local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    :cond_4
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    .line 525
    .restart local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v1, v0, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/csh/event/IshIncomingSessionEvent;

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/csh/ImageShareModule;->ishIncomingSessionEvent(Lcom/sec/internal/ims/csh/event/IshIncomingSessionEvent;)V

    .line 526
    nop

    .line 546
    .end local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    :goto_0
    return-void
.end method

.method public ishCancelFailed(I)V
    .locals 7
    .param p1, "sessionId"    # I

    .line 380
    sget-object v0, Lcom/sec/internal/ims/csh/ImageShareModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ishCancelFailed sessionId : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 381
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mCache:Lcom/sec/internal/ims/csh/CshCache;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/csh/CshCache;->getSession(I)Lcom/sec/internal/ims/csh/IContentShare;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/csh/ImageShare;

    .line 383
    .local v0, "session":Lcom/sec/internal/ims/csh/ImageShare;
    if-eqz v0, :cond_0

    .line 384
    invoke-virtual {v0}, Lcom/sec/internal/ims/csh/ImageShare;->sessionFailed()V

    .line 385
    iget-object v1, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mIshTranslation:Lcom/sec/internal/ims/csh/IshTranslation;

    iget-object v2, v0, Lcom/sec/internal/ims/csh/ImageShare;->mContent:Lcom/sec/internal/ims/csh/CshInfo;

    iget-wide v2, v2, Lcom/sec/internal/ims/csh/CshInfo;->shareId:J

    iget-object v4, v0, Lcom/sec/internal/ims/csh/ImageShare;->mContent:Lcom/sec/internal/ims/csh/CshInfo;

    iget-object v4, v4, Lcom/sec/internal/ims/csh/CshInfo;->shareContactUri:Lcom/sec/ims/util/ImsUri;

    iget-object v5, v0, Lcom/sec/internal/ims/csh/ImageShare;->mContent:Lcom/sec/internal/ims/csh/CshInfo;

    iget v5, v5, Lcom/sec/internal/ims/csh/CshInfo;->shareDirection:I

    const/16 v6, 0xc

    invoke-virtual/range {v1 .. v6}, Lcom/sec/internal/ims/csh/IshTranslation;->broadcastCanceled(JLcom/sec/ims/util/ImsUri;II)V

    .line 388
    sget-object v1, Lcom/sec/internal/ims/csh/ImageShareModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "ishCancelFailed broadcast finished"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 390
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/csh/ImageShareModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Already removed session"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 392
    :goto_0
    return-void
.end method

.method public ishIncomingSessionEvent(Lcom/sec/internal/ims/csh/event/IshIncomingSessionEvent;)V
    .locals 7
    .param p1, "event"    # Lcom/sec/internal/ims/csh/event/IshIncomingSessionEvent;

    .line 437
    iget v0, p1, Lcom/sec/internal/ims/csh/event/IshIncomingSessionEvent;->mSessionId:I

    .line 438
    .local v0, "sessionId":I
    iget-object v1, p1, Lcom/sec/internal/ims/csh/event/IshIncomingSessionEvent;->mRemoteUri:Lcom/sec/ims/util/ImsUri;

    .line 439
    .local v1, "remoteUri":Lcom/sec/ims/util/ImsUri;
    iget-object v2, p1, Lcom/sec/internal/ims/csh/event/IshIncomingSessionEvent;->mUserAlias:Ljava/lang/String;

    .line 440
    .local v2, "userAlias":Ljava/lang/String;
    iget-object v3, p1, Lcom/sec/internal/ims/csh/event/IshIncomingSessionEvent;->mFt:Lcom/sec/internal/ims/csh/IshFileTransfer;

    .line 441
    .local v3, "ft":Lcom/sec/internal/ims/csh/IshFileTransfer;
    sget-object v4, Lcom/sec/internal/ims/csh/ImageShareModule;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onIshIncomingSessionEvent( #"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ","

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 442
    invoke-static {v2}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "): Enter"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 441
    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 444
    invoke-virtual {v3}, Lcom/sec/internal/ims/csh/IshFileTransfer;->getMimeType()Ljava/lang/String;

    move-result-object v4

    .line 445
    .local v4, "contentType":Ljava/lang/String;
    const-string v5, "application/samsungrcssos"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 446
    sget-object v5, Lcom/sec/internal/ims/csh/ImageShareModule;->LOG_TAG:Ljava/lang/String;

    const-string v6, "Skipping OpenAPI incoming session message"

    invoke-static {v5, v6}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 447
    return-void

    .line 449
    :cond_0
    new-instance v5, Lcom/sec/internal/ims/csh/ImageShareModule$2;

    invoke-direct {v5, p0, v0, v1, v3}, Lcom/sec/internal/ims/csh/ImageShareModule$2;-><init>(Lcom/sec/internal/ims/csh/ImageShareModule;ILcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/csh/IshFileTransfer;)V

    invoke-virtual {p0, v5}, Lcom/sec/internal/ims/csh/ImageShareModule;->post(Ljava/lang/Runnable;)Z

    .line 461
    return-void
.end method

.method public ishSessionEstablishedEvent(Lcom/sec/internal/ims/csh/event/IshSessionEstablishedEvent;)V
    .locals 5
    .param p1, "event"    # Lcom/sec/internal/ims/csh/event/IshSessionEstablishedEvent;

    .line 319
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mCache:Lcom/sec/internal/ims/csh/CshCache;

    iget v1, p1, Lcom/sec/internal/ims/csh/event/IshSessionEstablishedEvent;->mSessionId:I

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/csh/CshCache;->getSession(I)Lcom/sec/internal/ims/csh/IContentShare;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/csh/ImageShare;

    .line 321
    .local v0, "session":Lcom/sec/internal/ims/csh/ImageShare;
    sget-object v1, Lcom/sec/internal/ims/csh/ImageShareModule;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "session number: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p1, Lcom/sec/internal/ims/csh/event/IshSessionEstablishedEvent;->mSessionId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 323
    if-eqz v0, :cond_0

    .line 325
    iget-object v1, v0, Lcom/sec/internal/ims/csh/ImageShare;->mContent:Lcom/sec/internal/ims/csh/CshInfo;

    sget-object v2, Lcom/gsma/services/rcs/sharing/image/ImageSharing$ReasonCode;->FAILED_SHARING:Lcom/gsma/services/rcs/sharing/image/ImageSharing$ReasonCode;

    .line 326
    invoke-virtual {v2}, Lcom/gsma/services/rcs/sharing/image/ImageSharing$ReasonCode;->toString()Ljava/lang/String;

    move-result-object v2

    .line 325
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iput v2, v1, Lcom/sec/internal/ims/csh/CshInfo;->reasonCode:I

    .line 328
    invoke-virtual {v0}, Lcom/sec/internal/ims/csh/ImageShare;->sessioinEstablished()V

    .line 330
    iget-object v1, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mIshTranslation:Lcom/sec/internal/ims/csh/IshTranslation;

    invoke-virtual {v0}, Lcom/sec/internal/ims/csh/ImageShare;->getContent()Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v2

    iget-wide v2, v2, Lcom/sec/internal/ims/csh/CshInfo;->shareId:J

    .line 331
    invoke-virtual {v0}, Lcom/sec/internal/ims/csh/ImageShare;->getContent()Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v4

    iget-object v4, v4, Lcom/sec/internal/ims/csh/CshInfo;->shareContactUri:Lcom/sec/ims/util/ImsUri;

    .line 330
    invoke-virtual {v1, v2, v3, v4}, Lcom/sec/internal/ims/csh/IshTranslation;->broadcastConnected(JLcom/sec/ims/util/ImsUri;)V

    goto :goto_0

    .line 333
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/csh/ImageShareModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Session is Not found"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 335
    :goto_0
    return-void
.end method

.method public ishTransferCompleteEvent(Lcom/sec/internal/ims/csh/event/IshTransferCompleteEvent;)V
    .locals 5
    .param p1, "event"    # Lcom/sec/internal/ims/csh/event/IshTransferCompleteEvent;

    .line 395
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mCache:Lcom/sec/internal/ims/csh/CshCache;

    iget v1, p1, Lcom/sec/internal/ims/csh/event/IshTransferCompleteEvent;->mSessionId:I

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/csh/CshCache;->getSession(I)Lcom/sec/internal/ims/csh/IContentShare;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/csh/ImageShare;

    .line 396
    .local v0, "session":Lcom/sec/internal/ims/csh/ImageShare;
    if-eqz v0, :cond_0

    .line 397
    invoke-virtual {v0}, Lcom/sec/internal/ims/csh/ImageShare;->transferCompleted()V

    .line 399
    iget-object v1, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mIshTranslation:Lcom/sec/internal/ims/csh/IshTranslation;

    iget-object v2, v0, Lcom/sec/internal/ims/csh/ImageShare;->mContent:Lcom/sec/internal/ims/csh/CshInfo;

    iget-wide v2, v2, Lcom/sec/internal/ims/csh/CshInfo;->shareId:J

    .line 400
    invoke-virtual {v0}, Lcom/sec/internal/ims/csh/ImageShare;->getContent()Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v4

    iget-object v4, v4, Lcom/sec/internal/ims/csh/CshInfo;->shareContactUri:Lcom/sec/ims/util/ImsUri;

    .line 399
    invoke-virtual {v1, v2, v3, v4}, Lcom/sec/internal/ims/csh/IshTranslation;->broadcastCompleted(JLcom/sec/ims/util/ImsUri;)V

    .line 402
    invoke-virtual {v0}, Lcom/sec/internal/ims/csh/ImageShare;->getContent()Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v1

    iget v1, v1, Lcom/sec/internal/ims/csh/CshInfo;->shareDirection:I

    if-nez v1, :cond_1

    .line 403
    iget-object v1, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mIshTranslation:Lcom/sec/internal/ims/csh/IshTranslation;

    invoke-virtual {v0}, Lcom/sec/internal/ims/csh/ImageShare;->getContent()Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v2

    iget-object v2, v2, Lcom/sec/internal/ims/csh/CshInfo;->dataPath:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/csh/IshTranslation;->broadcastSystemRefresh(Ljava/lang/String;)V

    goto :goto_0

    .line 407
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/csh/ImageShareModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Already removed session"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 409
    :cond_1
    :goto_0
    return-void
.end method

.method public ishTransferFailedEvent(Lcom/sec/internal/ims/csh/event/IshTransferFailedEvent;)V
    .locals 13
    .param p1, "event"    # Lcom/sec/internal/ims/csh/event/IshTransferFailedEvent;

    .line 338
    iget v0, p1, Lcom/sec/internal/ims/csh/event/IshTransferFailedEvent;->mSessionId:I

    .line 339
    .local v0, "sessionId":I
    iget-object v1, p1, Lcom/sec/internal/ims/csh/event/IshTransferFailedEvent;->mReason:Lcom/sec/internal/ims/csh/CshErrorReason;

    .line 340
    .local v1, "reason":Lcom/sec/internal/ims/csh/CshErrorReason;
    sget-object v2, Lcom/sec/internal/ims/csh/ImageShareModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ishTransferFailedEvent sessionId : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " Reason : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 341
    iget-object v2, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mCache:Lcom/sec/internal/ims/csh/CshCache;

    invoke-virtual {v2, v0}, Lcom/sec/internal/ims/csh/CshCache;->getSession(I)Lcom/sec/internal/ims/csh/IContentShare;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/csh/ImageShare;

    .line 342
    .local v2, "session":Lcom/sec/internal/ims/csh/ImageShare;
    invoke-virtual {p0}, Lcom/sec/internal/ims/csh/ImageShareModule;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v3

    .line 344
    .local v3, "imsRegistration":Lcom/sec/ims/ImsRegistration;
    sget-object v4, Lcom/sec/internal/ims/csh/CshErrorReason;->FORBIDDEN:Lcom/sec/internal/ims/csh/CshErrorReason;

    if-ne v1, v4, :cond_1

    .line 345
    const/4 v4, 0x0

    .line 346
    .local v4, "governor":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v5

    .line 347
    .local v5, "rm":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    if-eqz v3, :cond_0

    .line 348
    invoke-virtual {v3}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getRegistrationGovernor(I)Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    move-result-object v4

    .line 351
    :cond_0
    if-eqz v4, :cond_1

    .line 352
    new-instance v6, Lcom/sec/ims/util/SipError;

    const/16 v7, 0x193

    const-string v8, "Forbidden"

    invoke-direct {v6, v7, v8}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    const-string v7, "ish_tapi"

    invoke-virtual {v4, v7, v6}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->onSipError(Ljava/lang/String;Lcom/sec/ims/util/SipError;)Lcom/sec/ims/util/SipError;

    .line 356
    .end local v4    # "governor":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
    .end local v5    # "rm":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    :cond_1
    if-eqz v2, :cond_3

    .line 357
    invoke-virtual {v2}, Lcom/sec/internal/ims/csh/ImageShare;->sessionFailed()V

    .line 359
    if-eqz v3, :cond_2

    .line 362
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v4

    sget-object v5, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->NAME:Ljava/lang/String;

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 363
    .local v4, "discoveryModule":Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    invoke-virtual {v3}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v5

    const/4 v6, 0x1

    invoke-virtual {v4, v5, v6}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->exchangeCapabilitiesForVSH(IZ)V

    .line 366
    .end local v4    # "discoveryModule":Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    :cond_2
    iget-object v7, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mIshTranslation:Lcom/sec/internal/ims/csh/IshTranslation;

    iget-object v4, v2, Lcom/sec/internal/ims/csh/ImageShare;->mContent:Lcom/sec/internal/ims/csh/CshInfo;

    iget-wide v8, v4, Lcom/sec/internal/ims/csh/CshInfo;->shareId:J

    iget-object v4, v2, Lcom/sec/internal/ims/csh/ImageShare;->mContent:Lcom/sec/internal/ims/csh/CshInfo;

    iget-object v10, v4, Lcom/sec/internal/ims/csh/CshInfo;->shareContactUri:Lcom/sec/ims/util/ImsUri;

    iget-object v4, v2, Lcom/sec/internal/ims/csh/ImageShare;->mContent:Lcom/sec/internal/ims/csh/CshInfo;

    iget v11, v4, Lcom/sec/internal/ims/csh/CshInfo;->shareDirection:I

    .line 368
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/csh/ImageShareModule;->ishReasonTranslator(Lcom/sec/internal/ims/csh/CshErrorReason;)I

    move-result v12

    .line 366
    invoke-virtual/range {v7 .. v12}, Lcom/sec/internal/ims/csh/IshTranslation;->broadcastCanceled(JLcom/sec/ims/util/ImsUri;II)V

    .line 370
    iget-object v4, p1, Lcom/sec/internal/ims/csh/event/IshTransferFailedEvent;->mReason:Lcom/sec/internal/ims/csh/CshErrorReason;

    sget-object v5, Lcom/sec/internal/ims/csh/CshErrorReason;->MSRP_TIMEOUT:Lcom/sec/internal/ims/csh/CshErrorReason;

    if-ne v4, v5, :cond_4

    .line 371
    iget-object v4, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mIshTranslation:Lcom/sec/internal/ims/csh/IshTranslation;

    invoke-virtual {v4}, Lcom/sec/internal/ims/csh/IshTranslation;->broadcastCshServiceNotReady()V

    goto :goto_0

    .line 375
    :cond_3
    sget-object v4, Lcom/sec/internal/ims/csh/ImageShareModule;->LOG_TAG:Ljava/lang/String;

    const-string v5, "Already removed session"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 377
    :cond_4
    :goto_0
    return-void
.end method

.method public ishTransferProgressEvent(Lcom/sec/internal/ims/csh/event/IshTransferProgressEvent;)V
    .locals 12
    .param p1, "event"    # Lcom/sec/internal/ims/csh/event/IshTransferProgressEvent;

    .line 412
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mCache:Lcom/sec/internal/ims/csh/CshCache;

    iget v1, p1, Lcom/sec/internal/ims/csh/event/IshTransferProgressEvent;->mSessionId:I

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/csh/CshCache;->getSession(I)Lcom/sec/internal/ims/csh/IContentShare;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/csh/ImageShare;

    .line 413
    .local v0, "session":Lcom/sec/internal/ims/csh/ImageShare;
    if-eqz v0, :cond_1

    .line 414
    iget-wide v9, p1, Lcom/sec/internal/ims/csh/event/IshTransferProgressEvent;->mProgress:J

    .line 415
    .local v9, "progress":J
    iget-object v1, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v11

    .line 417
    .local v11, "contentResolver":Landroid/content/ContentResolver;
    sget-object v1, Lcom/sec/internal/ims/csh/ImageShareModule;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "progressing for in_progress state: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide/16 v3, 0x64

    mul-long/2addr v3, v9

    .line 418
    invoke-virtual {v0}, Lcom/sec/internal/ims/csh/ImageShare;->getContent()Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v5

    iget-wide v5, v5, Lcom/sec/internal/ims/csh/CshInfo;->dataSize:J

    div-long/2addr v3, v5

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, "%"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 417
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 419
    invoke-virtual {v0}, Lcom/sec/internal/ims/csh/ImageShare;->getContent()Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v1

    iput-wide v9, v1, Lcom/sec/internal/ims/csh/CshInfo;->dataProgress:J

    .line 420
    sget-object v1, Lcom/sec/internal/ims/csh/ICshConstants$ShareDatabase;->ACTIVE_SESSIONS_URI:Landroid/net/Uri;

    const/4 v2, 0x0

    invoke-virtual {v11, v1, v2}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    .line 422
    iget-object v1, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mIshTranslation:Lcom/sec/internal/ims/csh/IshTranslation;

    iget-object v2, v0, Lcom/sec/internal/ims/csh/ImageShare;->mContent:Lcom/sec/internal/ims/csh/CshInfo;

    iget-wide v2, v2, Lcom/sec/internal/ims/csh/CshInfo;->shareId:J

    .line 423
    invoke-virtual {v0}, Lcom/sec/internal/ims/csh/ImageShare;->getContent()Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v4

    iget-object v4, v4, Lcom/sec/internal/ims/csh/CshInfo;->shareContactUri:Lcom/sec/ims/util/ImsUri;

    .line 424
    invoke-virtual {v0}, Lcom/sec/internal/ims/csh/ImageShare;->getContent()Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v5

    iget-wide v7, v5, Lcom/sec/internal/ims/csh/CshInfo;->dataSize:J

    .line 422
    move-wide v5, v9

    invoke-virtual/range {v1 .. v8}, Lcom/sec/internal/ims/csh/IshTranslation;->broadcastProgress(JLcom/sec/ims/util/ImsUri;JJ)V

    .line 426
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    const-string v2, "ish_tapi"

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getBinder(Ljava/lang/String;)Landroid/os/Binder;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;

    .line 427
    .local v1, "service":Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;
    if-eqz v1, :cond_0

    .line 428
    iget-object v2, v0, Lcom/sec/internal/ims/csh/ImageShare;->mContent:Lcom/sec/internal/ims/csh/CshInfo;

    iget-wide v2, v2, Lcom/sec/internal/ims/csh/CshInfo;->shareId:J

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v9, v10}, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->notifyImageSharingProgress(Ljava/lang/String;J)V

    .line 431
    .end local v1    # "service":Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;
    .end local v9    # "progress":J
    .end local v11    # "contentResolver":Landroid/content/ContentResolver;
    :cond_0
    goto :goto_0

    .line 432
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/csh/ImageShareModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Session is Not found"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 434
    :goto_0
    return-void
.end method

.method public notifyInvalidDataPath(Ljava/lang/String;)V
    .locals 1
    .param p1, "path"    # Ljava/lang/String;

    .line 474
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mIshTranslation:Lcom/sec/internal/ims/csh/IshTranslation;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/csh/IshTranslation;->broadcastInvalidDataPath(Ljava/lang/String;)V

    .line 475
    return-void
.end method

.method public notifyLimitExceeded(JLcom/sec/ims/util/ImsUri;)V
    .locals 1
    .param p1, "sharedId"    # J
    .param p3, "remoteUri"    # Lcom/sec/ims/util/ImsUri;

    .line 470
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mIshTranslation:Lcom/sec/internal/ims/csh/IshTranslation;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/csh/IshTranslation;->broadcastLimitExceeded(JLcom/sec/ims/util/ImsUri;)V

    .line 471
    return-void
.end method

.method public notityIncommingSession(JLcom/sec/ims/util/ImsUri;Ljava/lang/String;J)V
    .locals 7
    .param p1, "sharedId"    # J
    .param p3, "contactUri"    # Lcom/sec/ims/util/ImsUri;
    .param p4, "filePath"    # Ljava/lang/String;
    .param p5, "fileSize"    # J

    .line 465
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mIshTranslation:Lcom/sec/internal/ims/csh/IshTranslation;

    move-wide v1, p1

    move-object v3, p3

    move-object v4, p4

    move-wide v5, p5

    invoke-virtual/range {v0 .. v6}, Lcom/sec/internal/ims/csh/IshTranslation;->broadcastIncomming(JLcom/sec/ims/util/ImsUri;Ljava/lang/String;J)V

    .line 467
    return-void
.end method

.method public onCallStateChanged(ILjava/util/List;)V
    .locals 9
    .param p1, "phoneId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;",
            ">;)V"
        }
    .end annotation

    .line 190
    .local p2, "calls":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;>;"
    invoke-super {p0, p1, p2}, Lcom/sec/internal/ims/csh/CshModuleBase;->onCallStateChanged(ILjava/util/List;)V

    .line 191
    const/4 v0, 0x0

    .line 193
    .local v0, "nConnectedCalls":I
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;

    .line 194
    .local v2, "call":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->isConnected()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 195
    add-int/lit8 v0, v0, 0x1

    .line 197
    .end local v2    # "call":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    :cond_0
    goto :goto_0

    .line 199
    :cond_1
    const/4 v1, 0x0

    .line 200
    .local v1, "nPrevConnectedCalls":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 201
    .local v2, "activeCalls":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;>;"
    iget-object v3, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mActiveCallLists:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 202
    iget-object v3, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mActiveCallLists:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object v2, v3

    check-cast v2, Ljava/util/List;

    .line 205
    :cond_2
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;

    .line 206
    .local v4, "call":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->isConnected()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 207
    add-int/lit8 v1, v1, 0x1

    .line 209
    .end local v4    # "call":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    :cond_3
    goto :goto_1

    .line 211
    :cond_4
    sget-object v3, Lcom/sec/internal/ims/csh/ImageShareModule;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onCallStateChanged: nConnectedCalls="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " nPrevConnectedCalls="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 214
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_9

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;

    .line 215
    .restart local v4    # "call":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    iget-object v5, v4, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->mNumber:Ljava/lang/String;

    invoke-direct {p0, v2, v5}, Lcom/sec/internal/ims/csh/ImageShareModule;->getCall(Ljava/util/List;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;

    move-result-object v5

    .line 216
    .local v5, "prev":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    const/4 v6, 0x1

    if-nez v5, :cond_5

    .line 217
    sget-object v7, Lcom/sec/internal/ims/csh/ImageShareModule;->LOG_TAG:Ljava/lang/String;

    const-string v8, "onCallStateChanged: New active call."

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 218
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->isConnected()Z

    move-result v7

    if-eqz v7, :cond_8

    if-ne v0, v6, :cond_8

    .line 219
    sget-object v6, Lcom/sec/internal/ims/csh/ImageShareModule;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "onCallStateChanged: New active call. phoneId = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 220
    iput p1, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mCallPhoneId:I

    goto :goto_3

    .line 224
    :cond_5
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->isConnected()Z

    move-result v7

    if-eqz v7, :cond_6

    if-le v1, v6, :cond_7

    .line 225
    :cond_6
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->isConnected()Z

    move-result v7

    if-eqz v7, :cond_7

    if-ne v0, v6, :cond_7

    .line 226
    sget-object v6, Lcom/sec/internal/ims/csh/ImageShareModule;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "onCallStateChanged: call is foreground and not conference. phoneId = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 227
    iput p1, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mCallPhoneId:I

    .line 229
    :cond_7
    invoke-interface {v2, v5}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 231
    .end local v4    # "call":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    .end local v5    # "prev":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    :cond_8
    :goto_3
    goto :goto_2

    .line 233
    :cond_9
    move-object v2, p2

    .line 234
    iget-object v3, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mActiveCallLists:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 235
    return-void
.end method

.method public onConfigured(I)V
    .locals 3
    .param p1, "phoneId"    # I

    .line 152
    sget-object v0, Lcom/sec/internal/ims/csh/ImageShareModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onConfigured: phoneId = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 153
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/csh/ImageShareModule;->updateFeatures(I)V

    .line 154
    return-void
.end method

.method public onDeregistered(Lcom/sec/ims/ImsRegistration;I)V
    .locals 2
    .param p1, "regiInfo"    # Lcom/sec/ims/ImsRegistration;
    .param p2, "errorCode"    # I

    .line 171
    sget-object v0, Lcom/sec/internal/ims/csh/ImageShareModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onDeregistered"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 172
    invoke-super {p0, p1, p2}, Lcom/sec/internal/ims/csh/CshModuleBase;->onDeregistered(Lcom/sec/ims/ImsRegistration;I)V

    .line 173
    invoke-virtual {p0}, Lcom/sec/internal/ims/csh/ImageShareModule;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v0

    if-nez v0, :cond_0

    .line 174
    sget-object v0, Lcom/sec/internal/ims/csh/ImageShareModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onDeregistered: already deregistered"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 176
    return-void

    .line 179
    :cond_0
    const/4 v0, -0x1

    iput v0, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mRegistrationId:I

    .line 180
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/csh/ImageShareModule;->updateServiceStatus(I)V

    .line 181
    return-void
.end method

.method public onNetworkChanged(Lcom/sec/internal/ims/net/NetworkEvent;I)V
    .locals 3
    .param p1, "event"    # Lcom/sec/internal/ims/net/NetworkEvent;
    .param p2, "phoneId"    # I

    .line 185
    sget-object v0, Lcom/sec/internal/ims/csh/ImageShareModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onNetworkChanged: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 186
    return-void
.end method

.method public onRegistered(Lcom/sec/ims/ImsRegistration;)V
    .locals 2
    .param p1, "regiInfo"    # Lcom/sec/ims/ImsRegistration;

    .line 158
    invoke-super {p0, p1}, Lcom/sec/internal/ims/csh/CshModuleBase;->onRegistered(Lcom/sec/ims/ImsRegistration;)V

    .line 159
    sget-object v0, Lcom/sec/internal/ims/csh/ImageShareModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onRegistered"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 161
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    .line 162
    .local v0, "imsProfile":Lcom/sec/ims/settings/ImsProfile;
    if-eqz v0, :cond_0

    .line 163
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/csh/ImageShareModule;->getRegistrationInfoId(Lcom/sec/ims/ImsRegistration;)I

    move-result v1

    iput v1, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mRegistrationId:I

    .line 166
    :cond_0
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/csh/ImageShareModule;->updateServiceStatus(I)V

    .line 167
    return-void
.end method

.method public onServiceSwitched(ILandroid/content/ContentValues;)V
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "switchStatus"    # Landroid/content/ContentValues;

    .line 109
    sget-object v0, Lcom/sec/internal/ims/csh/ImageShareModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onServiceSwitched: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 110
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/csh/ImageShareModule;->updateFeatures(I)V

    .line 111
    return-void
.end method

.method public start()V
    .locals 3

    .line 115
    invoke-virtual {p0}, Lcom/sec/internal/ims/csh/ImageShareModule;->isRunning()Z

    move-result v0

    if-nez v0, :cond_0

    .line 116
    sget-object v0, Lcom/sec/internal/ims/csh/ImageShareModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start: "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 118
    invoke-super {p0}, Lcom/sec/internal/ims/csh/CshModuleBase;->start()V

    .line 119
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mImsService:Lcom/sec/internal/ims/csh/IIshServiceInterface;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-interface {v0, p0, v1, v2}, Lcom/sec/internal/ims/csh/IIshServiceInterface;->registerForIshIncomingSession(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 120
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mImsService:Lcom/sec/internal/ims/csh/IIshServiceInterface;

    const/4 v1, 0x3

    invoke-interface {v0, p0, v1, v2}, Lcom/sec/internal/ims/csh/IIshServiceInterface;->registerForIshSessionEstablished(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 121
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mImsService:Lcom/sec/internal/ims/csh/IIshServiceInterface;

    const/4 v1, 0x4

    invoke-interface {v0, p0, v1, v2}, Lcom/sec/internal/ims/csh/IIshServiceInterface;->registerForIshTransferComplete(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 122
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mImsService:Lcom/sec/internal/ims/csh/IIshServiceInterface;

    const/4 v1, 0x5

    invoke-interface {v0, p0, v1, v2}, Lcom/sec/internal/ims/csh/IIshServiceInterface;->registerForIshTransferProgress(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 123
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mImsService:Lcom/sec/internal/ims/csh/IIshServiceInterface;

    const/4 v1, 0x6

    invoke-interface {v0, p0, v1, v2}, Lcom/sec/internal/ims/csh/IIshServiceInterface;->registerForIshTransferFailed(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 126
    :cond_0
    return-void
.end method

.method public stop()V
    .locals 3

    .line 130
    sget-object v0, Lcom/sec/internal/ims/csh/ImageShareModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "stop: "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mCache:Lcom/sec/internal/ims/csh/CshCache;

    invoke-virtual {v1}, Lcom/sec/internal/ims/csh/CshCache;->getSize()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 133
    iget-object v1, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mCache:Lcom/sec/internal/ims/csh/CshCache;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/csh/CshCache;->getSessionAt(I)Lcom/sec/internal/ims/csh/IContentShare;

    move-result-object v1

    invoke-interface {v1}, Lcom/sec/internal/ims/csh/IContentShare;->getContent()Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v1

    iget v1, v1, Lcom/sec/internal/ims/csh/CshInfo;->shareType:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    .line 134
    sget-object v1, Lcom/sec/internal/ims/csh/ImageShareModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Ish Session is alive!!!"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 135
    iget-object v1, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mCache:Lcom/sec/internal/ims/csh/CshCache;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/csh/CshCache;->getSessionAt(I)Lcom/sec/internal/ims/csh/IContentShare;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/csh/ImageShare;

    .line 136
    .local v1, "session":Lcom/sec/internal/ims/csh/ImageShare;
    invoke-virtual {v1}, Lcom/sec/internal/ims/csh/ImageShare;->sessionFailed()V

    .line 132
    .end local v1    # "session":Lcom/sec/internal/ims/csh/ImageShare;
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 140
    .end local v0    # "i":I
    :cond_1
    invoke-super {p0}, Lcom/sec/internal/ims/csh/CshModuleBase;->stop()V

    .line 142
    invoke-direct {p0}, Lcom/sec/internal/ims/csh/ImageShareModule;->disableIshFeature()V

    .line 143
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mImsService:Lcom/sec/internal/ims/csh/IIshServiceInterface;

    invoke-interface {v0, p0}, Lcom/sec/internal/ims/csh/IIshServiceInterface;->unregisterForIshIncomingSession(Landroid/os/Handler;)V

    .line 144
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mImsService:Lcom/sec/internal/ims/csh/IIshServiceInterface;

    invoke-interface {v0, p0}, Lcom/sec/internal/ims/csh/IIshServiceInterface;->unregisterForIshSessionEstablished(Landroid/os/Handler;)V

    .line 145
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mImsService:Lcom/sec/internal/ims/csh/IIshServiceInterface;

    invoke-interface {v0, p0}, Lcom/sec/internal/ims/csh/IIshServiceInterface;->unregisterForIshTransferComplete(Landroid/os/Handler;)V

    .line 146
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mImsService:Lcom/sec/internal/ims/csh/IIshServiceInterface;

    invoke-interface {v0, p0}, Lcom/sec/internal/ims/csh/IIshServiceInterface;->unregisterForIshTransferProgress(Landroid/os/Handler;)V

    .line 147
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mImsService:Lcom/sec/internal/ims/csh/IIshServiceInterface;

    invoke-interface {v0, p0}, Lcom/sec/internal/ims/csh/IIshServiceInterface;->unregisterForIshTransferFailed(Landroid/os/Handler;)V

    .line 148
    return-void
.end method

.method protected updateServiceStatus(I)V
    .locals 4
    .param p1, "phoneId"    # I

    .line 572
    invoke-super {p0, p1}, Lcom/sec/internal/ims/csh/CshModuleBase;->updateServiceStatus(I)V

    .line 575
    iget-boolean v0, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mIsDuringMultipartyCall:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/sec/internal/ims/csh/ImageShareModule;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mEnabledFeatures:[J

    aget-wide v0, v0, p1

    sget v2, Lcom/sec/ims/options/Capabilities;->FEATURE_ISH:I

    int-to-long v2, v2

    .line 576
    invoke-static {v0, v1, v2, v3}, Lcom/sec/internal/ims/config/ImsUtil;->hasFeature(JJ)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mRemoteCapabilities:Lcom/sec/ims/options/Capabilities;

    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_ISH:I

    .line 577
    invoke-virtual {v0, v1}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 579
    .local v0, "status":Z
    :goto_0
    iget-boolean v1, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mIsServiceReady:Z

    if-eq v1, v0, :cond_2

    .line 580
    iput-boolean v0, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mIsServiceReady:Z

    .line 581
    if-eqz v0, :cond_1

    .line 582
    iget-object v1, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mIshTranslation:Lcom/sec/internal/ims/csh/IshTranslation;

    invoke-virtual {v1}, Lcom/sec/internal/ims/csh/IshTranslation;->broadcastServiceReady()V

    goto :goto_1

    .line 584
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/csh/ImageShareModule;->mIshTranslation:Lcom/sec/internal/ims/csh/IshTranslation;

    invoke-virtual {v1}, Lcom/sec/internal/ims/csh/IshTranslation;->broadcastServiceNotReady()V

    .line 587
    :cond_2
    :goto_1
    return-void
.end method
