.class public final enum Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;
.super Ljava/lang/Enum;
.source "ImsLogAgent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/ImsLogAgent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "SIMI_EVTT"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;

.field public static final enum BOOT_UP:Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;

.field public static final enum HOT_SWAP:Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;

.field public static final enum REFRESH:Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;

.field public static final enum RE_INSERT:Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;

.field public static final enum UNKNOWN:Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 471
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;

    const/4 v1, 0x0

    const-string v2, "UNKNOWN"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;->UNKNOWN:Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;

    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;

    const/4 v2, 0x1

    const-string v3, "BOOT_UP"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;->BOOT_UP:Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;

    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;

    const/4 v3, 0x2

    const-string v4, "RE_INSERT"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;->RE_INSERT:Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;

    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;

    const/4 v4, 0x3

    const-string v5, "HOT_SWAP"

    invoke-direct {v0, v5, v4}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;->HOT_SWAP:Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;

    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;

    const/4 v5, 0x4

    const-string v6, "REFRESH"

    invoke-direct {v0, v6, v5}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;->REFRESH:Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;

    .line 470
    const/4 v0, 0x5

    new-array v0, v0, [Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;

    sget-object v6, Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;->UNKNOWN:Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;

    aput-object v6, v0, v1

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;->BOOT_UP:Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;->RE_INSERT:Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;->HOT_SWAP:Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;->REFRESH:Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;

    aput-object v1, v0, v5

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;->$VALUES:[Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 470
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 470
    const-class v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;
    .locals 1

    .line 470
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;->$VALUES:[Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;

    return-object v0
.end method
