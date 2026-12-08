.class public Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;
.super Ljava/lang/Object;
.source "PdnController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/PdnController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "NetworkState"
.end annotation


# instance fields
.field private mCellLocation:Landroid/telephony/CellLocation;

.field private mDataConnectionState:Z

.field private mDataNetworkType:I

.field private mDataRegState:I

.field private mDataRoaming:Z

.field private mEmcbsIndication:Lcom/sec/internal/ims/util/EmcBsIndication;

.field private mEmergencyOnly:Z

.field private mEpdgAvailable:Z

.field private mInternationalRoaming:Z

.field private mIsEmergencyEpdgConnected:Z

.field private mIsEpdgConnected:Z

.field private mIsPsOnlyReg:Z

.field private mLastRequestedNetworkType:I

.field private mMobileDataNetworkType:I

.field private mMobileDataRegState:I

.field private mOperatorNumeric:Ljava/lang/String;

.field private mPendedEPDGWeakSignal:Z

.field private mSimSlot:I

.field private mSnapshotState:I

.field private mVoiceNetworkType:I

.field private mVoiceRegState:I

.field private mVoiceRoaming:Z

.field private mVopsIndication:Lcom/sec/internal/ims/util/VoPsIndication;


# direct methods
.method protected constructor <init>(II)V
    .locals 2
    .param p1, "simSlot"    # I
    .param p2, "subId"    # I

    .line 406
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 407
    iput p1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mSimSlot:I

    .line 408
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mDataNetworkType:I

    .line 409
    const/4 v1, 0x1

    iput v1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mDataRegState:I

    .line 410
    iput v1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mVoiceRegState:I

    .line 411
    iput v1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mMobileDataRegState:I

    .line 412
    sget v1, Lcom/sec/ims/extensions/ServiceStateExt;->SNAPSHOT_STATUS_DEACTIVATED:I

    iput v1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mSnapshotState:I

    .line 413
    iput v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mLastRequestedNetworkType:I

    .line 414
    return-void
.end method


# virtual methods
.method public getCellLocation()Landroid/telephony/CellLocation;
    .locals 1

    .line 501
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mCellLocation:Landroid/telephony/CellLocation;

    return-object v0
.end method

.method public getDataNetworkType()I
    .locals 1

    .line 429
    iget v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mDataNetworkType:I

    return v0
.end method

.method public getDataRegState()I
    .locals 1

    .line 449
    iget v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mDataRegState:I

    return v0
.end method

.method public getEmcBsIndication()Lcom/sec/internal/ims/util/EmcBsIndication;
    .locals 1

    .line 493
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mEmcbsIndication:Lcom/sec/internal/ims/util/EmcBsIndication;

    return-object v0
.end method

.method public getLastRequestedNetworkType()I
    .locals 1

    .line 477
    iget v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mLastRequestedNetworkType:I

    return v0
.end method

.method public getMobileDataNetworkType()I
    .locals 1

    .line 433
    iget v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mMobileDataNetworkType:I

    return v0
.end method

.method public getMobileDataRegState()I
    .locals 1

    .line 437
    iget v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mMobileDataRegState:I

    return v0
.end method

.method public getOperatorNumeric()Ljava/lang/String;
    .locals 1

    .line 533
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mOperatorNumeric:Ljava/lang/String;

    return-object v0
.end method

.method public getSimSlot()I
    .locals 1

    .line 417
    iget v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mSimSlot:I

    return v0
.end method

.method public getSnapshotState()I
    .locals 1

    .line 465
    iget v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mSnapshotState:I

    return v0
.end method

.method public getVoiceNetworkType()I
    .locals 1

    .line 581
    iget v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mVoiceNetworkType:I

    return v0
.end method

.method public getVoiceRegState()I
    .locals 1

    .line 457
    iget v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mVoiceRegState:I

    return v0
.end method

.method public getVopsIndication()Lcom/sec/internal/ims/util/VoPsIndication;
    .locals 1

    .line 485
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mVopsIndication:Lcom/sec/internal/ims/util/VoPsIndication;

    return-object v0
.end method

.method public isDataConnectedState()Z
    .locals 1

    .line 517
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mDataConnectionState:Z

    return v0
.end method

.method public isDataRoaming()Z
    .locals 1

    .line 513
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mDataRoaming:Z

    return v0
.end method

.method public isEmergencyEpdgConnected()Z
    .locals 1

    .line 573
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mIsEmergencyEpdgConnected:Z

    return v0
.end method

.method public isEmergencyOnly()Z
    .locals 1

    .line 541
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mEmergencyOnly:Z

    return v0
.end method

.method public isEpdgAVailable()Z
    .locals 1

    .line 565
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mEpdgAvailable:Z

    return v0
.end method

.method public isEpdgConnected()Z
    .locals 1

    .line 557
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mIsEpdgConnected:Z

    return v0
.end method

.method public isInternationalRoaming()Z
    .locals 1

    .line 597
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mInternationalRoaming:Z

    return v0
.end method

.method public isPendedEPDGWeakSignal()Z
    .locals 1

    .line 589
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mPendedEPDGWeakSignal:Z

    return v0
.end method

.method public isPsOnlyReg()Z
    .locals 1

    .line 549
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mIsPsOnlyReg:Z

    return v0
