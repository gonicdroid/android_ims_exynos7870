.class public final enum Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$FaxDeliveryStatus;
.super Ljava/lang/Enum;
.source "CloudMessageBufferDBEventSchedulingRule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "FaxDeliveryStatus"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$FaxDeliveryStatus;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$FaxDeliveryStatus;

.field public static final enum DELIVERED:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$FaxDeliveryStatus;

.field public static final enum FAILURE:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$FaxDeliveryStatus;

.field public static final enum PENDING:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$FaxDeliveryStatus;


# instance fields
.field private final mId:I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 159
    new-instance v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$FaxDeliveryStatus;

    const/4 v1, 0x0

    const-string v2, "FAILURE"

    invoke-direct {v0, v2, v1, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$FaxDeliveryStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$FaxDeliveryStatus;->FAILURE:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$FaxDeliveryStatus;

    .line 160
    new-instance v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$FaxDeliveryStatus;

    const/4 v2, 0x1

    const-string v3, "DELIVERED"

    invoke-direct {v0, v3, v2, v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$FaxDeliveryStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$FaxDeliveryStatus;->DELIVERED:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$FaxDeliveryStatus;

    .line 161
    new-instance v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$FaxDeliveryStatus;

    const/4 v3, 0x2

    const-string v4, "PENDING"

    invoke-direct {v0, v4, v3, v3}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$FaxDeliveryStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$FaxDeliveryStatus;->PENDING:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$FaxDeliveryStatus;

    .line 158
    const/4 v0, 0x3

    new-array v0, v0, [Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$FaxDeliveryStatus;

    sget-object v4, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$FaxDeliveryStatus;->FAILURE:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$FaxDeliveryStatus;

    aput-object v4, v0, v1

    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$FaxDeliveryStatus;->DELIVERED:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$FaxDeliveryStatus;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$FaxDeliveryStatus;->PENDING:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$FaxDeliveryStatus;

    aput-object v1, v0, v3

    sput-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$FaxDeliveryStatus;->$VALUES:[Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$FaxDeliveryStatus;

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

    .line 165
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 166
    iput p3, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$FaxDeliveryStatus;->mId:I

    .line 167
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$FaxDeliveryStatus;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 158
    const-class v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$FaxDeliveryStatus;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$FaxDeliveryStatus;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$FaxDeliveryStatus;
    .locals 1

    .line 158
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$FaxDeliveryStatus;->$VALUES:[Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$FaxDeliveryStatus;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$FaxDeliveryStatus;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$FaxDeliveryStatus;

    return-object v0
.end method


# virtual methods
.method public getId()I
    .locals 1

    .line 170
    iget v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$FaxDeliveryStatus;->mId:I

    return v0
.end method
