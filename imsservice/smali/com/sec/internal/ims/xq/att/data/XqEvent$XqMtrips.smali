.class public final enum Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;
.super Ljava/lang/Enum;
.source "XqEvent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/xq/att/data/XqEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "XqMtrips"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;

.field public static final enum M01:Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;

.field public static final enum M02:Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;

.field public static final enum M03:Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;

.field public static final enum M04:Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;

.field public static final enum M05:Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;

.field public static final enum M06:Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;

.field public static final enum SPRX:Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;

.field public static final enum SPTX:Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;

.field public static final enum UNDEFINED:Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;


# instance fields
.field private final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 12

    .line 8
    new-instance v0, Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;

    const/4 v1, 0x0

    const-string v2, "UNDEFINED"

    invoke-direct {v0, v2, v1, v1}, Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;->UNDEFINED:Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;

    new-instance v0, Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;

    const/4 v2, 0x1

    const-string v3, "M01"

    invoke-direct {v0, v3, v2, v2}, Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;->M01:Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;

    new-instance v0, Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;

    const/4 v3, 0x2

    const-string v4, "M02"

    invoke-direct {v0, v4, v3, v3}, Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;->M02:Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;

    new-instance v0, Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;

    const/4 v4, 0x3

    const-string v5, "M03"

    invoke-direct {v0, v5, v4, v4}, Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;->M03:Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;

    new-instance v0, Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;

    const/4 v5, 0x4

    const-string v6, "M04"

    invoke-direct {v0, v6, v5, v5}, Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;->M04:Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;

    new-instance v0, Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;

    const/4 v6, 0x5

    const-string v7, "M05"

    invoke-direct {v0, v7, v6, v6}, Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;->M05:Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;

    new-instance v0, Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;

    const/4 v7, 0x6

    const-string v8, "M06"

    invoke-direct {v0, v8, v7, v7}, Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;->M06:Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;

    new-instance v0, Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;

    const/4 v8, 0x7

    const-string v9, "SPTX"

    const/16 v10, 0x64

    invoke-direct {v0, v9, v8, v10}, Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;->SPTX:Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;

    new-instance v0, Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;

    const/16 v9, 0x8

    const-string v10, "SPRX"

    const/16 v11, 0x65

    invoke-direct {v0, v10, v9, v11}, Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;->SPRX:Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;

    .line 7
    const/16 v0, 0x9

    new-array v0, v0, [Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;

    sget-object v10, Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;->UNDEFINED:Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;

    aput-object v10, v0, v1

    sget-object v1, Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;->M01:Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;->M02:Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;->M03:Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;->M04:Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;

    aput-object v1, v0, v5

    sget-object v1, Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;->M05:Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;

    aput-object v1, v0, v6

    sget-object v1, Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;->M06:Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;

    aput-object v1, v0, v7

    sget-object v1, Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;->SPTX:Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;

    aput-object v1, v0, v8

    sget-object v1, Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;->SPRX:Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;

    aput-object v1, v0, v9

    sput-object v0, Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;->$VALUES:[Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;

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

    .line 12
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 13
    iput p3, p0, Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;->value:I

    .line 14
    return-void
.end method

.method public static castToType(I)Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;
    .locals 5
    .param p0, "val"    # I

    .line 17
    invoke-static {}, Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;->values()[Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 18
    .local v3, "i":Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;
    invoke-virtual {v3}, Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;->getValue()I

    move-result v4

    if-ne v4, p0, :cond_0

    .line 19
    return-object v3

    .line 17
    .end local v3    # "i":Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 22
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;->UNDEFINED:Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 7
    const-class v0, Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;
    .locals 1

    .line 7
    sget-object v0, Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;->$VALUES:[Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .locals 1

    .line 26
    iget v0, p0, Lcom/sec/internal/ims/xq/att/data/XqEvent$XqMtrips;->value:I

    return v0
.end method
