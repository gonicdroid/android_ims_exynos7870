.class public final enum Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;
.super Ljava/lang/Enum;
.source "SearchTypeEnum.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;

.field public static final enum AllTextAttributes:Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;

.field public static final enum Attribute:Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;

.field public static final enum CreatedObjects:Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;

.field public static final enum Date:Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;

.field public static final enum Flag:Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;

.field public static final enum PresetSearch:Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;

.field public static final enum VanishedObjects:Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;

.field public static final enum WholeWord:Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;


# direct methods
.method static constructor <clinit>()V
    .locals 10

    .line 4
    new-instance v0, Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;

    const/4 v1, 0x0

    const-string v2, "Date"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;->Date:Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;

    new-instance v0, Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;

    const/4 v2, 0x1

    const-string v3, "Attribute"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;->Attribute:Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;

    new-instance v0, Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;

    const/4 v3, 0x2

    const-string v4, "AllTextAttributes"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;->AllTextAttributes:Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;

    new-instance v0, Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;

    const/4 v4, 0x3

    const-string v5, "Flag"

    invoke-direct {v0, v5, v4}, Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;->Flag:Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;

    new-instance v0, Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;

    const/4 v5, 0x4

    const-string v6, "WholeWord"

    invoke-direct {v0, v6, v5}, Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;->WholeWord:Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;

    new-instance v0, Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;

    const/4 v6, 0x5

    const-string v7, "VanishedObjects"

    invoke-direct {v0, v7, v6}, Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;->VanishedObjects:Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;

    new-instance v0, Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;

    const/4 v7, 0x6

    const-string v8, "CreatedObjects"

    invoke-direct {v0, v8, v7}, Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;->CreatedObjects:Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;

    new-instance v0, Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;

    const/4 v8, 0x7

    const-string v9, "PresetSearch"

    invoke-direct {v0, v9, v8}, Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;->PresetSearch:Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;

    .line 3
    const/16 v0, 0x8

    new-array v0, v0, [Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;

    sget-object v9, Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;->Date:Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;

    aput-object v9, v0, v1

    sget-object v1, Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;->Attribute:Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;->AllTextAttributes:Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;->Flag:Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;->WholeWord:Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;

    aput-object v1, v0, v5

    sget-object v1, Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;->VanishedObjects:Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;

    aput-object v1, v0, v6

    sget-object v1, Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;->CreatedObjects:Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;

    aput-object v1, v0, v7

    sget-object v1, Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;->PresetSearch:Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;

    aput-object v1, v0, v8

    sput-object v0, Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;->$VALUES:[Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;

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

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 3
    const-class v0, Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;
    .locals 1

    .line 3
    sget-object v0, Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;->$VALUES:[Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;

    invoke-virtual {v0}, [Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/omanetapi/nms/data/SearchTypeEnum;

    return-object v0
.end method
