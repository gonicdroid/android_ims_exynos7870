.class public final enum Lcom/sec/internal/ims/im/MessageBase$Status;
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
    name = "Status"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/im/MessageBase$Status;",
        ">;",
        "Lcom/sec/internal/ims/util/IEnumerationWithId<",
        "Lcom/sec/internal/ims/im/MessageBase$Status;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/im/MessageBase$Status;

.field public static final enum BLOCKED:Lcom/sec/internal/ims/im/MessageBase$Status;

.field public static final enum FAILED:Lcom/sec/internal/ims/im/MessageBase$Status;

.field public static final enum IRRELEVANT:Lcom/sec/internal/ims/im/MessageBase$Status;

.field public static final enum QUEUED:Lcom/sec/internal/ims/im/MessageBase$Status;

.field public static final enum READ:Lcom/sec/internal/ims/im/MessageBase$Status;

.field public static final enum SENDING:Lcom/sec/internal/ims/im/MessageBase$Status;

.field public static final enum SENT:Lcom/sec/internal/ims/im/MessageBase$Status;

.field public static final enum TO_SEND:Lcom/sec/internal/ims/im/MessageBase$Status;

.field public static final enum UNREAD:Lcom/sec/internal/ims/im/MessageBase$Status;

.field private static final map:Lcom/sec/internal/ims/util/ReverseEnumMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sec/internal/ims/util/ReverseEnumMap<",
            "Lcom/sec/internal/ims/im/MessageBase$Status;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final id:I


