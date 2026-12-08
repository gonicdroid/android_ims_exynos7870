.class public final enum Lcom/sec/internal/ims/im/ImDirection;
.super Ljava/lang/Enum;
.source "ImDirection.java"

# interfaces
.implements Lcom/sec/internal/ims/util/IEnumerationWithId;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/im/ImDirection;",
        ">;",
        "Lcom/sec/internal/ims/util/IEnumerationWithId<",
        "Lcom/sec/internal/ims/im/ImDirection;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/im/ImDirection;

.field public static final enum INCOMING:Lcom/sec/internal/ims/im/ImDirection;

.field public static final enum IRRELEVANT:Lcom/sec/internal/ims/im/ImDirection;

.field public static final enum OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

.field private static final map:Lcom/sec/internal/ims/util/ReverseEnumMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sec/internal/ims/util/ReverseEnumMap<",
            "Lcom/sec/internal/ims/im/ImDirection;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final id:I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 25
    new-instance v0, Lcom/sec/internal/ims/im/ImDirection;

    const/4 v1, 0x0

    const-string v2, "INCOMING"

    invoke-direct {v0, v2, v1, v1}, Lcom/sec/internal/ims/im/ImDirection;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/ImDirection;->INCOMING:Lcom/sec/internal/ims/im/ImDirection;

    .line 30
    new-instance v0, Lcom/sec/internal/ims/im/ImDirection;

    const/4 v2, 0x1

    const-string v3, "OUTGOING"

    invoke-direct {v0, v3, v2, v2}, Lcom/sec/internal/ims/im/ImDirection;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    .line 35
    new-instance v0, Lcom/sec/internal/ims/im/ImDirection;

    const/4 v3, 0x2

    const-string v4, "IRRELEVANT"

    invoke-direct {v0, v4, v3, v3}, Lcom/sec/internal/ims/im/ImDirection;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/ImDirection;->IRRELEVANT:Lcom/sec/internal/ims/im/ImDirection;

    .line 21
    const/4 v0, 0x3

    new-array v0, v0, [Lcom/sec/internal/ims/im/ImDirection;

    sget-object v4, Lcom/sec/internal/ims/im/ImDirection;->INCOMING:Lcom/sec/internal/ims/im/ImDirection;

    aput-object v4, v0, v1

    sget-object v1, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImDirection;->IRRELEVANT:Lcom/sec/internal/ims/im/ImDirection;

    aput-object v1, v0, v3

    sput-object v0, Lcom/sec/internal/ims/im/ImDirection;->$VALUES:[Lcom/sec/internal/ims/im/ImDirection;

    .line 39
    new-instance v0, Lcom/sec/internal/ims/util/ReverseEnumMap;

    const-class v1, Lcom/sec/internal/ims/im/ImDirection;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/util/ReverseEnumMap;-><init>(Ljava/lang/Class;)V

    sput-object v0, Lcom/sec/internal/ims/im/ImDirection;->map:Lcom/sec/internal/ims/util/ReverseEnumMap;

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

    .line 42
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 43
    iput p3, p0, Lcom/sec/internal/ims/im/ImDirection;->id:I

    .line 44
    return-void
.end method

.method public static fromId(I)Lcom/sec/internal/ims/im/ImDirection;
    .locals 2
    .param p0, "id"    # I

    .line 57
    sget-object v0, Lcom/sec/internal/ims/im/ImDirection;->map:Lcom/sec/internal/ims/util/ReverseEnumMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/ReverseEnumMap;->get(Ljava/lang/Integer;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImDirection;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImDirection;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 21
    const-class v0, Lcom/sec/internal/ims/im/ImDirection;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImDirection;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/im/ImDirection;
    .locals 1

    .line 21
    sget-object v0, Lcom/sec/internal/ims/im/ImDirection;->$VALUES:[Lcom/sec/internal/ims/im/ImDirection;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/im/ImDirection;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/im/ImDirection;

    return-object v0
.end method


# virtual methods
.method public getFromId(I)Lcom/sec/internal/ims/im/ImDirection;
    .locals 2
    .param p1, "id"    # I

    .line 53
    sget-object v0, Lcom/sec/internal/ims/im/ImDirection;->map:Lcom/sec/internal/ims/util/ReverseEnumMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/ReverseEnumMap;->get(Ljava/lang/Integer;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImDirection;

    return-object v0
.end method

.method public bridge synthetic getFromId(I)Ljava/lang/Enum;
    .locals 0

    .line 21
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImDirection;->getFromId(I)Lcom/sec/internal/ims/im/ImDirection;

    move-result-object p1

    return-object p1
.end method

.method public getId()I
    .locals 1

    .line 48
    iget v0, p0, Lcom/sec/internal/ims/im/ImDirection;->id:I

    return v0
.end method
