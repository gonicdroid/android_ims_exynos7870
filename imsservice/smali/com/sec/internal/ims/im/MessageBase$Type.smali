.class public final enum Lcom/sec/internal/ims/im/MessageBase$Type;
.super Ljava/lang/Enum;
.source "MessageBase.java"

# interfaces
.implements Lcom/sec/internal/ims/util/IEnumerationWithId;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/MessageBase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Type"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/im/MessageBase$Type;",
        ">;",
        "Lcom/sec/internal/ims/util/IEnumerationWithId<",
        "Lcom/sec/internal/ims/im/MessageBase$Type;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/im/MessageBase$Type;

.field public static final enum LOCATION:Lcom/sec/internal/ims/im/MessageBase$Type;

.field public static final enum MULTIMEDIA:Lcom/sec/internal/ims/im/MessageBase$Type;

.field public static final enum MULTIMEDIA_PUBLICACCOUNT:Lcom/sec/internal/ims/im/MessageBase$Type;

.field public static final enum SYSTEM:Lcom/sec/internal/ims/im/MessageBase$Type;

.field public static final enum SYSTEM_LEADER_CHANGED:Lcom/sec/internal/ims/im/MessageBase$Type;

.field public static final enum SYSTEM_LEADER_INFORMED:Lcom/sec/internal/ims/im/MessageBase$Type;

.field public static final enum SYSTEM_USER_JOINED:Lcom/sec/internal/ims/im/MessageBase$Type;

.field public static final enum SYSTEM_USER_KICKOUT:Lcom/sec/internal/ims/im/MessageBase$Type;

.field public static final enum SYSTEM_USER_LEFT:Lcom/sec/internal/ims/im/MessageBase$Type;

.field public static final enum TEXT:Lcom/sec/internal/ims/im/MessageBase$Type;

.field public static final enum TEXT_PUBLICACCOUNT:Lcom/sec/internal/ims/im/MessageBase$Type;

.field private static final map:Lcom/sec/internal/ims/util/ReverseEnumMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sec/internal/ims/util/ReverseEnumMap<",
            "Lcom/sec/internal/ims/im/MessageBase$Type;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final id:I


