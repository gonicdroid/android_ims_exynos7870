.class public final enum Lcom/sec/internal/ims/im/MessageBase$RoutingType;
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
    name = "RoutingType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/im/MessageBase$RoutingType;",
        ">;",
        "Lcom/sec/internal/ims/util/IEnumerationWithId<",
        "Lcom/sec/internal/ims/im/MessageBase$RoutingType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/im/MessageBase$RoutingType;

.field public static final enum NONE:Lcom/sec/internal/ims/im/MessageBase$RoutingType;

.field public static final enum RECEIVED:Lcom/sec/internal/ims/im/MessageBase$RoutingType;

.field public static final enum SENT:Lcom/sec/internal/ims/im/MessageBase$RoutingType;

.field private static final map:Lcom/sec/internal/ims/util/ReverseEnumMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sec/internal/ims/util/ReverseEnumMap<",
            "Lcom/sec/internal/ims/im/MessageBase$RoutingType;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final id:I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 1184
    new-instance v0, Lcom/sec/internal/ims/im/MessageBase$RoutingType;

    const/4 v1, 0x0

    const-string v2, "NONE"

    invoke-direct {v0, v2, v1, v1}, Lcom/sec/internal/ims/im/MessageBase$RoutingType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase$RoutingType;->NONE:Lcom/sec/internal/ims/im/MessageBase$RoutingType;

    .line 1189
    new-instance v0, Lcom/sec/internal/ims/im/MessageBase$RoutingType;

    const/4 v2, 0x1

    const-string v3, "SENT"

    invoke-direct {v0, v3, v2, v2}, Lcom/sec/internal/ims/im/MessageBase$RoutingType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase$RoutingType;->SENT:Lcom/sec/internal/ims/im/MessageBase$RoutingType;

    .line 1194
    new-instance v0, Lcom/sec/internal/ims/im/MessageBase$RoutingType;

    const/4 v3, 0x2

    const-string v4, "RECEIVED"

    invoke-direct {v0, v4, v3, v3}, Lcom/sec/internal/ims/im/MessageBase$RoutingType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase$RoutingType;->RECEIVED:Lcom/sec/internal/ims/im/MessageBase$RoutingType;

    .line 1180
    const/4 v0, 0x3

    new-array v0, v0, [Lcom/sec/internal/ims/im/MessageBase$RoutingType;

    sget-object v4, Lcom/sec/internal/ims/im/MessageBase$RoutingType;->NONE:Lcom/sec/internal/ims/im/MessageBase$RoutingType;

    aput-object v4, v0, v1

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$RoutingType;->SENT:Lcom/sec/internal/ims/im/MessageBase$RoutingType;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$RoutingType;->RECEIVED:Lcom/sec/internal/ims/im/MessageBase$RoutingType;

    aput-object v1, v0, v3

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase$RoutingType;->$VALUES:[Lcom/sec/internal/ims/im/MessageBase$RoutingType;

    .line 1197
    new-instance v0, Lcom/sec/internal/ims/util/ReverseEnumMap;

    const-class v1, Lcom/sec/internal/ims/im/MessageBase$RoutingType;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/util/ReverseEnumMap;-><init>(Ljava/lang/Class;)V

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase$RoutingType;->map:Lcom/sec/internal/ims/util/ReverseEnumMap;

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

    .line 1199
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 1200
    iput p3, p0, Lcom/sec/internal/ims/im/MessageBase$RoutingType;->id:I

    .line 1201
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$RoutingType;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 1180
    const-class v0, Lcom/sec/internal/ims/im/MessageBase$RoutingType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/MessageBase$RoutingType;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/im/MessageBase$RoutingType;
    .locals 1

    .line 1180
    sget-object v0, Lcom/sec/internal/ims/im/MessageBase$RoutingType;->$VALUES:[Lcom/sec/internal/ims/im/MessageBase$RoutingType;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/im/MessageBase$RoutingType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/im/MessageBase$RoutingType;

    return-object v0
.end method


# virtual methods
.method public getFromId(I)Lcom/sec/internal/ims/im/MessageBase$RoutingType;
    .locals 2
    .param p1, "id"    # I

    .line 1210
    sget-object v0, Lcom/sec/internal/ims/im/MessageBase$RoutingType;->map:Lcom/sec/internal/ims/util/ReverseEnumMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/ReverseEnumMap;->get(Ljava/lang/Integer;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/MessageBase$RoutingType;

    return-object v0
.end method

.method public bridge synthetic getFromId(I)Ljava/lang/Enum;
    .locals 0

    .line 1180
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/MessageBase$RoutingType;->getFromId(I)Lcom/sec/internal/ims/im/MessageBase$RoutingType;

    move-result-object p1

    return-object p1
.end method

.method public getId()I
    .locals 1

    .line 1205
    iget v0, p0, Lcom/sec/internal/ims/im/MessageBase$RoutingType;->id:I

    return v0
.end method
