.class public final enum Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;
.super Ljava/lang/Enum;
.source "CloudMessageBufferDBEventSchedulingRule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "MsgOperationFlag"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

.field public static final enum Delete:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

.field public static final enum Download:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

.field public static final enum Read:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

.field public static final enum Received:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

.field public static final enum Receiving:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

.field public static final enum SendFail:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

.field public static final enum Sending:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

.field public static final enum Sent:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

.field public static final enum StartFullSync:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

.field public static final enum StopSync:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

.field public static final enum UnRead:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

.field public static final enum Upload:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

.field public static final enum WipeOut:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;


# direct methods
.method static constructor <clinit>()V
    .locals 15

    .line 36
    new-instance v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    const/4 v1, 0x0

    const-string v2, "Receiving"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->Receiving:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    .line 37
    new-instance v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    const/4 v2, 0x1

    const-string v3, "Received"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->Received:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    .line 38
    new-instance v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    const/4 v3, 0x2

    const-string v4, "Sending"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->Sending:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    .line 39
    new-instance v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    const/4 v4, 0x3

    const-string v5, "Sent"

    invoke-direct {v0, v5, v4}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->Sent:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    .line 40
    new-instance v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    const/4 v5, 0x4

    const-string v6, "Read"

    invoke-direct {v0, v6, v5}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->Read:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    .line 41
    new-instance v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    const/4 v6, 0x5

    const-string v7, "UnRead"

    invoke-direct {v0, v7, v6}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->UnRead:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    .line 42
    new-instance v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    const/4 v7, 0x6

    const-string v8, "Delete"

    invoke-direct {v0, v8, v7}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->Delete:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    .line 43
    new-instance v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    const/4 v8, 0x7

    const-string v9, "SendFail"

    invoke-direct {v0, v9, v8}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->SendFail:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    .line 44
    new-instance v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    const/16 v9, 0x8

    const-string v10, "Upload"

    invoke-direct {v0, v10, v9}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->Upload:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    .line 45
    new-instance v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    const/16 v10, 0x9

    const-string v11, "Download"

    invoke-direct {v0, v11, v10}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->Download:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    .line 46
    new-instance v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    const/16 v11, 0xa

    const-string v12, "StartFullSync"

    invoke-direct {v0, v12, v11}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->StartFullSync:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    .line 47
    new-instance v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    const/16 v12, 0xb

    const-string v13, "StopSync"

    invoke-direct {v0, v13, v12}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->StopSync:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    .line 48
    new-instance v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    const/16 v13, 0xc

    const-string v14, "WipeOut"

    invoke-direct {v0, v14, v13}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->WipeOut:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    .line 35
    const/16 v0, 0xd

    new-array v0, v0, [Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    sget-object v14, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->Receiving:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    aput-object v14, v0, v1

    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->Received:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->Sending:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->Sent:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->Read:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    aput-object v1, v0, v5

    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->UnRead:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    aput-object v1, v0, v6

    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->Delete:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    aput-object v1, v0, v7

    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->SendFail:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    aput-object v1, v0, v8

    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->Upload:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    aput-object v1, v0, v9

    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->Download:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    aput-object v1, v0, v10

    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->StartFullSync:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    aput-object v1, v0, v11

    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->StopSync:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    aput-object v1, v0, v12

    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->WipeOut:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    aput-object v1, v0, v13

    sput-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->$VALUES:[Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 35
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 35
    const-class v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;
    .locals 1

    .line 35
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->$VALUES:[Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    return-object v0
.end method
