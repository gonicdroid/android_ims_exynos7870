.class public final enum Lcom/sec/internal/ims/options/CapExResult;
.super Ljava/lang/Enum;
.source "CapExResult.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/options/CapExResult;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/options/CapExResult;

.field public static final enum DOES_NOT_EXIST_ANYWHERE:Lcom/sec/internal/ims/options/CapExResult;

.field public static final enum FAILURE:Lcom/sec/internal/ims/options/CapExResult;

.field public static final enum FORBIDDEN_403:Lcom/sec/internal/ims/options/CapExResult;

.field public static final enum INVALID_DATA:Lcom/sec/internal/ims/options/CapExResult;

.field public static final enum NETWORK_ERROR:Lcom/sec/internal/ims/options/CapExResult;

.field public static final enum POLLING_SUCCESS:Lcom/sec/internal/ims/options/CapExResult;

.field public static final enum REQUEST_TIMED_OUT:Lcom/sec/internal/ims/options/CapExResult;

.field public static final enum SUCCESS:Lcom/sec/internal/ims/options/CapExResult;

.field public static final enum UNCLASSIFIED_ERROR:Lcom/sec/internal/ims/options/CapExResult;

.field public static final enum USER_AVAILABLE_OFFLINE:Lcom/sec/internal/ims/options/CapExResult;

.field public static final enum USER_NOT_FOUND:Lcom/sec/internal/ims/options/CapExResult;

.field public static final enum USER_NOT_REGISTERED:Lcom/sec/internal/ims/options/CapExResult;

.field public static final enum USER_UNAVAILABLE:Lcom/sec/internal/ims/options/CapExResult;


