.class public abstract Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
.super Ljava/lang/Object;
.source "RegistrationGovernor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;,
        Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;,
        Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;
    }
.end annotation


# static fields
.field public static final EVENT_PRESENCE:I = 0x1

.field public static final EVENT_REGISTRATION:I = 0x0

.field private static final LOG_TAG:Ljava/lang/String; = "RegiGvn"

.field public static final PREFERED_IMPU_TYPE_ANY_FIRST:I = 0x0

.field public static final PREFERED_IMPU_TYPE_IMSI_BASED:I = 0x1

.field public static final RELEASE_AIRPLANEMODE_ON:I = 0x1

.field public static final RELEASE_ALWAYS:I = 0x0

.field public static final RELEASE_AUTOCONFIG_UPDATED:I = 0x7

.field public static final RELEASE_MDEC_UPDATED:I = 0x8

.field public static final RELEASE_NETWORK_CHANGED:I = 0x6

.field public static final RELEASE_PDN_DISCONNECTED:I = 0x5

.field public static final RELEASE_PLMN_CHANGED:I = 0x9

.field public static final RELEASE_SIM_REMOVED:I = 0x4

.field public static final RELEASE_WFC_TURNED_OFF:I = 0x3

.field public static final RELEASE_WIFI_TURNED_OFF:I = 0x2

.field public static final RETRY_AFTER_EPDGDEREGI:I = 0x1

.field public static final RETRY_AFTER_PDNLOST:I = 0x3


# instance fields
.field public mNonVoLTESimByPdnFail:Z

.field protected mPcoType:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

.field protected mPdnRejectCounter:I

.field protected mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

.field protected mSelfActivation:Z

.field protected mSubscribeForbiddenCounter:I

.field protected mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

.field protected mWFCSubscribeForbiddenCounter:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 223
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 107
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->mNonVoLTESimByPdnFail:Z

    .line 111
    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->mSubscribeForbiddenCounter:I

    .line 112
    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->mWFCSubscribeForbiddenCounter:I

    .line 113
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->mSelfActivation:Z

    .line 114
    sget-object v1, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;->PCO_POSTPAY:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->mPcoType:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

    .line 115
    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->mPdnRejectCounter:I

    .line 224
    return-void
.end method

