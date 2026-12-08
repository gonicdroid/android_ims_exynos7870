.class public final enum Lcom/sec/internal/ims/im/ImSession$SessionState;
.super Ljava/lang/Enum;
.source "ImSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/ImSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "SessionState"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/im/ImSession$SessionState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/im/ImSession$SessionState;

.field public static final enum CLOSED:Lcom/sec/internal/ims/im/ImSession$SessionState;

.field public static final enum CLOSING:Lcom/sec/internal/ims/im/ImSession$SessionState;

.field public static final enum ESTABLISHED:Lcom/sec/internal/ims/im/ImSession$SessionState;

.field public static final enum FAILED_MEDIA:Lcom/sec/internal/ims/im/ImSession$SessionState;

.field public static final enum INITIAL:Lcom/sec/internal/ims/im/ImSession$SessionState;

.field public static final enum STARTING:Lcom/sec/internal/ims/im/ImSession$SessionState;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 264
    new-instance v0, Lcom/sec/internal/ims/im/ImSession$SessionState;

    const/4 v1, 0x0

    const-string v2, "INITIAL"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/im/ImSession$SessionState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImSession$SessionState;->INITIAL:Lcom/sec/internal/ims/im/ImSession$SessionState;

    .line 265
    new-instance v0, Lcom/sec/internal/ims/im/ImSession$SessionState;

    const/4 v2, 0x1

    const-string v3, "STARTING"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/im/ImSession$SessionState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImSession$SessionState;->STARTING:Lcom/sec/internal/ims/im/ImSession$SessionState;

    .line 266
    new-instance v0, Lcom/sec/internal/ims/im/ImSession$SessionState;

    const/4 v3, 0x2

    const-string v4, "ESTABLISHED"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/im/ImSession$SessionState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImSession$SessionState;->ESTABLISHED:Lcom/sec/internal/ims/im/ImSession$SessionState;

    .line 267
    new-instance v0, Lcom/sec/internal/ims/im/ImSession$SessionState;

    const/4 v4, 0x3

    const-string v5, "CLOSING"

    invoke-direct {v0, v5, v4}, Lcom/sec/internal/ims/im/ImSession$SessionState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImSession$SessionState;->CLOSING:Lcom/sec/internal/ims/im/ImSession$SessionState;

    .line 268
    new-instance v0, Lcom/sec/internal/ims/im/ImSession$SessionState;

    const/4 v5, 0x4

    const-string v6, "CLOSED"

    invoke-direct {v0, v6, v5}, Lcom/sec/internal/ims/im/ImSession$SessionState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImSession$SessionState;->CLOSED:Lcom/sec/internal/ims/im/ImSession$SessionState;

    .line 269
    new-instance v0, Lcom/sec/internal/ims/im/ImSession$SessionState;

    const/4 v6, 0x5

    const-string v7, "FAILED_MEDIA"

    invoke-direct {v0, v7, v6}, Lcom/sec/internal/ims/im/ImSession$SessionState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImSession$SessionState;->FAILED_MEDIA:Lcom/sec/internal/ims/im/ImSession$SessionState;

    .line 263
    const/4 v0, 0x6

    new-array v0, v0, [Lcom/sec/internal/ims/im/ImSession$SessionState;

    sget-object v7, Lcom/sec/internal/ims/im/ImSession$SessionState;->INITIAL:Lcom/sec/internal/ims/im/ImSession$SessionState;

    aput-object v7, v0, v1

    sget-object v1, Lcom/sec/internal/ims/im/ImSession$SessionState;->STARTING:Lcom/sec/internal/ims/im/ImSession$SessionState;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImSession$SessionState;->ESTABLISHED:Lcom/sec/internal/ims/im/ImSession$SessionState;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/im/ImSession$SessionState;->CLOSING:Lcom/sec/internal/ims/im/ImSession$SessionState;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/im/ImSession$SessionState;->CLOSED:Lcom/sec/internal/ims/im/ImSession$SessionState;

    aput-object v1, v0, v5

    sget-object v1, Lcom/sec/internal/ims/im/ImSession$SessionState;->FAILED_MEDIA:Lcom/sec/internal/ims/im/ImSession$SessionState;

    aput-object v1, v0, v6

    sput-object v0, Lcom/sec/internal/ims/im/ImSession$SessionState;->$VALUES:[Lcom/sec/internal/ims/im/ImSession$SessionState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 263
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession$SessionState;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 263
    const-class v0, Lcom/sec/internal/ims/im/ImSession$SessionState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImSession$SessionState;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/im/ImSession$SessionState;
    .locals 1

    .line 263
    sget-object v0, Lcom/sec/internal/ims/im/ImSession$SessionState;->$VALUES:[Lcom/sec/internal/ims/im/ImSession$SessionState;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/im/ImSession$SessionState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/im/ImSession$SessionState;

    return-object v0
.end method
