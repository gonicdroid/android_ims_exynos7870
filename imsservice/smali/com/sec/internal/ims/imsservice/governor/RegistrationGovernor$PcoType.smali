.class public final enum Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;
.super Ljava/lang/Enum;
.source "RegistrationGovernor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "PcoType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

.field public static final enum PCO_AWAITING:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

.field public static final enum PCO_DEFAULT:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

.field public static final enum PCO_POSTPAY:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

.field public static final enum PCO_RATE_THROTTLING:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

.field public static final enum PCO_RESTRICTED_ACCESS:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

.field public static final enum PCO_SELF_ACTIVATION:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

.field public static final enum PCO_ZERO_BALANCE:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;


# instance fields
.field private mType:I


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 57
    new-instance v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

    const/4 v1, 0x0

    const-string v2, "PCO_DEFAULT"

    const/4 v3, -0x2

    invoke-direct {v0, v2, v1, v3}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;->PCO_DEFAULT:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

    .line 58
    new-instance v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

    const/4 v2, 0x1

    const-string v3, "PCO_AWAITING"

    const/4 v4, -0x1

    invoke-direct {v0, v3, v2, v4}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;->PCO_AWAITING:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

    .line 61
    new-instance v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

    const/4 v3, 0x2

    const-string v4, "PCO_POSTPAY"

    invoke-direct {v0, v4, v3, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;->PCO_POSTPAY:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

    .line 62
    new-instance v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

    const/4 v4, 0x3

    const-string v5, "PCO_RESTRICTED_ACCESS"

    invoke-direct {v0, v5, v4, v3}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;->PCO_RESTRICTED_ACCESS:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

    .line 63
    new-instance v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

    const/4 v5, 0x4

    const-string v6, "PCO_ZERO_BALANCE"

    invoke-direct {v0, v6, v5, v4}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;->PCO_ZERO_BALANCE:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

    .line 64
    new-instance v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

    const/4 v6, 0x5

    const-string v7, "PCO_RATE_THROTTLING"

    invoke-direct {v0, v7, v6, v5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;->PCO_RATE_THROTTLING:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

    .line 65
    new-instance v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

    const/4 v7, 0x6

    const-string v8, "PCO_SELF_ACTIVATION"

    invoke-direct {v0, v8, v7, v6}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;->PCO_SELF_ACTIVATION:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

    .line 55
    const/4 v0, 0x7

    new-array v0, v0, [Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

    sget-object v8, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;->PCO_DEFAULT:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

    aput-object v8, v0, v1

    sget-object v1, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;->PCO_AWAITING:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;->PCO_POSTPAY:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;->PCO_RESTRICTED_ACCESS:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;->PCO_ZERO_BALANCE:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

    aput-object v1, v0, v5

    sget-object v1, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;->PCO_RATE_THROTTLING:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

    aput-object v1, v0, v6

    sget-object v1, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;->PCO_SELF_ACTIVATION:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

    aput-object v1, v0, v7

    sput-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;->$VALUES:[Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .param p3, "pcoType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 69
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 67
    const/4 p1, -0x1

    iput p1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;->mType:I

    .line 70
    iput p3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;->mType:I

    .line 71
    return-void
.end method

.method public static fromType(I)Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;
    .locals 5
    .param p0, "pcoType"    # I

    .line 74
    invoke-static {}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;->values()[Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 75
    .local v3, "t":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;
    iget v4, v3, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;->mType:I

    if-ne v4, p0, :cond_0

    .line 76
    return-object v3

    .line 74
    .end local v3    # "t":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 79
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;->PCO_DEFAULT:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 55
    const-class v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;
    .locals 1

    .line 55
    sget-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;->$VALUES:[Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

    return-object v0
.end method
