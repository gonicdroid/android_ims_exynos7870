.class public final enum Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;
.super Ljava/lang/Enum;
.source "IMnoStrategy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ErrorNotificationId"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;

.field public static final enum EXCEED_MAXIMUM_RECIPIENTS:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;

.field public static final enum NONE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 73
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;

    const/4 v1, 0x0

    const-string v2, "NONE"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;->NONE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;

    .line 74
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;

    const/4 v2, 0x1

    const-string v3, "EXCEED_MAXIMUM_RECIPIENTS"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;->EXCEED_MAXIMUM_RECIPIENTS:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;

    .line 72
    const/4 v0, 0x2

    new-array v0, v0, [Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;

    sget-object v3, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;->NONE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;

    aput-object v3, v0, v1

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;->EXCEED_MAXIMUM_RECIPIENTS:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;

    aput-object v1, v0, v2

    sput-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;->$VALUES:[Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 72
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 72
    const-class v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;
    .locals 1

    .line 72
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;->$VALUES:[Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;

    return-object v0
.end method
