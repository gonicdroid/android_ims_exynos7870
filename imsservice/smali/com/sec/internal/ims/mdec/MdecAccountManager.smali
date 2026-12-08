.class public Lcom/sec/internal/ims/mdec/MdecAccountManager;
.super Ljava/lang/Object;
.source "MdecAccountManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/mdec/MdecAccountManager$InternalHandler;,
        Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;
    }
.end annotation


# static fields
.field public static final CMC_DEVICE_TYPE_PROP:Ljava/lang/String; = "ro.cmc.device_type"

.field public static final CMC_VERSION_PROP:Ljava/lang/String; = "ro.cmc.version"

.field private static final EVENT_MDEC_DEVICE_CHANGED:I = 0x5

.field private static final EVENT_MDEC_NW_PREF_CHANGED:I = 0x6

.field private static final EVENT_SA_REQUEST:I = 0x1

.field private static final EVENT_SA_UPDATE:I = 0x2

.field private static final EVENT_START_MDEC_REGISTRATION:I = 0x3

.field private static final EVENT_STOP_MDEC_REGISTRATION:I = 0x4

.field private static final LOG_TAG:Ljava/lang/String; = "MdecAccountManager"

.field private static final MDEC_ACCOUNT_SP:Ljava/lang/String; = "mdecaccount"

.field public static MDEC_CALLFORKING_VERSION:D = 0.0

.field private static final MDEC_NAME:Ljava/lang/String; = "SamsungMDC"

.field public static final MDEC_SATOKEN_DEFAULT:Ljava/lang/String; = "default_token"

.field private static final MDEC_SATOKEN_SP:Ljava/lang/String; = "accesstoken"

.field private static final MDEC_SAURL_DEFAULT:Ljava/lang/String; = "us-auth2.samsungosp.comus-aut"

.field private static final MDEC_SAURL_SP:Ljava/lang/String; = "saurl"

.field private static final PD_PROFILE_NAME:Ljava/lang/String; = "SamsungMDC_PD"

.field private static final SD_PROFILE_NAME:Ljava/lang/String; = "SamsungMDC_SD"

.field public static final URN_PREFIX:Ljava/lang/String; = "urn:duid:"

.field private static mHandler:Lcom/sec/internal/ims/mdec/MdecAccountManager$InternalHandler;

.field private static mIsMdecServiceInstalled:Z


# instance fields
.field private mContext:Landroid/content/Context;

.field private mDeviceList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mDomain:Ljava/lang/String;

.field private mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

.field private mHandlerThread:Landroid/os/HandlerThread;

.field private mImpi:Ljava/lang/String;

.field private mIsMdecProfileAdded:Z

.field private mMdecInfo:Lcom/sec/internal/ims/mdec/MdecInfo;

.field private mMdecSetting:Lcom/sec/internal/ims/mdec/MdecSettingManager;

.field private mPassword:Ljava/lang/String;

.field private mPhoneCount:I

.field private mPort:I

.field private mProfileMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/sec/ims/settings/ImsProfile;",
            ">;"
        }
    .end annotation
.end field

.field private mProfileUpdatedResult:Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;

.field private mRegiEventNotifyHostInfo:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mSaService:Lcom/sec/internal/ims/mdec/MdecSAManager;

.field private mSaToken:Ljava/lang/String;

