.class public final enum Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;
.super Ljava/lang/Enum;
.source "WorkflowBase.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/config/workflow/WorkflowBase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "OpMode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

.field public static final enum ACTIVE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

.field public static final enum DISABLE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

.field public static final enum DISABLED_TERMS_AND_CONDIDIONTS_REJECTED:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

.field public static final enum DISABLE_BY_RCS_DISABLED_STATE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

.field public static final enum DISABLE_PERMANENTLY:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

.field public static final enum DISABLE_PERMANENTLY_BY_RCS_DISABLED_STATE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

.field public static final enum DISABLE_RCS_BY_USER:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

.field public static final enum DISABLE_TEMPORARY:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

.field public static final enum DORMANT:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

.field public static final enum DORMANT_BY_RCS_DISABLED_STATE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

.field public static final enum ENABLE_RCS_BY_USER:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

.field public static final enum NONE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

.field public static final enum TURNEDOFF_BY_RCS_DISABLED_STATE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;


# instance fields
.field mValue:I


# direct methods
.method static constructor <clinit>()V
    .locals 16

    .line 433
    new-instance v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    const/4 v1, 0x1

    const/4 v2, 0x0

    const-string v3, "ACTIVE"

    invoke-direct {v0, v3, v2, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->ACTIVE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    .line 434
    new-instance v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    const-string v3, "DISABLE_TEMPORARY"

    invoke-direct {v0, v3, v1, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_TEMPORARY:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    .line 435
    new-instance v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    const/4 v3, 0x2

    const-string v4, "DISABLE_PERMANENTLY"

    const/4 v5, -0x1

    invoke-direct {v0, v4, v3, v5}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_PERMANENTLY:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    .line 436
    new-instance v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    const/4 v4, 0x3

    const-string v5, "DISABLE"

    const/4 v6, -0x2

    invoke-direct {v0, v5, v4, v6}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    .line 437
    new-instance v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    const/4 v5, 0x4

    const-string v6, "DORMANT"

    const/4 v7, -0x3

    invoke-direct {v0, v6, v5, v7}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DORMANT:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    .line 438
    new-instance v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    const/4 v6, 0x5

    const-string v7, "DISABLE_RCS_BY_USER"

    const/4 v8, -0x4

    invoke-direct {v0, v7, v6, v8}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_RCS_BY_USER:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    .line 439
    new-instance v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    const/4 v7, 0x6

    const-string v8, "ENABLE_RCS_BY_USER"

    const/4 v9, -0x5

    invoke-direct {v0, v8, v7, v9}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->ENABLE_RCS_BY_USER:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    .line 440
    new-instance v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    const/4 v8, 0x7

    const-string v9, "DISABLE_PERMANENTLY_BY_RCS_DISABLED_STATE"

    const/4 v10, -0x6

    invoke-direct {v0, v9, v8, v10}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_PERMANENTLY_BY_RCS_DISABLED_STATE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    .line 441
    new-instance v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    const/16 v9, 0x8

    const-string v10, "DISABLE_BY_RCS_DISABLED_STATE"

    const/4 v11, -0x7

    invoke-direct {v0, v10, v9, v11}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_BY_RCS_DISABLED_STATE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    .line 442
    new-instance v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    const/16 v10, 0x9

    const-string v11, "DORMANT_BY_RCS_DISABLED_STATE"

    const/4 v12, -0x8

    invoke-direct {v0, v11, v10, v12}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DORMANT_BY_RCS_DISABLED_STATE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    .line 443
    new-instance v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    const/16 v11, 0xa

    const-string v12, "TURNEDOFF_BY_RCS_DISABLED_STATE"

    const/16 v13, -0x9

    invoke-direct {v0, v12, v11, v13}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->TURNEDOFF_BY_RCS_DISABLED_STATE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    .line 444
    new-instance v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    const/16 v12, 0xb

    const-string v13, "DISABLED_TERMS_AND_CONDIDIONTS_REJECTED"

    const/16 v14, -0xa

    invoke-direct {v0, v13, v12, v14}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLED_TERMS_AND_CONDIDIONTS_REJECTED:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    .line 445
    new-instance v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    const/16 v13, 0xc

    const-string v14, "NONE"

    const/16 v15, -0xb

    invoke-direct {v0, v14, v13, v15}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->NONE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    .line 432
    const/16 v0, 0xd

    new-array v0, v0, [Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    sget-object v14, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->ACTIVE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    aput-object v14, v0, v2

    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_TEMPORARY:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    aput-object v2, v0, v1

    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_PERMANENTLY:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DORMANT:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    aput-object v1, v0, v5

    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_RCS_BY_USER:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    aput-object v1, v0, v6

    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->ENABLE_RCS_BY_USER:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    aput-object v1, v0, v7

    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_PERMANENTLY_BY_RCS_DISABLED_STATE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    aput-object v1, v0, v8

    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_BY_RCS_DISABLED_STATE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    aput-object v1, v0, v9

    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DORMANT_BY_RCS_DISABLED_STATE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    aput-object v1, v0, v10

    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->TURNEDOFF_BY_RCS_DISABLED_STATE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    aput-object v1, v0, v11

    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLED_TERMS_AND_CONDIDIONTS_REJECTED:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    aput-object v1, v0, v12

    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->NONE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    aput-object v1, v0, v13

    sput-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->$VALUES:[Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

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

    .line 449
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 450
    iput p3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->mValue:I

    .line 451
    return-void
.end method

.method public static varargs fromValueOfSubset(Ljava/lang/String;[Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;)Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;
    .locals 2
    .param p0, "value"    # Ljava/lang/String;
    .param p1, "modes"    # [Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    .line 476
    invoke-static {p1}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/sec/internal/ims/config/workflow/-$$Lambda$WorkflowBase$OpMode$NgPHco2dYbqytLJxZYIMnUjj9OU;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/config/workflow/-$$Lambda$WorkflowBase$OpMode$NgPHco2dYbqytLJxZYIMnUjj9OU;-><init>(Ljava/lang/String;)V

    .line 477
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 478
    invoke-interface {v0}, Ljava/util/stream/Stream;->findAny()Ljava/util/Optional;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->NONE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    .line 476
    return-object v0
.end method

.method static synthetic lambda$fromValueOfSubset$1(Ljava/lang/String;Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;)Z
    .locals 1
    .param p0, "value"    # Ljava/lang/String;
    .param p1, "v"    # Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    .line 477
    iget v0, p1, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->mValue:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    return v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 432
    const-class v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;
    .locals 1

    .line 432
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->$VALUES:[Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    return-object v0
.end method


# virtual methods
.method public varargs isOneOf([Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;)Z
    .locals 2
    .param p1, "opmodes"    # [Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    .line 464
    invoke-static {p1}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/sec/internal/ims/config/workflow/-$$Lambda$WorkflowBase$OpMode$wy0RSg0m8ycnaGYerkbW16sp1Bo;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/config/workflow/-$$Lambda$WorkflowBase$OpMode$wy0RSg0m8ycnaGYerkbW16sp1Bo;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;)V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public synthetic lambda$isOneOf$0$WorkflowBase$OpMode(Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;)Z
    .locals 1
    .param p1, "x"    # Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    .line 464
    if-ne p1, p0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method value()I
    .locals 1

    .line 454
    iget v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->mValue:I

    return v0
.end method
