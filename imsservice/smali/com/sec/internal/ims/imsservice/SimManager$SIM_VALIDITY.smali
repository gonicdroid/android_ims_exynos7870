.class public final enum Lcom/sec/internal/ims/imsservice/SimManager$SIM_VALIDITY;
.super Ljava/lang/Enum;
.source "SimManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/SimManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "SIM_VALIDITY"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/imsservice/SimManager$SIM_VALIDITY;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/imsservice/SimManager$SIM_VALIDITY;

.field public static final enum GBA_NOT_SUPPORTED:Lcom/sec/internal/ims/imsservice/SimManager$SIM_VALIDITY;

.field public static final enum MSISDN_INVALID:Lcom/sec/internal/ims/imsservice/SimManager$SIM_VALIDITY;


# instance fields
.field private mCode:I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 171
    new-instance v0, Lcom/sec/internal/ims/imsservice/SimManager$SIM_VALIDITY;

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v3, "GBA_NOT_SUPPORTED"

    invoke-direct {v0, v3, v1, v2}, Lcom/sec/internal/ims/imsservice/SimManager$SIM_VALIDITY;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/SimManager$SIM_VALIDITY;->GBA_NOT_SUPPORTED:Lcom/sec/internal/ims/imsservice/SimManager$SIM_VALIDITY;

    .line 172
    new-instance v0, Lcom/sec/internal/ims/imsservice/SimManager$SIM_VALIDITY;

    const/4 v3, 0x2

    const-string v4, "MSISDN_INVALID"

    invoke-direct {v0, v4, v2, v3}, Lcom/sec/internal/ims/imsservice/SimManager$SIM_VALIDITY;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/SimManager$SIM_VALIDITY;->MSISDN_INVALID:Lcom/sec/internal/ims/imsservice/SimManager$SIM_VALIDITY;

    .line 169
    new-array v0, v3, [Lcom/sec/internal/ims/imsservice/SimManager$SIM_VALIDITY;

    sget-object v3, Lcom/sec/internal/ims/imsservice/SimManager$SIM_VALIDITY;->GBA_NOT_SUPPORTED:Lcom/sec/internal/ims/imsservice/SimManager$SIM_VALIDITY;

    aput-object v3, v0, v1

    sget-object v1, Lcom/sec/internal/ims/imsservice/SimManager$SIM_VALIDITY;->MSISDN_INVALID:Lcom/sec/internal/ims/imsservice/SimManager$SIM_VALIDITY;

    aput-object v1, v0, v2

    sput-object v0, Lcom/sec/internal/ims/imsservice/SimManager$SIM_VALIDITY;->$VALUES:[Lcom/sec/internal/ims/imsservice/SimManager$SIM_VALIDITY;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .param p3, "code"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 176
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 174
    const/4 p1, 0x0

    iput p1, p0, Lcom/sec/internal/ims/imsservice/SimManager$SIM_VALIDITY;->mCode:I

    .line 177
    iput p3, p0, Lcom/sec/internal/ims/imsservice/SimManager$SIM_VALIDITY;->mCode:I

    .line 178
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/SimManager$SIM_VALIDITY;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 169
    const-class v0, Lcom/sec/internal/ims/imsservice/SimManager$SIM_VALIDITY;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/SimManager$SIM_VALIDITY;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/imsservice/SimManager$SIM_VALIDITY;
    .locals 1

    .line 169
    sget-object v0, Lcom/sec/internal/ims/imsservice/SimManager$SIM_VALIDITY;->$VALUES:[Lcom/sec/internal/ims/imsservice/SimManager$SIM_VALIDITY;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/imsservice/SimManager$SIM_VALIDITY;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/imsservice/SimManager$SIM_VALIDITY;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .locals 1

    .line 181
    iget v0, p0, Lcom/sec/internal/ims/imsservice/SimManager$SIM_VALIDITY;->mCode:I

    return v0
.end method
