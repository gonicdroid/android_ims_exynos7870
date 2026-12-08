.class public Lcom/sec/internal/ims/imsservice/RcsHqmAgent;
.super Ljava/lang/Object;
.source "RcsHqmAgent.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;
    }
.end annotation


# static fields
.field public static final COMMON_KEY_MNO_NAME:Ljava/lang/String; = "MNON"

.field public static final COMMON_KEY_OMCNW_CODE:Ljava/lang/String; = "OMNW"

.field public static final COMMON_KEY_PLMN:Ljava/lang/String; = "PLMN"

.field public static final COMMON_KEY_SIM_SLOT:Ljava/lang/String; = "SLOT"

.field public static final COMMON_KEY_SPEC_REVISION:Ljava/lang/String; = "SREV"

.field public static final COMPONENT_ID:Ljava/lang/String; = "Telephony"

.field public static final DRCS_KEY_RACC:Ljava/lang/String; = "RACC"

.field public static final DRCS_KEY_RACF:Ljava/lang/String; = "RACF"

.field public static final DRCS_KEY_RACV:Ljava/lang/String; = "RACV"

.field public static final DRCS_KEY_RCPC:Ljava/lang/String; = "RCPC"

.field public static final DRCS_KEY_RCPF:Ljava/lang/String; = "RCPF"

.field public static final DRCS_KEY_RCSC:Ljava/lang/String; = "RCSC"

.field public static final DRCS_KEY_RCSF:Ljava/lang/String; = "RCSF"

.field public static final FEATURE_RCSA:Ljava/lang/String; = "RCSA"

.field public static final FEATURE_RCSC:Ljava/lang/String; = "RCSC"

.field public static final FEATURE_RCSL:Ljava/lang/String; = "RCSL"

.field public static final FEATURE_RCSM:Ljava/lang/String; = "RCSM"

.field public static final FEATURE_RCSP:Ljava/lang/String; = "RCSP"

.field public static final LOG_TAG:Ljava/lang/String;

.field public static final RCSA_KEY_ARST:Ljava/lang/String; = "ARST"

.field public static final RCSA_KEY_ATRE:Ljava/lang/String; = "ATRE"

.field public static final RCSA_KEY_AVER:Ljava/lang/String; = "AVER"

.field public static final RCSA_KEY_ERRC:Ljava/lang/String; = "ERRC"

.field public static final RCSA_KEY_PROF:Ljava/lang/String; = "PROF"

.field public static final RCSC_KEY_NCAP:Ljava/lang/String; = "NCAP"

.field public static final RCSC_KEY_NRCS:Ljava/lang/String; = "NRCS"

.field public static final RCSL_KEY_LTCH:Ljava/lang/String; = "LTCH"

.field public static final RCSM_KEY_FTRC:Ljava/lang/String; = "FTRC"

.field public static final RCSM_KEY_FTYP:Ljava/lang/String; = "FTYP"

.field public static final RCSM_KEY_HTTP:Ljava/lang/String; = "HTTP"

.field public static final RCSM_KEY_ITER:Ljava/lang/String; = "ITER"

.field public static final RCSM_KEY_MCID:Ljava/lang/String; = "MCID"

.field public static final RCSM_KEY_MDIR:Ljava/lang/String; = "MDIR"

.field public static final RCSM_KEY_MGRP:Ljava/lang/String; = "MGRP"

.field public static final RCSM_KEY_MIID:Ljava/lang/String; = "MIID"

.field public static final RCSM_KEY_MRAT:Ljava/lang/String; = "MRAT"

.field public static final RCSM_KEY_MSIZ:Ljava/lang/String; = "MSIZ"

.field public static final RCSM_KEY_MSRP:Ljava/lang/String; = "MSRP"

.field public static final RCSM_KEY_MTYP:Ljava/lang/String; = "MTYP"

.field public static final RCSM_KEY_ORST:Ljava/lang/String; = "ORST"

.field public static final RCSM_KEY_PTCN:Ljava/lang/String; = "PTCN"

.field public static final RCSM_KEY_SIPR:Ljava/lang/String; = "SIPR"

.field public static final RCSM_KEY_SRSC:Ljava/lang/String; = "SRSC"

.field public static final RCSM_MDIR_MO:Ljava/lang/String; = "0"

.field public static final RCSM_MDIR_MT:Ljava/lang/String; = "1"

.field public static final RCSM_MGRP_1_TO_1:Ljava/lang/String; = "0"

.field public static final RCSM_MGRP_GROUP:Ljava/lang/String; = "1"

.field public static final RCSM_MRAT_WIFI_POSTFIX:Ljava/lang/String; = "_WIFI"

.field public static final RCSM_MTYP_CHATBOT_POSTFIX:Ljava/lang/String; = "_CHATBOT"

.field public static final RCSM_MTYP_EC:Ljava/lang/String; = "EC"

.field public static final RCSM_MTYP_FT:Ljava/lang/String; = "FT"

.field public static final RCSM_MTYP_GLS:Ljava/lang/String; = "GLS"

.field public static final RCSM_MTYP_IM:Ljava/lang/String; = "IM"

.field public static final RCSM_MTYP_SLM:Ljava/lang/String; = "SLM"

.field public static final RCSM_ORST_HTTP:Ljava/lang/String; = "4"

