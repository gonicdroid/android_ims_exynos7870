.class public Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;
.super Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase;
.source "DeviceConfigurationUpdate.java"


# static fields
.field public static final FORCE_CONFIG_UPDATE:I = 0x2

.field private static final LOG_TAG:Ljava/lang/String;

.field public static final RETRIEVE_DEVICE_CONFIG:I = 0x0

.field public static final UPDATE_DEVICE_CONFIG:I = 0x1


# instance fields
.field private mIsConfigUpdated:Z

.field private mIsForced:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 44
    const-class v0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;

    .line 45
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->LOG_TAG:Ljava/lang/String;

    .line 44
    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;)V
    .locals 1
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "baseFlowImpl"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;
    .param p4, "databaseHelper"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    .line 55
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;)V

    .line 50
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mIsForced:Z

    .line 51
    iput-boolean v0, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mIsConfigUpdated:Z

    .line 56
    return-void
.end method

.method private changedGorupName(Ljava/lang/String;)Z
    .locals 5
    .param p1, "groupname"    # Ljava/lang/String;

    .line 220
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v0

    .line 221
    .local v0, "deviceUid":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mContext:Landroid/content/Context;

    const-string v2, "device_group_name"

    invoke-static {v1, v0, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->get(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 224
    .local v1, "preGroupName":Ljava/lang/String;
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 225
    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_0

    goto :goto_0

    .line 232
    :cond_0
    sget-object v2, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->LOG_TAG:Ljava/lang/String;

    const-string v3, "changedGorupName: not changed"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 233
    const/4 v2, 0x0

    return v2

    .line 226
    :cond_1
    :goto_0
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mContext:Landroid/content/Context;

    invoke-static {v3, v0, v2, p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->save(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 228
    sget-object v2, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "changedGorupName : changed to "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 229
    const v2, 0x14030001

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "CHANGED:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 230
    const/4 v2, 0x1

    return v2
.end method

.method private getMnoNsdsConfigStrategy()Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/strategy/IMnoNsdsConfigStrategy;
    .locals 1

    .line 261
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v0

    invoke-static {v0}, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/strategy/MnoNsdsConfigStrategyCreator;->getMnoStrategy(I)Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/strategy/IMnoNsdsConfigStrategy;

    move-result-object v0

    return-object v0
.end method

.method private getVersionInfo(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration;)Ljava/lang/String;
    .locals 2
    .param p1, "deviceConfiguration"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration;

    .line 237
    if-eqz p1, :cond_1

    iget-object v0, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration;->mConfigInfo:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$ConfigInfo;

    if-nez v0, :cond_0

    goto :goto_0

    .line 241
    :cond_0
    iget-object v0, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration;->mConfigInfo:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$ConfigInfo;

    iget-object v0, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$ConfigInfo;->mVersion:Ljava/lang/String;

    return-object v0

    .line 238
    :cond_1
    :goto_0
    sget-object v0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getVersionInfo: configuration info is null, vail"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 239
    const/4 v0, 0x0

    return-object v0
.end method

.method private handleResponseGetDeviceConfig(Landroid/os/Bundle;Z)V
    .locals 9
    .param p1, "bundleNSDSResponses"    # Landroid/os/Bundle;
    .param p2, "refresh"    # Z

    .line 103
    sget-object v0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleResponseGetDeviceConfig: refresh "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->getHttpErrRespCode(Landroid/os/Bundle;)I

    move-result v0

    .line 106
    .local v0, "errorResponseCode":I
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->getHttpErrRespReason(Landroid/os/Bundle;)Ljava/lang/String;

    move-result-object v1

    .line 108
    .local v1, "errorResponseReason":Ljava/lang/String;
    const/4 v2, 0x0

    .line 110
    .local v2, "isSuccess":Z
    const-string v3, "manageConnectivity"

    const-string v4, ", reason = "

    if-eqz p1, :cond_3

    if-gtz v0, :cond_3

    if-eqz v1, :cond_0

    goto :goto_0

    .line 114
    :cond_0
    invoke-virtual {p1, v3}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;

    .line 115
    .local v5, "responseManageConnectivity":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;
    if-eqz v5, :cond_2

    .line 116
    iget v6, v5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->responseCode:I

    const/16 v7, 0x3e8

    if-ne v6, v7, :cond_1

    iget-object v6, v5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->deviceConfig:Ljava/lang/String;

    if-eqz v6, :cond_1

    .line 118
    iget-object v6, v5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->deviceConfig:Ljava/lang/String;

    invoke-static {v6}, Lcom/sec/internal/ims/entitlement/util/Base64Decoder;->decode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->deviceConfig:Ljava/lang/String;

    .line 119
    iget-object v6, v5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->deviceConfig:Ljava/lang/String;

    .line 120
    invoke-static {v6}, Lcom/sec/internal/ims/entitlement/util/DeviceConfigParser;->parseDeviceConfig(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration;

    move-result-object v6

    .line 121
    .local v6, "deviceConfiguration":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration;
    iget-object v7, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v7}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v7

    .line 122
    .local v7, "imsi":Ljava/lang/String;
    iget-boolean v8, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mIsForced:Z

    invoke-direct {p0, v5, v6, v7, v8}, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->persistDeviceConfig(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration;Ljava/lang/String;Z)V

    .line 123
    const/4 v2, 0x1

    .line 124
    .end local v6    # "deviceConfiguration":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration;
    .end local v7    # "imsi":Ljava/lang/String;
    goto :goto_1

    .line 125
    :cond_1
    iget v0, v5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->responseCode:I

    goto :goto_1

    .line 128
    :cond_2
    sget-object v6, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->LOG_TAG:Ljava/lang/String;

    const-string v7, "ResponseManageConnectivity is NULL"

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 129
    const/16 v0, 0x578

    goto :goto_1

    .line 111
    .end local v5    # "responseManageConnectivity":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;
    :cond_3
    :goto_0
    sget-object v5, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "handleResponseGetDeviceConfig: http error code = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 133
    :goto_1
    if-nez p2, :cond_4

    if-nez v2, :cond_4

    .line 134
    sget-object v5, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->LOG_TAG:Ljava/lang/String;

    const-string v6, "!!!Device config retrieval failed. report it!!!"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 135
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->notifyBootupDeviceActivationFailure(I)V

    .line 138
    :cond_4
    sget-object v5, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "handleResponseGetDeviceConfig - response code = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 140
    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v4

    .line 141
    .local v4, "deviceUid":Ljava/lang/String;
    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mContext:Landroid/content/Context;

    const-string v6, "device_config_state"

    invoke-static {v5, v4, v6}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->get(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 143
    .local v5, "devicestate":Ljava/lang/String;
    if-eqz v5, :cond_5

    .line 144
    const-string v7, "deviceconfig_in_progress"

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5

    .line 145
    sget-object v7, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->LOG_TAG:Ljava/lang/String;

    const-string v8, "handleResponseGetDeviceConfig... reset device_config_state"

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 146
    iget-object v7, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mContext:Landroid/content/Context;

    invoke-static {v7, v4, v6}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->remove(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 149
    :cond_5
    if-eqz p2, :cond_6

    const/4 v6, 0x1

    goto :goto_2

    :cond_6
    const/4 v6, 0x3

    .line 150
    .local v6, "operation":I
    :goto_2
    invoke-virtual {p0, v2, v3, v6, v0}, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->notifyNSDSFlowResponse(ZLjava/lang/String;II)V

    .line 151
    return-void
.end method

.method private isConfigVersionUpdated(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 8
    .param p1, "nwVersion"    # Ljava/lang/String;
    .param p2, "dbVersion"    # Ljava/lang/String;

    .line 197
    sget-object v0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isConfigVersionUpdated: nwVersion-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " dbVersion-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 199
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "NWV:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ",DBV:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x14030000

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 201
    const/4 v0, 0x0

    if-eqz p1, :cond_2

    if-nez p2, :cond_0

    goto :goto_0

    .line 205
    :cond_0
    invoke-static {p1}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    .line 206
    .local v1, "nwConfigVersion":D
    invoke-static {p2}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v3

    .line 208
    .local v3, "dbConfigVersion":D
    sget-object v5, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "isConfigVersionUpdated: nwConfigVersion-"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v7, " dbConfigVersion-"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3, v4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 211
    invoke-static {v3, v4, v1, v2}, Ljava/lang/Double;->compare(DD)I

    move-result v5

    if-gez v5, :cond_1

    .line 212
    sget-object v0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->LOG_TAG:Ljava/lang/String;

    const-string v5, "isConfigVersionUpdated: config is updated"

    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 213
    const/4 v0, 0x1

    return v0

    .line 216
    :cond_1
    return v0

    .line 202
    .end local v1    # "nwConfigVersion":D
    .end local v3    # "dbConfigVersion":D
    :cond_2
    :goto_0
    sget-object v1, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->LOG_TAG:Ljava/lang/String;

    const-string v2, "isConfigVersionUpdated: invalid version info"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 203
    return v0
.end method

.method private notifyBootupDeviceActivationFailure(I)V
    .locals 5
    .param p1, "nsdsErrorCode"    # I

    .line 245
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 246
    .local v0, "translatedErroCodes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const-string v1, "manageConnectivity"

    const/4 v2, 0x3

    invoke-static {v1, v2, p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSErrorTranslator;->translate(Ljava/lang/String;II)I

    move-result v1

    .line 248
    .local v1, "errorCode":I
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 249
    const/16 v2, 0x578

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 251
    new-instance v2, Landroid/content/Intent;

    const-string v3, "com.samsung.nsds.action.SIM_DEVICE_ACTIVATED"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 252
    .local v2, "intent":Landroid/content/Intent;
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v3

    const-string v4, "com.sec.vsim.ericssonnsds.SIM_SLOT_IDX"

    invoke-virtual {v2, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 253
    const-string/jumbo v3, "request_status"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 254
    const-string v3, "error_codes"

    invoke-virtual {v2, v3, v0}, Landroid/content/Intent;->putIntegerArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 255
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mContext:Landroid/content/Context;

    sget-object v4, Lcom/sec/ims/extensions/ContextExt;->CURRENT_OR_SELF:Landroid/os/UserHandle;

    invoke-static {v3, v2, v4}, Lcom/sec/internal/ims/config/ImsUtil;->sendBroadcast(Landroid/content/Context;Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 257
    sget-object v3, Lcom/sec/vsim/ericssonnsds/NSDSEventType;->SIM_DEVICE_ACTIVATED:Lcom/sec/vsim/ericssonnsds/NSDSEventType;

    invoke-virtual {v3}, Lcom/sec/vsim/ericssonnsds/NSDSEventType;->ordinal()I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->notifyCallbackForNsdsEvent(I)V

    .line 258
    return-void
.end method

.method private persistDeviceConfig(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration;Ljava/lang/String;Z)V
    .locals 6
    .param p1, "responseManageConnectivity"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;
    .param p2, "deviceConfiguration"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration;
    .param p3, "imsi"    # Ljava/lang/String;
    .param p4, "isForced"    # Z

    .line 156
    if-eqz p1, :cond_4

    .line 162
    sget-object v0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->LOG_TAG:Ljava/lang/String;

    const-string v1, "ResponseManageConnectivity content"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 163
    sget-object v0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "messageId:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->messageId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 164
    sget-object v0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "responseCode:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->responseCode:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 166
    sget-object v0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "servicenames:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->serviceNames:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    sget-object v0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "deviceConfig:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->deviceConfig:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 173
    iget v0, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->responseCode:I

    const/16 v1, 0x3e8

    if-ne v0, v1, :cond_5

    .line 174
    invoke-direct {p0, p2}, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->getVersionInfo(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration;)Ljava/lang/String;

    move-result-object v0

    .line 175
    .local v0, "nwVersion":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mContext:Landroid/content/Context;

    invoke-static {v1, p3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getConfigVersion(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 176
    .local v1, "dbVersion":Ljava/lang/String;
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mIsConfigUpdated:Z

    .line 177
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    invoke-virtual {v2, p3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->isDeviceConfigAvailable(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 178
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mDeviceGroup:Ljava/lang/String;

    const-string v5, "device_group_name"

    invoke-static {v2, v3, v5, v4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->save(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 180
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    invoke-virtual {v2, p1, v0, p3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->insertDeviceConfig(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 181
    :cond_0
    if-nez p4, :cond_2

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->isConfigVersionUpdated(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mDeviceGroup:Ljava/lang/String;

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->changedGorupName(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    .line 185
    :cond_1
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->getMnoNsdsConfigStrategy()Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/strategy/IMnoNsdsConfigStrategy;

    move-result-object v2

    .line 186
    .local v2, "mnoNsdsStrategy":Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/strategy/IMnoNsdsConfigStrategy;
    if-eqz v2, :cond_3

    .line 187
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v3

    invoke-interface {v2, v3}, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/strategy/IMnoNsdsConfigStrategy;->scheduleRefreshDeviceConfig(I)V

    goto :goto_1

    .line 183
    .end local v2    # "mnoNsdsStrategy":Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/strategy/IMnoNsdsConfigStrategy;
    :cond_2
    :goto_0
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    invoke-virtual {v2, p1, v0, p3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->updateDeviceConfig(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 190
    .end local v0    # "nwVersion":Ljava/lang/String;
    .end local v1    # "dbVersion":Ljava/lang/String;
    :cond_3
    :goto_1
    goto :goto_2

    .line 192
    :cond_4
    sget-object v0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->LOG_TAG:Ljava/lang/String;

    const-string v1, "ResponseManageConnectivity is NULL"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 194
    :cond_5
    :goto_2
    return-void
.end method

.method private retrieveDeviceConfiguration()V
    .locals 10

    .line 77
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->getMnoNsdsConfigStrategy()Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/strategy/IMnoNsdsConfigStrategy;

    move-result-object v0

    .line 79
    .local v0, "mnoNsdsStrategy":Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/strategy/IMnoNsdsConfigStrategy;
    new-instance v9, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ConfigurationRetrievalWithSIM;

    .line 80
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->getLooper()Landroid/os/Looper;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    new-instance v5, Landroid/os/Messenger;

    invoke-direct {v5, p0}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    iget-object v7, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mUserAgent:Ljava/lang/String;

    iget-object v8, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mImeiForUA:Ljava/lang/String;

    const-string v6, "1.0"

    move-object v1, v9

    invoke-direct/range {v1 .. v8}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ConfigurationRetrievalWithSIM;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Landroid/os/Messenger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 82
    .local v1, "configurationRetrievalWithSIM":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ConfigurationRetrievalWithSIM;
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v2

    .line 83
    .local v2, "deviceUid":Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v3

    .line 84
    .local v3, "imsi":Ljava/lang/String;
    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mContext:Landroid/content/Context;

    invoke-static {v4, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSHelper;->getVIMSIforSIMDevice(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 85
    .local v4, "vimsiEap":Ljava/lang/String;
    if-eqz v0, :cond_0

    invoke-interface {v0, v2}, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/strategy/IMnoNsdsConfigStrategy;->getEntitlementServerUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    goto :goto_0

    :cond_0
    const/4 v5, 0x0

    .line 87
    .local v5, "url":Ljava/lang/String;
    :goto_0
    iget-object v6, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mDeviceGroup:Ljava/lang/String;

    invoke-virtual {v1, v5, v6, v4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ConfigurationRetrievalWithSIM;->retriveDeviceConfiguration(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 88
    return-void
.end method

.method private updateDeviceConfiguration(Z)V
    .locals 12
    .param p1, "isForced"    # Z

    .line 91
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    .line 92
    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->isDeviceInOAuthMode(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    .line 93
    .local v0, "isOAuthMode":Z
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v1

    .line 94
    .local v1, "imsi":Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mContext:Landroid/content/Context;

    invoke-static {v2, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSHelper;->getVIMSIforSIMDevice(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 95
    .local v2, "vimsiEap":Ljava/lang/String;
    iput-boolean p1, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mIsForced:Z

    .line 96
    new-instance v11, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ConfigurationUpdate;

    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->getLooper()Landroid/os/Looper;

    move-result-object v4

    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mContext:Landroid/content/Context;

    iget-object v6, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    new-instance v7, Landroid/os/Messenger;

    invoke-direct {v7, p0}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    iget-object v9, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mUserAgent:Ljava/lang/String;

    iget-object v10, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mImeiForUA:Ljava/lang/String;

    const-string v8, "1.0"

    move-object v3, v11

    invoke-direct/range {v3 .. v10}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ConfigurationUpdate;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Landroid/os/Messenger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 99
    .local v3, "configurationUpdate":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ConfigurationUpdate;
    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mDeviceGroup:Ljava/lang/String;

    invoke-virtual {v3, v4, v2, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ConfigurationUpdate;->updateDeviceConfiguration(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 100
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 4
    .param p1, "msg"    # Landroid/os/Message;

    .line 266
    iget v0, p1, Landroid/os/Message;->what:I

    if-eqz v0, :cond_4

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_3

    const/4 v3, 0x2

    if-eq v0, v3, :cond_2

    const/16 v3, 0x66

    if-eq v0, v3, :cond_1

    const/16 v1, 0x6d

    if-eq v0, v1, :cond_0

    .line 283
    sget-object v0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown flow request: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 277
    :cond_0
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    invoke-direct {p0, v0, v2}, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->handleResponseGetDeviceConfig(Landroid/os/Bundle;Z)V

    .line 278
    goto :goto_0

    .line 280
    :cond_1
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->handleResponseGetDeviceConfig(Landroid/os/Bundle;Z)V

    .line 281
    goto :goto_0

    .line 274
    :cond_2
    invoke-direct {p0, v2}, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->updateDeviceConfiguration(Z)V

    .line 275
    goto :goto_0

    .line 271
    :cond_3
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->updateDeviceConfiguration(Z)V

    .line 272
    goto :goto_0

    .line 268
    :cond_4
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->retrieveDeviceConfiguration()V

    .line 269
    nop

    .line 285
    :goto_0
    return-void
.end method

.method protected notifyNSDSFlowResponse(ZLjava/lang/String;II)V
    .locals 5
    .param p1, "success"    # Z
    .param p2, "nsdsMethodName"    # Ljava/lang/String;
    .param p3, "operation"    # I
    .param p4, "nsdsErrorCode"    # I

    .line 314
    sget-object v0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "notifyNSDSFlowResponse: success "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " isForced "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mIsForced:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 315
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SUCS:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const v1, 0x14030002

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 317
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 318
    .local v0, "translatedErroCodes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    if-nez p1, :cond_0

    if-eqz p2, :cond_0

    const/4 v1, -0x1

    if-eq p4, v1, :cond_0

    .line 319
    invoke-static {p2, p3, p4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSErrorTranslator;->translate(Ljava/lang/String;II)I

    move-result v1

    .line 320
    .local v1, "errorCode":I
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 321
    sget-object v2, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "notifyNSDSFlowResponse: errorCode "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 323
    .end local v1    # "errorCode":I
    :cond_0
    iget-boolean v1, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mIsConfigUpdated:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 324
    const/16 v1, 0x516

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 325
    iput-boolean v2, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mIsConfigUpdated:Z

    .line 328
    :cond_1
    new-instance v1, Landroid/content/Intent;

    const-string v3, "com.samsung.nsds.action.DEVICE_CONFIG_UPDATED"

    invoke-direct {v1, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 329
    .local v1, "intent":Landroid/content/Intent;
    const-string/jumbo v3, "request_status"

    invoke-virtual {v1, v3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 330
    iget v3, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mDeviceEventType:I

    const-string v4, "device_event_type"

    invoke-virtual {v1, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 331
    iget v3, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mRetryCount:I

    const-string/jumbo v4, "retry_count"

    invoke-virtual {v1, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 332
    iget-boolean v3, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mIsForced:Z

    const-string v4, "forced_config_udpate"

    invoke-virtual {v1, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 333
    const-string/jumbo v3, "orig_error_code"

    invoke-virtual {v1, v3, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 334
    const-string v3, "error_codes"

    invoke-virtual {v1, v3, v0}, Landroid/content/Intent;->putIntegerArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 335
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mContext:Landroid/content/Context;

    sget-object v4, Lcom/sec/ims/extensions/ContextExt;->CURRENT_OR_SELF:Landroid/os/UserHandle;

    invoke-static {v3, v1, v4}, Lcom/sec/internal/ims/config/ImsUtil;->sendBroadcast(Landroid/content/Context;Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 337
    iput-boolean v2, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mIsForced:Z

    .line 338
    return-void
.end method

.method public performDeviceConfigRetrieval(II)V
    .locals 4
    .param p1, "deviceEventType"    # I
    .param p2, "retryCount"    # I

    .line 59
    sget-object v0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "performDeviceConfigRetrieval: eventType "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " retryCount "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 61
    iput p1, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mDeviceEventType:I

    .line 62
    iput p2, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mRetryCount:I

    .line 63
    const/4 v0, -0x1

    .line 64
    .local v0, "nsdsBaseOperation":I
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->getMnoNsdsConfigStrategy()Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/strategy/IMnoNsdsConfigStrategy;

    move-result-object v1

    .line 65
    .local v1, "mnoNsdsStrategy":Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/strategy/IMnoNsdsConfigStrategy;
    const/4 v2, -0x1

    if-eqz v1, :cond_0

    .line 66
    iget v3, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->mDeviceEventType:I

    invoke-interface {v1, v3, v2}, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/strategy/IMnoNsdsConfigStrategy;->getNextOperation(II)I

    move-result v0

    .line 69
    :cond_0
    if-ne v0, v2, :cond_1

    .line 70
    sget-object v2, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "performDeviceConfigRetrieval: next operation is empty."

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 71
    return-void

    .line 73
    :cond_1
    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2}, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->queueOperation(ILandroid/os/Bundle;)V

    .line 74
    return-void
.end method

.method protected queueOperation(ILandroid/os/Bundle;)V
    .locals 3
    .param p1, "nsdsBaseOperation"    # I
    .param p2, "dataMap"    # Landroid/os/Bundle;

    .line 289
    const/4 v0, -0x1

    .line 290
    .local v0, "msgId":I
    const/16 v1, 0xa

    if-eq p1, v1, :cond_2

    const/16 v1, 0xb

    if-eq p1, v1, :cond_1

    const/16 v1, 0xe

    if-eq p1, v1, :cond_0

    .line 301
    sget-object v1, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "queueOperation: did not match any nsds base operations"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 298
    :cond_0
    const/4 v0, 0x2

    .line 299
    goto :goto_0

    .line 295
    :cond_1
    const/4 v0, 0x1

    .line 296
    goto :goto_0

    .line 292
    :cond_2
    const/4 v0, 0x0

    .line 293
    nop

    .line 305
    :goto_0
    const/4 v1, -0x1

    if-eq v0, v1, :cond_3

    .line 306
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    .line 307
    .local v1, "message":Landroid/os/Message;
    invoke-virtual {v1, p2}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 308
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/flow/DeviceConfigurationUpdate;->sendMessage(Landroid/os/Message;)Z

    .line 310
    .end local v1    # "message":Landroid/os/Message;
    :cond_3
    return-void
.end method
