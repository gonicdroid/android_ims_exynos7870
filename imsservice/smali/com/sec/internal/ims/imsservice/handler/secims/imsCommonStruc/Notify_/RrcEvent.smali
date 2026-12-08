.class public final Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RrcEvent;
.super Ljava/lang/Object;
.source "RrcEvent.java"


# static fields
.field public static final REJECTED:I = 0x1

.field public static final TIMER_EXPIRED:I = 0x2

.field public static final names:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 10
    const-string v0, "REJECTED"

    const-string v1, "TIMER_EXPIRED"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RrcEvent;->names:[Ljava/lang/String;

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

    .line 12
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RrcEvent;->names:[Ljava/lang/String;

    add-int/lit8 v1, p0, -0x1

    aget-object v0, v0, v1

    return-object v0
.end method
