.class public final enum Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;
.super Ljava/lang/Enum;
.source "MessageBase.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/MessageBase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ChatbotMessagingTech"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;

.field public static final enum NONE:Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;

.field public static final enum NOT_AVAILABLE:Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;

.field public static final enum SESSION:Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;

.field public static final enum STANDALONE_MESSAGING:Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;

.field public static final enum UNKNOWN:Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 1299
    new-instance v0, Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;

    const/4 v1, 0x0

    const-string v2, "UNKNOWN"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;->UNKNOWN:Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;

    .line 1300
    new-instance v0, Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;

    const/4 v2, 0x1

    const-string v3, "NONE"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;->NONE:Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;

    .line 1301
    new-instance v0, Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;

    const/4 v3, 0x2

    const-string v4, "NOT_AVAILABLE"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;->NOT_AVAILABLE:Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;

    .line 1302
    new-instance v0, Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;

    const/4 v4, 0x3

    const-string v5, "SESSION"

    invoke-direct {v0, v5, v4}, Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;->SESSION:Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;

    .line 1303
    new-instance v0, Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;

    const/4 v5, 0x4

    const-string v6, "STANDALONE_MESSAGING"

    invoke-direct {v0, v6, v5}, Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;->STANDALONE_MESSAGING:Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;

    .line 1298
    const/4 v0, 0x5

    new-array v0, v0, [Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;

    sget-object v6, Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;->UNKNOWN:Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;

    aput-object v6, v0, v1

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;->NONE:Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;->NOT_AVAILABLE:Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;->SESSION:Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;->STANDALONE_MESSAGING:Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;

    aput-object v1, v0, v5

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;->$VALUES:[Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1298
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 1298
    const-class v0, Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;
    .locals 1

    .line 1298
    sget-object v0, Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;->$VALUES:[Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;

    return-object v0
.end method
