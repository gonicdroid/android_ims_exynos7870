.class public final enum Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;
.super Ljava/lang/Enum;
.source "CloudMessageBufferDBEventSchedulingRule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "CloudResponseFlag"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;

.field public static final enum Inserted:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;

.field public static final enum SetDelete:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;

.field public static final enum SetRead:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 54
    new-instance v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;

    const/4 v1, 0x0

    const-string v2, "Inserted"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;->Inserted:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;

    .line 55
    new-instance v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;

    const/4 v2, 0x1

    const-string v3, "SetRead"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;->SetRead:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;

    .line 56
    new-instance v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;

    const/4 v3, 0x2

    const-string v4, "SetDelete"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;->SetDelete:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;

    .line 53
    const/4 v0, 0x3

    new-array v0, v0, [Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;

    sget-object v4, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;->Inserted:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;

    aput-object v4, v0, v1

    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;->SetRead:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;->SetDelete:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;

    aput-object v1, v0, v3

    sput-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;->$VALUES:[Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 53
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 53
    const-class v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;
    .locals 1

    .line 53
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;->$VALUES:[Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;

    return-object v0
.end method
