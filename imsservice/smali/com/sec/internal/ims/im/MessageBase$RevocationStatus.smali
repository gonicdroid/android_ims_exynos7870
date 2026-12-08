.class public final enum Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;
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
    name = "RevocationStatus"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;",
        ">;",
        "Lcom/sec/internal/ims/util/IEnumerationWithId<",
        "Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

.field public static final enum AVAILABLE:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

.field public static final enum FAILED:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

.field public static final enum NONE:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

.field public static final enum PENDING:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

.field public static final enum SENDING:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

.field public static final enum SENT:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

.field public static final enum SUCCESS:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

.field private static final map:Lcom/sec/internal/ims/util/ReverseEnumMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sec/internal/ims/util/ReverseEnumMap<",
            "Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final id:I


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 1109
    new-instance v0, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    const/4 v1, 0x0

    const-string v2, "NONE"

    invoke-direct {v0, v2, v1, v1}, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->NONE:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    .line 1110
    new-instance v0, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    const/4 v2, 0x1

    const-string v3, "AVAILABLE"

    invoke-direct {v0, v3, v2, v2}, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->AVAILABLE:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    .line 1111
    new-instance v0, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    const/4 v3, 0x2

    const-string v4, "PENDING"

    invoke-direct {v0, v4, v3, v3}, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->PENDING:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    .line 1112
    new-instance v0, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    const/4 v4, 0x3

    const-string v5, "SENDING"

    invoke-direct {v0, v5, v4, v4}, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->SENDING:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    .line 1113
    new-instance v0, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    const/4 v5, 0x4

    const-string v6, "SENT"

    invoke-direct {v0, v6, v5, v5}, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->SENT:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    .line 1114
    new-instance v0, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    const/4 v6, 0x5

    const-string v7, "SUCCESS"

    invoke-direct {v0, v7, v6, v6}, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->SUCCESS:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    .line 1115
    new-instance v0, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    const/4 v7, 0x6

    const-string v8, "FAILED"

    invoke-direct {v0, v8, v7, v7}, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->FAILED:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    .line 1108
    const/4 v0, 0x7

    new-array v0, v0, [Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    sget-object v8, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->NONE:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    aput-object v8, v0, v1

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->AVAILABLE:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->PENDING:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->SENDING:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->SENT:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    aput-object v1, v0, v5

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->SUCCESS:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    aput-object v1, v0, v6

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->FAILED:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    aput-object v1, v0, v7

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->$VALUES:[Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    .line 1118
    new-instance v0, Lcom/sec/internal/ims/util/ReverseEnumMap;

    const-class v1, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/util/ReverseEnumMap;-><init>(Ljava/lang/Class;)V

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->map:Lcom/sec/internal/ims/util/ReverseEnumMap;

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

    .line 1121
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 1122
    iput p3, p0, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->id:I

    .line 1123
    return-void
.end method

.method public static fromId(I)Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;
    .locals 3
    .param p0, "id"    # I

    .line 1136
    sget-object v0, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->NONE:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    .line 1138
    .local v0, "status":Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;
    :try_start_0
    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->map:Lcom/sec/internal/ims/util/ReverseEnumMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/ReverseEnumMap;->get(Ljava/lang/Integer;)Ljava/lang/Enum;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v1

    .line 1141
    goto :goto_0

    .line 1139
    :catch_0
    move-exception v1

    .line 1140
    .local v1, "e":Ljava/lang/IllegalArgumentException;
    invoke-virtual {v1}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    .line 1142
    .end local v1    # "e":Ljava/lang/IllegalArgumentException;
    :goto_0
    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 1108
    const-class v0, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;
    .locals 1

    .line 1108
    sget-object v0, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->$VALUES:[Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    return-object v0
.end method


# virtual methods
.method public getFromId(I)Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;
    .locals 1
    .param p1, "id"    # I

    .line 1132
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->fromId(I)Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getFromId(I)Ljava/lang/Enum;
    .locals 0

    .line 1108
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->getFromId(I)Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    move-result-object p1

    return-object p1
.end method

.method public getId()I
    .locals 1

    .line 1127
    iget v0, p0, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->id:I

    return v0
.end method