.field private mSaUrl:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 67
    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    sput-wide v0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->MDEC_CALLFORKING_VERSION:D

    .line 71
    const/4 v0, 0x1

    sput-boolean v0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mIsMdecServiceInstalled:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 11
    .param p1, "context"    # Landroid/content/Context;

    .line 103
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 74
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mProfileMap:Ljava/util/Map;

    .line 76
    const/16 v0, 0x1f40

    iput v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mPort:I

    .line 77
    const-string v0, ""

    iput-object v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mImpi:Ljava/lang/String;

    .line 78
    iput-object v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mDomain:Ljava/lang/String;

    .line 79
    iput-object v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mPassword:Ljava/lang/String;

    .line 81
    iput-object v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mSaUrl:Ljava/lang/String;

    .line 82
    iput-object v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mSaToken:Ljava/lang/String;

    .line 86
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mRegiEventNotifyHostInfo:Ljava/util/List;

    .line 87
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mIsMdecProfileAdded:Z

    .line 88
    sget-object v0, Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;->FAILED:Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;

    iput-object v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mProfileUpdatedResult:Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;

    .line 104
    const-string v0, "MdecAccountManager"

    const-string v1, "MdecAccountManager create"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    iput-object p1, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mContext:Landroid/content/Context;

    .line 106
    new-instance v1, Lcom/sec/internal/ims/util/SimpleEventLog;

    const/4 v2, 0x1

    const/16 v3, 0x64

    invoke-direct {v1, p1, v0, v3, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;-><init>(Landroid/content/Context;Ljava/lang/String;IZ)V

    iput-object v1, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    .line 107
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getPhoneCount()I

    move-result v1

    iput v1, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mPhoneCount:I

    .line 108
    iget-object v1, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v3, "cmc_smr_enabled"

    invoke-static {v1, v3, v2}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 109
    new-instance v1, Lcom/sec/internal/ims/mdec/MdecInfo;

    invoke-direct {v1}, Lcom/sec/internal/ims/mdec/MdecInfo;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mMdecInfo:Lcom/sec/internal/ims/mdec/MdecInfo;

    .line 110
    new-instance v1, Lcom/sec/internal/ims/mdec/MdecSettingManager;

    iget-object v3, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mContext:Landroid/content/Context;

    invoke-direct {v1, v3, p0}, Lcom/sec/internal/ims/mdec/MdecSettingManager;-><init>(Landroid/content/Context;Lcom/sec/internal/ims/mdec/MdecAccountManager;)V

    iput-object v1, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mMdecSetting:Lcom/sec/internal/ims/mdec/MdecSettingManager;

    .line 111
    iget-object v1, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mMdecSetting:Lcom/sec/internal/ims/mdec/MdecSettingManager;

    invoke-virtual {v1}, Lcom/sec/internal/ims/mdec/MdecSettingManager;->init()V

    .line 112
    invoke-virtual {p0}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->isSecondaryDevice()Z

    move-result v1

    .line 113
    .local v1, "isSecondaryDevice":Z
    const/4 v3, 0x0

    .local v3, "phoneId":I
    :goto_0
    iget v4, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mPhoneCount:I

    if-ge v3, v4, :cond_4

    .line 114
    iget-object v4, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mContext:Landroid/content/Context;

    const-string v5, "MDMN"

    invoke-static {v4, v5, v3}, Lcom/sec/ims/settings/ImsProfileLoader;->getProfileListWithMnoName(Landroid/content/Context;Ljava/lang/String;I)Ljava/util/List;

    move-result-object v4

    .line 116
    .local v4, "list":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/settings/ImsProfile;>;"
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/ims/settings/ImsProfile;

    .line 117
    .local v6, "p":Lcom/sec/ims/settings/ImsProfile;
    invoke-virtual {v6}, Lcom/sec/ims/settings/ImsProfile;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_1

    invoke-virtual {v6}, Lcom/sec/ims/settings/ImsProfile;->getName()Ljava/lang/String;

    move-result-object v7

    const-string v8, "SamsungMDC"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 118
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "MDEC profile found slot: "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 119
    if-eqz v1, :cond_0

    .line 120
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    .line 121
    .local v5, "svc":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    const-string v7, "mmtel"

    invoke-interface {v5, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 122
    const/4 v7, 0x6

    invoke-virtual {v6, v7, v5}, Lcom/sec/ims/settings/ImsProfile;->setServiceSet(ILjava/util/Set;)V

    .line 123
    const/4 v8, 0x5

    invoke-virtual {v6, v8, v5}, Lcom/sec/ims/settings/ImsProfile;->setServiceSet(ILjava/util/Set;)V

    .line 124
    const/16 v9, 0xc

    invoke-virtual {v6, v9, v5}, Lcom/sec/ims/settings/ImsProfile;->setServiceSet(ILjava/util/Set;)V

    .line 125
    const/16 v10, 0xe

    invoke-virtual {v6, v10, v5}, Lcom/sec/ims/settings/ImsProfile;->setServiceSet(ILjava/util/Set;)V

    .line 126
    invoke-virtual {v6, v7, v2}, Lcom/sec/ims/settings/ImsProfile;->setNetworkEnabled(IZ)V

    .line 127
    invoke-virtual {v6, v8, v2}, Lcom/sec/ims/settings/ImsProfile;->setNetworkEnabled(IZ)V

    .line 128
    invoke-virtual {v6, v9, v2}, Lcom/sec/ims/settings/ImsProfile;->setNetworkEnabled(IZ)V

    .line 129
    invoke-virtual {v6, v10, v2}, Lcom/sec/ims/settings/ImsProfile;->setNetworkEnabled(IZ)V

    .line 131
    .end local v5    # "svc":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_0
    iget-object v5, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mProfileMap:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v5, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 132
    goto :goto_2

    .line 134
    .end local v6    # "p":Lcom/sec/ims/settings/ImsProfile;
    :cond_1
    goto :goto_1

    .line 135
    :cond_2
    :goto_2
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 136
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "No pre-defined profile slot: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 113
    .end local v4    # "list":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/settings/ImsProfile;>;"
    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    .line 139
    .end local v3    # "phoneId":I
    :cond_4
    new-instance v0, Lcom/sec/internal/ims/mdec/MdecSAManager;

    iget-object v2, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mContext:Landroid/content/Context;

    invoke-direct {v0, v2, p0}, Lcom/sec/internal/ims/mdec/MdecSAManager;-><init>(Landroid/content/Context;Lcom/sec/internal/ims/mdec/MdecAccountManager;)V

    iput-object v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mSaService:Lcom/sec/internal/ims/mdec/MdecSAManager;

    .line 140
    new-instance v0, Landroid/os/HandlerThread;

    const-string v2, "MdecAccountManagerHandlerThread"

    invoke-direct {v0, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mHandlerThread:Landroid/os/HandlerThread;

    .line 141
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 142
    new-instance v0, Lcom/sec/internal/ims/mdec/MdecAccountManager$InternalHandler;

    iget-object v2, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, p0, v2}, Lcom/sec/internal/ims/mdec/MdecAccountManager$InternalHandler;-><init>(Lcom/sec/internal/ims/mdec/MdecAccountManager;Landroid/os/Looper;)V

    sput-object v0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mHandler:Lcom/sec/internal/ims/mdec/MdecAccountManager$InternalHandler;

    .line 143
    invoke-direct {p0}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->isMdecServiceInstalled()Z

    move-result v0

    sput-boolean v0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mIsMdecServiceInstalled:Z

    .line 144
    invoke-direct {p0}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->initMdecFromPref()V

    .line 145
    return-void
.end method

.method static synthetic access$000(Lcom/sec/internal/ims/mdec/MdecAccountManager;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/mdec/MdecAccountManager;

    .line 56
    invoke-direct {p0}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->onSaUpdated()V

    return-void
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/mdec/MdecAccountManager;Z)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/mdec/MdecAccountManager;
    .param p1, "x1"    # Z

    .line 56
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->startSAServiceInternal(Z)V

    return-void
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/mdec/MdecAccountManager;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/mdec/MdecAccountManager;

    .line 56
    invoke-direct {p0}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->onStartMdecRegistration()V

    return-void
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/mdec/MdecAccountManager;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/mdec/MdecAccountManager;

    .line 56
    invoke-direct {p0}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->onStopMdecRegistration()V

    return-void
.end method

.method private getActiveSimSlot()I
    .locals 2

    .line 588
    const/4 v0, -0x1

    .line 589
    .local v0, "lineSlotIndex":I
    iget-object v1, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mMdecSetting:Lcom/sec/internal/ims/mdec/MdecSettingManager;

    invoke-virtual {v1}, Lcom/sec/internal/ims/mdec/MdecSettingManager;->getActiveSimSlot()I

    move-result v0

    .line 590
    return v0
.end method

.method private getImpuFromLineId()Ljava/lang/String;
    .locals 3

    .line 567
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mMdecSetting:Lcom/sec/internal/ims/mdec/MdecSettingManager;

    invoke-virtual {v0}, Lcom/sec/internal/ims/mdec/MdecSettingManager;->getLineImpu()Ljava/lang/String;

    move-result-object v0

    .line 568
    .local v0, "impu":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getImpuFromLineId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MdecAccountManager"

    invoke-static {v2, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 569
    return-object v0
.end method

.method private getLineId(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "deviceId"    # Ljava/lang/String;

    .line 535
    const-string v0, ""

    .line 536
    .local v0, "lineId":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mMdecSetting:Lcom/sec/internal/ims/mdec/MdecSettingManager;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/mdec/MdecSettingManager;->getLineId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 537
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getLineId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MdecAccountManager"

    invoke-static {v2, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 538
    return-object v0
.end method

.method private getMdecInfo()Lcom/sec/internal/ims/mdec/MdecInfo;
    .locals 2

    .line 510
    const-string v0, "MdecAccountManager"

    const-string v1, "getMdecInfo"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 511
    new-instance v0, Lcom/sec/internal/ims/mdec/MdecInfo;

    invoke-direct {v0}, Lcom/sec/internal/ims/mdec/MdecInfo;-><init>()V

    .line 513
    .local v0, "newMdecInfo":Lcom/sec/internal/ims/mdec/MdecInfo;
    iget-object v1, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mMdecSetting:Lcom/sec/internal/ims/mdec/MdecSettingManager;

    invoke-virtual {v1}, Lcom/sec/internal/ims/mdec/MdecSettingManager;->getCmcSupported()Z

    move-result v1

    iput-boolean v1, v0, Lcom/sec/internal/ims/mdec/MdecInfo;->mOobe:Z

    .line 514
    iget-object v1, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mMdecSetting:Lcom/sec/internal/ims/mdec/MdecSettingManager;

    invoke-virtual {v1}, Lcom/sec/internal/ims/mdec/MdecSettingManager;->getOwnCmcActivation()Z

    move-result v1

    iput-boolean v1, v0, Lcom/sec/internal/ims/mdec/MdecInfo;->mActivation:Z

    .line 515
    iget-object v1, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mMdecSetting:Lcom/sec/internal/ims/mdec/MdecSettingManager;

    invoke-virtual {v1}, Lcom/sec/internal/ims/mdec/MdecSettingManager;->getDeviceType()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/ims/mdec/MdecInfo;->mDeviceType:Ljava/lang/String;

    .line 516
    iget-object v1, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mMdecSetting:Lcom/sec/internal/ims/mdec/MdecSettingManager;

    invoke-virtual {v1}, Lcom/sec/internal/ims/mdec/MdecSettingManager;->getDeviceId()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/ims/mdec/MdecInfo;->mDeviceId:Ljava/lang/String;

    .line 517
    invoke-virtual {p0}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->getAccessTokenFromMdecPref()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/ims/mdec/MdecInfo;->mAccessToken:Ljava/lang/String;

    .line 518
    iget-object v1, v0, Lcom/sec/internal/ims/mdec/MdecInfo;->mDeviceId:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->getLineId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/ims/mdec/MdecInfo;->mLineId:Ljava/lang/String;

    .line 519
    invoke-direct {p0}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->getPrimaryDeviceId()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/ims/mdec/MdecInfo;->mLineOwnerDeviceId:Ljava/lang/String;

    .line 520
    invoke-direct {p0}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->getImpuFromLineId()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/ims/mdec/MdecInfo;->mLineImpu:Ljava/lang/String;

    .line 521
    invoke-direct {p0}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->getPcscfAddressList()Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/ims/mdec/MdecInfo;->mPcscfAddrList:Ljava/util/List;

    .line 522
    iget-object v1, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mSaUrl:Ljava/lang/String;

    iput-object v1, v0, Lcom/sec/internal/ims/mdec/MdecInfo;->mSaServerUrl:Ljava/lang/String;

    .line 523
    invoke-direct {p0}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->getActiveSimSlot()I

    move-result v1

    iput v1, v0, Lcom/sec/internal/ims/mdec/MdecInfo;->mLineSlotIndex:I

    .line 524
    invoke-virtual {p0}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->hasSecondaryDevice()Z

    move-result v1

    iput-boolean v1, v0, Lcom/sec/internal/ims/mdec/MdecInfo;->mHasSd:Z

    .line 525
    iget-object v1, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mMdecSetting:Lcom/sec/internal/ims/mdec/MdecSettingManager;

    invoke-virtual {v1}, Lcom/sec/internal/ims/mdec/MdecSettingManager;->getPreferedNetwork()I

    move-result v1

    iput v1, v0, Lcom/sec/internal/ims/mdec/MdecInfo;->mNetworkPref:I

    .line 526
    iget-object v1, v0, Lcom/sec/internal/ims/mdec/MdecInfo;->mDeviceId:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->isCallAllowedSdByPd(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, v0, Lcom/sec/internal/ims/mdec/MdecInfo;->mCallforkingEnabled:Z

    .line 527
    return-object v0
.end method

.method private getPcscfAddressList()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 542
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 543
    .local v0, "pcscfList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v1, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mMdecSetting:Lcom/sec/internal/ims/mdec/MdecSettingManager;

    invoke-virtual {v1}, Lcom/sec/internal/ims/mdec/MdecSettingManager;->getPcscfAddressList()Ljava/util/List;

    move-result-object v0

    .line 544
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getPcscfAddressList: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MdecAccountManager"

    invoke-static {v2, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 545
    return-object v0
.end method

.method private getPrimaryDeviceId()Ljava/lang/String;
    .locals 5

    .line 573
    const-string v0, ""

    .line 574
    .local v0, "PrimaryDeviceId":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mDeviceList:Ljava/util/List;

    if-eqz v1, :cond_1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 575
    iget-object v1, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mDeviceList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 576
    .local v2, "dId":Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mMdecSetting:Lcom/sec/internal/ims/mdec/MdecSettingManager;

    invoke-virtual {v3, v2}, Lcom/sec/internal/ims/mdec/MdecSettingManager;->getDeviceTypeWithDeviceId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 577
    .local v3, "Type":Ljava/lang/String;
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_0

    const-string/jumbo v4, "pd"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 578
    move-object v0, v2

    .line 579
    goto :goto_1

    .line 581
    .end local v2    # "dId":Ljava/lang/String;
    .end local v3    # "Type":Ljava/lang/String;
    :cond_0
    goto :goto_0

    .line 583
    :cond_1
    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "primaryDeviceId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MdecAccountManager"

    invoke-static {v2, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 584
    return-object v0
.end method

.method private initMdecFromPref()V
    .locals 4

    .line 708
    sget v0, Lcom/sec/internal/ims/imsservice/ImsConstants$Phone;->SLOT_1:I

    iget-object v1, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    const-string v3, "mdecaccount"

    invoke-static {v0, v1, v3, v2, v2}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 711
    .local v0, "newSp":Landroid/content/SharedPreferences;
    const-string v1, "accesstoken"

    const-string v2, "default_token"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mSaToken:Ljava/lang/String;

    .line 712
    const-string/jumbo v1, "saurl"

    const-string/jumbo v2, "us-auth2.samsungosp.comus-aut"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mSaUrl:Ljava/lang/String;

    .line 713
    const-string v1, "MdecAccountManager"

    const-string v2, "initMdecFromPref: "

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 714
    return-void
.end method

.method private isCallAllowedSdByPd(Ljava/lang/String;)Z
    .locals 1
    .param p1, "deviceId"    # Ljava/lang/String;

    .line 559
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mMdecSetting:Lcom/sec/internal/ims/mdec/MdecSettingManager;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/mdec/MdecSettingManager;->isCallAllowedSdByPd(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private isMdecInfoValid(Lcom/sec/internal/ims/mdec/MdecInfo;)Z
    .locals 4
    .param p1, "mdecInfo"    # Lcom/sec/internal/ims/mdec/MdecInfo;

    .line 477
    const/4 v0, 0x0

    const-string v1, "MdecAccountManager"

    if-nez p1, :cond_0

    .line 478
    const-string v2, "isMdecInfoValid mOwnDeviceInfo null"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 479
    return v0

    .line 481
    :cond_0
    iget-object v2, p1, Lcom/sec/internal/ims/mdec/MdecInfo;->mDeviceId:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 482
    const-string v2, "isMdecInfoValid deviceId empty"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 483
    return v0

    .line 484
    :cond_1
    iget-object v2, p1, Lcom/sec/internal/ims/mdec/MdecInfo;->mDeviceType:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 485
    const-string v2, "isMdecInfoValid deviceType empty"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 486
    return v0

    .line 487
    :cond_2
    iget-object v2, p1, Lcom/sec/internal/ims/mdec/MdecInfo;->mAccessToken:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 488
    const-string v2, "isMdecInfoValid accessToken empty"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 489
    return v0

    .line 490
    :cond_3
    iget-object v2, p1, Lcom/sec/internal/ims/mdec/MdecInfo;->mSaServerUrl:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 491
    const-string v2, "isMdecInfoValid SaServierUrl empty"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 492
    return v0

    .line 493
    :cond_4
    iget-object v2, p1, Lcom/sec/internal/ims/mdec/MdecInfo;->mLineId:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_6

    iget-object v2, p1, Lcom/sec/internal/ims/mdec/MdecInfo;->mLineOwnerDeviceId:Ljava/lang/String;

    .line 494
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_6

    iget-object v2, p1, Lcom/sec/internal/ims/mdec/MdecInfo;->mLineImpu:Ljava/lang/String;

    .line 495
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_6

    iget-object v2, p1, Lcom/sec/internal/ims/mdec/MdecInfo;->mPcscfAddrList:Ljava/util/List;

    if-eqz v2, :cond_6

    iget-object v2, p1, Lcom/sec/internal/ims/mdec/MdecInfo;->mPcscfAddrList:Ljava/util/List;

    .line 496
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_5

    goto :goto_0

    .line 504
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isMdecInfoValid: true"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/mdec/MdecInfo;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 505
    const/4 v0, 0x1

    return v0

    .line 497
    :cond_6
    :goto_0
    const-string v2, "isMdecInfoValid something empty"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 498
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isMdecInfoValid DB empty: lineId"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p1, Lcom/sec/internal/ims/mdec/MdecInfo;->mLineId:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " lineOwnerDeviceId:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p1, Lcom/sec/internal/ims/mdec/MdecInfo;->mLineOwnerDeviceId:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " lineImpu:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p1, Lcom/sec/internal/ims/mdec/MdecInfo;->mLineImpu:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " pcscfList:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p1, Lcom/sec/internal/ims/mdec/MdecInfo;->mPcscfAddrList:Ljava/util/List;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " activated:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p1, Lcom/sec/internal/ims/mdec/MdecInfo;->mActivation:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 502
    return v0
.end method

.method private isMdecProfile(Lcom/sec/ims/settings/ImsProfile;)Z
    .locals 1
    .param p1, "p"    # Lcom/sec/ims/settings/ImsProfile;

    .line 763
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getMdecType()I

    move-result v0

    if-eqz v0, :cond_0

    .line 764
    const/4 v0, 0x1

    return v0

    .line 766
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private isMdecProfileInRegisterTask(I)Z
    .locals 1
    .param p1, "phoneId"    # I

    .line 740
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->getMdecRegisterTask(I)Lcom/sec/internal/ims/imsservice/RegisterTask;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private isMdecServiceInstalled()Z
    .locals 4

    .line 770
    const-string v0, "com.samsung.android.mdecservice"

    .line 772
    .local v0, "pkgname":Ljava/lang/String;
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const/16 v2, 0x80

    invoke-virtual {v1, v0, v2}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    .line 774
    .local v1, "appInfo":Landroid/content/pm/ApplicationInfo;
    iget-object v2, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string v3, "isMdecServiceInstalled: true"

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 775
    const/4 v2, 0x1

    return v2

    .line 776
    .end local v1    # "appInfo":Landroid/content/pm/ApplicationInfo;
    :catch_0
    move-exception v1

    .line 777
    .local v1, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    iget-object v2, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string v3, "isMdecServiceInstalled: false"

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 778
    const/4 v2, 0x0

    return v2
.end method

.method private isSdHasCallForkingService()Z
    .locals 2

    .line 553
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mMdecSetting:Lcom/sec/internal/ims/mdec/MdecSettingManager;

    invoke-virtual {v0}, Lcom/sec/internal/ims/mdec/MdecSettingManager;->getDeviceId()Ljava/lang/String;

    move-result-object v0

    .line 554
    .local v0, "deviceId":Ljava/lang/String;
    if-eqz v0, :cond_0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->isCallAllowedSdByPd(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 555
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->getCmcCallActivation(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 554
    :goto_0
    return v1
.end method

.method private onSaUpdated()V
    .locals 3

    .line 692
    const-string v0, "MdecAccountManager"

    const-string v1, "onSaUpdated: "

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 693
    invoke-direct {p0}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->updateMdecPref()V

    .line 694
    sget-object v1, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mHandler:Lcom/sec/internal/ims/mdec/MdecAccountManager$InternalHandler;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/mdec/MdecAccountManager$InternalHandler;->hasMessages(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 695
    return-void

    .line 699
    :cond_0
    iget-boolean v1, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mIsMdecProfileAdded:Z

    if-nez v1, :cond_1

    .line 700
    invoke-virtual {p0}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->startMdecRegistration()V

    goto :goto_0

    .line 702
    :cond_1
    const-string v1, "onSaUpdated: notifyMdecDeviceChanged with access token"

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 703
    invoke-virtual {p0}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->notifyMdecDeviceChanged()V

    .line 705
    :goto_0
    return-void
.end method

.method private onStartMdecRegistration()V
    .locals 5

    .line 256
    sget-boolean v0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mIsMdecServiceInstalled:Z

    if-nez v0, :cond_0

    .line 257
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string/jumbo v1, "onStartMdecRegistration: Mdec not installed"

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 258
    return-void

    .line 260
    :cond_0
    iget-boolean v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mIsMdecProfileAdded:Z

    if-eqz v0, :cond_1

    .line 261
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string/jumbo v1, "onStartMdecRegistration: Mdec Profile is already added"

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 262
    return-void

    .line 264
    :cond_1
    invoke-virtual {p0}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->isMdecActivated()Z

    move-result v0

    if-nez v0, :cond_2

    .line 265
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string/jumbo v1, "onStartMdecRegistration: Mdec not activated"

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 266
    return-void

    .line 268
    :cond_2
    invoke-virtual {p0}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->isMdecCallSupported()Z

    move-result v0

    if-nez v0, :cond_3

    .line 269
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string/jumbo v1, "onStartMdecRegistration: Mdec Call forking not supported"

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 270
    return-void

    .line 273
    :cond_3
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/volte2/VolteServiceModule;->NAME:Ljava/lang/String;

    .line 274
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/volte2/VolteServiceModule;

    .line 275
    .local v0, "vm":Lcom/sec/internal/ims/volte2/VolteServiceModule;
    const-string v1, "MdecAccountManager"

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->isRunning()Z

    move-result v2

    if-nez v2, :cond_4

    .line 276
    const-string v2, "Start VoLteService"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 277
    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->start()V

    .line 279
    :cond_4
    iget-object v2, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mSaUrl:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_5

    iget-object v2, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mSaToken:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_6

    :cond_5
    sget-object v2, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mHandler:Lcom/sec/internal/ims/mdec/MdecAccountManager$InternalHandler;

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/mdec/MdecAccountManager$InternalHandler;->hasMessages(I)Z

    move-result v2

    if-nez v2, :cond_6

    .line 280
    iget-object v1, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string/jumbo v2, "onStartMdecRegistration: request SA"

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 281
    sget-object v1, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mHandler:Lcom/sec/internal/ims/mdec/MdecAccountManager$InternalHandler;

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Lcom/sec/internal/ims/mdec/MdecAccountManager$InternalHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/mdec/MdecAccountManager$InternalHandler;->sendMessage(Landroid/os/Message;)Z

    .line 282
    return-void

    .line 284
    :cond_6
    invoke-virtual {p0}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->updateMdecProfile()Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;

    move-result-object v2

    iput-object v2, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mProfileUpdatedResult:Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;

    .line 285
    iget-object v2, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mProfileUpdatedResult:Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;

    sget-object v4, Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;->FAILED:Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;

    if-eq v2, v4, :cond_9

    .line 286
    invoke-virtual {p0}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->isSecondaryDevice()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-direct {p0}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->isSdHasCallForkingService()Z

    move-result v2

    if-nez v2, :cond_7

    .line 287
    iget-object v1, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string/jumbo v2, "onStartMdecRegistration: SD Mdec Call forking disabled"

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 288
    return-void

    .line 290
    :cond_7
    iget-object v2, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string/jumbo v4, "onStartMdecRegistration: registerProfile"

    invoke-virtual {v2, v4}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 291
    const/4 v2, 0x0

    .local v2, "phoneId":I
    :goto_0
    iget v4, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mPhoneCount:I

    if-ge v2, v4, :cond_8

    .line 292
    invoke-direct {p0, v2}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->registerProfile(I)V

    .line 291
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 294
    .end local v2    # "phoneId":I
    :cond_8
    iput-boolean v3, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mIsMdecProfileAdded:Z

    .line 295
    if-eqz v0, :cond_a

    .line 296
    const-string/jumbo v2, "onStartMdecRegistration: update lineId and deviceId for p2p"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 297
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "urn:duid:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mMdecInfo:Lcom/sec/internal/ims/mdec/MdecInfo;

    iget-object v2, v2, Lcom/sec/internal/ims/mdec/MdecInfo;->mDeviceId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 298
    .local v1, "deviceId":Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mMdecInfo:Lcom/sec/internal/ims/mdec/MdecInfo;

    iget-object v2, v2, Lcom/sec/internal/ims/mdec/MdecInfo;->mLineId:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->setP2pServiceInfo(Ljava/lang/String;Ljava/lang/String;)V

    .line 299
    .end local v1    # "deviceId":Ljava/lang/String;
    goto :goto_1

    .line 301
    :cond_9
    iget-object v1, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string/jumbo v2, "onStartMdecRegistration: updateMdecProfile failed"

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 303
    :cond_a
    :goto_1
    return-void
.end method

.method private onStopMdecRegistration()V
    .locals 3

    .line 317
    iget-boolean v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mIsMdecProfileAdded:Z

    if-nez v0, :cond_0

    .line 318
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string/jumbo v1, "onStopMdecRegistration: no profile added"

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 319
    return-void

    .line 321
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string/jumbo v1, "onStopMdecRegistration: deregisterProfile"

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 322
    const/4 v0, 0x0

    .local v0, "phoneId":I
    :goto_0
    iget v1, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mPhoneCount:I

    if-ge v0, v1, :cond_1

    .line 323
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v1

    .line 324
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->getProfile(I)Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->getId()I

    move-result v2

    .line 323
    invoke-virtual {v1, v2, v0}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->deregisterProfile(II)V

    .line 322
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 326
    .end local v0    # "phoneId":I
    :cond_1
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mIsMdecProfileAdded:Z

    .line 327
    invoke-virtual {p0}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->resetMdecInfo()V

    .line 328
    return-void
.end method

.method private registerProfile(I)V
    .locals 3
    .param p1, "phoneId"    # I

    .line 306
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->getMdecRegisterTask(I)Lcom/sec/internal/ims/imsservice/RegisterTask;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 307
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "registerProfile: RegisterTask is already in the slot ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 309
    return-void

    .line 311
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "registerProfile("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 312
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    .line 313
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->getProfile(I)Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    .line 312
    invoke-virtual {v0, v1, p1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->registerProfile(Lcom/sec/ims/settings/ImsProfile;I)I

    .line 314
    return-void
.end method

.method private startSAServiceInternal(Z)V
    .locals 1
    .param p1, "isLocal"    # Z

    .line 623
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mSaService:Lcom/sec/internal/ims/mdec/MdecSAManager;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/mdec/MdecSAManager;->connectToSamsungAccountService(Z)V

    .line 624
    return-void
.end method

.method private updateMdecPref()V
    .locals 4

    .line 717
    sget v0, Lcom/sec/internal/ims/imsservice/ImsConstants$Phone;->SLOT_1:I

    iget-object v1, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    const-string v3, "mdecaccount"

    invoke-static {v0, v1, v3, v2, v2}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 720
    .local v0, "newSp":Landroid/content/SharedPreferences;
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 722
    .local v1, "editor":Landroid/content/SharedPreferences$Editor;
    iget-object v2, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mSaToken:Ljava/lang/String;

    const-string v3, "accesstoken"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 723
    iget-object v2, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mSaUrl:Ljava/lang/String;

    const-string/jumbo v3, "saurl"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 724
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 726
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "updateMdecPref: token: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mSaToken:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", SaUrl: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mSaUrl:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "MdecAccountManager"

    invoke-static {v3, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 727
    return-void
.end method


# virtual methods
.method public dump()V
    .locals 1

    .line 814
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/SimpleEventLog;->dump()V

    .line 815
    return-void
.end method

.method public getAccessTokenFromMdecPref()Ljava/lang/String;
    .locals 5

    .line 730
    const-string v0, ""

    .line 731
    .local v0, "accestoken":Ljava/lang/String;
    sget v1, Lcom/sec/internal/ims/imsservice/ImsConstants$Phone;->SLOT_1:I

    iget-object v2, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mContext:Landroid/content/Context;

    const/4 v3, 0x0

    const-string v4, "mdecaccount"

    invoke-static {v1, v2, v4, v3, v3}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 734
    .local v1, "sp":Landroid/content/SharedPreferences;
    const-string v2, "accesstoken"

    const-string v3, "default_token"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 735
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getAccessTokenFromMdecPref: token: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "MdecAccountManager"

    invoke-static {v3, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 736
    return-object v0
.end method

.method public getCmcCallActivation(Ljava/lang/String;)Z
    .locals 1
    .param p1, "deviceId"    # Ljava/lang/String;

    .line 563
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mMdecSetting:Lcom/sec/internal/ims/mdec/MdecSettingManager;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/mdec/MdecSettingManager;->getCmcCallActivation(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public getCurrentLineOwnerDeviceId()Ljava/lang/String;
    .locals 1

    .line 598
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mMdecInfo:Lcom/sec/internal/ims/mdec/MdecInfo;

    iget-object v0, v0, Lcom/sec/internal/ims/mdec/MdecInfo;->mLineOwnerDeviceId:Ljava/lang/String;

    return-object v0
.end method

.method public getCurrentLineSlotIndex()I
    .locals 1

    .line 594
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mMdecInfo:Lcom/sec/internal/ims/mdec/MdecInfo;

    iget v0, v0, Lcom/sec/internal/ims/mdec/MdecInfo;->mLineSlotIndex:I

    return v0
.end method

.method public getMdecRegisterTask(I)Lcom/sec/internal/ims/imsservice/RegisterTask;
    .locals 6
    .param p1, "phoneId"    # I

    .line 744
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    .line 745
    .local v0, "regiMgr":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getPendingRegistration(I)Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;

    move-result-object v1

    .line 746
    .local v1, "rtl":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;
    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 747
    const-string v3, "MdecAccountManager"

    const-string v4, "getMdecRegisterTask: rtl is null"

    invoke-static {v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 748
    return-object v2

    .line 750
    :cond_0
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 751
    .local v4, "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->isMdecProfile(Lcom/sec/ims/settings/ImsProfile;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 752
    return-object v4

    .line 754
    .end local v4    # "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    :cond_1
    goto :goto_0

    .line 755
    :cond_2
    return-object v2
.end method

.method public getMdecSaServerUrl()Ljava/lang/String;
    .locals 1

    .line 414
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mMdecInfo:Lcom/sec/internal/ims/mdec/MdecInfo;

    iget-object v0, v0, Lcom/sec/internal/ims/mdec/MdecInfo;->mSaServerUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getProfile(I)Lcom/sec/ims/settings/ImsProfile;
    .locals 3
    .param p1, "phoneId"    # I

    .line 405
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mProfileMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/ims/settings/ImsProfile;

    .line 406
    .local v0, "profile":Lcom/sec/ims/settings/ImsProfile;
    if-nez v0, :cond_0

    .line 407
    const/4 v1, 0x0

    return-object v1

    .line 409
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mProfile = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MdecAccountManager"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 410
    return-object v0
.end method

.method public getProfileUpdatedResult()Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;
    .locals 1

    .line 759
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mProfileUpdatedResult:Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;

    return-object v0
.end method

.method public getRegiEventNotifyHostInfo()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 684
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mRegiEventNotifyHostInfo:Ljava/util/List;

    return-object v0
.end method

.method public hasSecondaryDevice()Z
    .locals 3

    .line 602
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mMdecSetting:Lcom/sec/internal/ims/mdec/MdecSettingManager;

    invoke-virtual {v0}, Lcom/sec/internal/ims/mdec/MdecSettingManager;->getDeviceType()Ljava/lang/String;

    move-result-object v0

    .line 603
    .local v0, "type":Ljava/lang/String;
    const-string/jumbo v1, "pd"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mDeviceList:Ljava/util/List;

    if-eqz v1, :cond_0

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-gt v1, v2, :cond_0

    .line 604
    const-string v1, "MdecAccountManager"

    const-string v2, "hasSecondaryDevice : no SD with current PD"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 605
    const/4 v1, 0x0

    return v1

    .line 607
    :cond_0
    return v2
.end method

.method public initProfile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "newImpu"    # Ljava/lang/String;
    .param p3, "duid"    # Ljava/lang/String;
    .param p4, "accessToken"    # Ljava/lang/String;
    .param p5, "priDeviceIdWithURN"    # Ljava/lang/String;

    .line 375
    const-string v0, "MdecAccountManager"

    const-string v1, "init() build ImsProfile for MDMN"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 376
    const-string/jumbo v1, "sip:"

    invoke-virtual {p2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    .line 377
    const-string v1, ":"

    invoke-virtual {p2, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    add-int/2addr v1, v2

    invoke-virtual {p2, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mImpi:Ljava/lang/String;

    goto :goto_0

    .line 379
    :cond_0
    iput-object p2, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mImpi:Ljava/lang/String;

    .line 382
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mImpi:Ljava/lang/String;

    const-string v3, "@"

    invoke-virtual {v1, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-lez v1, :cond_1

    .line 383
    iget-object v1, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mImpi:Ljava/lang/String;

    const/4 v4, 0x0

    invoke-virtual {v1, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v1, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mPassword:Ljava/lang/String;

    .line 384
    iget-object v1, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mImpi:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v3

    add-int/2addr v3, v2

    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mDomain:Ljava/lang/String;

    .line 385
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "password = "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mPassword:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " / domain = "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mDomain:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 387
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mImpi:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mPassword:Ljava/lang/String;

    .line 390
    :goto_1
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mProfileMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/ims/settings/ImsProfile;

    .line 391
    .local v1, "profile":Lcom/sec/ims/settings/ImsProfile;
    invoke-virtual {v1, p1}, Lcom/sec/ims/settings/ImsProfile;->setName(Ljava/lang/String;)V

    .line 392
    iget v3, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mPort:I

    invoke-virtual {v1, v3}, Lcom/sec/ims/settings/ImsProfile;->setSipPort(I)V

    .line 393
    iget-object v3, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mPassword:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lcom/sec/ims/settings/ImsProfile;->setPassword(Ljava/lang/String;)V

    .line 394
    iget-object v3, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mDomain:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lcom/sec/ims/settings/ImsProfile;->setDomain(Ljava/lang/String;)V

    .line 395
    invoke-virtual {v1, v2}, Lcom/sec/ims/settings/ImsProfile;->setVceConfigEnabled(Z)V

    .line 396
    invoke-virtual {v1, p3}, Lcom/sec/ims/settings/ImsProfile;->setDuid(Ljava/lang/String;)V

    .line 397
    invoke-virtual {v1, p4}, Lcom/sec/ims/settings/ImsProfile;->setAccessToken(Ljava/lang/String;)V

    .line 398
    invoke-virtual {v1, p5}, Lcom/sec/ims/settings/ImsProfile;->setPriDeviceIdWithURN(Ljava/lang/String;)V

    .line 399
    iget-object v3, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mMdecInfo:Lcom/sec/internal/ims/mdec/MdecInfo;

    iget-object v3, v3, Lcom/sec/internal/ims/mdec/MdecInfo;->mDeviceId:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lcom/sec/ims/settings/ImsProfile;->setDisplayName(Ljava/lang/String;)V

    .line 400
    .end local v1    # "profile":Lcom/sec/ims/settings/ImsProfile;
    goto :goto_2

    .line 401
    :cond_2
    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->setAccount(Ljava/lang/String;)V

    .line 402
    return-void
.end method

.method public isMdecActivated()Z
    .locals 1

    .line 549
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mMdecSetting:Lcom/sec/internal/ims/mdec/MdecSettingManager;

    invoke-virtual {v0}, Lcom/sec/internal/ims/mdec/MdecSettingManager;->getOwnCmcActivation()Z

    move-result v0

    return v0
.end method

.method public isMdecCallSupported()Z
    .locals 7

    .line 459
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mMdecSetting:Lcom/sec/internal/ims/mdec/MdecSettingManager;

    invoke-virtual {v0}, Lcom/sec/internal/ims/mdec/MdecSettingManager;->getServiceVersion()Ljava/lang/String;

    move-result-object v0

    .line 460
    .local v0, "version":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_0

    .line 461
    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v3

    sget-wide v5, Lcom/sec/internal/ims/mdec/MdecAccountManager;->MDEC_CALLFORKING_VERSION:D

    cmpl-double v1, v3, v5

    if-ltz v1, :cond_0

    .line 462
    return v2

    .line 464
    :cond_0
    const-string/jumbo v1, "ro.cmc.version"

    const-string v3, ""

    invoke-static {v1, v3}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 465
    .local v1, "versionProp":Ljava/lang/String;
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 466
    invoke-static {v1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v3

    sget-wide v5, Lcom/sec/internal/ims/mdec/MdecAccountManager;->MDEC_CALLFORKING_VERSION:D

    cmpl-double v3, v3, v5

    if-ltz v3, :cond_1

    .line 467
    return v2

    .line 469
    :cond_1
    return v2
.end method

.method public isMdecDeviceActivated()Z
    .locals 1

    .line 680
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mMdecSetting:Lcom/sec/internal/ims/mdec/MdecSettingManager;

    invoke-virtual {v0}, Lcom/sec/internal/ims/mdec/MdecSettingManager;->getOwnCmcActivation()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-boolean v0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mIsMdecServiceInstalled:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isMdecEnabled()Z
    .locals 8

    .line 627
    const-string/jumbo v0, "ro.cmc.version"

    const-string v1, ""

    invoke-static {v0, v1}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 628
    .local v0, "cmc_version":Ljava/lang/String;
    const/4 v1, 0x0

    .line 629
    .local v1, "isEnabled":Z
    const-wide/16 v2, 0x0

    .line 630
    .local v2, "version":D
    sget-boolean v4, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mIsMdecServiceInstalled:Z

    const-string v5, "MdecAccountManager"

    if-nez v4, :cond_0

    .line 631
    const-string v4, "isMdecEnabled: Not installed "

    invoke-static {v5, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 632
    const/4 v4, 0x0

    return v4

    .line 634
    :cond_0
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    .line 635
    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v2

    .line 636
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "isMdecEnabled: from cmc version: "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 638
    :cond_1
    const-wide/high16 v6, 0x4000000000000000L    # 2.0

    cmpl-double v4, v2, v6

    if-ltz v4, :cond_2

    .line 639
    const/4 v1, 0x1

    .line 641
    :cond_2
    if-nez v1, :cond_3

    .line 642
    iget-object v4, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mMdecSetting:Lcom/sec/internal/ims/mdec/MdecSettingManager;

    invoke-virtual {v4}, Lcom/sec/internal/ims/mdec/MdecSettingManager;->getOwnCmcActivation()Z

    move-result v1

    .line 644
    :cond_3
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "isMdecEnabled: "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 645
    return v1
.end method

.method public isMdecProfileAdded()Z
    .locals 1

    .line 473
    iget-boolean v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mIsMdecProfileAdded:Z

    return v0
.end method

.method public isMdecSecondaryDeviceByCmcSetting()Z
    .locals 4

    .line 667
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mMdecSetting:Lcom/sec/internal/ims/mdec/MdecSettingManager;

    const/4 v1, 0x0

    const-string v2, "MdecAccountManager"

    if-nez v0, :cond_0

    .line 668
    const-string v0, "cmcsetting is null"

    invoke-static {v2, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 669
    return v1

    .line 671
    :cond_0
    invoke-virtual {v0}, Lcom/sec/internal/ims/mdec/MdecSettingManager;->getDeviceType()Ljava/lang/String;

    move-result-object v0

    .line 672
    .local v0, "type":Ljava/lang/String;
    const-string/jumbo v3, "sd"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 673
    const-string v1, "isMdecSecondaryDevice: by cmcsetting"

    invoke-static {v2, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 674
    const/4 v1, 0x1

    return v1

    .line 676
    :cond_1
    return v1
.end method

.method public isSecondaryDevice()Z
    .locals 7

    .line 649
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mMdecSetting:Lcom/sec/internal/ims/mdec/MdecSettingManager;

    const/4 v1, 0x0

    const-string v2, "MdecAccountManager"

    if-nez v0, :cond_0

    .line 650
    const-string v0, "cmcsetting is null"

    invoke-static {v2, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 651
    return v1

    .line 653
    :cond_0
    invoke-virtual {v0}, Lcom/sec/internal/ims/mdec/MdecSettingManager;->getDeviceType()Ljava/lang/String;

    move-result-object v0

    .line 654
    .local v0, "type":Ljava/lang/String;
    const-string/jumbo v3, "sd"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_1

    .line 655
    const-string v1, "isSecondaryDevice: by cmcsetting"

    invoke-static {v2, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 656
    return v5

    .line 658
    :cond_1
    const-string/jumbo v4, "ro.cmc.device_type"

    const-string v6, ""

    invoke-static {v4, v6}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 659
    .local v4, "deviceType_prop":Ljava/lang/String;
    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 660
    const-string v1, "isSecondaryDevice: by prop"

    invoke-static {v2, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 661
    return v5

    .line 663
    :cond_2
    return v1
.end method

.method public isWifiOnly()Z
    .locals 2

    .line 611
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mMdecInfo:Lcom/sec/internal/ims/mdec/MdecInfo;

    iget v0, v0, Lcom/sec/internal/ims/mdec/MdecInfo;->mNetworkPref:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public notifyMdecDeviceChanged()V
    .locals 2

    .line 156
    sget-object v0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mHandler:Lcom/sec/internal/ims/mdec/MdecAccountManager$InternalHandler;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/mdec/MdecAccountManager$InternalHandler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 157
    return-void

    .line 159
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mHandler:Lcom/sec/internal/ims/mdec/MdecAccountManager$InternalHandler;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/mdec/MdecAccountManager$InternalHandler;->sendEmptyMessage(I)Z

    .line 160
    return-void
.end method

.method public notifyMdecNwPrefChanged()V
    .locals 4

    .line 163
    sget-object v0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mHandler:Lcom/sec/internal/ims/mdec/MdecAccountManager$InternalHandler;

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/mdec/MdecAccountManager$InternalHandler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 164
    sget-object v0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mHandler:Lcom/sec/internal/ims/mdec/MdecAccountManager$InternalHandler;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/mdec/MdecAccountManager$InternalHandler;->removeMessages(I)V

    .line 166
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mHandler:Lcom/sec/internal/ims/mdec/MdecAccountManager$InternalHandler;

    const-wide/16 v2, 0x258

    invoke-virtual {v0, v1, v2, v3}, Lcom/sec/internal/ims/mdec/MdecAccountManager$InternalHandler;->sendEmptyMessageDelayed(IJ)Z

    .line 167
    return-void
.end method

.method protected onMdecDeviceChanged()V
    .locals 13

    .line 170
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    .line 171
    .local v0, "regiMgr":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    const-string v1, "MdecAccountManager"

    if-nez v0, :cond_0

    .line 172
    const-string v2, "onMdecDeviceChanged: RegistrationManagerBase is null"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 173
    return-void

    .line 176
    :cond_0
    const/4 v2, 0x0

    .local v2, "id":I
    :goto_0
    iget v3, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mPhoneCount:I

    if-ge v2, v3, :cond_2

    .line 177
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->getMdecRegisterTask(I)Lcom/sec/internal/ims/imsservice/RegisterTask;

    move-result-object v3

    .line 178
    .local v3, "mdecTask":Lcom/sec/internal/ims/imsservice/RegisterTask;
    if-eqz v3, :cond_1

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v4

    sget-object v5, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->DEREGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v4, v5, :cond_1

    .line 179
    const-string v4, "onMdecDeviceChanged: deregistering"

    invoke-static {v1, v2, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 180
    return-void

    .line 176
    .end local v3    # "mdecTask":Lcom/sec/internal/ims/imsservice/RegisterTask;
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 184
    .end local v2    # "id":I
    :cond_2
    iget-object v2, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mMdecInfo:Lcom/sec/internal/ims/mdec/MdecInfo;

    iget v2, v2, Lcom/sec/internal/ims/mdec/MdecInfo;->mLineSlotIndex:I

    const/4 v3, -0x1

    if-eq v2, v3, :cond_4

    invoke-virtual {p0}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->isSecondaryDevice()Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_1

    .line 185
    :cond_3
    iget-object v2, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mMdecInfo:Lcom/sec/internal/ims/mdec/MdecInfo;

    iget v2, v2, Lcom/sec/internal/ims/mdec/MdecInfo;->mLineSlotIndex:I

    goto :goto_2

    :cond_4
    :goto_1
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v2

    .line 187
    .local v2, "phoneId":I
    :goto_2
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->getMdecRegisterTask(I)Lcom/sec/internal/ims/imsservice/RegisterTask;

    move-result-object v3

    .line 188
    .local v3, "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    if-eqz v3, :cond_f

    .line 189
    invoke-virtual {p0}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->updateMdecProfile()Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;

    move-result-object v4

    iput-object v4, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mProfileUpdatedResult:Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;

    .line 190
    invoke-virtual {p0}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->isMdecActivated()Z

    move-result v4

    if-eqz v4, :cond_e

    .line 191
    invoke-virtual {p0}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->isSecondaryDevice()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-direct {p0}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->isSdHasCallForkingService()Z

    move-result v4

    if-nez v4, :cond_5

    goto/16 :goto_5

    .line 195
    :cond_5
    iget-object v4, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mProfileUpdatedResult:Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;

    sget-object v5, Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;->NOT_UPDATED:Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;

    if-ne v4, v5, :cond_6

    .line 196
    const-string v4, "onMdecDeviceChanged: Not updated"

    invoke-static {v1, v2, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 197
    return-void

    .line 199
    :cond_6
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getGovernor()Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->isThrottled()Z

    move-result v4

    if-eqz v4, :cond_7

    .line 200
    const-string v4, "onMdecDeviceChanged: releaseThrottle"

    invoke-static {v1, v2, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 201
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getGovernor()Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    move-result-object v4

    const/16 v5, 0x8

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->releaseThrottle(I)V

    .line 206
    :cond_7
    move v4, v2

    .line 207
    .local v4, "lineSlotId":I
    iget-object v5, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mMdecInfo:Lcom/sec/internal/ims/mdec/MdecInfo;

    iget-object v5, v5, Lcom/sec/internal/ims/mdec/MdecInfo;->mDeviceType:Ljava/lang/String;

    const-string/jumbo v6, "pd"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_8

    iget-object v5, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mProfileUpdatedResult:Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;

    sget-object v6, Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;->UPDATED:Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;

    if-ne v5, v6, :cond_8

    .line 209
    iget-object v5, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mMdecInfo:Lcom/sec/internal/ims/mdec/MdecInfo;

    iget v4, v5, Lcom/sec/internal/ims/mdec/MdecInfo;->mLineSlotIndex:I

    .line 212
    :cond_8
    const/4 v5, 0x2

    new-array v6, v5, [Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    sget-object v7, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    const/4 v8, 0x0

    aput-object v7, v6, v8

    sget-object v7, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    const/4 v9, 0x1

    aput-object v7, v6, v9

    invoke-virtual {v3, v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isOneOf([Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;)Z

    move-result v6

    const-string v7, "]"

    if-eqz v6, :cond_b

    .line 213
    const-string v6, "MDEC profile updated"

    invoke-virtual {v3, v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setReason(Ljava/lang/String;)V

    .line 214
    const/16 v10, 0x1d

    invoke-virtual {v3, v10}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 215
    iget-object v10, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mContext:Landroid/content/Context;

    invoke-static {v10}, Lcom/sec/internal/ims/util/os/TelephonyManagerWrapper;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/util/os/ITelephonyManager;

    move-result-object v10

    invoke-interface {v10, v2}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getCallState(I)I

    move-result v10

    if-eqz v10, :cond_9

    .line 217
    const-string v6, "onMdecDeviceChanged: call state not idle"

    invoke-static {v1, v2, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 218
    iput-boolean v9, v3, Lcom/sec/internal/ims/imsservice/RegisterTask;->mHasPendingDeregister:Z

    goto :goto_4

    .line 220
    :cond_9
    iget-object v10, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "onMdecDeviceChanged: deregister slot["

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v10, v7}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 222
    if-eq v4, v2, :cond_a

    goto :goto_3

    :cond_a
    move v9, v8

    :goto_3
    move v7, v9

    .line 223
    .local v7, "localDeregi":Z
    invoke-virtual {v0, v3, v7, v8, v6}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    .line 224
    .end local v7    # "localDeregi":Z
    goto :goto_4

    .line 225
    :cond_b
    new-array v6, v5, [Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    sget-object v10, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONNECTING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    aput-object v10, v6, v8

    sget-object v8, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONNECTED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    aput-object v8, v6, v9

    invoke-virtual {v3, v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isOneOf([Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;)Z

    move-result v6

    if-eqz v6, :cond_c

    .line 226
    iget-object v6, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "onMdecDeviceChanged: stoppdn slot["

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 227
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v6

    invoke-virtual {v0, v6, v3}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->stopPdnConnectivity(ILcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 228
    sget-object v6, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->IDLE:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    invoke-virtual {v3, v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setState(Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;)V

    .line 231
    :cond_c
    :goto_4
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v6

    sget-object v7, Lcom/sec/internal/ims/volte2/VolteServiceModule;->NAME:Ljava/lang/String;

    .line 232
    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v6

    check-cast v6, Lcom/sec/internal/ims/volte2/VolteServiceModule;

    .line 233
    .local v6, "vm":Lcom/sec/internal/ims/volte2/VolteServiceModule;
    if-eqz v6, :cond_d

    .line 234
    const-string v7, "onMdecDeviceChanged: update lineId and deviceId for p2p"

    invoke-static {v1, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 235
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "urn:duid:"

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mMdecInfo:Lcom/sec/internal/ims/mdec/MdecInfo;

    iget-object v7, v7, Lcom/sec/internal/ims/mdec/MdecInfo;->mDeviceId:Ljava/lang/String;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 236
    .local v1, "deviceId":Ljava/lang/String;
    iget-object v7, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mMdecInfo:Lcom/sec/internal/ims/mdec/MdecInfo;

    iget-object v7, v7, Lcom/sec/internal/ims/mdec/MdecInfo;->mLineId:Ljava/lang/String;

    invoke-virtual {v6, v1, v7}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->setP2pServiceInfo(Ljava/lang/String;Ljava/lang/String;)V

    .line 239
    .end local v1    # "deviceId":Ljava/lang/String;
    :cond_d
    nop

    .line 241
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 240
    invoke-virtual {v0, v5, v1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    const-wide/16 v7, 0x1f4

    .line 239
    invoke-virtual {v0, v1, v7, v8}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 242
    .end local v4    # "lineSlotId":I
    .end local v6    # "vm":Lcom/sec/internal/ims/volte2/VolteServiceModule;
    goto :goto_6

    .line 192
    :cond_e
    :goto_5
    const-string v4, "onMdecDeviceChanged: stopMdecRegistration"

    invoke-static {v1, v2, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 193
    invoke-virtual {p0}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->stopMdecRegistration()V

    .line 194
    return-void

    .line 243
    :cond_f
    const-string v4, "onMdecDeviceChanged: startMdecRegistration"

    invoke-static {v1, v2, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 244
    invoke-virtual {p0}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->startMdecRegistration()V

    .line 246
    :goto_6
    return-void
.end method

.method public onSimRefresh(I)V
    .locals 3
    .param p1, "phoneId"    # I

    .line 249
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onSimRefresh("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 250
    iget-boolean v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mIsMdecProfileAdded:Z

    if-eqz v0, :cond_0

    .line 251
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->registerProfile(I)V

    .line 253
    :cond_0
    return-void
.end method

.method public resetMdecInfo()V
    .locals 1

    .line 531
    new-instance v0, Lcom/sec/internal/ims/mdec/MdecInfo;

    invoke-direct {v0}, Lcom/sec/internal/ims/mdec/MdecInfo;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mMdecInfo:Lcom/sec/internal/ims/mdec/MdecInfo;

    .line 532
    return-void
.end method

.method public setAccount(Ljava/lang/String;)V
    .locals 3
    .param p1, "newImpu"    # Ljava/lang/String;

    .line 331
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mProfileMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/ims/settings/ImsProfile;

    .line 332
    .local v1, "profile":Lcom/sec/ims/settings/ImsProfile;
    iget-object v2, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mImpi:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/sec/ims/settings/ImsProfile;->setImpi(Ljava/lang/String;)V

    .line 333
    invoke-virtual {v1, p1}, Lcom/sec/ims/settings/ImsProfile;->setImpuList(Ljava/lang/String;)V

    .line 334
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 335
    .local v2, "impuList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 336
    invoke-virtual {v1, v2}, Lcom/sec/ims/settings/ImsProfile;->setExtImpuList(Ljava/util/List;)V

    .line 337
    .end local v1    # "profile":Lcom/sec/ims/settings/ImsProfile;
    .end local v2    # "impuList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    goto :goto_0

    .line 338
    :cond_0
    return-void
.end method

.method public setPcscfList(Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 341
    .local p1, "inputPcscfList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mProfileMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    const-string v1, "MdecAccountManager"

    if-eqz v0, :cond_0

    .line 342
    const-string/jumbo v0, "setPcscf, mProfileMap is empty"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 343
    return-void

    .line 346
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 347
    .local v0, "pcscfList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 348
    .local v2, "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 349
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 350
    .local v3, "inputPcscf":Ljava/lang/String;
    const-string v4, ":"

    invoke-virtual {v3, v4}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v5

    if-lez v5, :cond_1

    .line 351
    invoke-virtual {v3, v4}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v5

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v3, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    iput v5, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mPort:I

    .line 352
    const/4 v5, 0x0

    invoke-virtual {v3, v4}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 353
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "pcscf = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " / mPort = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mPort:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 355
    :cond_1
    const/16 v4, 0x1f40

    iput v4, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mPort:I

    .line 357
    :goto_1
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 358
    .end local v3    # "inputPcscf":Ljava/lang/String;
    goto :goto_0

    .line 360
    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "pcscfList size"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 362
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    .line 363
    .local v3, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    .line 364
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "pcscfList : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 367
    :cond_3
    iget-object v1, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mProfileMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/ims/settings/ImsProfile;

    .line 368
    .local v4, "profile":Lcom/sec/ims/settings/ImsProfile;
    invoke-virtual {v4, v0}, Lcom/sec/ims/settings/ImsProfile;->setPcscfList(Ljava/util/List;)V

    .line 369
    iget v5, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mPort:I

    invoke-virtual {v4, v5}, Lcom/sec/ims/settings/ImsProfile;->setSipPort(I)V

    .line 370
    .end local v4    # "profile":Lcom/sec/ims/settings/ImsProfile;
    goto :goto_3

    .line 371
    :cond_4
    return-void
.end method

.method public setRegiEventNotifyHostInfo(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 688
    .local p1, "regiEventNotifyHostInfo":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mRegiEventNotifyHostInfo:Ljava/util/List;

    .line 689
    return-void
.end method

.method public startMdecRegistration()V
    .locals 2

    .line 148
    sget-object v0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mHandler:Lcom/sec/internal/ims/mdec/MdecAccountManager$InternalHandler;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/mdec/MdecAccountManager$InternalHandler;->sendEmptyMessage(I)Z

    .line 149
    return-void
.end method

.method public startSAService(Z)V
    .locals 3
    .param p1, "isLocal"    # Z

    .line 616
    sget-object v0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mHandler:Lcom/sec/internal/ims/mdec/MdecAccountManager$InternalHandler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/mdec/MdecAccountManager$InternalHandler;->hasMessages(I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 617
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string/jumbo v2, "startSAService: request SA"

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 618
    sget-object v0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mHandler:Lcom/sec/internal/ims/mdec/MdecAccountManager$InternalHandler;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/mdec/MdecAccountManager$InternalHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/mdec/MdecAccountManager$InternalHandler;->sendMessage(Landroid/os/Message;)Z

    .line 620
    :cond_0
    return-void
.end method

.method public stopMdecRegistration()V
    .locals 2

    .line 152
    sget-object v0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mHandler:Lcom/sec/internal/ims/mdec/MdecAccountManager$InternalHandler;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/mdec/MdecAccountManager$InternalHandler;->sendEmptyMessage(I)Z

    .line 153
    return-void
.end method

.method public updateMdecProfile()Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;
    .locals 10

    .line 418
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mMdecSetting:Lcom/sec/internal/ims/mdec/MdecSettingManager;

    invoke-virtual {v0}, Lcom/sec/internal/ims/mdec/MdecSettingManager;->getDeviceIdList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mDeviceList:Ljava/util/List;

    .line 419
    invoke-direct {p0}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->getMdecInfo()Lcom/sec/internal/ims/mdec/MdecInfo;

    move-result-object v0

    .line 421
    .local v0, "mdecInfo":Lcom/sec/internal/ims/mdec/MdecInfo;
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->isMdecInfoValid(Lcom/sec/internal/ims/mdec/MdecInfo;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 422
    iget-object v1, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string/jumbo v2, "updateMdecProfile: Invalid MdecInfo"

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 423
    invoke-virtual {p0}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->resetMdecInfo()V

    .line 424
    sget-object v1, Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;->FAILED:Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;

    return-object v1

    .line 427
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mMdecInfo:Lcom/sec/internal/ims/mdec/MdecInfo;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/mdec/MdecInfo;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 428
    const-string v1, "MdecAccountManager"

    const-string/jumbo v2, "updateMdecProfile: Same MdecInfo"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 429
    sget-object v1, Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;->NOT_UPDATED:Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;

    return-object v1

    .line 432
    :cond_1
    iput-object v0, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mMdecInfo:Lcom/sec/internal/ims/mdec/MdecInfo;

    .line 434
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "urn:duid:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mMdecInfo:Lcom/sec/internal/ims/mdec/MdecInfo;

    iget-object v3, v3, Lcom/sec/internal/ims/mdec/MdecInfo;->mDeviceId:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 435
    .local v1, "deviceIdWithURN":Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mMdecInfo:Lcom/sec/internal/ims/mdec/MdecInfo;

    iget-object v2, v2, Lcom/sec/internal/ims/mdec/MdecInfo;->mLineOwnerDeviceId:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 436
    .local v2, "priDeviceIdWithURN":Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mMdecInfo:Lcom/sec/internal/ims/mdec/MdecInfo;

    iget-object v3, v3, Lcom/sec/internal/ims/mdec/MdecInfo;->mDeviceType:Ljava/lang/String;

    const-string/jumbo v4, "pd"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 437
    const-string v3, "SamsungMDC_PD"

    goto :goto_0

    :cond_2
    const-string v3, "SamsungMDC_SD"

    :goto_0
    move-object v5, v3

    .line 439
    .local v5, "name":Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mMdecInfo:Lcom/sec/internal/ims/mdec/MdecInfo;

    iget-object v3, v3, Lcom/sec/internal/ims/mdec/MdecInfo;->mPcscfAddrList:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_3

    .line 440
    iget-object v3, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mMdecInfo:Lcom/sec/internal/ims/mdec/MdecInfo;

    iget-object v3, v3, Lcom/sec/internal/ims/mdec/MdecInfo;->mPcscfAddrList:Ljava/util/List;

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->setPcscfList(Ljava/util/List;)V

    .line 443
    :cond_3
    iget-object v3, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mMdecInfo:Lcom/sec/internal/ims/mdec/MdecInfo;

    iget-object v6, v3, Lcom/sec/internal/ims/mdec/MdecInfo;->mLineImpu:Ljava/lang/String;

    iget-object v3, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mMdecInfo:Lcom/sec/internal/ims/mdec/MdecInfo;

    iget-object v8, v3, Lcom/sec/internal/ims/mdec/MdecInfo;->mAccessToken:Ljava/lang/String;

    move-object v4, p0

    move-object v7, v1

    move-object v9, v2

    invoke-virtual/range {v4 .. v9}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->initProfile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 446
    iget-object v3, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "updateMdecProfile: Profile is updated: LineSlotIndex["

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mMdecInfo:Lcom/sec/internal/ims/mdec/MdecInfo;

    iget v6, v6, Lcom/sec/internal/ims/mdec/MdecInfo;->mLineSlotIndex:I

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "]"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 448
    sget-object v3, Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;->UPDATED:Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;

    return-object v3
.end method

.method public updateMdecSaInfo(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "token"    # Ljava/lang/String;
    .param p2, "serverUrl"    # Ljava/lang/String;

    .line 452
    iput-object p1, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mSaToken:Ljava/lang/String;

    .line 453
    iput-object p2, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mSaUrl:Ljava/lang/String;

    .line 454
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "updateMdecSaInfo: Url: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mSaUrl:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " token: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mSaToken:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MdecAccountManager"

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 455
    sget-object v0, Lcom/sec/internal/ims/mdec/MdecAccountManager;->mHandler:Lcom/sec/internal/ims/mdec/MdecAccountManager$InternalHandler;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/mdec/MdecAccountManager$InternalHandler;->sendEmptyMessage(I)Z

    .line 456
    return-void
.end method
