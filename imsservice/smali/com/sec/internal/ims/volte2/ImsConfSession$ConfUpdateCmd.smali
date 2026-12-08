.class public final enum Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;
.super Ljava/lang/Enum;
.source "ImsConfSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/volte2/ImsConfSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ConfUpdateCmd"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;

.field public static final enum ADD_PARTICIPANT:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;

.field public static final enum REMOVE_PARTICIPANT:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;

.field public static final enum UNKNOWN:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 61
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;

    const/4 v1, 0x0

    const-string v2, "UNKNOWN"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;->UNKNOWN:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;

    .line 62
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;

    const/4 v2, 0x1

    const-string v3, "ADD_PARTICIPANT"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;->ADD_PARTICIPANT:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;

    .line 63
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;

    const/4 v3, 0x2

    const-string v4, "REMOVE_PARTICIPANT"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;->REMOVE_PARTICIPANT:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;

    .line 60
    const/4 v0, 0x3

    new-array v0, v0, [Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;

    sget-object v4, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;->UNKNOWN:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;

    aput-object v4, v0, v1

    sget-object v1, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;->ADD_PARTICIPANT:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;->REMOVE_PARTICIPANT:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;

    aput-object v1, v0, v3

    sput-object v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;->$VALUES:[Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 60
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 60
    const-class v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;
    .locals 1

    .line 60
    sget-object v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;->$VALUES:[Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 67
    sget-object v0, Lcom/sec/internal/ims/volte2/ImsConfSession$1;->$SwitchMap$com$sec$internal$ims$volte2$ImsConfSession$ConfUpdateCmd:[I

    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    .line 73
    const-string v0, "[Unknown]"

    return-object v0

    .line 71
    :cond_0
    const-string v0, "[REMOVE_PARTICIPANT]"

    return-object v0

    .line 69
    :cond_1
    const-string v0, "[ADD_PARTICIPANT]"

    return-object v0
.end method
