.class public final enum Lcom/sec/internal/ims/im/event/Result$Type;
.super Ljava/lang/Enum;
.source "Result.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/event/Result;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Type"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/im/event/Result$Type;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/im/event/Result$Type;

.field public static final enum DEDICATED_BEARER_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

.field public static final enum DEVICE_UNREGISTERED:Lcom/sec/internal/ims/im/event/Result$Type;

.field public static final enum ENGINE_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

.field public static final enum MSRP_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

.field public static final enum NETWORK_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

.field public static final enum NONE:Lcom/sec/internal/ims/im/event/Result$Type;

.field public static final enum REMOTE_PARTY_CANCELED:Lcom/sec/internal/ims/im/event/Result$Type;

.field public static final enum SESSION_RELEASE:Lcom/sec/internal/ims/im/event/Result$Type;

.field public static final enum SESSION_RSRC_UNAVAILABLE:Lcom/sec/internal/ims/im/event/Result$Type;

.field public static final enum SIP_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

.field public static final enum SIP_PROVISIONAL:Lcom/sec/internal/ims/im/event/Result$Type;

.field public static final enum SUCCESS:Lcom/sec/internal/ims/im/event/Result$Type;

.field public static final enum UNKNOWN_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;


# direct methods
.method static constructor <clinit>()V
    .locals 15

    .line 45
    new-instance v0, Lcom/sec/internal/ims/im/event/Result$Type;

    const/4 v1, 0x0

    const-string v2, "NONE"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/im/event/Result$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/event/Result$Type;->NONE:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 46
    new-instance v0, Lcom/sec/internal/ims/im/event/Result$Type;

    const/4 v2, 0x1

    const-string v3, "SUCCESS"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/im/event/Result$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/event/Result$Type;->SUCCESS:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 47
    new-instance v0, Lcom/sec/internal/ims/im/event/Result$Type;

    const/4 v3, 0x2

    const-string v4, "SIP_ERROR"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/im/event/Result$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/event/Result$Type;->SIP_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 48
    new-instance v0, Lcom/sec/internal/ims/im/event/Result$Type;

    const/4 v4, 0x3

    const-string v5, "MSRP_ERROR"

    invoke-direct {v0, v5, v4}, Lcom/sec/internal/ims/im/event/Result$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/event/Result$Type;->MSRP_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 49
    new-instance v0, Lcom/sec/internal/ims/im/event/Result$Type;

    const/4 v5, 0x4

    const-string v6, "ENGINE_ERROR"

    invoke-direct {v0, v6, v5}, Lcom/sec/internal/ims/im/event/Result$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/event/Result$Type;->ENGINE_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 50
    new-instance v0, Lcom/sec/internal/ims/im/event/Result$Type;

    const/4 v6, 0x5

    const-string v7, "SESSION_RELEASE"

    invoke-direct {v0, v7, v6}, Lcom/sec/internal/ims/im/event/Result$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/event/Result$Type;->SESSION_RELEASE:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 51
    new-instance v0, Lcom/sec/internal/ims/im/event/Result$Type;

    const/4 v7, 0x6

    const-string v8, "NETWORK_ERROR"

    invoke-direct {v0, v8, v7}, Lcom/sec/internal/ims/im/event/Result$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/event/Result$Type;->NETWORK_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 52
    new-instance v0, Lcom/sec/internal/ims/im/event/Result$Type;

    const/4 v8, 0x7

    const-string v9, "SESSION_RSRC_UNAVAILABLE"

    invoke-direct {v0, v9, v8}, Lcom/sec/internal/ims/im/event/Result$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/event/Result$Type;->SESSION_RSRC_UNAVAILABLE:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 53
    new-instance v0, Lcom/sec/internal/ims/im/event/Result$Type;

    const/16 v9, 0x8

    const-string v10, "REMOTE_PARTY_CANCELED"

    invoke-direct {v0, v10, v9}, Lcom/sec/internal/ims/im/event/Result$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/event/Result$Type;->REMOTE_PARTY_CANCELED:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 54
    new-instance v0, Lcom/sec/internal/ims/im/event/Result$Type;

    const/16 v10, 0x9

    const-string v11, "DEVICE_UNREGISTERED"

    invoke-direct {v0, v11, v10}, Lcom/sec/internal/ims/im/event/Result$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/event/Result$Type;->DEVICE_UNREGISTERED:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 55
    new-instance v0, Lcom/sec/internal/ims/im/event/Result$Type;

    const/16 v11, 0xa

    const-string v12, "SIP_PROVISIONAL"

    invoke-direct {v0, v12, v11}, Lcom/sec/internal/ims/im/event/Result$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/event/Result$Type;->SIP_PROVISIONAL:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 56
    new-instance v0, Lcom/sec/internal/ims/im/event/Result$Type;

    const/16 v12, 0xb

    const-string v13, "UNKNOWN_ERROR"

    invoke-direct {v0, v13, v12}, Lcom/sec/internal/ims/im/event/Result$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/event/Result$Type;->UNKNOWN_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 57
    new-instance v0, Lcom/sec/internal/ims/im/event/Result$Type;

    const/16 v13, 0xc

    const-string v14, "DEDICATED_BEARER_ERROR"

    invoke-direct {v0, v14, v13}, Lcom/sec/internal/ims/im/event/Result$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/event/Result$Type;->DEDICATED_BEARER_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 44
    const/16 v0, 0xd

    new-array v0, v0, [Lcom/sec/internal/ims/im/event/Result$Type;

    sget-object v14, Lcom/sec/internal/ims/im/event/Result$Type;->NONE:Lcom/sec/internal/ims/im/event/Result$Type;

    aput-object v14, v0, v1

    sget-object v1, Lcom/sec/internal/ims/im/event/Result$Type;->SUCCESS:Lcom/sec/internal/ims/im/event/Result$Type;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/event/Result$Type;->SIP_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/im/event/Result$Type;->MSRP_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/im/event/Result$Type;->ENGINE_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    aput-object v1, v0, v5

    sget-object v1, Lcom/sec/internal/ims/im/event/Result$Type;->SESSION_RELEASE:Lcom/sec/internal/ims/im/event/Result$Type;

    aput-object v1, v0, v6

    sget-object v1, Lcom/sec/internal/ims/im/event/Result$Type;->NETWORK_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    aput-object v1, v0, v7

    sget-object v1, Lcom/sec/internal/ims/im/event/Result$Type;->SESSION_RSRC_UNAVAILABLE:Lcom/sec/internal/ims/im/event/Result$Type;

    aput-object v1, v0, v8

    sget-object v1, Lcom/sec/internal/ims/im/event/Result$Type;->REMOTE_PARTY_CANCELED:Lcom/sec/internal/ims/im/event/Result$Type;

    aput-object v1, v0, v9

    sget-object v1, Lcom/sec/internal/ims/im/event/Result$Type;->DEVICE_UNREGISTERED:Lcom/sec/internal/ims/im/event/Result$Type;

    aput-object v1, v0, v10

    sget-object v1, Lcom/sec/internal/ims/im/event/Result$Type;->SIP_PROVISIONAL:Lcom/sec/internal/ims/im/event/Result$Type;

    aput-object v1, v0, v11

    sget-object v1, Lcom/sec/internal/ims/im/event/Result$Type;->UNKNOWN_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    aput-object v1, v0, v12

    sget-object v1, Lcom/sec/internal/ims/im/event/Result$Type;->DEDICATED_BEARER_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    aput-object v1, v0, v13

    sput-object v0, Lcom/sec/internal/ims/im/event/Result$Type;->$VALUES:[Lcom/sec/internal/ims/im/event/Result$Type;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 44
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/im/event/Result$Type;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 44
    const-class v0, Lcom/sec/internal/ims/im/event/Result$Type;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/event/Result$Type;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/im/event/Result$Type;
    .locals 1

    .line 44
    sget-object v0, Lcom/sec/internal/ims/im/event/Result$Type;->$VALUES:[Lcom/sec/internal/ims/im/event/Result$Type;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/im/event/Result$Type;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/im/event/Result$Type;

    return-object v0
.end method
