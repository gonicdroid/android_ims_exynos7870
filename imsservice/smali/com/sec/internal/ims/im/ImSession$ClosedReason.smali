.class public final enum Lcom/sec/internal/ims/im/ImSession$ClosedReason;
.super Ljava/lang/Enum;
.source "ImSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/ImSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ClosedReason"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/im/ImSession$ClosedReason;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/im/ImSession$ClosedReason;

.field public static final enum ALL_PARTICIPANTS_LEFT:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

.field public static final enum CLOSED_BY_LOCAL:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

.field public static final enum CLOSED_BY_REMOTE:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

.field public static final enum CLOSED_INVOLUNTARILY:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

.field public static final enum CLOSED_WITH_408_REASON_CODE:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

.field public static final enum CLOSED_WITH_480_REASON_CODE:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

.field public static final enum GROUP_CHAT_DISMISSED:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

.field public static final enum KICKED_OUT_BY_LEADER:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

.field public static final enum LEFT_BY_SERVER:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

.field public static final enum MAX_GROUP_NUMBER_REACHED:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

.field public static final enum NONE:Lcom/sec/internal/ims/im/ImSession$ClosedReason;


# direct methods
.method static constructor <clinit>()V
    .locals 13

    .line 273
    new-instance v0, Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    const/4 v1, 0x0

    const-string v2, "NONE"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/im/ImSession$ClosedReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->NONE:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    .line 274
    new-instance v0, Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    const/4 v2, 0x1

    const-string v3, "CLOSED_BY_REMOTE"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/im/ImSession$ClosedReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->CLOSED_BY_REMOTE:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    .line 275
    new-instance v0, Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    const/4 v3, 0x2

    const-string v4, "CLOSED_BY_LOCAL"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/im/ImSession$ClosedReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->CLOSED_BY_LOCAL:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    .line 276
    new-instance v0, Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    const/4 v4, 0x3

    const-string v5, "CLOSED_INVOLUNTARILY"

    invoke-direct {v0, v5, v4}, Lcom/sec/internal/ims/im/ImSession$ClosedReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->CLOSED_INVOLUNTARILY:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    .line 277
    new-instance v0, Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    const/4 v5, 0x4

    const-string v6, "KICKED_OUT_BY_LEADER"

    invoke-direct {v0, v6, v5}, Lcom/sec/internal/ims/im/ImSession$ClosedReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->KICKED_OUT_BY_LEADER:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    .line 278
    new-instance v0, Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    const/4 v6, 0x5

    const-string v7, "GROUP_CHAT_DISMISSED"

    invoke-direct {v0, v7, v6}, Lcom/sec/internal/ims/im/ImSession$ClosedReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->GROUP_CHAT_DISMISSED:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    .line 279
    new-instance v0, Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    const/4 v7, 0x6

    const-string v8, "MAX_GROUP_NUMBER_REACHED"

    invoke-direct {v0, v8, v7}, Lcom/sec/internal/ims/im/ImSession$ClosedReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->MAX_GROUP_NUMBER_REACHED:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    .line 280
    new-instance v0, Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    const/4 v8, 0x7

    const-string v9, "CLOSED_WITH_480_REASON_CODE"

    invoke-direct {v0, v9, v8}, Lcom/sec/internal/ims/im/ImSession$ClosedReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->CLOSED_WITH_480_REASON_CODE:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    .line 281
    new-instance v0, Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    const/16 v9, 0x8

    const-string v10, "CLOSED_WITH_408_REASON_CODE"

    invoke-direct {v0, v10, v9}, Lcom/sec/internal/ims/im/ImSession$ClosedReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->CLOSED_WITH_408_REASON_CODE:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    .line 282
    new-instance v0, Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    const/16 v10, 0x9

    const-string v11, "LEFT_BY_SERVER"

    invoke-direct {v0, v11, v10}, Lcom/sec/internal/ims/im/ImSession$ClosedReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->LEFT_BY_SERVER:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    .line 283
    new-instance v0, Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    const/16 v11, 0xa

    const-string v12, "ALL_PARTICIPANTS_LEFT"

    invoke-direct {v0, v12, v11}, Lcom/sec/internal/ims/im/ImSession$ClosedReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->ALL_PARTICIPANTS_LEFT:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    .line 272
    const/16 v0, 0xb

    new-array v0, v0, [Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    sget-object v12, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->NONE:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    aput-object v12, v0, v1

    sget-object v1, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->CLOSED_BY_REMOTE:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->CLOSED_BY_LOCAL:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->CLOSED_INVOLUNTARILY:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->KICKED_OUT_BY_LEADER:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    aput-object v1, v0, v5

    sget-object v1, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->GROUP_CHAT_DISMISSED:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    aput-object v1, v0, v6

    sget-object v1, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->MAX_GROUP_NUMBER_REACHED:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    aput-object v1, v0, v7

    sget-object v1, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->CLOSED_WITH_480_REASON_CODE:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    aput-object v1, v0, v8

    sget-object v1, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->CLOSED_WITH_408_REASON_CODE:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    aput-object v1, v0, v9

    sget-object v1, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->LEFT_BY_SERVER:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    aput-object v1, v0, v10

    sget-object v1, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->ALL_PARTICIPANTS_LEFT:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    aput-object v1, v0, v11

    sput-object v0, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->$VALUES:[Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 272
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession$ClosedReason;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 272
    const-class v0, Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/im/ImSession$ClosedReason;
    .locals 1

    .line 272
    sget-object v0, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->$VALUES:[Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/im/ImSession$ClosedReason;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    return-object v0
.end method
