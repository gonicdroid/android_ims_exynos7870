.class public final enum Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;
.super Ljava/lang/Enum;
.source "CloudMessageBufferDBEventSchedulingRule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "PayloadEncoding"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;

.field public static final enum Base64:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;

.field public static final enum None:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;


# instance fields
.field private final mId:I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 21
    new-instance v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;

    const/4 v1, 0x0

    const-string v2, "None"

    invoke-direct {v0, v2, v1, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;->None:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;

    .line 22
    new-instance v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;

    const/4 v2, 0x1

    const-string v3, "Base64"

    invoke-direct {v0, v3, v2, v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;->Base64:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;

    .line 20
    const/4 v0, 0x2

    new-array v0, v0, [Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;

    sget-object v3, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;->None:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;

    aput-object v3, v0, v1

    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;->Base64:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;

    aput-object v1, v0, v2

    sput-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;->$VALUES:[Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .param p3, "id"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 26
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 27
    iput p3, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;->mId:I

    .line 28
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 20
    const-class v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;
    .locals 1

    .line 20
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;->$VALUES:[Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;

    return-object v0
.end method


# virtual methods
.method public getId()I
    .locals 1

    .line 31
    iget v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;->mId:I

    return v0
.end method
