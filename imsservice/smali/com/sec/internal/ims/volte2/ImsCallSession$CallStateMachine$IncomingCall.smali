.class public Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;
.super Lcom/sec/internal/ims/util/State;
.source "ImsCallSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "IncomingCall"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;)V
    .locals 0
    .param p1, "this$1"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    .line 1330
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method


# virtual methods
.method public enter()V
    .locals 10

    .line 1333
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/4 v1, 0x0

    iput v1, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    .line 1334
    const/4 v2, -0x1

    iput v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    .line 1335
    const-string v2, ""

    iput-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    .line 1336
    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "Enter [IncomingCall]"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1337
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v2, :cond_0

    invoke-static {}, Lcom/sec/internal/ims/util/os/ImsGateConfig;->isGateEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 1338
    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v0

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isVideoCall(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1340
    const-string v0, "GATE"

    const-string v2, "<GATE-M>INCOMING_VIDEO_CALL</GATE-M>"

    invoke-static {v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->g(Ljava/lang/String;Ljava/lang/String;)V

    .line 1344
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/util/IMSLog$LAZER_TYPE;->CALL:Lcom/sec/internal/ims/util/IMSLog$LAZER_TYPE;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallId()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " - START INCOMING"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->lazer(Lcom/sec/internal/ims/util/IMSLog$LAZER_TYPE;Ljava/lang/String;)V

    .line 1347
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    if-eqz v0, :cond_1

    .line 1348
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v0}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getRingingTimer()I

    move-result v0

    .line 1349
    .local v0, "ringTimer":I
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    int-to-long v3, v0

    const-wide/16 v5, 0x3e8

    mul-long/2addr v3, v5

    invoke-virtual {v2, v3, v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->startRingTimer(J)V

    .line 1352
    .end local v0    # "ringTimer":I
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mKaSender:Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;

    if-eqz v0, :cond_2

    .line 1353
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mKaSender:Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->start()V

    .line 1356
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v2

    invoke-virtual {v0, v2, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->determineCamera(IZ)I

    move-result v0

    .line 1357
    .local v0, "cameraId":I
    if-ltz v0, :cond_5

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$1600(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z

    move-result v1

    if-nez v1, :cond_5

    .line 1358
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    invoke-interface {v1}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getCallCount()[I

    move-result-object v1

    .line 1359
    .local v1, "callsCount":[I
    const/4 v2, 0x1

    aget v3, v1, v2

    if-le v3, v2, :cond_3

    .line 1361
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v2, v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->startCamera(I)V

    goto :goto_0

    .line 1362
    :cond_3
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->SKT:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v3, :cond_4

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$1700(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 1363
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "delay camera start due to check isTPhoneRelaxMode"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1364
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v5, 0x18

    const/4 v6, 0x0

    const/4 v7, -0x1

    const-wide/16 v8, 0x5dc

    invoke-virtual/range {v4 .. v9}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessageDelayed(IIIJ)V

    goto :goto_0

    .line 1366
    :cond_4
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "camera in use by other app"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1367
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v5, 0x18

    const/4 v6, 0x0

    const/4 v7, -0x1

    const-wide/16 v8, 0x64

    invoke-virtual/range {v4 .. v9}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessageDelayed(IIIJ)V

    .line 1370
    .end local v1    # "callsCount":[I
    :cond_5
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v1}, Lcom/sec/ims/volte2/data/CallProfile;->getHistoryInfo()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_6

    .line 1371
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnCallForwarded()V

    .line 1373
    :cond_6
    return-void
.end method

.method public exit()V
    .locals 2

    .line 1721
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v1, 0x18

    invoke-static {v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$3800(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;I)V

    .line 1722
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v0, p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->setPreviousState(Lcom/sec/internal/ims/util/State;)V

    .line 1723
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->stopRingTimer()V

    .line 1724
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 18
    .param p1, "msg"    # Landroid/os/Message;

    .line 1378
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[IncomingCall] processMessage "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v1, Landroid/os/Message;->what:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v5, v1, Landroid/os/Message;->what:I

    invoke-static {v4, v5}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$300(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1379
    iget v2, v1, Landroid/os/Message;->what:I

    const/16 v3, 0x8

    const/16 v4, 0x18

    const-string v5, ""

    const/16 v6, 0x3e9

    const/4 v7, 0x2

    const/4 v8, -0x1

    const/4 v9, 0x4

    const/4 v10, 0x0

    const/4 v11, 0x1

    if-eq v2, v11, :cond_33

    const/16 v12, 0x29

    const/4 v13, 0x0

    if-eq v2, v12, :cond_30

    const/16 v12, 0x40

    if-eq v2, v12, :cond_2e

    const/16 v12, 0x64

    if-eq v2, v12, :cond_2d

    const/16 v12, 0xcc

    if-eq v2, v12, :cond_2a

    const/16 v12, 0x12e

    if-eq v2, v12, :cond_29

    const/16 v12, 0x131

    if-eq v2, v12, :cond_28

    const/16 v12, 0x190

    if-eq v2, v12, :cond_2d

    const/16 v12, 0x1f6

    if-eq v2, v12, :cond_27

    const/16 v12, 0x1388

    if-eq v2, v12, :cond_25

    const/4 v12, 0x3

    if-eq v2, v12, :cond_2d

    if-eq v2, v9, :cond_2d

    const/16 v15, 0x33

    if-eq v2, v15, :cond_23

    const/16 v15, 0x34

    if-eq v2, v15, :cond_1f

    const/16 v15, 0x50

    if-eq v2, v15, :cond_1e

    const/16 v15, 0x51

    if-eq v2, v15, :cond_1d

    packed-switch v2, :pswitch_data_0

    goto/16 :goto_6

    .line 1381
    :pswitch_0
    const-string/jumbo v2, "service.camera.running"

    invoke-static {v2, v10}, Landroid/os/SemSystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 1382
    .local v2, "spCameraRun":I
    const-string/jumbo v3, "service.camera.rec.running"

    invoke-static {v3, v10}, Landroid/os/SemSystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 1383
    .local v3, "spCameraRecRun":I
    iget v4, v1, Landroid/os/Message;->arg1:I

    const/16 v5, 0x32

    if-ge v4, v5, :cond_2

    if-eq v2, v11, :cond_0

    if-ne v3, v11, :cond_2

    .line 1385
    :cond_0
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "trying "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v1, Landroid/os/Message;->arg1:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " delayType = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v1, Landroid/os/Message;->arg2:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1386
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v4, v11}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$1802(Lcom/sec/internal/ims/volte2/ImsCallSession;Z)Z

    .line 1387
    if-nez v2, :cond_1

    if-ne v3, v11, :cond_1

    .line 1388
    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v6, 0x18

    iget v4, v1, Landroid/os/Message;->arg1:I

    add-int/lit8 v7, v4, 0x1

    const/4 v8, 0x2

    const-wide/16 v9, 0x64

    invoke-virtual/range {v5 .. v10}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessageDelayed(IIIJ)V

    goto/16 :goto_8

    .line 1390
    :cond_1
    iget-object v12, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v13, 0x18

    iget v4, v1, Landroid/os/Message;->arg1:I

    add-int/lit8 v14, v4, 0x1

    const/4 v15, -0x1

    const-wide/16 v16, 0x64

    invoke-virtual/range {v12 .. v17}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessageDelayed(IIIJ)V

    goto/16 :goto_8

    .line 1392
    :cond_2
    iget v4, v1, Landroid/os/Message;->arg2:I

    if-ne v4, v7, :cond_3

    .line 1393
    iget-object v12, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v13, 0x18

    iget v4, v1, Landroid/os/Message;->arg1:I

    add-int/lit8 v14, v4, 0xc

    const/4 v15, -0x1

    const-wide/16 v16, 0x4b0

    invoke-virtual/range {v12 .. v17}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessageDelayed(IIIJ)V

    goto/16 :goto_8

    .line 1395
    :cond_3
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->SKT:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v5, :cond_4

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$1900(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z

    move-result v4

    if-nez v4, :cond_39

    .line 1396
    :cond_4
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mContext:Landroid/content/Context;

    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v5}, Lcom/sec/ims/volte2/data/CallProfile;->getDialingNumber()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/sec/internal/ims/util/BlockedNumberUtil;->isBlockedNumber(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_39

    .line 1397
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v5}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v5

    invoke-virtual {v4, v5, v10}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->determineCamera(IZ)I

    move-result v4

    .line 1398
    .local v4, "cameraId":I
    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->startCamera(I)V

    .line 1399
    .end local v4    # "cameraId":I
    goto/16 :goto_8

    .line 1405
    .end local v2    # "spCameraRun":I
    .end local v3    # "spCameraRecRun":I
    :pswitch_1
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    if-eqz v2, :cond_5

    .line 1406
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMdecType:I

    if-eq v2, v11, :cond_5

    .line 1407
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "bindToNetwork for MT"

    invoke-static {v2, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1408
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMediaController:Lcom/sec/internal/ims/volte2/util/IImsMediaController;

    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v5}, Lcom/sec/ims/ImsRegistration;->getNetwork()Landroid/net/Network;

    move-result-object v5

    invoke-interface {v2, v5}, Lcom/sec/internal/ims/volte2/util/IImsMediaController;->bindToNetwork(Landroid/net/Network;)V

    .line 1412
    :cond_5
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModifyRequestedProfile:Lcom/sec/ims/volte2/data/CallProfile;

    if-eqz v2, :cond_6

    .line 1413
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "[InCall] start reinvite timer"

    invoke-static {v2, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1415
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    const-wide/16 v14, 0x7d0

    invoke-virtual {v2, v14, v15}, Lcom/sec/internal/ims/volte2/ImsCallSession;->startReinviteTimer(J)V

    .line 1422
    :cond_6
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mKaSender:Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;

    if-eqz v2, :cond_7

    .line 1423
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mKaSender:Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;

    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->stop()V

    .line 1426
    :cond_7
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v5, Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v5}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v5

    iput v5, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    .line 1428
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isVideoCall(I)Z

    move-result v2

    if-eqz v2, :cond_8

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    .line 1429
    const-string v14, "mmtel-video"

    invoke-interface {v2, v5, v14}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->isCallServiceAvailable(ILjava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_8

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    if-eq v2, v3, :cond_8

    .line 1431
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "Call Type change Video to Voice for no video feature tag"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1433
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iput v11, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    .line 1436
    :cond_8
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "answerCall with callType: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1438
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isTtyCall(I)Z

    move-result v2

    if-eqz v2, :cond_a

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    if-eqz v2, :cond_a

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    .line 1439
    invoke-virtual {v2}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->getTtyType()I

    move-result v2

    if-eq v2, v11, :cond_9

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    .line 1440
    invoke-virtual {v2}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->getTtyType()I

    move-result v2

    if-ne v2, v12, :cond_a

    .line 1441
    :cond_9
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "CS TTY Enable so do not answer IMS TTY call"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1442
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iput v11, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    .line 1445
    :cond_a
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v2

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isRttCall(I)Z

    move-result v2

    if-eqz v2, :cond_d

    .line 1446
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    if-ne v2, v11, :cond_b

    .line 1447
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v3, 0xe

    iput v3, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    goto :goto_0

    .line 1448
    :cond_b
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    if-ne v2, v7, :cond_c

    .line 1449
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v3, :cond_c

    .line 1450
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v3, 0xf

    iput v3, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    .line 1453
    :cond_c
    :goto_0
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getMediaProfile()Lcom/sec/ims/volte2/data/MediaProfile;

    move-result-object v2

    invoke-virtual {v2, v11}, Lcom/sec/ims/volte2/data/MediaProfile;->setRttMode(I)V

    goto :goto_1

    .line 1455
    :cond_d
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getMediaProfile()Lcom/sec/ims/volte2/data/MediaProfile;

    move-result-object v2

    invoke-virtual {v2, v10}, Lcom/sec/ims/volte2/data/MediaProfile;->setRttMode(I)V

    .line 1458
    :goto_1
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-static {v2, v4}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$2000(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;I)V

    .line 1459
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v3, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    invoke-virtual {v2, v3, v10}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->determineCamera(IZ)I

    move-result v2

    .line 1460
    .local v2, "cameraId":I
    if-ltz v2, :cond_e

    .line 1465
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v3, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->startCamera(I)V

    goto :goto_2

    .line 1467
    :cond_e
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->stopCamera()V

    .line 1468
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v3, v8}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$2102(Lcom/sec/internal/ims/volte2/ImsCallSession;I)I

    .line 1471
    :goto_2
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iput-boolean v11, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mIsEstablished:Z

    .line 1473
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMdecType:I

    const-string v4, "call session already released"

    if-ne v3, v11, :cond_14

    .line 1474
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "mCallProfile.getReplaceSipCallId(): "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v7}, Lcom/sec/ims/volte2/data/CallProfile;->getReplaceSipCallId()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1475
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v5}, Lcom/sec/ims/volte2/data/CallProfile;->getReplaceSipCallId()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v5}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getSessionBySipCallId(Ljava/lang/String;)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v3

    .line 1476
    .local v3, "boundSession":Lcom/sec/internal/ims/volte2/ImsCallSession;
    const-string v5, ""

    .line 1477
    .local v5, "cmcCallTime":Ljava/lang/String;
    const/4 v7, 0x0

    .line 1478
    .local v7, "boundSessionForCurrentSession":Lcom/sec/internal/ims/volte2/ImsCallSession;
    iget-object v12, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v12}, Lcom/sec/ims/volte2/data/CallProfile;->getMdecBoundSessionId()I

    move-result v12

    .line 1479
    .local v12, "boundSessionIdForCurrentSession":I
    if-lez v12, :cond_f

    .line 1480
    iget-object v14, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v14, v14, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v14, v14, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    invoke-interface {v14, v12}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getSession(I)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v7

    .line 1483
    :cond_f
    if-eqz v3, :cond_10

    .line 1484
    iget-object v13, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v13, v13, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v13, v13, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v14

    invoke-virtual {v13, v14}, Lcom/sec/ims/volte2/data/CallProfile;->setMdecBoundSessionId(I)V

    .line 1485
    invoke-virtual {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallProfile()Lcom/sec/ims/volte2/data/CallProfile;

    move-result-object v13

    iget-object v14, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v14, v14, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v14, v14, Lcom/sec/internal/ims/volte2/ImsCallSession;->mSessionId:I

    invoke-virtual {v13, v14}, Lcom/sec/ims/volte2/data/CallProfile;->setMdecBoundSessionId(I)V

    .line 1486
    iget-object v13, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v13, v13, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v13}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v13

    const-string v14, "PS PD to SD pull"

    invoke-static {v13, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1487
    iget-object v13, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v13, v13, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v14, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v14, v14, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v14, v14, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v14}, Lcom/sec/ims/volte2/data/CallProfile;->getReplaceSipCallId()Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v3, v14}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$2200(Lcom/sec/internal/ims/volte2/ImsCallSession;Lcom/sec/internal/ims/volte2/ImsCallSession;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    goto :goto_3

    .line 1488
    :cond_10
    if-eqz v7, :cond_11

    .line 1489
    iget-object v13, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v13, v13, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v13}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v13

    const-string v14, "do nothing when SD call answer for PS"

    invoke-static {v13, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 1491
    :cond_11
    iget-object v14, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v14, v14, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v14}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v14

    const-string v15, "bounded session is not found"

    invoke-static {v14, v15}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1492
    iget-object v14, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v14, v14, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v14, v14, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v14}, Lcom/sec/ims/volte2/data/CallProfile;->getReplaceSipCallId()Ljava/lang/String;

    move-result-object v14

    if-nez v14, :cond_12

    .line 1493
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    .line 1494
    .local v13, "CallEstablishTimeExtra":J
    iget-object v15, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v15, v15, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v15}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v15

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "save SD call answer time for CS : "

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v15, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1495
    iget-object v8, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    invoke-interface {v8, v13, v14}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->setCallEstablishTimeExtra(J)V

    .line 1496
    .end local v13    # "CallEstablishTimeExtra":J
    goto :goto_3

    .line 1497
    :cond_12
    iget-object v8, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v8}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v8

    const-string v11, "CS PD to SD pull"

    invoke-static {v8, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1498
    iget-object v8, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v11, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v11, v11, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v11, v11, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v11}, Lcom/sec/ims/volte2/data/CallProfile;->getReplaceSipCallId()Ljava/lang/String;

    move-result-object v11

    invoke-static {v8, v13, v11}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$2200(Lcom/sec/internal/ims/volte2/ImsCallSession;Lcom/sec/internal/ims/volte2/ImsCallSession;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 1502
    :goto_3
    iget-object v8, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v11, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v11, v11, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v11}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v11

    iget-object v13, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v13, v13, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    invoke-interface {v8, v11, v13, v5}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->answerCallWithCallType(IILjava/lang/String;)I

    move-result v8

    if-gez v8, :cond_13

    .line 1503
    iget-object v8, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    new-instance v11, Lcom/sec/ims/util/SipError;

    invoke-direct {v11, v6, v4}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    const/4 v4, -0x1

    invoke-virtual {v8, v9, v10, v4, v11}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 1505
    goto/16 :goto_8

    .line 1507
    .end local v3    # "boundSession":Lcom/sec/internal/ims/volte2/ImsCallSession;
    .end local v5    # "cmcCallTime":Ljava/lang/String;
    .end local v7    # "boundSessionForCurrentSession":Lcom/sec/internal/ims/volte2/ImsCallSession;
    .end local v12    # "boundSessionIdForCurrentSession":I
    :cond_13
    goto :goto_4

    .line 1508
    :cond_14
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v5}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v5

    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    invoke-interface {v3, v5, v7}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->answerCallWithCallType(II)I

    move-result v3

    if-gez v3, :cond_15

    .line 1509
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    new-instance v5, Lcom/sec/ims/util/SipError;

    invoke-direct {v5, v6, v4}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    const/4 v4, -0x1

    invoke-virtual {v3, v9, v10, v4, v5}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 1511
    goto/16 :goto_8

    .line 1515
    :cond_15
    :goto_4
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    .line 1516
    invoke-virtual {v3}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v3

    if-nez v3, :cond_16

    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->RJIL:Lcom/sec/internal/ims/util/Mno;

    if-eq v3, v4, :cond_16

    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->SAMSUNG:Lcom/sec/internal/ims/util/Mno;

    if-ne v3, v4, :cond_1c

    .line 1517
    :cond_16
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v3}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v3

    invoke-static {v3}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isVideoCall(I)Z

    move-result v3

    if-eqz v3, :cond_17

    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    .line 1518
    invoke-static {v3}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isVideoCall(I)Z

    move-result v3

    if-nez v3, :cond_17

    .line 1519
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lcom/sec/ims/volte2/data/CallProfile;->setDowngradedVideoCall(Z)V

    .line 1520
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v3, v4}, Lcom/sec/ims/volte2/data/CallProfile;->setDowngradedAtEstablish(Z)V

    .line 1521
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v3, v10}, Lcom/sec/internal/ims/volte2/ImsCallSession;->setUserCameraOff(Z)V

    .line 1523
    :cond_17
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v3}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v3

    const/16 v4, 0x9

    if-ne v3, v4, :cond_18

    .line 1530
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iput v4, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    .line 1532
    :cond_18
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v3}, Lcom/sec/internal/ims/util/Mno;->isChn()Z

    move-result v3

    if-eqz v3, :cond_19

    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 1533
    invoke-virtual {v3}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v3

    .line 1532
    invoke-static {v3}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isVideoCall(I)Z

    move-result v3

    if-nez v3, :cond_19

    .line 1534
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/4 v4, 0x1

    iput v4, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    .line 1537
    :cond_19
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    invoke-virtual {v3, v4}, Lcom/sec/ims/volte2/data/CallProfile;->setCallType(I)V

    .line 1538
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-interface {v3, v4}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getCallCount(I)[I

    move-result-object v3

    .line 1539
    .local v3, "callsCount":[I
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    const/4 v6, 0x1

    invoke-interface {v4, v5, v6}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getSessionCountByMdecType(II)I

    move-result v4

    .line 1540
    .local v4, "pdCallCount":I
    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v5}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Notify fake ESTABLISH event. callsCount: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v7, v3, v10

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " pdCallCount: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1542
    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v5}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v5

    if-nez v5, :cond_1a

    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v5}, Lcom/sec/internal/ims/util/Mno;->isChn()Z

    move-result v5

    if-nez v5, :cond_1a

    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v5}, Lcom/sec/internal/ims/util/Mno;->isJpn()Z

    move-result v5

    if-eqz v5, :cond_1b

    :cond_1a
    aget v5, v3, v10

    sub-int/2addr v5, v4

    const/4 v6, 0x1

    if-le v5, v6, :cond_1b

    .line 1544
    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v5}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "force to set modifiable to false for fake ESTABLISH"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1546
    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v5, v10}, Lcom/sec/ims/volte2/data/CallProfile;->setRemoteVideoCapa(Z)V

    .line 1548
    :cond_1b
    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v5}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnEstablished()V

    .line 1550
    .end local v3    # "callsCount":[I
    .end local v4    # "pdCallCount":I
    :cond_1c
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    const/4 v4, 0x1

    invoke-static {v3, v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$2302(Lcom/sec/internal/ims/volte2/ImsCallSession;Z)Z

    .line 1551
    goto/16 :goto_8

    .line 1675
    .end local v2    # "cameraId":I
    :cond_1d
    move v4, v11

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "Resume video defered"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1676
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iput-boolean v4, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->isDeferedVideoResume:Z

    .line 1677
    invoke-static {v2, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$3500(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V

    .line 1678
    goto/16 :goto_8

    .line 1670
    :cond_1e
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "Hold video defered"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1671
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-static {v2, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$3400(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V

    .line 1672
    goto/16 :goto_8

    .line 1644
    :cond_1f
    iget-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Landroid/os/Bundle;

    .line 1645
    .local v2, "bundle":Landroid/os/Bundle;
    const-string/jumbo v3, "profile"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v3

    check-cast v3, Lcom/sec/ims/volte2/data/CallProfile;

    .line 1646
    .local v3, "profile":Lcom/sec/ims/volte2/data/CallProfile;
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-interface {v4, v5}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getSrvccVersion(I)I

    move-result v4

    .line 1647
    .local v4, "srvccVersion":I
    if-nez v3, :cond_21

    if-eqz v4, :cond_21

    const/16 v5, 0xa

    if-ge v4, v5, :cond_20

    .line 1648
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getGcfPref()Ljava/lang/Boolean;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-eqz v5, :cond_21

    .line 1649
    :cond_20
    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v5}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "MT aSRVCC supported"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1650
    new-instance v5, Lcom/sec/internal/ims/util/SipReason;

    const-string v6, "cause"

    invoke-virtual {v2, v6}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v6

    .line 1651
    const-string/jumbo v7, "reasonText"

    invoke-virtual {v2, v7}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-array v8, v10, [Ljava/lang/String;

    const-string v9, "SIP"

    invoke-direct {v5, v9, v6, v7, v8}, Lcom/sec/internal/ims/util/SipReason;-><init>(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    .line 1652
    .local v5, "reason":Lcom/sec/internal/ims/util/SipReason;
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v7}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v7

    invoke-interface {v6, v7, v5}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->sendReInvite(ILcom/sec/internal/ims/util/SipReason;)I

    .line 1653
    .end local v5    # "reason":Lcom/sec/internal/ims/util/SipReason;
    goto/16 :goto_8

    .line 1654
    :cond_21
    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v5}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "Postpone update request till established state"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1655
    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iput-object v3, v5, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModifyRequestedProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 1656
    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModifyRequestedProfile:Lcom/sec/ims/volte2/data/CallProfile;

    if-eqz v5, :cond_22

    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModifyRequestedProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v5}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v5

    invoke-static {v5}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isTtyCall(I)Z

    move-result v5

    if-nez v5, :cond_39

    .line 1657
    :cond_22
    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v5}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "deferMessage only for non TTY UPDATE"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1658
    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-static {v5, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$3200(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V

    goto/16 :goto_8

    .line 1664
    .end local v2    # "bundle":Landroid/os/Bundle;
    .end local v3    # "profile":Lcom/sec/ims/volte2/data/CallProfile;
    .end local v4    # "srvccVersion":I
    :cond_23
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "received hold request maybe because of FAST_ACCEPT"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1665
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->RJIL:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v3, :cond_24

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->SAMSUNG:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v3, :cond_39

    .line 1666
    :cond_24
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-static {v2, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$3300(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V

    goto/16 :goto_8

    .line 1588
    :cond_25
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v3}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v3

    iput v3, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    .line 1589
    iget v2, v1, Landroid/os/Message;->arg1:I

    .line 1590
    .local v2, "qci":I
    const/4 v3, 0x1

    if-ne v2, v3, :cond_39

    .line 1591
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    sget-object v4, Lcom/sec/internal/ims/util/SipErrorBase;->PRECONDITION_FAILURE:Lcom/sec/ims/util/SipError;

    iput-object v4, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sipError:Lcom/sec/ims/util/SipError;

    .line 1592
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v4

    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sipError:Lcom/sec/ims/util/SipError;

    invoke-interface {v3, v4, v6, v7}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->rejectCall(IILcom/sec/ims/util/SipError;)I

    move-result v3

    const/16 v4, 0x4b1

    if-gez v3, :cond_26

    .line 1593
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    new-instance v6, Lcom/sec/ims/util/SipError;

    invoke-direct {v6, v4, v5}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    const/4 v4, -0x1

    invoke-virtual {v3, v9, v10, v4, v6}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 1595
    goto/16 :goto_8

    .line 1597
    :cond_26
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnEnded(I)V

    .line 1599
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mEndingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$EndingCall;

    invoke-static {v3, v4}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$2700(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 1600
    goto/16 :goto_8

    .line 1686
    .end local v2    # "qci":I
    :cond_27
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    const/4 v3, 0x1

    iput-boolean v3, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mReinvite:Z

    .line 1687
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "[IncomingCall] Re-INVITE defered"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1688
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-static {v2, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$3600(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V

    .line 1689
    goto/16 :goto_8

    .line 1692
    :cond_28
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "[IncomingCall] Sending Dummy Dns"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1693
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendDummyDnsQuery()V

    .line 1694
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->startDummyDnsTimer()V

    .line 1695
    goto/16 :goto_8

    .line 1698
    :cond_29
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "[IncomingCall] Re-INVITE Timer expired defered"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1699
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-static {v2, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$3700(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V

    .line 1700
    goto/16 :goto_8

    .line 1605
    :cond_2a
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    const/16 v4, 0xd

    if-ne v2, v3, :cond_2b

    .line 1606
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    const/16 v8, 0x9

    invoke-virtual {v3, v8}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSipErrorFromUserReason(I)Lcom/sec/ims/util/SipError;

    move-result-object v3

    iput-object v3, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sipError:Lcom/sec/ims/util/SipError;

    goto :goto_5

    .line 1608
    :cond_2b
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSipErrorFromUserReason(I)Lcom/sec/ims/util/SipError;

    move-result-object v3

    iput-object v3, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sipError:Lcom/sec/ims/util/SipError;

    .line 1610
    :goto_5
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v3

    iget-object v8, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    iget-object v11, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v11, v11, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sipError:Lcom/sec/ims/util/SipError;

    invoke-interface {v2, v3, v8, v11}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->rejectCall(IILcom/sec/ims/util/SipError;)I

    move-result v2

    if-gez v2, :cond_2c

    .line 1611
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    new-instance v3, Lcom/sec/ims/util/SipError;

    invoke-direct {v3, v6, v5}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    const/4 v4, -0x1

    invoke-virtual {v2, v9, v10, v4, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 1613
    goto/16 :goto_8

    .line 1616
    :cond_2c
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2, v7}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$2802(Lcom/sec/internal/ims/volte2/ImsCallSession;I)I

    .line 1617
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2, v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$2902(Lcom/sec/internal/ims/volte2/ImsCallSession;I)I

    .line 1619
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$2800(Lcom/sec/internal/ims/volte2/ImsCallSession;)I

    move-result v2

    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$2900(Lcom/sec/internal/ims/volte2/ImsCallSession;)I

    move-result v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->convertCallEndReasonToFramework(II)I

    move-result v2

    .line 1620
    .local v2, "code":I
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v3, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnEnded(I)V

    .line 1622
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mEndingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$EndingCall;

    invoke-static {v3, v4}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$3000(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 1624
    goto/16 :goto_8

    .line 1683
    .end local v2    # "code":I
    :cond_2d
    return v10

    .line 1703
    :cond_2e
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$2300(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_2f

    .line 1704
    iget-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Landroid/os/Bundle;

    .line 1705
    .local v2, "bundle":Landroid/os/Bundle;
    const-string/jumbo v3, "text"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1706
    .local v3, "text":Ljava/lang/String;
    const-string v4, "len"

    invoke-virtual {v2, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v4

    .line 1707
    .local v4, "len":I
    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v5}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "text="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ", len="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1709
    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v6}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v6

    invoke-interface {v5, v6, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->sendText(ILjava/lang/String;I)I

    .line 1710
    goto/16 :goto_8

    .line 1714
    .end local v2    # "bundle":Landroid/os/Bundle;
    .end local v3    # "text":Ljava/lang/String;
    .end local v4    # "len":I
    :cond_2f
    :goto_6
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "] msg:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v1, Landroid/os/Message;->what:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " ignored !!!"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_8

    .line 1627
    :cond_30
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mInCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$InCall;

    invoke-static {v2, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$3100(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 1629
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    if-eqz v2, :cond_39

    .line 1630
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    .line 1632
    invoke-virtual {v3}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v3

    .line 1631
    invoke-interface {v2, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getRegistrationGovernor(I)Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    move-result-object v2

    .line 1633
    .local v2, "regGov":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
    if-eqz v2, :cond_32

    .line 1634
    sget-object v3, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;->EVENT_CALL_ESTABLISHED:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;

    .line 1636
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v4}, Lcom/sec/ims/volte2/data/CallProfile;->isDowngradedVideoCall()Z

    move-result v4

    if-eqz v4, :cond_31

    .line 1637
    goto :goto_7

    .line 1638
    :cond_31
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v4}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v7

    .line 1634
    :goto_7
    invoke-virtual {v2, v3, v13, v7}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->onCallStatus(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;Lcom/sec/ims/util/SipError;I)V

    .line 1640
    .end local v2    # "regGov":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
    :cond_32
    goto/16 :goto_8

    .line 1554
    :cond_33
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$2300(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z

    move-result v2

    if-eqz v2, :cond_3a

    iget v2, v1, Landroid/os/Message;->arg1:I

    if-ne v2, v3, :cond_34

    goto/16 :goto_9

    .line 1557
    :cond_34
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$2300(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z

    move-result v2

    if-eqz v2, :cond_35

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->CHT:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v3, :cond_35

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->RJIL:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v3, :cond_35

    .line 1558
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-static {v2, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$2400(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V

    .line 1559
    goto :goto_8

    .line 1563
    :cond_35
    :pswitch_2
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v3}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v3

    iput v3, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    .line 1565
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v8, v1, Landroid/os/Message;->arg1:I

    invoke-virtual {v3, v8}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSipErrorFromUserReason(I)Lcom/sec/ims/util/SipError;

    move-result-object v3

    iput-object v3, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sipError:Lcom/sec/ims/util/SipError;

    .line 1567
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isCameraUsingCall(I)Z

    move-result v2

    if-eqz v2, :cond_36

    .line 1568
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-static {v2, v4}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$2500(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;I)V

    .line 1569
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->stopCamera()V

    .line 1572
    :cond_36
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v3

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    iget-object v8, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sipError:Lcom/sec/ims/util/SipError;

    invoke-interface {v2, v3, v4, v8}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->rejectCall(IILcom/sec/ims/util/SipError;)I

    move-result v2

    if-gez v2, :cond_37

    .line 1573
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    new-instance v3, Lcom/sec/ims/util/SipError;

    invoke-direct {v3, v6, v5}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    const/4 v4, -0x1

    invoke-virtual {v2, v9, v10, v4, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 1575
    goto :goto_8

    .line 1578
    :cond_37
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$1800(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z

    move-result v2

    if-nez v2, :cond_38

    .line 1579
    iget v2, v1, Landroid/os/Message;->arg1:I

    invoke-static {v7, v2}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->convertCallEndReasonToFramework(II)I

    move-result v2

    .line 1581
    .local v2, "code":I
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v3, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnEnded(I)V

    .line 1584
    .end local v2    # "code":I
    :cond_38
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mEndingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$EndingCall;

    invoke-static {v2, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$2600(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 1585
    nop

    .line 1716
    :cond_39
    :goto_8
    const/4 v2, 0x1

    return v2

    .line 1556
    :cond_3a
    :goto_9
    return v10

    nop

    :pswitch_data_0
    .packed-switch 0x16
        :pswitch_1
        :pswitch_2
        :pswitch_0
    .end packed-switch
.end method
