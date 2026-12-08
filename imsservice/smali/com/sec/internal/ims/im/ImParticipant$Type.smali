.class public final enum Lcom/sec/internal/ims/im/ImParticipant$Type;
.super Ljava/lang/Enum;
.source "ImParticipant.java"

# interfaces
.implements Lcom/sec/internal/ims/util/IEnumerationWithId;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/ImParticipant;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Type"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/im/ImParticipant$Type;",
        ">;",
        "Lcom/sec/internal/ims/util/IEnumerationWithId<",
        "Lcom/sec/internal/ims/im/ImParticipant$Type;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/im/ImParticipant$Type;

.field public static final enum CHAIRMAN:Lcom/sec/internal/ims/im/ImParticipant$Type;

.field public static final enum INITIATOR:Lcom/sec/internal/ims/im/ImParticipant$Type;

.field public static final enum REGULAR:Lcom/sec/internal/ims/im/ImParticipant$Type;

.field private static final map:Lcom/sec/internal/ims/util/ReverseEnumMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sec/internal/ims/util/ReverseEnumMap<",
            "Lcom/sec/internal/ims/im/ImParticipant$Type;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final id:I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 111
    new-instance v0, Lcom/sec/internal/ims/im/ImParticipant$Type;

    const/4 v1, 0x0

    const-string v2, "REGULAR"

    invoke-direct {v0, v2, v1, v1}, Lcom/sec/internal/ims/im/ImParticipant$Type;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/ImParticipant$Type;->REGULAR:Lcom/sec/internal/ims/im/ImParticipant$Type;

    .line 116
    new-instance v0, Lcom/sec/internal/ims/im/ImParticipant$Type;

    const/4 v2, 0x1

    const-string v3, "INITIATOR"

    invoke-direct {v0, v3, v2, v2}, Lcom/sec/internal/ims/im/ImParticipant$Type;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/ImParticipant$Type;->INITIATOR:Lcom/sec/internal/ims/im/ImParticipant$Type;

    .line 122
    new-instance v0, Lcom/sec/internal/ims/im/ImParticipant$Type;

    const/4 v3, 0x2

    const-string v4, "CHAIRMAN"

    invoke-direct {v0, v4, v3, v3}, Lcom/sec/internal/ims/im/ImParticipant$Type;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/ImParticipant$Type;->CHAIRMAN:Lcom/sec/internal/ims/im/ImParticipant$Type;

    .line 107
    const/4 v0, 0x3

    new-array v0, v0, [Lcom/sec/internal/ims/im/ImParticipant$Type;

    sget-object v4, Lcom/sec/internal/ims/im/ImParticipant$Type;->REGULAR:Lcom/sec/internal/ims/im/ImParticipant$Type;

    aput-object v4, v0, v1

    sget-object v1, Lcom/sec/internal/ims/im/ImParticipant$Type;->INITIATOR:Lcom/sec/internal/ims/im/ImParticipant$Type;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImParticipant$Type;->CHAIRMAN:Lcom/sec/internal/ims/im/ImParticipant$Type;

    aput-object v1, v0, v3

    sput-object v0, Lcom/sec/internal/ims/im/ImParticipant$Type;->$VALUES:[Lcom/sec/internal/ims/im/ImParticipant$Type;

    .line 125
    new-instance v0, Lcom/sec/internal/ims/util/ReverseEnumMap;

    const-class v1, Lcom/sec/internal/ims/im/ImParticipant$Type;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/util/ReverseEnumMap;-><init>(Ljava/lang/Class;)V

    sput-object v0, Lcom/sec/internal/ims/im/ImParticipant$Type;->map:Lcom/sec/internal/ims/util/ReverseEnumMap;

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

    .line 127
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 128
    iput p3, p0, Lcom/sec/internal/ims/im/ImParticipant$Type;->id:I

    .line 129
    return-void
.end method

.method public static fromId(I)Lcom/sec/internal/ims/im/ImParticipant$Type;
    .locals 2
    .param p0, "id"    # I

    .line 142
    sget-object v0, Lcom/sec/internal/ims/im/ImParticipant$Type;->map:Lcom/sec/internal/ims/util/ReverseEnumMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/ReverseEnumMap;->get(Ljava/lang/Integer;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImParticipant$Type;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImParticipant$Type;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 107
    const-class v0, Lcom/sec/internal/ims/im/ImParticipant$Type;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImParticipant$Type;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/im/ImParticipant$Type;
    .locals 1

    .line 107
    sget-object v0, Lcom/sec/internal/ims/im/ImParticipant$Type;->$VALUES:[Lcom/sec/internal/ims/im/ImParticipant$Type;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/im/ImParticipant$Type;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/im/ImParticipant$Type;

    return-object v0
.end method


# virtual methods
.method public getFromId(I)Lcom/sec/internal/ims/im/ImParticipant$Type;
    .locals 2
    .param p1, "id"    # I

    .line 138
    sget-object v0, Lcom/sec/internal/ims/im/ImParticipant$Type;->map:Lcom/sec/internal/ims/util/ReverseEnumMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/ReverseEnumMap;->get(Ljava/lang/Integer;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImParticipant$Type;

    return-object v0
.end method

.method public bridge synthetic getFromId(I)Ljava/lang/Enum;
    .locals 0

    .line 107
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImParticipant$Type;->getFromId(I)Lcom/sec/internal/ims/im/ImParticipant$Type;

    move-result-object p1

    return-object p1
.end method

.method public getId()I
    .locals 1

    .line 133
    iget v0, p0, Lcom/sec/internal/ims/im/ImParticipant$Type;->id:I

    return v0
.end method
