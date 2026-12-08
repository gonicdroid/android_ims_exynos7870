.class public Lcom/sec/internal/ims/csh/VideoShareModule;
.super Lcom/sec/internal/ims/csh/CshModuleBase;
.source "VideoShareModule.java"


# static fields
.field private static final DISABLED_ALL_COVERAGES:I = 0x0

.field private static final ENABLED_3G_COVERAGES:I = 0x4

.field private static final ENABLED_ALL_COVERAGES:I = 0x1

.field private static final ENABLED_HSPA_COVERAGES:I = 0x8

.field private static final ENABLED_LTE_COVERAGES:I = 0x10

.field private static final ENABLED_WLAN_COVERAGES:I = 0x2

.field private static final EVENT_CANCEL_SHARE:I = 0x5

.field private static final EVENT_INCOMING_SESSION:I = 0x2

.field private static final EVENT_SESSION_ESTABLISHED:I = 0x3

.field private static final EVENT_SESSION_TEMINATED:I = 0x4

.field private static final EXTRA_SESSIONID:Ljava/lang/String;

.field private static final INTENT_MAX_DURATION_TIME:Ljava/lang/String;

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

.field private mHasVideoShareSupport:[Z

.field private final mImsService:Lcom/sec/internal/ims/csh/IvshServiceInterface;

.field private mInComingTerminateId:I

.field private mInitialFeatures:[J

.field private mIntentReceiver:Landroid/content/BroadcastReceiver;

.field private mNetworkType:[I

.field private mRegistrationId:I

.field private mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

.field private mVideoShareSwitchOn:Z

.field private mVsAuth:[I

.field private mVshInComingEntered:Z

.field private final mVshTranslation:Lcom/sec/internal/ims/csh/VshTranslation;

.field private maxDurationTime:[I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 74
    const-class v0, Lcom/sec/internal/ims/csh/VideoShareModule;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/csh/VideoShareModule;->NAME:Ljava/lang/String;

    .line 75
    const-class v0, Lcom/sec/internal/ims/csh/VideoShareModule;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/csh/VideoShareModule;->LOG_TAG:Ljava/lang/String;

    .line 129
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Lcom/sec/internal/ims/csh/VideoShareModule;

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".max_duration_time"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/csh/VideoShareModule;->INTENT_MAX_DURATION_TIME:Ljava/lang/String;

    .line 131
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Lcom/sec/internal/ims/csh/VideoShareModule;

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "SessionID"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/csh/VideoShareModule;->EXTRA_SESSIONID:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;)V
    .locals 4
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;

    .line 146
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/csh/CshModuleBase;-><init>(Landroid/os/Looper;Landroid/content/Context;)V

    .line 90
    const/4 v0, 0x2

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    iput-object v1, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->maxDurationTime:[I

    .line 94
    const/4 v1, -0x1

    iput v1, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mRegistrationId:I

    .line 99
    new-array v2, v0, [I

    fill-array-data v2, :array_1

    iput-object v2, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mVsAuth:[I

    .line 103
    new-array v2, v0, [Z

    fill-array-data v2, :array_2

    iput-object v2, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mHasVideoShareSupport:[Z

    .line 107
    new-array v2, v0, [J

    fill-array-data v2, :array_3

    iput-object v2, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mInitialFeatures:[J

    .line 108
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mVideoShareSwitchOn:Z

    .line 135
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mVshInComingEntered:Z

    .line 136
    iput v1, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mInComingTerminateId:I

    .line 140
    new-array v0, v0, [I

    fill-array-data v0, :array_4

    iput-object v0, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mNetworkType:[I

    .line 141
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mActiveCallLists:Ljava/util/Map;

    .line 142
    iput v2, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mCallPhoneId:I

    .line 160
    new-instance v0, Lcom/sec/internal/ims/csh/VideoShareModule$1;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/csh/VideoShareModule$1;-><init>(Lcom/sec/internal/ims/csh/VideoShareModule;)V

    iput-object v0, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    .line 147
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getInstance()Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getVshHandler()Lcom/sec/internal/ims/csh/IvshServiceInterface;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mImsService:Lcom/sec/internal/ims/csh/IvshServiceInterface;

    .line 148
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mImsService:Lcom/sec/internal/ims/csh/IvshServiceInterface;

    invoke-static {v0}, Lcom/sec/internal/ims/csh/CshCache;->getInstance(Lcom/sec/internal/ims/csh/IvshServiceInterface;)Lcom/sec/internal/ims/csh/CshCache;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mCache:Lcom/sec/internal/ims/csh/CshCache;

    .line 149
    new-instance v0, Lcom/sec/internal/ims/csh/VshTranslation;

    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1, p0}, Lcom/sec/internal/ims/csh/VshTranslation;-><init>(Landroid/content/Context;Lcom/sec/internal/ims/csh/VideoShareModule;)V

    iput-object v0, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mVshTranslation:Lcom/sec/internal/ims/csh/VshTranslation;

    .line 150
    invoke-static {}, Lcom/sec/internal/ims/util/UriGeneratorFactory;->getInstance()Lcom/sec/internal/ims/util/UriGeneratorFactory;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->RCS_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/UriGeneratorFactory;->get(Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;)Lcom/sec/internal/ims/util/UriGenerator;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    .line 152
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 153
    .local v0, "filter":Landroid/content/IntentFilter;
    sget-object v1, Lcom/sec/internal/ims/csh/VideoShareModule;->INTENT_MAX_DURATION_TIME:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 154
    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v0, v3, p0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 155
    return-void

    :array_0
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_2
    .array-data 1
        0x0t
        0x0t
    .end array-data

    nop

    :array_3
    .array-data 8
        0x0
        0x0
    .end array-data

    :array_4
    .array-data 4
        0x0
        0x0
    .end array-data
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 73
    sget-object v0, Lcom/sec/internal/ims/csh/VideoShareModule;->INTENT_MAX_DURATION_TIME:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100()Ljava/lang/String;
    .locals 1

    .line 73
    sget-object v0, Lcom/sec/internal/ims/csh/VideoShareModule;->EXTRA_SESSIONID:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$200()Ljava/lang/String;
    .locals 1

    .line 73
    sget-object v0, Lcom/sec/internal/ims/csh/VideoShareModule;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/csh/VideoShareModule;)[I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VideoShareModule;

    .line 73
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->maxDurationTime:[I

    return-object v0
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/csh/VideoShareModule;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VideoShareModule;

    .line 73
    iget v0, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mCallPhoneId:I

    return v0
.end method

.method static synthetic access$500(Lcom/sec/internal/ims/csh/VideoShareModule;)Lcom/sec/internal/ims/csh/VshTranslation;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VideoShareModule;

    .line 73
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mVshTranslation:Lcom/sec/internal/ims/csh/VshTranslation;

    return-object v0
.end method

.method static synthetic access$600(Lcom/sec/internal/ims/csh/VideoShareModule;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VideoShareModule;

    .line 73
    iget v0, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mInComingTerminateId:I

    return v0
.end method

.method static synthetic access$602(Lcom/sec/internal/ims/csh/VideoShareModule;I)I
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VideoShareModule;
    .param p1, "x1"    # I

    .line 73
    iput p1, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mInComingTerminateId:I

    return p1
.end method

.method static synthetic access$702(Lcom/sec/internal/ims/csh/VideoShareModule;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VideoShareModule;
    .param p1, "x1"    # Z

    .line 73
    iput-boolean p1, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mVshInComingEntered:Z

    return p1
.end method

.method private blurNetworkType(I)I
    .locals 2
    .param p1, "network"    # I

    .line 837
    const/4 v0, 0x1

    const/16 v1, 0x10

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/16 v0, 0xf

    if-eq p1, v0, :cond_0

    if-eq p1, v1, :cond_1

    packed-switch p1, :pswitch_data_0

    .line 848
    return p1

    .line 846
    :cond_0
    :pswitch_0
    const/16 v0, 0xa

    return v0

    .line 841
    :cond_1
    return v1

    :pswitch_data_0
    .packed-switch 0x8
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private disableVshFeature()V
    .locals 3

    .line 589
    sget-object v0, Lcom/sec/internal/ims/csh/VideoShareModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "disableVshFeature"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 591
    const-string v0, "CapabilityDiscoveryModule"

    invoke-static {v0, p0}, Lcom/sec/internal/ims/util/ModuleChannel;->createChannel(Ljava/lang/String;Landroid/os/Handler;)Lcom/sec/internal/ims/util/ModuleChannel;

    move-result-object v0

    .line 592
    .local v0, "chan":Lcom/sec/internal/ims/util/ModuleChannel;
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_VSH:I

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/ModuleChannel;->disableFeature(J)V

    .line 593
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

    .line 426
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

    .line 427
    .local v1, "call":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    iget-object v2, v1, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->mNumber:Ljava/lang/String;

    invoke-static {v2, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 428
    return-object v1

    .line 430
    .end local v1    # "call":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    :cond_0
    goto :goto_0

    .line 431
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method private processCallStateChanged(ILjava/util/concurrent/CopyOnWriteArrayList;)V
    .locals 11
    .param p1, "phoneId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;",
            ">;)V"
        }
    .end annotation

    .line 356
    .local p2, "calls":Ljava/util/concurrent/CopyOnWriteArrayList;, "Ljava/util/concurrent/CopyOnWriteArrayList<Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;>;"
    invoke-super {p0, p1, p2}, Lcom/sec/internal/ims/csh/CshModuleBase;->onCallStateChanged(ILjava/util/List;)V

    .line 358
    iget v0, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mNPrevConnectedCalls:I

    const-string/jumbo v1, "processCallStateChanged: call cancelByUserSession"

    const/4 v2, 0x2

    if-nez v0, :cond_1

    .line 359
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v3, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mCache:Lcom/sec/internal/ims/csh/CshCache;

    invoke-virtual {v3}, Lcom/sec/internal/ims/csh/CshCache;->getSize()I

    move-result v3

    if-ge v0, v3, :cond_1

    .line 360
    iget-object v3, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mCache:Lcom/sec/internal/ims/csh/CshCache;

    invoke-virtual {v3, v0}, Lcom/sec/internal/ims/csh/CshCache;->getSessionAt(I)Lcom/sec/internal/ims/csh/IContentShare;

    move-result-object v3

    invoke-interface {v3}, Lcom/sec/internal/ims/csh/IContentShare;->getContent()Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v3

    iget v3, v3, Lcom/sec/internal/ims/csh/CshInfo;->shareType:I

    if-ne v3, v2, :cond_0

    .line 361
    iget-object v3, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mCache:Lcom/sec/internal/ims/csh/CshCache;

    invoke-virtual {v3, v0}, Lcom/sec/internal/ims/csh/CshCache;->getSessionAt(I)Lcom/sec/internal/ims/csh/IContentShare;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/csh/VideoShare;

    .line 363
    .local v3, "session":Lcom/sec/internal/ims/csh/VideoShare;
    sget-object v4, Lcom/sec/internal/ims/csh/VideoShareModule;->LOG_TAG:Ljava/lang/String;

    invoke-static {v4, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 364
    invoke-virtual {v3}, Lcom/sec/internal/ims/csh/VideoShare;->cancelByUserSession()V

    .line 359
    .end local v3    # "session":Lcom/sec/internal/ims/csh/VideoShare;
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 369
    .end local v0    # "i":I
    :cond_1
    const/4 v0, 0x0

    .line 370
    .local v0, "nConnectedCalls":I
    invoke-virtual {p2}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;

    .line 371
    .local v4, "call":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->isConnected()Z

    move-result v5

    if-eqz v5, :cond_2

    .line 372
    add-int/lit8 v0, v0, 0x1

    .line 374
    .end local v4    # "call":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    :cond_2
    goto :goto_1

    .line 376
    :cond_3
    const/4 v3, 0x0

    .line 377
    .local v3, "nPrevConnectedCalls":I
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 378
    .local v4, "activeCalls":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;>;"
    iget-object v5, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mActiveCallLists:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 379
    iget-object v5, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mActiveCallLists:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    move-object v4, v5

    check-cast v4, Ljava/util/List;

    .line 382
    :cond_4
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_6

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;

    .line 383
    .local v6, "call":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->isConnected()Z

    move-result v7

    if-eqz v7, :cond_5

    .line 384
    add-int/lit8 v3, v3, 0x1

    .line 386
    .end local v6    # "call":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    :cond_5
    goto :goto_2

    .line 388
    :cond_6
    sget-object v5, Lcom/sec/internal/ims/csh/VideoShareModule;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "processCallStateChanged: nConnectedCalls="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " nPrevConnectedCalls="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 391
    invoke-virtual {p2}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_f

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;

    .line 392
    .restart local v6    # "call":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    iget-object v7, v6, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->mNumber:Ljava/lang/String;

    invoke-direct {p0, v4, v7}, Lcom/sec/internal/ims/csh/VideoShareModule;->getCall(Ljava/util/List;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;

    move-result-object v7

    .line 393
    .local v7, "prev":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    const/4 v8, 0x1

    if-nez v7, :cond_7

    .line 394
    sget-object v9, Lcom/sec/internal/ims/csh/VideoShareModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v10, "processCallStateChanged: New active call."

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 395
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->isConnected()Z

    move-result v9

    if-eqz v9, :cond_e

    if-ne v0, v8, :cond_e

    .line 396
    sget-object v8, Lcom/sec/internal/ims/csh/VideoShareModule;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v10, "processCallStateChanged: New active call. phoneId = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 397
    iput p1, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mCallPhoneId:I

    goto/16 :goto_6

    .line 401
    :cond_7
    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->isConnected()Z

    move-result v9

    if-eqz v9, :cond_8

    if-le v3, v8, :cond_9

    .line 402
    :cond_8
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->isConnected()Z

    move-result v9

    if-eqz v9, :cond_9

    if-ne v0, v8, :cond_9

    .line 403
    sget-object v8, Lcom/sec/internal/ims/csh/VideoShareModule;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v10, "processCallStateChanged: call is foreground and not conference. phoneId = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 404
    iput p1, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mCallPhoneId:I

    goto :goto_5

    .line 405
    :cond_9
    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->isConnected()Z

    move-result v9

    if-eqz v9, :cond_a

    if-ne v3, v8, :cond_a

    .line 406
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->isConnected()Z

    move-result v9

    if-eqz v9, :cond_b

    if-gt v0, v8, :cond_b

    .line 407
    :cond_a
    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->isConnected()Z

    move-result v9

    if-nez v9, :cond_d

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->isConnected()Z

    move-result v9

    if-eqz v9, :cond_d

    if-le v0, v8, :cond_d

    .line 408
    :cond_b
    sget-object v8, Lcom/sec/internal/ims/csh/VideoShareModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v9, "processCallStateChanged: Deactivate VideoShare"

    invoke-static {v8, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 409
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_4
    iget-object v9, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mCache:Lcom/sec/internal/ims/csh/CshCache;

    invoke-virtual {v9}, Lcom/sec/internal/ims/csh/CshCache;->getSize()I

    move-result v9

    if-ge v8, v9, :cond_d

    .line 410
    iget-object v9, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mCache:Lcom/sec/internal/ims/csh/CshCache;

    invoke-virtual {v9, v8}, Lcom/sec/internal/ims/csh/CshCache;->getSessionAt(I)Lcom/sec/internal/ims/csh/IContentShare;

    move-result-object v9

    invoke-interface {v9}, Lcom/sec/internal/ims/csh/IContentShare;->getContent()Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v9

    iget v9, v9, Lcom/sec/internal/ims/csh/CshInfo;->shareType:I

    if-ne v9, v2, :cond_c

    .line 411
    iget-object v9, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mCache:Lcom/sec/internal/ims/csh/CshCache;

    invoke-virtual {v9, v8}, Lcom/sec/internal/ims/csh/CshCache;->getSessionAt(I)Lcom/sec/internal/ims/csh/IContentShare;

    move-result-object v9

    check-cast v9, Lcom/sec/internal/ims/csh/VideoShare;

    .line 412
    .local v9, "session":Lcom/sec/internal/ims/csh/VideoShare;
    sget-object v10, Lcom/sec/internal/ims/csh/VideoShareModule;->LOG_TAG:Ljava/lang/String;

    invoke-static {v10, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 413
    invoke-virtual {v9}, Lcom/sec/internal/ims/csh/VideoShare;->cancelByUserSession()V

    .line 409
    .end local v9    # "session":Lcom/sec/internal/ims/csh/VideoShare;
    :cond_c
    add-int/lit8 v8, v8, 0x1

    goto :goto_4

    .line 417
    .end local v8    # "i":I
    :cond_d
    :goto_5
    invoke-interface {v4, v7}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 419
    .end local v6    # "call":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    .end local v7    # "prev":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    :cond_e
    :goto_6
    goto/16 :goto_3

    .line 421
    :cond_f
    move-object v1, p2

    .line 422
    .end local v4    # "activeCalls":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;>;"
    .local v1, "activeCalls":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;>;"
    iget-object v2, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mActiveCallLists:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 423
    return-void
.end method

.method private readConfig(I)V
    .locals 5
    .param p1, "phoneId"    # I

    .line 874
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mVsAuth:[I

    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mContext:Landroid/content/Context;

    .line 875
    const-string/jumbo v2, "vsAuth"

    invoke-static {v2, p1}, Lcom/sec/internal/ims/config/ImsUtil;->getPathWithPhoneId(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 874
    invoke-static {v1, v2, v4}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->readIntParam(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    aput v1, v0, p1

    .line 876
    sget-object v0, Lcom/sec/internal/ims/csh/VideoShareModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "readConfig: VsAuth "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mVsAuth:[I

    aget v2, v2, p1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 878
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->maxDurationTime:[I

    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mContext:Landroid/content/Context;

    .line 879
    const-string v2, "maxtimevideoshare"

    invoke-static {v2, p1}, Lcom/sec/internal/ims/config/ImsUtil;->getPathWithPhoneId(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    .line 878
    invoke-static {v1, v2, v4}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->readIntParam(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    aput v1, v0, p1

    .line 881
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 882
    .local v0, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    .line 884
    .local v1, "mMno":Lcom/sec/internal/ims/util/Mno;
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->SPRINT:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v2, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mVsAuth:[I

    aget v2, v2, p1

    const/4 v4, 0x1

    if-ne v2, v4, :cond_0

    .line 885
    sget-object v2, Lcom/sec/internal/ims/csh/VideoShareModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v4, "readconfig: vsauth true but forced disable for SPRINT"

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 886
    invoke-direct {p0}, Lcom/sec/internal/ims/csh/VideoShareModule;->disableVshFeature()V

    .line 887
    iget-object v2, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mVsAuth:[I

    aput v3, v2, p1

    .line 889
    :cond_0
    return-void
.end method

.method private updateFeatures(I)V
    .locals 6
    .param p1, "phoneId"    # I

    .line 963
    sget-object v0, Lcom/sec/internal/ims/csh/VideoShareModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updateFeatures: phoneId = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 964
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/csh/VideoShareModule;->readConfig(I)V

    .line 966
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mContext:Landroid/content/Context;

    .line 967
    const-string/jumbo v1, "phone"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 968
    .local v0, "tm":Landroid/telephony/TelephonyManager;
    if-eqz v0, :cond_1

    .line 969
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getNetworkType()I

    move-result v1

    .line 970
    .local v1, "networkType":I
    iget-object v2, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mNetworkType:[I

    aget v3, v2, p1

    const/16 v4, 0x12

    if-eq v3, v4, :cond_0

    .line 971
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/csh/VideoShareModule;->blurNetworkType(I)I

    move-result v3

    aput v3, v2, p1

    .line 973
    :cond_0
    sget-object v2, Lcom/sec/internal/ims/csh/VideoShareModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "updateFeatures: mNetworkType ="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mNetworkType:[I

    aget v4, v4, p1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 976
    .end local v1    # "networkType":I
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mHasVideoShareSupport:[Z

    iget-object v2, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mNetworkType:[I

    aget v2, v2, p1

    invoke-virtual {p0, v2, p1}, Lcom/sec/internal/ims/csh/VideoShareModule;->isVsEnabled(II)Z

    move-result v2

    aput-boolean v2, v1, p1

    .line 977
    sget-object v1, Lcom/sec/internal/ims/csh/VideoShareModule;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "updateFeatures: HasVideoShareSupport = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mHasVideoShareSupport:[Z

    aget-boolean v3, v3, p1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 979
    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mContext:Landroid/content/Context;

    const-string/jumbo v2, "rcs"

    invoke-static {v1, v2, p1}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, v3, :cond_2

    move v1, v3

    goto :goto_0

    :cond_2
    move v1, v2

    .line 981
    .local v1, "isRcsEnabled":Z
    :goto_0
    iget-object v4, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mContext:Landroid/content/Context;

    const-string/jumbo v5, "vs"

    invoke-static {v4, v5, p1}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v4

    if-ne v4, v3, :cond_3

    move v2, v3

    .line 983
    .local v2, "isVsEnabled":Z
    :cond_3
    iget-object v3, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mVsAuth:[I

    aget v3, v3, p1

    if-eqz v3, :cond_4

    if-eqz v1, :cond_4

    if-eqz v2, :cond_4

    .line 984
    iget-object v3, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mEnabledFeatures:[J

    sget v4, Lcom/sec/ims/options/Capabilities;->FEATURE_VSH:I

    int-to-long v4, v4

    aput-wide v4, v3, p1

    goto :goto_1

    .line 986
    :cond_4
    sget-object v3, Lcom/sec/internal/ims/csh/VideoShareModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v4, "updateFeatures: RCS is disabled."

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 987
    iget-object v3, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mEnabledFeatures:[J

    const-wide/16 v4, 0x0

    aput-wide v4, v3, p1

    .line 989
    :goto_1
    iget-object v3, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mInitialFeatures:[J

    iget-object v4, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mEnabledFeatures:[J

    aget-wide v4, v4, p1

    aput-wide v4, v3, p1

    .line 990
    return-void
.end method

.method private vshIncomingSessionEvent(Lcom/sec/internal/ims/csh/event/VshIncomingSessionEvent;)V
    .locals 12
    .param p1, "event"    # Lcom/sec/internal/ims/csh/event/VshIncomingSessionEvent;

    .line 601
    iget v6, p1, Lcom/sec/internal/ims/csh/event/VshIncomingSessionEvent;->mSessionId:I

    .line 602
    .local v6, "sessionId":I
    iget-object v7, p1, Lcom/sec/internal/ims/csh/event/VshIncomingSessionEvent;->mRemoteUri:Lcom/sec/ims/util/ImsUri;

    .line 603
    .local v7, "remoteUri":Lcom/sec/ims/util/ImsUri;
    iget-object v8, p1, Lcom/sec/internal/ims/csh/event/VshIncomingSessionEvent;->mContentType:Ljava/lang/String;

    .line 604
    .local v8, "contentType":Ljava/lang/String;
    iget v9, p1, Lcom/sec/internal/ims/csh/event/VshIncomingSessionEvent;->mSource:I

    .line 605
    .local v9, "source":I
    iget-object v10, p1, Lcom/sec/internal/ims/csh/event/VshIncomingSessionEvent;->mFilePath:Ljava/lang/String;

    .line 607
    .local v10, "filePath":Ljava/lang/String;
    sget-object v0, Lcom/sec/internal/ims/csh/VideoShareModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "vshIncomingSessionEvent #"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v7}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 609
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mVshInComingEntered:Z

    .line 610
    const/4 v0, -0x1

    iput v0, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mInComingTerminateId:I

    .line 612
    if-eqz v8, :cond_0

    .line 613
    const-string v0, "application/samsungrcssos"

    invoke-virtual {v8, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 614
    sget-object v0, Lcom/sec/internal/ims/csh/VideoShareModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Skipping OpenAPI incoming session message"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 615
    return-void

    .line 617
    :cond_0
    new-instance v11, Lcom/sec/internal/ims/csh/VideoShareModule$4;

    move-object v0, v11

    move-object v1, p0

    move v2, v6

    move v3, v9

    move-object v4, v10

    move-object v5, v7

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/csh/VideoShareModule$4;-><init>(Lcom/sec/internal/ims/csh/VideoShareModule;IILjava/lang/String;Lcom/sec/ims/util/ImsUri;)V

    invoke-virtual {p0, v11}, Lcom/sec/internal/ims/csh/VideoShareModule;->post(Ljava/lang/Runnable;)Z

    .line 644
    return-void
.end method

.method private vshReasonTranslator(Lcom/sec/internal/ims/csh/CshErrorReason;)I
    .locals 2
    .param p1, "value"    # Lcom/sec/internal/ims/csh/CshErrorReason;

    .line 799
    sget-object v0, Lcom/sec/internal/ims/csh/VideoShareModule$5;->$SwitchMap$com$sec$internal$ims$csh$CshErrorReason:[I

    invoke-virtual {p1}, Lcom/sec/internal/ims/csh/CshErrorReason;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 827
    const/16 v0, 0x9

    return v0

    .line 822
    :pswitch_0
    const/4 v0, 0x6

    return v0

    .line 820
    :pswitch_1
    const/16 v0, 0xd

    return v0

    .line 818
    :pswitch_2
    const/16 v0, 0xa

    return v0

    .line 815
    :pswitch_3
    const/4 v0, 0x3

    return v0

    .line 806
    :pswitch_4
    const/4 v0, 0x4

    return v0

    .line 801
    :pswitch_5
    const/4 v0, 0x2

    return v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private vshSessionEstablishedEvent(Lcom/sec/internal/ims/csh/event/VshSessionEstablishedEvent;)V
    .locals 6
    .param p1, "event"    # Lcom/sec/internal/ims/csh/event/VshSessionEstablishedEvent;

    .line 698
    sget-object v0, Lcom/sec/internal/ims/csh/VideoShareModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "vshSessionEstablishedEvent session #"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Lcom/sec/internal/ims/csh/event/VshSessionEstablishedEvent;->mSessionId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 699
    iget v0, p1, Lcom/sec/internal/ims/csh/event/VshSessionEstablishedEvent;->mSessionId:I

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/csh/VideoShareModule;->getSession(I)Lcom/sec/internal/ims/csh/VideoShare;

    move-result-object v0

    .line 700
    .local v0, "session":Lcom/sec/internal/ims/csh/VideoShare;
    if-eqz v0, :cond_1

    .line 701
    const/4 v1, 0x0

    .line 702
    .local v1, "pendingIntent":Landroid/app/PendingIntent;
    iget-object v2, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->maxDurationTime:[I

    iget v3, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mCallPhoneId:I

    aget v2, v2, v3

    if-eqz v2, :cond_0

    .line 703
    new-instance v2, Landroid/content/Intent;

    sget-object v3, Lcom/sec/internal/ims/csh/VideoShareModule;->INTENT_MAX_DURATION_TIME:Ljava/lang/String;

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 704
    .local v2, "intent":Landroid/content/Intent;
    sget-object v3, Lcom/sec/internal/ims/csh/VideoShareModule;->EXTRA_SESSIONID:Ljava/lang/String;

    iget v4, p1, Lcom/sec/internal/ims/csh/event/VshSessionEstablishedEvent;->mSessionId:I

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 706
    iget-object v3, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mContext:Landroid/content/Context;

    const/4 v4, 0x0

    const/high16 v5, 0x8000000

    invoke-static {v3, v4, v2, v5}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 710
    .end local v2    # "intent":Landroid/content/Intent;
    :cond_0
    iget-object v2, p1, Lcom/sec/internal/ims/csh/event/VshSessionEstablishedEvent;->mResolution:Lcom/sec/internal/ims/csh/VshResolution;

    invoke-virtual {v0, v2, v1}, Lcom/sec/internal/ims/csh/VideoShare;->sessioinEstablished(Lcom/sec/internal/ims/csh/VshResolution;Landroid/app/PendingIntent;)V

    .line 711
    iget-object v2, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mVshTranslation:Lcom/sec/internal/ims/csh/VshTranslation;

    invoke-virtual {v0}, Lcom/sec/internal/ims/csh/VideoShare;->getContent()Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v3

    iget-wide v3, v3, Lcom/sec/internal/ims/csh/CshInfo;->shareId:J

    .line 712
    invoke-virtual {v0}, Lcom/sec/internal/ims/csh/VideoShare;->getContent()Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v5

    iget-object v5, v5, Lcom/sec/internal/ims/csh/CshInfo;->shareContactUri:Lcom/sec/ims/util/ImsUri;

    .line 711
    invoke-virtual {v2, v3, v4, v5}, Lcom/sec/internal/ims/csh/VshTranslation;->broadcastConnected(JLcom/sec/ims/util/ImsUri;)V

    .line 714
    iget-object v2, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/sec/internal/ims/util/DeviceOrientationStatus;->getDeviceOrientation(Landroid/content/Context;)Lcom/sec/internal/ims/csh/VshOrientation;

    move-result-object v2

    .line 715
    .local v2, "orientation":Lcom/sec/internal/ims/csh/VshOrientation;
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/csh/VideoShare;->setPhoneOrientation(Lcom/sec/internal/ims/csh/VshOrientation;)V

    .line 717
    .end local v1    # "pendingIntent":Landroid/app/PendingIntent;
    .end local v2    # "orientation":Lcom/sec/internal/ims/csh/VshOrientation;
    goto :goto_0

    .line 718
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/csh/VideoShareModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Session is Not found"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 720
    :goto_0
    return-void
.end method

.method private vshSessionTerminatedEvent(Lcom/sec/internal/ims/csh/event/VshSessionTerminatedEvent;)V
    .locals 10
    .param p1, "event"    # Lcom/sec/internal/ims/csh/event/VshSessionTerminatedEvent;

    .line 728
    sget-object v0, Lcom/sec/internal/ims/csh/VideoShareModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "vshSessionTerminatedEvent session #"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Lcom/sec/internal/ims/csh/event/VshSessionTerminatedEvent;->mSessionId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " Reason : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Lcom/sec/internal/ims/csh/event/VshSessionTerminatedEvent;->mReason:Lcom/sec/internal/ims/csh/CshErrorReason;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 730
    iget v0, p1, Lcom/sec/internal/ims/csh/event/VshSessionTerminatedEvent;->mSessionId:I

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/csh/VideoShareModule;->getSession(I)Lcom/sec/internal/ims/csh/VideoShare;

    move-result-object v0

    .line 731
    .local v0, "session":Lcom/sec/internal/ims/csh/VideoShare;
    invoke-virtual {p0}, Lcom/sec/internal/ims/csh/VideoShareModule;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v1

    .line 733
    .local v1, "imsRegistration":Lcom/sec/ims/ImsRegistration;
    if-eqz v0, :cond_3

    .line 734
    invoke-virtual {v0}, Lcom/sec/internal/ims/csh/VideoShare;->sessionTerminatedByStack()V

    .line 735
    invoke-virtual {v0}, Lcom/sec/internal/ims/csh/VideoShare;->getContent()Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v2

    .line 737
    .local v2, "content":Lcom/sec/internal/ims/csh/CshInfo;
    if-eqz v1, :cond_0

    .line 740
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->NAME:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 741
    .local v3, "discoveryModule":Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    invoke-virtual {v1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v4

    const/4 v5, 0x1

    invoke-virtual {v3, v4, v5}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->exchangeCapabilitiesForVSH(IZ)V

    .line 744
    .end local v3    # "discoveryModule":Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    :cond_0
    iget-object v3, p1, Lcom/sec/internal/ims/csh/event/VshSessionTerminatedEvent;->mReason:Lcom/sec/internal/ims/csh/CshErrorReason;

    invoke-direct {p0, v3}, Lcom/sec/internal/ims/csh/VideoShareModule;->vshReasonTranslator(Lcom/sec/internal/ims/csh/CshErrorReason;)I

    move-result v3

    .line 745
    .local v3, "error":I
    iput v3, v2, Lcom/sec/internal/ims/csh/CshInfo;->reasonCode:I

    .line 746
    iget-object v4, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mVshTranslation:Lcom/sec/internal/ims/csh/VshTranslation;

    iget-wide v5, v2, Lcom/sec/internal/ims/csh/CshInfo;->shareId:J

    iget-object v7, v2, Lcom/sec/internal/ims/csh/CshInfo;->shareContactUri:Lcom/sec/ims/util/ImsUri;

    iget v8, v2, Lcom/sec/internal/ims/csh/CshInfo;->shareDirection:I

    move v9, v3

    invoke-virtual/range {v4 .. v9}, Lcom/sec/internal/ims/csh/VshTranslation;->broadcastCanceled(JLcom/sec/ims/util/ImsUri;II)V

    .line 750
    iget-object v4, p1, Lcom/sec/internal/ims/csh/event/VshSessionTerminatedEvent;->mReason:Lcom/sec/internal/ims/csh/CshErrorReason;

    sget-object v5, Lcom/sec/internal/ims/csh/CshErrorReason;->RTP_RTCP_TIMEOUT:Lcom/sec/internal/ims/csh/CshErrorReason;

    if-ne v4, v5, :cond_1

    .line 751
    iget-object v4, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mVshTranslation:Lcom/sec/internal/ims/csh/VshTranslation;

    invoke-virtual {v4}, Lcom/sec/internal/ims/csh/VshTranslation;->broadcastCshServiceNotReady()V

    .line 754
    :cond_1
    iget-object v4, p1, Lcom/sec/internal/ims/csh/event/VshSessionTerminatedEvent;->mReason:Lcom/sec/internal/ims/csh/CshErrorReason;

    sget-object v5, Lcom/sec/internal/ims/csh/CshErrorReason;->CSH_CAM_ERROR:Lcom/sec/internal/ims/csh/CshErrorReason;

    if-ne v4, v5, :cond_2

    .line 755
    iget-object v4, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mVshTranslation:Lcom/sec/internal/ims/csh/VshTranslation;

    invoke-virtual {v4}, Lcom/sec/internal/ims/csh/VshTranslation;->broadcastCshCamError()V

    .line 758
    .end local v2    # "content":Lcom/sec/internal/ims/csh/CshInfo;
    .end local v3    # "error":I
    :cond_2
    goto :goto_0

    .line 759
    :cond_3
    sget-object v2, Lcom/sec/internal/ims/csh/VideoShareModule;->LOG_TAG:Ljava/lang/String;

    const-string v3, "Already removed session"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 760
    iget-boolean v2, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mVshInComingEntered:Z

    if-eqz v2, :cond_4

    .line 761
    iget v2, p1, Lcom/sec/internal/ims/csh/event/VshSessionTerminatedEvent;->mSessionId:I

    iput v2, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mInComingTerminateId:I

    .line 764
    :cond_4
    :goto_0
    return-void
.end method


# virtual methods
.method public acceptShare(J)V
    .locals 4
    .param p1, "sharedId"    # J

    .line 489
    sget-object v0, Lcom/sec/internal/ims/csh/VideoShareModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "acceptShare sharedId "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 490
    invoke-virtual {p0, p1, p2}, Lcom/sec/internal/ims/csh/VideoShareModule;->getSession(J)Lcom/sec/internal/ims/csh/VideoShare;

    move-result-object v0

    .line 491
    .local v0, "session":Lcom/sec/internal/ims/csh/VideoShare;
    if-eqz v0, :cond_0

    .line 492
    invoke-virtual {v0}, Lcom/sec/internal/ims/csh/VideoShare;->acceptIncomingSession()V

    goto :goto_0

    .line 494
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/csh/VideoShareModule;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Detected illegal share id passed from intent. Was "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 495
    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mVshTranslation:Lcom/sec/internal/ims/csh/VshTranslation;

    invoke-virtual {v1}, Lcom/sec/internal/ims/csh/VshTranslation;->broadcastCommunicationError()V

    .line 497
    :goto_0
    return-void
.end method

.method public cancelShare(J)V
    .locals 4
    .param p1, "sharedId"    # J

    .line 505
    sget-object v0, Lcom/sec/internal/ims/csh/VideoShareModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "cancelShare sharedId "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 506
    invoke-virtual {p0, p1, p2}, Lcom/sec/internal/ims/csh/VideoShareModule;->getSession(J)Lcom/sec/internal/ims/csh/VideoShare;

    move-result-object v0

    .line 507
    .local v0, "session":Lcom/sec/internal/ims/csh/VideoShare;
    if-eqz v0, :cond_0

    .line 508
    invoke-virtual {v0}, Lcom/sec/internal/ims/csh/VideoShare;->cancelByUserSession()V

    goto :goto_0

    .line 510
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/csh/VideoShareModule;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Detected illegal share id passed from intent. Was "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 511
    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mVshTranslation:Lcom/sec/internal/ims/csh/VshTranslation;

    invoke-virtual {v1}, Lcom/sec/internal/ims/csh/VshTranslation;->broadcastCommunicationError()V

    .line 513
    :goto_0
    return-void
.end method

.method public changeSurfaceOrientation(JI)V
    .locals 4
    .param p1, "sharedId"    # J
    .param p3, "orientation"    # I

    .line 550
    sget-object v0, Lcom/sec/internal/ims/csh/VideoShareModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "changeSurfaceOrientation sharedId "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 551
    invoke-virtual {p0, p1, p2}, Lcom/sec/internal/ims/csh/VideoShareModule;->getSession(J)Lcom/sec/internal/ims/csh/VideoShare;

    move-result-object v0

    .line 552
    .local v0, "session":Lcom/sec/internal/ims/csh/VideoShare;
    if-eqz v0, :cond_0

    .line 553
    invoke-static {p3}, Lcom/sec/internal/ims/util/DeviceOrientationStatus;->translate(I)Lcom/sec/internal/ims/csh/VshOrientation;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/csh/VideoShare;->setPhoneOrientation(Lcom/sec/internal/ims/csh/VshOrientation;)V

    .line 554
    sget-object v1, Lcom/sec/internal/ims/csh/VideoShareModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "changeSurfaceOrientation onSuccess"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 556
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/csh/VideoShareModule;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Detected illegal share id passed from intent. Was "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 557
    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mVshTranslation:Lcom/sec/internal/ims/csh/VshTranslation;

    invoke-virtual {v1}, Lcom/sec/internal/ims/csh/VshTranslation;->broadcastCommunicationError()V

    .line 559
    :goto_0
    return-void
.end method

.method public createShare(Lcom/sec/ims/util/ImsUri;Ljava/lang/String;)Ljava/util/concurrent/Future;
    .locals 2
    .param p1, "contactUri"    # Lcom/sec/ims/util/ImsUri;
    .param p2, "videoPath"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/ims/util/ImsUri;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/concurrent/Future<",
            "Lcom/sec/internal/ims/csh/VideoShare;",
            ">;"
        }
    .end annotation

    .line 458
    new-instance v0, Ljava/util/concurrent/FutureTask;

    new-instance v1, Lcom/sec/internal/ims/csh/VideoShareModule$2;

    invoke-direct {v1, p0, p1, p2}, Lcom/sec/internal/ims/csh/VideoShareModule$2;-><init>(Lcom/sec/internal/ims/csh/VideoShareModule;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    .line 479
    .local v0, "future":Ljava/util/concurrent/FutureTask;, "Ljava/util/concurrent/FutureTask<Lcom/sec/internal/ims/csh/VideoShare;>;"
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/csh/VideoShareModule;->post(Ljava/lang/Runnable;)Z

    .line 480
    return-object v0
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    .line 442
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method public getImsRegistration()Lcom/sec/ims/ImsRegistration;
    .locals 2

    .line 955
    iget v0, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mRegistrationId:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 956
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    iget v1, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mRegistrationId:I

    .line 957
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getRegistrationInfo(I)Lcom/sec/ims/ImsRegistration;

    move-result-object v0

    .line 956
    return-object v0

    .line 959
    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getMaxDurationTime()I
    .locals 2

    .line 438
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->maxDurationTime:[I

    iget v1, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mCallPhoneId:I

    aget v0, v0, v1

    return v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 182
    sget-object v0, Lcom/sec/internal/ims/csh/VideoShareModule;->NAME:Ljava/lang/String;

    return-object v0
.end method

.method public getServicesRequiring()[Ljava/lang/String;
    .locals 1

    .line 187
    const-string/jumbo v0, "vs"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getSession(J)Lcom/sec/internal/ims/csh/IContentShare;
    .locals 0

    .line 73
    invoke-virtual {p0, p1, p2}, Lcom/sec/internal/ims/csh/VideoShareModule;->getSession(J)Lcom/sec/internal/ims/csh/VideoShare;

    move-result-object p1

    return-object p1
.end method

.method public getSession(I)Lcom/sec/internal/ims/csh/VideoShare;
    .locals 4
    .param p1, "sessionId"    # I

    .line 578
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mCache:Lcom/sec/internal/ims/csh/CshCache;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/csh/CshCache;->getSession(I)Lcom/sec/internal/ims/csh/IContentShare;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/csh/VideoShare;
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 579
    :catch_0
    move-exception v0

    .line 580
    .local v0, "e":Ljava/lang/ClassCastException;
    sget-object v1, Lcom/sec/internal/ims/csh/VideoShareModule;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " is not Video Share"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 582
    .end local v0    # "e":Ljava/lang/ClassCastException;
    const/4 v0, 0x0

    return-object v0
.end method

.method public getSession(J)Lcom/sec/internal/ims/csh/VideoShare;
    .locals 5
    .param p1, "sharedId"    # J

    .line 563
    const/4 v0, 0x0

    .line 565
    .local v0, "session":Lcom/sec/internal/ims/csh/VideoShare;
    :try_start_0
    invoke-super {p0, p1, p2}, Lcom/sec/internal/ims/csh/CshModuleBase;->getSession(J)Lcom/sec/internal/ims/csh/IContentShare;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/csh/VideoShare;
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v1

    .line 568
    goto :goto_0

    .line 566
    :catch_0
    move-exception v1

    .line 567
    .local v1, "e":Ljava/lang/ClassCastException;
    sget-object v2, Lcom/sec/internal/ims/csh/VideoShareModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " is not Video Share"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 569
    .end local v1    # "e":Ljava/lang/ClassCastException;
    :goto_0
    return-object v0
.end method

.method public handleIntent(Landroid/content/Intent;)V
    .locals 1
    .param p1, "intent"    # Landroid/content/Intent;

    .line 854
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mVshTranslation:Lcom/sec/internal/ims/csh/VshTranslation;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/csh/VshTranslation;->handleIntent(Landroid/content/Intent;)V

    .line 855
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 2
    .param p1, "msg"    # Landroid/os/Message;

    .line 768
    invoke-super {p0, p1}, Lcom/sec/internal/ims/csh/CshModuleBase;->handleMessage(Landroid/os/Message;)V

    .line 771
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_3

    const/4 v1, 0x3

    if-eq v0, v1, :cond_2

    const/4 v1, 0x4

    if-eq v0, v1, :cond_1

    const/4 v1, 0x5

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 785
    :cond_0
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/csh/VideoShareModule;->cancelShare(J)V

    .line 786
    goto :goto_0

    .line 781
    :cond_1
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    .line 782
    .local v0, "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v1, v0, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/csh/event/VshSessionTerminatedEvent;

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/csh/VideoShareModule;->vshSessionTerminatedEvent(Lcom/sec/internal/ims/csh/event/VshSessionTerminatedEvent;)V

    .line 783
    goto :goto_0

    .line 777
    .end local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    :cond_2
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    .line 778
    .restart local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v1, v0, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/csh/event/VshSessionEstablishedEvent;

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/csh/VideoShareModule;->vshSessionEstablishedEvent(Lcom/sec/internal/ims/csh/event/VshSessionEstablishedEvent;)V

    .line 779
    goto :goto_0

    .line 773
    .end local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    :cond_3
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    .line 774
    .restart local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v1, v0, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/csh/event/VshIncomingSessionEvent;

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/csh/VideoShareModule;->vshIncomingSessionEvent(Lcom/sec/internal/ims/csh/event/VshIncomingSessionEvent;)V

    .line 775
    nop

    .line 790
    .end local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    :goto_0
    return-void
.end method

.method public isVsEnabled(II)Z
    .locals 4
    .param p1, "networkType"    # I
    .param p2, "phoneId"    # I

    .line 901
    sget-object v0, Lcom/sec/internal/ims/csh/VideoShareModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "networkType is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", VsAuth is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mVsAuth:[I

    aget v2, v2, p2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 902
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mVsAuth:[I

    aget v1, v0, p2

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 903
    return v2

    .line 904
    :cond_0
    aget v1, v0, p2

    const/4 v3, 0x1

    and-int/2addr v1, v3

    if-lez v1, :cond_1

    .line 905
    return v3

    .line 908
    :cond_1
    packed-switch p1, :pswitch_data_0

    .line 928
    :pswitch_0
    return v2

    .line 910
    :pswitch_1
    aget v0, v0, p2

    and-int/lit8 v0, v0, 0x2

    if-lez v0, :cond_2

    move v2, v3

    :cond_2
    return v2

    .line 925
    :pswitch_2
    aget v0, v0, p2

    and-int/lit8 v0, v0, 0x10

    if-lez v0, :cond_3

    move v2, v3

    :cond_3
    return v2

    .line 922
    :pswitch_3
    aget v0, v0, p2

    and-int/lit8 v0, v0, 0x8

    if-lez v0, :cond_4

    move v2, v3

    :cond_4
    return v2

    .line 918
    :pswitch_4
    aget v0, v0, p2

    and-int/lit8 v0, v0, 0x4

    if-lez v0, :cond_5

    move v2, v3

    :cond_5
    return v2

    nop

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_4
        :pswitch_0
        :pswitch_4
        :pswitch_4
        :pswitch_0
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_4
        :pswitch_2
        :pswitch_0
        :pswitch_3
        :pswitch_0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public notifyApprochingVsMaxDuration(JI)V
    .locals 1
    .param p1, "sharedId"    # J
    .param p3, "remainingTime"    # I

    .line 687
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mVshTranslation:Lcom/sec/internal/ims/csh/VshTranslation;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/csh/VshTranslation;->broadcastApproachingVsMaxDuration(JI)V

    .line 688
    return-void
.end method

.method public notityIncommingSession(JLcom/sec/ims/util/ImsUri;Ljava/lang/String;)V
    .locals 9
    .param p1, "sharedId"    # J
    .param p3, "contactUri"    # Lcom/sec/ims/util/ImsUri;
    .param p4, "filePath"    # Ljava/lang/String;

    .line 657
    const/4 v0, 0x0

    .line 658
    .local v0, "hasActiveCall":Z
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 659
    .local v1, "activeCalls":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;>;"
    iget-object v2, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mActiveCallLists:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    .line 660
    .local v3, "phoneId":Ljava/lang/Integer;
    iget-object v4, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mActiveCallLists:Ljava/util/Map;

    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    move-object v1, v4

    check-cast v1, Ljava/util/List;

    .line 661
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;

    .line 662
    .local v5, "call":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->isConnected()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 663
    iget-object v6, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    iget-object v7, v5, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->mNumber:Ljava/lang/String;

    const/4 v8, 0x1

    invoke-virtual {v6, v7, v8}, Lcom/sec/internal/ims/util/UriGenerator;->getNormalizedUri(Ljava/lang/String;Z)Lcom/sec/ims/util/ImsUri;

    move-result-object v6

    .line 664
    .local v6, "uri":Lcom/sec/ims/util/ImsUri;
    if-eqz v6, :cond_0

    invoke-virtual {v6, p3}, Lcom/sec/ims/util/ImsUri;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    .line 665
    const/4 v0, 0x1

    .line 666
    goto :goto_2

    .line 669
    .end local v5    # "call":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    .end local v6    # "uri":Lcom/sec/ims/util/ImsUri;
    :cond_0
    goto :goto_1

    .line 670
    .end local v3    # "phoneId":Ljava/lang/Integer;
    :cond_1
    :goto_2
    goto :goto_0

    .line 671
    :cond_2
    sget-object v2, Lcom/sec/internal/ims/csh/VideoShareModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ActiveCall result = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 672
    if-nez v0, :cond_3

    .line 673
    const/4 v2, 0x5

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {p0, v2, v3}, Lcom/sec/internal/ims/csh/VideoShareModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/csh/VideoShareModule;->sendMessage(Landroid/os/Message;)Z

    goto :goto_3

    .line 675
    :cond_3
    iget-object v2, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mVshTranslation:Lcom/sec/internal/ims/csh/VshTranslation;

    invoke-virtual {v2, p1, p2, p3, p4}, Lcom/sec/internal/ims/csh/VshTranslation;->broadcastIncomming(JLcom/sec/ims/util/ImsUri;Ljava/lang/String;)V

    .line 677
    :goto_3
    return-void
.end method

.method public onCallStateChanged(ILjava/util/List;)V
    .locals 1
    .param p1, "phoneId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;",
            ">;)V"
        }
    .end annotation

    .line 352
    .local p2, "calls":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;>;"
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0, p2}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>(Ljava/util/Collection;)V

    invoke-direct {p0, p1, v0}, Lcom/sec/internal/ims/csh/VideoShareModule;->processCallStateChanged(ILjava/util/concurrent/CopyOnWriteArrayList;)V

    .line 353
    return-void
.end method

.method public onConfigured(I)V
    .locals 3
    .param p1, "phoneId"    # I

    .line 233
    sget-object v0, Lcom/sec/internal/ims/csh/VideoShareModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onConfigured: phoneId = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 234
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/csh/VideoShareModule;->updateFeatures(I)V

    .line 235
    return-void
.end method

.method public onDeregistered(Lcom/sec/ims/ImsRegistration;I)V
    .locals 4
    .param p1, "regiInfo"    # Lcom/sec/ims/ImsRegistration;
    .param p2, "errorCode"    # I

    .line 277
    sget-object v0, Lcom/sec/internal/ims/csh/VideoShareModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onDeregistered"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 278
    invoke-super {p0, p1, p2}, Lcom/sec/internal/ims/csh/CshModuleBase;->onDeregistered(Lcom/sec/ims/ImsRegistration;I)V

    .line 279
    invoke-virtual {p0}, Lcom/sec/internal/ims/csh/VideoShareModule;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v0

    if-nez v0, :cond_0

    .line 280
    sget-object v0, Lcom/sec/internal/ims/csh/VideoShareModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onDeregistered: already deregistered"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 281
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mEnabledFeatures:[J

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v1

    iget-object v2, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mInitialFeatures:[J

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v3

    aget-wide v2, v2, v3

    aput-wide v2, v0, v1

    .line 283
    return-void

    .line 286
    :cond_0
    const/4 v0, -0x1

    iput v0, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mRegistrationId:I

    .line 287
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/csh/VideoShareModule;->updateServiceStatus(I)V

    .line 288
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mEnabledFeatures:[J

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v1

    iget-object v2, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mInitialFeatures:[J

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v3

    aget-wide v2, v2, v3

    aput-wide v2, v0, v1

    .line 289
    return-void
.end method

.method public onNetworkChanged(Lcom/sec/internal/ims/net/NetworkEvent;I)V
    .locals 9
    .param p1, "event"    # Lcom/sec/internal/ims/net/NetworkEvent;
    .param p2, "phoneId"    # I

    .line 293
    const/4 v0, 0x0

    .line 294
    .local v0, "network":I
    const/4 v1, 0x0

    .line 296
    .local v1, "hasVideoShareSupport":Z
    iget-boolean v2, p1, Lcom/sec/internal/ims/net/NetworkEvent;->isWifiConnected:Z

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    .line 297
    const/16 v0, 0x12

    goto :goto_0

    .line 299
    :cond_0
    iget v0, p1, Lcom/sec/internal/ims/net/NetworkEvent;->network:I

    .line 302
    :goto_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/csh/VideoShareModule;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v2

    if-eqz v2, :cond_5

    .line 303
    sget-object v2, Lcom/sec/internal/ims/csh/VideoShareModule;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onNetworkChanged: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, " network: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 305
    iget-object v2, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mNetworkType:[I

    aget v2, v2, p2

    if-eq v0, v2, :cond_2

    const/4 v2, 0x3

    if-ne v0, v2, :cond_2

    .line 307
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1
    iget-object v4, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mCache:Lcom/sec/internal/ims/csh/CshCache;

    invoke-virtual {v4}, Lcom/sec/internal/ims/csh/CshCache;->getSize()I

    move-result v4

    if-ge v2, v4, :cond_2

    .line 308
    iget-object v4, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mCache:Lcom/sec/internal/ims/csh/CshCache;

    invoke-virtual {v4, v2}, Lcom/sec/internal/ims/csh/CshCache;->getSessionAt(I)Lcom/sec/internal/ims/csh/IContentShare;

    move-result-object v4

    .line 309
    .local v4, "session":Lcom/sec/internal/ims/csh/IContentShare;
    const-wide/16 v5, -0x1

    .line 311
    .local v5, "shareId":J
    if-eqz v4, :cond_1

    .line 312
    invoke-interface {v4}, Lcom/sec/internal/ims/csh/IContentShare;->getContent()Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v7

    iget v7, v7, Lcom/sec/internal/ims/csh/CshInfo;->shareType:I

    const/4 v8, 0x2

    if-ne v7, v8, :cond_1

    .line 313
    invoke-interface {v4}, Lcom/sec/internal/ims/csh/IContentShare;->getContent()Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v7

    iget v7, v7, Lcom/sec/internal/ims/csh/CshInfo;->shareDirection:I

    if-ne v7, v3, :cond_1

    .line 315
    invoke-interface {v4}, Lcom/sec/internal/ims/csh/IContentShare;->getContent()Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v7

    iget-wide v5, v7, Lcom/sec/internal/ims/csh/CshInfo;->shareId:J

    .line 316
    const/4 v7, 0x5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-virtual {p0, v7, v8}, Lcom/sec/internal/ims/csh/VideoShareModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v7

    invoke-virtual {p0, v7}, Lcom/sec/internal/ims/csh/VideoShareModule;->sendMessage(Landroid/os/Message;)Z

    .line 307
    .end local v4    # "session":Lcom/sec/internal/ims/csh/IContentShare;
    .end local v5    # "shareId":J
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 321
    .end local v2    # "i":I
    :cond_2
    iget-object v2, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mNetworkType:[I

    aget v2, v2, p2

    if-eq v0, v2, :cond_5

    .line 322
    invoke-virtual {p0, v0, p2}, Lcom/sec/internal/ims/csh/VideoShareModule;->isVsEnabled(II)Z

    move-result v1

    .line 324
    iget-object v2, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mHasVideoShareSupport:[Z

    aget-boolean v2, v2, p2

    if-eq v2, v1, :cond_4

    .line 325
    if-eqz v1, :cond_3

    .line 326
    sget-object v2, Lcom/sec/internal/ims/csh/VideoShareModule;->LOG_TAG:Ljava/lang/String;

    const-string v3, "enable VSH"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 327
    iget-object v2, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mEnabledFeatures:[J

    sget v3, Lcom/sec/ims/options/Capabilities;->FEATURE_VSH:I

    int-to-long v3, v3

    aput-wide v3, v2, p2

    goto :goto_2

    .line 329
    :cond_3
    sget-object v2, Lcom/sec/internal/ims/csh/VideoShareModule;->LOG_TAG:Ljava/lang/String;

    const-string v3, "disable VSH"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 330
    iget-object v2, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mEnabledFeatures:[J

    const-wide/16 v3, 0x0

    aput-wide v3, v2, p2

    .line 335
    :goto_2
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v2

    sget-object v3, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->NAME:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 336
    .local v2, "discoveryModule":Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    invoke-virtual {v2, p2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->updateOwnCapabilities(I)V

    .line 337
    const/16 v3, 0x12

    if-eq v0, v3, :cond_4

    iget-object v4, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mNetworkType:[I

    aget v4, v4, p2

    if-eq v4, v3, :cond_4

    .line 339
    invoke-virtual {v2, v1, p2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->exchangeCapabilitiesForVSHOnRegi(ZI)V

    .line 343
    .end local v2    # "discoveryModule":Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    :cond_4
    iget-object v2, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mHasVideoShareSupport:[Z

    aput-boolean v1, v2, p2

    .line 347
    :cond_5
    iget-object v2, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mNetworkType:[I

    aput v0, v2, p2

    .line 348
    return-void
.end method

.method public onRegistered(Lcom/sec/ims/ImsRegistration;)V
    .locals 7
    .param p1, "regiInfo"    # Lcom/sec/ims/ImsRegistration;

    .line 239
    invoke-super {p0, p1}, Lcom/sec/internal/ims/csh/CshModuleBase;->onRegistered(Lcom/sec/ims/ImsRegistration;)V

    .line 240
    sget-object v0, Lcom/sec/internal/ims/csh/VideoShareModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onRegistered() phoneId = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", services : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getServices()Ljava/util/Set;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 242
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    .line 243
    .local v0, "imsProfile":Lcom/sec/ims/settings/ImsProfile;
    if-eqz v0, :cond_0

    .line 244
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/csh/VideoShareModule;->getRegistrationInfoId(Lcom/sec/ims/ImsRegistration;)I

    move-result v1

    iput v1, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mRegistrationId:I

    .line 247
    :cond_0
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/csh/VideoShareModule;->updateServiceStatus(I)V

    .line 249
    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mContext:Landroid/content/Context;

    .line 250
    const-string/jumbo v2, "phone"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/TelephonyManager;

    .line 251
    .local v1, "tm":Landroid/telephony/TelephonyManager;
    if-eqz v1, :cond_2

    .line 252
    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getNetworkType()I

    move-result v2

    .line 253
    .local v2, "networkType":I
    iget-object v3, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mNetworkType:[I

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v4

    aget v3, v3, v4

    const/16 v4, 0x12

    if-eq v3, v4, :cond_1

    .line 254
    iget-object v3, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mNetworkType:[I

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v4

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/csh/VideoShareModule;->blurNetworkType(I)I

    move-result v5

    aput v5, v3, v4

    .line 256
    :cond_1
    sget-object v3, Lcom/sec/internal/ims/csh/VideoShareModule;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onRegistered: mNetworkType="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mNetworkType:[I

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v6

    aget v5, v5, v6

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 259
    .end local v2    # "networkType":I
    :cond_2
    iget-object v2, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mHasVideoShareSupport:[Z

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v3

    iget-object v4, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mNetworkType:[I

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v5

    aget v4, v4, v5

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v5

    invoke-virtual {p0, v4, v5}, Lcom/sec/internal/ims/csh/VideoShareModule;->isVsEnabled(II)Z

    move-result v4

    aput-boolean v4, v2, v3

    .line 260
    iget-object v2, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mHasVideoShareSupport:[Z

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v3

    aget-boolean v2, v2, v3

    if-eqz v2, :cond_3

    .line 261
    sget-object v2, Lcom/sec/internal/ims/csh/VideoShareModule;->LOG_TAG:Ljava/lang/String;

    const-string v3, "enable VSH"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 262
    iget-object v2, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mEnabledFeatures:[J

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v3

    sget v4, Lcom/sec/ims/options/Capabilities;->FEATURE_VSH:I

    int-to-long v4, v4

    aput-wide v4, v2, v3

    goto :goto_0

    .line 264
    :cond_3
    sget-object v2, Lcom/sec/internal/ims/csh/VideoShareModule;->LOG_TAG:Ljava/lang/String;

    const-string v3, "disable VSH"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 265
    iget-object v2, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mEnabledFeatures:[J

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v3

    const-wide/16 v4, 0x0

    aput-wide v4, v2, v3

    .line 270
    :goto_0
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v2

    sget-object v3, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->NAME:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 271
    .local v2, "discoveryModule":Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->updateOwnCapabilities(I)V

    .line 272
    iget-object v3, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mHasVideoShareSupport:[Z

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v4

    aget-boolean v3, v3, v4

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->exchangeCapabilitiesForVSHOnRegi(ZI)V

    .line 273
    return-void
.end method

.method public onServiceSwitched(ILandroid/content/ContentValues;)V
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "switchStatus"    # Landroid/content/ContentValues;

    .line 194
    sget-object v0, Lcom/sec/internal/ims/csh/VideoShareModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onServiceSwitched: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 195
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/csh/VideoShareModule;->updateFeatures(I)V

    .line 196
    return-void
.end method

.method public resetVshVideoDisplay(Lcom/sec/internal/ims/csh/event/VshVideoDisplayParams;)V
    .locals 1
    .param p1, "params"    # Lcom/sec/internal/ims/csh/event/VshVideoDisplayParams;

    .line 866
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mImsService:Lcom/sec/internal/ims/csh/IvshServiceInterface;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/csh/IvshServiceInterface;->resetVshVideoDisplay(Lcom/sec/internal/ims/csh/event/VshVideoDisplayParams;)V

    .line 867
    return-void
.end method

.method public setVshPhoneOrientation(Lcom/sec/internal/ims/csh/VshOrientation;)V
    .locals 1
    .param p1, "orientation"    # Lcom/sec/internal/ims/csh/VshOrientation;

    .line 858
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mImsService:Lcom/sec/internal/ims/csh/IvshServiceInterface;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/csh/IvshServiceInterface;->setVshPhoneOrientation(Lcom/sec/internal/ims/csh/VshOrientation;)V

    .line 859
    return-void
.end method

.method public setVshVideoDisplay(Lcom/sec/internal/ims/csh/event/VshVideoDisplayParams;)V
    .locals 1
    .param p1, "params"    # Lcom/sec/internal/ims/csh/event/VshVideoDisplayParams;

    .line 862
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mImsService:Lcom/sec/internal/ims/csh/IvshServiceInterface;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/csh/IvshServiceInterface;->setVshVideoDisplay(Lcom/sec/internal/ims/csh/event/VshVideoDisplayParams;)V

    .line 863
    return-void
.end method

.method public start()V
    .locals 3

    .line 200
    invoke-virtual {p0}, Lcom/sec/internal/ims/csh/VideoShareModule;->isRunning()Z

    move-result v0

    if-nez v0, :cond_0

    .line 201
    sget-object v0, Lcom/sec/internal/ims/csh/VideoShareModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start: "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 203
    invoke-super {p0}, Lcom/sec/internal/ims/csh/CshModuleBase;->start()V

    .line 204
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mImsService:Lcom/sec/internal/ims/csh/IvshServiceInterface;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-interface {v0, p0, v1, v2}, Lcom/sec/internal/ims/csh/IvshServiceInterface;->registerForVshIncomingSession(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 205
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mImsService:Lcom/sec/internal/ims/csh/IvshServiceInterface;

    const/4 v1, 0x3

    invoke-interface {v0, p0, v1, v2}, Lcom/sec/internal/ims/csh/IvshServiceInterface;->registerForVshSessionEstablished(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 206
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mImsService:Lcom/sec/internal/ims/csh/IvshServiceInterface;

    const/4 v1, 0x4

    invoke-interface {v0, p0, v1, v2}, Lcom/sec/internal/ims/csh/IvshServiceInterface;->registerForVshSessionTerminated(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 208
    :cond_0
    return-void
.end method

.method public stop()V
    .locals 3

    .line 212
    sget-object v0, Lcom/sec/internal/ims/csh/VideoShareModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "stop: "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 214
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mCache:Lcom/sec/internal/ims/csh/CshCache;

    invoke-virtual {v1}, Lcom/sec/internal/ims/csh/CshCache;->getSize()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 215
    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mCache:Lcom/sec/internal/ims/csh/CshCache;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/csh/CshCache;->getSessionAt(I)Lcom/sec/internal/ims/csh/IContentShare;

    move-result-object v1

    invoke-interface {v1}, Lcom/sec/internal/ims/csh/IContentShare;->getContent()Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v1

    iget v1, v1, Lcom/sec/internal/ims/csh/CshInfo;->shareType:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    .line 216
    sget-object v1, Lcom/sec/internal/ims/csh/VideoShareModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Vsh Session is alive!!!"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 217
    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mCache:Lcom/sec/internal/ims/csh/CshCache;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/csh/CshCache;->getSessionAt(I)Lcom/sec/internal/ims/csh/IContentShare;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/csh/VideoShare;

    .line 218
    .local v1, "session":Lcom/sec/internal/ims/csh/VideoShare;
    invoke-virtual {v1}, Lcom/sec/internal/ims/csh/VideoShare;->sessionFailed()V

    .line 214
    .end local v1    # "session":Lcom/sec/internal/ims/csh/VideoShare;
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 222
    .end local v0    # "i":I
    :cond_1
    invoke-super {p0}, Lcom/sec/internal/ims/csh/CshModuleBase;->stop()V

    .line 224
    invoke-direct {p0}, Lcom/sec/internal/ims/csh/VideoShareModule;->disableVshFeature()V

    .line 226
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mImsService:Lcom/sec/internal/ims/csh/IvshServiceInterface;

    invoke-interface {v0, p0}, Lcom/sec/internal/ims/csh/IvshServiceInterface;->unregisterForVshIncomingSession(Landroid/os/Handler;)V

    .line 227
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mImsService:Lcom/sec/internal/ims/csh/IvshServiceInterface;

    invoke-interface {v0, p0}, Lcom/sec/internal/ims/csh/IvshServiceInterface;->unregisterForVshSessionEstablished(Landroid/os/Handler;)V

    .line 228
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mImsService:Lcom/sec/internal/ims/csh/IvshServiceInterface;

    invoke-interface {v0, p0}, Lcom/sec/internal/ims/csh/IvshServiceInterface;->unregisterForVshSessionTerminated(Landroid/os/Handler;)V

    .line 229
    return-void
.end method

.method public toggleCamera(J)V
    .locals 4
    .param p1, "sharedId"    # J

    .line 521
    sget-object v0, Lcom/sec/internal/ims/csh/VideoShareModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "toggleCamera sharedId "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 522
    invoke-virtual {p0, p1, p2}, Lcom/sec/internal/ims/csh/VideoShareModule;->getSession(J)Lcom/sec/internal/ims/csh/VideoShare;

    move-result-object v0

    .line 523
    .local v0, "session":Lcom/sec/internal/ims/csh/VideoShare;
    if-eqz v0, :cond_0

    .line 524
    new-instance v1, Lcom/sec/internal/ims/csh/event/VshSwitchCameraParams;

    new-instance v2, Lcom/sec/internal/ims/csh/VideoShareModule$3;

    invoke-direct {v2, p0}, Lcom/sec/internal/ims/csh/VideoShareModule$3;-><init>(Lcom/sec/internal/ims/csh/VideoShareModule;)V

    invoke-direct {v1, v2}, Lcom/sec/internal/ims/csh/event/VshSwitchCameraParams;-><init>(Lcom/sec/internal/ims/csh/ICshSuccessCallback;)V

    .line 535
    .local v1, "params":Lcom/sec/internal/ims/csh/event/VshSwitchCameraParams;
    iget-object v2, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mImsService:Lcom/sec/internal/ims/csh/IvshServiceInterface;

    invoke-interface {v2, v1}, Lcom/sec/internal/ims/csh/IvshServiceInterface;->switchCamera(Lcom/sec/internal/ims/csh/event/VshSwitchCameraParams;)V

    .line 536
    .end local v1    # "params":Lcom/sec/internal/ims/csh/event/VshSwitchCameraParams;
    goto :goto_0

    .line 537
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/csh/VideoShareModule;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Detected illegal share id passed from intent. Was "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 539
    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mVshTranslation:Lcom/sec/internal/ims/csh/VshTranslation;

    invoke-virtual {v1}, Lcom/sec/internal/ims/csh/VshTranslation;->broadcastCommunicationError()V

    .line 541
    :goto_0
    return-void
.end method

.method protected updateServiceStatus(I)V
    .locals 4
    .param p1, "phoneId"    # I

    .line 934
    invoke-super {p0, p1}, Lcom/sec/internal/ims/csh/CshModuleBase;->updateServiceStatus(I)V

    .line 937
    iget-boolean v0, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mIsDuringMultipartyCall:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/sec/internal/ims/csh/VideoShareModule;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mEnabledFeatures:[J

    aget-wide v0, v0, p1

    sget v2, Lcom/sec/ims/options/Capabilities;->FEATURE_VSH:I

    int-to-long v2, v2

    .line 938
    invoke-static {v0, v1, v2, v3}, Lcom/sec/internal/ims/config/ImsUtil;->hasFeature(JJ)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mRemoteCapabilities:Lcom/sec/ims/options/Capabilities;

    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_VSH:I

    .line 939
    invoke-virtual {v0, v1}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 941
    .local v0, "status":Z
    :goto_0
    iget-boolean v1, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mIsServiceReady:Z

    if-eq v1, v0, :cond_2

    .line 942
    iput-boolean v0, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mIsServiceReady:Z

    .line 943
    if-eqz v0, :cond_1

    .line 944
    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mVshTranslation:Lcom/sec/internal/ims/csh/VshTranslation;

    invoke-virtual {v1}, Lcom/sec/internal/ims/csh/VshTranslation;->broadcastServiceReady()V

    goto :goto_1

    .line 946
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShareModule;->mVshTranslation:Lcom/sec/internal/ims/csh/VshTranslation;

    invoke-virtual {v1}, Lcom/sec/internal/ims/csh/VshTranslation;->broadcastServiceNotReady()V

    .line 949
    :cond_2
    :goto_1
    return-void
.end method
