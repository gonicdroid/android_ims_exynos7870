.class public final enum Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;
.super Ljava/lang/Enum;
.source "ImsCallSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/volte2/ImsCallSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "STATE"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

.field public static final enum AlertingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

.field public static final enum EndedCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

.field public static final enum EndingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

.field public static final enum HeldCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

.field public static final enum HoldingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

.field public static final enum HoldingVideo:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

.field public static final enum Idle:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

.field public static final enum InCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

.field public static final enum IncomingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

.field public static final enum ModifyRequested:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

.field public static final enum ModifyingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

.field public static final enum OutGoingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

.field public static final enum ReadyToCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

.field public static final enum ResumingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

.field public static final enum ResumingVideo:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

.field public static final enum VideoHeld:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;


# direct methods
.method static constructor <clinit>()V
    .locals 16

    .line 444
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    const/4 v1, 0x0

    const-string v2, "Idle"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->Idle:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    .line 445
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    const/4 v2, 0x1

    const-string v3, "ReadyToCall"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->ReadyToCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    .line 446
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    const/4 v3, 0x2

    const-string v4, "IncomingCall"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->IncomingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    .line 447
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    const/4 v4, 0x3

    const-string v5, "OutGoingCall"

    invoke-direct {v0, v5, v4}, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->OutGoingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    .line 448
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    const/4 v5, 0x4

    const-string v6, "AlertingCall"

    invoke-direct {v0, v6, v5}, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->AlertingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    .line 449
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    const/4 v6, 0x5

    const-string v7, "InCall"

    invoke-direct {v0, v7, v6}, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->InCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    .line 450
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    const/4 v7, 0x6

    const-string v8, "HoldingCall"

    invoke-direct {v0, v8, v7}, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->HoldingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    .line 451
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    const/4 v8, 0x7

    const-string v9, "HeldCall"

    invoke-direct {v0, v9, v8}, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->HeldCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    .line 452
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    const/16 v9, 0x8

    const-string v10, "ResumingCall"

    invoke-direct {v0, v10, v9}, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->ResumingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    .line 453
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    const/16 v10, 0x9

    const-string v11, "ModifyingCall"

    invoke-direct {v0, v11, v10}, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->ModifyingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    .line 454
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    const/16 v11, 0xa

    const-string v12, "ModifyRequested"

    invoke-direct {v0, v12, v11}, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->ModifyRequested:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    .line 455
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    const/16 v12, 0xb

    const-string v13, "HoldingVideo"

    invoke-direct {v0, v13, v12}, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->HoldingVideo:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    .line 456
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    const/16 v13, 0xc

    const-string v14, "VideoHeld"

    invoke-direct {v0, v14, v13}, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->VideoHeld:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    .line 457
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    const/16 v14, 0xd

    const-string v15, "ResumingVideo"

    invoke-direct {v0, v15, v14}, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->ResumingVideo:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    .line 458
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    const/16 v15, 0xe

    const-string v14, "EndingCall"

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->EndingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    .line 459
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    const-string v14, "EndedCall"

    const/16 v15, 0xf

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->EndedCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    .line 443
    const/16 v0, 0x10

    new-array v0, v0, [Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    sget-object v14, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->Idle:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    aput-object v14, v0, v1

    sget-object v1, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->ReadyToCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->IncomingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->OutGoingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->AlertingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    aput-object v1, v0, v5

    sget-object v1, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->InCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    aput-object v1, v0, v6

    sget-object v1, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->HoldingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    aput-object v1, v0, v7

    sget-object v1, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->HeldCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    aput-object v1, v0, v8

    sget-object v1, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->ResumingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    aput-object v1, v0, v9

    sget-object v1, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->ModifyingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    aput-object v1, v0, v10

    sget-object v1, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->ModifyRequested:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    aput-object v1, v0, v11

    sget-object v1, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->HoldingVideo:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    aput-object v1, v0, v12

    sget-object v1, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->VideoHeld:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    aput-object v1, v0, v13

    sget-object v1, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->ResumingVideo:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    const/16 v2, 0xd

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->EndingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    const/16 v2, 0xe

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->EndedCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    const/16 v2, 0xf

    aput-object v1, v0, v2

    sput-object v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->$VALUES:[Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 443
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 443
    const-class v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;
    .locals 1

    .line 443
    sget-object v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->$VALUES:[Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    return-object v0
.end method
