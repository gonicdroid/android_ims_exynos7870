.class public final enum Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;
.super Ljava/lang/Enum;
.source "ICapabilityExchangeControl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/options/ICapabilityExchangeControl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "RequestType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

.field public static final enum REQUEST_TYPE_CONTACT_CHANGE:Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

.field public static final enum REQUEST_TYPE_LAZY:Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

.field public static final enum REQUEST_TYPE_NONE:Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

.field public static final enum REQUEST_TYPE_PERIODIC:Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 11
    new-instance v0, Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    const/4 v1, 0x0

    const-string v2, "REQUEST_TYPE_NONE"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;->REQUEST_TYPE_NONE:Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    .line 12
    new-instance v0, Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    const/4 v2, 0x1

    const-string v3, "REQUEST_TYPE_LAZY"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;->REQUEST_TYPE_LAZY:Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    .line 13
    new-instance v0, Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    const/4 v3, 0x2

    const-string v4, "REQUEST_TYPE_PERIODIC"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;->REQUEST_TYPE_PERIODIC:Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    .line 14
    new-instance v0, Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    const/4 v4, 0x3

    const-string v5, "REQUEST_TYPE_CONTACT_CHANGE"

    invoke-direct {v0, v5, v4}, Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;->REQUEST_TYPE_CONTACT_CHANGE:Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    .line 10
    const/4 v0, 0x4

    new-array v0, v0, [Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    sget-object v5, Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;->REQUEST_TYPE_NONE:Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    aput-object v5, v0, v1

    sget-object v1, Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;->REQUEST_TYPE_LAZY:Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;->REQUEST_TYPE_PERIODIC:Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;->REQUEST_TYPE_CONTACT_CHANGE:Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    aput-object v1, v0, v4

    sput-object v0, Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;->$VALUES:[Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 10
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 10
    const-class v0, Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;
    .locals 1

    .line 10
    sget-object v0, Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;->$VALUES:[Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    return-object v0
.end method
