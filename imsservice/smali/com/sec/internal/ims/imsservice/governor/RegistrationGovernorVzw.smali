.class public Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;
.super Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;
.source "RegistrationGovernorVzw.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$callSnapshot;
    }
.end annotation


# static fields
.field private static final DEFAULT_RETRY_AFTER:I = 0x1e

.field private static final DEFAULT_TIMS_TIMER:I = 0x78

.field private static final DELAY_FOR_CDMALESS_MODEL:I = 0x6

.field private static final DELAY_FOR_CDMA_HANDOVER:I = 0x3

.field protected static final INTENT_ACTION_TRIGGER_OMADM_TREE_SYNC:Ljava/lang/String; = "com.samsung.sdm.START_DM_SYNC_SESSION"

.field private static final LOG_TAG:Ljava/lang/String; = "RegiGvnVzw"


# instance fields
.field protected mCallSnapshot:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$callSnapshot;

.field protected mDmLastEabEnabled:Z

.field protected mDmLastLvcEnabled:Z

.field protected mDmLastVceEnabled:Z

.field protected mDmLastVolteEnabled:Z

.field protected mDmTimsTimer:I

.field protected mDmVolteNodeUpdated:Z

.field protected mHasPendingDeregistration:Z

.field protected mHasPendingOmadmUpdate:Z

.field protected mHasPendingReregistration:Z

.field protected mIsInviteForbidden:Z

.field protected mOverrideEpdgCellularPref:Z

