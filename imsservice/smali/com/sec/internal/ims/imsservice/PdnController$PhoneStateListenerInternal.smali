.class Lcom/sec/internal/ims/imsservice/PdnController$PhoneStateListenerInternal;
.super Landroid/telephony/PhoneStateListener;
.source "PdnController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/PdnController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PhoneStateListenerInternal"
.end annotation


# instance fields
.field mInternalSimSlot:I

.field final synthetic this$0:Lcom/sec/internal/ims/imsservice/PdnController;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/imsservice/PdnController;II)V
    .locals 0
    .param p2, "simSlot"    # I
    .param p3, "subId"    # I

    .line 618
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/PdnController$PhoneStateListenerInternal;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    .line 619
    invoke-direct {p0}, Landroid/telephony/PhoneStateListener;-><init>()V

    .line 620
    iput p2, p0, Lcom/sec/internal/ims/imsservice/PdnController$PhoneStateListenerInternal;->mInternalSimSlot:I

    .line 621
    return-void
.end method


# virtual methods
.method public getInternalSimSlot()I
    .locals 1

    .line 624
    iget v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$PhoneStateListenerInternal;->mInternalSimSlot:I

    return v0
.end method

.method public onCellLocationChanged(Landroid/telephony/CellLocation;)V
    .locals 4
    .param p1, "location"    # Landroid/telephony/CellLocation;

    .line 752
    invoke-static {}, Lcom/sec/internal/ims/imsservice/PdnController;->access$000()Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/PdnController$PhoneStateListenerInternal;->mInternalSimSlot:I

    const-string v2, "onCellLocationChanged:"

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 753
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$PhoneStateListenerInternal;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/PdnController$PhoneStateListenerInternal;->mInternalSimSlot:I

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v0

    .line 754
    .local v0, "ns":Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;
    if-nez p1, :cond_0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getCellLocation()Landroid/telephony/CellLocation;

    move-result-object v1

    if-nez v1, :cond_0

    .line 755
    return-void

    .line 758
    :cond_0
    if-eqz v0, :cond_1

    .line 759
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->setCellLocation(Landroid/telephony/CellLocation;)V

    .line 760
    invoke-static {}, Lcom/sec/internal/ims/imsservice/PdnController;->access$000()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "update SIM"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/PdnController$PhoneStateListenerInternal;->mInternalSimSlot:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " CellLocation."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 762
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController$PhoneStateListenerInternal;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/PdnController;->access$800(Lcom/sec/internal/ims/imsservice/PdnController;)Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;

    .line 763
    .local v2, "listener":Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;
    iget v3, p0, Lcom/sec/internal/ims/imsservice/PdnController$PhoneStateListenerInternal;->mInternalSimSlot:I

    invoke-interface {v2, p1, v3}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;->onCellLocationChanged(Landroid/telephony/CellLocation;I)V

    .line 764
    .end local v2    # "listener":Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;
    goto :goto_0

    .line 765
    :cond_2
    return-void
.end method

