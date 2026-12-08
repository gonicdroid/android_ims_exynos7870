.class public Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;
.super Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;
.source "ImsEmergencySession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ReadyToCall"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;)V
    .locals 0
    .param p1, "this$1"    # Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    .line 129
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;-><init>(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;)V

    return-void
.end method


# virtual methods
.method public processMessage(Landroid/os/Message;)Z
    .locals 18
    .param p1, "msg"    # Landroid/os/Message;

    .line 132
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[ReadyToCall] processMessage "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v1, Landroid/os/Message;->what:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ImsEmergencySession"

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 133
    const/4 v2, 0x0

    .line 134
    .local v2, "emergencyProfile":Lcom/sec/ims/settings/ImsProfile;
    iget v4, v1, Landroid/os/Message;->what:I

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eq v4, v5, :cond_31

    const/16 v7, 0xb

    const-string v9, ""

    const/4 v10, 0x2

    const/16 v11, 0x38f

    const/16 v12, 0xd

    const/16 v13, 0x3e9

    const/4 v15, 0x4

    move-object/from16 v16, v9

    const-wide/16 v8, 0x3e8

    const/16 v14, 0x12f

    if-eq v4, v7, :cond_1e

    const/16 v7, 0xe

    if-eq v4, v7, :cond_d

    const/16 v7, 0x132

    if-eq v4, v7, :cond_31

    const/16 v7, 0x192

    if-eq v4, v7, :cond_c

    if-eq v4, v11, :cond_4

    const/4 v7, 0x3

    if-eq v4, v7, :cond_2

    if-eq v4, v15, :cond_0

    if-eq v4, v14, :cond_31

    const/16 v3, 0x130

    if-eq v4, v3, :cond_31

    goto/16 :goto_0

    .line 413
    :cond_0
    iget-object v4, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v4, Lcom/sec/ims/util/SipError;

    .line 414
    .local v4, "err":Lcom/sec/ims/util/SipError;
    invoke-virtual {v4}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v6

    .line 415
    .local v6, "errorCode":I
    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v8, Lcom/sec/internal/ims/util/Mno;->YTL:Lcom/sec/internal/ims/util/Mno;

    if-ne v7, v8, :cond_1

    .line 416
    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-static {v7}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->access$600(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;)Z

    move-result v7

    if-nez v7, :cond_1

    if-ne v6, v13, :cond_1

    .line 417
    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v8, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v8, v8, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    sget-object v9, Lcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;->EMERGENCY:Lcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;

    .line 418
    invoke-interface {v7, v8, v9}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getImsProfile(ILcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;)Lcom/sec/ims/settings/ImsProfile;

    move-result-object v7

    .line 419
    .local v7, "profile":Lcom/sec/ims/settings/ImsProfile;
    iget-object v8, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-static {v8}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->access$1200(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;)Z

    move-result v8

    if-nez v8, :cond_1

    if-eqz v7, :cond_1

    .line 420
    invoke-virtual {v7, v12}, Lcom/sec/ims/settings/ImsProfile;->getDeregTimeout(I)I

    move-result v8

    .line 421
    .local v8, "delay":I
    const-string v9, "Disconnect Emergency PDN."

    invoke-static {v3, v9}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 422
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v9, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v9, v9, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-interface {v3, v9}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopEmergencyRegistration(I)V

    .line 423
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-static {v3, v5}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->access$1202(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;Z)Z

    .line 424
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-static {v3, v14}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->access$1300(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;I)V

    .line 425
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-static/range {p1 .. p1}, Landroid/os/Message;->obtain(Landroid/os/Message;)Landroid/os/Message;

    move-result-object v9

    add-int/lit16 v10, v8, 0x1f4

    int-to-long v10, v10

    invoke-virtual {v3, v9, v10, v11}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->sendMessageDelayed(Landroid/os/Message;J)V

    .line 426
    return v5

    .line 430
    .end local v7    # "profile":Lcom/sec/ims/settings/ImsProfile;
    .end local v8    # "delay":I
    :cond_1
    invoke-super/range {p0 .. p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->processMessage(Landroid/os/Message;)Z

    move-result v3

    return v3

    .line 439
    .end local v4    # "err":Lcom/sec/ims/util/SipError;
    .end local v6    # "errorCode":I
    :cond_2
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v6, :cond_3

    .line 440
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[ReadyToCall] mNextPcscfChangedWorking="

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-static {v6}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->access$900(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;)Z

    move-result v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 441
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->access$900(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 444
    const-string v4, "[ReadyToCall] TMO_E911 ON_NEXT_PCSCF_CHANGED is running, so just return"

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 445
    goto/16 :goto_d

    .line 450
    :cond_3
    :goto_0
    invoke-super/range {p0 .. p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->processMessage(Landroid/os/Message;)Z

    move-result v3

    return v3

    .line 270
    :cond_4
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-static {v4, v5}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->access$602(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;Z)Z

    .line 271
    const v4, 0x3000001f

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v11, v16

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v11, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v11, v11, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v11, v11, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 272
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v7, v7, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    sget-object v11, Lcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;->EMERGENCY:Lcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;

    invoke-interface {v4, v7, v11}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getImsProfile(ILcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;)Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    .line 273
    if-nez v2, :cond_5

    .line 274
    const-string v4, "[ReadyToCall] EmergencyProfile is null!"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 275
    return v6

    .line 277
    :cond_5
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->getMnoName()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v6

    iput-object v6, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    .line 278
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->DOCOMO:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v6, :cond_7

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v4}, Lcom/sec/internal/ims/util/Mno;->isChn()Z

    move-result v4

    if-nez v4, :cond_7

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->GCF:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v6, :cond_7

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->RJIL:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v6, :cond_7

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v6, :cond_7

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v6, :cond_7

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->SPRINT:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v6, :cond_6

    goto :goto_1

    .line 286
    :cond_6
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v3}, Lcom/sec/internal/ims/util/Mno;->isTmobile()Z

    move-result v3

    if-eqz v3, :cond_9

    .line 287
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    invoke-virtual {v3}, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->getLte911FailFromGlobalSettings()I

    move-result v3

    int-to-long v3, v3

    mul-long/2addr v3, v8

    .line 288
    .local v3, "delay":J
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-static {v6, v14}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->access$800(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;I)V

    .line 289
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-virtual {v6, v14, v3, v4}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->sendMessageDelayed(IJ)V

    goto :goto_2

    .line 280
    .end local v3    # "delay":J
    :cond_7
    :goto_1
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-static {v4, v14}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->access$700(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;I)V

    .line 281
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v6, :cond_8

    .line 282
    const-string v4, "[ReadyToCall] TMO_E911 stop E1 Timer"

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 284
    :cond_8
    const-string v4, "[ReadyToCall] remove ON_LTE_911_FAIL"

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 293
    :cond_9
    :goto_2
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getPdnController()Lcom/sec/internal/ims/imsservice/PdnController;

    move-result-object v3

    .line 294
    .local v3, "pdnController":Lcom/sec/internal/ims/imsservice/PdnController;
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v6, :cond_a

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->SPRINT:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v6, :cond_a

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->ALTICE:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v6, :cond_a

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v6, :cond_b

    .line 295
    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->getSupportedGeolocationPhase()I

    move-result v4

    if-ne v4, v10, :cond_b

    :cond_a
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    .line 296
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/PdnController;->isEmergencyEpdgConnected(I)Z

    move-result v4

    if-eqz v4, :cond_b

    .line 297
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-virtual {v4, v12}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->sendMessage(I)V

    goto/16 :goto_d

    .line 299
    :cond_b
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    const/16 v7, 0xe

    invoke-virtual {v4, v7}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->sendMessage(I)V

    .line 301
    goto/16 :goto_d

    .line 305
    .end local v3    # "pdnController":Lcom/sec/internal/ims/imsservice/PdnController;
    :cond_c
    const/16 v7, 0xe

    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-static {v3, v6}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->access$902(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;Z)Z

    .line 306
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-virtual {v3, v7}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->sendMessage(I)V

    .line 307
    goto/16 :goto_d

    .line 310
    :cond_d
    const/4 v4, -0x1

    .line 311
    .local v4, "regId":I
    const/4 v7, -0x1

    .line 312
    .local v7, "sessionId":I
    iget-object v8, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v9, v8, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v9}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v9

    iput v9, v8, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->callType:I

    .line 313
    iget-object v8, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    invoke-interface {v8}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getAutomaticMode()Z

    move-result v8

    if-ne v8, v5, :cond_10

    .line 314
    iget-object v8, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget v8, v8, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->callType:I

    const/4 v9, 0x7

    if-ne v8, v9, :cond_e

    .line 315
    iget-object v8, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    const/16 v9, 0x12

    iput v9, v8, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->callType:I

    goto :goto_3

    .line 316
    :cond_e
    iget-object v8, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget v8, v8, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->callType:I

    const/16 v9, 0x8

    if-ne v8, v9, :cond_f

    .line 317
    iget-object v8, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    const/16 v9, 0x13

    iput v9, v8, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->callType:I

    .line 319
    :cond_f
    :goto_3
    iget-object v8, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    iget-object v9, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget v9, v9, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->callType:I

    invoke-virtual {v8, v9}, Lcom/sec/ims/volte2/data/CallProfile;->setCallType(I)V

    .line 321
    :cond_10
    iget-object v8, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v8}, Lcom/sec/ims/volte2/data/CallProfile;->getDialingNumber()Ljava/lang/String;

    move-result-object v8

    .line 323
    .local v8, "dialedNumer":Ljava/lang/String;
    iget-object v9, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v9}, Lcom/sec/ims/volte2/data/CallProfile;->getUrn()Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x0

    if-eqz v9, :cond_11

    .line 324
    iget-object v9, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v9}, Lcom/sec/ims/volte2/data/CallProfile;->getUrn()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v9

    .local v9, "destUri":Lcom/sec/ims/util/ImsUri;
    goto :goto_4

    .line 326
    .end local v9    # "destUri":Lcom/sec/ims/util/ImsUri;
    :cond_11
    iget-object v9, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v11, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v11, v11, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v11, v11, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v11}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v11

    invoke-virtual {v9, v8, v10, v11}, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->buildUri(Ljava/lang/String;Ljava/lang/String;I)Lcom/sec/ims/util/ImsUri;

    move-result-object v9

    .line 329
    .restart local v9    # "destUri":Lcom/sec/ims/util/ImsUri;
    :goto_4
    iget-object v11, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v11, v11, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v11, v11, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v12, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v12, v12, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    sget-object v14, Lcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;->EMERGENCY:Lcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;

    invoke-interface {v11, v12, v14}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getImsProfile(ILcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;)Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    .line 330
    if-nez v2, :cond_12

    .line 331
    const-string v5, "[ReadyToCall] EmergencyProfile is null!"

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 332
    return v6

    .line 334
    :cond_12
    iget-object v11, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v11, v11, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->getMnoName()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v12

    iput-object v12, v11, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    .line 335
    iget-object v11, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v11, v11, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v11, v11, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v12, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v11, v12, :cond_13

    const-string v11, "922"

    invoke-virtual {v11, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_13

    .line 336
    invoke-static {}, Lcom/sec/internal/ims/util/UriGeneratorFactory;->getInstance()Lcom/sec/internal/ims/util/UriGeneratorFactory;

    move-result-object v11

    iget-object v12, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 337
    invoke-virtual {v12}, Lcom/sec/ims/volte2/data/CallProfile;->getOriginatingUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v12

    sget-object v14, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->VOLTE_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    .line 336
    invoke-virtual {v11, v12, v14}, Lcom/sec/internal/ims/util/UriGeneratorFactory;->get(Lcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;)Lcom/sec/internal/ims/util/UriGenerator;

    move-result-object v11

    .line 338
    .local v11, "generator":Lcom/sec/internal/ims/util/UriGenerator;
    sget-object v12, Lcom/sec/ims/util/ImsUri$UriType;->SIP_URI:Lcom/sec/ims/util/ImsUri$UriType;

    invoke-virtual {v11, v12, v8, v10}, Lcom/sec/internal/ims/util/UriGenerator;->getNetworkPreferredUri(Lcom/sec/ims/util/ImsUri$UriType;Ljava/lang/String;Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v9

    .line 340
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "[ReadyToCall] makecall target change to "

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v3, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 343
    .end local v11    # "generator":Lcom/sec/internal/ims/util/UriGenerator;
    :cond_13
    new-instance v11, Lcom/sec/internal/ims/volte2/data/CallSetupData;

    iget-object v12, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget v12, v12, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->callType:I

    iget-object v14, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v14, v14, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v14, v14, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 344
    invoke-virtual {v14}, Lcom/sec/ims/volte2/data/CallProfile;->getCLI()Ljava/lang/String;

    move-result-object v14

    invoke-direct {v11, v9, v8, v12, v14}, Lcom/sec/internal/ims/volte2/data/CallSetupData;-><init>(Lcom/sec/ims/util/ImsUri;Ljava/lang/String;ILjava/lang/String;)V

    .line 345
    .local v11, "data":Lcom/sec/internal/ims/volte2/data/CallSetupData;
    iget-object v12, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    invoke-virtual {v12}, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->getOriginatingUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v12

    invoke-virtual {v11, v12}, Lcom/sec/internal/ims/volte2/data/CallSetupData;->setOriginatingUri(Lcom/sec/ims/util/ImsUri;)V

    .line 346
    iget-object v12, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v14, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v14, v14, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v14, v14, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-interface {v12, v14}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getLteEpsOnlyAttached(I)Z

    move-result v12

    invoke-virtual {v11, v12}, Lcom/sec/internal/ims/volte2/data/CallSetupData;->setLteEpsOnlyAttached(Z)V

    .line 348
    iget-object v12, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    invoke-static {v12}, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->access$500(Lcom/sec/internal/ims/volte2/ImsEmergencySession;)Lcom/sec/ims/ImsRegistration;

    move-result-object v12

    .line 349
    .local v12, "reg":Lcom/sec/ims/ImsRegistration;
    if-eqz v12, :cond_14

    .line 350
    invoke-virtual {v12}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v4

    .line 352
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "bind network for MediaEngine "

    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Lcom/sec/ims/ImsRegistration;->getNetwork()Landroid/net/Network;

    move-result-object v5

    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 353
    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMediaController:Lcom/sec/internal/ims/volte2/util/IImsMediaController;

    invoke-virtual {v12}, Lcom/sec/ims/ImsRegistration;->getNetwork()Landroid/net/Network;

    move-result-object v14

    invoke-interface {v5, v14}, Lcom/sec/internal/ims/volte2/util/IImsMediaController;->bindToNetwork(Landroid/net/Network;)V

    .line 357
    :cond_14
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getPdnController()Lcom/sec/internal/ims/imsservice/PdnController;

    move-result-object v5

    .line 358
    .local v5, "pdnController":Lcom/sec/internal/ims/imsservice/PdnController;
    iget-object v14, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v14, v14, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v14, v14, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v15, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    if-ne v14, v15, :cond_15

    .line 359
    iget-object v14, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v14, v14, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v14, v14, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-virtual {v5, v14}, Lcom/sec/internal/ims/imsservice/PdnController;->isEmergencyEpdgConnected(I)Z

    move-result v14

    if-eqz v14, :cond_15

    .line 360
    iget-object v14, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v14, v14, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    invoke-virtual {v14, v10}, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->getPEmergencyInfoOfAtt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v11, v14}, Lcom/sec/internal/ims/volte2/data/CallSetupData;->setPEmergencyInfoOfAtt(Ljava/lang/String;)V

    .line 361
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "e911Aid = "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Lcom/sec/internal/ims/volte2/data/CallSetupData;->getPEmergencyInfoOfAtt()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v3, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 365
    :cond_15
    iget-object v14, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v14, v14, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    invoke-static {v14}, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->access$1000(Lcom/sec/internal/ims/volte2/ImsEmergencySession;)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v14

    .line 366
    .local v14, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-eqz v14, :cond_16

    .line 367
    invoke-virtual {v14}, Lcom/sec/internal/ims/imsservice/UserAgent;->getNetwork()Landroid/net/Network;

    move-result-object v15

    .line 368
    .local v15, "emergencyNwk":Landroid/net/Network;
    if-eqz v15, :cond_16

    .line 369
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "bind network for Emergency VT or RTT "

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v3, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 370
    iget-object v10, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v10, v10, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v10, v10, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMediaController:Lcom/sec/internal/ims/volte2/util/IImsMediaController;

    invoke-interface {v10, v15}, Lcom/sec/internal/ims/volte2/util/IImsMediaController;->bindToNetwork(Landroid/net/Network;)V

    .line 374
    .end local v15    # "emergencyNwk":Landroid/net/Network;
    :cond_16
    iget-object v10, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v10, v10, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v10, v10, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v13, Lcom/sec/internal/ims/util/Mno;->TMOBILE:Lcom/sec/internal/ims/util/Mno;

    if-ne v10, v13, :cond_17

    .line 375
    iget-object v10, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v10, v10, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    const/16 v13, 0x133

    move/from16 v17, v7

    .end local v7    # "sessionId":I
    .local v17, "sessionId":I
    const-wide/16 v6, 0x2710

    invoke-virtual {v10, v13, v6, v7}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->sendMessageDelayed(IJ)V

    goto :goto_5

    .line 374
    .end local v17    # "sessionId":I
    .restart local v7    # "sessionId":I
    :cond_17
    move/from16 v17, v7

    .line 379
    .end local v7    # "sessionId":I
    .restart local v17    # "sessionId":I
    :goto_5
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->BELL:Lcom/sec/internal/ims/util/Mno;

    if-eq v6, v7, :cond_19

    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->ROGERS:Lcom/sec/internal/ims/util/Mno;

    if-eq v6, v7, :cond_19

    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->TELUS:Lcom/sec/internal/ims/util/Mno;

    if-eq v6, v7, :cond_19

    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->KOODO:Lcom/sec/internal/ims/util/Mno;

    if-eq v6, v7, :cond_19

    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->VTR:Lcom/sec/internal/ims/util/Mno;

    if-eq v6, v7, :cond_19

    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->EASTLINK:Lcom/sec/internal/ims/util/Mno;

    if-ne v6, v7, :cond_18

    goto :goto_6

    :cond_18
    move-object v10, v2

    goto :goto_7

    .line 380
    :cond_19
    :goto_6
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v6, v6, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/imsservice/PdnController;->isEmergencyEpdgConnected(I)Z

    move-result v6

    if-nez v6, :cond_1a

    .line 381
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    const/16 v7, 0x133

    move-object v10, v2

    .end local v2    # "emergencyProfile":Lcom/sec/ims/settings/ImsProfile;
    .local v10, "emergencyProfile":Lcom/sec/ims/settings/ImsProfile;
    const-wide/16 v1, 0x2328

    invoke-virtual {v6, v7, v1, v2}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->sendMessageDelayed(IJ)V

    goto :goto_7

    .line 380
    .end local v10    # "emergencyProfile":Lcom/sec/ims/settings/ImsProfile;
    .restart local v2    # "emergencyProfile":Lcom/sec/ims/settings/ImsProfile;
    :cond_1a
    move-object v10, v2

    .line 386
    .end local v2    # "emergencyProfile":Lcom/sec/ims/settings/ImsProfile;
    .restart local v10    # "emergencyProfile":Lcom/sec/ims/settings/ImsProfile;
    :goto_7
    iget-object v1, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->YTL:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v2, :cond_1c

    .line 387
    if-eqz v14, :cond_1c

    invoke-virtual {v14}, Lcom/sec/internal/ims/imsservice/UserAgent;->isRegistering()Z

    move-result v1

    if-nez v1, :cond_1b

    invoke-virtual {v14}, Lcom/sec/internal/ims/imsservice/UserAgent;->isDeregistring()Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 388
    :cond_1b
    iget-object v1, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->access$602(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;Z)Z

    .line 389
    iget-object v1, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    new-instance v3, Lcom/sec/ims/util/SipError;

    const-string v6, "UA is de/registring status"

    const/16 v7, 0x3e9

    invoke-direct {v3, v7, v6}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    const/4 v6, -0x1

    const/4 v7, 0x4

    invoke-virtual {v1, v7, v2, v6, v3}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 392
    goto :goto_8

    .line 396
    :cond_1c
    iget-object v1, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v2, v2, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    const/4 v6, 0x0

    invoke-interface {v1, v4, v11, v6, v2}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->makeCall(ILcom/sec/internal/ims/volte2/data/CallSetupData;Ljava/util/HashMap;I)I

    move-result v1

    .line 398
    .end local v17    # "sessionId":I
    .local v1, "sessionId":I
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[ReadyToCall] makeCall() returned session id "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 399
    if-gez v1, :cond_1d

    .line 400
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    new-instance v3, Lcom/sec/ims/util/SipError;

    const-string/jumbo v6, "stack return -1."

    const/16 v7, 0x3e9

    invoke-direct {v3, v7, v6}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    const/4 v6, -0x1

    const/4 v7, 0x4

    const/4 v13, 0x0

    invoke-virtual {v2, v7, v13, v6, v3}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 403
    goto :goto_8

    .line 406
    :cond_1d
    const/4 v13, 0x0

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->setSessionId(I)V

    .line 407
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v2, v13}, Lcom/sec/ims/volte2/data/CallProfile;->setDirection(I)V

    .line 409
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v3, v2, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mOutgoingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;

    invoke-static {v2, v3}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->access$1100(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 410
    nop

    .line 452
    .end local v1    # "sessionId":I
    .end local v4    # "regId":I
    .end local v5    # "pdnController":Lcom/sec/internal/ims/imsservice/PdnController;
    .end local v8    # "dialedNumer":Ljava/lang/String;
    .end local v9    # "destUri":Lcom/sec/ims/util/ImsUri;
    .end local v11    # "data":Lcom/sec/internal/ims/volte2/data/CallSetupData;
    .end local v12    # "reg":Lcom/sec/ims/ImsRegistration;
    .end local v14    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    :goto_8
    move-object v2, v10

    goto/16 :goto_d

    .line 136
    .end local v10    # "emergencyProfile":Lcom/sec/ims/settings/ImsProfile;
    .restart local v2    # "emergencyProfile":Lcom/sec/ims/settings/ImsProfile;
    :cond_1e
    move-object/from16 v1, v16

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "mdecType : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v5, v5, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMdecType:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 137
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMdecType:I

    if-ne v4, v10, :cond_1f

    .line 138
    const-string v1, "[ReadyToCall] start: E911 is not allowed on SD."

    invoke-static {v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 139
    iget-object v1, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    sget-object v3, Lcom/sec/internal/ims/util/SipErrorBase;->E911_NOT_ALLOWED_ON_SD:Lcom/sec/ims/util/SipError;

    const/4 v4, -0x1

    const/4 v5, 0x4

    const/4 v6, 0x0

    invoke-virtual {v1, v5, v6, v4, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 140
    goto/16 :goto_d

    .line 143
    :cond_1f
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v4

    .line 144
    .local v4, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    if-nez v4, :cond_20

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->DEFAULT:Lcom/sec/internal/ims/util/Mno;

    goto :goto_9

    :cond_20
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v5

    .line 145
    .local v5, "mno":Lcom/sec/internal/ims/util/Mno;
    :goto_9
    sget-object v6, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v5, v6, :cond_21

    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-static {v6}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->access$000(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;)Z

    move-result v6

    if-nez v6, :cond_21

    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    invoke-static {v6}, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->access$100(Lcom/sec/internal/ims/volte2/ImsEmergencySession;)Z

    move-result v6

    if-eqz v6, :cond_21

    .line 146
    const-string v1, "Deregistering is in progress. retry after 1sec"

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 147
    iget-object v1, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-static/range {p1 .. p1}, Landroid/os/Message;->obtain(Landroid/os/Message;)Landroid/os/Message;

    move-result-object v3

    invoke-virtual {v1, v3, v8, v9}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->sendMessageDelayed(Landroid/os/Message;J)V

    .line 148
    iget-object v1, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    const/4 v3, 0x1

    invoke-static {v1, v3}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->access$002(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;Z)Z

    .line 149
    goto/16 :goto_d

    .line 152
    :cond_21
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v7, v7, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    sget-object v10, Lcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;->EMERGENCY:Lcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;

    invoke-interface {v6, v7, v10}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getImsProfile(ILcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;)Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    .line 153
    if-eqz v4, :cond_23

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/SimManager;->getDevMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/internal/ims/util/Mno;->isAus()Z

    move-result v6

    if-eqz v6, :cond_23

    if-nez v2, :cond_23

    .line 157
    iget-object v1, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->access$000(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;)Z

    move-result v1

    if-nez v1, :cond_22

    .line 158
    const-string/jumbo v1, "switching network is in progress. retry after 1sec"

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 159
    iget-object v1, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-static/range {p1 .. p1}, Landroid/os/Message;->obtain(Landroid/os/Message;)Landroid/os/Message;

    move-result-object v3

    invoke-virtual {v1, v3, v8, v9}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->sendMessageDelayed(Landroid/os/Message;J)V

    .line 160
    iget-object v1, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    const/4 v3, 0x1

    invoke-static {v1, v3}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->access$002(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;Z)Z

    goto/16 :goto_d

    .line 162
    :cond_22
    const-string v1, "no Emergency profile, should CSFB now..."

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 163
    iget-object v1, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-static {v1, v14}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->access$200(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;I)V

    .line 164
    iget-object v1, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-virtual {v1, v14}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->sendMessage(I)V

    .line 166
    goto/16 :goto_d

    .line 169
    :cond_23
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    invoke-virtual {v6}, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->isEmergencyAvailable()Z

    move-result v6

    if-nez v6, :cond_24

    .line 170
    const-string v1, "emergency service unavailable. do CSFB"

    invoke-static {v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 171
    iget-object v1, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-static {v1, v14}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->access$300(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;I)V

    .line 172
    iget-object v1, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-virtual {v1, v14}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->sendMessage(I)V

    .line 173
    goto/16 :goto_d

    .line 176
    :cond_24
    sget-object v6, Lcom/sec/internal/ims/util/Mno;->H3G_SE:Lcom/sec/internal/ims/util/Mno;

    if-eq v5, v6, :cond_25

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->H3G:Lcom/sec/internal/ims/util/Mno;

    if-eq v5, v6, :cond_25

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->TELIA_SWE:Lcom/sec/internal/ims/util/Mno;

    if-ne v5, v6, :cond_26

    .line 178
    :cond_25
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getPdnController()Lcom/sec/internal/ims/imsservice/PdnController;

    move-result-object v6

    .line 179
    .local v6, "pdnController":Lcom/sec/internal/ims/imsservice/PdnController;
    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v7, v7, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/imsservice/PdnController;->getVopsIndication(I)Lcom/sec/internal/ims/util/VoPsIndication;

    move-result-object v7

    sget-object v10, Lcom/sec/internal/ims/util/VoPsIndication;->NOT_SUPPORTED:Lcom/sec/internal/ims/util/VoPsIndication;

    if-ne v7, v10, :cond_26

    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mContext:Landroid/content/Context;

    .line 181
    invoke-static {v7}, Lcom/sec/internal/ims/util/os/TelephonyManagerWrapper;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/util/os/ITelephonyManager;

    move-result-object v7

    iget-object v10, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v10, v10, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v10, v10, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-static {v10}, Lcom/sec/internal/ims/config/ImsUtil;->getSubId(I)I

    move-result v10

    invoke-interface {v7, v10}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getDataNetworkType(I)I

    move-result v7

    if-ne v7, v12, :cond_26

    .line 183
    const-string v1, "[ReadyToCall] if VoPS is not supported, do CSFB"

    invoke-static {v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 185
    iget-object v1, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-static {v1, v14}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->access$400(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;I)V

    .line 186
    iget-object v1, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-virtual {v1, v14}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->sendMessage(I)V

    .line 187
    goto/16 :goto_d

    .line 190
    .end local v6    # "pdnController":Lcom/sec/internal/ims/imsservice/PdnController;
    :cond_26
    sget-object v6, Lcom/sec/internal/ims/util/Mno;->DOCOMO:Lcom/sec/internal/ims/util/Mno;

    if-ne v5, v6, :cond_27

    .line 191
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v7, v7, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-interface {v6, v7}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->isEmergencyCallProhibited(I)Z

    move-result v6

    if-eqz v6, :cond_27

    .line 192
    const-string v1, "[ReadyToCall] if DCM get 503 error in regi, do CSFB"

    invoke-static {v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 194
    iget-object v1, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-virtual {v1, v14}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->sendMessage(I)V

    .line 195
    goto/16 :goto_d

    .line 198
    :cond_27
    sget-object v6, Lcom/sec/internal/ims/util/Mno;->VODAFONE_UK:Lcom/sec/internal/ims/util/Mno;

    if-eq v5, v6, :cond_28

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->H3G_DK:Lcom/sec/internal/ims/util/Mno;

    if-eq v5, v6, :cond_28

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->TELENOR_DK:Lcom/sec/internal/ims/util/Mno;

    if-ne v5, v6, :cond_29

    .line 200
    :cond_28
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v6}, Lcom/sec/ims/volte2/data/CallProfile;->getEmergemcyRat()Ljava/lang/String;

    move-result-object v6

    const-string v7, "VoWIFI"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_29

    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    .line 201
    invoke-static {v6}, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->access$500(Lcom/sec/internal/ims/volte2/ImsEmergencySession;)Lcom/sec/ims/ImsRegistration;

    move-result-object v6

    if-nez v6, :cond_29

    .line 202
    const-string v1, "[ReadyToCall] No IMS Registration, Do Call End"

    invoke-static {v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 204
    iget-object v1, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    new-instance v3, Lcom/sec/ims/util/SipError;

    const-string v6, "No VoWIFI Registration"

    const/16 v7, 0x3e9

    invoke-direct {v3, v7, v6}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    const/4 v6, -0x1

    const/4 v7, 0x4

    const/4 v8, 0x0

    invoke-virtual {v1, v7, v8, v6, v3}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 207
    goto/16 :goto_d

    .line 211
    :cond_29
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v7, v6, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v7}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v7

    iput v7, v6, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->callType:I

    .line 212
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    invoke-interface {v6}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getAutomaticMode()Z

    move-result v6

    const/4 v7, 0x1

    if-ne v6, v7, :cond_2c

    .line 213
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget v6, v6, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->callType:I

    const/4 v7, 0x7

    if-ne v6, v7, :cond_2a

    .line 214
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    const/16 v7, 0x12

    iput v7, v6, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->callType:I

    goto :goto_a

    .line 215
    :cond_2a
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget v6, v6, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->callType:I

    const/16 v7, 0x8

    if-ne v6, v7, :cond_2b

    .line 216
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    const/16 v7, 0x13

    iput v7, v6, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->callType:I

    .line 218
    :cond_2b
    :goto_a
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget v7, v7, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->callType:I

    invoke-virtual {v6, v7}, Lcom/sec/ims/volte2/data/CallProfile;->setCallType(I)V

    .line 221
    :cond_2c
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-virtual {v6, v11}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v6

    .line 222
    .local v6, "result":Landroid/os/Message;
    const v7, 0x3000001d

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v7, v1}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 223
    iget-object v1, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v7, v7, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-interface {v1, v7, v6}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->startEmergencyRegistration(ILandroid/os/Message;)I

    .line 245
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->KDDI:Lcom/sec/internal/ims/util/Mno;

    if-eq v5, v1, :cond_30

    .line 246
    const-wide/16 v10, 0x0

    .line 247
    .local v10, "delay":J
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v5, v1, :cond_2e

    .line 249
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getPdnController()Lcom/sec/internal/ims/imsservice/PdnController;

    move-result-object v1

    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v7, v7, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    .line 250
    invoke-virtual {v1, v7}, Lcom/sec/internal/ims/imsservice/PdnController;->isEpdgConnected(I)Z

    move-result v1

    if-eqz v1, :cond_2d

    .line 251
    iget-object v1, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->getWlan911Fail()I

    move-result v1

    int-to-long v12, v1

    mul-long/2addr v12, v8

    .end local v10    # "delay":J
    .local v12, "delay":J
    goto :goto_b

    .line 253
    .end local v12    # "delay":J
    .restart local v10    # "delay":J
    :cond_2d
    iget-object v1, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->getLte911Fail()I

    move-result v1

    int-to-long v12, v1

    mul-long/2addr v12, v8

    .end local v10    # "delay":J
    .restart local v12    # "delay":J
    goto :goto_b

    .line 256
    .end local v12    # "delay":J
    .restart local v10    # "delay":J
    :cond_2e
    iget-object v1, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->getLte911FailFromGlobalSettings()I

    move-result v1

    int-to-long v12, v1

    mul-long/2addr v12, v8

    .line 259
    .end local v10    # "delay":J
    .restart local v12    # "delay":J
    :goto_b
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v5, v1, :cond_2f

    .line 260
    const-string v1, "[ReadyToCall] TMO_E911 start E1 Timer"

    invoke-static {v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_c

    .line 262
    :cond_2f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "[ReadyToCall] start Tlte or TWlan-911fail"

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, " millis."

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 264
    :goto_c
    const v1, 0x3000001e

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v7, v7, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ","

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 265
    iget-object v1, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-virtual {v1, v14, v12, v13}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->sendMessageDelayed(IJ)V

    .line 452
    .end local v4    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    .end local v5    # "mno":Lcom/sec/internal/ims/util/Mno;
    .end local v6    # "result":Landroid/os/Message;
    .end local v12    # "delay":J
    :cond_30
    :goto_d
    const/4 v1, 0x1

    return v1

    .line 436
    :cond_31
    const/4 v1, 0x0

    return v1
.end method
