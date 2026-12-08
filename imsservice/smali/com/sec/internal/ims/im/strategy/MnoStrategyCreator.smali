.class public Lcom/sec/internal/ims/im/strategy/MnoStrategyCreator;
.super Ljava/lang/Object;
.source "MnoStrategyCreator.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "MnoStrategyCreator"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getPolicyType(Lcom/sec/internal/ims/util/Mno;ILandroid/content/Context;)Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;
    .locals 5
    .param p0, "mno"    # Lcom/sec/internal/ims/util/Mno;
    .param p1, "phoneId"    # I
    .param p2, "context"    # Landroid/content/Context;

    .line 19
    invoke-static {p2, p1}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsServerType(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    .line 20
    .local v0, "rcsAs":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/Mno;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v1, p1}, Lcom/sec/internal/ims/config/ImsUtil;->getRcsProfileLoaderInternalWithFeature(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    .line 22
    .local v1, "rcsProfile":Ljava/lang/String;
    sget-object v2, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->DEFAULT_RCS:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    .line 24
    .local v2, "policyType":Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_7

    .line 26
    const-string v3, "jibe"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 27
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->ORANGE_ROMANIA:Lcom/sec/internal/ims/util/Mno;

    if-eq p0, v3, :cond_3

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->ORANGE_SLOVAKIA:Lcom/sec/internal/ims/util/Mno;

    if-eq p0, v3, :cond_3

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->ORANGE_SPAIN:Lcom/sec/internal/ims/util/Mno;

    if-eq p0, v3, :cond_3

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->ORANGE_BELGIUM:Lcom/sec/internal/ims/util/Mno;

    if-ne p0, v3, :cond_0

    goto :goto_1

    .line 32
    :cond_0
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->VODAFONE_INDIA:Lcom/sec/internal/ims/util/Mno;

    if-eq p0, v3, :cond_2

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->IDEA_INDIA:Lcom/sec/internal/ims/util/Mno;

    if-ne p0, v3, :cond_1

    goto :goto_0

    .line 36
    :cond_1
    sget-object v2, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->JIBE_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    goto/16 :goto_3

    .line 34
    :cond_2
    :goto_0
    sget-object v2, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->VODAFONE_IN_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    goto :goto_3

    .line 31
    :cond_3
    :goto_1
    sget-object v2, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->ORANGE_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    goto :goto_3

    .line 38
    :cond_4
    const-string/jumbo v3, "sec"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 39
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->KT:Lcom/sec/internal/ims/util/Mno;

    if-ne p0, v3, :cond_5

    .line 40
    sget-object v2, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->KT_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    goto :goto_3

    .line 42
    :cond_5
    sget-object v2, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->SEC_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    goto :goto_3

    .line 45
    :cond_6
    sget-object v2, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->DEFAULT_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    goto :goto_3

    .line 47
    :cond_7
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_f

    .line 49
    const-string v3, "UP"

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_f

    .line 50
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->BELL:Lcom/sec/internal/ims/util/Mno;

    if-ne p0, v3, :cond_8

    .line 51
    sget-object v2, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->BMC_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    goto :goto_3

    .line 52
    :cond_8
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->SPRINT:Lcom/sec/internal/ims/util/Mno;

    if-ne p0, v3, :cond_9

    .line 53
    sget-object v2, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->SPR_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    goto :goto_3

    .line 54
    :cond_9
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne p0, v3, :cond_a

    .line 55
    sget-object v2, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->VZW_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    goto :goto_3

    .line 56
    :cond_a
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/Mno;->isVodafone()Z

    move-result v3

    if-eqz v3, :cond_b

    .line 57
    sget-object v2, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->VODA_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    goto :goto_3

    .line 58
    :cond_b
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/Mno;->isTmobile()Z

    move-result v3

    if-nez v3, :cond_e

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->TELEKOM_ALBANIA:Lcom/sec/internal/ims/util/Mno;

    if-ne p0, v3, :cond_c

    goto :goto_2

    .line 60
    :cond_c
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->SWISSCOM:Lcom/sec/internal/ims/util/Mno;

    if-ne p0, v3, :cond_d

    .line 61
    sget-object v2, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->SWISSCOM_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    goto :goto_3

    .line 63
    :cond_d
    sget-object v2, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->DEFAULT_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    goto :goto_3

    .line 59
    :cond_e
    :goto_2
    sget-object v2, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->TMOBILE_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    .line 68
    :cond_f
    :goto_3
    sget-object v3, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->DEFAULT_RCS:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    if-ne v2, v3, :cond_22

    .line 70
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/Mno;->isTmobile()Z

    move-result v3

    if-nez v3, :cond_21

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->TELEKOM_ALBANIA:Lcom/sec/internal/ims/util/Mno;

    if-ne p0, v3, :cond_10

    goto/16 :goto_6

    .line 72
    :cond_10
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/Mno;->isOrange()Z

    move-result v3

    if-eqz v3, :cond_11

    .line 73
    sget-object v2, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->ORANGE:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    goto/16 :goto_7

    .line 74
    :cond_11
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/Mno;->isVodafone()Z

    move-result v3

    if-eqz v3, :cond_12

    .line 75
    sget-object v2, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->VODA:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    goto/16 :goto_7

    .line 76
    :cond_12
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    if-ne p0, v3, :cond_13

    .line 77
    sget-object v2, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->ATT:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    goto/16 :goto_7

    .line 78
    :cond_13
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne p0, v3, :cond_14

    .line 79
    sget-object v2, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->TMOUS:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    goto/16 :goto_7

    .line 80
    :cond_14
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->SPRINT:Lcom/sec/internal/ims/util/Mno;

    if-ne p0, v3, :cond_15

    .line 81
    sget-object v2, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->SPR:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    goto :goto_7

    .line 82
    :cond_15
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->USCC:Lcom/sec/internal/ims/util/Mno;

    if-ne p0, v3, :cond_16

    .line 83
    sget-object v2, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->USCC:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    goto :goto_7

    .line 84
    :cond_16
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne p0, v3, :cond_17

    .line 85
    sget-object v2, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->VZW:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    goto :goto_7

    .line 86
    :cond_17
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->BELL:Lcom/sec/internal/ims/util/Mno;

    if-ne p0, v3, :cond_18

    .line 87
    sget-object v2, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->BMC:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    goto :goto_7

    .line 88
    :cond_18
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    if-ne p0, v3, :cond_19

    .line 89
    sget-object v2, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->CMCC:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    goto :goto_7

    .line 90
    :cond_19
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->SINGTEL:Lcom/sec/internal/ims/util/Mno;

    if-ne p0, v3, :cond_1a

    .line 91
    sget-object v2, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->SINGTEL:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    goto :goto_7

    .line 92
    :cond_1a
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->TCE:Lcom/sec/internal/ims/util/Mno;

    if-ne p0, v3, :cond_1b

    .line 93
    sget-object v2, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->TCE:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    goto :goto_7

    .line 94
    :cond_1b
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->TELSTRA:Lcom/sec/internal/ims/util/Mno;

    if-ne p0, v3, :cond_1c

    .line 95
    sget-object v2, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->TELSTRA:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    goto :goto_7

    .line 96
    :cond_1c
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->TELENOR_NORWAY:Lcom/sec/internal/ims/util/Mno;

    if-eq p0, v3, :cond_20

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->TELENOR_SWE:Lcom/sec/internal/ims/util/Mno;

    if-ne p0, v3, :cond_1d

    goto :goto_5

    .line 98
    :cond_1d
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->TELIA_NORWAY:Lcom/sec/internal/ims/util/Mno;

    if-eq p0, v3, :cond_1f

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->TELIA_SWE:Lcom/sec/internal/ims/util/Mno;

    if-ne p0, v3, :cond_1e

    goto :goto_4

    .line 100
    :cond_1e
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->RJIL:Lcom/sec/internal/ims/util/Mno;

    if-ne p0, v3, :cond_22

    .line 101
    sget-object v2, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->RJIL:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    goto :goto_7

    .line 99
    :cond_1f
    :goto_4
    sget-object v2, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->TELIA:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    goto :goto_7

    .line 97
    :cond_20
    :goto_5
    sget-object v2, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->TELENOR:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    goto :goto_7

    .line 71
    :cond_21
    :goto_6
    sget-object v2, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->TMOBILE:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    .line 105
    :cond_22
    :goto_7
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getPolicyType: phone"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " => "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "MnoStrategyCreator"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 106
    return-object v2
.end method

.method public static makeInstance(Lcom/sec/internal/ims/util/Mno;ILandroid/content/Context;)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    .locals 4
    .param p0, "mno"    # Lcom/sec/internal/ims/util/Mno;
    .param p1, "phoneId"    # I
    .param p2, "context"    # Landroid/content/Context;

    .line 110
    invoke-static {p0, p1, p2}, Lcom/sec/internal/ims/im/strategy/MnoStrategyCreator;->getPolicyType(Lcom/sec/internal/ims/util/Mno;ILandroid/content/Context;)Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    move-result-object v0

    .line 111
    .local v0, "policyType":Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;
    const/4 v1, 0x0

    .line 112
    .local v1, "strategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    sget-object v2, Lcom/sec/internal/ims/im/strategy/MnoStrategyCreator$1;->$SwitchMap$com$sec$internal$ims$settings$RcsPolicySettings$RcsPolicyType:[I

    invoke-virtual {v0}, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->ordinal()I

    move-result v3

    aget v2, v2, v3

    packed-switch v2, :pswitch_data_0

    .line 196
    sget-object v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->DEFAULT_RCS:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    .line 197
    new-instance v2, Lcom/sec/internal/ims/im/strategy/DefaultRCSMnoStrategy;

    invoke-direct {v2, p2, p1}, Lcom/sec/internal/ims/im/strategy/DefaultRCSMnoStrategy;-><init>(Landroid/content/Context;I)V

    move-object v1, v2

    goto/16 :goto_0

    .line 192
    :pswitch_0
    new-instance v2, Lcom/sec/internal/ims/im/strategy/SwisscomUPStrategy;

    invoke-direct {v2, p2, p1}, Lcom/sec/internal/ims/im/strategy/SwisscomUPStrategy;-><init>(Landroid/content/Context;I)V

    move-object v1, v2

    .line 193
    goto/16 :goto_0

    .line 189
    :pswitch_1
    new-instance v2, Lcom/sec/internal/ims/im/strategy/KtUPStrategy;

    invoke-direct {v2, p2, p1}, Lcom/sec/internal/ims/im/strategy/KtUPStrategy;-><init>(Landroid/content/Context;I)V

    move-object v1, v2

    .line 190
    goto/16 :goto_0

    .line 186
    :pswitch_2
    new-instance v2, Lcom/sec/internal/ims/im/strategy/SecUPStrategy;

    invoke-direct {v2, p2, p1}, Lcom/sec/internal/ims/im/strategy/SecUPStrategy;-><init>(Landroid/content/Context;I)V

    move-object v1, v2

    .line 187
    goto/16 :goto_0

    .line 183
    :pswitch_3
    new-instance v2, Lcom/sec/internal/ims/im/strategy/JibeUPStrategy;

    invoke-direct {v2, p2, p1}, Lcom/sec/internal/ims/im/strategy/JibeUPStrategy;-><init>(Landroid/content/Context;I)V

    move-object v1, v2

    .line 184
    goto/16 :goto_0

    .line 174
    :pswitch_4
    new-instance v2, Lcom/sec/internal/ims/im/strategy/VodaUPStrategy;

    invoke-direct {v2, p2, p1}, Lcom/sec/internal/ims/im/strategy/VodaUPStrategy;-><init>(Landroid/content/Context;I)V

    move-object v1, v2

    .line 175
    goto/16 :goto_0

    .line 171
    :pswitch_5
    new-instance v2, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;

    invoke-direct {v2, p2, p1}, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;-><init>(Landroid/content/Context;I)V

    move-object v1, v2

    .line 172
    goto/16 :goto_0

    .line 168
    :pswitch_6
    new-instance v2, Lcom/sec/internal/ims/im/strategy/DefaultUPMnoStrategy;

    invoke-direct {v2, p2, p1}, Lcom/sec/internal/ims/im/strategy/DefaultUPMnoStrategy;-><init>(Landroid/content/Context;I)V

    move-object v1, v2

    .line 169
    goto/16 :goto_0

    .line 162
    :pswitch_7
    new-instance v2, Lcom/sec/internal/ims/im/strategy/TceStrategy;

    invoke-direct {v2, p2, p1}, Lcom/sec/internal/ims/im/strategy/TceStrategy;-><init>(Landroid/content/Context;I)V

    move-object v1, v2

    .line 163
    goto/16 :goto_0

    .line 159
    :pswitch_8
    new-instance v2, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;

    invoke-direct {v2, p2, p1}, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;-><init>(Landroid/content/Context;I)V

    move-object v1, v2

    .line 160
    goto/16 :goto_0

    .line 156
    :pswitch_9
    new-instance v2, Lcom/sec/internal/ims/im/strategy/BmcStrategy;

    invoke-direct {v2, p2, p1}, Lcom/sec/internal/ims/im/strategy/BmcStrategy;-><init>(Landroid/content/Context;I)V

    move-object v1, v2

    .line 157
    goto/16 :goto_0

    .line 153
    :pswitch_a
    new-instance v2, Lcom/sec/internal/ims/im/strategy/SprStrategy;

    invoke-direct {v2, p2, p1}, Lcom/sec/internal/ims/im/strategy/SprStrategy;-><init>(Landroid/content/Context;I)V

    move-object v1, v2

    .line 154
    goto :goto_0

    .line 150
    :pswitch_b
    new-instance v2, Lcom/sec/internal/ims/im/strategy/VzwStrategy;

    invoke-direct {v2, p2, p1}, Lcom/sec/internal/ims/im/strategy/VzwStrategy;-><init>(Landroid/content/Context;I)V

    move-object v1, v2

    .line 151
    goto :goto_0

    .line 147
    :pswitch_c
    new-instance v2, Lcom/sec/internal/ims/im/strategy/TmoStrategy;

    invoke-direct {v2, p2, p1}, Lcom/sec/internal/ims/im/strategy/TmoStrategy;-><init>(Landroid/content/Context;I)V

    move-object v1, v2

    .line 148
    goto :goto_0

    .line 144
    :pswitch_d
    new-instance v2, Lcom/sec/internal/ims/im/strategy/AttStrategy;

    invoke-direct {v2, p2, p1}, Lcom/sec/internal/ims/im/strategy/AttStrategy;-><init>(Landroid/content/Context;I)V

    move-object v1, v2

    .line 145
    goto :goto_0

    .line 141
    :pswitch_e
    new-instance v2, Lcom/sec/internal/ims/im/strategy/TeliaStrategy;

    invoke-direct {v2, p2, p1}, Lcom/sec/internal/ims/im/strategy/TeliaStrategy;-><init>(Landroid/content/Context;I)V

    move-object v1, v2

    .line 142
    goto :goto_0

    .line 138
    :pswitch_f
    new-instance v2, Lcom/sec/internal/ims/im/strategy/TelenorStrategy;

    invoke-direct {v2, p2, p1}, Lcom/sec/internal/ims/im/strategy/TelenorStrategy;-><init>(Landroid/content/Context;I)V

    move-object v1, v2

    .line 139
    goto :goto_0

    .line 135
    :pswitch_10
    new-instance v2, Lcom/sec/internal/ims/im/strategy/VodaStrategy;

    invoke-direct {v2, p2, p1}, Lcom/sec/internal/ims/im/strategy/VodaStrategy;-><init>(Landroid/content/Context;I)V

    move-object v1, v2

    .line 136
    goto :goto_0

    .line 132
    :pswitch_11
    new-instance v2, Lcom/sec/internal/ims/im/strategy/DTStrategy;

    invoke-direct {v2, p2, p1}, Lcom/sec/internal/ims/im/strategy/DTStrategy;-><init>(Landroid/content/Context;I)V

    move-object v1, v2

    .line 133
    goto :goto_0

    .line 129
    :pswitch_12
    new-instance v2, Lcom/sec/internal/ims/im/strategy/RjilStrategy;

    invoke-direct {v2, p2, p1}, Lcom/sec/internal/ims/im/strategy/RjilStrategy;-><init>(Landroid/content/Context;I)V

    move-object v1, v2

    .line 130
    goto :goto_0

    .line 126
    :pswitch_13
    new-instance v2, Lcom/sec/internal/ims/im/strategy/CmccStrategy;

    invoke-direct {v2, p2, p1}, Lcom/sec/internal/ims/im/strategy/CmccStrategy;-><init>(Landroid/content/Context;I)V

    move-object v1, v2

    .line 127
    goto :goto_0

    .line 123
    :pswitch_14
    new-instance v2, Lcom/sec/internal/ims/im/strategy/UsccStrategy;

    invoke-direct {v2, p2, p1}, Lcom/sec/internal/ims/im/strategy/UsccStrategy;-><init>(Landroid/content/Context;I)V

    move-object v1, v2

    .line 124
    goto :goto_0

    .line 120
    :pswitch_15
    new-instance v2, Lcom/sec/internal/ims/im/strategy/DefaultRCSMnoStrategy;

    invoke-direct {v2, p2, p1}, Lcom/sec/internal/ims/im/strategy/DefaultRCSMnoStrategy;-><init>(Landroid/content/Context;I)V

    move-object v1, v2

    .line 121
    nop

    .line 201
    :goto_0
    invoke-interface {v1, v0}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->setPolicyType(Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;)V

    .line 202
    return-object v1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_15
        :pswitch_15
        :pswitch_15
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
