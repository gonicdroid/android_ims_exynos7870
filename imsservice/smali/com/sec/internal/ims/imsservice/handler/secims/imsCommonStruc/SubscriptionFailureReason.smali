.class public final Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/SubscriptionFailureReason;
.super Ljava/lang/Object;
.source "SubscriptionFailureReason.java"


# static fields
.field public static final DEACTIVATED:I = 0x1

.field public static final GIVEUP:I = 0x5

.field public static final NORESOURCE:I = 0x6

.field public static final PROBATION:I = 0x2

.field public static final REJECTED:I = 0x3

.field public static final TIMEOUT:I = 0x4

.field public static final names:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 14
    const-string v0, "DEACTIVATED"

    const-string v1, "PROBATION"

    const-string v2, "REJECTED"

    const-string v3, "TIMEOUT"

    const-string v4, "GIVEUP"

    const-string v5, "NORESOURCE"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/SubscriptionFailureReason;->names:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static name(I)Ljava/lang/String;
    .locals 2
    .param p0, "e"    # I

    .line 16
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/SubscriptionFailureReason;->names:[Ljava/lang/String;

    add-int/lit8 v1, p0, -0x1

    aget-object v0, v0, v1

    return-object v0
.end method
