.class public final enum Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;
.super Ljava/lang/Enum;
.source "ImSessionInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/event/ImSessionInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "StartingReason"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

.field public static final enum AUTOMATIC_REJOINING:Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

.field public static final enum EXTENDING_1_1_TO_GROUP:Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

.field public static final enum NORMAL:Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

.field public static final enum RESTARTING:Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

.field public static final enum RESTARTING_WITH_NEW_ID:Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 35
    new-instance v0, Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    const/4 v1, 0x0

    const-string v2, "NORMAL"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;->NORMAL:Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    .line 36
    new-instance v0, Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    const/4 v2, 0x1

    const-string v3, "RESTARTING"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;->RESTARTING:Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    .line 37
    new-instance v0, Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    const/4 v3, 0x2

    const-string v4, "AUTOMATIC_REJOINING"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;->AUTOMATIC_REJOINING:Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    .line 38
    new-instance v0, Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    const/4 v4, 0x3

    const-string v5, "RESTARTING_WITH_NEW_ID"

    invoke-direct {v0, v5, v4}, Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;->RESTARTING_WITH_NEW_ID:Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    .line 39
    new-instance v0, Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    const/4 v5, 0x4

    const-string v6, "EXTENDING_1_1_TO_GROUP"

    invoke-direct {v0, v6, v5}, Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;->EXTENDING_1_1_TO_GROUP:Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    .line 34
    const/4 v0, 0x5

    new-array v0, v0, [Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    sget-object v6, Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;->NORMAL:Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    aput-object v6, v0, v1

    sget-object v1, Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;->RESTARTING:Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;->AUTOMATIC_REJOINING:Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;->RESTARTING_WITH_NEW_ID:Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;->EXTENDING_1_1_TO_GROUP:Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    aput-object v1, v0, v5

    sput-object v0, Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;->$VALUES:[Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 34
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 34
    const-class v0, Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;
    .locals 1

    .line 34
    sget-object v0, Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;->$VALUES:[Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    return-object v0
.end method
