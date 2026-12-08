.class public Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;
.super Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;
.source "RegistrationGovernorSoftphone.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone$WifiEventReceiver;,
        Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone$ShutdownEventReceiver;
    }
.end annotation


# static fields
.field private static final INTENT_ACTION_WIFI_MODE_CHANGED:Ljava/lang/String; = "com.samsung.android.net.wifi.SEC_NETWORK_STATE_CHANGED"

.field private static final LOG_TAG:Ljava/lang/String; = "RegiGvnSoftp"


# instance fields
.field protected mForbiddenCount:I

.field protected final mForbiddenRetryTime:[I

.field private final mShutdownEventReceiver:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone$ShutdownEventReceiver;

.field private final mWifiEventReceiver:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone$WifiEventReceiver;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V
    .locals 3
    .param p1, "regMan"    # Lcom/sec/internal/ims/imsservice/IRegistrationManager;
    .param p2, "telephonyManager"    # Lcom/sec/internal/ims/util/os/ITelephonyManager;
    .param p3, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;
    .param p4, "pdnController"    # Lcom/sec/internal/ims/imsservice/PdnController;
    .param p5, "context"    # Landroid/content/Context;

    .line 63
    invoke-direct/range {p0 .. p5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;-><init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V

    .line 54
    const/4 v0, 0x3

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mForbiddenRetryTime:[I

    .line 58
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mForbiddenCount:I

    .line 103
    new-instance v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone$ShutdownEventReceiver;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone$ShutdownEventReceiver;-><init>(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone$1;)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mShutdownEventReceiver:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone$ShutdownEventReceiver;

    .line 128
    new-instance v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone$WifiEventReceiver;

    invoke-direct {v0, p0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone$WifiEventReceiver;-><init>(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone$1;)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mWifiEventReceiver:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone$WifiEventReceiver;

    .line 65
    const-string v0, "RegiGvnSoftp"

    const-string v1, "Register : ShutdownEventReceiver"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 66
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 67
    .local v0, "shutdownIntentFilter":Landroid/content/IntentFilter;
    const-string v1, "android.intent.action.ACTION_SHUTDOWN"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 68
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mShutdownEventReceiver:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone$ShutdownEventReceiver;

    invoke-virtual {p5, v1, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 70
    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    .line 71
    .local v1, "wifiEventIntentFilter":Landroid/content/IntentFilter;
    const-string v2, "com.samsung.android.net.wifi.SEC_NETWORK_STATE_CHANGED"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 72
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mWifiEventReceiver:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone$WifiEventReceiver;

    invoke-virtual {p5, v2, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 73
    return-void

    nop

    :array_0
    .array-data 4
        0x11
        0x22
        0x44
    .end array-data
.end method

.method private sendDelayMsgToWifi(Z)V
    .locals 4
    .param p1, "enable"    # Z

    .line 319
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mContext:Landroid/content/Context;

    const-string/jumbo v1, "wifi"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    .line 320
    .local v0, "wifiManager":Landroid/net/wifi/WifiManager;
    if-eqz v0, :cond_1

    .line 321
    const/4 v1, 0x0

    sget v2, Lcom/sec/ims/extensions/WiFiManagerExt;->SEC_COMMAND_ID_DELAY_DISCONNECT_TRANSITION:I

    invoke-static {v1, v2}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object v1

    .line 323
    .local v1, "msg":Landroid/os/Message;
    iput p1, v1, Landroid/os/Message;->arg1:I

    .line 325
    if-eqz p1, :cond_0

    const/16 v2, 0x2710

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    iput v2, v1, Landroid/os/Message;->arg2:I

    .line 326
    invoke-static {v0, v1}, Lcom/sec/ims/extensions/WiFiManagerExt;->callSECApi(Landroid/net/wifi/WifiManager;Landroid/os/Message;)I

    .line 327
    const-string v2, "RegiGvnSoftp"

    const-string v3, "Notify to WiFiManager"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 329
    .end local v1    # "msg":Landroid/os/Message;
    :cond_1
    return-void
.end method


# virtual methods
.method public filterService(Ljava/util/Set;I)Ljava/util/Set;
    .locals 10
    .param p2, "network"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;I)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 172
    .local p1, "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 173
    .local v0, "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 174
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    .line 173
    const-string v3, "ims"

    invoke-static {v1, v3, v2}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, v3, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v2

    .line 175
    .local v1, "isImsEnabled":Z
    :goto_0
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mContext:Landroid/content/Context;

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 176
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v5

    .line 175
    const-string/jumbo v6, "volte"

    invoke-static {v4, v6, v5}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v4

    if-ne v4, v3, :cond_1

    move v4, v3

    goto :goto_1

    :cond_1
    move v4, v2

    .line 177
    .local v4, "isVoLteEnabled":Z
    :goto_1
    sget-object v5, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VILTE_SLOT1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mContext:Landroid/content/Context;

    const/4 v7, -0x1

    invoke-virtual {v5, v6, v7}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->get(Landroid/content/Context;I)I

    move-result v5

    if-nez v5, :cond_2

    goto :goto_2

    :cond_2
    move v3, v2

    .line 181
    .local v3, "isVideoSettingsOn":Z
    :goto_2
    if-eqz p1, :cond_3

    .line 182
    invoke-interface {v0, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 185
    :cond_3
    if-nez v1, :cond_4

    .line 186
    const-string v2, "RegiGvnSoftp"

    const-string v5, "filterEnabledCoreService: IMS is disabled."

    invoke-static {v2, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 187
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v5, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->MASTER_SWITCHES_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v5

    invoke-virtual {v2, v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 188
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    return-object v2

    .line 191
    :cond_4
    if-nez v4, :cond_6

    .line 192
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getVoLteServiceList()[Ljava/lang/String;

    move-result-object v5

    array-length v6, v5

    move-object v7, v0

    move v0, v2

    .end local v0    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local v7, "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :goto_3
    if-ge v0, v6, :cond_5

    aget-object v8, v5, v0

    .line 193
    .local v8, "service":Ljava/lang/String;
    const-string v9, "VoLTE disabled"

    invoke-virtual {p0, v7, v8, v9}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v7

    .line 192
    .end local v8    # "service":Ljava/lang/String;
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 195
    :cond_5
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v5, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->NO_MMTEL_IMS_SWITCH_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v5

    invoke-virtual {v0, v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    move-object v0, v7

    .line 200
    .end local v7    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v0    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_6
    if-eqz v3, :cond_7

    const/16 v5, 0x12

    if-eq p2, v5, :cond_8

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mContext:Landroid/content/Context;

    .line 201
    invoke-static {v5}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isMobileDataOn(Landroid/content/Context;)Z

    move-result v5

    if-nez v5, :cond_8

    .line 202
    :cond_7
    const-string v5, "mmtel-video"

    const-string v6, "MobileData or Setting off"

    invoke-virtual {p0, v0, v5, v6}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    .line 206
    :cond_8
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getConfigModule()Lcom/sec/internal/ims/config/ConfigModule;

    move-result-object v5

    .line 207
    .local v5, "cm":Lcom/sec/internal/ims/config/ConfigModule;
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/config/ConfigModule;->isValidAcsVersion(I)Z

    move-result v6

    if-nez v6, :cond_9

    .line 208
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getRcsServiceList()[Ljava/lang/String;

    move-result-object v6

    array-length v7, v6

    :goto_4
    if-ge v2, v7, :cond_9

    aget-object v8, v6, v2

    .line 209
    .restart local v8    # "service":Ljava/lang/String;
    const-string v9, "RCS disabled."

    invoke-virtual {p0, v0, v8, v9}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    .line 208
    .end local v8    # "service":Ljava/lang/String;
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 213
    :cond_9
    return-object v0
.end method

.method protected getVoiceTechType()I
    .locals 1

    .line 315
    const/4 v0, 0x0

    return v0
.end method

.method public isReadyToRegister(I)Z
    .locals 5
    .param p1, "rat"    # I

    .line 145
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 146
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v0, v2, :cond_0

    .line 147
    return v1

    .line 150
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->getVoiceTechType()I

    move-result v0

    const-string v2, "RegiGvnSoftp"

    const/4 v3, 0x0

    if-eqz v0, :cond_1

    .line 151
    const-string v0, "isReadyToRegister: voice type is cs"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 152
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->USER_SETTINGS_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 153
    return v3

    .line 158
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v4

    invoke-interface {v0, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getTelephonyCallStatus(I)I

    move-result v0

    if-eqz v0, :cond_2

    .line 159
    return v3

    .line 160
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v4, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v0, v4, :cond_3

    .line 161
    return v3

    .line 162
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iget-boolean v0, v0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mIsUpdateRegistering:Z

    if-eqz v0, :cond_4

    .line 163
    const-string v0, "isReadyToRegister: Task State is UpdateRegistering"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 164
    return v3

    .line 167
    :cond_4
    return v1
.end method

.method public onDeregistrationDone(Z)V
    .locals 1
    .param p1, "requested"    # Z

    .line 100
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->sendDelayMsgToWifi(Z)V

    .line 101
    return-void
.end method

.method public onPublishError(Lcom/sec/ims/util/SipError;)V
    .locals 5
    .param p1, "error"    # Lcom/sec/ims/util/SipError;

    .line 283
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->FORBIDDEN:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 284
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/16 v1, 0x2d

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 285
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const-string/jumbo v4, "publish error"

    invoke-interface {v0, v1, v2, v3, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    .line 287
    :cond_0
    return-void
.end method

.method public onRegistrationDone()V
    .locals 2

    .line 89
    invoke-super {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->onRegistrationDone()V

    .line 90
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mForbiddenCount:I

    .line 91
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/PdnController;->isWifiConnected()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 92
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->sendDelayMsgToWifi(Z)V

    goto :goto_0

    .line 94
    :cond_0
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->sendDelayMsgToWifi(Z)V

    .line 96
    :goto_0
    return-void
.end method

.method public onRegistrationError(Lcom/sec/ims/util/SipError;IZ)V
    .locals 6
    .param p1, "error"    # Lcom/sec/ims/util/SipError;
    .param p2, "retryAfter"    # I
    .param p3, "unsolicit"    # Z

    .line 219
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onRegistrationError: state "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " error "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " retryAfter "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mCurPcscfIpIdx "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mCurPcscfIpIdx:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mNumOfPcscfIp "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mNumOfPcscfIp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mFailureCounter "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mFailureCounter:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mIsPermanentStopped "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mIsPermanentStopped:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvnSoftp"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 224
    if-gez p2, :cond_0

    .line 225
    const/4 p2, 0x0

    .line 228
    :cond_0
    invoke-static {p1}, Lcom/sec/internal/ims/util/SipErrorBase;->isImsForbiddenError(Lcom/sec/ims/util/SipError;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 229
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "403 response : "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mForbiddenCount:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 230
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mForbiddenCount:I

    const/4 v2, 0x3

    if-lt v0, v2, :cond_1

    .line 231
    const-string v0, "got 403 response over 3 times..."

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 232
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mIsPermanentStopped:Z

    .line 233
    return-void

    .line 235
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mForbiddenRetryTime:[I

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mForbiddenCount:I

    aget p2, v1, v0

    .line 236
    if-lez p2, :cond_2

    .line 237
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    int-to-long v2, p2

    const-wide/16 v4, 0x3e8

    mul-long/2addr v2, v4

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mRegiAt:J

    .line 238
    int-to-long v0, p2

    mul-long/2addr v0, v4

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->startRetryTimer(J)V

    .line 240
    :cond_2
    return-void

    .line 242
    :cond_3
    invoke-super {p0, p1, p2, p3}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->onRegistrationError(Lcom/sec/ims/util/SipError;IZ)V

    .line 243
    return-void
.end method

.method public onSipError(Ljava/lang/String;Lcom/sec/ims/util/SipError;)Lcom/sec/ims/util/SipError;
    .locals 6
    .param p1, "service"    # Ljava/lang/String;
    .param p2, "error"    # Lcom/sec/ims/util/SipError;

    .line 247
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "onSipError: service="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " error="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvnSoftp"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 248
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mNumOfPcscfIp:I

    const/4 v1, 0x0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mIsValid:Z

    .line 257
    const-string v0, "mmtel"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/16 v2, 0x2b

    if-eqz v0, :cond_2

    .line 258
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->SIP_INVITE_TIMEOUT:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p2}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->SIP_TIMEOUT:Lcom/sec/ims/util/SipError;

    .line 259
    invoke-virtual {v0, p2}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->FORBIDDEN:Lcom/sec/ims/util/SipError;

    .line 260
    invoke-virtual {v0, p2}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->SERVER_TIMEOUT:Lcom/sec/ims/util/SipError;

    .line 261
    invoke-virtual {v0, p2}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 262
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 263
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iget-boolean v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mIsValid:Z

    const-string v5, "Sip Error[MMTEL]. DeRegister.."

    invoke-interface {v0, v3, v1, v4, v5}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    .line 270
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->PROXY_AUTHENTICATION_REQUIRED:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p2}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->SERVICE_UNAVAILABLE:Lcom/sec/ims/util/SipError;

    .line 271
    invoke-virtual {v0, p2}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 272
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 273
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iget-boolean v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mIsValid:Z

    const-string v4, "Sip Error 407 or 503. DeRegister.."

    invoke-interface {v0, v2, v1, v3, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    .line 275
    :cond_4
    return-object p2
.end method

.method public releaseThrottle(I)V
    .locals 4
    .param p1, "releaseCase"    # I

    .line 291
    const-string v0, "RegiGvnSoftp"

    const/4 v1, 0x0

    if-nez p1, :cond_0

    .line 293
    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mIsPermanentStopped:Z

    goto :goto_0

    .line 294
    :cond_0
    const/4 v2, 0x1

    if-ne p1, v2, :cond_1

    .line 295
    const-string/jumbo v2, "releaseThrottle: sendDeregister"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 296
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    const/16 v3, 0xc

    invoke-interface {v2, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendDeregister(I)V

    .line 298
    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mIsPermanentStopped:Z

    .line 299
    iput v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mFailureCounter:I

    .line 300
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mRegiAt:J

    .line 301
    iput v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mForbiddenCount:I

    .line 302
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->stopRetryTimer()V

    .line 305
    :cond_1
    :goto_0
    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mIsPermanentStopped:Z

    if-nez v1, :cond_2

    .line 306
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "releaseThrottle: case by "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 308
    :cond_2
    return-void
.end method

.method public unRegisterIntentReceiver()V
    .locals 3

    .line 77
    const-string v0, "RegiGvnSoftp"

    const-string v1, "Un-register intent receiver(s)"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mShutdownEventReceiver:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone$ShutdownEventReceiver;

    invoke-virtual {v1, v2}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 81
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;->mWifiEventReceiver:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone$WifiEventReceiver;

    invoke-virtual {v1, v2}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 84
    goto :goto_0

    .line 82
    :catch_0
    move-exception v1

    .line 83
    .local v1, "e":Ljava/lang/IllegalArgumentException;
    const-string/jumbo v2, "unRegisterIntentReceiver: Receiver not registered!"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    .end local v1    # "e":Ljava/lang/IllegalArgumentException;
    :goto_0
    return-void
.end method
