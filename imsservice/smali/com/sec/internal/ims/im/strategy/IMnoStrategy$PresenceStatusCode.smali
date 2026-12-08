.class public final enum Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;
.super Ljava/lang/Enum;
.source "IMnoStrategy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "PresenceStatusCode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

.field public static final enum NONE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

.field public static final enum PRESENCE_AT_BAD_EVENT:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

.field public static final enum PRESENCE_AT_NOT_PROVISIONED:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

.field public static final enum PRESENCE_AT_NOT_REGISTERED:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

.field public static final enum PRESENCE_DISABLE_MODE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

.field public static final enum PRESENCE_FORBIDDEN:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

.field public static final enum PRESENCE_INTERVAL_TOO_SHORT:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

.field public static final enum PRESENCE_NOT_FOUND:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

.field public static final enum PRESENCE_NO_RESPONSE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

.field public static final enum PRESENCE_NO_SUBSCRIBE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

.field public static final enum PRESENCE_REQUEST_TIMEOUT:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

.field public static final enum PRESENCE_REQUIRE_FULL_PUBLISH:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

.field public static final enum PRESENCE_REQUIRE_RETRY_PUBLISH:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

.field public static final enum PRESENCE_REQUIRE_RETRY_PUBLISH_AFTER:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

.field public static final enum PRESENCE_RETRY_EXP_BACKOFF:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

.field public static final enum PRESENCE_RE_REGISTRATION:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;


# direct methods
.method static constructor <clinit>()V
    .locals 16

    .line 54
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    const/4 v1, 0x0

    const-string v2, "NONE"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->NONE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    .line 55
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    const/4 v2, 0x1

    const-string v3, "PRESENCE_AT_BAD_EVENT"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_AT_BAD_EVENT:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    .line 56
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    const/4 v3, 0x2

    const-string v4, "PRESENCE_AT_NOT_PROVISIONED"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_AT_NOT_PROVISIONED:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    .line 57
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    const/4 v4, 0x3

    const-string v5, "PRESENCE_AT_NOT_REGISTERED"

    invoke-direct {v0, v5, v4}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_AT_NOT_REGISTERED:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    .line 58
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    const/4 v5, 0x4

    const-string v6, "PRESENCE_RE_REGISTRATION"

    invoke-direct {v0, v6, v5}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_RE_REGISTRATION:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    .line 59
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    const/4 v6, 0x5

    const-string v7, "PRESENCE_RETRY_EXP_BACKOFF"

    invoke-direct {v0, v7, v6}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_RETRY_EXP_BACKOFF:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    .line 60
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    const/4 v7, 0x6

    const-string v8, "PRESENCE_REQUEST_TIMEOUT"

    invoke-direct {v0, v8, v7}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_REQUEST_TIMEOUT:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    .line 61
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    const/4 v8, 0x7

    const-string v9, "PRESENCE_REQUIRE_FULL_PUBLISH"

    invoke-direct {v0, v9, v8}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_REQUIRE_FULL_PUBLISH:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    .line 62
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    const/16 v9, 0x8

    const-string v10, "PRESENCE_NO_SUBSCRIBE"

    invoke-direct {v0, v10, v9}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_NO_SUBSCRIBE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    .line 63
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    const/16 v10, 0x9

    const-string v11, "PRESENCE_NOT_FOUND"

    invoke-direct {v0, v11, v10}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_NOT_FOUND:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    .line 64
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    const/16 v11, 0xa

    const-string v12, "PRESENCE_FORBIDDEN"

    invoke-direct {v0, v12, v11}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_FORBIDDEN:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    .line 65
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    const/16 v12, 0xb

    const-string v13, "PRESENCE_DISABLE_MODE"

    invoke-direct {v0, v13, v12}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_DISABLE_MODE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    .line 66
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    const/16 v13, 0xc

    const-string v14, "PRESENCE_NO_RESPONSE"

    invoke-direct {v0, v14, v13}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_NO_RESPONSE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    .line 67
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    const/16 v14, 0xd

    const-string v15, "PRESENCE_REQUIRE_RETRY_PUBLISH"

    invoke-direct {v0, v15, v14}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_REQUIRE_RETRY_PUBLISH:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    .line 68
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    const/16 v15, 0xe

    const-string v14, "PRESENCE_REQUIRE_RETRY_PUBLISH_AFTER"

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_REQUIRE_RETRY_PUBLISH_AFTER:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    .line 69
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    const-string v14, "PRESENCE_INTERVAL_TOO_SHORT"

    const/16 v15, 0xf

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_INTERVAL_TOO_SHORT:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    .line 53
    const/16 v0, 0x10

    new-array v0, v0, [Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    sget-object v14, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->NONE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    aput-object v14, v0, v1

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_AT_BAD_EVENT:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_AT_NOT_PROVISIONED:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_AT_NOT_REGISTERED:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_RE_REGISTRATION:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    aput-object v1, v0, v5

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_RETRY_EXP_BACKOFF:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    aput-object v1, v0, v6

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_REQUEST_TIMEOUT:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    aput-object v1, v0, v7

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_REQUIRE_FULL_PUBLISH:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    aput-object v1, v0, v8

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_NO_SUBSCRIBE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    aput-object v1, v0, v9

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_NOT_FOUND:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    aput-object v1, v0, v10

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_FORBIDDEN:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    aput-object v1, v0, v11

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_DISABLE_MODE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    aput-object v1, v0, v12

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_NO_RESPONSE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    aput-object v1, v0, v13

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_REQUIRE_RETRY_PUBLISH:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    const/16 v2, 0xd

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_REQUIRE_RETRY_PUBLISH_AFTER:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    const/16 v2, 0xe

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_INTERVAL_TOO_SHORT:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    const/16 v2, 0xf

    aput-object v1, v0, v2

    sput-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->$VALUES:[Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 53
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 53
    const-class v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;
    .locals 1

    .line 53
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->$VALUES:[Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    return-object v0
.end method
