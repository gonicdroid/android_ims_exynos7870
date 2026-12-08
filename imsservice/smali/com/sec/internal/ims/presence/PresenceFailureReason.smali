.class public final enum Lcom/sec/internal/ims/presence/PresenceFailureReason;
.super Ljava/lang/Enum;
.source "PresenceFailureReason.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/presence/PresenceFailureReason;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/presence/PresenceFailureReason;

.field public static final enum BAD_EVENT:Lcom/sec/internal/ims/presence/PresenceFailureReason;

.field public static final enum BUSY_EVERYWHERE:Lcom/sec/internal/ims/presence/PresenceFailureReason;

.field public static final enum BUSY_HERE:Lcom/sec/internal/ims/presence/PresenceFailureReason;

.field public static final enum CONDITIONAL_REQUEST_FAILED:Lcom/sec/internal/ims/presence/PresenceFailureReason;

.field public static final enum DECLINE:Lcom/sec/internal/ims/presence/PresenceFailureReason;

.field public static final enum DOES_NOT_EXIST_ANYWHERE:Lcom/sec/internal/ims/presence/PresenceFailureReason;

.field public static final enum ENTITY_TOO_LARGE:Lcom/sec/internal/ims/presence/PresenceFailureReason;

.field public static final enum FORBIDDEN:Lcom/sec/internal/ims/presence/PresenceFailureReason;

.field public static final enum INTERVAL_TOO_SHORT:Lcom/sec/internal/ims/presence/PresenceFailureReason;

.field public static final enum INVALID_REQUEST:Lcom/sec/internal/ims/presence/PresenceFailureReason;

.field public static final enum METHOD_NOT_ALLOWED:Lcom/sec/internal/ims/presence/PresenceFailureReason;

.field public static final enum NO_RESPONSE:Lcom/sec/internal/ims/presence/PresenceFailureReason;

.field public static final enum REQUEST_TIMEOUT:Lcom/sec/internal/ims/presence/PresenceFailureReason;

.field public static final enum REQUEST_TIMEOUT_RETRY:Lcom/sec/internal/ims/presence/PresenceFailureReason;

.field public static final enum SERVER_INTERNAL_ERROR:Lcom/sec/internal/ims/presence/PresenceFailureReason;

.field public static final enum SERVICE_UNAVAILABLE:Lcom/sec/internal/ims/presence/PresenceFailureReason;

.field public static final enum TEMPORARILY_UNAVAILABLE:Lcom/sec/internal/ims/presence/PresenceFailureReason;

.field public static final enum UNSPECIFIED_ERROR:Lcom/sec/internal/ims/presence/PresenceFailureReason;

.field public static final enum UNSUPPORTED_MEDIA_TYPE:Lcom/sec/internal/ims/presence/PresenceFailureReason;

.field public static final enum USER_NOT_FOUND:Lcom/sec/internal/ims/presence/PresenceFailureReason;

.field public static final enum USER_NOT_PROVISIONED:Lcom/sec/internal/ims/presence/PresenceFailureReason;

.field public static final enum USER_NOT_REGISTERED:Lcom/sec/internal/ims/presence/PresenceFailureReason;


