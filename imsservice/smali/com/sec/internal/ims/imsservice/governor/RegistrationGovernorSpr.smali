.class public Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;
.super Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;
.source "RegistrationGovernorSpr.java"


# static fields
.field private static final ACTION_LOCATION_TIMEOUT:Ljava/lang/String; = "com.sec.sprint.wfc.LOCATION_TIMEOUT"

.field private static final ACTION_VOLTE_UI_DEFAULT_CHANGED:Ljava/lang/String; = "com.sec.sprint.wfc.VOLTE_UI_DEFAULT_CHANGED"

.field private static final DELAY_FOR_CDMA_HANDOVER:I = 0x3

.field protected static final INTENT_ACTION_SETUPWIZARD_COMPLETE:Ljava/lang/String; = "com.sec.android.app.secsetupwizard.SETUPWIZARD_COMPLETE"

.field private static final INTENT_RCS_REGISTRATION:Ljava/lang/String; = "com.samsung.android.messaging.action.REQUEST_RCS_REGISTRATION"

.field private static final INTENT_VOWIFI_HARDRESET:Ljava/lang/String; = "com.sec.sprint.wfc.HRADRESET_SUCCESS"

.field private static final LOG_TAG:Ljava/lang/String; = "RegiGvnSpr"

.field private static final WFC_SPRINT_URI:Landroid/net/Uri;

.field private static final mEventLocationTimeout:I = 0x320


# instance fields
.field private final LOCATION_REQUEST_TIMEOUT:I

.field private mGeolocationCon:Lcom/sec/internal/ims/imsservice/GeolocationController;

.field protected mIntentReceiverSPR:Landroid/content/BroadcastReceiver;

.field private mLocationTimeout:Landroid/os/Message;

.field protected mPrevVolteUIDefault:I

.field protected mSupportVoiceNetworksMenu:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 81
    const-string v0, "content://com.sec.sprint.wfc.provider/volte_pref"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->WFC_SPRINT_URI:Landroid/net/Uri;

    return-void
.end method

