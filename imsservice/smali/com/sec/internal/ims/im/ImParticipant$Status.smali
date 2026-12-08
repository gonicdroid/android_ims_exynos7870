.class public final enum Lcom/sec/internal/ims/im/ImParticipant$Status;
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
    name = "Status"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/im/ImParticipant$Status;",
        ">;",
        "Lcom/sec/internal/ims/util/IEnumerationWithId<",
        "Lcom/sec/internal/ims/im/ImParticipant$Status;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/im/ImParticipant$Status;

.field public static final enum ACCEPTED:Lcom/sec/internal/ims/im/ImParticipant$Status;

.field public static final enum DECLINED:Lcom/sec/internal/ims/im/ImParticipant$Status;

.field public static final enum FAILED:Lcom/sec/internal/ims/im/ImParticipant$Status;

.field public static final enum GONE:Lcom/sec/internal/ims/im/ImParticipant$Status;

.field public static final enum INITIAL:Lcom/sec/internal/ims/im/ImParticipant$Status;

.field public static final enum INVITED:Lcom/sec/internal/ims/im/ImParticipant$Status;

.field public static final enum PENDING:Lcom/sec/internal/ims/im/ImParticipant$Status;

.field public static final enum TIMEOUT:Lcom/sec/internal/ims/im/ImParticipant$Status;

.field public static final enum TO_INVITE:Lcom/sec/internal/ims/im/ImParticipant$Status;

.field private static final map:Lcom/sec/internal/ims/util/ReverseEnumMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sec/internal/ims/util/ReverseEnumMap<",
            "Lcom/sec/internal/ims/im/ImParticipant$Status;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final id:I