.method public static getInstance(Lcom/sec/internal/ims/util/Mno;Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
    .locals 10
    .param p0, "mno"    # Lcom/sec/internal/ims/util/Mno;
    .param p1, "regMan"    # Lcom/sec/internal/ims/imsservice/IRegistrationManager;
    .param p2, "telephonyManager"    # Lcom/sec/internal/ims/util/os/ITelephonyManager;
    .param p3, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;
    .param p4, "pdnController"    # Lcom/sec/internal/ims/imsservice/PdnController;
    .param p5, "context"    # Landroid/content/Context;

    .line 121
    if-eqz p0, :cond_1e

    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getGcfPref()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_3

    .line 126
    :cond_0
    invoke-virtual {p3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/config/ImsUtil;->isRcsOnly(Lcom/sec/ims/settings/ImsProfile;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 127
    invoke-virtual {p3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    invoke-static {p5, v0}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsServerType(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    .line 128
    .local v0, "rcsAs":Ljava/lang/String;
    const-string v1, "jibe"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 129
    new-instance v1, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;

    move-object v2, v1

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v2 .. v7}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;-><init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V

    return-object v1

    .line 134
    .end local v0    # "rcsAs":Ljava/lang/String;
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getInstance: creating RegistrationGovernor for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvn"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 135
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 136
    new-instance v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;

    move-object v2, v0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v2 .. v7}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;-><init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V

    return-object v0

    .line 138
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne p0, v0, :cond_3

    .line 139
    new-instance v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;

    move-object v2, v0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v2 .. v7}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;-><init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V

    return-object v0

    .line 141
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    if-ne p0, v0, :cond_5

    .line 142
    invoke-static {}, Lcom/sec/internal/ims/util/os/ImsCscFeature;->getInstance()Lcom/sec/internal/ims/util/os/ImsCscFeature;

    move-result-object v0

    invoke-virtual {p3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    const-string v2, "CscFeature_IMS_ConfigMdmnType"

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/os/ImsCscFeature;->getString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Softphone"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 144
    new-instance v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;

    move-object v1, v0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftphone;-><init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V

    return-object v0

    .line 147
    :cond_4
    new-instance v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;

    move-object v1, v0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;-><init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V

    return-object v0

    .line 149
    :cond_5
    sget-object v0, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne p0, v0, :cond_6

    .line 150
    new-instance v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;

    move-object v2, v0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v2 .. v7}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;-><init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V

    return-object v0

    .line 152
    :cond_6
    sget-object v0, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    if-ne p0, v0, :cond_7

    .line 153
    new-instance v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCmcc;

    move-object v2, v0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v2 .. v7}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCmcc;-><init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V

    return-object v0

    .line 155
    :cond_7
    sget-object v0, Lcom/sec/internal/ims/util/Mno;->CU:Lcom/sec/internal/ims/util/Mno;

    if-ne p0, v0, :cond_8

    .line 156
    new-instance v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;

    move-object v2, v0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v2 .. v7}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;-><init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V

    return-object v0

    .line 158
    :cond_8
    sget-object v0, Lcom/sec/internal/ims/util/Mno;->CTC:Lcom/sec/internal/ims/util/Mno;

    if-eq p0, v0, :cond_1d

    sget-object v0, Lcom/sec/internal/ims/util/Mno;->CTCMO:Lcom/sec/internal/ims/util/Mno;

    if-ne p0, v0, :cond_9

    goto/16 :goto_2

    .line 161
    :cond_9
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/Mno;->isHkMo()Z

    move-result v0

    if-nez v0, :cond_1c

    invoke-virtual {p0}, Lcom/sec/internal/ims/util/Mno;->isTw()Z

    move-result v0

    if-eqz v0, :cond_a

    goto/16 :goto_1

    .line 164
    :cond_a
    sget-object v0, Lcom/sec/internal/ims/util/Mno;->SPRINT:Lcom/sec/internal/ims/util/Mno;

    if-ne p0, v0, :cond_c

    .line 165
    nop

    .line 166
    invoke-virtual {p3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    const/4 v2, 0x0

    const-string/jumbo v3, "sprint_ir92_support"

    invoke-static {p5, v0, v3, v2}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getBoolean(Landroid/content/Context;ILjava/lang/String;Z)Z

    move-result v0

    .line 167
    .local v0, "isIr92Supported":Z
    invoke-virtual {p3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isIr92Supported: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 168
    if-eqz v0, :cond_b

    .line 169
    new-instance v1, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;

    move-object v4, v1

    move-object v5, p1

    move-object v6, p2

    move-object v7, p3

    move-object v8, p4

    move-object v9, p5

    invoke-direct/range {v4 .. v9}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;-><init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V

    return-object v1

    .line 172
    :cond_b
    new-instance v1, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;

    move-object v2, v1

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v2 .. v7}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;-><init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V

    return-object v1

    .line 175
    .end local v0    # "isIr92Supported":Z
    :cond_c
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/Mno;->isCanada()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 176
    new-instance v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;

    move-object v2, v0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v2 .. v7}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;-><init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V

    return-object v0

    .line 178
    :cond_d
    sget-object v0, Lcom/sec/internal/ims/util/Mno;->USCC:Lcom/sec/internal/ims/util/Mno;

    if-ne p0, v0, :cond_e

    .line 179
    new-instance v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorUsc;

    move-object v2, v0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v2 .. v7}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorUsc;-><init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V

    return-object v0

    .line 181
    :cond_e
    sget-object v0, Lcom/sec/internal/ims/util/Mno;->DOCOMO:Lcom/sec/internal/ims/util/Mno;

    if-ne p0, v0, :cond_f

    .line 182
    new-instance v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorDcm;

    move-object v2, v0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v2 .. v7}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorDcm;-><init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V

    return-object v0

    .line 184
    :cond_f
    sget-object v0, Lcom/sec/internal/ims/util/Mno;->KDDI:Lcom/sec/internal/ims/util/Mno;

    if-ne p0, v0, :cond_10

    .line 185
    new-instance v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;

    move-object v2, v0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v2 .. v7}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;-><init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V

    return-object v0

    .line 187
    :cond_10
    sget-object v0, Lcom/sec/internal/ims/util/Mno;->SOFTBANK:Lcom/sec/internal/ims/util/Mno;

    if-ne p0, v0, :cond_11

    .line 188
    new-instance v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftBank;

    move-object v2, v0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v2 .. v7}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSoftBank;-><init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V

    return-object v0

    .line 190
    :cond_11
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/Mno;->isMea()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 191
    new-instance v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;

    move-object v2, v0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v2 .. v7}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;-><init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V

    return-object v0

    .line 193
    :cond_12
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/Mno;->isEur()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 194
    new-instance v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;

    move-object v2, v0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v2 .. v7}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;-><init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V

    return-object v0

    .line 196
    :cond_13
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/Mno;->isOce()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 197
    new-instance v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;

    move-object v2, v0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v2 .. v7}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;-><init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V

    return-object v0

    .line 199
    :cond_14
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/Mno;->isSea()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 200
    new-instance v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSea;

    move-object v2, v0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v2 .. v7}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSea;-><init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V

    return-object v0

    .line 202
    :cond_15
    sget-object v0, Lcom/sec/internal/ims/util/Mno;->RJIL:Lcom/sec/internal/ims/util/Mno;

    if-ne p0, v0, :cond_16

    .line 203
    const-string v0, "Creating RegistrationGovernorRJIL!"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 204
    new-instance v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;

    move-object v2, v0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v2 .. v7}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;-><init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V

    return-object v0

    .line 206
    :cond_16
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/Mno;->isLatin()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 207
    new-instance v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorLatin;

    move-object v1, v0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorLatin;-><init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V

    return-object v0

    .line 209
    :cond_17
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/Mno;->isSwa()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 210
    new-instance v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSwa;

    move-object v1, v0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSwa;-><init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V

    return-object v0

    .line 212
    :cond_18
    sget-object v0, Lcom/sec/internal/ims/util/Mno;->MDMN:Lcom/sec/internal/ims/util/Mno;

    if-ne p0, v0, :cond_19

    .line 213
    invoke-virtual {p3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getMdecType()I

    move-result v0

    if-eqz v0, :cond_19

    .line 214
    new-instance v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;

    move-object v1, v0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;-><init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V

    return-object v0

    .line 216
    :cond_19
    sget-object v0, Lcom/sec/internal/ims/util/Mno;->GENERIC_IR92:Lcom/sec/internal/ims/util/Mno;

    if-eq p0, v0, :cond_1b

    sget-object v0, Lcom/sec/internal/ims/util/Mno;->ALTICE:Lcom/sec/internal/ims/util/Mno;

    if-eq p0, v0, :cond_1b

    sget-object v0, Lcom/sec/internal/ims/util/Mno;->GCI:Lcom/sec/internal/ims/util/Mno;

    if-ne p0, v0, :cond_1a

    goto :goto_0

    .line 220
    :cond_1a
    new-instance v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;

    move-object v1, v0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;-><init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V

    return-object v0

    .line 217
    :cond_1b
    :goto_0
    new-instance v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorIR92;

    move-object v1, v0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorIR92;-><init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V

    return-object v0

    .line 162
    :cond_1c
    :goto_1
    new-instance v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;

    move-object v1, v0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;-><init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V

    return-object v0

    .line 159
    :cond_1d
    :goto_2
    new-instance v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;

    move-object v1, v0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;-><init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V

    return-object v0

    .line 122
    :cond_1e
    :goto_3
    new-instance v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;

    move-object v1, v0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;-><init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V

    return-object v0
.end method


# virtual methods
.method public abstract addDelay(I)V
.end method

.method public abstract allowRoaming()Z
.end method

.method public abstract checkAcsPcscfListChange()V
.end method

.method public abstract checkProfileUpdateFromDM(Z)V
.end method

.method public abstract checkValidPcscfIp(Lcom/sec/internal/ims/imsservice/RegisterTask;Ljava/util/List;)Ljava/util/List;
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
.end method

.method public abstract filterService(Ljava/util/Set;I)Ljava/util/Set;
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
.end method

.method public abstract finishOmadmProvisioningUpdate()V
.end method

.method public abstract getCurrentPcscfIp()Ljava/lang/String;
.end method

.method public abstract getFailureCount()I
.end method

.method public abstract getFailureType()I
.end method

.method public abstract getMatchedPdnFailReason([Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end method

.method public abstract getNextImpuType()I
.end method

.method public abstract getNextRetryMillis()J
.end method

.method public abstract getPcoType()Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;
.end method

.method public abstract getPcscfOrdinal()I
.end method

.method public abstract getPdnFailureReasons()[Ljava/lang/String;
.end method

.method public abstract getRegisterTask()Lcom/sec/internal/ims/imsservice/RegisterTask;
.end method

.method public abstract getRetryTimeOnPdnFail()J
.end method

.method public abstract getSubscribeForbiddenCounter()I
.end method

.method public abstract getThrottleState()Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;
.end method

.method public abstract getWFCSubscribeForbiddenCounter()I
.end method

.method public abstract hasPdnFailure()Z
.end method

.method public abstract hasValidPcscfIpList()Z
.end method

.method public abstract increasePcscfIdx()V
.end method

.method public abstract isAcsParamChanged(I)Z
.end method

.method public abstract isDelayedDeregisterTimerRunning()Z
.end method

.method public abstract isDeregisterOnLocationUpdate()Z
.end method

.method public abstract isExistRetryTimer()Z
.end method

.method public abstract isIPSecAllow()Z
.end method

.method public abstract isLocationInfoLoaded(I)Z
.end method

.method public abstract isMatchedPdnFailReason([Ljava/lang/String;Ljava/lang/String;)Z
.end method

.method public abstract isNeedDelayedDeregister()Z
.end method

.method public abstract isNoNextPcscf()Z
.end method

.method public abstract isOmadmConfigAvailable()Z
.end method

.method public abstract isPse911Prohibited()Z
.end method

.method public abstract isReadyToRegister(I)Z
.end method

.method public abstract isSrvccCase()Z
.end method

.method public abstract isThrottled()Z
.end method

.method public abstract makeThrottle()V
.end method

.method public abstract notifyLocationTimeout()V
.end method

.method public abstract notifyReattachToRil()V
.end method

.method public abstract notifyVoLteOnOffToRil(Z)V
.end method

.method public abstract onCallStatus(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;Lcom/sec/ims/util/SipError;I)V
.end method

.method public abstract onConfigUpdated()V
.end method

.method public abstract onContactActivated()V
.end method

.method public abstract onDelayedDeregister()V
.end method

.method public abstract onDeregistrationDone(Z)V
.end method

.method public abstract onLocationCacheExpiry()V
.end method

.method public abstract onLteDataNetworkModeSettingChanged(Z)V
.end method

.method public abstract onPackageDataCleared(Landroid/net/Uri;)V
.end method

.method public abstract onPdnRequestFailed(Ljava/lang/String;)V
.end method

.method public abstract onPublishError(Lcom/sec/ims/util/SipError;)V
.end method

.method public abstract onRegEventContactUriNotification(Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract onRegistrationDone()V
.end method

.method public abstract onRegistrationError(Lcom/sec/ims/util/SipError;IZ)V
.end method

.method public abstract onRoamingDataChanged(Z)V
.end method

.method public abstract onRoamingLteChanged(Z)V
.end method

.method public abstract onServiceStateDataChanged(ZZ)V
.end method

.method public abstract onSipError(Ljava/lang/String;Lcom/sec/ims/util/SipError;)Lcom/sec/ims/util/SipError;
.end method

.method public abstract onSubscribeError(ILcom/sec/ims/util/SipError;)V
.end method

.method public abstract onTelephonyCallStatusChanged(I)V
.end method

.method public abstract onTimsTimerExpired()V
.end method

.method public abstract onUpdatedPcoInfo(Ljava/lang/String;I)V
.end method

.method public abstract onVolteRoamingSettingChanged(Z)V
.end method

.method public abstract onVolteSettingChanged()V
.end method

.method public abstract onWfcProfileChanged([B)V
.end method

.method public abstract releaseThrottle(I)V
.end method

.method public abstract requestLocation(I)V
.end method

.method public abstract resetAllPcscfChecked()V
.end method

.method public abstract resetAllRetryFlow()V
.end method

.method public abstract resetIPSecAllow()V
.end method

.method public abstract resetPcoType()V
.end method

.method public abstract resetPcscfList()V
.end method

.method public abstract resetPcscfPreference()V
.end method

.method public abstract resetPdnFailureInfo()V
.end method

.method public abstract resetPermanentFailure()V
.end method

.method public abstract resetRetry()V
.end method

.method public abstract retryDNSQuery()V
.end method

.method public abstract setNeedDelayedDeregister(Z)V
.end method

.method public abstract setPcoType(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;)V
.end method

.method public abstract setRetryTimeOnPdnFail(J)V
.end method

.method public abstract startOmadmProvisioningUpdate()V
.end method

.method public abstract startTimsTimer(Ljava/lang/String;)V
.end method

.method public abstract stopTimsTimer(Ljava/lang/String;)V
.end method

.method public abstract unRegisterIntentReceiver()V
.end method

.method public abstract updatePcscfIpList(Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation
.end method
