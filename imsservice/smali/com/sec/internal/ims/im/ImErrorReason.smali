.class public final enum Lcom/sec/internal/ims/im/ImErrorReason;
.super Ljava/lang/Enum;
.source "ImErrorReason.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/im/ImErrorReason;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/im/ImErrorReason;

.field public static final enum ENGINE_ERROR:Lcom/sec/internal/ims/im/ImErrorReason;

.field public static final enum FORBIDDEN_SERVICE_NOT_AUTHORIZED:Lcom/sec/internal/ims/im/ImErrorReason;

.field public static final enum FRAMEWORK_ERROR_FALLBACKFAILED:Lcom/sec/internal/ims/im/ImErrorReason;

.field public static final enum ILLEGAL_SESSION_STATE:Lcom/sec/internal/ims/im/ImErrorReason;

.field public static final enum INVALID:Lcom/sec/internal/ims/im/ImErrorReason;

.field public static final enum INVALID_ICON_PATH:Lcom/sec/internal/ims/im/ImErrorReason;

.field public static final enum NO_SESSION:Lcom/sec/internal/ims/im/ImErrorReason;

.field public static final enum PARTICIPANT_ALREADY_LEFT:Lcom/sec/internal/ims/im/ImErrorReason;


# instance fields
.field private final mInfo:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 11

    .line 24
    new-instance v0, Lcom/sec/internal/ims/im/ImErrorReason;

    const/4 v1, 0x0

    const-string v2, "INVALID"

    const-string v3, "Invalid error"

    invoke-direct {v0, v2, v1, v3}, Lcom/sec/internal/ims/im/ImErrorReason;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/im/ImErrorReason;->INVALID:Lcom/sec/internal/ims/im/ImErrorReason;

    .line 29
    new-instance v0, Lcom/sec/internal/ims/im/ImErrorReason;

    const/4 v2, 0x1

    const-string v3, "ENGINE_ERROR"

    const-string v4, "Engine error"

    invoke-direct {v0, v3, v2, v4}, Lcom/sec/internal/ims/im/ImErrorReason;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/im/ImErrorReason;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImErrorReason;

    .line 34
    new-instance v0, Lcom/sec/internal/ims/im/ImErrorReason;

    const/4 v3, 0x2

    const-string v4, "ILLEGAL_SESSION_STATE"

    const-string v5, "Illegal session state"

    invoke-direct {v0, v4, v3, v5}, Lcom/sec/internal/ims/im/ImErrorReason;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/im/ImErrorReason;->ILLEGAL_SESSION_STATE:Lcom/sec/internal/ims/im/ImErrorReason;

    .line 40
    new-instance v0, Lcom/sec/internal/ims/im/ImErrorReason;

    const/4 v4, 0x3

    const-string v5, "FRAMEWORK_ERROR_FALLBACKFAILED"

    const-string v6, "fallback error"

    invoke-direct {v0, v5, v4, v6}, Lcom/sec/internal/ims/im/ImErrorReason;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/im/ImErrorReason;->FRAMEWORK_ERROR_FALLBACKFAILED:Lcom/sec/internal/ims/im/ImErrorReason;

    .line 45
    new-instance v0, Lcom/sec/internal/ims/im/ImErrorReason;

    const/4 v5, 0x4

    const-string v6, "FORBIDDEN_SERVICE_NOT_AUTHORIZED"

    const-string v7, "Service not authorized"

    invoke-direct {v0, v6, v5, v7}, Lcom/sec/internal/ims/im/ImErrorReason;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/im/ImErrorReason;->FORBIDDEN_SERVICE_NOT_AUTHORIZED:Lcom/sec/internal/ims/im/ImErrorReason;

    .line 50
    new-instance v0, Lcom/sec/internal/ims/im/ImErrorReason;

    const/4 v6, 0x5

    const-string v7, "NO_SESSION"

    const-string v8, "Session doesn\'t exist in framework"

    invoke-direct {v0, v7, v6, v8}, Lcom/sec/internal/ims/im/ImErrorReason;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/im/ImErrorReason;->NO_SESSION:Lcom/sec/internal/ims/im/ImErrorReason;

    .line 55
    new-instance v0, Lcom/sec/internal/ims/im/ImErrorReason;

    const/4 v7, 0x6

    const-string v8, "PARTICIPANT_ALREADY_LEFT"

    const-string v9, "All participant left"

    invoke-direct {v0, v8, v7, v9}, Lcom/sec/internal/ims/im/ImErrorReason;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/im/ImErrorReason;->PARTICIPANT_ALREADY_LEFT:Lcom/sec/internal/ims/im/ImErrorReason;

    .line 60
    new-instance v0, Lcom/sec/internal/ims/im/ImErrorReason;

    const/4 v8, 0x7

    const-string v9, "INVALID_ICON_PATH"

    const-string v10, "Invalid"

    invoke-direct {v0, v9, v8, v10}, Lcom/sec/internal/ims/im/ImErrorReason;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/im/ImErrorReason;->INVALID_ICON_PATH:Lcom/sec/internal/ims/im/ImErrorReason;

    .line 19
    const/16 v0, 0x8

    new-array v0, v0, [Lcom/sec/internal/ims/im/ImErrorReason;

    sget-object v9, Lcom/sec/internal/ims/im/ImErrorReason;->INVALID:Lcom/sec/internal/ims/im/ImErrorReason;

    aput-object v9, v0, v1

    sget-object v1, Lcom/sec/internal/ims/im/ImErrorReason;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImErrorReason;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImErrorReason;->ILLEGAL_SESSION_STATE:Lcom/sec/internal/ims/im/ImErrorReason;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/im/ImErrorReason;->FRAMEWORK_ERROR_FALLBACKFAILED:Lcom/sec/internal/ims/im/ImErrorReason;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/im/ImErrorReason;->FORBIDDEN_SERVICE_NOT_AUTHORIZED:Lcom/sec/internal/ims/im/ImErrorReason;

    aput-object v1, v0, v5

    sget-object v1, Lcom/sec/internal/ims/im/ImErrorReason;->NO_SESSION:Lcom/sec/internal/ims/im/ImErrorReason;

    aput-object v1, v0, v6

    sget-object v1, Lcom/sec/internal/ims/im/ImErrorReason;->PARTICIPANT_ALREADY_LEFT:Lcom/sec/internal/ims/im/ImErrorReason;

    aput-object v1, v0, v7

    sget-object v1, Lcom/sec/internal/ims/im/ImErrorReason;->INVALID_ICON_PATH:Lcom/sec/internal/ims/im/ImErrorReason;

    aput-object v1, v0, v8

    sput-object v0, Lcom/sec/internal/ims/im/ImErrorReason;->$VALUES:[Lcom/sec/internal/ims/im/ImErrorReason;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .param p3, "info"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 67
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 68
    iput-object p3, p0, Lcom/sec/internal/ims/im/ImErrorReason;->mInfo:Ljava/lang/String;

    .line 69
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImErrorReason;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 19
    const-class v0, Lcom/sec/internal/ims/im/ImErrorReason;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImErrorReason;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/im/ImErrorReason;
    .locals 1

    .line 19
    sget-object v0, Lcom/sec/internal/ims/im/ImErrorReason;->$VALUES:[Lcom/sec/internal/ims/im/ImErrorReason;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/im/ImErrorReason;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/im/ImErrorReason;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 1

    .line 73
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImErrorReason;->mInfo:Ljava/lang/String;

    return-object v0
.end method
