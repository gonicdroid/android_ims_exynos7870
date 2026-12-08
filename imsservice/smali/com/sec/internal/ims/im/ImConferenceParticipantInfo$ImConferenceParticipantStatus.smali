.class public final enum Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;
.super Ljava/lang/Enum;
.source "ImConferenceParticipantInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ImConferenceParticipantStatus"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

.field public static final enum ALERTING:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

.field public static final enum CONNECTED:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

.field public static final enum DIALING_IN:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

.field public static final enum DIALING_OUT:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

.field public static final enum DISCONNECTED:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

.field public static final enum DISCONNECTING:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

.field public static final enum INVALID:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

.field public static final enum MUTED_VIA_FOCUS:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

.field public static final enum ON_HOLD:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

.field public static final enum PENDING:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;


# direct methods
.method static constructor <clinit>()V
    .locals 12

    .line 51
    new-instance v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    const/4 v1, 0x0

    const-string v2, "CONNECTED"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;->CONNECTED:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    .line 57
    new-instance v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    const/4 v2, 0x1

    const-string v3, "DISCONNECTED"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;->DISCONNECTED:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    .line 67
    new-instance v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    const/4 v3, 0x2

    const-string v4, "ON_HOLD"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;->ON_HOLD:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    .line 73
    new-instance v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    const/4 v4, 0x3

    const-string v5, "ALERTING"

    invoke-direct {v0, v5, v4}, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;->ALERTING:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    .line 83
    new-instance v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    const/4 v5, 0x4

    const-string v6, "MUTED_VIA_FOCUS"

    invoke-direct {v0, v6, v5}, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;->MUTED_VIA_FOCUS:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    .line 89
    new-instance v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    const/4 v6, 0x5

    const-string v7, "PENDING"

    invoke-direct {v0, v7, v6}, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;->PENDING:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    .line 95
    new-instance v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    const/4 v7, 0x6

    const-string v8, "DIALING_IN"

    invoke-direct {v0, v8, v7}, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;->DIALING_IN:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    .line 101
    new-instance v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    const/4 v8, 0x7

    const-string v9, "DIALING_OUT"

    invoke-direct {v0, v9, v8}, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;->DIALING_OUT:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    .line 107
    new-instance v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    const/16 v9, 0x8

    const-string v10, "DISCONNECTING"

    invoke-direct {v0, v10, v9}, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;->DISCONNECTING:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    .line 112
    new-instance v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    const/16 v10, 0x9

    const-string v11, "INVALID"

    invoke-direct {v0, v11, v10}, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;->INVALID:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    .line 46
    const/16 v0, 0xa

    new-array v0, v0, [Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    sget-object v11, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;->CONNECTED:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    aput-object v11, v0, v1

    sget-object v1, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;->DISCONNECTED:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;->ON_HOLD:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;->ALERTING:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;->MUTED_VIA_FOCUS:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    aput-object v1, v0, v5

    sget-object v1, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;->PENDING:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    aput-object v1, v0, v6

    sget-object v1, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;->DIALING_IN:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    aput-object v1, v0, v7

    sget-object v1, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;->DIALING_OUT:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    aput-object v1, v0, v8

    sget-object v1, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;->DISCONNECTING:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    aput-object v1, v0, v9

    sget-object v1, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;->INVALID:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    aput-object v1, v0, v10

    sput-object v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;->$VALUES:[Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 46
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 46
    const-class v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;
    .locals 1

    .line 46
    sget-object v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;->$VALUES:[Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    return-object v0
.end method