# direct methods
.method static constructor <clinit>()V
    .locals 16

    .line 4
    new-instance v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;

    const/4 v1, 0x0

    const-string v2, "INVALID_REQUEST"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/presence/PresenceFailureReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;->INVALID_REQUEST:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    .line 5
    new-instance v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;

    const/4 v2, 0x1

    const-string v3, "USER_NOT_REGISTERED"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/presence/PresenceFailureReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;->USER_NOT_REGISTERED:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    .line 6
    new-instance v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;

    const/4 v3, 0x2

    const-string v4, "USER_NOT_PROVISIONED"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/presence/PresenceFailureReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;->USER_NOT_PROVISIONED:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    .line 7
    new-instance v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;

    const/4 v4, 0x3

    const-string v5, "FORBIDDEN"

    invoke-direct {v0, v5, v4}, Lcom/sec/internal/ims/presence/PresenceFailureReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;->FORBIDDEN:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    .line 8
    new-instance v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;

    const/4 v5, 0x4

    const-string v6, "USER_NOT_FOUND"

    invoke-direct {v0, v6, v5}, Lcom/sec/internal/ims/presence/PresenceFailureReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;->USER_NOT_FOUND:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    .line 9
    new-instance v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;

    const/4 v6, 0x5

    const-string v7, "METHOD_NOT_ALLOWED"

    invoke-direct {v0, v7, v6}, Lcom/sec/internal/ims/presence/PresenceFailureReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;->METHOD_NOT_ALLOWED:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    .line 10
    new-instance v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;

    const/4 v7, 0x6

    const-string v8, "REQUEST_TIMEOUT"

    invoke-direct {v0, v8, v7}, Lcom/sec/internal/ims/presence/PresenceFailureReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;->REQUEST_TIMEOUT:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    .line 11
    new-instance v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;

    const/4 v8, 0x7

    const-string v9, "REQUEST_TIMEOUT_RETRY"

    invoke-direct {v0, v9, v8}, Lcom/sec/internal/ims/presence/PresenceFailureReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;->REQUEST_TIMEOUT_RETRY:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    .line 12
    new-instance v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;

    const/16 v9, 0x8

    const-string v10, "CONDITIONAL_REQUEST_FAILED"

    invoke-direct {v0, v10, v9}, Lcom/sec/internal/ims/presence/PresenceFailureReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;->CONDITIONAL_REQUEST_FAILED:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    .line 13
    new-instance v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;

    const/16 v10, 0x9

    const-string v11, "ENTITY_TOO_LARGE"

    invoke-direct {v0, v11, v10}, Lcom/sec/internal/ims/presence/PresenceFailureReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;->ENTITY_TOO_LARGE:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    .line 14
    new-instance v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;

    const/16 v11, 0xa

    const-string v12, "UNSUPPORTED_MEDIA_TYPE"

    invoke-direct {v0, v12, v11}, Lcom/sec/internal/ims/presence/PresenceFailureReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;->UNSUPPORTED_MEDIA_TYPE:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    .line 15
    new-instance v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;

    const/16 v12, 0xb

    const-string v13, "INTERVAL_TOO_SHORT"

    invoke-direct {v0, v13, v12}, Lcom/sec/internal/ims/presence/PresenceFailureReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;->INTERVAL_TOO_SHORT:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    .line 16
    new-instance v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;

    const/16 v13, 0xc

    const-string v14, "TEMPORARILY_UNAVAILABLE"

    invoke-direct {v0, v14, v13}, Lcom/sec/internal/ims/presence/PresenceFailureReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;->TEMPORARILY_UNAVAILABLE:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    .line 17
    new-instance v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;

    const/16 v14, 0xd

    const-string v15, "BUSY_HERE"

    invoke-direct {v0, v15, v14}, Lcom/sec/internal/ims/presence/PresenceFailureReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;->BUSY_HERE:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    .line 18
    new-instance v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;

    const/16 v15, 0xe

    const-string v14, "BAD_EVENT"

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/presence/PresenceFailureReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;->BAD_EVENT:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    .line 19
    new-instance v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;

    const-string v14, "SERVER_INTERNAL_ERROR"

    const/16 v15, 0xf

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/presence/PresenceFailureReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;->SERVER_INTERNAL_ERROR:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    .line 20
    new-instance v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;

    const-string v14, "SERVICE_UNAVAILABLE"

    const/16 v15, 0x10

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/presence/PresenceFailureReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;->SERVICE_UNAVAILABLE:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    .line 21
    new-instance v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;

    const-string v14, "BUSY_EVERYWHERE"

    const/16 v15, 0x11

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/presence/PresenceFailureReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;->BUSY_EVERYWHERE:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    .line 22
    new-instance v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;

    const-string v14, "DECLINE"

    const/16 v15, 0x12

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/presence/PresenceFailureReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;->DECLINE:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    .line 23
    new-instance v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;

    const-string v14, "DOES_NOT_EXIST_ANYWHERE"

    const/16 v15, 0x13

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/presence/PresenceFailureReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;->DOES_NOT_EXIST_ANYWHERE:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    .line 24
    new-instance v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;

    const-string v14, "UNSPECIFIED_ERROR"

    const/16 v15, 0x14

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/presence/PresenceFailureReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;->UNSPECIFIED_ERROR:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    .line 25
    new-instance v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;

    const-string v14, "NO_RESPONSE"

    const/16 v15, 0x15

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/presence/PresenceFailureReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;->NO_RESPONSE:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    .line 3
    const/16 v0, 0x16

    new-array v0, v0, [Lcom/sec/internal/ims/presence/PresenceFailureReason;

    sget-object v14, Lcom/sec/internal/ims/presence/PresenceFailureReason;->INVALID_REQUEST:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    aput-object v14, v0, v1

    sget-object v1, Lcom/sec/internal/ims/presence/PresenceFailureReason;->USER_NOT_REGISTERED:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/presence/PresenceFailureReason;->USER_NOT_PROVISIONED:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/presence/PresenceFailureReason;->FORBIDDEN:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/presence/PresenceFailureReason;->USER_NOT_FOUND:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    aput-object v1, v0, v5

    sget-object v1, Lcom/sec/internal/ims/presence/PresenceFailureReason;->METHOD_NOT_ALLOWED:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    aput-object v1, v0, v6

    sget-object v1, Lcom/sec/internal/ims/presence/PresenceFailureReason;->REQUEST_TIMEOUT:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    aput-object v1, v0, v7

    sget-object v1, Lcom/sec/internal/ims/presence/PresenceFailureReason;->REQUEST_TIMEOUT_RETRY:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    aput-object v1, v0, v8

    sget-object v1, Lcom/sec/internal/ims/presence/PresenceFailureReason;->CONDITIONAL_REQUEST_FAILED:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    aput-object v1, v0, v9

    sget-object v1, Lcom/sec/internal/ims/presence/PresenceFailureReason;->ENTITY_TOO_LARGE:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    aput-object v1, v0, v10

    sget-object v1, Lcom/sec/internal/ims/presence/PresenceFailureReason;->UNSUPPORTED_MEDIA_TYPE:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    aput-object v1, v0, v11

    sget-object v1, Lcom/sec/internal/ims/presence/PresenceFailureReason;->INTERVAL_TOO_SHORT:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    aput-object v1, v0, v12

    sget-object v1, Lcom/sec/internal/ims/presence/PresenceFailureReason;->TEMPORARILY_UNAVAILABLE:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    aput-object v1, v0, v13

    sget-object v1, Lcom/sec/internal/ims/presence/PresenceFailureReason;->BUSY_HERE:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    const/16 v2, 0xd

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/presence/PresenceFailureReason;->BAD_EVENT:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    const/16 v2, 0xe

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/presence/PresenceFailureReason;->SERVER_INTERNAL_ERROR:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    const/16 v2, 0xf

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/presence/PresenceFailureReason;->SERVICE_UNAVAILABLE:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    const/16 v2, 0x10

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/presence/PresenceFailureReason;->BUSY_EVERYWHERE:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    const/16 v2, 0x11

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/presence/PresenceFailureReason;->DECLINE:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    const/16 v2, 0x12

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/presence/PresenceFailureReason;->DOES_NOT_EXIST_ANYWHERE:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    const/16 v2, 0x13

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/presence/PresenceFailureReason;->UNSPECIFIED_ERROR:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    const/16 v2, 0x14

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/presence/PresenceFailureReason;->NO_RESPONSE:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    const/16 v2, 0x15

    aput-object v1, v0, v2

    sput-object v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;->$VALUES:[Lcom/sec/internal/ims/presence/PresenceFailureReason;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/presence/PresenceFailureReason;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 3
    const-class v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/presence/PresenceFailureReason;
    .locals 1

    .line 3
    sget-object v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;->$VALUES:[Lcom/sec/internal/ims/presence/PresenceFailureReason;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/presence/PresenceFailureReason;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/presence/PresenceFailureReason;

    return-object v0
.end method


# virtual methods
.method public varargs isOneOf([Lcom/sec/internal/ims/presence/PresenceFailureReason;)Z
    .locals 4
    .param p1, "errors"    # [Lcom/sec/internal/ims/presence/PresenceFailureReason;

    .line 28
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p1, v2

    .line 29
    .local v3, "error":Lcom/sec/internal/ims/presence/PresenceFailureReason;
    if-ne p0, v3, :cond_0

    .line 30
    const/4 v0, 0x1

    return v0

    .line 28
    .end local v3    # "error":Lcom/sec/internal/ims/presence/PresenceFailureReason;
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 33
    :cond_1
    return v1
.end method
