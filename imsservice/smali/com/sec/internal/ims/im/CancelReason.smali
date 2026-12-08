.class public final enum Lcom/sec/internal/ims/im/CancelReason;
.super Ljava/lang/Enum;
.source "CancelReason.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/im/CancelReason;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/im/CancelReason;

.field public static final enum CANCELED_BY_REMOTE:Lcom/sec/internal/ims/im/CancelReason;

.field public static final enum CANCELED_BY_SYSTEM:Lcom/sec/internal/ims/im/CancelReason;

.field public static final enum CANCELED_BY_USER:Lcom/sec/internal/ims/im/CancelReason;

.field public static final enum CONNECTION_LOST:Lcom/sec/internal/ims/im/CancelReason;

.field public static final enum CONNECTION_RELEASED:Lcom/sec/internal/ims/im/CancelReason;

.field public static final enum CONTENT_REACHED_DOWNSIZE:Lcom/sec/internal/ims/im/CancelReason;

.field public static final enum DEDICATED_BEARER_UNAVAILABLE_TIMEOUT:Lcom/sec/internal/ims/im/CancelReason;

.field public static final enum DEVICE_UNREGISTERED:Lcom/sec/internal/ims/im/CancelReason;

.field public static final enum ERROR:Lcom/sec/internal/ims/im/CancelReason;

.field public static final enum FORBIDDEN_FT_HTTP:Lcom/sec/internal/ims/im/CancelReason;

.field public static final enum FORBIDDEN_NO_RETRY_FALLBACK:Lcom/sec/internal/ims/im/CancelReason;

.field public static final enum INVALID_FT_FILE_SIZE:Lcom/sec/internal/ims/im/CancelReason;

.field public static final enum INVALID_REQUEST:Lcom/sec/internal/ims/im/CancelReason;

.field public static final enum LOCALLY_ABORTED:Lcom/sec/internal/ims/im/CancelReason;

.field public static final enum LOW_MEMORY:Lcom/sec/internal/ims/im/CancelReason;

.field public static final enum MSRP_SESSION_ERROR_NO_RESUME:Lcom/sec/internal/ims/im/CancelReason;

.field public static final enum NOT_AUTHORIZED:Lcom/sec/internal/ims/im/CancelReason;

.field public static final enum NO_RESPONSE:Lcom/sec/internal/ims/im/CancelReason;

.field public static final enum REJECTED_BY_REMOTE:Lcom/sec/internal/ims/im/CancelReason;

.field public static final enum REJECTED_BY_USER:Lcom/sec/internal/ims/im/CancelReason;

.field public static final enum REMOTE_BLOCKED:Lcom/sec/internal/ims/im/CancelReason;

.field public static final enum REMOTE_TEMPORARILY_UNAVAILABLE:Lcom/sec/internal/ims/im/CancelReason;

.field public static final enum REMOTE_USER_INVALID:Lcom/sec/internal/ims/im/CancelReason;

.field public static final enum TIME_OUT:Lcom/sec/internal/ims/im/CancelReason;

.field public static final enum TOO_LARGE:Lcom/sec/internal/ims/im/CancelReason;

.field public static final enum UNKNOWN:Lcom/sec/internal/ims/im/CancelReason;

.field public static final enum VALIDITY_EXPIRED:Lcom/sec/internal/ims/im/CancelReason;

.field public static final enum WIFI_DISCONNECTED:Lcom/sec/internal/ims/im/CancelReason;


# instance fields
.field private final mId:I


