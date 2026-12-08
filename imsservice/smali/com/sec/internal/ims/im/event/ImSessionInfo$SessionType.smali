.class public final enum Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;
.super Ljava/lang/Enum;
.source "ImSessionInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/event/ImSessionInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "SessionType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;

.field public static final enum NORMAL:Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;

.field public static final enum SNF_NOTIFICATION_SESSION:Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;

.field public static final enum SNF_SESSION:Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 43
    new-instance v0, Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;

    const/4 v1, 0x0

    const-string v2, "NORMAL"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;->NORMAL:Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;

    .line 44
    new-instance v0, Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;

    const/4 v2, 0x1

    const-string v3, "SNF_SESSION"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;->SNF_SESSION:Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;

    .line 45
    new-instance v0, Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;

    const/4 v3, 0x2

    const-string v4, "SNF_NOTIFICATION_SESSION"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;->SNF_NOTIFICATION_SESSION:Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;

    .line 42
    const/4 v0, 0x3

    new-array v0, v0, [Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;

    sget-object v4, Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;->NORMAL:Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;

    aput-object v4, v0, v1

    sget-object v1, Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;->SNF_SESSION:Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;->SNF_NOTIFICATION_SESSION:Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;

    aput-object v1, v0, v3

    sput-object v0, Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;->$VALUES:[Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 42
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 42
    const-class v0, Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;
    .locals 1

    .line 42
    sget-object v0, Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;->$VALUES:[Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;

    return-object v0
.end method
