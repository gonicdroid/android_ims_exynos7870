.class public final enum Lcom/sec/internal/ims/im/ImSessionStopReason;
.super Ljava/lang/Enum;
.source "ImSessionStopReason.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/im/ImSessionStopReason;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/im/ImSessionStopReason;

.field public static final enum CLOSE_1_TO_1_SESSION:Lcom/sec/internal/ims/im/ImSessionStopReason;

.field public static final enum DEDICATED_BEARER_UNAVAILABLE_TIMEOUT:Lcom/sec/internal/ims/im/ImSessionStopReason;

.field public static final enum GC_FORCE_CLOSE:Lcom/sec/internal/ims/im/ImSessionStopReason;

.field public static final enum INVOLUNTARILY:Lcom/sec/internal/ims/im/ImSessionStopReason;

.field public static final enum NO_RESPONSE:Lcom/sec/internal/ims/im/ImSessionStopReason;

.field public static final enum VOLUNTARILY:Lcom/sec/internal/ims/im/ImSessionStopReason;


# instance fields
.field private final mCauseCode:I

.field private final mReasonText:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 11

    .line 17
    new-instance v0, Lcom/sec/internal/ims/im/ImSessionStopReason;

    const/4 v1, 0x0

    const-string v2, "Call completed"

    const/16 v3, 0xc8

    const-string v4, "VOLUNTARILY"

    invoke-direct {v0, v4, v1, v3, v2}, Lcom/sec/internal/ims/im/ImSessionStopReason;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/im/ImSessionStopReason;->VOLUNTARILY:Lcom/sec/internal/ims/im/ImSessionStopReason;

    .line 19
    new-instance v0, Lcom/sec/internal/ims/im/ImSessionStopReason;

    const-string v4, "Service Unavailable"

    const/16 v5, 0x1f7

    const/4 v6, 0x1

    const-string v7, "INVOLUNTARILY"

    invoke-direct {v0, v7, v6, v5, v4}, Lcom/sec/internal/ims/im/ImSessionStopReason;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/im/ImSessionStopReason;->INVOLUNTARILY:Lcom/sec/internal/ims/im/ImSessionStopReason;

    .line 21
    new-instance v0, Lcom/sec/internal/ims/im/ImSessionStopReason;

    const/4 v7, 0x2

    const-string v8, "DEDICATED_BEARER_UNAVAILABLE_TIMEOUT"

    invoke-direct {v0, v8, v7}, Lcom/sec/internal/ims/im/ImSessionStopReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImSessionStopReason;->DEDICATED_BEARER_UNAVAILABLE_TIMEOUT:Lcom/sec/internal/ims/im/ImSessionStopReason;

    .line 23
    new-instance v0, Lcom/sec/internal/ims/im/ImSessionStopReason;

    const/4 v8, 0x3

    const-string v9, "GC_FORCE_CLOSE"

    invoke-direct {v0, v9, v8, v3, v2}, Lcom/sec/internal/ims/im/ImSessionStopReason;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/im/ImSessionStopReason;->GC_FORCE_CLOSE:Lcom/sec/internal/ims/im/ImSessionStopReason;

    .line 25
    new-instance v0, Lcom/sec/internal/ims/im/ImSessionStopReason;

    const/4 v9, 0x4

    const-string v10, "NO_RESPONSE"

    invoke-direct {v0, v10, v9, v5, v4}, Lcom/sec/internal/ims/im/ImSessionStopReason;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/im/ImSessionStopReason;->NO_RESPONSE:Lcom/sec/internal/ims/im/ImSessionStopReason;

    .line 27
    new-instance v0, Lcom/sec/internal/ims/im/ImSessionStopReason;

    const/4 v4, 0x5

    const-string v5, "CLOSE_1_TO_1_SESSION"

    invoke-direct {v0, v5, v4, v3, v2}, Lcom/sec/internal/ims/im/ImSessionStopReason;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/im/ImSessionStopReason;->CLOSE_1_TO_1_SESSION:Lcom/sec/internal/ims/im/ImSessionStopReason;

    .line 14
    const/4 v0, 0x6

    new-array v0, v0, [Lcom/sec/internal/ims/im/ImSessionStopReason;

    sget-object v2, Lcom/sec/internal/ims/im/ImSessionStopReason;->VOLUNTARILY:Lcom/sec/internal/ims/im/ImSessionStopReason;

    aput-object v2, v0, v1

    sget-object v1, Lcom/sec/internal/ims/im/ImSessionStopReason;->INVOLUNTARILY:Lcom/sec/internal/ims/im/ImSessionStopReason;

    aput-object v1, v0, v6

    sget-object v1, Lcom/sec/internal/ims/im/ImSessionStopReason;->DEDICATED_BEARER_UNAVAILABLE_TIMEOUT:Lcom/sec/internal/ims/im/ImSessionStopReason;

    aput-object v1, v0, v7

    sget-object v1, Lcom/sec/internal/ims/im/ImSessionStopReason;->GC_FORCE_CLOSE:Lcom/sec/internal/ims/im/ImSessionStopReason;

    aput-object v1, v0, v8

    sget-object v1, Lcom/sec/internal/ims/im/ImSessionStopReason;->NO_RESPONSE:Lcom/sec/internal/ims/im/ImSessionStopReason;

    aput-object v1, v0, v9

    sget-object v1, Lcom/sec/internal/ims/im/ImSessionStopReason;->CLOSE_1_TO_1_SESSION:Lcom/sec/internal/ims/im/ImSessionStopReason;

    aput-object v1, v0, v4

    sput-object v0, Lcom/sec/internal/ims/im/ImSessionStopReason;->$VALUES:[Lcom/sec/internal/ims/im/ImSessionStopReason;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 32
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 33
    const/16 p1, 0x25b

    iput p1, p0, Lcom/sec/internal/ims/im/ImSessionStopReason;->mCauseCode:I

    .line 34
    const-string p1, ""

    iput-object p1, p0, Lcom/sec/internal/ims/im/ImSessionStopReason;->mReasonText:Ljava/lang/String;

    .line 35
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IILjava/lang/String;)V
    .locals 0
    .param p3, "causeCode"    # I
    .param p4, "reasonText"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 37
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 38
    iput p3, p0, Lcom/sec/internal/ims/im/ImSessionStopReason;->mCauseCode:I

    .line 39
    iput-object p4, p0, Lcom/sec/internal/ims/im/ImSessionStopReason;->mReasonText:Ljava/lang/String;

    .line 40
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSessionStopReason;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 14
    const-class v0, Lcom/sec/internal/ims/im/ImSessionStopReason;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImSessionStopReason;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/im/ImSessionStopReason;
    .locals 1

    .line 14
    sget-object v0, Lcom/sec/internal/ims/im/ImSessionStopReason;->$VALUES:[Lcom/sec/internal/ims/im/ImSessionStopReason;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/im/ImSessionStopReason;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/im/ImSessionStopReason;

    return-object v0
.end method


# virtual methods
.method public getCauseCode()I
    .locals 1

    .line 43
    iget v0, p0, Lcom/sec/internal/ims/im/ImSessionStopReason;->mCauseCode:I

    return v0
.end method

.method public getReasonText()Ljava/lang/String;
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSessionStopReason;->mReasonText:Ljava/lang/String;

    return-object v0
.end method
