.class public final enum Lcom/sec/internal/omanetapi/common/data/NotificationFormat;
.super Ljava/lang/Enum;
.source "NotificationFormat.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/omanetapi/common/data/NotificationFormat;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/omanetapi/common/data/NotificationFormat;

.field public static final enum JSON:Lcom/sec/internal/omanetapi/common/data/NotificationFormat;

.field public static final enum XML:Lcom/sec/internal/omanetapi/common/data/NotificationFormat;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 5
    new-instance v0, Lcom/sec/internal/omanetapi/common/data/NotificationFormat;

    const/4 v1, 0x0

    const-string v2, "XML"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/omanetapi/common/data/NotificationFormat;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/omanetapi/common/data/NotificationFormat;->XML:Lcom/sec/internal/omanetapi/common/data/NotificationFormat;

    .line 6
    new-instance v0, Lcom/sec/internal/omanetapi/common/data/NotificationFormat;

    const/4 v2, 0x1

    const-string v3, "JSON"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/omanetapi/common/data/NotificationFormat;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/omanetapi/common/data/NotificationFormat;->JSON:Lcom/sec/internal/omanetapi/common/data/NotificationFormat;

    .line 4
    const/4 v0, 0x2

    new-array v0, v0, [Lcom/sec/internal/omanetapi/common/data/NotificationFormat;

    sget-object v3, Lcom/sec/internal/omanetapi/common/data/NotificationFormat;->XML:Lcom/sec/internal/omanetapi/common/data/NotificationFormat;

    aput-object v3, v0, v1

    sget-object v1, Lcom/sec/internal/omanetapi/common/data/NotificationFormat;->JSON:Lcom/sec/internal/omanetapi/common/data/NotificationFormat;

    aput-object v1, v0, v2

    sput-object v0, Lcom/sec/internal/omanetapi/common/data/NotificationFormat;->$VALUES:[Lcom/sec/internal/omanetapi/common/data/NotificationFormat;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 4
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/omanetapi/common/data/NotificationFormat;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 4
    const-class v0, Lcom/sec/internal/omanetapi/common/data/NotificationFormat;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/omanetapi/common/data/NotificationFormat;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/omanetapi/common/data/NotificationFormat;
    .locals 1

    .line 4
    sget-object v0, Lcom/sec/internal/omanetapi/common/data/NotificationFormat;->$VALUES:[Lcom/sec/internal/omanetapi/common/data/NotificationFormat;

    invoke-virtual {v0}, [Lcom/sec/internal/omanetapi/common/data/NotificationFormat;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/omanetapi/common/data/NotificationFormat;

    return-object v0
.end method
