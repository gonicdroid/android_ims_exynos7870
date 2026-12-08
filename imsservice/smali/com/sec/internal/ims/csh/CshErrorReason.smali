.class public final enum Lcom/sec/internal/ims/csh/CshErrorReason;
.super Ljava/lang/Enum;
.source "CshErrorReason.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/csh/CshErrorReason;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/csh/CshErrorReason;

.field public static final enum ACK_TIMED_OUT:Lcom/sec/internal/ims/csh/CshErrorReason;

.field public static final enum ACK_TIMEOUT:Lcom/sec/internal/ims/csh/CshErrorReason;

.field public static final enum BEARER_LOST:Lcom/sec/internal/ims/csh/CshErrorReason;

.field public static final enum CANCELED:Lcom/sec/internal/ims/csh/CshErrorReason;

.field public static final enum CSH_CAM_ERROR:Lcom/sec/internal/ims/csh/CshErrorReason;

.field public static final enum ENGINE_ERROR:Lcom/sec/internal/ims/csh/CshErrorReason;

.field public static final enum FILE_IO:Lcom/sec/internal/ims/csh/CshErrorReason;

.field public static final enum FORBIDDEN:Lcom/sec/internal/ims/csh/CshErrorReason;

.field public static final enum FORMAT_NOT_SUPPORTED:Lcom/sec/internal/ims/csh/CshErrorReason;

.field public static final enum MSRP_TIMEOUT:Lcom/sec/internal/ims/csh/CshErrorReason;

.field public static final enum NONE:Lcom/sec/internal/ims/csh/CshErrorReason;

.field public static final enum NORMAL:Lcom/sec/internal/ims/csh/CshErrorReason;

.field public static final enum NOT_REACHABLE:Lcom/sec/internal/ims/csh/CshErrorReason;

.field public static final enum REJECTED:Lcom/sec/internal/ims/csh/CshErrorReason;

.field public static final enum REMOTE_CONNECTION_CLOSED:Lcom/sec/internal/ims/csh/CshErrorReason;

.field public static final enum REQUEST_TIMED_OUT:Lcom/sec/internal/ims/csh/CshErrorReason;

.field public static final enum RTP_RTCP_TIMEOUT:Lcom/sec/internal/ims/csh/CshErrorReason;

.field public static final enum SUCCESS:Lcom/sec/internal/ims/csh/CshErrorReason;

.field public static final enum TEMPORAIRLY_NOT_AVAILABLE:Lcom/sec/internal/ims/csh/CshErrorReason;

.field public static final enum UNKNOWN:Lcom/sec/internal/ims/csh/CshErrorReason;

.field public static final enum USER_BUSY:Lcom/sec/internal/ims/csh/CshErrorReason;

.field public static final enum USER_NOT_FOUND:Lcom/sec/internal/ims/csh/CshErrorReason;