.method public onServiceStateChanged(Landroid/telephony/ServiceState;)V
    .locals 20
    .param p1, "state"    # Landroid/telephony/ServiceState;

    .line 629
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static {}, Lcom/sec/internal/ims/imsservice/PdnController;->access$000()Ljava/lang/String;

    move-result-object v2

    iget v3, v0, Lcom/sec/internal/ims/imsservice/PdnController$PhoneStateListenerInternal;->mInternalSimSlot:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onServiceStateChanged("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 631
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/PdnController$PhoneStateListenerInternal;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    iget v3, v0, Lcom/sec/internal/ims/imsservice/PdnController$PhoneStateListenerInternal;->mInternalSimSlot:I

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v2

    .line 632
    .local v2, "ns":Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;
    new-instance v3, Lcom/sec/internal/ims/util/os/ServiceStateWrapper;

    invoke-direct {v3, v1}, Lcom/sec/internal/ims/util/os/ServiceStateWrapper;-><init>(Landroid/telephony/ServiceState;)V

    .line 633
    .local v3, "serviceState":Lcom/sec/internal/ims/util/os/ServiceStateWrapper;
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 634
    .local v4, "changed":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v5, 0x0

    .line 636
    .local v5, "needNotify":Z
    invoke-virtual {v3}, Lcom/sec/internal/ims/util/os/ServiceStateWrapper;->getDataRegState()I

    move-result v6

    .line 637
    .local v6, "dataRegState":I
    const/4 v8, 0x1

    const/4 v9, 0x2

    if-eq v6, v9, :cond_1

    if-ne v6, v8, :cond_0

    goto :goto_0

    :cond_0
    const/4 v9, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    move v9, v8

    .line 639
    .local v9, "newEmerOnlyReg":Z
    :goto_1
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->isEmergencyOnly()Z

    move-result v10

    const-string v11, "=>"

    if-eq v9, v10, :cond_2

    .line 640
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "EmergencyOnlyReg:"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->isEmergencyOnly()Z

    move-result v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v4, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 641
    iget-object v10, v0, Lcom/sec/internal/ims/imsservice/PdnController$PhoneStateListenerInternal;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    iget v12, v0, Lcom/sec/internal/ims/imsservice/PdnController$PhoneStateListenerInternal;->mInternalSimSlot:I

    invoke-virtual {v10, v12}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v10

    invoke-virtual {v10, v9}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->setEmergencyOnly(Z)V

    .line 644
    :cond_2
    nop

    .line 645
    invoke-virtual {v3}, Lcom/sec/internal/ims/util/os/ServiceStateWrapper;->getLteImsVoiceAvail()I

    move-result v10

    invoke-static {v10}, Lcom/sec/internal/ims/util/VoPsIndication;->translateVops(I)Lcom/sec/internal/ims/util/VoPsIndication;

    move-result-object v10

    .line 646
    .local v10, "newVops":Lcom/sec/internal/ims/util/VoPsIndication;
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getVopsIndication()Lcom/sec/internal/ims/util/VoPsIndication;

    move-result-object v12

    if-eq v10, v12, :cond_3

    .line 647
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "VoPS:"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getVopsIndication()Lcom/sec/internal/ims/util/VoPsIndication;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-interface {v4, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 648
    invoke-virtual {v2, v10}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->setVopsIndication(Lcom/sec/internal/ims/util/VoPsIndication;)V

    .line 649
    const/4 v5, 0x1

    .line 652
    :cond_3
    nop

    .line 653
    invoke-virtual {v3}, Lcom/sec/internal/ims/util/os/ServiceStateWrapper;->getLteIsEbSupported()I

    move-result v12

    invoke-static {v12}, Lcom/sec/internal/ims/util/EmcBsIndication;->translateEmcbs(I)Lcom/sec/internal/ims/util/EmcBsIndication;

    move-result-object v12

    .line 654
    .local v12, "emcbsIndication":Lcom/sec/internal/ims/util/EmcBsIndication;
    invoke-virtual {v3}, Lcom/sec/internal/ims/util/os/ServiceStateWrapper;->getRilVoiceRadioTechnology()I

    move-result v13

    const/16 v14, 0xe

    if-ne v13, v14, :cond_4

    goto :goto_2

    .line 656
    :cond_4
    invoke-virtual {v3}, Lcom/sec/internal/ims/util/os/ServiceStateWrapper;->getRilVoiceRadioTechnology()I

    move-result v13

    if-nez v13, :cond_5

    .line 659
    sget-object v12, Lcom/sec/internal/ims/util/EmcBsIndication;->UNKNOWN:Lcom/sec/internal/ims/util/EmcBsIndication;

    goto :goto_2

    .line 663
    :cond_5
    sget-object v12, Lcom/sec/internal/ims/util/EmcBsIndication;->NOT_SUPPORTED:Lcom/sec/internal/ims/util/EmcBsIndication;

    .line 666
    :goto_2
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getEmcBsIndication()Lcom/sec/internal/ims/util/EmcBsIndication;

    move-result-object v13

    if-eq v13, v12, :cond_6

    .line 667
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "EmcBsIndi:"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getEmcBsIndication()Lcom/sec/internal/ims/util/EmcBsIndication;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-interface {v4, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 668
    invoke-virtual {v2, v12}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->setEmcBsIndication(Lcom/sec/internal/ims/util/EmcBsIndication;)V

    .line 671
    :cond_6
    invoke-virtual {v3}, Lcom/sec/internal/ims/util/os/ServiceStateWrapper;->getVoiceRegState()I

    move-result v13

    .line 672
    .local v13, "voiceRegState":I
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getVoiceRegState()I

    move-result v14

    if-eq v14, v13, :cond_7

    .line 673
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "VoiceReg:"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getVoiceRegState()I

    move-result v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-interface {v4, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 674
    invoke-virtual {v2, v13}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->setVoiceRegState(I)V

    .line 675
    const/4 v5, 0x1

    .line 678
    :cond_7
    invoke-virtual {v3}, Lcom/sec/internal/ims/util/os/ServiceStateWrapper;->getVoiceNetworkType()I

    move-result v14

    .line 679
    .local v14, "voiceNetworkType":I
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getVoiceNetworkType()I

    move-result v15

    if-eq v15, v14, :cond_8

    .line 680
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "VoiceNet:"

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getVoiceNetworkType()I

    move-result v7

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v4, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 681
    invoke-virtual {v2, v14}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->setVoiceNetworkType(I)V

    .line 682
    const/4 v5, 0x1

    .line 685
    :cond_8
    invoke-virtual {v3}, Lcom/sec/internal/ims/util/os/ServiceStateWrapper;->isPsOnlyReg()Z

    move-result v7

    .line 686
    .local v7, "newPsOnlyReg":Z
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->isPsOnlyReg()Z

    move-result v15

    if-eq v7, v15, :cond_9

    .line 687
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "PsOnly:"

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->isPsOnlyReg()Z

    move-result v8

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v4, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 688
    invoke-virtual {v2, v7}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->setPsOnlyReg(Z)V

    .line 689
    const/4 v5, 0x1

    .line 692
    :cond_9
    invoke-virtual {v3}, Lcom/sec/internal/ims/util/os/ServiceStateWrapper;->getVoiceRoamingType()I

    move-result v8

    const/4 v15, 0x3

    if-ne v8, v15, :cond_a

    .line 693
    const/4 v8, 0x1

    invoke-virtual {v2, v8}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->setInternationalRoaming(Z)V

    goto :goto_3

    .line 695
    :cond_a
    const/4 v8, 0x0

    invoke-virtual {v2, v8}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->setInternationalRoaming(Z)V

    .line 698
    :goto_3
    invoke-virtual {v3}, Lcom/sec/internal/ims/util/os/ServiceStateWrapper;->getDataRoaming()Z

    move-result v8

    .line 699
    .local v8, "newDataRoaming":Z
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->isDataRoaming()Z

    move-result v15

    if-eq v8, v15, :cond_b

    .line 700
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DataRoaming:"

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->isDataRoaming()Z

    move-result v1

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 701
    invoke-virtual {v2, v8}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->setDataRaoming(Z)V

    .line 702
    const/4 v5, 0x1

    .line 705
    :cond_b
    invoke-virtual {v3}, Lcom/sec/internal/ims/util/os/ServiceStateWrapper;->getVoiceRoaming()Z

    move-result v1

    .line 706
    .local v1, "newVoiceRoaming":Z
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->isVoiceRoaming()Z

    move-result v15

    if-eq v1, v15, :cond_c

    .line 707
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v16, v5

    .end local v5    # "needNotify":Z
    .local v16, "needNotify":Z
    const-string v5, "VoiceRoaming:"

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->isVoiceRoaming()Z

    move-result v5

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 708
    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->setVoiceRoaming(Z)V

    .line 709
    const/4 v5, 0x1

    move/from16 v16, v5

    .end local v16    # "needNotify":Z
    .restart local v5    # "needNotify":Z
    goto :goto_4

    .line 706
    :cond_c
    move/from16 v16, v5

    .line 712
    .end local v5    # "needNotify":Z
    .restart local v16    # "needNotify":Z
    :goto_4
    invoke-virtual {v3}, Lcom/sec/internal/ims/util/os/ServiceStateWrapper;->getOperatorNumeric()Ljava/lang/String;

    move-result-object v5

    .line 713
    .local v5, "newOperatorNumeric":Ljava/lang/String;
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v15

    if-nez v15, :cond_e

    .line 714
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getOperatorNumeric()Ljava/lang/String;

    move-result-object v15

    invoke-static {v15, v5}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v15

    if-nez v15, :cond_d

    .line 715
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v17, v1

    .end local v1    # "newVoiceRoaming":Z
    .local v17, "newVoiceRoaming":Z
    const-string v1, "Operator:"

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getOperatorNumeric()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 716
    invoke-virtual {v2, v5}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->setOperatorNumeric(Ljava/lang/String;)V

    .line 717
    const/16 v16, 0x1

    goto :goto_5

    .line 714
    .end local v17    # "newVoiceRoaming":Z
    .restart local v1    # "newVoiceRoaming":Z
    :cond_d
    move/from16 v17, v1

    .end local v1    # "newVoiceRoaming":Z
    .restart local v17    # "newVoiceRoaming":Z
    goto :goto_5

    .line 713
    .end local v17    # "newVoiceRoaming":Z
    .restart local v1    # "newVoiceRoaming":Z
    :cond_e
    move/from16 v17, v1

    .line 720
    .end local v1    # "newVoiceRoaming":Z
    .restart local v17    # "newVoiceRoaming":Z
    :goto_5
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/PdnController$PhoneStateListenerInternal;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    iget v15, v0, Lcom/sec/internal/ims/imsservice/PdnController$PhoneStateListenerInternal;->mInternalSimSlot:I

    invoke-static {v1, v15}, Lcom/sec/internal/ims/imsservice/PdnController;->access$400(Lcom/sec/internal/ims/imsservice/PdnController;I)Z

    move-result v1

    .line 721
    .local v1, "newDataConnectedState":Z
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->isDataConnectedState()Z

    move-result v15

    if-eq v1, v15, :cond_f

    .line 722
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v18, v5

    .end local v5    # "newOperatorNumeric":Ljava/lang/String;
    .local v18, "newOperatorNumeric":Ljava/lang/String;
    const-string v5, "DataConnState:"

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->isDataConnectedState()Z

    move-result v5

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 724
    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->setDataConnectionState(Z)V

    .line 725
    const/16 v16, 0x1

    move/from16 v5, v16

    goto :goto_6

    .line 721
    .end local v18    # "newOperatorNumeric":Ljava/lang/String;
    .restart local v5    # "newOperatorNumeric":Ljava/lang/String;
    :cond_f
    move-object/from16 v18, v5

    .end local v5    # "newOperatorNumeric":Ljava/lang/String;
    .restart local v18    # "newOperatorNumeric":Ljava/lang/String;
    move/from16 v5, v16

    .line 728
    .end local v16    # "needNotify":Z
    .local v5, "needNotify":Z
    :goto_6
    nop

    .line 729
    invoke-virtual {v3}, Lcom/sec/internal/ims/util/os/ServiceStateWrapper;->getRilMobileDataRadioTechnology()I

    move-result v11

    .line 728
    invoke-static {v11}, Lcom/sec/internal/ims/util/os/ServiceStateWrapper;->rilRadioTechnologyToNetworkType(I)I

    move-result v11

    invoke-virtual {v2, v11}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->setMobileDataNetworkType(I)V

    .line 730
    invoke-virtual {v3}, Lcom/sec/internal/ims/util/os/ServiceStateWrapper;->getMobileDataRegState()I

    move-result v11

    invoke-virtual {v2, v11}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->setMobileDataRegState(I)V

    .line 732
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_10

    .line 733
    invoke-static {}, Lcom/sec/internal/ims/imsservice/PdnController;->access$000()Ljava/lang/String;

    move-result-object v11

    iget v15, v0, Lcom/sec/internal/ims/imsservice/PdnController$PhoneStateListenerInternal;->mInternalSimSlot:I

    move/from16 v16, v1

    .end local v1    # "newDataConnectedState":Z
    .local v16, "newDataConnectedState":Z
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v19, v2

    .end local v2    # "ns":Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;
    .local v19, "ns":Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;
    const-string v2, "onServiceStateChanged: Changed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 734
    const-string v2, ", "

    invoke-static {v2, v4}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 733
    invoke-static {v11, v15, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    goto :goto_7

    .line 732
    .end local v16    # "newDataConnectedState":Z
    .end local v19    # "ns":Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;
    .restart local v1    # "newDataConnectedState":Z
    .restart local v2    # "ns":Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;
    :cond_10
    move/from16 v16, v1

    move-object/from16 v19, v2

    .line 737
    .end local v1    # "newDataConnectedState":Z
    .end local v2    # "ns":Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;
    .restart local v16    # "newDataConnectedState":Z
    .restart local v19    # "ns":Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;
    :goto_7
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/PdnController$PhoneStateListenerInternal;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-static {v1, v5}, Lcom/sec/internal/ims/imsservice/PdnController;->access$502(Lcom/sec/internal/ims/imsservice/PdnController;Z)Z

    .line 739
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/PdnController$PhoneStateListenerInternal;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-virtual {v3}, Lcom/sec/internal/ims/util/os/ServiceStateWrapper;->getDataNetworkType()I

    move-result v2

    iget v11, v0, Lcom/sec/internal/ims/imsservice/PdnController$PhoneStateListenerInternal;->mInternalSimSlot:I

    invoke-static {v1, v2, v6, v5, v11}, Lcom/sec/internal/ims/imsservice/PdnController;->access$600(Lcom/sec/internal/ims/imsservice/PdnController;IIZI)V

    .line 741
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/PdnController$PhoneStateListenerInternal;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-virtual {v3}, Lcom/sec/internal/ims/util/os/ServiceStateWrapper;->getSnapshotStatus()I

    move-result v2

    iget v11, v0, Lcom/sec/internal/ims/imsservice/PdnController$PhoneStateListenerInternal;->mInternalSimSlot:I

    invoke-static {v1, v2, v11}, Lcom/sec/internal/ims/imsservice/PdnController;->access$700(Lcom/sec/internal/ims/imsservice/PdnController;II)V

    .line 744
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getGeolocationController()Lcom/sec/internal/ims/imsservice/GeolocationController;

    move-result-object v1

    .line 745
    .local v1, "geolocationCon":Lcom/sec/internal/ims/imsservice/GeolocationController;
    if-eqz v1, :cond_11

    .line 746
    iget v2, v0, Lcom/sec/internal/ims/imsservice/PdnController$PhoneStateListenerInternal;->mInternalSimSlot:I

    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/imsservice/GeolocationController;->notifyServiceStateChanged(ILcom/sec/internal/ims/util/os/ServiceStateWrapper;)V

    .line 748
    :cond_11
    return-void
.end method
