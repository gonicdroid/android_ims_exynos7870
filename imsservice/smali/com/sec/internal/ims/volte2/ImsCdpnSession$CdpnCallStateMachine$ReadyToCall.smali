.class public Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine$ReadyToCall;
.super Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;
.source "ImsCdpnSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ReadyToCall"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;)V
    .locals 0
    .param p1, "this$1"    # Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;

    .line 50
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;

    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;-><init>(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;)V

    return-void
.end method


# virtual methods
.method public processMessage(Landroid/os/Message;)Z
    .locals 16
    .param p1, "msg"    # Landroid/os/Message;

    .line 53
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static {}, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->access$000()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[ReadyToCall] processMessage "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v1, Landroid/os/Message;->what:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 54
    iget v2, v1, Landroid/os/Message;->what:I

    const/4 v3, 0x1

    if-eq v2, v3, :cond_8

    const/16 v4, 0xb

    const/4 v5, -0x1

    const/4 v6, 0x4

    const/4 v7, 0x0

    if-eq v2, v4, :cond_6

    const/16 v4, 0x3b

    const/16 v8, 0x3e9

    const/16 v9, 0x18f

    if-eq v2, v4, :cond_3

    const/16 v4, 0x4b

    const/16 v10, 0x8

    if-eq v2, v4, :cond_1

    if-eq v2, v9, :cond_0

    .line 130
    invoke-super/range {p0 .. p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->processMessage(Landroid/os/Message;)Z

    move-result v2

    return v2

    .line 102
    :cond_0
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCdpnSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCdpnSession;

    iget v4, v4, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->mSessionId:I

    iget-object v9, v0, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCdpnSession;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v9}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v9

    iget-object v11, v0, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;

    iget-object v11, v11, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCdpnSession;

    .line 103
    invoke-virtual {v11, v10}, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->getSipReasonFromUserReason(I)Lcom/sec/internal/ims/util/SipReason;

    move-result-object v10

    .line 102
    invoke-interface {v2, v4, v9, v10}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->endCall(IILcom/sec/internal/ims/util/SipReason;)I

    .line 104
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    new-instance v4, Lcom/sec/ims/util/SipError;

    const-string/jumbo v9, "request timeout"

    invoke-direct {v4, v8, v9}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    invoke-virtual {v2, v6, v7, v5, v4}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 107
    goto/16 :goto_1

    .line 110
    :cond_1
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;

    invoke-static {v2, v9}, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;->access$300(Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;I)V

    .line 112
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCdpnSession;

    iget-boolean v2, v2, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->mTransferRequested:Z

    if-eqz v2, :cond_9

    .line 113
    iget v2, v1, Landroid/os/Message;->arg1:I

    const/16 v4, 0xc8

    const-string v8, ")"

    if-ne v2, v4, :cond_2

    .line 114
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    new-instance v4, Lcom/sec/ims/util/SipError;

    const/16 v9, 0x45e

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "call transfer success ("

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v12, v1, Landroid/os/Message;->arg1:I

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v4, v9, v8}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    invoke-virtual {v2, v6, v7, v5, v4}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    goto :goto_0

    .line 118
    :cond_2
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    new-instance v4, Lcom/sec/ims/util/SipError;

    const/16 v9, 0x45f

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "call transfer failed ("

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v12, v1, Landroid/os/Message;->arg1:I

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v4, v9, v8}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    invoke-virtual {v2, v6, v7, v5, v4}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 122
    :goto_0
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCdpnSession;

    iput-boolean v7, v2, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->mTransferRequested:Z

    .line 123
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCdpnSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCdpnSession;

    iget v4, v4, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->mSessionId:I

    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCdpnSession;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v5}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v5

    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCdpnSession;

    .line 124
    invoke-virtual {v6, v10}, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->getSipReasonFromUserReason(I)Lcom/sec/internal/ims/util/SipReason;

    move-result-object v6

    .line 123
    invoke-interface {v2, v4, v5, v6}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->endCall(IILcom/sec/internal/ims/util/SipReason;)I

    goto/16 :goto_1

    .line 72
    :cond_3
    iget-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, [Ljava/lang/String;

    aget-object v2, v2, v7

    .line 73
    .local v2, "target":Ljava/lang/String;
    iget-object v4, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v4, [Ljava/lang/String;

    aget-object v4, v4, v3

    .line 75
    .local v4, "deviceId":Ljava/lang/String;
    iget-object v10, v0, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;

    iget-object v11, v10, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCdpnSession;

    iget-object v11, v11, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v11}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v11

    iput v11, v10, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;->callType:I

    .line 76
    iget-object v10, v0, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;

    iget-object v10, v10, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCdpnSession;

    iget-object v11, v0, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;

    iget-object v11, v11, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCdpnSession;

    iget-object v11, v11, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v11}, Lcom/sec/ims/volte2/data/CallProfile;->getDialingNumber()Ljava/lang/String;

    move-result-object v11

    iget-object v12, v0, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;

    iget v12, v12, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;->callType:I

    const/4 v13, 0x0

    invoke-virtual {v10, v11, v13, v12}, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->buildUri(Ljava/lang/String;Ljava/lang/String;I)Lcom/sec/ims/util/ImsUri;

    move-result-object v10

    .line 77
    .local v10, "destUri":Lcom/sec/ims/util/ImsUri;
    const-string v11, "+cdpn"

    const-string v12, "mo"

    invoke-virtual {v10, v11, v12}, Lcom/sec/ims/util/ImsUri;->setParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    new-instance v11, Lcom/sec/internal/ims/volte2/data/CallSetupData;

    iget-object v12, v0, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCdpnSession;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 79
    invoke-virtual {v12}, Lcom/sec/ims/volte2/data/CallProfile;->getDialingNumber()Ljava/lang/String;

    move-result-object v12

    iget-object v14, v0, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;

    iget v14, v14, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;->callType:I

    iget-object v15, v0, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;

    iget-object v15, v15, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCdpnSession;

    iget-object v15, v15, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v15}, Lcom/sec/ims/volte2/data/CallProfile;->getCLI()Ljava/lang/String;

    move-result-object v15

    invoke-direct {v11, v10, v12, v14, v15}, Lcom/sec/internal/ims/volte2/data/CallSetupData;-><init>(Lcom/sec/ims/util/ImsUri;Ljava/lang/String;ILjava/lang/String;)V

    .line 80
    .local v11, "data":Lcom/sec/internal/ims/volte2/data/CallSetupData;
    iget-object v12, v0, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCdpnSession;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v12}, Lcom/sec/ims/volte2/data/CallProfile;->getLineMsisdn()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_4

    .line 81
    iget-object v12, v0, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCdpnSession;

    iget-object v14, v0, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;

    iget-object v14, v14, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCdpnSession;

    iget-object v14, v14, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v14}, Lcom/sec/ims/volte2/data/CallProfile;->getLineMsisdn()Ljava/lang/String;

    move-result-object v14

    iget-object v15, v0, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;

    iget-object v15, v15, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCdpnSession;

    iget-object v15, v15, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 82
    invoke-virtual {v15}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v15

    .line 81
    invoke-virtual {v12, v14, v13, v15}, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->buildUri(Ljava/lang/String;Ljava/lang/String;I)Lcom/sec/ims/util/ImsUri;

    move-result-object v12

    .line 83
    .local v12, "uri":Lcom/sec/ims/util/ImsUri;
    iget-object v14, v0, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;

    iget-object v14, v14, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCdpnSession;

    iget-object v14, v14, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v14, v12}, Lcom/sec/ims/volte2/data/CallProfile;->setOriginatingUri(Lcom/sec/ims/util/ImsUri;)V

    .line 84
    invoke-virtual {v11, v12}, Lcom/sec/internal/ims/volte2/data/CallSetupData;->setOriginatingUri(Lcom/sec/ims/util/ImsUri;)V

    .line 87
    .end local v12    # "uri":Lcom/sec/ims/util/ImsUri;
    :cond_4
    iget-object v12, v0, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCdpnSession;

    iget-object v14, v0, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;

    iget-object v14, v14, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCdpnSession;

    iget-object v14, v14, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v15, v0, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;

    iget-object v15, v15, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCdpnSession;

    iget-object v15, v15, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v15}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v15

    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCdpnSession;

    iget v3, v3, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->mPhoneId:I

    invoke-interface {v14, v15, v11, v13, v3}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->makeCall(ILcom/sec/internal/ims/volte2/data/CallSetupData;Ljava/util/HashMap;I)I

    move-result v3

    iput v3, v12, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->mSessionId:I

    .line 88
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCdpnSession;

    iget v3, v3, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->mSessionId:I

    if-gez v3, :cond_5

    .line 89
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    new-instance v9, Lcom/sec/ims/util/SipError;

    const-string v12, "internal error"

    invoke-direct {v9, v8, v12}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    invoke-virtual {v3, v6, v7, v5, v9}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 92
    goto :goto_1

    .line 95
    :cond_5
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;

    invoke-virtual {v3, v2, v4}, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;->transferCall(Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const-wide/32 v5, 0x2bf20

    invoke-virtual {v3, v9, v5, v6}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessageDelayed(IJ)V

    .line 99
    goto :goto_1

    .line 56
    .end local v2    # "target":Ljava/lang/String;
    .end local v4    # "deviceId":Ljava/lang/String;
    .end local v10    # "destUri":Lcom/sec/ims/util/ImsUri;
    .end local v11    # "data":Lcom/sec/internal/ims/volte2/data/CallSetupData;
    :cond_6
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCdpnSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->access$100(Lcom/sec/internal/ims/volte2/ImsCdpnSession;)Ljava/lang/String;

    move-result-object v2

    .line 57
    .local v2, "dialingNumber":Ljava/lang/String;
    if-nez v2, :cond_7

    .line 58
    invoke-static {}, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->access$000()Ljava/lang/String;

    move-result-object v3

    const-string v4, "[ReadyToCall] no TRN available. Failure."

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 59
    const-string v2, ""

    .line 61
    :cond_7
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;

    iget-object v4, v3, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;->mOutgoingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;

    invoke-static {v3, v4}, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;->access$200(Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 62
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    new-instance v4, Lcom/sec/ims/util/SipError;

    const/16 v8, 0x96c

    invoke-direct {v4, v8, v2}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    invoke-virtual {v3, v6, v7, v5, v4}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 65
    goto :goto_1

    .line 68
    .end local v2    # "dialingNumber":Ljava/lang/String;
    :cond_8
    invoke-static {}, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->access$000()Ljava/lang/String;

    move-result-object v2

    const-string v3, "[ReadyToCall] ignore end call."

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 69
    nop

    .line 132
    :cond_9
    :goto_1
    const/4 v2, 0x1

    return v2
.end method