# direct methods
.method static constructor <clinit>()V
    .locals 15

    .line 1218
    new-instance v0, Lcom/sec/internal/ims/im/MessageBase$Type;

    const/4 v1, 0x0

    const-string v2, "MULTIMEDIA"

    invoke-direct {v0, v2, v1, v1}, Lcom/sec/internal/ims/im/MessageBase$Type;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase$Type;->MULTIMEDIA:Lcom/sec/internal/ims/im/MessageBase$Type;

    .line 1223
    new-instance v0, Lcom/sec/internal/ims/im/MessageBase$Type;

    const/4 v2, 0x1

    const-string v3, "TEXT"

    invoke-direct {v0, v3, v2, v2}, Lcom/sec/internal/ims/im/MessageBase$Type;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase$Type;->TEXT:Lcom/sec/internal/ims/im/MessageBase$Type;

    .line 1228
    new-instance v0, Lcom/sec/internal/ims/im/MessageBase$Type;

    const/4 v3, 0x2

    const-string v4, "LOCATION"

    invoke-direct {v0, v4, v3, v3}, Lcom/sec/internal/ims/im/MessageBase$Type;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase$Type;->LOCATION:Lcom/sec/internal/ims/im/MessageBase$Type;

    .line 1233
    new-instance v0, Lcom/sec/internal/ims/im/MessageBase$Type;

    const/4 v4, 0x3

    const-string v5, "SYSTEM"

    invoke-direct {v0, v5, v4, v4}, Lcom/sec/internal/ims/im/MessageBase$Type;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase$Type;->SYSTEM:Lcom/sec/internal/ims/im/MessageBase$Type;

    .line 1238
    new-instance v0, Lcom/sec/internal/ims/im/MessageBase$Type;

    const/4 v5, 0x4

    const-string v6, "SYSTEM_USER_LEFT"

    invoke-direct {v0, v6, v5, v5}, Lcom/sec/internal/ims/im/MessageBase$Type;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase$Type;->SYSTEM_USER_LEFT:Lcom/sec/internal/ims/im/MessageBase$Type;

    .line 1243
    new-instance v0, Lcom/sec/internal/ims/im/MessageBase$Type;

    const/4 v6, 0x5

    const-string v7, "SYSTEM_USER_KICKOUT"

    const/16 v8, 0xe

    invoke-direct {v0, v7, v6, v8}, Lcom/sec/internal/ims/im/MessageBase$Type;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase$Type;->SYSTEM_USER_KICKOUT:Lcom/sec/internal/ims/im/MessageBase$Type;

    .line 1253
    new-instance v0, Lcom/sec/internal/ims/im/MessageBase$Type;

    const/4 v7, 0x6

    const-string v8, "SYSTEM_USER_JOINED"

    invoke-direct {v0, v8, v7, v7}, Lcom/sec/internal/ims/im/MessageBase$Type;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase$Type;->SYSTEM_USER_JOINED:Lcom/sec/internal/ims/im/MessageBase$Type;

    .line 1258
    new-instance v0, Lcom/sec/internal/ims/im/MessageBase$Type;

    const/4 v8, 0x7

    const/16 v9, 0x8

    const-string v10, "SYSTEM_LEADER_CHANGED"

    invoke-direct {v0, v10, v8, v9}, Lcom/sec/internal/ims/im/MessageBase$Type;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase$Type;->SYSTEM_LEADER_CHANGED:Lcom/sec/internal/ims/im/MessageBase$Type;

    .line 1263
    new-instance v0, Lcom/sec/internal/ims/im/MessageBase$Type;

    const/16 v10, 0xb

    const-string v11, "MULTIMEDIA_PUBLICACCOUNT"

    invoke-direct {v0, v11, v9, v10}, Lcom/sec/internal/ims/im/MessageBase$Type;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase$Type;->MULTIMEDIA_PUBLICACCOUNT:Lcom/sec/internal/ims/im/MessageBase$Type;

    .line 1268
    new-instance v0, Lcom/sec/internal/ims/im/MessageBase$Type;

    const/16 v11, 0x9

    const-string v12, "TEXT_PUBLICACCOUNT"

    const/16 v13, 0xc

    invoke-direct {v0, v12, v11, v13}, Lcom/sec/internal/ims/im/MessageBase$Type;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase$Type;->TEXT_PUBLICACCOUNT:Lcom/sec/internal/ims/im/MessageBase$Type;

    .line 1274
    new-instance v0, Lcom/sec/internal/ims/im/MessageBase$Type;

    const/16 v12, 0xa

    const-string v13, "SYSTEM_LEADER_INFORMED"

    const/16 v14, 0xd

    invoke-direct {v0, v13, v12, v14}, Lcom/sec/internal/ims/im/MessageBase$Type;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase$Type;->SYSTEM_LEADER_INFORMED:Lcom/sec/internal/ims/im/MessageBase$Type;

    .line 1214
    new-array v0, v10, [Lcom/sec/internal/ims/im/MessageBase$Type;

    sget-object v10, Lcom/sec/internal/ims/im/MessageBase$Type;->MULTIMEDIA:Lcom/sec/internal/ims/im/MessageBase$Type;

    aput-object v10, v0, v1

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Type;->TEXT:Lcom/sec/internal/ims/im/MessageBase$Type;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Type;->LOCATION:Lcom/sec/internal/ims/im/MessageBase$Type;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Type;->SYSTEM:Lcom/sec/internal/ims/im/MessageBase$Type;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Type;->SYSTEM_USER_LEFT:Lcom/sec/internal/ims/im/MessageBase$Type;

    aput-object v1, v0, v5

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Type;->SYSTEM_USER_KICKOUT:Lcom/sec/internal/ims/im/MessageBase$Type;

    aput-object v1, v0, v6

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Type;->SYSTEM_USER_JOINED:Lcom/sec/internal/ims/im/MessageBase$Type;

    aput-object v1, v0, v7

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Type;->SYSTEM_LEADER_CHANGED:Lcom/sec/internal/ims/im/MessageBase$Type;

    aput-object v1, v0, v8

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Type;->MULTIMEDIA_PUBLICACCOUNT:Lcom/sec/internal/ims/im/MessageBase$Type;

    aput-object v1, v0, v9

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Type;->TEXT_PUBLICACCOUNT:Lcom/sec/internal/ims/im/MessageBase$Type;

    aput-object v1, v0, v11

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Type;->SYSTEM_LEADER_INFORMED:Lcom/sec/internal/ims/im/MessageBase$Type;

    aput-object v1, v0, v12

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase$Type;->$VALUES:[Lcom/sec/internal/ims/im/MessageBase$Type;

    .line 1277
    new-instance v0, Lcom/sec/internal/ims/util/ReverseEnumMap;

    const-class v1, Lcom/sec/internal/ims/im/MessageBase$Type;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/util/ReverseEnumMap;-><init>(Ljava/lang/Class;)V

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase$Type;->map:Lcom/sec/internal/ims/util/ReverseEnumMap;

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

    .line 1279
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 1280
    iput p3, p0, Lcom/sec/internal/ims/im/MessageBase$Type;->id:I

    .line 1281
    return-void
.end method

.method public static fromId(I)Lcom/sec/internal/ims/im/MessageBase$Type;
    .locals 2
    .param p0, "id"    # I

    .line 1294
    sget-object v0, Lcom/sec/internal/ims/im/MessageBase$Type;->map:Lcom/sec/internal/ims/util/ReverseEnumMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/ReverseEnumMap;->get(Ljava/lang/Integer;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/MessageBase$Type;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Type;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 1214
    const-class v0, Lcom/sec/internal/ims/im/MessageBase$Type;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/MessageBase$Type;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/im/MessageBase$Type;
    .locals 1

    .line 1214
    sget-object v0, Lcom/sec/internal/ims/im/MessageBase$Type;->$VALUES:[Lcom/sec/internal/ims/im/MessageBase$Type;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/im/MessageBase$Type;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/im/MessageBase$Type;

    return-object v0
.end method


# virtual methods
.method public getFromId(I)Lcom/sec/internal/ims/im/MessageBase$Type;
    .locals 2
    .param p1, "id"    # I

    .line 1290
    sget-object v0, Lcom/sec/internal/ims/im/MessageBase$Type;->map:Lcom/sec/internal/ims/util/ReverseEnumMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/ReverseEnumMap;->get(Ljava/lang/Integer;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/MessageBase$Type;

    return-object v0
.end method

.method public bridge synthetic getFromId(I)Ljava/lang/Enum;
    .locals 0

    .line 1214
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/MessageBase$Type;->getFromId(I)Lcom/sec/internal/ims/im/MessageBase$Type;

    move-result-object p1

    return-object p1
.end method

.method public getId()I
    .locals 1

    .line 1285
    iget v0, p0, Lcom/sec/internal/ims/im/MessageBase$Type;->id:I

    return v0
.end method
