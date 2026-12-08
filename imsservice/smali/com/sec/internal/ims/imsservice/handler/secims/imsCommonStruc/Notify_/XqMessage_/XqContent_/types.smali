.class public final Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/XqMessage_/XqContent_/types;
.super Ljava/lang/Object;
.source "types.java"


# static fields
.field public static final STRING:I = 0x4

.field public static final UCHAR:I = 0x1

.field public static final UINT32:I = 0x3

.field public static final USHORT:I = 0x2

.field public static final names:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 12
    const-string v0, "UCHAR"

    const-string v1, "USHORT"

    const-string v2, "UINT32"

    const-string v3, "STRING"

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/XqMessage_/XqContent_/types;->names:[Ljava/lang/String;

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

    .line 14
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/XqMessage_/XqContent_/types;->names:[Ljava/lang/String;

    add-int/lit8 v1, p0, -0x1

    aget-object v0, v0, v1

    return-object v0
.end method