.end method

.method public isVoiceRoaming()Z
    .locals 1

    .line 525
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mVoiceRoaming:Z

    return v0
.end method

.method public setCellLocation(Landroid/telephony/CellLocation;)V
    .locals 0
    .param p1, "cl"    # Landroid/telephony/CellLocation;

    .line 497
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mCellLocation:Landroid/telephony/CellLocation;

    .line 498
    return-void
.end method

.method public setDataConnectionState(Z)V
    .locals 0
    .param p1, "isDataConnected"    # Z

    .line 509
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mDataConnectionState:Z

    .line 510
    return-void
.end method

.method public setDataNetworkType(I)V
    .locals 0
    .param p1, "dataNetworkType"    # I

    .line 421
    iput p1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mDataNetworkType:I

    .line 422
    return-void
.end method

.method public setDataRaoming(Z)V
    .locals 0
    .param p1, "isDataRoaming"    # Z

    .line 505
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mDataRoaming:Z

    .line 506
    return-void
.end method

.method public setDataRegState(I)V
    .locals 0
    .param p1, "dataRegState"    # I

    .line 445
    iput p1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mDataRegState:I

    .line 446
    return-void
.end method

.method public setEmcBsIndication(Lcom/sec/internal/ims/util/EmcBsIndication;)V
    .locals 0
    .param p1, "emc"    # Lcom/sec/internal/ims/util/EmcBsIndication;

    .line 489
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mEmcbsIndication:Lcom/sec/internal/ims/util/EmcBsIndication;

    .line 490
    return-void
.end method

.method public setEmergencyEpdgConnected(Z)V
    .locals 0
    .param p1, "isEmer"    # Z

    .line 569
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mIsEmergencyEpdgConnected:Z

    .line 570
    return-void
.end method

.method public setEmergencyOnly(Z)V
    .locals 0
    .param p1, "isEmer"    # Z

    .line 537
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mEmergencyOnly:Z

    .line 538
    return-void
.end method

.method public setEpdgAvailable(Z)V
    .locals 0
    .param p1, "isAvail"    # Z

    .line 561
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mEpdgAvailable:Z

    .line 562
    return-void
.end method

.method public setEpdgConnected(Z)V
    .locals 0
    .param p1, "isSet"    # Z

    .line 553
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mIsEpdgConnected:Z

    .line 554
    return-void
.end method

.method public setInternationalRoaming(Z)V
    .locals 0
    .param p1, "isInternationalRoaming"    # Z

    .line 593
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mInternationalRoaming:Z

    .line 594
    return-void
.end method

.method public setLastRequestedNetworkType()V
    .locals 1

    .line 469
    iget v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mDataNetworkType:I

    iput v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mLastRequestedNetworkType:I

    .line 470
    return-void
.end method

.method public setLastRequestedNetworkType(I)V
    .locals 0
    .param p1, "lastRequestedNetworkType"    # I

    .line 473
    iput p1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mLastRequestedNetworkType:I

    .line 474
    return-void
.end method

.method public setMobileDataNetworkType(I)V
    .locals 0
    .param p1, "mobileDataNetworkType"    # I

    .line 425
    iput p1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mMobileDataNetworkType:I

    .line 426
    return-void
.end method

.method public setMobileDataRegState(I)V
    .locals 0
    .param p1, "mobileDataRegState"    # I

    .line 441
    iput p1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mMobileDataRegState:I

    .line 442
    return-void
.end method

.method public setOperatorNumeric(Ljava/lang/String;)V
    .locals 0
    .param p1, "operatorNumeric"    # Ljava/lang/String;

    .line 529
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mOperatorNumeric:Ljava/lang/String;

    .line 530
    return-void
.end method

.method public setPendedEpdgWeakSignal(Z)V
    .locals 0
    .param p1, "set"    # Z

    .line 585
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mPendedEPDGWeakSignal:Z

    .line 586
    return-void
.end method

.method public setPsOnlyReg(Z)V
    .locals 0
    .param p1, "isSet"    # Z

    .line 545
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mIsPsOnlyReg:Z

    .line 546
    return-void
.end method

.method public setSnapshotState(I)V
    .locals 0
    .param p1, "snapshotState"    # I

    .line 461
    iput p1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mSnapshotState:I

    .line 462
    return-void
.end method

.method public setVoiceNetworkType(I)V
    .locals 0
    .param p1, "voiceNet"    # I

    .line 577
    iput p1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mVoiceNetworkType:I

    .line 578
    return-void
.end method

.method public setVoiceRegState(I)V
    .locals 0
    .param p1, "voiceRegState"    # I

    .line 453
    iput p1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mVoiceRegState:I

    .line 454
    return-void
.end method

.method public setVoiceRoaming(Z)V
    .locals 0
    .param p1, "isVoiceRoaming"    # Z

    .line 521
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mVoiceRoaming:Z

    .line 522
    return-void
.end method

.method public setVopsIndication(Lcom/sec/internal/ims/util/VoPsIndication;)V
    .locals 0
    .param p1, "vops"    # Lcom/sec/internal/ims/util/VoPsIndication;

    .line 481
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->mVopsIndication:Lcom/sec/internal/ims/util/VoPsIndication;

    .line 482
    return-void
.end method