# direct methods
.method static constructor <clinit>()V
    .locals 11

    .line 153
    new-instance v0, Lcom/sec/internal/ims/im/ImParticipant$Status;

    const/4 v1, 0x0

    const-string v2, "INITIAL"

    invoke-direct {v0, v2, v1, v1}, Lcom/sec/internal/ims/im/ImParticipant$Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/ImParticipant$Status;->INITIAL:Lcom/sec/internal/ims/im/ImParticipant$Status;

    .line 158
    new-instance v0, Lcom/sec/internal/ims/im/ImParticipant$Status;

    const/4 v2, 0x1

    const-string v3, "INVITED"

    invoke-direct {v0, v3, v2, v2}, Lcom/sec/internal/ims/im/ImParticipant$Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/ImParticipant$Status;->INVITED:Lcom/sec/internal/ims/im/ImParticipant$Status;

    .line 163
    new-instance v0, Lcom/sec/internal/ims/im/ImParticipant$Status;

    const/4 v3, 0x2

    const-string v4, "ACCEPTED"

    invoke-direct {v0, v4, v3, v3}, Lcom/sec/internal/ims/im/ImParticipant$Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/ImParticipant$Status;->ACCEPTED:Lcom/sec/internal/ims/im/ImParticipant$Status;

    .line 168
    new-instance v0, Lcom/sec/internal/ims/im/ImParticipant$Status;

    const/4 v4, 0x3

    const-string v5, "DECLINED"

    invoke-direct {v0, v5, v4, v4}, Lcom/sec/internal/ims/im/ImParticipant$Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/ImParticipant$Status;->DECLINED:Lcom/sec/internal/ims/im/ImParticipant$Status;

    .line 173
    new-instance v0, Lcom/sec/internal/ims/im/ImParticipant$Status;

    const/4 v5, 0x4

    const-string v6, "TIMEOUT"

    invoke-direct {v0, v6, v5, v5}, Lcom/sec/internal/ims/im/ImParticipant$Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/ImParticipant$Status;->TIMEOUT:Lcom/sec/internal/ims/im/ImParticipant$Status;

    .line 178
    new-instance v0, Lcom/sec/internal/ims/im/ImParticipant$Status;

    const/4 v6, 0x5

    const-string v7, "GONE"

    invoke-direct {v0, v7, v6, v6}, Lcom/sec/internal/ims/im/ImParticipant$Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/ImParticipant$Status;->GONE:Lcom/sec/internal/ims/im/ImParticipant$Status;

    .line 183
    new-instance v0, Lcom/sec/internal/ims/im/ImParticipant$Status;

    const/4 v7, 0x6

    const-string v8, "TO_INVITE"

    invoke-direct {v0, v8, v7, v7}, Lcom/sec/internal/ims/im/ImParticipant$Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/ImParticipant$Status;->TO_INVITE:Lcom/sec/internal/ims/im/ImParticipant$Status;

    .line 188
    new-instance v0, Lcom/sec/internal/ims/im/ImParticipant$Status;

    const/4 v8, 0x7

    const-string v9, "FAILED"

    invoke-direct {v0, v9, v8, v8}, Lcom/sec/internal/ims/im/ImParticipant$Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/ImParticipant$Status;->FAILED:Lcom/sec/internal/ims/im/ImParticipant$Status;

    .line 193
    new-instance v0, Lcom/sec/internal/ims/im/ImParticipant$Status;

    const/16 v9, 0x8

    const-string v10, "PENDING"

    invoke-direct {v0, v10, v9, v9}, Lcom/sec/internal/ims/im/ImParticipant$Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/ImParticipant$Status;->PENDING:Lcom/sec/internal/ims/im/ImParticipant$Status;

    .line 149
    const/16 v0, 0x9

    new-array v0, v0, [Lcom/sec/internal/ims/im/ImParticipant$Status;

    sget-object v10, Lcom/sec/internal/ims/im/ImParticipant$Status;->INITIAL:Lcom/sec/internal/ims/im/ImParticipant$Status;

    aput-object v10, v0, v1

    sget-object v1, Lcom/sec/internal/ims/im/ImParticipant$Status;->INVITED:Lcom/sec/internal/ims/im/ImParticipant$Status;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImParticipant$Status;->ACCEPTED:Lcom/sec/internal/ims/im/ImParticipant$Status;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/im/ImParticipant$Status;->DECLINED:Lcom/sec/internal/ims/im/ImParticipant$Status;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/im/ImParticipant$Status;->TIMEOUT:Lcom/sec/internal/ims/im/ImParticipant$Status;

    aput-object v1, v0, v5

    sget-object v1, Lcom/sec/internal/ims/im/ImParticipant$Status;->GONE:Lcom/sec/internal/ims/im/ImParticipant$Status;

    aput-object v1, v0, v6

    sget-object v1, Lcom/sec/internal/ims/im/ImParticipant$Status;->TO_INVITE:Lcom/sec/internal/ims/im/ImParticipant$Status;

    aput-object v1, v0, v7

    sget-object v1, Lcom/sec/internal/ims/im/ImParticipant$Status;->FAILED:Lcom/sec/internal/ims/im/ImParticipant$Status;

    aput-object v1, v0, v8

    sget-object v1, Lcom/sec/internal/ims/im/ImParticipant$Status;->PENDING:Lcom/sec/internal/ims/im/ImParticipant$Status;

    aput-object v1, v0, v9

    sput-object v0, Lcom/sec/internal/ims/im/ImParticipant$Status;->$VALUES:[Lcom/sec/internal/ims/im/ImParticipant$Status;

    .line 196
    new-instance v0, Lcom/sec/internal/ims/util/ReverseEnumMap;

    const-class v1, Lcom/sec/internal/ims/im/ImParticipant$Status;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/util/ReverseEnumMap;-><init>(Ljava/lang/Class;)V

    sput-object v0, Lcom/sec/internal/ims/im/ImParticipant$Status;->map:Lcom/sec/internal/ims/util/ReverseEnumMap;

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

    .line 198
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 199
    iput p3, p0, Lcom/sec/internal/ims/im/ImParticipant$Status;->id:I

    .line 200
    return-void
.end method

.method public static fromId(I)Lcom/sec/internal/ims/im/ImParticipant$Status;
    .locals 2
    .param p0, "id"    # I

    .line 213
    sget-object v0, Lcom/sec/internal/ims/im/ImParticipant$Status;->map:Lcom/sec/internal/ims/util/ReverseEnumMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/ReverseEnumMap;->get(Ljava/lang/Integer;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImParticipant$Status;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImParticipant$Status;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 149
    const-class v0, Lcom/sec/internal/ims/im/ImParticipant$Status;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImParticipant$Status;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/im/ImParticipant$Status;
    .locals 1

    .line 149
    sget-object v0, Lcom/sec/internal/ims/im/ImParticipant$Status;->$VALUES:[Lcom/sec/internal/ims/im/ImParticipant$Status;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/im/ImParticipant$Status;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/im/ImParticipant$Status;

    return-object v0
.end method


# virtual methods
.method public getFromId(I)Lcom/sec/internal/ims/im/ImParticipant$Status;
    .locals 2
    .param p1, "id"    # I

    .line 209
    sget-object v0, Lcom/sec/internal/ims/im/ImParticipant$Status;->map:Lcom/sec/internal/ims/util/ReverseEnumMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/ReverseEnumMap;->get(Ljava/lang/Integer;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImParticipant$Status;

    return-object v0
.end method

.method public bridge synthetic getFromId(I)Ljava/lang/Enum;
    .locals 0

    .line 149
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImParticipant$Status;->getFromId(I)Lcom/sec/internal/ims/im/ImParticipant$Status;

    move-result-object p1

    return-object p1
.end method

.method public getId()I
    .locals 1

    .line 204
    iget v0, p0, Lcom/sec/internal/ims/im/ImParticipant$Status;->id:I

    return v0
.end method