.method public constructor <init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V
    .locals 3
    .param p1, "regMan"    # Lcom/sec/internal/ims/imsservice/IRegistrationManager;
    .param p2, "telephonyManager"    # Lcom/sec/internal/ims/util/os/ITelephonyManager;
    .param p3, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;
    .param p4, "pdnController"    # Lcom/sec/internal/ims/imsservice/PdnController;
    .param p5, "context"    # Landroid/content/Context;

    .line 95
    invoke-direct/range {p0 .. p5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;-><init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V

    .line 85
    const v0, 0xafc8

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->LOCATION_REQUEST_TIMEOUT:I

    .line 86
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mLocationTimeout:Landroid/os/Message;

    .line 89
    const/4 v0, -0x1

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mPrevVolteUIDefault:I

    .line 90
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mSupportVoiceNetworksMenu:Z

    .line 165
    new-instance v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr$1;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr$1;-><init>(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mIntentReceiverSPR:Landroid/content/BroadcastReceiver;

    .line 97
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 98
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v1, "com.sec.sprint.wfc.HRADRESET_SUCCESS"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 99
    const-string v1, "com.sec.android.app.secsetupwizard.SETUPWIZARD_COMPLETE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 100
    const-string v1, "com.samsung.android.messaging.action.REQUEST_RCS_REGISTRATION"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 101
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mIntentReceiverSPR:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 103
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getGeolocationController()Lcom/sec/internal/ims/imsservice/GeolocationController;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mGeolocationCon:Lcom/sec/internal/ims/imsservice/GeolocationController;

    .line 105
    invoke-virtual {p3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->initSprUserSetting(I)V

    .line 106
    return-void
.end method

.method private initSprUserSetting(I)V
    .locals 10
    .param p1, "phoneId"    # I

    .line 119
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 120
    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    .line 119
    const-string v4, "omadm/./3GPP_IMS/VOLTE_USER_SETTING"

    invoke-static {v0, v4, v2, v3}, Lcom/sec/internal/ims/config/DmConfigHelper;->readInt(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Integer;I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 121
    .local v0, "volteUserSetting":I
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getContext()Landroid/content/Context;

    move-result-object v3

    .line 122
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v4

    .line 121
    const-string v5, "omadm/./3GPP_IMS/SPR_VOLTE_UI_DEFAULT"

    invoke-static {v3, v5, v2, v4}, Lcom/sec/internal/ims/config/DmConfigHelper;->readInt(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Integer;I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iput v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mPrevVolteUIDefault:I

    .line 123
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->isSupportVoiceNetworksMenu()Z

    move-result v2

    iput-boolean v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mSupportVoiceNetworksMenu:Z

    .line 124
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->getVoiceTechType()I

    move-result v2

    .line 125
    .local v2, "voiceTechType":I
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "initSprUserSetting: volteUserSetting = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", voiceTechType = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", mVolteUIDefault = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mPrevVolteUIDefault:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "RegiGvnSpr"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 127
    iget-boolean v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mSupportVoiceNetworksMenu:Z

    const-string v4, "content://com.samsung.rcs.dmconfigurationprovider/omadm/"

    const-string v5, "163"

    const-string v6, ",UPD VLT:"

    const/4 v7, 0x0

    const/4 v8, 0x2

    const/4 v9, 0x1

    if-eqz v3, :cond_4

    .line 128
    if-ne v0, v1, :cond_3

    .line 129
    iget v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mPrevVolteUIDefault:I

    if-eq v3, v1, :cond_2

    if-nez v3, :cond_0

    goto :goto_0

    .line 133
    :cond_0
    if-eq v3, v9, :cond_1

    if-ne v3, v8, :cond_8

    .line 134
    :cond_1
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 135
    .local v1, "cv":Landroid/content/ContentValues;
    sget-object v3, Lcom/sec/ims/configuration/DATA;->DM_FIELD_LIST:Ljava/util/List;

    .line 136
    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    .line 135
    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/ims/configuration/DATA$DM_FIELD_INFO;

    .line 136
    invoke-virtual {v3}, Lcom/sec/ims/configuration/DATA$DM_FIELD_INFO;->getName()Ljava/lang/String;

    move-result-object v3

    .line 137
    invoke-static {v7}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    .line 135
    invoke-virtual {v1, v3, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 138
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    invoke-virtual {v3, v4, v1}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    .line 139
    const v3, 0x100a1001

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ",OOB:ON VLT"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 140
    .end local v1    # "cv":Landroid/content/ContentValues;
    goto/16 :goto_3

    .line 131
    :cond_2
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-static {v1, v9, v3}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->setVoiceCallType(Landroid/content/Context;II)V

    .line 132
    const v1, 0x100a1000

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ",OOB:OFF VLT"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    goto/16 :goto_3

    .line 141
    :cond_3
    if-eq v0, v2, :cond_8

    .line 142
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-static {v1, v0, v3}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->setVoiceCallType(Landroid/content/Context;II)V

    .line 143
    const v1, 0x100a1002

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    goto/16 :goto_3

    .line 145
    :cond_4
    if-ne v0, v1, :cond_8

    .line 146
    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mPrevVolteUIDefault:I

    if-eq v1, v9, :cond_6

    if-ne v1, v8, :cond_5

    goto :goto_1

    .line 147
    :cond_5
    move v7, v9

    goto :goto_2

    :cond_6
    :goto_1
    nop

    :goto_2
    move v2, v7

    .line 148
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->setVoiceCallType(Landroid/content/Context;II)V

    .line 149
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mContext:Landroid/content/Context;

    sget-object v3, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_SLOT1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3, v2, p1}, Lcom/sec/internal/ims/config/DmConfigHelper;->setImsUserSetting(Landroid/content/Context;Ljava/lang/String;II)V

    .line 151
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 152
    .restart local v1    # "cv":Landroid/content/ContentValues;
    sget-object v3, Lcom/sec/ims/configuration/DATA;->DM_FIELD_LIST:Ljava/util/List;

    .line 153
    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    .line 152
    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/ims/configuration/DATA$DM_FIELD_INFO;

    .line 153
    invoke-virtual {v3}, Lcom/sec/ims/configuration/DATA$DM_FIELD_INFO;->getName()Ljava/lang/String;

    move-result-object v3

    .line 154
    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    .line 152
    invoke-virtual {v1, v3, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 155
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    invoke-virtual {v3, v4, v1}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    .line 156
    iget v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mPrevVolteUIDefault:I

    if-ne v3, v8, :cond_7

    .line 157
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mContext:Landroid/content/Context;

    invoke-static {v3, v8, p1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->setVoiceCallTypeUserAction(Landroid/content/Context;II)V

    .line 160
    :cond_7
    const v3, 0x100a1003

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ","

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mPrevVolteUIDefault:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 163
    .end local v1    # "cv":Landroid/content/ContentValues;
    :cond_8
    :goto_3
    return-void
.end method

.method private isSupportVoiceNetworksMenu()Z
    .locals 3

    .line 742
    invoke-static {}, Lcom/samsung/android/feature/SemCscFeature;->getInstance()Lcom/samsung/android/feature/SemCscFeature;

    move-result-object v0

    const-string v1, "CscFeature_Common_SupportVoiceNetworks"

    invoke-virtual {v0, v1}, Lcom/samsung/android/feature/SemCscFeature;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    .line 743
    .local v0, "supported":Z
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isSupportVoiceNetworksMenu = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "RegiGvnSpr"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 744
    return v0
.end method

.method private isVoWiFiPrefered(Z)Z
    .locals 4
    .param p1, "roaming"    # Z

    .line 285
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    .line 286
    .local v0, "phoneId":I
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez p1, :cond_1

    .line 287
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mContext:Landroid/content/Context;

    invoke-static {v3, v2, v0}, Lcom/sec/internal/ims/config/VowifiConfig;->getPrefMode(Landroid/content/Context;II)I

    move-result v3

    if-ne v3, v2, :cond_0

    move v1, v2

    :cond_0
    return v1

    .line 290
    :cond_1
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mContext:Landroid/content/Context;

    invoke-static {v3, v2, v0}, Lcom/sec/internal/ims/config/VowifiConfig;->getRoamPrefMode(Landroid/content/Context;II)I

    move-result v3

    if-ne v3, v2, :cond_2

    move v1, v2

    :cond_2
    return v1
.end method

.method private isVoltePrefChangedFromApp()Z
    .locals 10

    .line 710
    const/4 v0, 0x1

    .line 712
    .local v0, "isChanged":Z
    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mSupportVoiceNetworksMenu:Z

    const-string v2, "RegiGvnSpr"

    if-eqz v1, :cond_3

    .line 713
    const/4 v1, 0x0

    .line 715
    .local v1, "cr":Landroid/database/Cursor;
    :try_start_0
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    sget-object v5, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->WFC_SPRINT_URI:Landroid/net/Uri;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-virtual/range {v4 .. v9}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    move-object v1, v3

    .line 716
    if-eqz v1, :cond_0

    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3
    :try_end_0
    .catch Landroid/database/SQLException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v3, :cond_0

    .line 717
    const/4 v0, 0x0

    .line 722
    :cond_0
    if-eqz v1, :cond_1

    .line 723
    :goto_0
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    goto :goto_1

    .line 722
    :catchall_0
    move-exception v2

    goto :goto_2

    .line 719
    :catch_0
    move-exception v3

    .line 720
    .local v3, "e":Landroid/database/SQLException;
    :try_start_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "caught exception: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Landroid/database/SQLException;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 722
    nop

    .end local v3    # "e":Landroid/database/SQLException;
    if-eqz v1, :cond_1

    .line 723
    goto :goto_0

    .line 726
    .end local v1    # "cr":Landroid/database/Cursor;
    :cond_1
    :goto_1
    goto :goto_3

    .line 722
    .restart local v1    # "cr":Landroid/database/Cursor;
    :goto_2
    if-eqz v1, :cond_2

    .line 723
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    :cond_2
    throw v2

    .line 727
    .end local v1    # "cr":Landroid/database/Cursor;
    :cond_3
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-static {v1, v3}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->isUserToggledVoiceCallType(Landroid/content/Context;I)Z

    move-result v0

    .line 730
    :goto_3
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isVoltePrefChangedFromApp: VoiceNetworks ["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mSupportVoiceNetworksMenu:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, "] , Changed by user ["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, "]"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 732
    return v0
.end method

.method private notifyVolteUIDefaultChanged()V
    .locals 2

    .line 736
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 737
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.sec.sprint.wfc.VOLTE_UI_DEFAULT_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 738
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mContext:Landroid/content/Context;

    invoke-static {v1, v0}, Lcom/sec/internal/ims/config/ImsUtil;->sendBroadcast(Landroid/content/Context;Landroid/content/Intent;)V

    .line 739
    return-void
.end method

.method private startLocTimeoutTimer(J)V
    .locals 3
    .param p1, "millis"    # J

    .line 599
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "startLocTimeoutTimer: millis = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvnSpr"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 600
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mLocationTimeout:Landroid/os/Message;

    if-eqz v0, :cond_0

    .line 601
    const-string/jumbo v0, "startLocTimeoutTimer: timer already running"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 602
    return-void

    .line 605
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    const/16 v1, 0x320

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mLocationTimeout:Landroid/os/Message;

    .line 606
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mLocationTimeout:Landroid/os/Message;

    invoke-interface {v0, v1, p1, p2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 607
    return-void
.end method

.method private stopLocTimeoutTimer()V
    .locals 2

    .line 610
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mLocationTimeout:Landroid/os/Message;

    if-eqz v0, :cond_1

    .line 611
    const-string v0, "RegiGvnSpr"

    const-string/jumbo v1, "stopLocTimeoutTimer:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 612
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    const/16 v1, 0x320

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 613
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->removeMessages(I)V

    .line 615
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mLocationTimeout:Landroid/os/Message;

    .line 617
    :cond_1
    return-void
.end method


# virtual methods
.method protected applyVoPsPolicy(Ljava/util/Set;)Ljava/util/Set;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 539
    .local p1, "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    if-nez p1, :cond_0

    .line 540
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    return-object v0

    .line 543
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v0}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getCallState()I

    move-result v0

    .line 544
    .local v0, "callState":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "applyVoPsPolicy: call state = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "RegiGvnSpr"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 546
    const-string v1, "mmtel"

    invoke-interface {p1, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 547
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-interface {v2, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v2

    iget-object v2, v2, Lcom/sec/internal/ims/net/NetworkEvent;->voiceOverPs:Lcom/sec/internal/ims/util/VoPsIndication;

    sget-object v3, Lcom/sec/internal/ims/util/VoPsIndication;->NOT_SUPPORTED:Lcom/sec/internal/ims/util/VoPsIndication;

    if-ne v2, v3, :cond_1

    if-nez v0, :cond_1

    .line 549
    const-string v2, "applyVoPsPolicy"

    invoke-virtual {p0, p1, v1, v2}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object p1

    .line 553
    :cond_1
    return-object p1
.end method

.method public checkProfileUpdateFromDM(Z)V
    .locals 14
    .param p1, "force"    # Z
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "MissingPermission"
        }
    .end annotation

    .line 359
    const-string v0, "omadm/./3GPP_IMS/P-CSCF_Address"

    const-string v1, "omadm/./3GPP_IMS/Public_user_identity_List/Public_user_identity_List_1/Public_user_identity"

    const-string v2, "omadm/./3GPP_IMS/Private_user_identity"

    const-string v3, "omadm/./3GPP_IMS/Home_network_domain_name"

    filled-new-array {v3, v2, v1, v0}, [Ljava/lang/String;

    move-result-object v6

    .line 366
    .local v6, "sprDmConfig":[Ljava/lang/String;
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mContext:Landroid/content/Context;

    const-string/jumbo v5, "phone"

    invoke-virtual {v4, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    move-object v10, v4

    check-cast v10, Landroid/telephony/TelephonyManager;

    .line 368
    .local v10, "tm":Landroid/telephony/TelephonyManager;
    invoke-virtual {v10}, Landroid/telephony/TelephonyManager;->getLine1Number()Ljava/lang/String;

    move-result-object v11

    .line 369
    .local v11, "line":Ljava/lang/String;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Line: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v12, "RegiGvnSpr"

    invoke-static {v12, v4}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 371
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    .line 372
    const-string v5, "content://com.samsung.rcs.dmconfigurationprovider/"

    invoke-static {v5}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    .line 371
    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-virtual/range {v4 .. v9}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4

    .line 373
    .local v4, "cur":Landroid/database/Cursor;
    if-eqz v4, :cond_5

    .line 374
    :try_start_0
    invoke-interface {v4}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v5

    if-eqz v5, :cond_5

    .line 375
    const/4 v5, 0x0

    .line 376
    .local v5, "key":Ljava/lang/String;
    const/4 v7, 0x0

    .line 377
    .local v7, "value":Ljava/lang/String;
    const/4 v8, 0x0

    .line 379
    .local v8, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_0
    const/4 v9, 0x0

    invoke-interface {v4, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v9

    move-object v5, v9

    .line 380
    const/4 v9, 0x1

    invoke-interface {v4, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v9

    move-object v7, v9

    .line 381
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, ": "

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v12, v9}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 382
    invoke-virtual {v3, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_1

    .line 384
    iget-object v9, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v9

    invoke-virtual {v9, v7}, Lcom/sec/ims/settings/ImsProfile;->setDomain(Ljava/lang/String;)V

    .line 385
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "domain: "

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v13, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v13}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v13

    invoke-virtual {v13}, Lcom/sec/ims/settings/ImsProfile;->getDomain()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v12, v9}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 386
    :cond_1
    invoke-virtual {v2, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v13, "<mdn>"

    if-eqz v9, :cond_2

    if-eqz v11, :cond_2

    .line 389
    :try_start_1
    iget-object v9, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v9

    invoke-virtual {v7, v13, v11}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v9, v13}, Lcom/sec/ims/settings/ImsProfile;->setImpi(Ljava/lang/String;)V

    .line 390
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "impi: "

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v13, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v13}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v13

    invoke-virtual {v13}, Lcom/sec/ims/settings/ImsProfile;->getImpi()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v12, v9}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 391
    :cond_2
    invoke-virtual {v1, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_3

    if-eqz v11, :cond_3

    .line 393
    iget-object v9, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v9

    invoke-virtual {v7, v13, v11}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v9, v13}, Lcom/sec/ims/settings/ImsProfile;->setImpuList(Ljava/lang/String;)V

    .line 394
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "impu: "

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v13, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v13}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v13

    invoke-virtual {v13}, Lcom/sec/ims/settings/ImsProfile;->getImpuList()Ljava/util/List;

    move-result-object v13

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v12, v9}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 395
    :cond_3
    invoke-virtual {v0, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_4

    .line 396
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    move-object v8, v9

    .line 397
    invoke-interface {v8, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 398
    iget-object v9, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v9

    invoke-virtual {v9, v8}, Lcom/sec/ims/settings/ImsProfile;->setPcscfList(Ljava/util/List;)V

    .line 399
    iget-object v9, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v9

    const/4 v13, 0x5

    invoke-virtual {v9, v13}, Lcom/sec/ims/settings/ImsProfile;->setPcscfPreference(I)V

    .line 400
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v13, "pcscf: "

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v13, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v13}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v13

    invoke-virtual {v13}, Lcom/sec/ims/settings/ImsProfile;->getPcscfList()Ljava/util/List;

    move-result-object v13

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v12, v9}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 402
    :cond_4
    :goto_0
    invoke-interface {v4}, Landroid/database/Cursor;->moveToNext()Z

    move-result v9
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v9, :cond_0

    goto :goto_2

    .line 371
    .end local v5    # "key":Ljava/lang/String;
    .end local v7    # "value":Ljava/lang/String;
    .end local v8    # "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :catchall_0
    move-exception v0

    .end local v4    # "cur":Landroid/database/Cursor;
    .end local v6    # "sprDmConfig":[Ljava/lang/String;
    .end local v10    # "tm":Landroid/telephony/TelephonyManager;
    .end local v11    # "line":Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;
    .end local p1    # "force":Z
    :try_start_2
    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 405
    .restart local v4    # "cur":Landroid/database/Cursor;
    .restart local v6    # "sprDmConfig":[Ljava/lang/String;
    .restart local v10    # "tm":Landroid/telephony/TelephonyManager;
    .restart local v11    # "line":Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;
    .restart local p1    # "force":Z
    :catchall_1
    move-exception v1

    :try_start_3
    invoke-interface {v4}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception v2

    invoke-virtual {v0, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v1

    :cond_5
    :goto_2
    if-eqz v4, :cond_6

    invoke-interface {v4}, Landroid/database/Cursor;->close()V

    .line 406
    .end local v4    # "cur":Landroid/database/Cursor;
    :cond_6
    return-void
.end method

.method public checkValidPcscfIp(Lcom/sec/internal/ims/imsservice/RegisterTask;Ljava/util/List;)Ljava/util/List;
    .locals 7
    .param p1, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/imsservice/RegisterTask;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 303
    .local p2, "pcscfs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 304
    .local v0, "validPcscfIp":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getLinkProperties(Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;)Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;

    move-result-object v1

    .line 305
    .local v1, "lp":Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;
    const/4 v2, 0x0

    .line 307
    .local v2, "hasipv4address":Z
    if-eqz p2, :cond_b

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_b

    if-nez v1, :cond_0

    goto/16 :goto_5

    .line 311
    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "PcscfIp: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "RegiGvnSpr"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 313
    invoke-virtual {v1}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;->hasGlobalIPv6Address()Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;->hasIPv6DefaultRoute()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 315
    :cond_1
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 316
    .local v5, "pcscf":Ljava/lang/String;
    invoke-static {v5}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isIPv6Address(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 317
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 319
    .end local v5    # "pcscf":Ljava/lang/String;
    :cond_2
    goto :goto_0

    .line 322
    :cond_3
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 323
    .restart local v5    # "pcscf":Ljava/lang/String;
    invoke-static {v5}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isIPv4Address(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 324
    const/4 v2, 0x1

    .line 325
    goto :goto_2

    .line 327
    .end local v5    # "pcscf":Ljava/lang/String;
    :cond_4
    goto :goto_1

    .line 329
    :cond_5
    :goto_2
    if-eqz v2, :cond_9

    .line 330
    const-string v3, "ipv4"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 331
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v3

    if-eqz v3, :cond_6

    .line 332
    const-string v3, "Don\'t use ipv6 addr for RCS"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 333
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 336
    :cond_6
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_a

    .line 337
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_8

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 338
    .restart local v5    # "pcscf":Ljava/lang/String;
    invoke-static {v5}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isIPv4Address(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_7

    .line 339
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 341
    .end local v5    # "pcscf":Ljava/lang/String;
    :cond_7
    goto :goto_3

    :cond_8
    goto :goto_4

    .line 344
    :cond_9
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v3

    if-eqz v3, :cond_a

    .line 345
    const-string v3, "Ipv4 pcscf addr isn\'t exist for RCS"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 346
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 350
    :cond_a
    :goto_4
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ValidPcscfIp: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 351
    return-object v0

    .line 308
    :cond_b
    :goto_5
    return-object v0
.end method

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

    .line 202
    .local p1, "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    .line 203
    .local v0, "phoneId":I
    invoke-super {p0, p1, p2}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->filterService(Ljava/util/Set;I)Ljava/util/Set;

    move-result-object v1

    .line 205
    .local v1, "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mContext:Landroid/content/Context;

    const-string/jumbo v3, "sms_over_ip_network_indication"

    const-string v4, ""

    invoke-static {v2, v3, v4}, Lcom/sec/ims/settings/NvConfiguration;->get(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 207
    .local v2, "feature":Ljava/lang/String;
    const-string v3, "1"

    invoke-static {v2, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 214
    const-string/jumbo v3, "smsip"

    const-string v4, "DM off."

    invoke-virtual {p0, v1, v3, v4}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v1

    .line 218
    :cond_0
    const/16 v3, 0x12

    const-string v4, "RegiGvnSpr"

    const-string v5, "mmtel"

    if-eq p2, v3, :cond_3

    .line 219
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->getVoiceTechType()I

    move-result v3

    if-eqz v3, :cond_1

    .line 220
    const-string v3, "VoLTE OFF"

    invoke-virtual {p0, v1, v5, v3}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v1

    .line 222
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v5, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->NO_MMTEL_USER_SETTINGS_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v5

    invoke-virtual {v3, v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 225
    :cond_1
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mContext:Landroid/content/Context;

    invoke-static {v3}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isMobileDataOn(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_7

    .line 226
    const-string v3, "filterService: Mobile data OFF!"

    invoke-static {v4, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 227
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    const-string v4, "im"

    invoke-virtual {v3, v4}, Lcom/sec/ims/settings/ImsProfile;->hasService(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_2

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 228
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    const-string v4, "ft"

    invoke-virtual {v3, v4}, Lcom/sec/ims/settings/ImsProfile;->hasService(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 229
    :cond_2
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    return-object v3

    .line 233
    :cond_3
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/settings/ImsProfile;->getPdnType()I

    move-result v3

    const/16 v6, 0xb

    if-ne v3, v6, :cond_7

    .line 234
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mContext:Landroid/content/Context;

    invoke-static {v3, v0}, Lcom/sec/internal/ims/config/VowifiConfig;->isEnabled(Landroid/content/Context;I)Z

    move-result v3

    if-nez v3, :cond_4

    .line 235
    const-string v3, "filterService: remove [ALL] by Wi-Fi Calling OFF"

    invoke-static {v4, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 236
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v4, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->USER_SETTINGS_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 237
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    return-object v3

    .line 249
    :cond_4
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mContext:Landroid/content/Context;

    invoke-static {v3, v5, v0}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v3

    const/4 v6, 0x1

    if-ne v3, v6, :cond_5

    .line 250
    invoke-interface {v1, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    .line 252
    const-string v3, "filterService: add [mmtel] by Wi-Fi Calling ON"

    invoke-static {v4, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 253
    invoke-interface {v1, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 256
    :cond_5
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v3}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getCallState()I

    move-result v3

    if-nez v3, :cond_7

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    .line 257
    invoke-interface {v3}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->isNetworkRoaming()Z

    move-result v3

    invoke-direct {p0, v3}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->isVoWiFiPrefered(Z)Z

    move-result v3

    if-nez v3, :cond_7

    .line 258
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v3, v0}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v3

    iget v3, v3, Lcom/sec/internal/ims/net/NetworkEvent;->voiceNetwork:I

    .line 259
    .local v3, "voiceRat":I
    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v7, v0}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v7

    iget-boolean v7, v7, Lcom/sec/internal/ims/net/NetworkEvent;->csOutOfService:Z

    xor-int/2addr v6, v7

    .line 260
    .local v6, "voiceInSvc":Z
    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v7, v0}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v7

    iget-boolean v7, v7, Lcom/sec/internal/ims/net/NetworkEvent;->isPsOnlyReg:Z

    .line 261
    .local v7, "isPsOnlyReg":Z
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "filterService: voiceRat ["

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, "] voiceInSvc ["

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v9, "] PsOnlyReg ["

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v9, "]"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v4, v0, v8}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 263
    if-eqz v6, :cond_7

    if-eqz v3, :cond_7

    const/16 v8, 0xd

    if-ne v3, v8, :cond_6

    if-nez v7, :cond_7

    .line 265
    :cond_6
    const-string v8, "filterService: remove [mmtel] due to cellular pref. mode"

    invoke-static {v4, v0, v8}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 267
    const-string v4, "VoWiFi cellular pref. mode"

    invoke-virtual {p0, v1, v5, v4}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v1

    .line 269
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v5, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->NO_MMTEL_USER_SETTINGS_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 275
    .end local v3    # "voiceRat":I
    .end local v6    # "voiceInSvc":Z
    .end local v7    # "isPsOnlyReg":Z
    :cond_7
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/rcs/util/RcsUtils$DualRcs;->isRegAllowed(Landroid/content/Context;I)Z

    move-result v3

    if-nez v3, :cond_8

    .line 276
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getRcsServiceList()[Ljava/lang/String;

    move-result-object v3

    array-length v4, v3

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v4, :cond_8

    aget-object v6, v3, v5

    .line 277
    .local v6, "service":Ljava/lang/String;
    const-string v7, "No DualRcs"

    invoke-virtual {p0, v1, v6, v7}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v1

    .line 276
    .end local v6    # "service":Ljava/lang/String;
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 281
    :cond_8
    return-object v1
.end method

.method public isLocationInfoLoaded(I)Z
    .locals 5
    .param p1, "rat"    # I

    .line 558
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "isLocationInfoLoaded: rat = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvnSpr"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 560
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getSupportedGeolocationPhase()I

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_4

    const/16 v0, 0x12

    if-eq p1, v0, :cond_0

    goto :goto_1

    .line 565
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mGeolocationCon:Lcom/sec/internal/ims/imsservice/GeolocationController;

    const/4 v3, 0x0

    if-eqz v0, :cond_3

    .line 566
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v4

    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/imsservice/GeolocationController;->isCountryCodeLoaded(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 567
    const-string v0, "isLocationInfoLoaded: country code loaded"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 568
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->stopLocTimeoutTimer()V

    .line 569
    return v2

    .line 570
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mGeolocationCon:Lcom/sec/internal/ims/imsservice/GeolocationController;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/GeolocationController;->isLocationServiceEnabled()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 571
    const-string v0, "isLocationInfoLoaded: request location info"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 572
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mGeolocationCon:Lcom/sec/internal/ims/imsservice/GeolocationController;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1, v3}, Lcom/sec/internal/ims/imsservice/GeolocationController;->startGeolocationUpdate(IZ)Z

    .line 573
    const-wide/32 v0, 0xafc8

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->startLocTimeoutTimer(J)V

    goto :goto_0

    .line 575
    :cond_2
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->notifyLocationTimeout()V

    .line 578
    :cond_3
    :goto_0
    return v3

    .line 562
    :cond_4
    :goto_1
    return v2
.end method

.method public isReadyToRegister(I)Z
    .locals 7
    .param p1, "rat"    # I

    .line 442
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 443
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v0, v2, :cond_0

    .line 444
    return v1

    .line 447
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    const/4 v3, 0x0

    const-string v4, "RegiGvnSpr"

    if-eq v0, v2, :cond_8

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iget-boolean v0, v0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mIsUpdateRegistering:Z

    if-eqz v0, :cond_1

    goto/16 :goto_1

    .line 452
    :cond_1
    const/16 v0, 0x12

    if-eq p1, v0, :cond_2

    .line 453
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-interface {v0, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v0

    iget-boolean v0, v0, Lcom/sec/internal/ims/net/NetworkEvent;->isDataRoaming:Z

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->allowRoaming()Z

    move-result v0

    if-nez v0, :cond_2

    .line 454
    const-string v0, "isReadyToRegister: IMS roaming is not allowed."

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 455
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->ROAMING_NOT_SUPPORTED:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 456
    return v3

    .line 460
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getPdnType()I

    move-result v0

    const/16 v2, 0xf

    if-eq v0, v2, :cond_5

    .line 461
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-interface {v0, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getTelephonyCallStatus(I)I

    move-result v0

    if-eqz v0, :cond_5

    .line 463
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 464
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    .line 465
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModuleManager()Lcom/sec/internal/ims/imsservice/ServiceModuleManager;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/volte2/VolteServiceModule;->NAME:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/volte2/VolteServiceModule;

    .line 466
    .local v0, "vsm":Lcom/sec/internal/ims/volte2/VolteServiceModule;
    if-eqz v0, :cond_3

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->hasCsCall(I)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 467
    const-string v1, "isReadyToRegister: TelephonyCallStatus is not idle (CS call)"

    invoke-static {v4, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 468
    return v3

    .line 470
    .end local v0    # "vsm":Lcom/sec/internal/ims/volte2/VolteServiceModule;
    :cond_3
    goto :goto_0

    .line 471
    :cond_4
    const-string v0, "isReadyToRegister: TelephonyCallStatus is not idle"

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 472
    return v3

    .line 481
    :cond_5
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 482
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 483
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    const-string/jumbo v5, "version"

    invoke-static {v5, v2}, Lcom/sec/internal/ims/config/ImsUtil;->getPathWithPhoneId(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    const/4 v5, -0x1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 482
    invoke-static {v0, v2, v6}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->readIntParam(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 484
    .local v0, "configversion":I
    if-gtz v0, :cond_6

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mContext:Landroid/content/Context;

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 485
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v6

    .line 484
    invoke-static {v2, v5, v6}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->getRcsUserSetting(Landroid/content/Context;II)I

    move-result v2

    if-ne v2, v5, :cond_6

    .line 486
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    const-string v2, "isReadyToRegister: User don\'t try RCS service yet"

    invoke-static {v4, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 487
    return v3

    .line 490
    :cond_6
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mContext:Landroid/content/Context;

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 491
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v5

    .line 490
    const-string v6, "defaultmsgappinuse"

    invoke-static {v2, v6, v5}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    if-eq v2, v1, :cond_7

    .line 492
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    const-string v2, "isReadyToRegister: Default MSG app isn\'t used for RCS"

    invoke-static {v4, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 493
    return v3

    .line 496
    .end local v0    # "configversion":I
    :cond_7
    return v1

    .line 448
    :cond_8
    :goto_1
    const-string v0, "isReadyToRegister: REGISTERING or during update registration."

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 449
    return v3
.end method

.method public notifyLocationTimeout()V
    .locals 2

    .line 583
    const-string v0, "RegiGvnSpr"

    const-string v1, "notifyLocationTimeout:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 585
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->stopLocTimeoutTimer()V

    .line 587
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mGeolocationCon:Lcom/sec/internal/ims/imsservice/GeolocationController;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/GeolocationController;->getIsReadyLocationService()Z

    move-result v1

    if-nez v1, :cond_0

    .line 588
    const-string v1, "notifyLocationTimeout: loc service not ready, do not notify"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 589
    const-wide/32 v0, 0xafc8

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->startLocTimeoutTimer(J)V

    .line 590
    return-void

    .line 593
    :cond_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 594
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.sec.sprint.wfc.LOCATION_TIMEOUT"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 595
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 596
    return-void
.end method

.method public onConfigUpdated()V
    .locals 12

    .line 627
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    goto :goto_0

    :cond_0
    move v0, v1

    .line 628
    .local v0, "phoneId":I
    :goto_0
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mContext:Landroid/content/Context;

    .line 629
    const/4 v3, -0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 628
    const-string v5, "omadm/./3GPP_IMS/VOLTE_USER_SETTING"

    invoke-static {v2, v5, v4, v0}, Lcom/sec/internal/ims/config/DmConfigHelper;->readInt(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Integer;I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 630
    .local v2, "volteUserSetting":I
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->getVoiceTechType(I)I

    move-result v4

    .line 632
    .local v4, "voiceCallType":I
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onConfigUpdated: volteUserSetting = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", voiceCallType = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "RegiGvnSpr"

    invoke-static {v6, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 635
    iget-boolean v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mSupportVoiceNetworksMenu:Z

    const-string v7, ","

    const-string v8, ",DM UPD:"

    const/4 v9, 0x1

    if-eqz v5, :cond_3

    .line 636
    if-eq v2, v3, :cond_1

    .line 637
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mContext:Landroid/content/Context;

    invoke-static {v5, v2, v0}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->setVoiceCallType(Landroid/content/Context;II)V

    goto :goto_1

    .line 638
    :cond_1
    if-eq v4, v9, :cond_2

    .line 639
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mContext:Landroid/content/Context;

    invoke-static {v5, v9, v0}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->setVoiceCallType(Landroid/content/Context;II)V

    .line 642
    :cond_2
    :goto_1
    const v5, 0x100a1004

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v5, v10}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 667
    :cond_3
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getContext()Landroid/content/Context;

    move-result-object v5

    .line 668
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    .line 667
    const-string v11, "omadm/./3GPP_IMS/SPR_VOLTE_UI_DEFAULT"

    invoke-static {v5, v11, v10}, Lcom/sec/internal/ims/config/DmConfigHelper;->readInt(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 669
    .local v5, "currVolteUIDefault":I
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "onConfigUpdated: currentVolteUIDefault = "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, ", prevVolteUIDefault = "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v11, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mPrevVolteUIDefault:I

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v6, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 671
    if-eq v5, v3, :cond_b

    iget v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mPrevVolteUIDefault:I

    if-eq v5, v3, :cond_b

    .line 672
    iput v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mPrevVolteUIDefault:I

    .line 673
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    .line 674
    .local v3, "cv":Landroid/content/ContentValues;
    sget-object v10, Lcom/sec/ims/configuration/DATA;->DM_FIELD_LIST:Ljava/util/List;

    const-string v11, "163"

    invoke-static {v11}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v11

    invoke-interface {v10, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/sec/ims/configuration/DATA$DM_FIELD_INFO;

    invoke-virtual {v10}, Lcom/sec/ims/configuration/DATA$DM_FIELD_INFO;->getName()Ljava/lang/String;

    move-result-object v10

    .line 675
    .local v10, "volteSetting":Ljava/lang/String;
    const/4 v11, 0x2

    if-ne v5, v11, :cond_5

    .line 676
    const v6, 0x100a1005

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ",DM UPD:VLT FORCED ON"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 677
    iget-boolean v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mSupportVoiceNetworksMenu:Z

    if-eqz v6, :cond_4

    .line 678
    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v10, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 679
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->notifyVolteUIDefaultChanged()V

    goto :goto_6

    .line 681
    :cond_4
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mContext:Landroid/content/Context;

    invoke-static {v6, v1, v0}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->setVoiceCallType(Landroid/content/Context;II)V

    .line 682
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mContext:Landroid/content/Context;

    invoke-static {v1, v11, v0}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->setVoiceCallTypeUserAction(Landroid/content/Context;II)V

    .line 683
    return-void

    .line 686
    :cond_5
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->isVoltePrefChangedFromApp()Z

    move-result v11

    .line 687
    .local v11, "isChangedByUser":Z
    if-nez v11, :cond_9

    .line 688
    iget-boolean v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mSupportVoiceNetworksMenu:Z

    if-eqz v6, :cond_7

    .line 689
    if-nez v5, :cond_6

    .line 690
    invoke-static {v9}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    :cond_6
    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    .line 689
    :goto_2
    invoke-virtual {v3, v10, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4

    .line 692
    :cond_7
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mContext:Landroid/content/Context;

    if-nez v5, :cond_8

    .line 693
    goto :goto_3

    :cond_8
    move v9, v1

    .line 692
    :goto_3
    invoke-static {v6, v9, v0}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->setVoiceCallType(Landroid/content/Context;II)V

    .line 694
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mContext:Landroid/content/Context;

    invoke-static {v6, v1, v0}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->setVoiceCallTypeUserAction(Landroid/content/Context;II)V

    goto :goto_4

    .line 697
    :cond_9
    const-string v1, "onConfigUpdated: user pref already changed from app"

    invoke-static {v6, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 700
    :goto_4
    const v1, 0x100a1006

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 701
    if-eqz v11, :cond_a

    const-string v8, "1"

    goto :goto_5

    :cond_a
    const-string v8, "0"

    :goto_5
    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 700
    invoke-static {v1, v6}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 703
    .end local v11    # "isChangedByUser":Z
    :goto_6
    invoke-virtual {v3}, Landroid/content/ContentValues;->size()I

    move-result v1

    if-lez v1, :cond_b

    .line 704
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v6, "content://com.samsung.rcs.dmconfigurationprovider/omadm/"

    invoke-static {v6}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v6

    invoke-virtual {v1, v6, v3}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    .line 707
    .end local v3    # "cv":Landroid/content/ContentValues;
    .end local v10    # "volteSetting":Ljava/lang/String;
    :cond_b
    return-void
.end method

.method public onPdnRequestFailed(Ljava/lang/String;)V
    .locals 3
    .param p1, "reason"    # Ljava/lang/String;

    .line 110
    invoke-super {p0, p1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->onPdnRequestFailed(Ljava/lang/String;)V

    .line 111
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v0

    const/16 v1, 0xd

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 112
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v0

    const/16 v1, 0xb

    if-ne v0, v1, :cond_0

    .line 113
    const-string v0, "RegiGvnSpr"

    const-string/jumbo v1, "send ImsNotAvailable"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 114
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->notifyImsNotAvailable(Lcom/sec/internal/ims/imsservice/RegisterTask;Z)V

    .line 116
    :cond_0
    return-void
.end method

.method public onSipError(Ljava/lang/String;Lcom/sec/ims/util/SipError;)Lcom/sec/ims/util/SipError;
    .locals 9
    .param p1, "service"    # Ljava/lang/String;
    .param p2, "error"    # Lcom/sec/ims/util/SipError;

    .line 410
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

    const-string v1, "RegiGvnSpr"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 412
    const-string v0, "mmtel"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/16 v1, 0x2b

    if-eqz v0, :cond_3

    .line 415
    invoke-virtual {p2}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v0

    .line 416
    .local v0, "code":I
    const/16 v2, 0x1e6

    if-eq v0, v2, :cond_2

    const/16 v2, 0x1e7

    if-eq v0, v2, :cond_2

    const/16 v2, 0x198

    if-ne v0, v2, :cond_0

    goto :goto_0

    .line 420
    :cond_0
    const/16 v2, 0x190

    if-lt v0, v2, :cond_1

    const/16 v2, 0x2bb

    if-gt v0, v2, :cond_1

    .line 421
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 422
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/16 v7, 0xbb8

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " error"

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface/range {v3 .. v8}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZILjava/lang/String;)V

    .line 426
    :cond_1
    sget-object v2, Lcom/sec/internal/ims/util/SipErrorBase;->SIP_INVITE_TIMEOUT:Lcom/sec/ims/util/SipError;

    invoke-virtual {v2, p2}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 427
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 428
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/16 v7, 0xbb8

    const-string v8, "invite timeout"

    invoke-interface/range {v3 .. v8}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZILjava/lang/String;)V

    goto :goto_1

    .line 417
    :cond_2
    :goto_0
    return-object p2

    .line 431
    .end local v0    # "code":I
    :cond_3
    const-string v0, "im"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "ft"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_2

    :cond_4
    :goto_1
    goto :goto_3

    .line 432
    :cond_5
    :goto_2
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->FORBIDDEN:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p2}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 433
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 434
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/4 v2, 0x1

    iget-boolean v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mIsValid:Z

    const-string v4, "SIP ERROR[IM] : FORBIDDEN. DeRegister.."

    invoke-interface {v0, v1, v2, v3, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    .line 437
    :cond_6
    :goto_3
    return-object p2
.end method

.method public onTelephonyCallStatusChanged(I)V
    .locals 10
    .param p1, "callState"    # I

    .line 501
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    .line 502
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModuleManager()Lcom/sec/internal/ims/imsservice/ServiceModuleManager;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/volte2/VolteServiceModule;->NAME:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/volte2/VolteServiceModule;

    .line 503
    .local v0, "vsm":Lcom/sec/internal/ims/volte2/VolteServiceModule;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v1

    .line 504
    .local v1, "reg":Lcom/sec/ims/ImsRegistration;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "onTelephonyCallStatusChanged: callState = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "RegiGvnSpr"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 506
    const/16 v2, 0x12

    if-nez p1, :cond_0

    .line 516
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v4

    if-eq v4, v2, :cond_0

    if-eqz v1, :cond_0

    .line 517
    const-string v4, "mmtel"

    invoke-virtual {v1, v4}, Lcom/sec/ims/ImsRegistration;->hasService(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 518
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/4 v6, 0x0

    invoke-interface {v4, v5, v6}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->addPendingUpdateRegistration(Lcom/sec/internal/ims/imsservice/RegisterTask;I)V

    .line 525
    :cond_0
    if-eqz v0, :cond_2

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v4

    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->hasCsCall(I)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 526
    if-eqz v1, :cond_2

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v4

    if-eqz v4, :cond_2

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 527
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v4

    if-eq v4, v2, :cond_2

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 528
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v2

    sget-object v4, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v2, v4, :cond_1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 529
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v2

    sget-object v4, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v2, v4, :cond_2

    .line 530
    :cond_1
    const-string v2, "CS call. Trigger deregister for RCS"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 531
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/4 v3, 0x7

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 532
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/4 v8, 0x0

    const-string v9, "CS call. Trigger deregister for RCS"

    invoke-interface/range {v4 .. v9}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZILjava/lang/String;)V

    .line 535
    :cond_2
    return-void
.end method

.method public requestLocation(I)V
    .locals 2
    .param p1, "phoneId"    # I

    .line 621
    const-string v0, "RegiGvnSpr"

    const-string/jumbo v1, "requestLocation:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 622
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mGeolocationCon:Lcom/sec/internal/ims/imsservice/GeolocationController;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/sec/internal/ims/imsservice/GeolocationController;->startGeolocationUpdate(IZ)Z

    .line 623
    return-void
.end method

.method public unRegisterIntentReceiver()V
    .locals 3

    .line 192
    const-string v0, "RegiGvnSpr"

    const-string v1, "Un-register intent receiver(s)"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 194
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mIntentReceiverSPR:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 197
    goto :goto_0

    .line 195
    :catch_0
    move-exception v1

    .line 196
    .local v1, "e":Ljava/lang/IllegalArgumentException;
    const-string/jumbo v2, "unRegisterIntentReceiver: Receiver not registered!"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 198
    .end local v1    # "e":Ljava/lang/IllegalArgumentException;
    :goto_0
    return-void
.end method
