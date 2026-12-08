.class public final enum Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;
.super Ljava/lang/Enum;
.source "ImsUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/config/ImsUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "PdnFailReason"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;

.field public static final enum ACTIVATION_REJECT_GGSN:Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;

.field public static final enum INSUFFICIENT_RESOURCES:Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;

.field public static final enum MISSING_UNKNOWN_APN:Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;

.field public static final enum MULTI_CONN_TO_SAME_PDN_NOT_ALLOWED:Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;

.field public static final enum NOT_DEFINED:Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;

.field public static final enum PDN_THROTTLED:Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;

.field public static final enum SERVICE_OPTION_NOT_SUBSCRIBED:Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;

.field public static final enum SERVICE_OPTION_NOT_SUPPORTED:Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;


# instance fields
.field private final mFailCause:I


# direct methods
.method static constructor <clinit>()V
    .locals 11

    .line 1359
    new-instance v0, Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;

    const/4 v1, 0x0

    const-string v2, "PDN_THROTTLED"

    const/4 v3, -0x8

    invoke-direct {v0, v2, v1, v3}, Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;->PDN_THROTTLED:Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;

    .line 1360
    new-instance v0, Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;

    const/4 v2, 0x1

    const-string v3, "NOT_DEFINED"

    const/4 v4, -0x1

    invoke-direct {v0, v3, v2, v4}, Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;->NOT_DEFINED:Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;

    .line 1361
    new-instance v0, Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;

    const/4 v3, 0x2

    const-string v4, "INSUFFICIENT_RESOURCES"

    const/16 v5, 0x1a

    invoke-direct {v0, v4, v3, v5}, Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;->INSUFFICIENT_RESOURCES:Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;

    .line 1362
    new-instance v0, Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;

    const/4 v4, 0x3

    const-string v5, "MISSING_UNKNOWN_APN"

    const/16 v6, 0x1b

    invoke-direct {v0, v5, v4, v6}, Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;->MISSING_UNKNOWN_APN:Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;

    .line 1363
    new-instance v0, Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;

    const/4 v5, 0x4

    const-string v6, "ACTIVATION_REJECT_GGSN"

    const/16 v7, 0x1e

    invoke-direct {v0, v6, v5, v7}, Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;->ACTIVATION_REJECT_GGSN:Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;

    .line 1364
    new-instance v0, Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;

    const/4 v6, 0x5

    const-string v7, "SERVICE_OPTION_NOT_SUPPORTED"

    const/16 v8, 0x20

    invoke-direct {v0, v7, v6, v8}, Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;->SERVICE_OPTION_NOT_SUPPORTED:Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;

    .line 1365
    new-instance v0, Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;

    const/4 v7, 0x6

    const-string v8, "MULTI_CONN_TO_SAME_PDN_NOT_ALLOWED"

    const/16 v9, 0x37

    invoke-direct {v0, v8, v7, v9}, Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;->MULTI_CONN_TO_SAME_PDN_NOT_ALLOWED:Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;

    .line 1366
    new-instance v0, Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;

    const/4 v8, 0x7

    const-string v9, "SERVICE_OPTION_NOT_SUBSCRIBED"

    const/16 v10, 0x21

    invoke-direct {v0, v9, v8, v10}, Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;->SERVICE_OPTION_NOT_SUBSCRIBED:Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;

    .line 1358
    const/16 v0, 0x8

    new-array v0, v0, [Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;

    sget-object v9, Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;->PDN_THROTTLED:Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;

    aput-object v9, v0, v1

    sget-object v1, Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;->NOT_DEFINED:Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;->INSUFFICIENT_RESOURCES:Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;->MISSING_UNKNOWN_APN:Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;->ACTIVATION_REJECT_GGSN:Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;

    aput-object v1, v0, v5

    sget-object v1, Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;->SERVICE_OPTION_NOT_SUPPORTED:Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;

    aput-object v1, v0, v6

    sget-object v1, Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;->MULTI_CONN_TO_SAME_PDN_NOT_ALLOWED:Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;

    aput-object v1, v0, v7

    sget-object v1, Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;->SERVICE_OPTION_NOT_SUBSCRIBED:Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;

    aput-object v1, v0, v8

    sput-object v0, Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;->$VALUES:[Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .param p3, "failCause"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 1370
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 1371
    iput p3, p0, Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;->mFailCause:I

    .line 1372
    return-void
.end method

.method public static valueOf(I)Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;
    .locals 6
    .param p0, "failCause"    # I

    .line 1375
    sget-object v0, Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;->NOT_DEFINED:Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;

    .line 1376
    .local v0, "result":Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;->values()[Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v1, v3

    .line 1377
    .local v4, "pdnFail":Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;
    iget v5, v4, Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;->mFailCause:I

    if-ne v5, p0, :cond_0

    .line 1378
    move-object v0, v4

    .line 1379
    goto :goto_1

    .line 1376
    .end local v4    # "pdnFail":Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1383
    :cond_1
    :goto_1
    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 1358
    const-class v0, Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;
    .locals 1

    .line 1358
    sget-object v0, Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;->$VALUES:[Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/config/ImsUtil$PdnFailReason;

    return-object v0
.end method
