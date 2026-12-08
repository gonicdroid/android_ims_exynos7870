.class public final enum Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$UploadStatusFlag;
.super Ljava/lang/Enum;
.source "CloudMessageBufferDBEventSchedulingRule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "UploadStatusFlag"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$UploadStatusFlag;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$UploadStatusFlag;

.field public static final enum FAILURE:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$UploadStatusFlag;

.field public static final enum PENDING:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$UploadStatusFlag;

.field public static final enum SUCCESS:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$UploadStatusFlag;


# instance fields
.field private final mId:I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 143
    new-instance v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$UploadStatusFlag;

    const/4 v1, 0x0

    const-string v2, "FAILURE"

    invoke-direct {v0, v2, v1, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$UploadStatusFlag;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$UploadStatusFlag;->FAILURE:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$UploadStatusFlag;

    .line 144
    new-instance v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$UploadStatusFlag;

    const/4 v2, 0x1

    const-string v3, "SUCCESS"

    invoke-direct {v0, v3, v2, v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$UploadStatusFlag;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$UploadStatusFlag;->SUCCESS:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$UploadStatusFlag;

    .line 145
    new-instance v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$UploadStatusFlag;

    const/4 v3, 0x2

    const-string v4, "PENDING"

    invoke-direct {v0, v4, v3, v3}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$UploadStatusFlag;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$UploadStatusFlag;->PENDING:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$UploadStatusFlag;

    .line 142
    const/4 v0, 0x3

    new-array v0, v0, [Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$UploadStatusFlag;

    sget-object v4, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$UploadStatusFlag;->FAILURE:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$UploadStatusFlag;

    aput-object v4, v0, v1

    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$UploadStatusFlag;->SUCCESS:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$UploadStatusFlag;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$UploadStatusFlag;->PENDING:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$UploadStatusFlag;

    aput-object v1, v0, v3

    sput-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$UploadStatusFlag;->$VALUES:[Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$UploadStatusFlag;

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

    .line 149
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 150
    iput p3, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$UploadStatusFlag;->mId:I

    .line 151
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$UploadStatusFlag;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 142
    const-class v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$UploadStatusFlag;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$UploadStatusFlag;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$UploadStatusFlag;
    .locals 1

    .line 142
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$UploadStatusFlag;->$VALUES:[Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$UploadStatusFlag;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$UploadStatusFlag;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$UploadStatusFlag;

    return-object v0
.end method


# virtual methods
.method public getId()I
    .locals 1

    .line 154
    iget v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$UploadStatusFlag;->mId:I

    return v0
.end method