# direct methods
.method static constructor <clinit>()V
    .locals 11

    .line 1051
    new-instance v0, Lcom/sec/internal/ims/im/MessageBase$Status;

    const/4 v1, 0x0

    const-string v2, "UNREAD"

    invoke-direct {v0, v2, v1, v1}, Lcom/sec/internal/ims/im/MessageBase$Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase$Status;->UNREAD:Lcom/sec/internal/ims/im/MessageBase$Status;

    .line 1055
    new-instance v0, Lcom/sec/internal/ims/im/MessageBase$Status;

    const/4 v2, 0x1

    const-string v3, "READ"

    invoke-direct {v0, v3, v2, v2}, Lcom/sec/internal/ims/im/MessageBase$Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase$Status;->READ:Lcom/sec/internal/ims/im/MessageBase$Status;

    .line 1059
    new-instance v0, Lcom/sec/internal/ims/im/MessageBase$Status;

    const/4 v3, 0x2

    const-string v4, "SENDING"

    invoke-direct {v0, v4, v3, v3}, Lcom/sec/internal/ims/im/MessageBase$Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase$Status;->SENDING:Lcom/sec/internal/ims/im/MessageBase$Status;

    .line 1063
    new-instance v0, Lcom/sec/internal/ims/im/MessageBase$Status;

    const/4 v4, 0x3

    const-string v5, "SENT"

    invoke-direct {v0, v5, v4, v4}, Lcom/sec/internal/ims/im/MessageBase$Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase$Status;->SENT:Lcom/sec/internal/ims/im/MessageBase$Status;

    .line 1067
    new-instance v0, Lcom/sec/internal/ims/im/MessageBase$Status;

    const/4 v5, 0x4

    const-string v6, "FAILED"

    invoke-direct {v0, v6, v5, v5}, Lcom/sec/internal/ims/im/MessageBase$Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase$Status;->FAILED:Lcom/sec/internal/ims/im/MessageBase$Status;

    .line 1071
    new-instance v0, Lcom/sec/internal/ims/im/MessageBase$Status;

    const/4 v6, 0x5

    const-string v7, "TO_SEND"

    invoke-direct {v0, v7, v6, v6}, Lcom/sec/internal/ims/im/MessageBase$Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase$Status;->TO_SEND:Lcom/sec/internal/ims/im/MessageBase$Status;

    .line 1075
    new-instance v0, Lcom/sec/internal/ims/im/MessageBase$Status;

    const/4 v7, 0x6

    const-string v8, "BLOCKED"

    invoke-direct {v0, v8, v7, v7}, Lcom/sec/internal/ims/im/MessageBase$Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase$Status;->BLOCKED:Lcom/sec/internal/ims/im/MessageBase$Status;

    .line 1079
    new-instance v0, Lcom/sec/internal/ims/im/MessageBase$Status;

    const/4 v8, 0x7

    const-string v9, "QUEUED"

    invoke-direct {v0, v9, v8, v8}, Lcom/sec/internal/ims/im/MessageBase$Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase$Status;->QUEUED:Lcom/sec/internal/ims/im/MessageBase$Status;

    .line 1083
    new-instance v0, Lcom/sec/internal/ims/im/MessageBase$Status;

    const/16 v9, 0x8

    const-string v10, "IRRELEVANT"

    invoke-direct {v0, v10, v9, v9}, Lcom/sec/internal/ims/im/MessageBase$Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase$Status;->IRRELEVANT:Lcom/sec/internal/ims/im/MessageBase$Status;

    .line 1047
    const/16 v0, 0x9

    new-array v0, v0, [Lcom/sec/internal/ims/im/MessageBase$Status;

    sget-object v10, Lcom/sec/internal/ims/im/MessageBase$Status;->UNREAD:Lcom/sec/internal/ims/im/MessageBase$Status;

    aput-object v10, v0, v1

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Status;->READ:Lcom/sec/internal/ims/im/MessageBase$Status;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Status;->SENDING:Lcom/sec/internal/ims/im/MessageBase$Status;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Status;->SENT:Lcom/sec/internal/ims/im/MessageBase$Status;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Status;->FAILED:Lcom/sec/internal/ims/im/MessageBase$Status;

    aput-object v1, v0, v5

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Status;->TO_SEND:Lcom/sec/internal/ims/im/MessageBase$Status;

    aput-object v1, v0, v6

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Status;->BLOCKED:Lcom/sec/internal/ims/im/MessageBase$Status;

    aput-object v1, v0, v7

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Status;->QUEUED:Lcom/sec/internal/ims/im/MessageBase$Status;

    aput-object v1, v0, v8

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Status;->IRRELEVANT:Lcom/sec/internal/ims/im/MessageBase$Status;

    aput-object v1, v0, v9

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase$Status;->$VALUES:[Lcom/sec/internal/ims/im/MessageBase$Status;

    .line 1087
    new-instance v0, Lcom/sec/internal/ims/util/ReverseEnumMap;

    const-class v1, Lcom/sec/internal/ims/im/MessageBase$Status;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/util/ReverseEnumMap;-><init>(Ljava/lang/Class;)V

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase$Status;->map:Lcom/sec/internal/ims/util/ReverseEnumMap;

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

    .line 1089
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 1090
    iput p3, p0, Lcom/sec/internal/ims/im/MessageBase$Status;->id:I

    .line 1091
    return-void
.end method

.method public static fromId(I)Lcom/sec/internal/ims/im/MessageBase$Status;
    .locals 2
    .param p0, "id"    # I

    .line 1104
    sget-object v0, Lcom/sec/internal/ims/im/MessageBase$Status;->map:Lcom/sec/internal/ims/util/ReverseEnumMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/ReverseEnumMap;->get(Ljava/lang/Integer;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/MessageBase$Status;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Status;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 1047
    const-class v0, Lcom/sec/internal/ims/im/MessageBase$Status;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/MessageBase$Status;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/im/MessageBase$Status;
    .locals 1

    .line 1047
    sget-object v0, Lcom/sec/internal/ims/im/MessageBase$Status;->$VALUES:[Lcom/sec/internal/ims/im/MessageBase$Status;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/im/MessageBase$Status;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/im/MessageBase$Status;

    return-object v0
.end method


# virtual methods
.method public getFromId(I)Lcom/sec/internal/ims/im/MessageBase$Status;
    .locals 2
    .param p1, "id"    # I

    .line 1100
    sget-object v0, Lcom/sec/internal/ims/im/MessageBase$Status;->map:Lcom/sec/internal/ims/util/ReverseEnumMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/ReverseEnumMap;->get(Ljava/lang/Integer;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/MessageBase$Status;

    return-object v0
.end method

.method public bridge synthetic getFromId(I)Ljava/lang/Enum;
    .locals 0

    .line 1047
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/MessageBase$Status;->getFromId(I)Lcom/sec/internal/ims/im/MessageBase$Status;

    move-result-object p1

    return-object p1
.end method

.method public getId()I
    .locals 1

    .line 1095
    iget v0, p0, Lcom/sec/internal/ims/im/MessageBase$Status;->id:I

    return v0
.end method
