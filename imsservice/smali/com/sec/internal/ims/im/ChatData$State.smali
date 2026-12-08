.class public final enum Lcom/sec/internal/ims/im/ChatData$State;
.super Ljava/lang/Enum;
.source "ChatData.java"

# interfaces
.implements Lcom/sec/internal/ims/util/IEnumerationWithId;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/ChatData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "State"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/im/ChatData$State;",
        ">;",
        "Lcom/sec/internal/ims/util/IEnumerationWithId<",
        "Lcom/sec/internal/ims/im/ChatData$State;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/im/ChatData$State;

.field public static final enum ACTIVE:Lcom/sec/internal/ims/im/ChatData$State;

.field public static final enum CLOSED_BY_USER:Lcom/sec/internal/ims/im/ChatData$State;

.field public static final enum CLOSED_INVOLUNTARILY:Lcom/sec/internal/ims/im/ChatData$State;

.field public static final enum CLOSED_VOLUNTARILY:Lcom/sec/internal/ims/im/ChatData$State;

.field public static final enum INACTIVE:Lcom/sec/internal/ims/im/ChatData$State;

.field public static final enum NONE:Lcom/sec/internal/ims/im/ChatData$State;

.field private static final map:Lcom/sec/internal/ims/util/ReverseEnumMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sec/internal/ims/util/ReverseEnumMap<",
            "Lcom/sec/internal/ims/im/ChatData$State;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final id:I


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 330
    new-instance v0, Lcom/sec/internal/ims/im/ChatData$State;

    const/4 v1, 0x0

    const-string v2, "NONE"

    const/4 v3, -0x1

    invoke-direct {v0, v2, v1, v3}, Lcom/sec/internal/ims/im/ChatData$State;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/ChatData$State;->NONE:Lcom/sec/internal/ims/im/ChatData$State;

    .line 335
    new-instance v0, Lcom/sec/internal/ims/im/ChatData$State;

    const/4 v2, 0x1

    const-string v3, "ACTIVE"

    invoke-direct {v0, v3, v2, v2}, Lcom/sec/internal/ims/im/ChatData$State;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/ChatData$State;->ACTIVE:Lcom/sec/internal/ims/im/ChatData$State;

    .line 340
    new-instance v0, Lcom/sec/internal/ims/im/ChatData$State;

    const/4 v3, 0x2

    const-string v4, "INACTIVE"

    invoke-direct {v0, v4, v3, v1}, Lcom/sec/internal/ims/im/ChatData$State;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/ChatData$State;->INACTIVE:Lcom/sec/internal/ims/im/ChatData$State;

    .line 345
    new-instance v0, Lcom/sec/internal/ims/im/ChatData$State;

    const/4 v4, 0x3

    const-string v5, "CLOSED_BY_USER"

    invoke-direct {v0, v5, v4, v3}, Lcom/sec/internal/ims/im/ChatData$State;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/ChatData$State;->CLOSED_BY_USER:Lcom/sec/internal/ims/im/ChatData$State;

    .line 350
    new-instance v0, Lcom/sec/internal/ims/im/ChatData$State;

    const/4 v5, 0x4

    const-string v6, "CLOSED_INVOLUNTARILY"

    invoke-direct {v0, v6, v5, v4}, Lcom/sec/internal/ims/im/ChatData$State;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/ChatData$State;->CLOSED_INVOLUNTARILY:Lcom/sec/internal/ims/im/ChatData$State;

    .line 355
    new-instance v0, Lcom/sec/internal/ims/im/ChatData$State;

    const/4 v6, 0x5

    const-string v7, "CLOSED_VOLUNTARILY"

    invoke-direct {v0, v7, v6, v5}, Lcom/sec/internal/ims/im/ChatData$State;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/ChatData$State;->CLOSED_VOLUNTARILY:Lcom/sec/internal/ims/im/ChatData$State;

    .line 326
    const/4 v0, 0x6

    new-array v0, v0, [Lcom/sec/internal/ims/im/ChatData$State;

    sget-object v7, Lcom/sec/internal/ims/im/ChatData$State;->NONE:Lcom/sec/internal/ims/im/ChatData$State;

    aput-object v7, v0, v1

    sget-object v1, Lcom/sec/internal/ims/im/ChatData$State;->ACTIVE:Lcom/sec/internal/ims/im/ChatData$State;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ChatData$State;->INACTIVE:Lcom/sec/internal/ims/im/ChatData$State;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/im/ChatData$State;->CLOSED_BY_USER:Lcom/sec/internal/ims/im/ChatData$State;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/im/ChatData$State;->CLOSED_INVOLUNTARILY:Lcom/sec/internal/ims/im/ChatData$State;

    aput-object v1, v0, v5

    sget-object v1, Lcom/sec/internal/ims/im/ChatData$State;->CLOSED_VOLUNTARILY:Lcom/sec/internal/ims/im/ChatData$State;

    aput-object v1, v0, v6

    sput-object v0, Lcom/sec/internal/ims/im/ChatData$State;->$VALUES:[Lcom/sec/internal/ims/im/ChatData$State;

    .line 357
    new-instance v0, Lcom/sec/internal/ims/util/ReverseEnumMap;

    const-class v1, Lcom/sec/internal/ims/im/ChatData$State;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/util/ReverseEnumMap;-><init>(Ljava/lang/Class;)V

    sput-object v0, Lcom/sec/internal/ims/im/ChatData$State;->map:Lcom/sec/internal/ims/util/ReverseEnumMap;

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

    .line 361
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 362
    iput p3, p0, Lcom/sec/internal/ims/im/ChatData$State;->id:I

    .line 363
    return-void
.end method

.method public static fromId(I)Lcom/sec/internal/ims/im/ChatData$State;
    .locals 3
    .param p0, "id"    # I

    .line 376
    sget-object v0, Lcom/sec/internal/ims/im/ChatData$State;->CLOSED_BY_USER:Lcom/sec/internal/ims/im/ChatData$State;

    .line 378
    .local v0, "state":Lcom/sec/internal/ims/im/ChatData$State;
    :try_start_0
    sget-object v1, Lcom/sec/internal/ims/im/ChatData$State;->map:Lcom/sec/internal/ims/util/ReverseEnumMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/ReverseEnumMap;->get(Ljava/lang/Integer;)Ljava/lang/Enum;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/ChatData$State;
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v1

    .line 381
    goto :goto_0

    .line 379
    :catch_0
    move-exception v1

    .line 380
    .local v1, "e":Ljava/lang/IllegalArgumentException;
    invoke-virtual {v1}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    .line 382
    .end local v1    # "e":Ljava/lang/IllegalArgumentException;
    :goto_0
    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/im/ChatData$State;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 326
    const-class v0, Lcom/sec/internal/ims/im/ChatData$State;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ChatData$State;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/im/ChatData$State;
    .locals 1

    .line 326
    sget-object v0, Lcom/sec/internal/ims/im/ChatData$State;->$VALUES:[Lcom/sec/internal/ims/im/ChatData$State;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/im/ChatData$State;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/im/ChatData$State;

    return-object v0
.end method


# virtual methods
.method public getFromId(I)Lcom/sec/internal/ims/im/ChatData$State;
    .locals 1
    .param p1, "id"    # I

    .line 372
    invoke-static {p1}, Lcom/sec/internal/ims/im/ChatData$State;->fromId(I)Lcom/sec/internal/ims/im/ChatData$State;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getFromId(I)Ljava/lang/Enum;
    .locals 0

    .line 326
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ChatData$State;->getFromId(I)Lcom/sec/internal/ims/im/ChatData$State;

    move-result-object p1

    return-object p1
.end method

.method public getId()I
    .locals 1

    .line 367
    iget v0, p0, Lcom/sec/internal/ims/im/ChatData$State;->id:I

    return v0
.end method
