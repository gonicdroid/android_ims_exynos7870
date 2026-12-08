.class Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;
.super Ljava/lang/Object;
.source "OptionsRequestController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/options/OptionsRequestController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "OptionsRequest"
.end annotation


# static fields
.field public static final DONE:I = 0x2

.field public static final FAILED:I = 0x3

.field public static final INIT:I = 0x0

.field public static final REQUESTED:I = 0x1


# instance fields
.field private isIncoming:Z

.field private lastSeen:I

.field private mExtFeature:Ljava/lang/String;

.field private final mMyFeatures:J

.field private mPhoneId:I

.field private mState:I

.field private mTimestamp:Ljava/util/Date;

.field private final mUri:Lcom/sec/ims/util/ImsUri;

.field private txId:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/sec/ims/util/ImsUri;JILjava/lang/String;)V
    .locals 2
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p2, "myFeatures"    # J
    .param p4, "phoneId"    # I
    .param p5, "extFeature"    # Ljava/lang/String;

    .line 423
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 418
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->isIncoming:Z

    .line 419
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->txId:Ljava/lang/String;

    .line 424
    iput-object p1, p0, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->mUri:Lcom/sec/ims/util/ImsUri;

    .line 425
    iput-wide p2, p0, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->mMyFeatures:J

    .line 426
    iput v0, p0, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->mState:I

    .line 427
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->mTimestamp:Ljava/util/Date;

    .line 428
    iput p4, p0, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->mPhoneId:I

    .line 429
    const/4 v0, -0x1

    iput v0, p0, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->lastSeen:I

    .line 430
    iput-object p5, p0, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->mExtFeature:Ljava/lang/String;

    .line 431
    return-void
.end method


# virtual methods
.method public getExtFeature()Ljava/lang/String;
    .locals 1

    .line 461
    iget-object v0, p0, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->mExtFeature:Ljava/lang/String;

    return-object v0
.end method

.method public getLastSeen()I
    .locals 1

    .line 476
    iget v0, p0, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->lastSeen:I

    return v0
.end method

.method public getMyFeatures()J
    .locals 2

    .line 450
    iget-wide v0, p0, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->mMyFeatures:J

    return-wide v0
.end method

.method public getPhoneId()I
    .locals 1

    .line 446
    iget v0, p0, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->mPhoneId:I

    return v0
.end method

.method public getState()I
    .locals 1

    .line 438
    iget v0, p0, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->mState:I

    return v0
.end method

.method public getTimestamp()Ljava/util/Date;
    .locals 1

    .line 454
    iget-object v0, p0, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->mTimestamp:Ljava/util/Date;

    return-object v0
.end method

.method public getTxId()Ljava/lang/String;
    .locals 1

    .line 468
    iget-object v0, p0, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->txId:Ljava/lang/String;

    return-object v0
.end method

.method public getUri()Lcom/sec/ims/util/ImsUri;
    .locals 1

    .line 442
    iget-object v0, p0, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->mUri:Lcom/sec/ims/util/ImsUri;

    return-object v0
.end method

.method public isIncoming()Z
    .locals 1

    .line 458
    iget-boolean v0, p0, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->isIncoming:Z

    return v0
.end method

.method public setExtFeature(Ljava/lang/String;)V
    .locals 0
    .param p1, "extFeature"    # Ljava/lang/String;

    .line 484
    iput-object p1, p0, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->mExtFeature:Ljava/lang/String;

    .line 485
    return-void
.end method

.method public setIncoming(Z)V
    .locals 0
    .param p1, "incoming"    # Z

    .line 464
    iput-boolean p1, p0, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->isIncoming:Z

    .line 465
    return-void
.end method

.method public setLastSeen(I)V
    .locals 0
    .param p1, "lastSeen"    # I

    .line 480
    iput p1, p0, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->lastSeen:I

    .line 481
    return-void
.end method

.method public setState(I)V
    .locals 0
    .param p1, "state"    # I

    .line 434
    iput p1, p0, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->mState:I

    .line 435
    return-void
.end method

.method public setTxId(Ljava/lang/String;)V
    .locals 0
    .param p1, "txId"    # Ljava/lang/String;

    .line 472
    iput-object p1, p0, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->txId:Ljava/lang/String;

    .line 473
    return-void
.end method
