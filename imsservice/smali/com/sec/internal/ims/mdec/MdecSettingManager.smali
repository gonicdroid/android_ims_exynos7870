.class public Lcom/sec/internal/ims/mdec/MdecSettingManager;
.super Ljava/lang/Object;
.source "MdecSettingManager.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "MdecSettingManager"


# instance fields
.field mCmcSettingListener:Lcom/samsung/android/cmcsetting/CmcSettingListener;

.field mCmcSettingManager:Lcom/samsung/android/cmcsetting/CmcSettingManager;

.field protected mContext:Landroid/content/Context;

.field private mMdecAccountMgr:Lcom/sec/internal/ims/mdec/MdecAccountManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/sec/internal/ims/mdec/MdecAccountManager;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "mdecAccountManager"    # Lcom/sec/internal/ims/mdec/MdecAccountManager;

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-object p1, p0, Lcom/sec/internal/ims/mdec/MdecSettingManager;->mContext:Landroid/content/Context;

    .line 22
    iput-object p2, p0, Lcom/sec/internal/ims/mdec/MdecSettingManager;->mMdecAccountMgr:Lcom/sec/internal/ims/mdec/MdecAccountManager;

    .line 23
    return-void
.end method

.method static synthetic access$000(Lcom/sec/internal/ims/mdec/MdecSettingManager;)Lcom/sec/internal/ims/mdec/MdecAccountManager;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/mdec/MdecSettingManager;

    .line 12
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecSettingManager;->mMdecAccountMgr:Lcom/sec/internal/ims/mdec/MdecAccountManager;

    return-object v0
.end method


# virtual methods
.method public getActiveSimSlot()I
    .locals 1

    .line 145
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecSettingManager;->mCmcSettingManager:Lcom/samsung/android/cmcsetting/CmcSettingManager;

    invoke-virtual {v0}, Lcom/samsung/android/cmcsetting/CmcSettingManager;->getLineActiveSimSlot()I

    move-result v0

    return v0
.end method

