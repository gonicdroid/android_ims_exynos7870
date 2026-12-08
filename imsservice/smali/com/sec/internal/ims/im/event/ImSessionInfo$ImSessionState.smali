.class public final enum Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;
.super Ljava/lang/Enum;
.source "ImSessionInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/event/ImSessionInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ImSessionState"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

.field public static final enum ACCEPTING:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

.field public static final enum CLOSING:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

.field public static final enum ESTABLISHED:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

.field public static final enum INITIAL:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

.field public static final enum PENDING_INVITE:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

.field public static final enum STARTED:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

.field public static final enum STARTING:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 25
    new-instance v0, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    const/4 v1, 0x0

    const-string v2, "INITIAL"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->INITIAL:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    .line 26
    new-instance v0, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    const/4 v2, 0x1

    const-string v3, "PENDING_INVITE"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->PENDING_INVITE:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    .line 27
    new-instance v0, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    const/4 v3, 0x2

    const-string v4, "STARTING"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->STARTING:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    .line 28
    new-instance v0, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    const/4 v4, 0x3

    const-string v5, "STARTED"

    invoke-direct {v0, v5, v4}, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->STARTED:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    .line 29
    new-instance v0, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    const/4 v5, 0x4

    const-string v6, "ACCEPTING"

    invoke-direct {v0, v6, v5}, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->ACCEPTING:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    .line 30
    new-instance v0, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    const/4 v6, 0x5

    const-string v7, "ESTABLISHED"

    invoke-direct {v0, v7, v6}, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->ESTABLISHED:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    .line 31
    new-instance v0, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    const/4 v7, 0x6

    const-string v8, "CLOSING"

    invoke-direct {v0, v8, v7}, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->CLOSING:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    .line 24
    const/4 v0, 0x7

    new-array v0, v0, [Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    sget-object v8, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->INITIAL:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    aput-object v8, v0, v1

    sget-object v1, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->PENDING_INVITE:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->STARTING:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->STARTED:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->ACCEPTING:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    aput-object v1, v0, v5

    sget-object v1, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->ESTABLISHED:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    aput-object v1, v0, v6

    sget-object v1, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->CLOSING:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    aput-object v1, v0, v7

    sput-object v0, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->$VALUES:[Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 24
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 24
    const-class v0, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;
    .locals 1

    .line 24
    sget-object v0, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->$VALUES:[Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    return-object v0
.end method