.field protected final mRegRetryTime:[I


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V
    .locals 7
    .param p1, "regMan"    # Lcom/sec/internal/ims/imsservice/IRegistrationManager;
    .param p2, "telephonyManager"    # Lcom/sec/internal/ims/util/os/ITelephonyManager;
    .param p3, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;
    .param p4, "pdnController"    # Lcom/sec/internal/ims/imsservice/PdnController;
    .param p5, "context"    # Landroid/content/Context;

    .line 138
    invoke-direct/range {p0 .. p5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;-><init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V

    .line 87
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mHasPendingDeregistration:Z

    .line 88
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mHasPendingReregistration:Z

    .line 89
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmLastVolteEnabled:Z

    .line 90
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmLastLvcEnabled:Z

    .line 91
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmLastEabEnabled:Z

    .line 92
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmLastVceEnabled:Z

    .line 93
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mIsInviteForbidden:Z

    .line 94
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmVolteNodeUpdated:Z

    .line 95
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mHasPendingOmadmUpdate:Z

    .line 96
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mOverrideEpdgCellularPref:Z

    .line 97
    const/16 v1, 0x78

    iput v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmTimsTimer:I

    .line 98
    new-instance v1, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$callSnapshot;

    invoke-direct {v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$callSnapshot;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mCallSnapshot:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$callSnapshot;

    .line 101
    const/4 v1, 0x7

    new-array v1, v1, [I

    fill-array-data v1, :array_0

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegRetryTime:[I

    .line 140
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 141
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    .line 140
    const/4 v3, 0x1

    const-string v4, "mmtel"

    invoke-static {v1, v4, v3, v2}, Lcom/sec/internal/ims/config/DmConfigHelper;->readSwitch(Landroid/content/Context;Ljava/lang/String;ZI)Z

    move-result v1

    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmLastVolteEnabled:Z

    .line 143
    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmLastVolteEnabled:Z

    const-string v2, "RegiGvnVzw"

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/Mno;->getSalesCode()Ljava/lang/String;

    move-result-object v1

    const-string v4, "LRA"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 144
    invoke-virtual {p3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    const-string v4, "Turn off SMS_OVER_IP based on VOLTE_ENABLED"

    invoke-static {v2, v1, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 145
    const v1, 0x100a0001

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ",OFF:SMS_OVER_IP"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 147
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v4

    invoke-static {v1, v0, v4}, Lcom/sec/ims/settings/NvConfiguration;->setSmsIpNetworkIndi(Landroid/content/Context;ZI)V

    .line 150
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 151
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v4

    .line 150
    const-string v5, "mmtel-video"

    invoke-static {v1, v5, v3, v4}, Lcom/sec/internal/ims/config/DmConfigHelper;->readSwitch(Landroid/content/Context;Ljava/lang/String;ZI)Z

    move-result v1

    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmLastLvcEnabled:Z

    .line 153
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 154
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v4

    .line 153
    const-string/jumbo v5, "presence"

    invoke-static {v1, v5, v3, v4}, Lcom/sec/internal/ims/config/DmConfigHelper;->readSwitch(Landroid/content/Context;Ljava/lang/String;ZI)Z

    move-result v1

    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmLastEabEnabled:Z

    .line 156
    invoke-direct {p0, p5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->readVCEConfigValue(Landroid/content/Context;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmLastVceEnabled:Z

    .line 158
    invoke-direct {p0, p5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->readDmTimsTimer(Landroid/content/Context;)I

    move-result v1

    iput v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmTimsTimer:I

    .line 160
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "RegistrationGovernorVzw: mDmLastVceEnabled["

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmLastVceEnabled:Z

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, "]"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 161
    invoke-virtual {p3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    iget-boolean v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmLastVceEnabled:Z

    invoke-virtual {v1, v2}, Lcom/sec/ims/settings/ImsProfile;->setVceConfigEnabled(Z)V

    .line 163
    :try_start_0
    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmLastVolteEnabled:Z

    if-eqz v1, :cond_1

    .line 164
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_PROVISIONING:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->set(Landroid/content/Context;I)V

    goto :goto_0

    .line 167
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_PROVISIONING:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v2, v0}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->set(Landroid/content/Context;I)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 172
    :goto_0
    goto :goto_1

    .line 170
    :catch_0
    move-exception v1

    .line 171
    .local v1, "e":Ljava/lang/IllegalArgumentException;
    invoke-virtual {v1}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    .line 175
    .end local v1    # "e":Ljava/lang/IllegalArgumentException;
    :goto_1
    invoke-interface {p2}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getGroupIdLevel1()Ljava/lang/String;

    move-result-object v1

    .line 176
    .local v1, "gid1":Ljava/lang/String;
    const-string v2, "BAE1000000000000"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 178
    :try_start_1
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 179
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    .line 178
    invoke-static {p5, v0, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->setVoiceCallType(Landroid/content/Context;II)V

    .line 180
    const v0, 0x100a0002

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ",FKR VLT ON"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1

    .line 183
    goto :goto_2

    .line 181
    :catch_1
    move-exception v0

    .line 182
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    .line 186
    .end local v0    # "e":Ljava/lang/IllegalArgumentException;
    :cond_2
    :goto_2
    sget-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;->PCO_DEFAULT:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mPcoType:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

    .line 188
    const/high16 v0, 0x100a0000

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ","

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 189
    iget-boolean v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmLastVolteEnabled:Z

    const-string v5, "1"

    const-string v6, "0"

    if-eqz v4, :cond_3

    move-object v4, v5

    goto :goto_3

    :cond_3
    move-object v4, v6

    :goto_3
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmLastLvcEnabled:Z

    if-eqz v4, :cond_4

    move-object v4, v5

    goto :goto_4

    :cond_4
    move-object v4, v6

    :goto_4
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 190
    iget-boolean v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmLastEabEnabled:Z

    if-eqz v4, :cond_5

    move-object v4, v5

    goto :goto_5

    :cond_5
    move-object v4, v6

    :goto_5
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmLastVceEnabled:Z

    if-eqz v3, :cond_6

    goto :goto_6

    :cond_6
    move-object v5, v6

    :goto_6
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 188
    invoke-static {v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 191
    return-void

    :array_0
    .array-data 4
        0x0
        0x1e
        0x1e
        0x3c
        0x78
        0x1e0
        0x384
    .end array-data
.end method

.method private applySSACPolicy(Ljava/util/Set;)Ljava/util/Set;
    .locals 3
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

    .line 1264
    .local p1, "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    if-nez p1, :cond_0

    .line 1265
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    return-object v0

    .line 1268
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    .line 1269
    .local v0, "phoneId":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getInstance(I)Lcom/sec/internal/ims/imsservice/SlotBasedConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->isSsacEnabled()Z

    move-result v1

    if-nez v1, :cond_2

    .line 1270
    invoke-static {v0}, Lcom/sec/internal/ims/config/ImsUtil;->isCdmalessEnabled(I)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v1, v0}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getCsfbSupported(I)Z

    move-result v1

    if-nez v1, :cond_1

    .line 1275
    const-string v1, "RegiGvnVzw"

    const-string v2, "applySSACPolicy: CSFB is not available. Discard PLMN."

    invoke-static {v1, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1276
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    return-object v1

    .line 1277
    :cond_1
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->isSVLTEDevice()Z

    move-result v1

    if-nez v1, :cond_2

    .line 1278
    const-string v1, "by SSAC"

    const-string v2, "mmtel-video"

    invoke-virtual {p0, p1, v2, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object p1

    .line 1279
    const-string v2, "mmtel"

    invoke-virtual {p0, p1, v2, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object p1

    .line 1280
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v2, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->NO_MMTEL_SSAC_BARRING:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 1283
    :cond_2
    return-object p1
.end method

.method private isCallTypeVideo(I)Z
    .locals 1
    .param p1, "callType"    # I

    .line 532
    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x4

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method private isSVLTEDevice()Z
    .locals 3

    .line 1300
    const/4 v0, 0x0

    .line 1301
    .local v0, "isSVLTEDevice":Z
    const-string/jumbo v1, "ro.ril.svlte1x"

    invoke-static {v1}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1302
    .local v1, "property":Ljava/lang/String;
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    .line 1303
    invoke-static {v1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0

    .line 1306
    :cond_0
    return v0
.end method

.method private isVoiceOverWifiEnabled()Z
    .locals 6

    .line 785
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    .line 786
    .local v0, "phoneId":I
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/VowifiConfig;->isEnabled(Landroid/content/Context;I)Z

    move-result v1

    .line 787
    .local v1, "isVowifiEnabled":Z
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v2}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->isNetworkRoaming()Z

    move-result v2

    .line 788
    .local v2, "isRoaming":Z
    if-eqz v2, :cond_1

    if-eqz v1, :cond_1

    .line 789
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mContext:Landroid/content/Context;

    const/4 v4, 0x0

    invoke-static {v3, v4, v0}, Lcom/sec/internal/ims/config/VowifiConfig;->getRoamPrefMode(Landroid/content/Context;II)I

    move-result v3

    const/4 v5, 0x1

    if-ne v3, v5, :cond_0

    move v4, v5

    :cond_0
    move v1, v4

    .line 792
    :cond_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "VoWiFi pref: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, ", isRoaming: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "RegiGvnVzw"

    invoke-static {v4, v0, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 793
    return v1
.end method

.method private isVoiceOverWifiPreferred()Z
    .locals 4

    .line 797
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->isVoiceOverWifiEnabled()Z

    move-result v0

    .line 798
    .local v0, "isVowifiPreferred":Z
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->isCdmaAvailableForVoice(I)Z

    move-result v1

    .line 799
    .local v1, "isCdmaAvailable":Z
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isVoiceOverWifiPreferred: isVowifiPreferred ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, "] isCdmaAvailableForVoice : ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "RegiGvnVzw"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 801
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v2}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->isNetworkRoaming()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 802
    return v0

    .line 804
    :cond_0
    if-eqz v0, :cond_1

    if-nez v1, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    return v2
.end method

.method private needReRegiOnCallStatusChanged(ILcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;I)Z
    .locals 9
    .param p1, "phoneId"    # I
    .param p2, "event"    # Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;
    .param p3, "callType"    # I

    .line 545
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v0

    const/16 v1, 0x12

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_8

    .line 546
    sget-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;->EVENT_CALL_ESTABLISHED:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;

    const-string v4, "needReRegiOnCallStatusChanged, re-regi case"

    const-string v5, "RegiGvnVzw"

    if-ne p2, v0, :cond_2

    .line 547
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v0

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 548
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v0

    const-string v1, "mmtel"

    invoke-virtual {v0, v1}, Lcom/sec/ims/ImsRegistration;->hasService(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_a

    .line 551
    invoke-direct {p0, p3}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->isCallTypeVideo(I)Z

    move-result v0

    if-nez v0, :cond_1

    .line 552
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->getVoiceTechType(I)I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 559
    :cond_0
    const-string v0, "needReRegiOnCallStatusChanged, VOWIFI or VoLTE disabled case, no re-regi"

    invoke-static {v5, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 561
    return v3

    .line 555
    :cond_1
    :goto_0
    iput-boolean v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mOverrideEpdgCellularPref:Z

    .line 556
    invoke-static {v5, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 557
    return v2

    .line 564
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;->EVENT_CALL_LAST_CALL_END:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;

    if-ne p2, v0, :cond_a

    .line 565
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mOverrideEpdgCellularPref:Z

    if-eqz v0, :cond_a

    .line 566
    iput-boolean v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mOverrideEpdgCellularPref:Z

    .line 569
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    .line 570
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModuleManager()Lcom/sec/internal/ims/imsservice/ServiceModuleManager;

    move-result-object v0

    sget-object v6, Lcom/sec/internal/ims/volte2/VolteServiceModule;->NAME:Ljava/lang/String;

    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/volte2/VolteServiceModule;

    .line 571
    .local v0, "vsm":Lcom/sec/internal/ims/volte2/VolteServiceModule;
    if-eqz v0, :cond_6

    .line 572
    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->getEpdgManager()Lcom/sec/epdg/EpdgManager;

    move-result-object v6

    .line 573
    .local v6, "epdgMgr":Lcom/sec/epdg/EpdgManager;
    if-eqz v6, :cond_4

    .line 574
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "W2L available : "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 575
    invoke-virtual {v6}, Lcom/sec/epdg/EpdgManager;->isPossibleW2LHOAfterCallEnd()Z

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 574
    invoke-static {v5, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 576
    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v7

    if-ne v7, v1, :cond_5

    .line 577
    invoke-virtual {v6}, Lcom/sec/epdg/EpdgManager;->isPossibleW2LHOAfterCallEnd()Z

    move-result v1

    if-nez v1, :cond_5

    .line 578
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->isVoiceOverWifiPreferred()Z

    move-result v1

    if-nez v1, :cond_3

    .line 579
    const-string/jumbo v1, "re-regi case"

    invoke-static {v5, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 580
    return v2

    .line 582
    :cond_3
    const-string v1, "VoWiFi pref. re-regi not required"

    invoke-static {v5, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 583
    return v3

    .line 587
    :cond_4
    const-string v1, "Can not find epdgManager"

    invoke-static {v5, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 589
    .end local v6    # "epdgMgr":Lcom/sec/epdg/EpdgManager;
    :cond_5
    goto :goto_1

    .line 590
    :cond_6
    const-string v1, "VolteServiceModule is null"

    invoke-static {v5, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 593
    :goto_1
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v1}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getNetworkType()I

    move-result v1

    const/16 v6, 0xd

    if-ne v1, v6, :cond_7

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    .line 594
    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getVopsIndication(I)Lcom/sec/internal/ims/util/VoPsIndication;

    move-result-object v1

    sget-object v6, Lcom/sec/internal/ims/util/VoPsIndication;->NOT_SUPPORTED:Lcom/sec/internal/ims/util/VoPsIndication;

    if-eq v1, v6, :cond_7

    .line 595
    const-string v1, "needReRegiOnCallStatusChanged, LTE HO case no need for re-regi"

    invoke-static {v5, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 597
    return v3

    .line 599
    :cond_7
    invoke-static {v5, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 600
    return v2

    .line 608
    .end local v0    # "vsm":Lcom/sec/internal/ims/volte2/VolteServiceModule;
    :cond_8
    sget-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;->EVENT_CALL_ESTABLISHED:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;

    if-ne p2, v0, :cond_9

    .line 609
    iput-boolean v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mOverrideEpdgCellularPref:Z

    goto :goto_2

    .line 610
    :cond_9
    sget-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;->EVENT_CALL_LAST_CALL_END:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;

    if-ne p2, v0, :cond_a

    .line 611
    iput-boolean v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mOverrideEpdgCellularPref:Z

    .line 614
    :cond_a
    :goto_2
    return v3
.end method

.method private readDmTimsTimer(Landroid/content/Context;)I
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .line 205
    nop

    .line 206
    const/16 v0, 0x78

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 205
    const-string v1, "omadm/./3GPP_IMS/VZW_TIMS_TIMER"

    invoke-static {p1, v1, v0}, Lcom/sec/internal/ims/config/DmConfigHelper;->readInt(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method private readVCEConfigValue(Landroid/content/Context;)Z
    .locals 3
    .param p1, "context"    # Landroid/content/Context;

    .line 194
    invoke-static {}, Lcom/sec/internal/ims/util/os/ImsCscFeature;->getInstance()Lcom/sec/internal/ims/util/os/ImsCscFeature;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    const-string v2, "CscFeature_IMS_ConfigMdmnType"

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/os/ImsCscFeature;->getString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 195
    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    .line 196
    const-string v1, "MEP"

    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v1

    .line 195
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 197
    const-string v0, "VCE_CONFIG"

    const-string v1, "0"

    invoke-static {p1, v0, v1}, Lcom/sec/ims/settings/NvConfiguration;->get(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0

    .line 199
    :cond_0
    const-string v0, "RegiGvnVzw"

    const-string v1, "MEP feature disable return false"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 200
    const/4 v0, 0x0

    return v0
.end method

.method private setRadioPower(Z)V
    .locals 2
    .param p1, "turnOn"    # Z

    .line 1295
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "setRadioPower ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvnVzw"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1296
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->setRadioPower(Z)V

    .line 1297
    return-void
.end method


# virtual methods
.method public allowRoaming()Z
    .locals 3

    .line 813
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 814
    const-string v0, "RegiGvnVzw"

    const-string v2, "allowRoaming: Emergency profile. Return true."

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 815
    return v1

    .line 818
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->isAllowedOnRoaming()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->isTablet()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method protected applyCsfbSupported(Ljava/util/Set;)Ljava/util/Set;
    .locals 2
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

    .line 1287
    .local p1, "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    const-string v0, "mmtel"

    invoke-interface {p1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1288
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getCsfbSupported(I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1289
    const/4 v0, 0x0

    return-object v0

    .line 1291
    :cond_0
    return-object p1
.end method

.method protected applyVoPsPolicy(Ljava/util/Set;)Ljava/util/Set;
    .locals 2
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

    .line 457
    .local p1, "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    if-nez p1, :cond_0

    .line 458
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    return-object v0

    .line 461
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v0

    iget-object v0, v0, Lcom/sec/internal/ims/net/NetworkEvent;->voiceOverPs:Lcom/sec/internal/ims/util/VoPsIndication;

    sget-object v1, Lcom/sec/internal/ims/util/VoPsIndication;->NOT_SUPPORTED:Lcom/sec/internal/ims/util/VoPsIndication;

    if-ne v0, v1, :cond_2

    .line 463
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    invoke-static {v0}, Lcom/sec/internal/ims/config/ImsUtil;->isCdmalessEnabled(I)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    .line 464
    invoke-interface {v0}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->isNetworkRoaming()Z

    move-result v0

    if-nez v0, :cond_1

    .line 465
    const-string v0, "RegiGvnVzw"

    const-string v1, "CDMALess and VoPS not Supported. Disable VZW LTE PLMN."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 466
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    return-object v0

    .line 468
    :cond_1
    const-string v0, "VoPS Off"

    const-string v1, "mmtel-video"

    invoke-virtual {p0, p1, v1, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object p1

    .line 470
    const-string v1, "mmtel"

    invoke-virtual {p0, p1, v1, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object p1

    .line 472
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->NO_MMTEL_VOPS_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 475
    :cond_2
    return-object p1
.end method

.method public checkProfileUpdateFromDM(Z)V
    .locals 4
    .param p1, "force"    # Z

    .line 779
    const-string v0, "RegiGvnVzw"

    const-string v1, "checkProfileUpdateFromDM()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 781
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/settings/DmProfileLoader;->getProfile(Landroid/content/Context;Lcom/sec/ims/settings/ImsProfile;I)Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setProfile(Lcom/sec/ims/settings/ImsProfile;)V

    .line 782
    return-void
.end method

.method public filterService(Ljava/util/Set;I)Ljava/util/Set;
    .locals 20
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

    .line 823
    .local p1, "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    move-object/from16 v0, p0

    move/from16 v1, p2

    invoke-super/range {p0 .. p2}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->filterService(Ljava/util/Set;I)Ljava/util/Set;

    move-result-object v2

    .line 824
    .local v2, "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 825
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    return-object v3

    .line 828
    :cond_0
    const/4 v3, 0x0

    const-string/jumbo v4, "persist.sys.ims_test_mode"

    invoke-static {v4, v3}, Landroid/os/SemSystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v4

    const-string v5, "RegiGvnVzw"

    const/4 v6, 0x1

    if-ne v4, v6, :cond_1

    .line 829
    const-string v3, "by VZW IMS_TEST_MODE_PROP - remove all service"

    invoke-static {v5, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 830
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    return-object v3

    .line 833
    :cond_1
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v4

    .line 836
    .local v4, "phoneId":I
    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v7

    if-eqz v7, :cond_2

    .line 837
    const-string/jumbo v7, "ro.product.first_api_level"

    invoke-static {v7, v3}, Landroid/os/SemSystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v7

    const/16 v8, 0x1d

    if-ge v7, v8, :cond_2

    .line 838
    const-string/jumbo v7, "smsip"

    const-string v8, "by unsupported E911 over SMS"

    invoke-virtual {v0, v2, v7, v8}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v2

    .line 846
    :cond_2
    invoke-static {v4}, Lcom/sec/internal/ims/config/ImsUtil;->isCdmalessEnabled(I)Z

    move-result v7

    const/16 v8, 0x12

    const-string v9, "mmtel"

    if-nez v7, :cond_3

    if-eq v1, v8, :cond_3

    .line 847
    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->getVoiceTechType(I)I

    move-result v7

    if-eqz v7, :cond_3

    .line 848
    const-string v7, "by voice type cs"

    invoke-virtual {v0, v2, v9, v7}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v2

    .line 850
    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v10, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->NO_MMTEL_USER_SETTINGS_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v10}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v10

    invoke-virtual {v7, v10}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 854
    :cond_3
    invoke-interface {v2, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    const-string v10, "mmtel-video"

    if-nez v7, :cond_4

    .line 855
    const-string v7, "by no mmtel"

    invoke-virtual {v0, v2, v10, v7}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v2

    .line 859
    :cond_4
    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v7, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->isVoWiFiSupported(I)Z

    move-result v7

    const/16 v11, 0xd

    if-eqz v7, :cond_7

    if-ne v1, v8, :cond_7

    .line 861
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->isVoiceOverWifiPreferred()Z

    move-result v7

    .line 862
    .local v7, "isVowifiPreferred":Z
    iget-boolean v12, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mOverrideEpdgCellularPref:Z

    if-nez v12, :cond_7

    .line 863
    iget-object v12, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mContext:Landroid/content/Context;

    invoke-static {v12, v4}, Lcom/sec/internal/ims/config/VowifiConfig;->isEnabled(Landroid/content/Context;I)Z

    move-result v12

    if-nez v12, :cond_5

    .line 864
    const-string v12, "by VoWiFi settings"

    invoke-virtual {v0, v2, v9, v12}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v2

    .line 866
    iget-object v12, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v13, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->NO_MMTEL_USER_SETTINGS_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v13}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v13

    invoke-virtual {v12, v13}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 874
    :cond_5
    iget-object v12, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v12}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getVoiceNetworkType()I

    move-result v12

    if-ne v12, v11, :cond_6

    iget-object v12, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    .line 875
    invoke-interface {v12, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v12

    iget-object v12, v12, Lcom/sec/internal/ims/net/NetworkEvent;->voiceOverPs:Lcom/sec/internal/ims/util/VoPsIndication;

    sget-object v13, Lcom/sec/internal/ims/util/VoPsIndication;->SUPPORTED:Lcom/sec/internal/ims/util/VoPsIndication;

    if-eq v12, v13, :cond_7

    :cond_6
    if-nez v7, :cond_7

    .line 877
    const-string v12, "by VowifiPreferred"

    invoke-virtual {v0, v2, v9, v12}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v2

    .line 879
    iget-object v12, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v13, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->NO_MMTEL_USER_SETTINGS_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v13}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v13

    invoke-virtual {v12, v13}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 884
    .end local v7    # "isVowifiPreferred":Z
    :cond_7
    if-ne v1, v11, :cond_8

    .line 886
    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v7}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getVolteAllowedWithDsac()Z

    move-result v7

    if-nez v7, :cond_8

    .line 887
    const-string v7, "by DSAC feature"

    invoke-virtual {v0, v2, v9, v7}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v2

    .line 889
    invoke-virtual {v0, v2, v10, v7}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v2

    .line 891
    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v12, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->NO_MMTEL_DSAC:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v12}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v12

    invoke-virtual {v7, v12}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 896
    :cond_8
    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mContext:Landroid/content/Context;

    .line 897
    const-string v12, "keep_msisdn_validation"

    invoke-static {v7, v4, v12, v6}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getBoolean(Landroid/content/Context;ILjava/lang/String;Z)Z

    move-result v7

    .line 898
    .local v7, "keepMsisdnValidation":Z
    iget v12, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mCurImpu:I

    if-eq v12, v6, :cond_9

    iget-object v12, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    .line 899
    invoke-static {v4}, Lcom/sec/internal/ims/config/ImsUtil;->getSubId(I)I

    move-result v13

    invoke-interface {v12, v13}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->validateMsisdn(I)Z

    move-result v12

    if-nez v12, :cond_b

    if-eqz v7, :cond_b

    .line 900
    :cond_9
    invoke-static {v4}, Lcom/sec/internal/ims/config/ImsUtil;->isCdmalessEnabled(I)Z

    move-result v12

    if-eqz v12, :cond_a

    .line 902
    const-string v12, "CDMALess IMSI based"

    invoke-virtual {v0, v2, v10, v12}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v2

    goto :goto_0

    .line 905
    :cond_a
    const-string v12, "by limited regi"

    invoke-virtual {v0, v2, v10, v12}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v2

    .line 907
    invoke-virtual {v0, v2, v9, v12}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v2

    .line 909
    iget-object v12, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v13, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->NO_MMTEL_LIMITED_MODE:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v13}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v13

    invoke-virtual {v12, v13}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 913
    :cond_b
    :goto_0
    iget-object v12, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v12, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->isInvite403DisabledService(I)Z

    move-result v12

    if-eqz v12, :cond_c

    .line 914
    const-string v12, "Invite 403"

    invoke-virtual {v0, v2, v10, v12}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v2

    .line 916
    invoke-virtual {v0, v2, v9, v12}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v2

    .line 918
    iget-object v12, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v13, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->NO_MMTEL_INVITE_403:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v13}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v13

    invoke-virtual {v12, v13}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 921
    :cond_c
    if-ne v1, v11, :cond_d

    .line 922
    invoke-direct {v0, v2}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->applySSACPolicy(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v2

    .line 927
    :cond_d
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v11

    sget-object v12, Lcom/sec/internal/ims/volte2/VolteServiceModule;->NAME:Ljava/lang/String;

    .line 928
    invoke-virtual {v11, v12}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v11

    check-cast v11, Lcom/sec/internal/ims/volte2/VolteServiceModule;

    .line 929
    .local v11, "volteservice":Lcom/sec/internal/ims/volte2/VolteServiceModule;
    if-eqz v11, :cond_e

    invoke-virtual {v11, v4}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->getCallCount(I)[I

    move-result-object v12

    aget v12, v12, v6

    if-lez v12, :cond_e

    move v12, v6

    goto :goto_1

    :cond_e
    move v12, v3

    .line 931
    .local v12, "isVTcallExist":Z
    :goto_1
    iget-object v13, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v13}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->isNetworkRoaming()Z

    move-result v13

    .line 933
    .local v13, "isRoaming":Z
    if-eqz v13, :cond_10

    .line 934
    iget-object v14, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mContext:Landroid/content/Context;

    invoke-virtual {v14}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v14

    const-string v15, "data_roaming"

    invoke-static {v14, v15, v3}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v14

    if-ne v14, v6, :cond_f

    move v14, v6

    goto :goto_2

    :cond_f
    move v14, v3

    .local v14, "dataAllowed":Z
    :goto_2
    goto :goto_3

    .line 937
    .end local v14    # "dataAllowed":Z
    :cond_10
    iget-object v14, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mContext:Landroid/content/Context;

    invoke-static {v14}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isMobileDataOn(Landroid/content/Context;)Z

    move-result v14

    .line 939
    .restart local v14    # "dataAllowed":Z
    :goto_3
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "DataAllowed: romaing ["

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, "]: "

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v4, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 941
    if-eq v1, v8, :cond_11

    if-eqz v14, :cond_12

    :cond_11
    iget-boolean v3, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmLastVolteEnabled:Z

    if-eqz v3, :cond_12

    iget-boolean v3, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmLastEabEnabled:Z

    if-nez v3, :cond_18

    .line 943
    :cond_12
    if-eqz v12, :cond_14

    .line 944
    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v3

    if-eqz v3, :cond_13

    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 945
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v3

    invoke-virtual {v3, v10}, Lcom/sec/ims/ImsRegistration;->hasService(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_18

    .line 947
    :cond_13
    const-string v3, "by EAB false but activated VT call is exist."

    invoke-static {v5, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 948
    iput-boolean v6, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mHasPendingReregistration:Z

    goto :goto_6

    .line 950
    :cond_14
    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_18

    .line 952
    iget-boolean v3, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmLastVolteEnabled:Z

    if-eqz v3, :cond_17

    iget-boolean v3, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmLastEabEnabled:Z

    if-nez v3, :cond_15

    goto :goto_4

    .line 955
    :cond_15
    if-nez v14, :cond_16

    .line 956
    const-string v3, "by mobile data off"

    .local v3, "log":Ljava/lang/String;
    goto :goto_5

    .line 958
    .end local v3    # "log":Ljava/lang/String;
    :cond_16
    const-string/jumbo v3, "remove mmtel-video"

    .restart local v3    # "log":Ljava/lang/String;
    goto :goto_5

    .line 953
    .end local v3    # "log":Ljava/lang/String;
    :cond_17
    :goto_4
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "by DM : volte("

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v15, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmLastVolteEnabled:Z

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v15, "), eab("

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v15, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmLastEabEnabled:Z

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v15, ")"

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 960
    .restart local v3    # "log":Ljava/lang/String;
    :goto_5
    invoke-virtual {v0, v2, v10, v3}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v2

    .line 970
    .end local v3    # "log":Ljava/lang/String;
    :cond_18
    :goto_6
    iget-boolean v3, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmLastVolteEnabled:Z

    const-string/jumbo v15, "presence"

    if-nez v3, :cond_19

    .line 971
    const-string v3, "by volteEnabled false - presence"

    invoke-static {v5, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 972
    const-string v3, "by volteEnabled false"

    invoke-virtual {v0, v2, v15, v3}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v2

    .line 976
    :cond_19
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getConfigModule()Lcom/sec/internal/ims/config/ConfigModule;

    move-result-object v3

    .line 977
    .local v3, "cm":Lcom/sec/internal/ims/config/ConfigModule;
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/config/ConfigModule;->isValidAcsVersion(I)Z

    move-result v5

    if-eqz v5, :cond_23

    .line 978
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mContext:Landroid/content/Context;

    iget-object v8, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mContext:Landroid/content/Context;

    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 980
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v6

    invoke-static {v8, v4, v6}, Lcom/sec/internal/ims/config/ImsUtil;->getRcsProfileWithFeature(Landroid/content/Context;ILcom/sec/ims/settings/ImsProfile;)Ljava/lang/String;

    move-result-object v6

    .line 979
    invoke-static {v5, v4, v6}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->getRcsEnabledServiceList(Landroid/content/Context;ILjava/lang/String;)Ljava/util/List;

    move-result-object v5

    .line 981
    .local v5, "enabledRcsServices":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getRcsServiceList()[Ljava/lang/String;

    move-result-object v6

    array-length v8, v6

    move-object/from16 v17, v3

    move-object v3, v2

    const/4 v2, 0x0

    .end local v2    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local v3, "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local v17, "cm":Lcom/sec/internal/ims/config/ConfigModule;
    :goto_7
    if-ge v2, v8, :cond_1b

    move/from16 v18, v7

    .end local v7    # "keepMsisdnValidation":Z
    .local v18, "keepMsisdnValidation":Z
    aget-object v7, v6, v2

    .line 982
    .local v7, "service":Ljava/lang/String;
    invoke-interface {v5, v7}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v19

    if-nez v19, :cond_1a

    .line 983
    move-object/from16 v19, v5

    .end local v5    # "enabledRcsServices":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v19, "enabledRcsServices":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const-string v5, "Disable from ACS"

    invoke-virtual {v0, v3, v7, v5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v3

    goto :goto_8

    .line 982
    .end local v19    # "enabledRcsServices":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v5    # "enabledRcsServices":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_1a
    move-object/from16 v19, v5

    .line 981
    .end local v5    # "enabledRcsServices":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v7    # "service":Ljava/lang/String;
    .restart local v19    # "enabledRcsServices":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :goto_8
    add-int/lit8 v2, v2, 0x1

    move/from16 v7, v18

    move-object/from16 v5, v19

    goto :goto_7

    .line 989
    .end local v18    # "keepMsisdnValidation":Z
    .end local v19    # "enabledRcsServices":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v5    # "enabledRcsServices":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v7, "keepMsisdnValidation":Z
    :cond_1b
    move-object/from16 v19, v5

    move/from16 v18, v7

    .end local v5    # "enabledRcsServices":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v7    # "keepMsisdnValidation":Z
    .restart local v18    # "keepMsisdnValidation":Z
    .restart local v19    # "enabledRcsServices":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mContext:Landroid/content/Context;

    const/4 v5, -0x1

    invoke-static {v2, v5, v4}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->getRcsUserSetting(Landroid/content/Context;II)I

    move-result v2

    const/4 v5, 0x1

    if-ne v2, v5, :cond_1c

    goto :goto_9

    :cond_1c
    const/4 v5, 0x0

    :goto_9
    move v2, v5

    .line 991
    .local v2, "isRcsEnabledByUser":Z
    if-eqz v2, :cond_1e

    if-eqz v13, :cond_1d

    const/16 v5, 0x12

    if-eq v1, v5, :cond_1d

    goto :goto_a

    .line 1001
    :cond_1d
    move/from16 v16, v2

    move-object v2, v3

    goto :goto_d

    .line 993
    :cond_1e
    :goto_a
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getRcsServiceList()[Ljava/lang/String;

    move-result-object v5

    array-length v6, v5

    move-object v7, v3

    const/4 v3, 0x0

    .end local v3    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local v7, "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :goto_b
    if-ge v3, v6, :cond_20

    aget-object v8, v5, v3

    .line 994
    .local v8, "service":Ljava/lang/String;
    invoke-virtual {v15, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    if-nez v16, :cond_1f

    .line 995
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v16, v2

    .end local v2    # "isRcsEnabledByUser":Z
    .local v16, "isRcsEnabledByUser":Z
    const-string v2, "Roaming:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v7, v8, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v1

    move-object v7, v1

    .end local v7    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local v1, "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    goto :goto_c

    .line 994
    .end local v1    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v16    # "isRcsEnabledByUser":Z
    .restart local v2    # "isRcsEnabledByUser":Z
    .restart local v7    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_1f
    move/from16 v16, v2

    .line 993
    .end local v2    # "isRcsEnabledByUser":Z
    .end local v8    # "service":Ljava/lang/String;
    .restart local v16    # "isRcsEnabledByUser":Z
    :goto_c
    add-int/lit8 v3, v3, 0x1

    move/from16 v1, p2

    move/from16 v2, v16

    goto :goto_b

    .end local v16    # "isRcsEnabledByUser":Z
    .restart local v2    # "isRcsEnabledByUser":Z
    :cond_20
    move/from16 v16, v2

    .end local v2    # "isRcsEnabledByUser":Z
    .restart local v16    # "isRcsEnabledByUser":Z
    move-object v2, v7

    .line 1001
    .end local v7    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local v2, "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :goto_d
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mContext:Landroid/content/Context;

    invoke-static {v1, v4}, Lcom/sec/internal/ims/rcs/util/RcsUtils$DualRcs;->isRegAllowed(Landroid/content/Context;I)Z

    move-result v1

    if-nez v1, :cond_24

    .line 1002
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getRcsServiceList()[Ljava/lang/String;

    move-result-object v1

    array-length v3, v1

    move-object v5, v2

    const/4 v2, 0x0

    .end local v2    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local v5, "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :goto_e
    if-ge v2, v3, :cond_22

    aget-object v6, v1, v2

    .line 1003
    .local v6, "service":Ljava/lang/String;
    invoke-virtual {v15, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_21

    .line 1004
    const-string v7, "No DualRcs"

    invoke-virtual {v0, v5, v6, v7}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v5

    .line 1002
    .end local v6    # "service":Ljava/lang/String;
    :cond_21
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    :cond_22
    move-object v2, v5

    goto :goto_f

    .line 977
    .end local v5    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v16    # "isRcsEnabledByUser":Z
    .end local v17    # "cm":Lcom/sec/internal/ims/config/ConfigModule;
    .end local v18    # "keepMsisdnValidation":Z
    .end local v19    # "enabledRcsServices":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v2    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local v3, "cm":Lcom/sec/internal/ims/config/ConfigModule;
    .local v7, "keepMsisdnValidation":Z
    :cond_23
    move-object/from16 v17, v3

    move/from16 v18, v7

    .line 1011
    .end local v3    # "cm":Lcom/sec/internal/ims/config/ConfigModule;
    .end local v7    # "keepMsisdnValidation":Z
    .restart local v17    # "cm":Lcom/sec/internal/ims/config/ConfigModule;
    .restart local v18    # "keepMsisdnValidation":Z
    :cond_24
    :goto_f
    if-eqz v13, :cond_25

    .line 1012
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->applyCsfbSupported(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v2

    .line 1016
    :cond_25
    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getInstance(I)Lcom/sec/internal/ims/imsservice/SlotBasedConfig;

    move-result-object v1

    .line 1017
    .local v1, "slotInfo":Lcom/sec/internal/ims/imsservice/SlotBasedConfig;
    if-eqz v1, :cond_26

    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/settings/ImsProfile;->getTtyType()I

    move-result v3

    const/4 v5, 0x2

    if-eq v3, v5, :cond_26

    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1018
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/settings/ImsProfile;->getTtyType()I

    move-result v3

    const/4 v5, 0x4

    if-eq v3, v5, :cond_26

    .line 1019
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getTTYMode()Z

    move-result v3

    if-eqz v3, :cond_26

    .line 1020
    const-string v3, "TTY ON"

    invoke-virtual {v0, v2, v10, v3}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v2

    .line 1022
    invoke-virtual {v0, v2, v9, v3}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v2

    .line 1024
    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v5, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->NO_MMTEL_CS_TTY:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v5

    invoke-virtual {v3, v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 1026
    :cond_26
    return-object v2
.end method

.method public finishOmadmProvisioningUpdate()V
    .locals 1

    .line 1050
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mHasPendingOmadmUpdate:Z

    .line 1051
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->setRadioPower(Z)V

    .line 1052
    return-void
.end method

.method protected getWaitTime()I
    .locals 6

    .line 769
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mFailureCounter:I

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegRetryTime:[I

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 770
    .local v0, "currentRetryTimer":I
    const/4 v1, 0x0

    .line 771
    .local v1, "random":I
    const/4 v2, 0x3

    if-ne v0, v2, :cond_0

    .line 772
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide/high16 v4, 0x402e000000000000L    # 15.0

    mul-double/2addr v2, v4

    double-to-int v1, v2

    .line 774
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegRetryTime:[I

    aget v2, v2, v0

    add-int/2addr v2, v1

    return v2
.end method

.method public isReadyToRegister(I)Z
    .locals 9
    .param p1, "rat"    # I

    .line 211
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    .line 213
    .local v0, "phoneId":I
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 214
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    sget-object v3, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v1, v3, :cond_0

    .line 215
    return v2

    .line 218
    :cond_0
    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mHasPendingOmadmUpdate:Z

    const-string v3, "RegiGvnVzw"

    const/4 v4, 0x0

    if-eqz v1, :cond_1

    .line 219
    const-string v1, "mHasPendingOmadmUpdate is enabled"

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 220
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v2, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->ONGOING_OTA:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 221
    return v4

    .line 224
    :cond_1
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    sget-object v5, Lcom/sec/internal/ims/volte2/VolteServiceModule;->NAME:Ljava/lang/String;

    .line 225
    invoke-virtual {v1, v5}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/volte2/VolteServiceModule;

    .line 226
    .local v1, "service":Lcom/sec/internal/ims/volte2/VolteServiceModule;
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->isSVLTEDevice()Z

    move-result v5

    const/4 v6, 0x2

    if-eqz v5, :cond_2

    .line 227
    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->getSessionCount(I)I

    move-result v5

    if-lez v5, :cond_5

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->hasEmergencyCall(I)Z

    move-result v5

    if-nez v5, :cond_5

    .line 228
    return v4

    .line 230
    :cond_2
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v5, v0}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getTelephonyCallStatus(I)I

    move-result v5

    if-eqz v5, :cond_5

    .line 231
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v5

    const/16 v7, 0xd

    if-ne v5, v7, :cond_3

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    .line 232
    invoke-interface {v5, v0}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v5

    iget v5, v5, Lcom/sec/internal/ims/net/NetworkEvent;->network:I

    invoke-static {v5}, Lcom/sec/ims/extensions/TelephonyManagerExt;->getNetworkClass(I)I

    move-result v5

    sget v7, Lcom/sec/ims/extensions/TelephonyManagerExt;->NETWORK_CLASS_3_G:I

    if-ne v5, v7, :cond_3

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    .line 234
    invoke-interface {v5}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->isNetworkRoaming()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 237
    const-string v5, "Keep going IMS deregistration"

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 239
    :cond_3
    invoke-static {v0}, Lcom/sec/internal/ims/config/ImsUtil;->isCdmalessEnabled(I)Z

    move-result v5

    if-eqz v5, :cond_4

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    new-array v7, v6, [Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    sget-object v8, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    aput-object v8, v7, v4

    sget-object v8, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    aput-object v8, v7, v2

    .line 240
    invoke-virtual {v5, v7}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isOneOf([Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;)Z

    move-result v5

    if-nez v5, :cond_4

    .line 248
    const-string v5, "Call status is not idle but CDMA-less should allow this."

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 250
    :cond_4
    const-string v2, "TelephonyCallStatus is not idle"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 251
    return v4

    .line 256
    :cond_5
    :goto_0
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v5

    sget-object v7, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v5, v7, :cond_6

    .line 257
    const-string v2, "Task State is REGISTERING"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 258
    return v4

    .line 259
    :cond_6
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iget-boolean v5, v5, Lcom/sec/internal/ims/imsservice/RegisterTask;->mIsUpdateRegistering:Z

    if-eqz v5, :cond_7

    .line 260
    const-string v2, "Task State is UpdateRegistering"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 261
    return v4

    .line 264
    :cond_7
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    new-array v6, v6, [Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    sget-object v7, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->IDLE:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    aput-object v7, v6, v4

    sget-object v7, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONFIGURED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    aput-object v7, v6, v2

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isOneOf([Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;)Z

    move-result v5

    const/16 v6, 0x12

    if-eqz v5, :cond_8

    if-ne p1, v6, :cond_8

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    .line 265
    invoke-interface {v5, v0}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->isVoWiFiSupported(I)Z

    move-result v5

    if-nez v5, :cond_8

    .line 266
    const-string v2, "VoWiFi feature is not enabled"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 267
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v3, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->USER_SETTINGS_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 268
    return v4

    .line 271
    :cond_8
    if-ne p1, v6, :cond_9

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    .line 272
    invoke-virtual {v5, v0}, Lcom/sec/internal/ims/imsservice/PdnController;->isEpdgConnected(I)Z

    move-result v5

    if-nez v5, :cond_9

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 273
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v6

    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v5, v6, v7}, Lcom/sec/internal/ims/imsservice/PdnController;->isConnected(ILcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;)Z

    move-result v5

    if-eqz v5, :cond_9

    .line 274
    const-string v2, "EPDG is not actually connected"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 275
    return v4

    .line 278
    :cond_9
    return v2
.end method

.method public isThrottled()Z
    .locals 2

    .line 296
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDiscardCurrentNetwork:Z

    if-eqz v0, :cond_0

    .line 297
    const-string v0, "RegiGvnVzw"

    const-string v1, "Under discard current network. Do not try IMS registration."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 298
    const/4 v0, 0x1

    return v0

    .line 301
    :cond_0
    invoke-super {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->isThrottled()Z

    move-result v0

    return v0
.end method

.method public onCallStatus(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;Lcom/sec/ims/util/SipError;I)V
    .locals 8
    .param p1, "event"    # Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;
    .param p2, "error"    # Lcom/sec/ims/util/SipError;
    .param p3, "callType"    # I

    .line 619
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onCallStatus: event="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " error="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvnVzw"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 623
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getUserAgent()Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v0

    .line 624
    .local v0, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-eqz v0, :cond_0

    .line 625
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->isRegistering()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 626
    const-string v2, "onCallStatus: defer call status event to registration done"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 627
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mCallSnapshot:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$callSnapshot;

    invoke-virtual {v1, p1, p2, p3}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$callSnapshot;->setCallSnapshot(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;Lcom/sec/ims/util/SipError;I)V

    .line 628
    return-void

    .line 632
    :cond_0
    sget-object v2, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;->EVENT_CALL_LAST_CALL_END:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;

    if-ne p1, v2, :cond_3

    .line 633
    iget-boolean v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mHasPendingDeregistration:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    .line 634
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/16 v4, 0x2f

    invoke-virtual {v2, v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 635
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/4 v5, 0x1

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iget-boolean v6, v6, Lcom/sec/internal/ims/imsservice/RegisterTask;->mKeepPdn:Z

    const-string v7, "onCallStatus: process pending deregistration."

    invoke-interface {v2, v4, v5, v6, v7}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    .line 637
    iput-boolean v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mHasPendingDeregistration:Z

    .line 639
    :cond_1
    iget-boolean v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mHasPendingReregistration:Z

    if-eqz v2, :cond_2

    .line 640
    const-string v2, "onCallStatus: process pending updateRegistration."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 641
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v1, v2, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->addPendingUpdateRegistration(Lcom/sec/internal/ims/imsservice/RegisterTask;I)V

    .line 642
    iput-boolean v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mHasPendingReregistration:Z

    .line 644
    :cond_2
    iput-boolean v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mHasVoLteCall:Z

    goto :goto_0

    .line 646
    :cond_3
    invoke-super {p0, p1, p2, p3}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->onCallStatus(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;Lcom/sec/ims/util/SipError;I)V

    .line 648
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->isVoWiFiSupported(I)Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-direct {p0, v1, p1, p3}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->needReRegiOnCallStatusChanged(ILcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;I)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 649
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendReRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 651
    :cond_4
    return-void
.end method

.method public onConfigUpdated()V
    .locals 13

    .line 1120
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1121
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    .line 1120
    const/4 v2, 0x1

    const-string v3, "mmtel"

    invoke-static {v0, v3, v2, v1}, Lcom/sec/internal/ims/config/DmConfigHelper;->readSwitch(Landroid/content/Context;Ljava/lang/String;ZI)Z

    move-result v0

    .line 1122
    .local v0, "dmVolteEnabled":Z
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1123
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    .line 1122
    const-string v4, "mmtel-video"

    invoke-static {v1, v4, v2, v3}, Lcom/sec/internal/ims/config/DmConfigHelper;->readSwitch(Landroid/content/Context;Ljava/lang/String;ZI)Z

    move-result v1

    .line 1124
    .local v1, "dmLvcEnabled":Z
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1125
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v4

    .line 1124
    const-string/jumbo v5, "presence"

    invoke-static {v3, v5, v2, v4}, Lcom/sec/internal/ims/config/DmConfigHelper;->readSwitch(Landroid/content/Context;Ljava/lang/String;ZI)Z

    move-result v3

    .line 1126
    .local v3, "dmEabEnabled":Z
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mContext:Landroid/content/Context;

    invoke-direct {p0, v4}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->readVCEConfigValue(Landroid/content/Context;)Z

    move-result v4

    .line 1127
    .local v4, "dmVceEnabled":Z
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mContext:Landroid/content/Context;

    invoke-direct {p0, v5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->readDmTimsTimer(Landroid/content/Context;)I

    move-result v5

    .line 1129
    .local v5, "dmTimsTimer":I
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "onConfigUpdated: VOLTE_ENABLED ["

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v7, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmLastVolteEnabled:Z

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v7, "] -> ["

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v8, "]"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v9, "RegiGvnVzw"

    invoke-static {v9, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1131
    iget-boolean v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmLastVolteEnabled:Z

    if-eq v0, v6, :cond_5

    .line 1132
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmLastVolteEnabled:Z

    .line 1133
    iget-boolean v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmLastVolteEnabled:Z

    const/4 v10, 0x0

    if-eqz v6, :cond_0

    .line 1134
    sget-object v6, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_PROVISIONING:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    iget-object v11, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mContext:Landroid/content/Context;

    invoke-virtual {v6, v11, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->set(Landroid/content/Context;I)V

    goto :goto_0

    .line 1137
    :cond_0
    sget-object v6, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_PROVISIONING:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    iget-object v11, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mContext:Landroid/content/Context;

    invoke-virtual {v6, v11, v10}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->set(Landroid/content/Context;I)V

    .line 1139
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v6}, Lcom/sec/internal/ims/util/Mno;->getSalesCode()Ljava/lang/String;

    move-result-object v6

    const-string v11, "LRA"

    invoke-virtual {v6, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 1140
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mContext:Landroid/content/Context;

    iget-object v11, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v11}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v11

    invoke-static {v6, v10, v11}, Lcom/sec/ims/settings/NvConfiguration;->setSmsIpNetworkIndi(Landroid/content/Context;ZI)V

    .line 1141
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v6}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getEventLog()Lcom/sec/internal/ims/util/SimpleEventLog;

    move-result-object v6

    iget-object v11, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v11}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v11

    const-string v12, "Turn off SMS_OVER_IP based on VOLTE_ENABLED"

    invoke-virtual {v6, v11, v12}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 1143
    const v6, 0x100a0010

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v12, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v12}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, ",OFF:SMS_OVER_IP"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v6, v11}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 1146
    :cond_1
    :goto_0
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v11, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v11}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v11

    invoke-interface {v6, v10, v11}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->setInvite403DisableService(ZI)V

    .line 1147
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v6}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getCallState()I

    move-result v6

    if-nez v6, :cond_4

    .line 1148
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v6

    const/16 v11, 0xd

    if-eq v6, v11, :cond_3

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1149
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v6

    const/16 v11, 0xe

    if-ne v6, v11, :cond_2

    goto :goto_1

    .line 1154
    :cond_2
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/16 v6, 0x1d

    invoke-virtual {v2, v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 1155
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const-string/jumbo v11, "profile updated"

    invoke-interface {v2, v6, v10, v10, v11}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    goto :goto_2

    .line 1150
    :cond_3
    :goto_1
    const-string v6, "onConfigUpdated, need network detach/reattach"

    invoke-static {v9, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1151
    iput-boolean v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mHasPendingOmadmUpdate:Z

    .line 1152
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v2, v6}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendOmadmProvisioningUpdateStarted(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    goto :goto_2

    .line 1158
    :cond_4
    iput-boolean v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmVolteNodeUpdated:Z

    .line 1162
    :cond_5
    :goto_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onConfigUpdated: VCE_CONFIG ["

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmLastVceEnabled:Z

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v9, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1164
    iget-boolean v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmLastVceEnabled:Z

    if-eq v4, v2, :cond_6

    .line 1165
    iput-boolean v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmLastVceEnabled:Z

    .line 1166
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    iget-boolean v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmLastVceEnabled:Z

    invoke-virtual {v2, v6}, Lcom/sec/ims/settings/ImsProfile;->setVceConfigEnabled(Z)V

    .line 1167
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-boolean v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmLastVceEnabled:Z

    iget-object v10, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v10}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v10

    invoke-interface {v2, v6, v10}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->updateVceConfig(ZI)V

    .line 1170
    :cond_6
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onConfigUpdated: VZW_TIMS_TIMER ["

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmTimsTimer:I

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v9, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1172
    iget v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmTimsTimer:I

    if-eq v2, v5, :cond_7

    .line 1173
    iput v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmTimsTimer:I

    .line 1181
    :cond_7
    iget-boolean v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmVolteNodeUpdated:Z

    if-nez v2, :cond_8

    iget-boolean v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mHasPendingOmadmUpdate:Z

    if-nez v2, :cond_8

    iget-boolean v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmLastLvcEnabled:Z

    if-ne v1, v2, :cond_8

    iget-boolean v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmLastEabEnabled:Z

    if-eq v3, v2, :cond_9

    .line 1183
    :cond_8
    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmLastLvcEnabled:Z

    .line 1184
    iput-boolean v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmLastEabEnabled:Z

    .line 1185
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v2

    .line 1186
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModuleManager()Lcom/sec/internal/ims/imsservice/ServiceModuleManager;

    move-result-object v2

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v6

    invoke-virtual {v2, v6}, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->notifyOmadmVolteConfigDone(I)V

    .line 1188
    :cond_9
    return-void
.end method

.method public onDeregistrationDone(Z)V
    .locals 3
    .param p1, "requested"    # Z

    .line 1216
    invoke-super {p0, p1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->onDeregistrationDone(Z)V

    .line 1222
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v0

    const/16 v1, 0xb

    if-ne v0, v1, :cond_1

    .line 1223
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getDeregiReason()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 1224
    const-string v0, "ImsPdnRequst"

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->startTimsTimer(Ljava/lang/String;)V

    goto :goto_0

    .line 1225
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getDeregiReason()I

    move-result v0

    const/16 v1, 0x4c

    if-ne v0, v1, :cond_1

    .line 1226
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    const-string v1, "RegiGvnVzw"

    const-string v2, "Local deregi done by SSAC. Discard current network!"

    invoke-static {v1, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1228
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDiscardCurrentNetwork:Z

    .line 1231
    :cond_1
    :goto_0
    return-void
.end method

.method public onPackageDataCleared(Landroid/net/Uri;)V
    .locals 5
    .param p1, "data"    # Landroid/net/Uri;

    .line 1348
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v0}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getEventLog()Lcom/sec/internal/ims/util/SimpleEventLog;

    move-result-object v0

    const-string v1, "onReceive: ACTION_PACKAGE_DATA_CLEARED is received"

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 1349
    invoke-virtual {p1}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object v0

    .line 1350
    .local v0, "dataClearedPackageName":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Intent received is packageName: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", mSamsungMsgPackage: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mSamsungMsgPackage:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "RegiGvnVzw"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1352
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v1, v2, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1353
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v1, v2, :cond_1

    :cond_0
    if-eqz v0, :cond_1

    .line 1354
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mSamsungMsgPackage:Ljava/lang/String;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mSamsungMsgPackage:Ljava/lang/String;

    .line 1355
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mSamsungMsgPackage:Ljava/lang/String;

    .line 1356
    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1357
    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    new-instance v2, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$1;

    invoke-direct {v2, p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$1;-><init>(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;)V

    const-wide/16 v3, 0x3e8

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1365
    :cond_1
    return-void
.end method

.method public onPdnRequestFailed(Ljava/lang/String;)V
    .locals 5
    .param p1, "reason"    # Ljava/lang/String;

    .line 1089
    invoke-super {p0, p1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->onPdnRequestFailed(Ljava/lang/String;)V

    .line 1090
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onPdnRequestFailed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", counter: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mPdnRejectCounter:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvnVzw"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1092
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v0

    const/16 v2, 0xb

    if-ne v0, v2, :cond_4

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1093
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v0

    const/16 v2, 0xd

    if-ne v0, v2, :cond_4

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1094
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    invoke-static {v0}, Lcom/sec/internal/ims/config/ImsUtil;->isCdmalessEnabled(I)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    .line 1095
    invoke-interface {v0}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->isNetworkRoaming()Z

    move-result v0

    if-nez v0, :cond_4

    .line 1096
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->isTablet()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 1101
    :cond_0
    const/4 v0, 0x0

    .line 1102
    .local v0, "notify":Z
    const-string v2, "PDN_THROTTLED"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    .line 1103
    const/4 v0, 0x1

    goto :goto_0

    .line 1105
    :cond_1
    iget v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mPdnRejectCounter:I

    add-int/2addr v2, v3

    iput v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mPdnRejectCounter:I

    .line 1106
    iget v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mPdnRejectCounter:I

    const/4 v4, 0x2

    if-lt v2, v4, :cond_2

    .line 1107
    const/4 v0, 0x1

    .line 1111
    :cond_2
    :goto_0
    if-eqz v0, :cond_3

    .line 1112
    const-string v2, "notifyImsNotAvailable"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1113
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v1, v2, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->notifyImsNotAvailable(Lcom/sec/internal/ims/imsservice/RegisterTask;Z)V

    .line 1114
    const/4 v1, 0x0

    iput v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mPdnRejectCounter:I

    .line 1116
    :cond_3
    return-void

    .line 1097
    .end local v0    # "notify":Z
    :cond_4
    :goto_1
    const-string v0, "Do not notify"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1098
    return-void
.end method

.method public onPublishError(Lcom/sec/ims/util/SipError;)V
    .locals 5
    .param p1, "error"    # Lcom/sec/ims/util/SipError;

    .line 480
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->USER_NOT_REGISTERED:Lcom/sec/ims/util/SipError;

    invoke-virtual {p1, v0}, Lcom/sec/ims/util/SipError;->equalsWithStrict(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->USER_NOT_REGISTERED2:Lcom/sec/ims/util/SipError;

    .line 481
    invoke-virtual {p1, v0}, Lcom/sec/ims/util/SipError;->equalsWithStrict(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 484
    :cond_0
    invoke-static {p1}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isImsOutageError(Lcom/sec/ims/util/SipError;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 485
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/16 v1, 0x2d

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 486
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/4 v2, 0x1

    const/4 v3, 0x0

    const-string v4, "Publish Error. DeRegister.."

    invoke-interface {v0, v1, v2, v3, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    goto :goto_1

    .line 482
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const-string v1, "Publish Error. ReRegister.."

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setReason(Ljava/lang/String;)V

    .line 483
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendReRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 488
    :cond_2
    :goto_1
    return-void
.end method

.method public onRegistrationDone()V
    .locals 3

    .line 283
    invoke-super {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->onRegistrationDone()V

    .line 284
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mKeepPdn:Z

    .line 285
    const-string v0, "Registered"

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->stopTimsEstablishTimer(Ljava/lang/String;)V

    .line 288
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mCallSnapshot:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$callSnapshot;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$callSnapshot;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 289
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mCallSnapshot:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$callSnapshot;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$callSnapshot;->access$000(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$callSnapshot;)Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mCallSnapshot:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$callSnapshot;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$callSnapshot;->access$100(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$callSnapshot;)Lcom/sec/ims/util/SipError;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mCallSnapshot:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$callSnapshot;

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$callSnapshot;->access$200(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$callSnapshot;)I

    move-result v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->onCallStatus(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;Lcom/sec/ims/util/SipError;I)V

    .line 290
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mCallSnapshot:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$callSnapshot;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$callSnapshot;->clear()V

    .line 292
    :cond_0
    return-void
.end method

.method public onRegistrationError(Lcom/sec/ims/util/SipError;IZ)V
    .locals 7
    .param p1, "error"    # Lcom/sec/ims/util/SipError;
    .param p2, "retryAfter"    # I
    .param p3, "unsolicit"    # Z

    .line 306
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onRegistrationError: state "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " error "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " retryAfter "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvnVzw"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 308
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v0}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getEventLog()Lcom/sec/internal/ims/util/SimpleEventLog;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onRegistrationError :"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", fail count : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mFailureCounter:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 312
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mCallSnapshot:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$callSnapshot;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$callSnapshot;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 313
    const-string v0, "handle call snapshot"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 314
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mCallSnapshot:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$callSnapshot;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$callSnapshot;->access$000(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$callSnapshot;)Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;

    move-result-object v0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mCallSnapshot:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$callSnapshot;

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$callSnapshot;->access$100(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$callSnapshot;)Lcom/sec/ims/util/SipError;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mCallSnapshot:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$callSnapshot;

    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$callSnapshot;->access$200(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$callSnapshot;)I

    move-result v3

    invoke-virtual {p0, v0, v2, v3}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->onCallStatus(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;Lcom/sec/ims/util/SipError;I)V

    .line 315
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mCallSnapshot:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$callSnapshot;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$callSnapshot;->clear()V

    .line 318
    :cond_0
    if-gez p2, :cond_1

    .line 319
    const/4 p2, 0x0

    .line 322
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->OK:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x0

    const-wide/16 v3, 0x3e8

    if-nez v0, :cond_19

    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->NOTIFY_TERMINATED_DEACTIVATED:Lcom/sec/ims/util/SipError;

    .line 323
    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_19

    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->NOTIFY_TERMINATED_REJECTED:Lcom/sec/ims/util/SipError;

    .line 324
    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto/16 :goto_2

    .line 335
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->STACK_CRASHED:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v5, 0x1

    if-eqz v0, :cond_3

    .line 336
    const-string v0, "onRegistrationError: stack crashed."

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 337
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iput-boolean v5, v0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mKeepPdn:Z

    .line 338
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 339
    return-void

    .line 340
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    invoke-static {v0}, Lcom/sec/internal/ims/config/ImsUtil;->isCdmalessEnabled(I)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 341
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->getPcoType()Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

    move-result-object v0

    sget-object v6, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;->PCO_SELF_ACTIVATION:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

    if-ne v0, v6, :cond_4

    .line 352
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v0}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getEventLog()Lcom/sec/internal/ims/util/SimpleEventLog;

    move-result-object v0

    const-string v1, "RegiGvnVzw: Discard current network immediately when PCO=5"

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 354
    iput-boolean v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDiscardCurrentNetwork:Z

    goto/16 :goto_4

    .line 356
    :cond_4
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mFailureCounter:I

    add-int/2addr v0, v5

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mFailureCounter:I

    .line 357
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mCurPcscfIpIdx:I

    add-int/2addr v0, v5

    iget v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mNumOfPcscfIp:I

    rem-int/2addr v0, v6

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mCurPcscfIpIdx:I

    .line 359
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v0

    const/4 v6, 0x2

    if-eqz v0, :cond_6

    .line 360
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->SIP_TIMEOUT:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 362
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mFailureCounter:I

    if-ge v0, v6, :cond_5

    .line 363
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 366
    :cond_5
    return-void

    .line 369
    :cond_6
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->USE_PROXY:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 370
    const-string v0, "onRegistrationError: start from 1st P-CSCF."

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 371
    iput v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mCurPcscfIpIdx:I

    .line 372
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    int-to-long v5, p2

    mul-long/2addr v5, v3

    add-long/2addr v0, v5

    iput-wide v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegiAt:J

    .line 373
    int-to-long v0, p2

    mul-long/2addr v0, v3

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->startRetryTimer(J)V

    goto/16 :goto_4

    .line 374
    :cond_7
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->BAD_REQUEST:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14

    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->PAYMENT_REQUIRED:Lcom/sec/ims/util/SipError;

    .line 375
    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    goto/16 :goto_1

    .line 394
    :cond_8
    invoke-static {p1}, Lcom/sec/internal/ims/util/SipErrorBase;->isImsForbiddenError(Lcom/sec/ims/util/SipError;)Z

    move-result v0

    if-nez v0, :cond_f

    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->NOT_FOUND:Lcom/sec/ims/util/SipError;

    .line 395
    invoke-virtual {v0}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v0

    invoke-virtual {p1}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v2

    if-ne v0, v2, :cond_9

    goto :goto_0

    .line 425
    :cond_9
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mFailureCounter:I

    if-le v0, v6, :cond_b

    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mCurPcscfIpIdx:I

    if-nez v0, :cond_b

    .line 426
    const-string v0, "onRegistrationError: all PCSCF failed to Regi"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 427
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-interface {v0, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getCsfbSupported(I)Z

    move-result v0

    if-nez v0, :cond_b

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 428
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    invoke-static {v0}, Lcom/sec/internal/ims/config/ImsUtil;->isCdmalessEnabled(I)Z

    move-result v0

    if-nez v0, :cond_a

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    .line 429
    invoke-interface {v0}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->isNetworkRoaming()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 430
    :cond_a
    const-string v0, "onRegistrationError: Discard current N/W. CSFB is unavailable"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 431
    iput-boolean v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDiscardCurrentNetwork:Z

    .line 436
    :cond_b
    if-eqz p3, :cond_c

    .line 437
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mFailureCounter:I

    add-int/2addr v0, v5

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mFailureCounter:I

    .line 441
    :cond_c
    if-nez p2, :cond_d

    .line 442
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->getWaitTime()I

    move-result p2

    .line 444
    :cond_d
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    int-to-long v5, p2

    mul-long/2addr v5, v3

    add-long/2addr v0, v5

    iput-wide v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegiAt:J

    .line 446
    if-lez p2, :cond_e

    .line 447
    int-to-long v0, p2

    mul-long/2addr v0, v3

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->startRetryTimer(J)V

    goto/16 :goto_4

    .line 449
    :cond_e
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    goto/16 :goto_4

    .line 398
    :cond_f
    :goto_0
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mCurPcscfIpIdx:I

    if-nez v0, :cond_10

    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mCurImpu:I

    if-ne v0, v5, :cond_10

    .line 399
    iput-boolean v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mIsPermanentStopped:Z

    .line 400
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v2

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v2, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopPdnConnectivity(ILcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 401
    const-string v0, "onRegistrationError: Failed for all PCSCFs with IMSI_BASED"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 402
    return-void

    .line 406
    :cond_10
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mCurPcscfIpIdx:I

    if-nez v0, :cond_11

    .line 407
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v0}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getEventLog()Lcom/sec/internal/ims/util/SimpleEventLog;

    move-result-object v0

    const-string/jumbo v1, "try regi with IMSI for next Registration"

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 408
    iput v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mCurImpu:I

    .line 412
    :cond_11
    if-nez p2, :cond_12

    .line 413
    const/16 p2, 0x1e

    .line 416
    :cond_12
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    int-to-long v5, p2

    mul-long/2addr v5, v3

    add-long/2addr v0, v5

    iput-wide v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegiAt:J

    .line 418
    if-lez p2, :cond_13

    .line 419
    int-to-long v0, p2

    mul-long/2addr v0, v3

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->startRetryTimer(J)V

    goto :goto_4

    .line 421
    :cond_13
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    goto :goto_4

    .line 376
    :cond_14
    :goto_1
    if-eqz p3, :cond_15

    .line 378
    iput-boolean v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mIsPermanentStopped:Z

    goto :goto_4

    .line 379
    :cond_15
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mFailureCounter:I

    if-le v0, v5, :cond_16

    .line 381
    iput-boolean v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mIsPermanentStopped:Z

    goto :goto_4

    .line 383
    :cond_16
    if-nez p2, :cond_17

    .line 384
    const/16 p2, 0x1e

    .line 386
    :cond_17
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    int-to-long v5, p2

    mul-long/2addr v5, v3

    add-long/2addr v0, v5

    iput-wide v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegiAt:J

    .line 388
    if-lez p2, :cond_18

    .line 389
    int-to-long v0, p2

    mul-long/2addr v0, v3

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->startRetryTimer(J)V

    goto :goto_4

    .line 391
    :cond_18
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    goto :goto_4

    .line 325
    :cond_19
    :goto_2
    iput v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mFailureCounter:I

    .line 326
    iput v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mCurPcscfIpIdx:I

    .line 327
    if-eqz p3, :cond_1a

    .line 328
    const/16 p2, 0x3c

    goto :goto_3

    .line 331
    :cond_1a
    const/4 p2, 0x1

    .line 333
    :goto_3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    int-to-long v5, p2

    mul-long/2addr v5, v3

    add-long/2addr v0, v5

    iput-wide v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegiAt:J

    .line 334
    int-to-long v0, p2

    mul-long/2addr v0, v3

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->startRetryTimer(J)V

    .line 453
    :goto_4
    return-void
.end method

.method public onSipError(Ljava/lang/String;Lcom/sec/ims/util/SipError;)Lcom/sec/ims/util/SipError;
    .locals 10
    .param p1, "service"    # Ljava/lang/String;
    .param p2, "error"    # Lcom/sec/ims/util/SipError;

    .line 655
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

    const-string v1, "RegiGvnVzw"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 656
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    invoke-static {v0}, Lcom/sec/internal/ims/config/ImsUtil;->isCdmalessEnabled(I)Z

    move-result v0

    .line 657
    .local v0, "isCDMALessEnabled":Z
    const-string v1, "mmtel"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    const/16 v3, 0x2b

    const/4 v4, 0x1

    if-eqz v1, :cond_d

    .line 658
    sget-object v1, Lcom/sec/internal/ims/util/SipErrorVzw;->FORBIDDEN_ORIG_USER_NOT_REGISTERED:Lcom/sec/ims/util/SipError;

    invoke-virtual {v1, p2}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c

    sget-object v1, Lcom/sec/internal/ims/util/SipErrorVzw;->FORBIDDEN_ORIG_USER_NOT_REGISTERED2:Lcom/sec/ims/util/SipError;

    .line 659
    invoke-virtual {v1, p2}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_2

    .line 663
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/util/SipErrorVzw;->FORBIDDEN_USER_NOT_AUTHORIZED_FOR_SERVICE:Lcom/sec/ims/util/SipError;

    invoke-virtual {v1, p2}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    if-nez v0, :cond_1

    .line 667
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getEventLog()Lcom/sec/internal/ims/util/SimpleEventLog;

    move-result-object v1

    const-string v2, "Volte service will be disable for 403 Forbidden"

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 668
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-interface {v1, v4, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->setInvite403DisableService(ZI)V

    .line 669
    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.samsung.sdm.START_DM_SYNC_SESSION"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 670
    .local v1, "intent":Landroid/content/Intent;
    const-string v2, "com.samsung.sdm"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 671
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mContext:Landroid/content/Context;

    invoke-virtual {v2, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 672
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v2, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendReRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 673
    .end local v1    # "intent":Landroid/content/Intent;
    goto/16 :goto_3

    :cond_1
    invoke-static {p2}, Lcom/sec/internal/ims/util/SipErrorBase;->isImsOutageError(Lcom/sec/ims/util/SipError;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 676
    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mHasVoLteCall:Z

    if-nez v1, :cond_3

    .line 677
    const/4 v1, 0x3

    .line 678
    .local v1, "delay":I
    if-eqz v0, :cond_2

    .line 681
    const/4 v1, 0x0

    .line 685
    :cond_2
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iput-boolean v4, v2, Lcom/sec/internal/ims/imsservice/RegisterTask;->mKeepPdn:Z

    .line 686
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 687
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/4 v6, 0x1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iget-boolean v7, v2, Lcom/sec/internal/ims/imsservice/RegisterTask;->mKeepPdn:Z

    mul-int/lit16 v8, v1, 0x3e8

    const-string v9, "503 Service Unavailable: IMS Outage for voice service"

    invoke-interface/range {v4 .. v9}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZILjava/lang/String;)V

    .line 690
    new-instance v2, Lcom/sec/ims/util/SipError;

    const/16 v3, 0x9c6

    .line 692
    invoke-virtual {p2}, Lcom/sec/ims/util/SipError;->getReason()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    move-object p2, v2

    .line 693
    .end local v1    # "delay":I
    goto/16 :goto_3

    .line 697
    :cond_3
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iput-boolean v4, v1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mKeepPdn:Z

    .line 698
    iput-boolean v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mHasPendingDeregistration:Z

    .line 699
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v1

    invoke-virtual {v1, v4}, Lcom/sec/ims/ImsRegistration;->setProhibited(Z)V

    .line 702
    sget-object p2, Lcom/sec/internal/ims/util/SipErrorBase;->FORBIDDEN:Lcom/sec/ims/util/SipError;

    goto/16 :goto_3

    .line 706
    :cond_4
    invoke-static {p2}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isTimerVzwExpiredError(Lcom/sec/ims/util/SipError;)Z

    move-result v1

    if-nez v1, :cond_b

    const/16 v1, 0x6a6

    .line 707
    invoke-virtual {p2}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v5

    if-eq v1, v5, :cond_b

    const/16 v1, 0x9cb

    .line 708
    invoke-virtual {p2}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v5

    if-ne v1, v5, :cond_5

    goto :goto_1

    .line 713
    :cond_5
    sget-object v1, Lcom/sec/internal/ims/util/SipErrorBase;->SIP_INVITE_TIMEOUT:Lcom/sec/ims/util/SipError;

    invoke-virtual {v1, p2}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    sget-object v1, Lcom/sec/internal/ims/util/SipErrorBase;->SIP_TIMEOUT:Lcom/sec/ims/util/SipError;

    .line 714
    invoke-virtual {v1, p2}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    goto :goto_0

    .line 726
    :cond_6
    if-eqz v0, :cond_7

    sget-object v1, Lcom/sec/internal/ims/util/SipErrorBase;->PRECONDITION_FAILURE:Lcom/sec/ims/util/SipError;

    invoke-virtual {v1, p2}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 728
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 729
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/4 v6, 0x1

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iget-boolean v7, v1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mKeepPdn:Z

    const/16 v8, 0x1770

    const-string v9, "VoLTE call setup failure"

    invoke-interface/range {v4 .. v9}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZILjava/lang/String;)V

    goto/16 :goto_3

    .line 732
    :cond_7
    invoke-super {p0, p1, p2}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->onSipError(Ljava/lang/String;Lcom/sec/ims/util/SipError;)Lcom/sec/ims/util/SipError;

    move-result-object v1

    return-object v1

    .line 717
    :cond_8
    :goto_0
    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mHasVoLteCall:Z

    if-eqz v1, :cond_a

    if-nez v0, :cond_9

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    .line 718
    invoke-interface {v1}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->isNetworkRoaming()Z

    move-result v1

    if-eqz v1, :cond_a

    sget-object v1, Lcom/sec/internal/ims/util/SipErrorBase;->SIP_INVITE_TIMEOUT:Lcom/sec/ims/util/SipError;

    invoke-virtual {v1, p2}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 719
    :cond_9
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iput-boolean v4, v1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mKeepPdn:Z

    .line 720
    iput-boolean v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mHasPendingDeregistration:Z

    goto/16 :goto_3

    .line 724
    :cond_a
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->removeCurrentPcscfAndInitialRegister(Z)V

    goto :goto_3

    .line 711
    :cond_b
    :goto_1
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/16 v2, 0x31

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 712
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const-string/jumbo v3, "vzw timer expired"

    invoke-interface {v1, v2, v4, v4, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    goto :goto_3

    .line 661
    :cond_c
    :goto_2
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 662
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/4 v6, 0x1

    const/4 v7, 0x1

    const/4 v8, 0x0

    const-string v9, "403 Forbidden"

    invoke-interface/range {v4 .. v9}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZILjava/lang/String;)V

    goto :goto_3

    .line 734
    :cond_d
    const-string/jumbo v1, "smsip"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    .line 735
    invoke-static {p2}, Lcom/sec/internal/ims/util/SipErrorBase;->isImsOutageError(Lcom/sec/ims/util/SipError;)Z

    move-result v1

    if-eqz v1, :cond_e

    .line 738
    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mHasVoLteCall:Z

    if-nez v1, :cond_11

    .line 739
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 740
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const-string v3, "503 Service Unavailable: IMS Outage for SMS service request"

    invoke-interface {v1, v2, v4, v4, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    goto :goto_3

    .line 744
    :cond_e
    invoke-super {p0, p1, p2}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->onSipError(Ljava/lang/String;Lcom/sec/ims/util/SipError;)Lcom/sec/ims/util/SipError;

    move-result-object v1

    return-object v1

    .line 748
    :cond_f
    invoke-static {p2}, Lcom/sec/internal/ims/util/SipErrorBase;->isImsOutageError(Lcom/sec/ims/util/SipError;)Z

    move-result v1

    if-eqz v1, :cond_12

    .line 751
    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mHasVoLteCall:Z

    if-nez v1, :cond_10

    .line 752
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 753
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const-string v5, "503 Service Unavailable: IMS Outage for Non-voice request"

    invoke-interface {v1, v3, v4, v2, v5}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    goto :goto_3

    .line 756
    :cond_10
    iput-boolean v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mHasPendingDeregistration:Z

    .line 757
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v1

    invoke-virtual {v1, v4}, Lcom/sec/ims/ImsRegistration;->setProhibited(Z)V

    .line 764
    :cond_11
    :goto_3
    return-object p2

    .line 760
    :cond_12
    invoke-super {p0, p1, p2}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->onSipError(Ljava/lang/String;Lcom/sec/ims/util/SipError;)Lcom/sec/ims/util/SipError;

    move-result-object v1

    return-object v1
.end method

.method public onSubscribeError(ILcom/sec/ims/util/SipError;)V
    .locals 5
    .param p1, "event"    # I
    .param p2, "error"    # Lcom/sec/ims/util/SipError;

    .line 492
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "onSubscribeError: state "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", error "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", event "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvnVzw"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 494
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->USER_NOT_REGISTERED:Lcom/sec/ims/util/SipError;

    invoke-virtual {p2, v0}, Lcom/sec/ims/util/SipError;->equalsWithStrict(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->USER_NOT_REGISTERED2:Lcom/sec/ims/util/SipError;

    .line 495
    invoke-virtual {p2, v0}, Lcom/sec/ims/util/SipError;->equalsWithStrict(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 498
    :cond_0
    invoke-static {p2}, Lcom/sec/internal/ims/util/SipErrorBase;->isImsOutageError(Lcom/sec/ims/util/SipError;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 499
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mHasVoLteCall:Z

    const/4 v1, 0x1

    if-nez v0, :cond_1

    .line 500
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/16 v2, 0x2c

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 501
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/4 v3, 0x0

    const-string v4, "Subscribe Error. DeRegister.."

    invoke-interface {v0, v2, v1, v3, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    goto :goto_1

    .line 503
    :cond_1
    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mHasPendingDeregistration:Z

    .line 504
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/sec/ims/ImsRegistration;->setProhibited(Z)V

    goto :goto_1

    .line 496
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const-string v1, "Subscribe Error. ReRegister.."

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setReason(Ljava/lang/String;)V

    .line 497
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendReRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 507
    :cond_3
    :goto_1
    return-void
.end method

.method public onTelephonyCallStatusChanged(I)V
    .locals 4
    .param p1, "callState"    # I

    .line 1200
    invoke-super {p0, p1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->onTelephonyCallStatusChanged(I)V

    .line 1201
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmVolteNodeUpdated:Z

    if-eqz v0, :cond_2

    if-nez p1, :cond_2

    .line 1203
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmVolteNodeUpdated:Z

    .line 1204
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v1

    const/16 v2, 0xd

    if-eq v1, v2, :cond_1

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1205
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v1

    const/16 v2, 0xe

    if-ne v1, v2, :cond_0

    goto :goto_0

    .line 1208
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/4 v2, 0x7

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 1209
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const-string v3, "call state changed"

    invoke-interface {v1, v2, v0, v0, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    goto :goto_1

    .line 1206
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendOmadmProvisioningUpdateStarted(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 1212
    :cond_2
    :goto_1
    return-void
.end method

.method public onTimsTimerExpired()V
    .locals 2

    .line 511
    invoke-super {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->onTimsTimerExpired()V

    .line 512
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v0}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->isNetworkRoaming()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getCsfbSupported(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 520
    const-string v0, "RegiGvnVzw"

    const-string v1, "Continue IMS regi retry..."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 523
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->resetRetry()V

    .line 524
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->stopRetryTimer()V

    .line 527
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDiscardCurrentNetwork:Z

    .line 529
    :goto_0
    return-void
.end method

.method public onUpdatedPcoInfo(Ljava/lang/String;I)V
    .locals 3
    .param p1, "pdn"    # Ljava/lang/String;
    .param p2, "pco"    # I

    .line 1311
    const-string v0, "ims"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1312
    invoke-static {p2}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;->fromType(I)Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

    move-result-object v0

    .line 1313
    .local v0, "pcoType":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onUpdatedPcoInfo: PCO Type: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "RegiGvnVzw"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1314
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->setPcoType(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;)V

    .line 1316
    sget-object v1, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;->PCO_SELF_ACTIVATION:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

    if-ne v0, v1, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-static {v1}, Lcom/sec/internal/ims/config/ImsUtil;->isCdmalessEnabled(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1322
    const/4 v1, 0x1

    iput v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mCurImpu:I

    .line 1323
    const-string/jumbo v1, "set PREFERED_IMPU as IMSI_BASED"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1326
    .end local v0    # "pcoType":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;
    :cond_0
    return-void
.end method

.method public releaseThrottle(I)V
    .locals 2
    .param p1, "releaseCase"    # I

    .line 1069
    const/4 v0, 0x0

    const/4 v1, 0x4

    if-eq p1, v1, :cond_3

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    goto :goto_0

    .line 1073
    :cond_0
    const/4 v1, 0x5

    if-ne p1, v1, :cond_1

    .line 1074
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->resetRetry()V

    .line 1075
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->stopRetryTimer()V

    goto :goto_1

    .line 1076
    :cond_1
    const/16 v1, 0x9

    if-eq p1, v1, :cond_2

    const/4 v1, 0x6

    if-ne p1, v1, :cond_4

    .line 1077
    :cond_2
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDiscardCurrentNetwork:Z

    goto :goto_1

    .line 1070
    :cond_3
    :goto_0
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mIsPermanentStopped:Z

    .line 1071
    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mCurImpu:I

    .line 1072
    sget-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;->PCO_DEFAULT:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mPcoType:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

    .line 1080
    :cond_4
    :goto_1
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mIsPermanentStopped:Z

    if-nez v0, :cond_5

    .line 1081
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "releaseThrottle: case by "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvnVzw"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1083
    :cond_5
    return-void
.end method

.method public resetPcoType()V
    .locals 1

    .line 1330
    sget-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;->PCO_DEFAULT:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mPcoType:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

    .line 1331
    return-void
.end method

.method public resetRetry()V
    .locals 3

    .line 1056
    const-string v0, "RegiGvnVzw"

    const-string/jumbo v1, "resetRetry()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1058
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mFailureCounter:I

    .line 1059
    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mCurPcscfIpIdx:I

    .line 1060
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegiAt:J

    .line 1062
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mPcoType:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

    sget-object v2, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;->PCO_SELF_ACTIVATION:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

    if-eq v1, v2, :cond_0

    .line 1063
    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mCurImpu:I

    .line 1065
    :cond_0
    return-void
.end method

.method public startOmadmProvisioningUpdate()V
    .locals 4

    .line 1042
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mHasPendingOmadmUpdate:Z

    .line 1043
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->setRadioPower(Z)V

    .line 1044
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/16 v3, 0x27

    invoke-interface {v1, v3, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    const-wide/16 v2, 0x2710

    invoke-interface {v0, v1, v2, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 1046
    return-void
.end method

.method public startTimsTimer(Ljava/lang/String;)V
    .locals 5
    .param p1, "reason"    # Ljava/lang/String;

    .line 1241
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v0}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->isNetworkRoaming()Z

    move-result v0

    const-string v1, "RegiGvnVzw"

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    invoke-static {v0}, Lcom/sec/internal/ims/config/ImsUtil;->isCdmalessEnabled(I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1242
    const-string v0, "ignore Tims timer for hVoLTE device in VZW NW"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1243
    return-void

    .line 1245
    :cond_0
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmTimsTimer:I

    const/16 v2, 0x270f

    if-ne v0, v2, :cond_1

    .line 1247
    const-string v0, "ignore Tims timer for labtest"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1248
    return-void

    .line 1250
    :cond_1
    if-ltz v0, :cond_2

    const/16 v2, 0xff

    if-le v0, v2, :cond_3

    .line 1251
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "startTimsTimer; Invalid DM value ["

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmTimsTimer:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "] for Tims Timer. Use default value[120]."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1253
    const/16 v0, 0x78

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmTimsTimer:I

    .line 1255
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmTimsTimer:I

    int-to-long v1, v1

    const-wide/16 v3, 0x3e8

    mul-long/2addr v1, v3

    invoke-virtual {p0, v0, v1, v2, p1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->startTimsEstablishTimer(Lcom/sec/internal/ims/imsservice/RegisterTask;JLjava/lang/String;)V

    .line 1256
    return-void
.end method

.method public stopTimsTimer(Ljava/lang/String;)V
    .locals 0
    .param p1, "reason"    # Ljava/lang/String;

    .line 1260
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->stopTimsEstablishTimer(Ljava/lang/String;)V

    .line 1261
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 1335
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RegistrationGovernorVzw [mHasPendingDeregistration="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mHasPendingDeregistration:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mDmLastVolteEnabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmLastVolteEnabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mDmLastLvcEnabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmLastLvcEnabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mDmLastEabEnabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmLastEabEnabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mDmLastVceEnabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmLastVceEnabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mIsInviteForbidden="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mIsInviteForbidden:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mDmVolteNodeUpdated="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mDmVolteNodeUpdated:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mHasPendingOmadmUpdate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mHasPendingOmadmUpdate:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mOverrideEpdgCellularPref="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mOverrideEpdgCellularPref:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mIsVolteAllowedWithDsac="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    .line 1342
    invoke-interface {v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getVolteAllowedWithDsac()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1343
    invoke-super {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1335
    return-object v0
.end method