.field public static final RCSM_ORST_ITER:Ljava/lang/String; = "5"

.field public static final RCSM_ORST_MSRP:Ljava/lang/String; = "2"

.field public static final RCSM_ORST_PASS:Ljava/lang/String; = "0"

.field public static final RCSM_ORST_REGI:Ljava/lang/String; = "3"

.field public static final RCSM_ORST_SIP:Ljava/lang/String; = "1"

.field public static final RCSP_KEY_ERES:Ljava/lang/String; = "ERES"

.field public static final RCSP_KEY_ERRC:Ljava/lang/String; = "ERRC"

.field public static final RCSP_KEY_SERR:Ljava/lang/String; = "SERR"

.field public static final SPEC_VERSION:I = 0xf


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 25
    const-class v0, Lcom/sec/internal/ims/imsservice/RcsHqmAgent;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/imsservice/RcsHqmAgent;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 131
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 132
    return-void
.end method

.method public static getPLMN(I)Ljava/lang/String;
    .locals 5
    .param p0, "slot"    # I

    .line 135
    if-gez p0, :cond_0

    .line 136
    sget-object v0, Lcom/sec/internal/ims/imsservice/RcsHqmAgent;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getPLMN : invalid slot "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 137
    const/4 p0, 0x0

    .line 139
    :cond_0
    const-string v0, "gsm.operator.numeric"

    const-string v1, "00101#"

    invoke-static {v0, v1}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 140
    .local v0, "numericList":[Ljava/lang/String;
    const-string v1, "00101#"

    .line 141
    .local v1, "numeric":Ljava/lang/String;
    array-length v2, v0

    if-le v2, p0, :cond_1

    .line 142
    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aget-object v4, v0, p0

    aput-object v4, v2, v3

    const-string v3, "%-6s"

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x20

    const/16 v4, 0x23

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    .line 144
    :cond_1
    return-object v1
.end method

.method public static sendHWParamToHQM(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 12
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "feature"    # Ljava/lang/String;
    .param p2, "custom_dataset"    # Ljava/lang/String;

    .line 166
    sget-object v0, Lcom/sec/internal/ims/imsservice/RcsHqmAgent;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "sendHWParamToHQM: feature - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", custom_dataset - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "HqmManagerService"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Landroid/os/SemHqmManager;

    .line 169
    .local v2, "hqm":Landroid/os/SemHqmManager;
    const/4 v3, 0x0

    const-string v4, "Telephony"

    const-string/jumbo v6, "sm"

    const-string v7, "0.0"

    const-string/jumbo v8, "sec"

    const-string v9, ""

    const-string v11, ""

    move-object v5, p1

    move-object v10, p2

    invoke-virtual/range {v2 .. v11}, Landroid/os/SemHqmManager;->sendHWParamToHQM(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 171
    sget-object v1, Lcom/sec/internal/ims/imsservice/RcsHqmAgent;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "sendHWParamToHQM: return false."

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    .line 172
    return v0

    .line 180
    .end local v2    # "hqm":Landroid/os/SemHqmManager;
    :cond_0
    nop

    .line 181
    const/4 v0, 0x1

    return v0

    .line 177
    :catch_0
    move-exception v1

    .line 178
    .local v1, "e":Ljava/lang/ClassCastException;
    sget-object v2, Lcom/sec/internal/ims/imsservice/RcsHqmAgent;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "sendHWParamToHQM: ClassCastException. "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 179
    return v0

    .line 174
    .end local v1    # "e":Ljava/lang/ClassCastException;
    :catch_1
    move-exception v1

    .line 175
    .local v1, "e":Ljava/lang/NullPointerException;
    sget-object v2, Lcom/sec/internal/ims/imsservice/RcsHqmAgent;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "sendHWParamToHQM: NullPointerException. "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 176
    return v0
.end method

.method public static sendRCSInfoToHQM(Landroid/content/Context;Ljava/lang/String;ILjava/util/Map;)Z
    .locals 9
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "feature"    # Ljava/lang/String;
    .param p2, "slot"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 149
    .local p3, "keys":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-static {p2}, Lcom/sec/internal/ims/imsservice/RcsHqmAgent;->getPLMN(I)Ljava/lang/String;

    move-result-object v0

    .line 150
    .local v0, "plmn":Ljava/lang/String;
    invoke-static {p2}, Lcom/sec/internal/ims/util/OmcCode;->getNWCode(I)Ljava/lang/String;

    move-result-object v1

    .line 151
    .local v1, "omcnw":Ljava/lang/String;
    invoke-static {p2}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v2

    .line 152
    .local v2, "mno":Lcom/sec/internal/ims/util/Mno;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 153
    .local v3, "sb":Ljava/lang/StringBuilder;
    const-string v4, "\""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "SREV"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\":\""

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v6, 0xf

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 154
    const-string v6, "\",\""

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "MNON"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 155
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "PLMN"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 156
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "OMNW"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 157
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "SLOT"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 158
    invoke-interface {p3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Map$Entry;

    .line 159
    .local v7, "key":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v8, ",\""

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v7}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 160
    .end local v7    # "key":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    goto :goto_0

    .line 162
    :cond_0
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {p0, p1, v4}, Lcom/sec/internal/ims/imsservice/RcsHqmAgent;->sendHWParamToHQM(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    return v4
.end method
