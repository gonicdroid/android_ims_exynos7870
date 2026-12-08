.class public final enum Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;
.super Ljava/lang/Enum;
.source "RcsPolicySettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/settings/RcsPolicySettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "RcsPolicyType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

.field public static final enum ATT:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

.field public static final enum BMC:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

.field public static final enum BMC_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

.field public static final enum CMCC:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

.field public static final enum DEFAULT_RCS:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

.field public static final enum DEFAULT_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

.field public static final enum JIBE_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

.field public static final enum KT_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

.field public static final enum ORANGE:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

.field public static final enum ORANGE_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

.field public static final enum RJIL:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

.field public static final enum SEC_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

.field public static final enum SINGTEL:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

.field public static final enum SPR:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

.field public static final enum SPR_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

.field public static final enum SWISSCOM_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

.field public static final enum TCE:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

.field public static final enum TELENOR:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

.field public static final enum TELIA:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

.field public static final enum TELSTRA:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

.field public static final enum TMOBILE:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

.field public static final enum TMOBILE_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

.field public static final enum TMOUS:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

.field public static final enum USCC:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

.field public static final enum VODA:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

.field public static final enum VODAFONE_IN_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

.field public static final enum VODA_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

.field public static final enum VZW:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

.field public static final enum VZW_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;


# instance fields
.field private mTypeName:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 11

    .line 55
    new-instance v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const/4 v1, 0x0

    const-string v2, "DEFAULT_RCS"

    invoke-direct {v0, v2, v1, v2}, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->DEFAULT_RCS:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    .line 57
    new-instance v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const/4 v2, 0x1

    const-string v3, "CMCC"

    invoke-direct {v0, v3, v2, v3}, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->CMCC:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    .line 58
    new-instance v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const/4 v3, 0x2

    const-string v4, "RJIL"

    invoke-direct {v0, v4, v3, v4}, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->RJIL:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    .line 59
    new-instance v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const/4 v4, 0x3

    const-string v5, "SINGTEL"

    invoke-direct {v0, v5, v4, v5}, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->SINGTEL:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    .line 60
    new-instance v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const/4 v5, 0x4

    const-string v6, "VODAFONE_IN_UP"

    invoke-direct {v0, v6, v5, v6}, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->VODAFONE_IN_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    .line 62
    new-instance v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const/4 v6, 0x5

    const-string v7, "TMOBILE"

    invoke-direct {v0, v7, v6, v7}, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->TMOBILE:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    .line 63
    new-instance v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const/4 v7, 0x6

    const-string v8, "VODA"

    invoke-direct {v0, v8, v7, v8}, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->VODA:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    .line 64
    new-instance v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const-string v8, "ORANGE"

    const/4 v9, 0x7

    invoke-direct {v0, v8, v9, v8}, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->ORANGE:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    .line 65
    new-instance v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const-string v8, "TELENOR"

    const/16 v9, 0x8

    const-string v10, "TELENOR"

    invoke-direct {v0, v8, v9, v10}, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->TELENOR:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    .line 66
    new-instance v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const-string v8, "TELIA"

    const/16 v9, 0x9

    const-string v10, "TELIA"

    invoke-direct {v0, v8, v9, v10}, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->TELIA:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    .line 67
    new-instance v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const-string v8, "TELSTRA"

    const/16 v9, 0xa

    const-string v10, "TELSTRA"

    invoke-direct {v0, v8, v9, v10}, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->TELSTRA:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    .line 69
    new-instance v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const-string v8, "ATT"

    const/16 v9, 0xb

    const-string v10, "ATT"

    invoke-direct {v0, v8, v9, v10}, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->ATT:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    .line 70
    new-instance v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const-string v8, "TMOUS"

    const/16 v9, 0xc

    const-string v10, "TMOUS"

    invoke-direct {v0, v8, v9, v10}, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->TMOUS:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    .line 71
    new-instance v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const-string v8, "VZW"

    const/16 v9, 0xd

    const-string v10, "VZW"

    invoke-direct {v0, v8, v9, v10}, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->VZW:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    .line 72
    new-instance v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const-string v8, "SPR"

    const/16 v9, 0xe

    const-string v10, "SPR"

    invoke-direct {v0, v8, v9, v10}, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->SPR:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    .line 73
    new-instance v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const-string v8, "USCC"

    const/16 v9, 0xf

    const-string v10, "USCC"

    invoke-direct {v0, v8, v9, v10}, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->USCC:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    .line 74
    new-instance v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const-string v8, "BMC"

    const/16 v9, 0x10

    const-string v10, "BMC"

    invoke-direct {v0, v8, v9, v10}, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->BMC:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    .line 75
    new-instance v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const-string v8, "BMC_UP"

    const/16 v9, 0x11

    const-string v10, "BMC_UP"

    invoke-direct {v0, v8, v9, v10}, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->BMC_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    .line 77
    new-instance v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const-string v8, "TCE"

    const/16 v9, 0x12

    const-string v10, "TCE"

    invoke-direct {v0, v8, v9, v10}, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->TCE:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    .line 80
    new-instance v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const-string v8, "DEFAULT_UP"

    const/16 v9, 0x13

    const-string v10, "DEFAULT_UP"

    invoke-direct {v0, v8, v9, v10}, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->DEFAULT_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    .line 82
    new-instance v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const-string v8, "JIBE_UP"

    const/16 v9, 0x14

    const-string v10, "JIBE_UP"

    invoke-direct {v0, v8, v9, v10}, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->JIBE_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    .line 83
    new-instance v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const-string v8, "SEC_UP"

    const/16 v9, 0x15

    const-string v10, "SEC_UP"

    invoke-direct {v0, v8, v9, v10}, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->SEC_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    .line 85
    new-instance v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const-string v8, "KT_UP"

    const/16 v9, 0x16

    const-string v10, "KT_UP"

    invoke-direct {v0, v8, v9, v10}, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->KT_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    .line 87
    new-instance v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const-string v8, "ORANGE_UP"

    const/16 v9, 0x17

    const-string v10, "ORANGE_UP"

    invoke-direct {v0, v8, v9, v10}, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->ORANGE_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    .line 88
    new-instance v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const-string v8, "VODA_UP"

    const/16 v9, 0x18

    const-string v10, "VODA_UP"

    invoke-direct {v0, v8, v9, v10}, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->VODA_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    .line 89
    new-instance v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const-string v8, "SWISSCOM_UP"

    const/16 v9, 0x19

    const-string v10, "SWISSCOM_UP"

    invoke-direct {v0, v8, v9, v10}, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->SWISSCOM_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    .line 90
    new-instance v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const-string v8, "TMOBILE_UP"

    const/16 v9, 0x1a

    const-string v10, "TMOBILE_UP"

    invoke-direct {v0, v8, v9, v10}, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->TMOBILE_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    .line 92
    new-instance v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const-string v8, "SPR_UP"

    const/16 v9, 0x1b

    const-string v10, "SPR_UP"

    invoke-direct {v0, v8, v9, v10}, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->SPR_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    .line 93
    new-instance v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const-string v8, "VZW_UP"

    const/16 v9, 0x1c

    const-string v10, "VZW_UP"

    invoke-direct {v0, v8, v9, v10}, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->VZW_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    .line 53
    const/16 v0, 0x1d

    new-array v0, v0, [Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    sget-object v8, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->DEFAULT_RCS:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    aput-object v8, v0, v1

    sget-object v1, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->CMCC:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->RJIL:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->SINGTEL:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->VODAFONE_IN_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    aput-object v1, v0, v5

    sget-object v1, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->TMOBILE:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    aput-object v1, v0, v6

    sget-object v1, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->VODA:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    aput-object v1, v0, v7

    sget-object v1, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->ORANGE:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const/4 v2, 0x7

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->TELENOR:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const/16 v2, 0x8

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->TELIA:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const/16 v2, 0x9

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->TELSTRA:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const/16 v2, 0xa

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->ATT:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const/16 v2, 0xb

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->TMOUS:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const/16 v2, 0xc

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->VZW:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const/16 v2, 0xd

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->SPR:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const/16 v2, 0xe

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->USCC:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const/16 v2, 0xf

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->BMC:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const/16 v2, 0x10

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->BMC_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const/16 v2, 0x11

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->TCE:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const/16 v2, 0x12

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->DEFAULT_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const/16 v2, 0x13

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->JIBE_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const/16 v2, 0x14

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->SEC_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const/16 v2, 0x15

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->KT_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const/16 v2, 0x16

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->ORANGE_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const/16 v2, 0x17

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->VODA_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const/16 v2, 0x18

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->SWISSCOM_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const/16 v2, 0x19

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->TMOBILE_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const/16 v2, 0x1a

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->SPR_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const/16 v2, 0x1b

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->VZW_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const/16 v2, 0x1c

    aput-object v1, v0, v2

    sput-object v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->$VALUES:[Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .param p3, "typeName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 97
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 98
    iput-object p3, p0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->mTypeName:Ljava/lang/String;

    .line 99
    return-void
.end method

.method public static fromString(Ljava/lang/String;)Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;
    .locals 5
    .param p0, "name"    # Ljava/lang/String;

    .line 110
    if-nez p0, :cond_0

    .line 111
    invoke-static {}, Lcom/sec/internal/ims/settings/RcsPolicySettings;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Warning: RcsPolicyType invalid parameter, name is null"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 112
    sget-object v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->DEFAULT_RCS:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    return-object v0

    .line 114
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->values()[Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, v0, v2

    .line 115
    .local v3, "type":Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;
    iget-object v4, v3, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->mTypeName:Ljava/lang/String;

    invoke-virtual {v4, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 116
    return-object v3

    .line 114
    .end local v3    # "type":Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 120
    :cond_2
    invoke-virtual {p0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "_UP"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "Warning: RcsPolicyType "

    if-eqz v0, :cond_3

    .line 121
    invoke-static {}, Lcom/sec/internal/ims/settings/RcsPolicySettings;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " not defined use DEFAULT_UP"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 122
    sget-object v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->DEFAULT_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    return-object v0

    .line 124
    :cond_3
    invoke-static {}, Lcom/sec/internal/ims/settings/RcsPolicySettings;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " not defined use DEFAULT_RCS"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 125
    sget-object v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->DEFAULT_RCS:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 53
    const-class v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;
    .locals 1

    .line 53
    sget-object v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->$VALUES:[Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    return-object v0
.end method


# virtual methods
.method public getTypeName()Ljava/lang/String;
    .locals 1

    .line 102
    iget-object v0, p0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->mTypeName:Ljava/lang/String;

    return-object v0
.end method

.method public varargs isOneOf([Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;)Z
    .locals 4
    .param p1, "types"    # [Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    .line 130
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p1, v2

    .line 131
    .local v3, "type":Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;
    if-ne p0, v3, :cond_0

    .line 132
    const/4 v0, 0x1

    return v0

    .line 130
    .end local v3    # "type":Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 135
    :cond_1
    return v1
.end method

.method public isUp()Z
    .locals 2

    .line 106
    sget-object v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->BMC_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    if-eq p0, v0, :cond_0

    invoke-virtual {p0}, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->getTypeName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "_UP"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
