.class public final enum Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;
.super Ljava/lang/Enum;
.source "ImsLogAgent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/ImsLogAgent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "REGI_PDTY"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;

.field public static final enum DEFAULT:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;

.field public static final enum EMERGENCY:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;

.field public static final enum IMS:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;

.field public static final enum INTERNET:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;

.field public static final enum UNKNOWN:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;

.field public static final enum WIFI:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 477
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;

    const/4 v1, 0x0

    const-string v2, "UNKNOWN"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;->UNKNOWN:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;

    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;

    const/4 v2, 0x1

    const-string v3, "DEFAULT"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;->DEFAULT:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;

    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;

    const/4 v3, 0x2

    const-string v4, "IMS"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;->IMS:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;

    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;

    const/4 v4, 0x3

    const-string v5, "WIFI"

    invoke-direct {v0, v5, v4}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;->WIFI:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;

    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;

    const/4 v5, 0x4

    const-string v6, "INTERNET"

    invoke-direct {v0, v6, v5}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;->INTERNET:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;

    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;

    const/4 v6, 0x5

    const-string v7, "EMERGENCY"

    invoke-direct {v0, v7, v6}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;->EMERGENCY:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;

    .line 475
    const/4 v0, 0x6

    new-array v0, v0, [Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;

    sget-object v7, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;->UNKNOWN:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;

    aput-object v7, v0, v1

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;->DEFAULT:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;->IMS:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;->WIFI:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;->INTERNET:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;

    aput-object v1, v0, v5

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;->EMERGENCY:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;

    aput-object v1, v0, v6

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;->$VALUES:[Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 476
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 475
    const-class v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;
    .locals 1

    .line 475
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;->$VALUES:[Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;

    return-object v0
.end method