# direct methods
.method static constructor <clinit>()V
    .locals 16

    .line 19
    new-instance v0, Lcom/sec/internal/ims/im/CancelReason;

    const/4 v1, 0x0

    const-string v2, "UNKNOWN"

    invoke-direct {v0, v2, v1, v1}, Lcom/sec/internal/ims/im/CancelReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/CancelReason;->UNKNOWN:Lcom/sec/internal/ims/im/CancelReason;

    .line 24
    new-instance v0, Lcom/sec/internal/ims/im/CancelReason;

    const/4 v2, 0x1

    const-string v3, "CANCELED_BY_USER"

    invoke-direct {v0, v3, v2, v2}, Lcom/sec/internal/ims/im/CancelReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/CancelReason;->CANCELED_BY_USER:Lcom/sec/internal/ims/im/CancelReason;

    .line 29
    new-instance v0, Lcom/sec/internal/ims/im/CancelReason;

    const/4 v3, 0x2

    const-string v4, "CANCELED_BY_REMOTE"

    invoke-direct {v0, v4, v3, v3}, Lcom/sec/internal/ims/im/CancelReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/CancelReason;->CANCELED_BY_REMOTE:Lcom/sec/internal/ims/im/CancelReason;

    .line 34
    new-instance v0, Lcom/sec/internal/ims/im/CancelReason;

    const/4 v4, 0x3

    const-string v5, "CANCELED_BY_SYSTEM"

    invoke-direct {v0, v5, v4, v4}, Lcom/sec/internal/ims/im/CancelReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/CancelReason;->CANCELED_BY_SYSTEM:Lcom/sec/internal/ims/im/CancelReason;

    .line 39
    new-instance v0, Lcom/sec/internal/ims/im/CancelReason;

    const/4 v5, 0x4

    const-string v6, "REJECTED_BY_USER"

    invoke-direct {v0, v6, v5, v5}, Lcom/sec/internal/ims/im/CancelReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/CancelReason;->REJECTED_BY_USER:Lcom/sec/internal/ims/im/CancelReason;

    .line 44
    new-instance v0, Lcom/sec/internal/ims/im/CancelReason;

    const/4 v6, 0x5

    const-string v7, "REJECTED_BY_REMOTE"

    invoke-direct {v0, v7, v6, v6}, Lcom/sec/internal/ims/im/CancelReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/CancelReason;->REJECTED_BY_REMOTE:Lcom/sec/internal/ims/im/CancelReason;

    .line 49
    new-instance v0, Lcom/sec/internal/ims/im/CancelReason;

    const/4 v7, 0x6

    const-string v8, "TIME_OUT"

    invoke-direct {v0, v8, v7, v7}, Lcom/sec/internal/ims/im/CancelReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/CancelReason;->TIME_OUT:Lcom/sec/internal/ims/im/CancelReason;

    .line 54
    new-instance v0, Lcom/sec/internal/ims/im/CancelReason;

    const/4 v8, 0x7

    const-string v9, "LOW_MEMORY"

    invoke-direct {v0, v9, v8, v8}, Lcom/sec/internal/ims/im/CancelReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/CancelReason;->LOW_MEMORY:Lcom/sec/internal/ims/im/CancelReason;

    .line 59
    new-instance v0, Lcom/sec/internal/ims/im/CancelReason;

    const/16 v9, 0x8

    const-string v10, "TOO_LARGE"

    invoke-direct {v0, v10, v9, v9}, Lcom/sec/internal/ims/im/CancelReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/CancelReason;->TOO_LARGE:Lcom/sec/internal/ims/im/CancelReason;

    .line 64
    new-instance v0, Lcom/sec/internal/ims/im/CancelReason;

    const/16 v10, 0x9

    const-string v11, "NOT_AUTHORIZED"

    invoke-direct {v0, v11, v10, v10}, Lcom/sec/internal/ims/im/CancelReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/CancelReason;->NOT_AUTHORIZED:Lcom/sec/internal/ims/im/CancelReason;

    .line 69
    new-instance v0, Lcom/sec/internal/ims/im/CancelReason;

    const/16 v11, 0xa

    const-string v12, "REMOTE_BLOCKED"

    invoke-direct {v0, v12, v11, v11}, Lcom/sec/internal/ims/im/CancelReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/CancelReason;->REMOTE_BLOCKED:Lcom/sec/internal/ims/im/CancelReason;

    .line 74
    new-instance v0, Lcom/sec/internal/ims/im/CancelReason;

    const/16 v12, 0xb

    const-string v13, "VALIDITY_EXPIRED"

    invoke-direct {v0, v13, v12, v12}, Lcom/sec/internal/ims/im/CancelReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/CancelReason;->VALIDITY_EXPIRED:Lcom/sec/internal/ims/im/CancelReason;

    .line 79
    new-instance v0, Lcom/sec/internal/ims/im/CancelReason;

    const/16 v13, 0xc

    const-string v14, "REMOTE_TEMPORARILY_UNAVAILABLE"

    invoke-direct {v0, v14, v13, v13}, Lcom/sec/internal/ims/im/CancelReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/CancelReason;->REMOTE_TEMPORARILY_UNAVAILABLE:Lcom/sec/internal/ims/im/CancelReason;

    .line 84
    new-instance v0, Lcom/sec/internal/ims/im/CancelReason;

    const/16 v14, 0xd

    const-string v15, "ERROR"

    invoke-direct {v0, v15, v14, v14}, Lcom/sec/internal/ims/im/CancelReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    .line 89
    new-instance v0, Lcom/sec/internal/ims/im/CancelReason;

    const/16 v15, 0xe

    const-string v14, "INVALID_REQUEST"

    invoke-direct {v0, v14, v15, v15}, Lcom/sec/internal/ims/im/CancelReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/CancelReason;->INVALID_REQUEST:Lcom/sec/internal/ims/im/CancelReason;

    .line 94
    new-instance v0, Lcom/sec/internal/ims/im/CancelReason;

    const-string v14, "REMOTE_USER_INVALID"

    const/16 v15, 0xf

    const/16 v13, 0xf

    invoke-direct {v0, v14, v15, v13}, Lcom/sec/internal/ims/im/CancelReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/CancelReason;->REMOTE_USER_INVALID:Lcom/sec/internal/ims/im/CancelReason;

    .line 99
    new-instance v0, Lcom/sec/internal/ims/im/CancelReason;

    const-string v13, "FORBIDDEN_NO_RETRY_FALLBACK"

    const/16 v14, 0x10

    const/16 v15, 0x10

    invoke-direct {v0, v13, v14, v15}, Lcom/sec/internal/ims/im/CancelReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/CancelReason;->FORBIDDEN_NO_RETRY_FALLBACK:Lcom/sec/internal/ims/im/CancelReason;

    .line 104
    new-instance v0, Lcom/sec/internal/ims/im/CancelReason;

    const-string v13, "CONTENT_REACHED_DOWNSIZE"

    const/16 v14, 0x11

    const/16 v15, 0x11

    invoke-direct {v0, v13, v14, v15}, Lcom/sec/internal/ims/im/CancelReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/CancelReason;->CONTENT_REACHED_DOWNSIZE:Lcom/sec/internal/ims/im/CancelReason;

    .line 109
    new-instance v0, Lcom/sec/internal/ims/im/CancelReason;

    const-string v13, "NO_RESPONSE"

    const/16 v14, 0x12

    const/16 v15, 0x12

    invoke-direct {v0, v13, v14, v15}, Lcom/sec/internal/ims/im/CancelReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/CancelReason;->NO_RESPONSE:Lcom/sec/internal/ims/im/CancelReason;

    .line 115
    new-instance v0, Lcom/sec/internal/ims/im/CancelReason;

    const-string v13, "LOCALLY_ABORTED"

    const/16 v14, 0x13

    const/16 v15, 0x13

    invoke-direct {v0, v13, v14, v15}, Lcom/sec/internal/ims/im/CancelReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/CancelReason;->LOCALLY_ABORTED:Lcom/sec/internal/ims/im/CancelReason;

    .line 120
    new-instance v0, Lcom/sec/internal/ims/im/CancelReason;

    const-string v13, "CONNECTION_RELEASED"

    const/16 v14, 0x14

    const/16 v15, 0x14

    invoke-direct {v0, v13, v14, v15}, Lcom/sec/internal/ims/im/CancelReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/CancelReason;->CONNECTION_RELEASED:Lcom/sec/internal/ims/im/CancelReason;

    .line 125
    new-instance v0, Lcom/sec/internal/ims/im/CancelReason;

    const-string v13, "DEVICE_UNREGISTERED"

    const/16 v14, 0x15

    const/16 v15, 0x15

    invoke-direct {v0, v13, v14, v15}, Lcom/sec/internal/ims/im/CancelReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/CancelReason;->DEVICE_UNREGISTERED:Lcom/sec/internal/ims/im/CancelReason;

    .line 130
    new-instance v0, Lcom/sec/internal/ims/im/CancelReason;

    const-string v13, "DEDICATED_BEARER_UNAVAILABLE_TIMEOUT"

    const/16 v14, 0x16

    const/16 v15, 0x16

    invoke-direct {v0, v13, v14, v15}, Lcom/sec/internal/ims/im/CancelReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/CancelReason;->DEDICATED_BEARER_UNAVAILABLE_TIMEOUT:Lcom/sec/internal/ims/im/CancelReason;

    .line 136
    new-instance v0, Lcom/sec/internal/ims/im/CancelReason;

    const-string v13, "MSRP_SESSION_ERROR_NO_RESUME"

    const/16 v14, 0x17

    const/16 v15, 0x17

    invoke-direct {v0, v13, v14, v15}, Lcom/sec/internal/ims/im/CancelReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/CancelReason;->MSRP_SESSION_ERROR_NO_RESUME:Lcom/sec/internal/ims/im/CancelReason;

    .line 141
    new-instance v0, Lcom/sec/internal/ims/im/CancelReason;

    const-string v13, "WIFI_DISCONNECTED"

    const/16 v14, 0x18

    const/16 v15, 0x18

    invoke-direct {v0, v13, v14, v15}, Lcom/sec/internal/ims/im/CancelReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/CancelReason;->WIFI_DISCONNECTED:Lcom/sec/internal/ims/im/CancelReason;

    .line 146
    new-instance v0, Lcom/sec/internal/ims/im/CancelReason;

    const-string v13, "CONNECTION_LOST"

    const/16 v14, 0x19

    const/16 v15, 0x19

    invoke-direct {v0, v13, v14, v15}, Lcom/sec/internal/ims/im/CancelReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/CancelReason;->CONNECTION_LOST:Lcom/sec/internal/ims/im/CancelReason;

    .line 151
    new-instance v0, Lcom/sec/internal/ims/im/CancelReason;

    const-string v13, "FORBIDDEN_FT_HTTP"

    const/16 v14, 0x1a

    const/16 v15, 0x1a

    invoke-direct {v0, v13, v14, v15}, Lcom/sec/internal/ims/im/CancelReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/CancelReason;->FORBIDDEN_FT_HTTP:Lcom/sec/internal/ims/im/CancelReason;

    .line 156
    new-instance v0, Lcom/sec/internal/ims/im/CancelReason;

    const-string v13, "INVALID_FT_FILE_SIZE"

    const/16 v14, 0x1b

    const/16 v15, 0x1b

    invoke-direct {v0, v13, v14, v15}, Lcom/sec/internal/ims/im/CancelReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/CancelReason;->INVALID_FT_FILE_SIZE:Lcom/sec/internal/ims/im/CancelReason;

    .line 14
    const/16 v0, 0x1c

    new-array v0, v0, [Lcom/sec/internal/ims/im/CancelReason;

    sget-object v13, Lcom/sec/internal/ims/im/CancelReason;->UNKNOWN:Lcom/sec/internal/ims/im/CancelReason;

    aput-object v13, v0, v1

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->CANCELED_BY_USER:Lcom/sec/internal/ims/im/CancelReason;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->CANCELED_BY_REMOTE:Lcom/sec/internal/ims/im/CancelReason;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->CANCELED_BY_SYSTEM:Lcom/sec/internal/ims/im/CancelReason;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->REJECTED_BY_USER:Lcom/sec/internal/ims/im/CancelReason;

    aput-object v1, v0, v5

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->REJECTED_BY_REMOTE:Lcom/sec/internal/ims/im/CancelReason;

    aput-object v1, v0, v6

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->TIME_OUT:Lcom/sec/internal/ims/im/CancelReason;

    aput-object v1, v0, v7

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->LOW_MEMORY:Lcom/sec/internal/ims/im/CancelReason;

    aput-object v1, v0, v8

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->TOO_LARGE:Lcom/sec/internal/ims/im/CancelReason;

    aput-object v1, v0, v9

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->NOT_AUTHORIZED:Lcom/sec/internal/ims/im/CancelReason;

    aput-object v1, v0, v10

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->REMOTE_BLOCKED:Lcom/sec/internal/ims/im/CancelReason;

    aput-object v1, v0, v11

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->VALIDITY_EXPIRED:Lcom/sec/internal/ims/im/CancelReason;

    aput-object v1, v0, v12

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->REMOTE_TEMPORARILY_UNAVAILABLE:Lcom/sec/internal/ims/im/CancelReason;

    const/16 v2, 0xc

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    const/16 v2, 0xd

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->INVALID_REQUEST:Lcom/sec/internal/ims/im/CancelReason;

    const/16 v2, 0xe

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->REMOTE_USER_INVALID:Lcom/sec/internal/ims/im/CancelReason;

    const/16 v2, 0xf

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->FORBIDDEN_NO_RETRY_FALLBACK:Lcom/sec/internal/ims/im/CancelReason;

    const/16 v2, 0x10

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->CONTENT_REACHED_DOWNSIZE:Lcom/sec/internal/ims/im/CancelReason;

    const/16 v2, 0x11

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->NO_RESPONSE:Lcom/sec/internal/ims/im/CancelReason;

    const/16 v2, 0x12

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->LOCALLY_ABORTED:Lcom/sec/internal/ims/im/CancelReason;

    const/16 v2, 0x13

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->CONNECTION_RELEASED:Lcom/sec/internal/ims/im/CancelReason;

    const/16 v2, 0x14

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->DEVICE_UNREGISTERED:Lcom/sec/internal/ims/im/CancelReason;

    const/16 v2, 0x15

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->DEDICATED_BEARER_UNAVAILABLE_TIMEOUT:Lcom/sec/internal/ims/im/CancelReason;

    const/16 v2, 0x16

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->MSRP_SESSION_ERROR_NO_RESUME:Lcom/sec/internal/ims/im/CancelReason;

    const/16 v2, 0x17

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->WIFI_DISCONNECTED:Lcom/sec/internal/ims/im/CancelReason;

    const/16 v2, 0x18

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->CONNECTION_LOST:Lcom/sec/internal/ims/im/CancelReason;

    const/16 v2, 0x19

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->FORBIDDEN_FT_HTTP:Lcom/sec/internal/ims/im/CancelReason;

    const/16 v2, 0x1a

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->INVALID_FT_FILE_SIZE:Lcom/sec/internal/ims/im/CancelReason;

    const/16 v2, 0x1b

    aput-object v1, v0, v2

    sput-object v0, Lcom/sec/internal/ims/im/CancelReason;->$VALUES:[Lcom/sec/internal/ims/im/CancelReason;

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

    .line 160
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 161
    iput p3, p0, Lcom/sec/internal/ims/im/CancelReason;->mId:I

    .line 162
    return-void
.end method

.method public static valueOf(I)Lcom/sec/internal/ims/im/CancelReason;
    .locals 6
    .param p0, "id"    # I

    .line 170
    const/4 v0, 0x0

    .line 172
    .local v0, "cancelReason":Lcom/sec/internal/ims/im/CancelReason;
    invoke-static {}, Lcom/sec/internal/ims/im/CancelReason;->values()[Lcom/sec/internal/ims/im/CancelReason;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v1, v3

    .line 173
    .local v4, "r":Lcom/sec/internal/ims/im/CancelReason;
    iget v5, v4, Lcom/sec/internal/ims/im/CancelReason;->mId:I

    if-ne v5, p0, :cond_0

    .line 174
    move-object v0, v4

    .line 175
    goto :goto_1

    .line 172
    .end local v4    # "r":Lcom/sec/internal/ims/im/CancelReason;
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 179
    :cond_1
    :goto_1
    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/im/CancelReason;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 14
    const-class v0, Lcom/sec/internal/ims/im/CancelReason;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/CancelReason;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/im/CancelReason;
    .locals 1

    .line 14
    sget-object v0, Lcom/sec/internal/ims/im/CancelReason;->$VALUES:[Lcom/sec/internal/ims/im/CancelReason;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/im/CancelReason;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/im/CancelReason;

    return-object v0
.end method


# virtual methods
.method public getId()I
    .locals 1

    .line 165
    iget v0, p0, Lcom/sec/internal/ims/im/CancelReason;->mId:I

    return v0
.end method
