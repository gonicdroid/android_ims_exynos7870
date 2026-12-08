.class public final enum Lcom/sec/internal/ims/im/ChatData$ChatType;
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
    name = "ChatType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/im/ChatData$ChatType;",
        ">;",
        "Lcom/sec/internal/ims/util/IEnumerationWithId<",
        "Lcom/sec/internal/ims/im/ChatData$ChatType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/im/ChatData$ChatType;

.field public static final enum CLOSED_GROUP_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

.field public static final enum ONE_TO_MANY_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

.field public static final enum ONE_TO_ONE_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

.field public static final enum PARTICIPANT_BASED_GROUP_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

.field public static final enum REGULAR_GROUP_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

.field private static final map:Lcom/sec/internal/ims/util/ReverseEnumMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sec/internal/ims/util/ReverseEnumMap<",
            "Lcom/sec/internal/ims/im/ChatData$ChatType;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final id:I


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 121
    new-instance v0, Lcom/sec/internal/ims/im/ChatData$ChatType;

    const/4 v1, 0x0

    const-string v2, "ONE_TO_ONE_CHAT"

    invoke-direct {v0, v2, v1, v1}, Lcom/sec/internal/ims/im/ChatData$ChatType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/ChatData$ChatType;->ONE_TO_ONE_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    .line 126
    new-instance v0, Lcom/sec/internal/ims/im/ChatData$ChatType;

    const/4 v2, 0x1

    const-string v3, "REGULAR_GROUP_CHAT"

    invoke-direct {v0, v3, v2, v2}, Lcom/sec/internal/ims/im/ChatData$ChatType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/ChatData$ChatType;->REGULAR_GROUP_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    .line 131
    new-instance v0, Lcom/sec/internal/ims/im/ChatData$ChatType;

    const/4 v3, 0x2

    const-string v4, "CLOSED_GROUP_CHAT"

    invoke-direct {v0, v4, v3, v3}, Lcom/sec/internal/ims/im/ChatData$ChatType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/ChatData$ChatType;->CLOSED_GROUP_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    .line 137
    new-instance v0, Lcom/sec/internal/ims/im/ChatData$ChatType;

    const/4 v4, 0x3

    const-string v5, "PARTICIPANT_BASED_GROUP_CHAT"

    invoke-direct {v0, v5, v4, v4}, Lcom/sec/internal/ims/im/ChatData$ChatType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/ChatData$ChatType;->PARTICIPANT_BASED_GROUP_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    .line 142
    new-instance v0, Lcom/sec/internal/ims/im/ChatData$ChatType;

    const/4 v5, 0x4

    const-string v6, "ONE_TO_MANY_CHAT"

    invoke-direct {v0, v6, v5, v5}, Lcom/sec/internal/ims/im/ChatData$ChatType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/ChatData$ChatType;->ONE_TO_MANY_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    .line 117
    const/4 v0, 0x5

    new-array v0, v0, [Lcom/sec/internal/ims/im/ChatData$ChatType;

    sget-object v6, Lcom/sec/internal/ims/im/ChatData$ChatType;->ONE_TO_ONE_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    aput-object v6, v0, v1

    sget-object v1, Lcom/sec/internal/ims/im/ChatData$ChatType;->REGULAR_GROUP_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ChatData$ChatType;->CLOSED_GROUP_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/im/ChatData$ChatType;->PARTICIPANT_BASED_GROUP_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/im/ChatData$ChatType;->ONE_TO_MANY_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    aput-object v1, v0, v5

    sput-object v0, Lcom/sec/internal/ims/im/ChatData$ChatType;->$VALUES:[Lcom/sec/internal/ims/im/ChatData$ChatType;

    .line 144
    new-instance v0, Lcom/sec/internal/ims/util/ReverseEnumMap;

    const-class v1, Lcom/sec/internal/ims/im/ChatData$ChatType;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/util/ReverseEnumMap;-><init>(Ljava/lang/Class;)V

    sput-object v0, Lcom/sec/internal/ims/im/ChatData$ChatType;->map:Lcom/sec/internal/ims/util/ReverseEnumMap;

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

    .line 147
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 148
    iput p3, p0, Lcom/sec/internal/ims/im/ChatData$ChatType;->id:I

    .line 149
    return-void
.end method

.method public static fromId(I)Lcom/sec/internal/ims/im/ChatData$ChatType;
    .locals 3
    .param p0, "id"    # I

    .line 162
    sget-object v0, Lcom/sec/internal/ims/im/ChatData$ChatType;->ONE_TO_ONE_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    .line 164
    .local v0, "chatType":Lcom/sec/internal/ims/im/ChatData$ChatType;
    :try_start_0
    sget-object v1, Lcom/sec/internal/ims/im/ChatData$ChatType;->map:Lcom/sec/internal/ims/util/ReverseEnumMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/ReverseEnumMap;->get(Ljava/lang/Integer;)Ljava/lang/Enum;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/ChatData$ChatType;
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v1

    .line 167
    goto :goto_0

    .line 165
    :catch_0
    move-exception v1

    .line 166
    .local v1, "e":Ljava/lang/IllegalArgumentException;
    invoke-virtual {v1}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    .line 168
    .end local v1    # "e":Ljava/lang/IllegalArgumentException;
    :goto_0
    return-object v0
.end method

.method public static isClosedGroupChat(Lcom/sec/internal/ims/im/ChatData$ChatType;)Z
    .locals 1
    .param p0, "chatType"    # Lcom/sec/internal/ims/im/ChatData$ChatType;

    .line 181
    sget-object v0, Lcom/sec/internal/ims/im/ChatData$ChatType;->CLOSED_GROUP_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    if-eq p0, v0, :cond_1

    sget-object v0, Lcom/sec/internal/ims/im/ChatData$ChatType;->PARTICIPANT_BASED_GROUP_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public static isGroupChat(Lcom/sec/internal/ims/im/ChatData$ChatType;)Z
    .locals 1
    .param p0, "chatType"    # Lcom/sec/internal/ims/im/ChatData$ChatType;

    .line 172
    sget-object v0, Lcom/sec/internal/ims/im/ChatData$ChatType;->ONE_TO_ONE_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    if-eq p0, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static isGroupChatIdBasedGroupChat(Lcom/sec/internal/ims/im/ChatData$ChatType;)Z
    .locals 1
    .param p0, "chatType"    # Lcom/sec/internal/ims/im/ChatData$ChatType;

    .line 176
    sget-object v0, Lcom/sec/internal/ims/im/ChatData$ChatType;->REGULAR_GROUP_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    if-eq p0, v0, :cond_1

    sget-object v0, Lcom/sec/internal/ims/im/ChatData$ChatType;->CLOSED_GROUP_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/im/ChatData$ChatType;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 117
    const-class v0, Lcom/sec/internal/ims/im/ChatData$ChatType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ChatData$ChatType;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/im/ChatData$ChatType;
    .locals 1

    .line 117
    sget-object v0, Lcom/sec/internal/ims/im/ChatData$ChatType;->$VALUES:[Lcom/sec/internal/ims/im/ChatData$ChatType;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/im/ChatData$ChatType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/im/ChatData$ChatType;

    return-object v0
.end method


# virtual methods
.method public getFromId(I)Lcom/sec/internal/ims/im/ChatData$ChatType;
    .locals 1
    .param p1, "id"    # I

    .line 158
    invoke-static {p1}, Lcom/sec/internal/ims/im/ChatData$ChatType;->fromId(I)Lcom/sec/internal/ims/im/ChatData$ChatType;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getFromId(I)Ljava/lang/Enum;
    .locals 0

    .line 117
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ChatData$ChatType;->getFromId(I)Lcom/sec/internal/ims/im/ChatData$ChatType;

    move-result-object p1

    return-object p1
.end method

.method public getId()I
    .locals 1

    .line 153
    iget v0, p0, Lcom/sec/internal/ims/im/ChatData$ChatType;->id:I

    return v0
.end method
