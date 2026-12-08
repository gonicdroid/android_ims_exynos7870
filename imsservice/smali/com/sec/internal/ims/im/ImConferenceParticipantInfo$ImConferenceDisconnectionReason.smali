.class public final enum Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;
.super Ljava/lang/Enum;
.source "ImConferenceParticipantInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ImConferenceDisconnectionReason"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;

.field public static final enum BOOTED:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;

.field public static final enum BUSY:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;

.field public static final enum DEPARTED:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;

.field public static final enum FAILED:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 119
    new-instance v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;

    const/4 v1, 0x0

    const-string v2, "DEPARTED"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;->DEPARTED:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;

    .line 127
    new-instance v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;

    const/4 v2, 0x1

    const-string v3, "BOOTED"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;->BOOTED:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;

    .line 134
    new-instance v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;

    const/4 v3, 0x2

    const-string v4, "FAILED"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;->FAILED:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;

    .line 142
    new-instance v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;

    const/4 v4, 0x3

    const-string v5, "BUSY"

    invoke-direct {v0, v5, v4}, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;->BUSY:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;

    .line 115
    const/4 v0, 0x4

    new-array v0, v0, [Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;

    sget-object v5, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;->DEPARTED:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;

    aput-object v5, v0, v1

    sget-object v1, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;->BOOTED:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;->FAILED:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;->BUSY:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;

    aput-object v1, v0, v4

    sput-object v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;->$VALUES:[Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 115
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 115
    const-class v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;
    .locals 1

    .line 115
    sget-object v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;->$VALUES:[Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;

    return-object v0
.end method
