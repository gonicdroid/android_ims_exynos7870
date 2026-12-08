.class public final enum Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;
.super Ljava/lang/Enum;
.source "ImsLogAgent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/ImsLogAgent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "REGI_PROFILE"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

.field public static final enum CDPN:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

.field public static final enum CHATBOT_COMMUNICATION:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

.field public static final enum EC:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

.field public static final enum EUC:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

.field public static final enum FT:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

.field public static final enum FT_HTTP:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

.field public static final enum GLS:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

.field public static final enum IM:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

.field public static final enum IS:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

.field public static final enum LASTSEEN:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

.field public static final enum MMTEL:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

.field public static final enum MMTEL_VIDEO:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

.field public static final enum OPTIONS:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

.field public static final enum PRESENCE:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

.field public static final enum PROFILE:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

.field public static final enum SLM:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

.field public static final enum SMSIP:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

.field public static final enum UNKNOWN:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

.field public static final enum VS:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;


# instance fields
.field private mValue:I


# direct methods
.method static constructor <clinit>()V
    .locals 16

    .line 542
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    const/4 v1, 0x0

    const-string v2, "UNKNOWN"

    invoke-direct {v0, v2, v1, v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->UNKNOWN:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    .line 543
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    const/4 v2, 0x1

    const-string v3, "SMSIP"

    invoke-direct {v0, v3, v2, v2}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->SMSIP:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    .line 544
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    const/4 v3, 0x2

    const-string v4, "MMTEL"

    invoke-direct {v0, v4, v3, v3}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->MMTEL:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    .line 545
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    const/4 v4, 0x3

    const/4 v5, 0x4

    const-string v6, "MMTEL_VIDEO"

    invoke-direct {v0, v6, v4, v5}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->MMTEL_VIDEO:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    .line 546
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    const/16 v6, 0x8

    const-string v7, "PRESENCE"

    invoke-direct {v0, v7, v5, v6}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->PRESENCE:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    .line 547
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    const/4 v7, 0x5

    const/16 v8, 0x10

    const-string v9, "IM"

    invoke-direct {v0, v9, v7, v8}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->IM:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    .line 548
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    const/4 v9, 0x6

    const-string v10, "FT"

    const/16 v11, 0x20

    invoke-direct {v0, v10, v9, v11}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->FT:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    .line 549
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    const/4 v10, 0x7

    const-string v11, "FT_HTTP"

    const/16 v12, 0x40

    invoke-direct {v0, v11, v10, v12}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->FT_HTTP:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    .line 550
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    const-string v11, "OPTIONS"

    const/16 v12, 0x80

    invoke-direct {v0, v11, v6, v12}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->OPTIONS:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    .line 551
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    const/16 v11, 0x9

    const-string v12, "IS"

    const/16 v13, 0x100

    invoke-direct {v0, v12, v11, v13}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->IS:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    .line 552
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    const/16 v12, 0xa

    const-string v13, "VS"

    const/16 v14, 0x200

    invoke-direct {v0, v13, v12, v14}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->VS:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    .line 553
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    const/16 v13, 0xb

    const-string v14, "EC"

    const/16 v15, 0x400

    invoke-direct {v0, v14, v13, v15}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->EC:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    .line 554
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    const/16 v14, 0xc

    const-string v15, "GLS"

    const/16 v13, 0x800

    invoke-direct {v0, v15, v14, v13}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->GLS:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    .line 555
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    const/16 v13, 0xd

    const-string v15, "SLM"

    const/16 v14, 0x1000

    invoke-direct {v0, v15, v13, v14}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->SLM:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    .line 556
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    const-string v14, "EUC"

    const/16 v15, 0xe

    const/16 v13, 0x2000

    invoke-direct {v0, v14, v15, v13}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->EUC:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    .line 557
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    const-string v13, "PROFILE"

    const/16 v14, 0xf

    const/16 v15, 0x4000

    invoke-direct {v0, v13, v14, v15}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->PROFILE:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    .line 558
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    const-string v13, "CDPN"

    const v14, 0x8000

    invoke-direct {v0, v13, v8, v14}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->CDPN:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    .line 559
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    const-string v13, "LASTSEEN"

    const/16 v14, 0x11

    const/high16 v15, 0x10000

    invoke-direct {v0, v13, v14, v15}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->LASTSEEN:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    .line 560
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    const-string v13, "CHATBOT_COMMUNICATION"

    const/16 v14, 0x12

    const/high16 v15, 0x20000

    invoke-direct {v0, v13, v14, v15}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->CHATBOT_COMMUNICATION:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    .line 541
    const/16 v0, 0x13

    new-array v0, v0, [Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    sget-object v13, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->UNKNOWN:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    aput-object v13, v0, v1

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->SMSIP:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->MMTEL:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->MMTEL_VIDEO:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->PRESENCE:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    aput-object v1, v0, v5

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->IM:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    aput-object v1, v0, v7

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->FT:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    aput-object v1, v0, v9

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->FT_HTTP:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    aput-object v1, v0, v10

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->OPTIONS:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    aput-object v1, v0, v6

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->IS:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    aput-object v1, v0, v11

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->VS:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    aput-object v1, v0, v12

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->EC:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    const/16 v2, 0xb

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->GLS:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    const/16 v2, 0xc

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->SLM:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    const/16 v2, 0xd

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->EUC:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    const/16 v2, 0xe

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->PROFILE:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    const/16 v2, 0xf

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->CDPN:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    aput-object v1, v0, v8

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->LASTSEEN:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    const/16 v2, 0x11

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->CHATBOT_COMMUNICATION:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    const/16 v2, 0x12

    aput-object v1, v0, v2

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->$VALUES:[Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .param p3, "value"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 564
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 565
    iput p3, p0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->mValue:I

    .line 566
    return-void
.end method

.method public static fromService(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;
    .locals 5
    .param p0, "svc"    # Ljava/lang/String;

    .line 578
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->values()[Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 579
    .local v3, "profile":Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;
    invoke-virtual {v3, p0}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->compare(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 580
    return-object v3

    .line 578
    .end local v3    # "profile":Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 584
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->UNKNOWN:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    return-object v0
.end method

.method private normalizeSvcName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p1, "svc"    # Ljava/lang/String;

    .line 588
    const-string v0, "[\\W_]"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 541
    const-class v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;
    .locals 1

    .line 541
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->$VALUES:[Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    return-object v0
.end method


# virtual methods
.method public compare(Ljava/lang/String;)Z
    .locals 2
    .param p1, "svc"    # Ljava/lang/String;

    .line 573
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->normalizeSvcName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 574
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->normalizeSvcName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 573
    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getValue()I
    .locals 1

    .line 569
    iget v0, p0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->mValue:I

    return v0
.end method
