.class Lcom/sec/internal/ims/imsservice/ImsIconManager$1;
.super Landroid/telephony/PhoneStateListener;
.source "ImsIconManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/ImsIconManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/imsservice/ImsIconManager;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/imsservice/ImsIconManager;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/imsservice/ImsIconManager;

    .line 957
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ImsIconManager;

    invoke-direct {p0}, Landroid/telephony/PhoneStateListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onCallStateChanged(ILjava/lang/String;)V
    .locals 4
    .param p1, "state"    # I
    .param p2, "incomingNumber"    # Ljava/lang/String;

    .line 960
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->access$000()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ImsIconManager;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->access$100(Lcom/sec/internal/ims/imsservice/ImsIconManager;)I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "call state is changed to ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 961
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ImsIconManager;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->access$200(Lcom/sec/internal/ims/imsservice/ImsIconManager;)I

    move-result v0

    if-eq p1, v0, :cond_1

    if-nez p1, :cond_1

    .line 963
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->isKOROmcCode()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ImsIconManager;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->access$300(Lcom/sec/internal/ims/imsservice/ImsIconManager;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->access$400(Lcom/sec/internal/ims/imsservice/ImsIconManager;Lcom/sec/internal/ims/util/Mno;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 964
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ImsIconManager;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->access$502(Lcom/sec/internal/ims/imsservice/ImsIconManager;Z)Z

    .line 965
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ImsIconManager;

    invoke-static {v0, p1}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->access$202(Lcom/sec/internal/ims/imsservice/ImsIconManager;I)I

    .line 966
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ImsIconManager;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->updateRegistrationIcon(Z)V

    .line 969
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ImsIconManager;

    invoke-static {v0, p1}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->access$202(Lcom/sec/internal/ims/imsservice/ImsIconManager;I)I

    .line 970
    return-void
.end method

.method public onServiceStateChanged(Landroid/telephony/ServiceState;)V
    .locals 17
    .param p1, "serviceState"    # Landroid/telephony/ServiceState;

    .line 974
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->access$000()Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ImsIconManager;

    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->access$100(Lcom/sec/internal/ims/imsservice/ImsIconManager;)I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onServiceStateChanged("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 976
    new-instance v2, Lcom/sec/internal/ims/util/os/ServiceStateWrapper;

    invoke-direct {v2, v1}, Lcom/sec/internal/ims/util/os/ServiceStateWrapper;-><init>(Landroid/telephony/ServiceState;)V

    .line 977
    .local v2, "ss":Lcom/sec/internal/ims/util/os/ServiceStateWrapper;
    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ImsIconManager;

    iget v3, v3, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mCurrentNetworkType:I

    .line 978
    .local v3, "oldNetworkType":I
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ImsIconManager;

    iget v4, v4, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mCurrentServiceState:I

    .line 979
    .local v4, "oldServiceState":I
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ImsIconManager;

    iget v5, v5, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mCurrentVoiceRatType:I

    .line 980
    .local v5, "oldVoiceRatType":I
    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ImsIconManager;

    invoke-static {v6}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->access$600(Lcom/sec/internal/ims/imsservice/ImsIconManager;)Z

    move-result v6

    .line 981
    .local v6, "oldRoamingState":Z
    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ImsIconManager;

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/os/ServiceStateWrapper;->getDataNetworkType()I

    move-result v8

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->setCurrentNetworkType(I)V

    .line 982
    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ImsIconManager;

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/os/ServiceStateWrapper;->getDataRegState()I

    move-result v8

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->setCurrentServiceState(I)V

    .line 983
    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ImsIconManager;

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/os/ServiceStateWrapper;->getVoiceNetworkType()I

    move-result v8

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->setCurrentVoiceRatType(I)V

    .line 984
    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ImsIconManager;

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/os/ServiceStateWrapper;->getVoiceRoaming()Z

    move-result v8

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->setCurrentRoamingState(Z)V

    .line 986
    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ImsIconManager;

    invoke-static {v7}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->access$700(Lcom/sec/internal/ims/imsservice/ImsIconManager;)Landroid/net/ConnectivityManager;

    move-result-object v7

    iget-object v8, v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ImsIconManager;

    iget v8, v8, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mCurrentNetworkType:I

    invoke-virtual {v7, v8}, Landroid/net/ConnectivityManager;->getNetworkInfo(I)Landroid/net/NetworkInfo;

    move-result-object v7

    .line 987
    .local v7, "networkInfo":Landroid/net/NetworkInfo;
    const/4 v8, 0x0

    .line 988
    .local v8, "isSuspend":Z
    iget-object v9, v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ImsIconManager;

    invoke-static {v9}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->access$800(Lcom/sec/internal/ims/imsservice/ImsIconManager;)Lcom/sec/internal/ims/imsservice/PdnController;

    move-result-object v9

    invoke-virtual {v9, v7}, Lcom/sec/internal/ims/imsservice/PdnController;->isSuspended(Landroid/net/NetworkInfo;)Z

    move-result v8

    .line 990
    iget-object v9, v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ImsIconManager;

    invoke-static {v9}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->access$300(Lcom/sec/internal/ims/imsservice/ImsIconManager;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v9

    invoke-virtual {v9}, Lcom/sec/internal/ims/util/Mno;->isChn()Z

    move-result v9

    if-nez v9, :cond_1

    iget-object v9, v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ImsIconManager;

    invoke-static {v9}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->access$300(Lcom/sec/internal/ims/imsservice/ImsIconManager;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v9

    invoke-virtual {v9}, Lcom/sec/internal/ims/util/Mno;->isHkMo()Z

    move-result v9

    if-nez v9, :cond_1

    iget-object v9, v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ImsIconManager;

    invoke-static {v9}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->access$300(Lcom/sec/internal/ims/imsservice/ImsIconManager;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v9

    invoke-virtual {v9}, Lcom/sec/internal/ims/util/Mno;->isTw()Z

    move-result v9

    if-nez v9, :cond_1

    iget-object v9, v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ImsIconManager;

    invoke-static {v9}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->access$300(Lcom/sec/internal/ims/imsservice/ImsIconManager;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v9

    invoke-static {v9}, Lcom/sec/internal/ims/config/ImsUtil;->isRcsEur(Lcom/sec/internal/ims/util/Mno;)Z

    move-result v9

    if-nez v9, :cond_1

    iget-object v9, v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ImsIconManager;

    invoke-static {v9}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->access$300(Lcom/sec/internal/ims/imsservice/ImsIconManager;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v9

    invoke-virtual {v9}, Lcom/sec/internal/ims/util/Mno;->isOce()Z

    move-result v9

    if-nez v9, :cond_1

    iget-object v9, v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ImsIconManager;

    .line 991
    invoke-static {v9}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->access$300(Lcom/sec/internal/ims/imsservice/ImsIconManager;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v9

    invoke-virtual {v9}, Lcom/sec/internal/ims/util/Mno;->isLatin()Z

    move-result v9

    if-nez v9, :cond_1

    iget-object v9, v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ImsIconManager;

    invoke-static {v9}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->access$300(Lcom/sec/internal/ims/imsservice/ImsIconManager;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v9

    invoke-virtual {v9}, Lcom/sec/internal/ims/util/Mno;->isATTMexico()Z

    move-result v9

    if-eqz v9, :cond_0

    goto :goto_0

    :cond_0
    move-object/from16 v16, v2

    goto/16 :goto_a

    .line 992
    :cond_1
    :goto_0
    iget-object v9, v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ImsIconManager;

    iget v9, v9, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mCurrentNetworkType:I

    if-eq v3, v9, :cond_2

    const/4 v9, 0x1

    goto :goto_1

    :cond_2
    const/4 v9, 0x0

    .line 993
    .local v9, "isNetworkTypeChanged":Z
    :goto_1
    const/16 v12, 0xd

    if-eq v3, v12, :cond_4

    iget-object v13, v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ImsIconManager;

    iget v13, v13, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mCurrentNetworkType:I

    if-ne v13, v12, :cond_3

    goto :goto_2

    :cond_3
    const/4 v12, 0x0

    goto :goto_3

    :cond_4
    :goto_2
    const/4 v12, 0x1

    .line 995
    .local v12, "isLTEIncluded":Z
    :goto_3
    const/16 v13, 0x12

    if-eq v3, v13, :cond_6

    iget-object v14, v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ImsIconManager;

    iget v14, v14, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mCurrentNetworkType:I

    if-ne v14, v13, :cond_5

    goto :goto_4

    :cond_5
    const/4 v13, 0x0

    goto :goto_5

    :cond_6
    :goto_4
    const/4 v13, 0x1

    .line 997
    .local v13, "isWLANIncluded":Z
    :goto_5
    iget-object v14, v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ImsIconManager;

    .line 998
    invoke-static {v14}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->access$300(Lcom/sec/internal/ims/imsservice/ImsIconManager;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v14

    sget-object v15, Lcom/sec/internal/ims/util/Mno;->CTC:Lcom/sec/internal/ims/util/Mno;

    if-eq v14, v15, :cond_7

    iget-object v14, v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ImsIconManager;

    invoke-static {v14}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->access$300(Lcom/sec/internal/ims/imsservice/ImsIconManager;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v14

    sget-object v15, Lcom/sec/internal/ims/util/Mno;->CTCMO:Lcom/sec/internal/ims/util/Mno;

    if-ne v14, v15, :cond_8

    :cond_7
    iget-object v14, v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ImsIconManager;

    invoke-static {v14}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->access$600(Lcom/sec/internal/ims/imsservice/ImsIconManager;)Z

    move-result v14

    if-eq v6, v14, :cond_8

    const/4 v14, 0x1

    goto :goto_6

    :cond_8
    const/4 v14, 0x0

    .line 999
    .local v14, "isRoamingStateChanged":Z
    :goto_6
    if-eqz v4, :cond_9

    .line 1000
    invoke-virtual {v2}, Lcom/sec/internal/ims/util/os/ServiceStateWrapper;->getDataRegState()I

    move-result v15

    if-eqz v15, :cond_a

    :cond_9
    if-nez v4, :cond_b

    .line 1002
    invoke-virtual {v2}, Lcom/sec/internal/ims/util/os/ServiceStateWrapper;->getDataRegState()I

    move-result v15

    if-eqz v15, :cond_b

    :cond_a
    const/4 v15, 0x1

    goto :goto_7

    :cond_b
    const/4 v15, 0x0

    .line 1003
    .local v15, "isServiceStateChanged":Z
    :goto_7
    iget-object v11, v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ImsIconManager;

    .line 1004
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->access$300(Lcom/sec/internal/ims/imsservice/ImsIconManager;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v11

    sget-object v10, Lcom/sec/internal/ims/util/Mno;->CTC:Lcom/sec/internal/ims/util/Mno;

    if-eq v11, v10, :cond_c

    iget-object v10, v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ImsIconManager;

    invoke-static {v10}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->access$300(Lcom/sec/internal/ims/imsservice/ImsIconManager;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v10

    sget-object v11, Lcom/sec/internal/ims/util/Mno;->CTCMO:Lcom/sec/internal/ims/util/Mno;

    if-ne v10, v11, :cond_d

    :cond_c
    iget-object v10, v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ImsIconManager;

    iget v10, v10, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mCurrentVoiceRatType:I

    if-eq v5, v10, :cond_d

    const/16 v16, 0x1

    goto :goto_8

    :cond_d
    const/16 v16, 0x0

    :goto_8
    move/from16 v10, v16

    .line 1006
    .local v10, "isVoiceRatTypeChanged":Z
    if-nez v15, :cond_11

    if-eqz v9, :cond_f

    if-nez v12, :cond_e

    if-eqz v13, :cond_f

    :cond_e
    if-eqz v12, :cond_11

    if-eqz v13, :cond_11

    :cond_f
    if-nez v14, :cond_11

    if-eqz v10, :cond_10

    goto :goto_9

    :cond_10
    move-object/from16 v16, v2

    goto :goto_a

    .line 1008
    :cond_11
    :goto_9
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->access$000()Ljava/lang/String;

    move-result-object v11

    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ImsIconManager;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->access$100(Lcom/sec/internal/ims/imsservice/ImsIconManager;)I

    move-result v1

    move-object/from16 v16, v2

    .end local v2    # "ss":Lcom/sec/internal/ims/util/os/ServiceStateWrapper;
    .local v16, "ss":Lcom/sec/internal/ims/util/os/ServiceStateWrapper;
    const-string/jumbo v2, "updateRegistrationIcon on RAT change"

    invoke-static {v11, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1009
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ImsIconManager;

    invoke-virtual {v1, v8}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->updateRegistrationIcon(Z)V

    .line 1013
    .end local v9    # "isNetworkTypeChanged":Z
    .end local v10    # "isVoiceRatTypeChanged":Z
    .end local v12    # "isLTEIncluded":Z
    .end local v13    # "isWLANIncluded":Z
    .end local v14    # "isRoamingStateChanged":Z
    .end local v15    # "isServiceStateChanged":Z
    :goto_a
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->isKOROmcCode()Z

    move-result v1

    if-eqz v1, :cond_12

    .line 1014
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ImsIconManager;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->updateRegistrationIcon(Z)V

    .line 1016
    :cond_12
    return-void
.end method