# direct methods
.method static constructor <clinit>()V
    .locals 16

    .line 16
    new-instance v0, Lcom/sec/internal/ims/csh/CshErrorReason;

    const/4 v1, 0x0

    const-string v2, "SUCCESS"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/csh/CshErrorReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/csh/CshErrorReason;->SUCCESS:Lcom/sec/internal/ims/csh/CshErrorReason;

    .line 17
    new-instance v0, Lcom/sec/internal/ims/csh/CshErrorReason;

    const/4 v2, 0x1

    const-string v3, "USER_BUSY"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/csh/CshErrorReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/csh/CshErrorReason;->USER_BUSY:Lcom/sec/internal/ims/csh/CshErrorReason;

    .line 18
    new-instance v0, Lcom/sec/internal/ims/csh/CshErrorReason;

    const/4 v3, 0x2

    const-string v4, "TEMPORAIRLY_NOT_AVAILABLE"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/csh/CshErrorReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/csh/CshErrorReason;->TEMPORAIRLY_NOT_AVAILABLE:Lcom/sec/internal/ims/csh/CshErrorReason;

    .line 19
    new-instance v0, Lcom/sec/internal/ims/csh/CshErrorReason;

    const/4 v4, 0x3

    const-string v5, "REQUEST_TIMED_OUT"

    invoke-direct {v0, v5, v4}, Lcom/sec/internal/ims/csh/CshErrorReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/csh/CshErrorReason;->REQUEST_TIMED_OUT:Lcom/sec/internal/ims/csh/CshErrorReason;

    .line 20
    new-instance v0, Lcom/sec/internal/ims/csh/CshErrorReason;

    const/4 v5, 0x4

    const-string v6, "USER_NOT_FOUND"

    invoke-direct {v0, v6, v5}, Lcom/sec/internal/ims/csh/CshErrorReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/csh/CshErrorReason;->USER_NOT_FOUND:Lcom/sec/internal/ims/csh/CshErrorReason;

    .line 21
    new-instance v0, Lcom/sec/internal/ims/csh/CshErrorReason;

    const/4 v6, 0x5

    const-string v7, "CANCELED"

    invoke-direct {v0, v7, v6}, Lcom/sec/internal/ims/csh/CshErrorReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/csh/CshErrorReason;->CANCELED:Lcom/sec/internal/ims/csh/CshErrorReason;

    .line 22
    new-instance v0, Lcom/sec/internal/ims/csh/CshErrorReason;

    const/4 v7, 0x6

    const-string v8, "REJECTED"

    invoke-direct {v0, v8, v7}, Lcom/sec/internal/ims/csh/CshErrorReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/csh/CshErrorReason;->REJECTED:Lcom/sec/internal/ims/csh/CshErrorReason;

    .line 23
    new-instance v0, Lcom/sec/internal/ims/csh/CshErrorReason;

    const/4 v8, 0x7

    const-string v9, "ENGINE_ERROR"

    invoke-direct {v0, v9, v8}, Lcom/sec/internal/ims/csh/CshErrorReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/csh/CshErrorReason;->ENGINE_ERROR:Lcom/sec/internal/ims/csh/CshErrorReason;

    .line 24
    new-instance v0, Lcom/sec/internal/ims/csh/CshErrorReason;

    const/16 v9, 0x8

    const-string v10, "FILE_IO"

    invoke-direct {v0, v10, v9}, Lcom/sec/internal/ims/csh/CshErrorReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/csh/CshErrorReason;->FILE_IO:Lcom/sec/internal/ims/csh/CshErrorReason;

    .line 25
    new-instance v0, Lcom/sec/internal/ims/csh/CshErrorReason;

    const/16 v10, 0x9

    const-string v11, "REMOTE_CONNECTION_CLOSED"

    invoke-direct {v0, v11, v10}, Lcom/sec/internal/ims/csh/CshErrorReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/csh/CshErrorReason;->REMOTE_CONNECTION_CLOSED:Lcom/sec/internal/ims/csh/CshErrorReason;

    .line 26
    new-instance v0, Lcom/sec/internal/ims/csh/CshErrorReason;

    const/16 v11, 0xa

    const-string v12, "FORMAT_NOT_SUPPORTED"

    invoke-direct {v0, v12, v11}, Lcom/sec/internal/ims/csh/CshErrorReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/csh/CshErrorReason;->FORMAT_NOT_SUPPORTED:Lcom/sec/internal/ims/csh/CshErrorReason;

    .line 27
    new-instance v0, Lcom/sec/internal/ims/csh/CshErrorReason;

    const/16 v12, 0xb

    const-string v13, "ACK_TIMEOUT"

    invoke-direct {v0, v13, v12}, Lcom/sec/internal/ims/csh/CshErrorReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/csh/CshErrorReason;->ACK_TIMEOUT:Lcom/sec/internal/ims/csh/CshErrorReason;

    .line 28
    new-instance v0, Lcom/sec/internal/ims/csh/CshErrorReason;

    const/16 v13, 0xc

    const-string v14, "FORBIDDEN"

    invoke-direct {v0, v14, v13}, Lcom/sec/internal/ims/csh/CshErrorReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/csh/CshErrorReason;->FORBIDDEN:Lcom/sec/internal/ims/csh/CshErrorReason;

    .line 29
    new-instance v0, Lcom/sec/internal/ims/csh/CshErrorReason;

    const/16 v14, 0xd

    const-string v15, "NOT_REACHABLE"

    invoke-direct {v0, v15, v14}, Lcom/sec/internal/ims/csh/CshErrorReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/csh/CshErrorReason;->NOT_REACHABLE:Lcom/sec/internal/ims/csh/CshErrorReason;

    .line 30
    new-instance v0, Lcom/sec/internal/ims/csh/CshErrorReason;

    const/16 v15, 0xe

    const-string v14, "BEARER_LOST"

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/csh/CshErrorReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/csh/CshErrorReason;->BEARER_LOST:Lcom/sec/internal/ims/csh/CshErrorReason;

    .line 31
    new-instance v0, Lcom/sec/internal/ims/csh/CshErrorReason;

    const-string v14, "ACK_TIMED_OUT"

    const/16 v15, 0xf

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/csh/CshErrorReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/csh/CshErrorReason;->ACK_TIMED_OUT:Lcom/sec/internal/ims/csh/CshErrorReason;

    .line 32
    new-instance v0, Lcom/sec/internal/ims/csh/CshErrorReason;

    const-string v14, "RTP_RTCP_TIMEOUT"

    const/16 v15, 0x10

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/csh/CshErrorReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/csh/CshErrorReason;->RTP_RTCP_TIMEOUT:Lcom/sec/internal/ims/csh/CshErrorReason;

    .line 33
    new-instance v0, Lcom/sec/internal/ims/csh/CshErrorReason;

    const-string v14, "MSRP_TIMEOUT"

    const/16 v15, 0x11

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/csh/CshErrorReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/csh/CshErrorReason;->MSRP_TIMEOUT:Lcom/sec/internal/ims/csh/CshErrorReason;

    .line 34
    new-instance v0, Lcom/sec/internal/ims/csh/CshErrorReason;

    const-string v14, "CSH_CAM_ERROR"

    const/16 v15, 0x12

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/csh/CshErrorReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/csh/CshErrorReason;->CSH_CAM_ERROR:Lcom/sec/internal/ims/csh/CshErrorReason;

    .line 35
    new-instance v0, Lcom/sec/internal/ims/csh/CshErrorReason;

    const-string v14, "NORMAL"

    const/16 v15, 0x13

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/csh/CshErrorReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/csh/CshErrorReason;->NORMAL:Lcom/sec/internal/ims/csh/CshErrorReason;

    .line 36
    new-instance v0, Lcom/sec/internal/ims/csh/CshErrorReason;

    const-string v14, "UNKNOWN"

    const/16 v15, 0x14

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/csh/CshErrorReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/csh/CshErrorReason;->UNKNOWN:Lcom/sec/internal/ims/csh/CshErrorReason;

    .line 38
    new-instance v0, Lcom/sec/internal/ims/csh/CshErrorReason;

    const-string v14, "NONE"

    const/16 v15, 0x15

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/csh/CshErrorReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/csh/CshErrorReason;->NONE:Lcom/sec/internal/ims/csh/CshErrorReason;

    .line 15
    const/16 v0, 0x16

    new-array v0, v0, [Lcom/sec/internal/ims/csh/CshErrorReason;

    sget-object v14, Lcom/sec/internal/ims/csh/CshErrorReason;->SUCCESS:Lcom/sec/internal/ims/csh/CshErrorReason;

    aput-object v14, v0, v1

    sget-object v1, Lcom/sec/internal/ims/csh/CshErrorReason;->USER_BUSY:Lcom/sec/internal/ims/csh/CshErrorReason;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/csh/CshErrorReason;->TEMPORAIRLY_NOT_AVAILABLE:Lcom/sec/internal/ims/csh/CshErrorReason;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/csh/CshErrorReason;->REQUEST_TIMED_OUT:Lcom/sec/internal/ims/csh/CshErrorReason;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/csh/CshErrorReason;->USER_NOT_FOUND:Lcom/sec/internal/ims/csh/CshErrorReason;

    aput-object v1, v0, v5

    sget-object v1, Lcom/sec/internal/ims/csh/CshErrorReason;->CANCELED:Lcom/sec/internal/ims/csh/CshErrorReason;

    aput-object v1, v0, v6

    sget-object v1, Lcom/sec/internal/ims/csh/CshErrorReason;->REJECTED:Lcom/sec/internal/ims/csh/CshErrorReason;

    aput-object v1, v0, v7

    sget-object v1, Lcom/sec/internal/ims/csh/CshErrorReason;->ENGINE_ERROR:Lcom/sec/internal/ims/csh/CshErrorReason;

    aput-object v1, v0, v8

    sget-object v1, Lcom/sec/internal/ims/csh/CshErrorReason;->FILE_IO:Lcom/sec/internal/ims/csh/CshErrorReason;

    aput-object v1, v0, v9

    sget-object v1, Lcom/sec/internal/ims/csh/CshErrorReason;->REMOTE_CONNECTION_CLOSED:Lcom/sec/internal/ims/csh/CshErrorReason;

    aput-object v1, v0, v10

    sget-object v1, Lcom/sec/internal/ims/csh/CshErrorReason;->FORMAT_NOT_SUPPORTED:Lcom/sec/internal/ims/csh/CshErrorReason;

    aput-object v1, v0, v11

    sget-object v1, Lcom/sec/internal/ims/csh/CshErrorReason;->ACK_TIMEOUT:Lcom/sec/internal/ims/csh/CshErrorReason;

    aput-object v1, v0, v12

    sget-object v1, Lcom/sec/internal/ims/csh/CshErrorReason;->FORBIDDEN:Lcom/sec/internal/ims/csh/CshErrorReason;

    aput-object v1, v0, v13

    sget-object v1, Lcom/sec/internal/ims/csh/CshErrorReason;->NOT_REACHABLE:Lcom/sec/internal/ims/csh/CshErrorReason;

    const/16 v2, 0xd

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/csh/CshErrorReason;->BEARER_LOST:Lcom/sec/internal/ims/csh/CshErrorReason;

    const/16 v2, 0xe

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/csh/CshErrorReason;->ACK_TIMED_OUT:Lcom/sec/internal/ims/csh/CshErrorReason;

    const/16 v2, 0xf

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/csh/CshErrorReason;->RTP_RTCP_TIMEOUT:Lcom/sec/internal/ims/csh/CshErrorReason;

    const/16 v2, 0x10

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/csh/CshErrorReason;->MSRP_TIMEOUT:Lcom/sec/internal/ims/csh/CshErrorReason;

    const/16 v2, 0x11

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/csh/CshErrorReason;->CSH_CAM_ERROR:Lcom/sec/internal/ims/csh/CshErrorReason;

    const/16 v2, 0x12

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/csh/CshErrorReason;->NORMAL:Lcom/sec/internal/ims/csh/CshErrorReason;

    const/16 v2, 0x13

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/csh/CshErrorReason;->UNKNOWN:Lcom/sec/internal/ims/csh/CshErrorReason;

    const/16 v2, 0x14

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/csh/CshErrorReason;->NONE:Lcom/sec/internal/ims/csh/CshErrorReason;

    const/16 v2, 0x15

    aput-object v1, v0, v2

    sput-object v0, Lcom/sec/internal/ims/csh/CshErrorReason;->$VALUES:[Lcom/sec/internal/ims/csh/CshErrorReason;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 15
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/csh/CshErrorReason;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 15
    const-class v0, Lcom/sec/internal/ims/csh/CshErrorReason;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/csh/CshErrorReason;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/csh/CshErrorReason;
    .locals 1

    .line 15
    sget-object v0, Lcom/sec/internal/ims/csh/CshErrorReason;->$VALUES:[Lcom/sec/internal/ims/csh/CshErrorReason;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/csh/CshErrorReason;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/csh/CshErrorReason;

    return-object v0
.end method