.method public getCmcCallActivation(Ljava/lang/String;)Z
    .locals 1
    .param p1, "deviceId"    # Ljava/lang/String;

    .line 157
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecSettingManager;->mCmcSettingManager:Lcom/samsung/android/cmcsetting/CmcSettingManager;

    invoke-virtual {v0, p1}, Lcom/samsung/android/cmcsetting/CmcSettingManager;->getCmcCallActivation(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public getCmcSupported()Z
    .locals 1

    .line 78
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecSettingManager;->mCmcSettingManager:Lcom/samsung/android/cmcsetting/CmcSettingManager;

    invoke-virtual {v0}, Lcom/samsung/android/cmcsetting/CmcSettingManager;->getCmcSupported()Z

    move-result v0

    return v0
.end method

.method public getDeviceId()Ljava/lang/String;
    .locals 1

    .line 94
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecSettingManager;->mCmcSettingManager:Lcom/samsung/android/cmcsetting/CmcSettingManager;

    invoke-virtual {v0}, Lcom/samsung/android/cmcsetting/CmcSettingManager;->getOwnDeviceId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDeviceIdList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 122
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecSettingManager;->mCmcSettingManager:Lcom/samsung/android/cmcsetting/CmcSettingManager;

    invoke-virtual {v0}, Lcom/samsung/android/cmcsetting/CmcSettingManager;->getDeviceIdList()Ljava/util/ArrayList;

    move-result-object v0

    return-object v0
.end method

.method public getDeviceType()Ljava/lang/String;
    .locals 3

    .line 82
    const-string v0, ""

    .line 83
    .local v0, "deviceType":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/mdec/MdecSettingManager;->mCmcSettingManager:Lcom/samsung/android/cmcsetting/CmcSettingManager;

    invoke-virtual {v1}, Lcom/samsung/android/cmcsetting/CmcSettingManager;->getOwnDeviceType()Lcom/samsung/android/cmcsetting/CmcSettingManagerConstants$DeviceType;

    move-result-object v1

    .line 85
    .local v1, "type":Lcom/samsung/android/cmcsetting/CmcSettingManagerConstants$DeviceType;
    sget-object v2, Lcom/samsung/android/cmcsetting/CmcSettingManagerConstants$DeviceType;->DEVICE_TYPE_PD:Lcom/samsung/android/cmcsetting/CmcSettingManagerConstants$DeviceType;

    if-ne v1, v2, :cond_0

    .line 86
    const-string/jumbo v0, "pd"

    goto :goto_0

    .line 87
    :cond_0
    sget-object v2, Lcom/samsung/android/cmcsetting/CmcSettingManagerConstants$DeviceType;->DEVICE_TYPE_SD:Lcom/samsung/android/cmcsetting/CmcSettingManagerConstants$DeviceType;

    if-ne v1, v2, :cond_1

    .line 88
    const-string/jumbo v0, "sd"

    .line 90
    :cond_1
    :goto_0
    return-object v0
.end method

.method public getDeviceTypeWithDeviceId(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "deviceId"    # Ljava/lang/String;

    .line 130
    const-string v0, ""

    .line 131
    .local v0, "deviceType":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/mdec/MdecSettingManager;->mCmcSettingManager:Lcom/samsung/android/cmcsetting/CmcSettingManager;

    invoke-virtual {v1, p1}, Lcom/samsung/android/cmcsetting/CmcSettingManager;->getDeviceType(Ljava/lang/String;)Lcom/samsung/android/cmcsetting/CmcSettingManagerConstants$DeviceType;

    move-result-object v1

    .line 132
    .local v1, "type":Lcom/samsung/android/cmcsetting/CmcSettingManagerConstants$DeviceType;
    sget-object v2, Lcom/samsung/android/cmcsetting/CmcSettingManagerConstants$DeviceType;->DEVICE_TYPE_PD:Lcom/samsung/android/cmcsetting/CmcSettingManagerConstants$DeviceType;

    if-ne v1, v2, :cond_0

    .line 133
    const-string/jumbo v0, "pd"

    goto :goto_0

    .line 134
    :cond_0
    sget-object v2, Lcom/samsung/android/cmcsetting/CmcSettingManagerConstants$DeviceType;->DEVICE_TYPE_SD:Lcom/samsung/android/cmcsetting/CmcSettingManagerConstants$DeviceType;

    if-ne v1, v2, :cond_1

    .line 135
    const-string/jumbo v0, "sd"

    .line 137
    :cond_1
    :goto_0
    return-object v0
.end method

.method public getLineId(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "deviceId"    # Ljava/lang/String;

    .line 118
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecSettingManager;->mCmcSettingManager:Lcom/samsung/android/cmcsetting/CmcSettingManager;

    invoke-virtual {v0}, Lcom/samsung/android/cmcsetting/CmcSettingManager;->getLineId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getLineImpu()Ljava/lang/String;
    .locals 1

    .line 126
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecSettingManager;->mCmcSettingManager:Lcom/samsung/android/cmcsetting/CmcSettingManager;

    invoke-virtual {v0}, Lcom/samsung/android/cmcsetting/CmcSettingManager;->getLineImpu()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getOwnCmcActivation()Z
    .locals 1

    .line 153
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecSettingManager;->mCmcSettingManager:Lcom/samsung/android/cmcsetting/CmcSettingManager;

    invoke-virtual {v0}, Lcom/samsung/android/cmcsetting/CmcSettingManager;->getOwnCmcActivation()Z

    move-result v0

    return v0
.end method

.method public getPcscfAddressList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 141
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecSettingManager;->mCmcSettingManager:Lcom/samsung/android/cmcsetting/CmcSettingManager;

    invoke-virtual {v0}, Lcom/samsung/android/cmcsetting/CmcSettingManager;->getLinePcscfAddrList()Ljava/util/ArrayList;

    move-result-object v0

    return-object v0
.end method

.method public getPreferedNetwork()I
    .locals 3

    .line 98
    const/4 v0, 0x1

    .line 99
    .local v0, "networkMode":I
    iget-object v1, p0, Lcom/sec/internal/ims/mdec/MdecSettingManager;->mCmcSettingManager:Lcom/samsung/android/cmcsetting/CmcSettingManager;

    invoke-virtual {v1}, Lcom/samsung/android/cmcsetting/CmcSettingManager;->getOwnNetworkMode()Lcom/samsung/android/cmcsetting/CmcSettingManagerConstants$NetworkMode;

    move-result-object v1

    .line 100
    .local v1, "mode":Lcom/samsung/android/cmcsetting/CmcSettingManagerConstants$NetworkMode;
    sget-object v2, Lcom/samsung/android/cmcsetting/CmcSettingManagerConstants$NetworkMode;->NETWORK_MODE_USE_MOBILE_NETWORK:Lcom/samsung/android/cmcsetting/CmcSettingManagerConstants$NetworkMode;

    if-ne v1, v2, :cond_0

    .line 101
    const/4 v0, 0x0

    goto :goto_0

    .line 102
    :cond_0
    sget-object v2, Lcom/samsung/android/cmcsetting/CmcSettingManagerConstants$NetworkMode;->NETWORK_MODE_WIFI_ONLY:Lcom/samsung/android/cmcsetting/CmcSettingManagerConstants$NetworkMode;

    if-ne v1, v2, :cond_1

    .line 103
    const/4 v0, 0x1

    .line 105
    :cond_1
    :goto_0
    return v0
.end method

.method public getServiceVersion()Ljava/lang/String;
    .locals 1

    .line 109
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecSettingManager;->mCmcSettingManager:Lcom/samsung/android/cmcsetting/CmcSettingManager;

    invoke-virtual {v0}, Lcom/samsung/android/cmcsetting/CmcSettingManager;->getOwnServiceVersion()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public init()V
    .locals 3

    .line 26
    const-string v0, "MdecSettingManager"

    const-string v1, "init"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 27
    new-instance v0, Lcom/samsung/android/cmcsetting/CmcSettingManager;

    invoke-direct {v0}, Lcom/samsung/android/cmcsetting/CmcSettingManager;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/mdec/MdecSettingManager;->mCmcSettingManager:Lcom/samsung/android/cmcsetting/CmcSettingManager;

    .line 28
    new-instance v0, Lcom/sec/internal/ims/mdec/MdecSettingManager$1;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/mdec/MdecSettingManager$1;-><init>(Lcom/sec/internal/ims/mdec/MdecSettingManager;)V

    iput-object v0, p0, Lcom/sec/internal/ims/mdec/MdecSettingManager;->mCmcSettingListener:Lcom/samsung/android/cmcsetting/CmcSettingListener;

    .line 74
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecSettingManager;->mCmcSettingManager:Lcom/samsung/android/cmcsetting/CmcSettingManager;

    iget-object v1, p0, Lcom/sec/internal/ims/mdec/MdecSettingManager;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/mdec/MdecSettingManager;->mCmcSettingListener:Lcom/samsung/android/cmcsetting/CmcSettingListener;

    invoke-virtual {v0, v1, v2}, Lcom/samsung/android/cmcsetting/CmcSettingManager;->init(Landroid/content/Context;Lcom/samsung/android/cmcsetting/CmcSettingListener;)Z

    .line 75
    return-void
.end method

.method public isCallAllowedSdByPd(Ljava/lang/String;)Z
    .locals 1
    .param p1, "deviceId"    # Ljava/lang/String;

    .line 149
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecSettingManager;->mCmcSettingManager:Lcom/samsung/android/cmcsetting/CmcSettingManager;

    invoke-virtual {v0, p1}, Lcom/samsung/android/cmcsetting/CmcSettingManager;->isCallAllowedSdByPd(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method