# direct methods
.method static constructor <clinit>()V
    .locals 15

    .line 4
    new-instance v0, Lcom/sec/internal/ims/options/CapExResult;

    const/4 v1, 0x0

    const-string v2, "SUCCESS"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/options/CapExResult;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/options/CapExResult;->SUCCESS:Lcom/sec/internal/ims/options/CapExResult;

    .line 5
    new-instance v0, Lcom/sec/internal/ims/options/CapExResult;

    const/4 v2, 0x1

    const-string v3, "POLLING_SUCCESS"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/options/CapExResult;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/options/CapExResult;->POLLING_SUCCESS:Lcom/sec/internal/ims/options/CapExResult;

    .line 6
    new-instance v0, Lcom/sec/internal/ims/options/CapExResult;

    const/4 v3, 0x2

    const-string v4, "FAILURE"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/options/CapExResult;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/options/CapExResult;->FAILURE:Lcom/sec/internal/ims/options/CapExResult;

    .line 7
    new-instance v0, Lcom/sec/internal/ims/options/CapExResult;

    const/4 v4, 0x3

    const-string v5, "USER_NOT_FOUND"

    invoke-direct {v0, v5, v4}, Lcom/sec/internal/ims/options/CapExResult;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/options/CapExResult;->USER_NOT_FOUND:Lcom/sec/internal/ims/options/CapExResult;

    .line 8
    new-instance v0, Lcom/sec/internal/ims/options/CapExResult;

    const/4 v5, 0x4

    const-string v6, "DOES_NOT_EXIST_ANYWHERE"

    invoke-direct {v0, v6, v5}, Lcom/sec/internal/ims/options/CapExResult;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/options/CapExResult;->DOES_NOT_EXIST_ANYWHERE:Lcom/sec/internal/ims/options/CapExResult;

    .line 9
    new-instance v0, Lcom/sec/internal/ims/options/CapExResult;

    const/4 v6, 0x5

    const-string v7, "USER_UNAVAILABLE"

    invoke-direct {v0, v7, v6}, Lcom/sec/internal/ims/options/CapExResult;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/options/CapExResult;->USER_UNAVAILABLE:Lcom/sec/internal/ims/options/CapExResult;

    .line 10
    new-instance v0, Lcom/sec/internal/ims/options/CapExResult;

    const/4 v7, 0x6

    const-string v8, "FORBIDDEN_403"

    invoke-direct {v0, v8, v7}, Lcom/sec/internal/ims/options/CapExResult;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/options/CapExResult;->FORBIDDEN_403:Lcom/sec/internal/ims/options/CapExResult;

    .line 11
    new-instance v0, Lcom/sec/internal/ims/options/CapExResult;

    const/4 v8, 0x7

    const-string v9, "REQUEST_TIMED_OUT"

    invoke-direct {v0, v9, v8}, Lcom/sec/internal/ims/options/CapExResult;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/options/CapExResult;->REQUEST_TIMED_OUT:Lcom/sec/internal/ims/options/CapExResult;

    .line 12
    new-instance v0, Lcom/sec/internal/ims/options/CapExResult;

    const/16 v9, 0x8

    const-string v10, "INVALID_DATA"

    invoke-direct {v0, v10, v9}, Lcom/sec/internal/ims/options/CapExResult;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/options/CapExResult;->INVALID_DATA:Lcom/sec/internal/ims/options/CapExResult;

    .line 13
    new-instance v0, Lcom/sec/internal/ims/options/CapExResult;

    const/16 v10, 0x9

    const-string v11, "NETWORK_ERROR"

    invoke-direct {v0, v11, v10}, Lcom/sec/internal/ims/options/CapExResult;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/options/CapExResult;->NETWORK_ERROR:Lcom/sec/internal/ims/options/CapExResult;

    .line 14
    new-instance v0, Lcom/sec/internal/ims/options/CapExResult;

    const/16 v11, 0xa

    const-string v12, "USER_AVAILABLE_OFFLINE"

    invoke-direct {v0, v12, v11}, Lcom/sec/internal/ims/options/CapExResult;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/options/CapExResult;->USER_AVAILABLE_OFFLINE:Lcom/sec/internal/ims/options/CapExResult;

    .line 15
    new-instance v0, Lcom/sec/internal/ims/options/CapExResult;

    const/16 v12, 0xb

    const-string v13, "UNCLASSIFIED_ERROR"

    invoke-direct {v0, v13, v12}, Lcom/sec/internal/ims/options/CapExResult;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/options/CapExResult;->UNCLASSIFIED_ERROR:Lcom/sec/internal/ims/options/CapExResult;

    .line 16
    new-instance v0, Lcom/sec/internal/ims/options/CapExResult;

    const/16 v13, 0xc

    const-string v14, "USER_NOT_REGISTERED"

    invoke-direct {v0, v14, v13}, Lcom/sec/internal/ims/options/CapExResult;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/options/CapExResult;->USER_NOT_REGISTERED:Lcom/sec/internal/ims/options/CapExResult;

    .line 3
    const/16 v0, 0xd

    new-array v0, v0, [Lcom/sec/internal/ims/options/CapExResult;

    sget-object v14, Lcom/sec/internal/ims/options/CapExResult;->SUCCESS:Lcom/sec/internal/ims/options/CapExResult;

    aput-object v14, v0, v1

    sget-object v1, Lcom/sec/internal/ims/options/CapExResult;->POLLING_SUCCESS:Lcom/sec/internal/ims/options/CapExResult;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/options/CapExResult;->FAILURE:Lcom/sec/internal/ims/options/CapExResult;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/options/CapExResult;->USER_NOT_FOUND:Lcom/sec/internal/ims/options/CapExResult;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/options/CapExResult;->DOES_NOT_EXIST_ANYWHERE:Lcom/sec/internal/ims/options/CapExResult;

    aput-object v1, v0, v5

    sget-object v1, Lcom/sec/internal/ims/options/CapExResult;->USER_UNAVAILABLE:Lcom/sec/internal/ims/options/CapExResult;

    aput-object v1, v0, v6

    sget-object v1, Lcom/sec/internal/ims/options/CapExResult;->FORBIDDEN_403:Lcom/sec/internal/ims/options/CapExResult;

    aput-object v1, v0, v7

    sget-object v1, Lcom/sec/internal/ims/options/CapExResult;->REQUEST_TIMED_OUT:Lcom/sec/internal/ims/options/CapExResult;

    aput-object v1, v0, v8

    sget-object v1, Lcom/sec/internal/ims/options/CapExResult;->INVALID_DATA:Lcom/sec/internal/ims/options/CapExResult;

    aput-object v1, v0, v9

    sget-object v1, Lcom/sec/internal/ims/options/CapExResult;->NETWORK_ERROR:Lcom/sec/internal/ims/options/CapExResult;

    aput-object v1, v0, v10

    sget-object v1, Lcom/sec/internal/ims/options/CapExResult;->USER_AVAILABLE_OFFLINE:Lcom/sec/internal/ims/options/CapExResult;

    aput-object v1, v0, v11

    sget-object v1, Lcom/sec/internal/ims/options/CapExResult;->UNCLASSIFIED_ERROR:Lcom/sec/internal/ims/options/CapExResult;

    aput-object v1, v0, v12

    sget-object v1, Lcom/sec/internal/ims/options/CapExResult;->USER_NOT_REGISTERED:Lcom/sec/internal/ims/options/CapExResult;

    aput-object v1, v0, v13

    sput-object v0, Lcom/sec/internal/ims/options/CapExResult;->$VALUES:[Lcom/sec/internal/ims/options/CapExResult;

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

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/options/CapExResult;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 3
    const-class v0, Lcom/sec/internal/ims/options/CapExResult;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/options/CapExResult;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/options/CapExResult;
    .locals 1

    .line 3
    sget-object v0, Lcom/sec/internal/ims/options/CapExResult;->$VALUES:[Lcom/sec/internal/ims/options/CapExResult;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/options/CapExResult;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/options/CapExResult;

    return-object v0
.end method
