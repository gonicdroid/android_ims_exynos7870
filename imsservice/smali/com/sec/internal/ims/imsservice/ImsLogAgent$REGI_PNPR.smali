.class public final enum Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;
.super Ljava/lang/Enum;
.source "ImsLogAgent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/ImsLogAgent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "REGI_PNPR"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;

.field public static final enum EDGE:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;

.field public static final enum EHRPD:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;

.field public static final enum IWLAN:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;

.field public static final enum LTE:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;

.field public static final enum TDLTE:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;

.field public static final enum UMTS:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;

.field public static final enum UNKNOWN:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 481
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;

    const/4 v1, 0x0

    const-string v2, "UNKNOWN"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;->UNKNOWN:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;

    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;

    const/4 v2, 0x1

    const-string v3, "EDGE"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;->EDGE:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;

    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;

    const/4 v3, 0x2

    const-string v4, "EHRPD"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;->EHRPD:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;

    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;

    const/4 v4, 0x3

    const-string v5, "UMTS"

    invoke-direct {v0, v5, v4}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;->UMTS:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;

    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;

    const/4 v5, 0x4

    const-string v6, "LTE"

    invoke-direct {v0, v6, v5}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;->LTE:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;

    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;

    const/4 v6, 0x5

    const-string v7, "TDLTE"

    invoke-direct {v0, v7, v6}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;->TDLTE:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;

    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;

    const/4 v7, 0x6

    const-string v8, "IWLAN"

    invoke-direct {v0, v8, v7}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;->IWLAN:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;

    .line 480
    const/4 v0, 0x7

    new-array v0, v0, [Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;

    sget-object v8, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;->UNKNOWN:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;

    aput-object v8, v0, v1

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;->EDGE:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;->EHRPD:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;->UMTS:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;->LTE:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;

    aput-object v1, v0, v5

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;->TDLTE:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;

    aput-object v1, v0, v6

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;->IWLAN:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;

    aput-object v1, v0, v7

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;->$VALUES:[Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 480
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 480
    const-class v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;
    .locals 1

    .line 480
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;->$VALUES:[Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 486
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$2;->$SwitchMap$com$sec$internal$ims$imsservice$ImsLogAgent$REGI_PNPR:[I

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 512
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;->toString()Ljava/lang/String;

    move-result-object v0

    .local v0, "str":Ljava/lang/String;
    goto :goto_0

    .line 508
    .end local v0    # "str":Ljava/lang/String;
    :pswitch_0
    const-string v0, "IWLAN(IEEE-802.11)"

    .line 509
    .restart local v0    # "str":Ljava/lang/String;
    goto :goto_0

    .line 504
    .end local v0    # "str":Ljava/lang/String;
    :pswitch_1
    const-string v0, "TDLTE(3GPP-E-UTRAN-TDD)"

    .line 505
    .restart local v0    # "str":Ljava/lang/String;
    goto :goto_0

    .line 500
    .end local v0    # "str":Ljava/lang/String;
    :pswitch_2
    const-string v0, "LTE(3GPP-E-UTRAN-FDD)"

    .line 501
    .restart local v0    # "str":Ljava/lang/String;
    goto :goto_0

    .line 496
    .end local v0    # "str":Ljava/lang/String;
    :pswitch_3
    const-string v0, "UMTS(3GPP-UTRAN-FDD)"

    .line 497
    .restart local v0    # "str":Ljava/lang/String;
    goto :goto_0

    .line 492
    .end local v0    # "str":Ljava/lang/String;
    :pswitch_4
    const-string v0, "EDGE(3GPP-GERAN)"

    .line 493
    .restart local v0    # "str":Ljava/lang/String;
    goto :goto_0

    .line 488
    .end local v0    # "str":Ljava/lang/String;
    :pswitch_5
    const-string v0, "Null or Unknown"

    .line 489
    .restart local v0    # "str":Ljava/lang/String;
    nop

    .line 516
    :goto_0
    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
