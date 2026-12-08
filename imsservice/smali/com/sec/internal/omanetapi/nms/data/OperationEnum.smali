.class public final enum Lcom/sec/internal/omanetapi/nms/data/OperationEnum;
.super Ljava/lang/Enum;
.source "OperationEnum.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/omanetapi/nms/data/OperationEnum;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/omanetapi/nms/data/OperationEnum;

.field public static final enum AddFlag:Lcom/sec/internal/omanetapi/nms/data/OperationEnum;

.field public static final enum RemoveFlag:Lcom/sec/internal/omanetapi/nms/data/OperationEnum;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 4
    new-instance v0, Lcom/sec/internal/omanetapi/nms/data/OperationEnum;

    const/4 v1, 0x0

    const-string v2, "AddFlag"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/omanetapi/nms/data/OperationEnum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/omanetapi/nms/data/OperationEnum;->AddFlag:Lcom/sec/internal/omanetapi/nms/data/OperationEnum;

    new-instance v0, Lcom/sec/internal/omanetapi/nms/data/OperationEnum;

    const/4 v2, 0x1

    const-string v3, "RemoveFlag"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/omanetapi/nms/data/OperationEnum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/omanetapi/nms/data/OperationEnum;->RemoveFlag:Lcom/sec/internal/omanetapi/nms/data/OperationEnum;

    .line 3
    const/4 v0, 0x2

    new-array v0, v0, [Lcom/sec/internal/omanetapi/nms/data/OperationEnum;

    sget-object v3, Lcom/sec/internal/omanetapi/nms/data/OperationEnum;->AddFlag:Lcom/sec/internal/omanetapi/nms/data/OperationEnum;

    aput-object v3, v0, v1

    sget-object v1, Lcom/sec/internal/omanetapi/nms/data/OperationEnum;->RemoveFlag:Lcom/sec/internal/omanetapi/nms/data/OperationEnum;

    aput-object v1, v0, v2

    sput-object v0, Lcom/sec/internal/omanetapi/nms/data/OperationEnum;->$VALUES:[Lcom/sec/internal/omanetapi/nms/data/OperationEnum;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/omanetapi/nms/data/OperationEnum;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 3
    const-class v0, Lcom/sec/internal/omanetapi/nms/data/OperationEnum;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/omanetapi/nms/data/OperationEnum;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/omanetapi/nms/data/OperationEnum;
    .locals 1

    .line 3
    sget-object v0, Lcom/sec/internal/omanetapi/nms/data/OperationEnum;->$VALUES:[Lcom/sec/internal/omanetapi/nms/data/OperationEnum;

    invoke-virtual {v0}, [Lcom/sec/internal/omanetapi/nms/data/OperationEnum;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/omanetapi/nms/data/OperationEnum;

    return-object v0
.end method
