.class public Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;
.super Lcom/sec/internal/ims/util/State;
.source "ImsCallSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ReadyToCall"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;)V
    .locals 0
    .param p1, "this$1"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    .line 796
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method


# virtual methods
.method public enter()V
    .locals 3

    .line 799
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/4 v1, 0x0

    iput v1, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    .line 800
    const/4 v2, -0x1

    iput v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    .line 801
    const-string v2, ""

    iput-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    .line 802
    iput-boolean v1, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->isLocationAcquiringTriggered:Z

    .line 803
    iput-boolean v1, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mRequestLocation:Z

    .line 804
    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    const/4 v2, 0x1

    invoke-static {v0, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$102(Lcom/sec/internal/ims/volte2/ImsCallSession;Z)Z

    .line 805
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iput-boolean v1, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mIsEstablished:Z

    .line 806
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$202(Lcom/sec/internal/ims/volte2/ImsCallSession;J)J

    .line 807
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Enter [ReadyToCall]"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 808
    return-void
.end method

.method public exit()V
    .locals 2

    .line 1324
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v0, p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->setPreviousState(Lcom/sec/internal/ims/util/State;)V

    .line 1325
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->isLocationAcquiringTriggered:Z

    .line 1326
    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iput-boolean v1, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPreAlerting:Z

    .line 1327
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 21
    .param p1, "msg"    # Landroid/os/Message;

    .line 812
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[ReadyToCall] processMessage "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v1, Landroid/os/Message;->what:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v5, v1, Landroid/os/Message;->what:I

    invoke-static {v4, v5}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$300(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 813
    const/4 v2, -0x1

    .line 814
    .local v2, "sessionId":I
    const/4 v3, 0x0

    .line 815
    .local v3, "bundle":Landroid/os/Bundle;
    iget v4, v1, Landroid/os/Message;->what:I

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eq v4, v6, :cond_49

    const/16 v7, 0x15

    if-eq v4, v7, :cond_47

    const/16 v7, 0x29

    const/4 v8, 0x0

    if-eq v4, v7, :cond_44

    const/16 v7, 0x34

    if-eq v4, v7, :cond_43

    const/16 v7, 0x64

    if-eq v4, v7, :cond_42

    const-string v7, "No registration."

    const/4 v10, 0x3

    const/16 v11, 0xd3

    if-eq v4, v11, :cond_40

    const/16 v12, 0x1388

    const/4 v13, -0x1

    const/4 v14, 0x4

    if-eq v4, v12, :cond_3d

    if-eq v4, v10, :cond_49

    if-eq v4, v14, :cond_49

    const/16 v12, 0xb

    const/16 v15, 0x1f4

    const/16 v10, 0xe

    const-string v9, ","

    if-eq v4, v15, :cond_3a

    const/16 v11, 0x1f5

    if-eq v4, v11, :cond_37

    const/16 v11, 0x3e9

    packed-switch v4, :pswitch_data_0

    .line 1317
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "["

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "] msg:"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, v1, Landroid/os/Message;->what:I

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " ignored !!!"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_13

    .line 1228
    :pswitch_0
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v4

    const-string v7, "[ReadyToCall] Enable Location Provider & Request Location Acquiring"

    invoke-static {v4, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1231
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v4

    .line 1232
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getGeolocationController()Lcom/sec/internal/ims/imsservice/GeolocationController;

    move-result-object v4

    .line 1233
    .local v4, "geolocationCon":Lcom/sec/internal/ims/imsservice/GeolocationController;
    if-eqz v4, :cond_48

    .line 1234
    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v8, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-virtual {v4, v8, v6}, Lcom/sec/internal/ims/imsservice/GeolocationController;->startGeolocationUpdate(IZ)Z

    move-result v8

    iput-boolean v8, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mRequestLocation:Z

    .line 1235
    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession;->mContext:Landroid/content/Context;

    iget-object v8, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    .line 1236
    const-string/jumbo v11, "t_location_acquire_fail"

    invoke-static {v7, v8, v11, v5}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getInt(Landroid/content/Context;ILjava/lang/String;I)I

    move-result v5

    .line 1237
    .local v5, "locationAcquireTime":I
    const v7, 0x30000030

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v11, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v11, v11, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v11, v11, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v11, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v11, v11, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v11}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v11

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1238
    iget-object v11, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-boolean v11, v11, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mRequestLocation:Z

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 1237
    invoke-static {v7, v8}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 1239
    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-boolean v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mRequestLocation:Z

    if-eqz v7, :cond_0

    .line 1240
    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    int-to-long v8, v5

    invoke-virtual {v7, v15, v8, v9}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessageDelayed(IJ)V

    .line 1242
    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iput-boolean v6, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->isLocationAcquiringTriggered:Z

    goto :goto_0

    .line 1244
    :cond_0
    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    if-eqz v7, :cond_1

    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    .line 1245
    invoke-virtual {v7}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/ims/settings/ImsProfile;->isSoftphoneEnabled()Z

    move-result v7

    if-eqz v7, :cond_1

    .line 1246
    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v7, v12}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(I)V

    goto :goto_0

    .line 1248
    :cond_1
    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v7, v10}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(I)V

    .line 1251
    .end local v5    # "locationAcquireTime":I
    :goto_0
    goto/16 :goto_13

    .line 1075
    .end local v4    # "geolocationCon":Lcom/sec/internal/ims/imsservice/GeolocationController;
    :pswitch_1
    iget-object v4, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    move-object v3, v4

    check-cast v3, Landroid/os/Bundle;

    .line 1076
    const-string v4, "msisdn"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1077
    .local v4, "msisdn":Ljava/lang/String;
    const-string/jumbo v9, "targetDialog"

    invoke-virtual {v3, v9}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v9

    check-cast v9, Lcom/sec/ims/Dialog;

    .line 1079
    .local v9, "targetDialog":Lcom/sec/ims/Dialog;
    iget-object v10, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v10, v10, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v9}, Lcom/sec/ims/Dialog;->getCallType()I

    move-result v12

    invoke-virtual {v10, v4, v8, v12}, Lcom/sec/internal/ims/volte2/ImsCallSession;->buildUri(Ljava/lang/String;Ljava/lang/String;I)Lcom/sec/ims/util/ImsUri;

    move-result-object v10

    .line 1080
    invoke-virtual {v10}, Lcom/sec/ims/util/ImsUri;->encode()Ljava/lang/String;

    move-result-object v10

    .line 1082
    .local v10, "targetUri":Ljava/lang/String;
    iget-object v12, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    if-eqz v12, :cond_11

    iget-object v12, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v15, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v15, v15, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v15, v15, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-interface {v12, v15}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->isProhibited(I)Z

    move-result v12

    if-eqz v12, :cond_2

    goto/16 :goto_7

    .line 1090
    :cond_2
    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v7}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v7

    if-eqz v7, :cond_6

    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v12, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    if-ne v7, v12, :cond_6

    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    .line 1092
    invoke-virtual {v7}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/ims/settings/ImsProfile;->isSoftphoneEnabled()Z

    move-result v7

    if-eqz v7, :cond_6

    .line 1093
    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v7}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/ims/settings/ImsProfile;->getPullingServerUri()Ljava/lang/String;

    move-result-object v7

    .line 1095
    .end local v10    # "targetUri":Ljava/lang/String;
    .local v7, "targetUri":Ljava/lang/String;
    invoke-virtual {v9}, Lcom/sec/ims/Dialog;->getLocalUri()Ljava/lang/String;

    move-result-object v10

    const-string v12, "gr="

    invoke-virtual {v10, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_4

    .line 1096
    invoke-virtual {v9}, Lcom/sec/ims/Dialog;->getLocalDispName()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_3

    goto :goto_1

    .line 1099
    :cond_3
    const-string v10, "[CALLTYPE]"

    const-string v12, "VoLTE"

    invoke-virtual {v7, v10, v12}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    goto :goto_2

    .line 1097
    :cond_4
    :goto_1
    const-string v10, "[CALLTYPE]"

    const-string v12, "SP"

    invoke-virtual {v7, v10, v12}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    .line 1102
    :goto_2
    invoke-virtual {v9}, Lcom/sec/ims/Dialog;->isHeld()Z

    move-result v10

    if-eqz v10, :cond_5

    .line 1103
    const-string v10, "[CALLSTATE]"

    const-string v12, "hold"

    invoke-virtual {v7, v10, v12}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    goto :goto_3

    .line 1105
    :cond_5
    const-string v10, "[CALLSTATE]"

    const-string v12, "active"

    invoke-virtual {v7, v10, v12}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    goto :goto_3

    .line 1107
    .end local v7    # "targetUri":Ljava/lang/String;
    .restart local v10    # "targetUri":Ljava/lang/String;
    :cond_6
    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v12, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v7, v12, :cond_7

    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v7}, Lcom/sec/ims/ImsRegistration;->getPreferredImpu()Lcom/sec/ims/util/NameAddr;

    move-result-object v7

    if-eqz v7, :cond_7

    .line 1108
    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v7}, Lcom/sec/ims/ImsRegistration;->getPreferredImpu()Lcom/sec/ims/util/NameAddr;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/ims/util/NameAddr;->toString()Ljava/lang/String;

    move-result-object v7

    .end local v10    # "targetUri":Ljava/lang/String;
    .restart local v7    # "targetUri":Ljava/lang/String;
    goto :goto_3

    .line 1111
    .end local v7    # "targetUri":Ljava/lang/String;
    .restart local v10    # "targetUri":Ljava/lang/String;
    :cond_7
    move-object v7, v10

    .end local v10    # "targetUri":Ljava/lang/String;
    .restart local v7    # "targetUri":Ljava/lang/String;
    :goto_3
    iget-object v10, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v10, v10, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v10}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v10

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "[ReadyToCall] pullingCall targetUri "

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1112
    invoke-static {v7}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 1111
    invoke-static {v10, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1114
    iget-object v10, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v10, v10, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v10}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getOriginatingUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v10

    .line 1115
    .local v10, "origUri":Lcom/sec/ims/util/ImsUri;
    iget-object v12, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMdecType:I

    if-lez v12, :cond_8

    .line 1116
    invoke-virtual {v9}, Lcom/sec/ims/Dialog;->getSessionDescription()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v9, v12}, Lcom/sec/ims/Dialog;->setMdmnExtNumber(Ljava/lang/String;)V

    .line 1119
    :cond_8
    iget-object v12, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMdecType:I

    if-eq v12, v6, :cond_9

    .line 1120
    iget-object v12, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v12}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v12

    const-string v15, "bindToNetwork for Pulling"

    invoke-static {v12, v15}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1121
    iget-object v12, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMediaController:Lcom/sec/internal/ims/volte2/util/IImsMediaController;

    iget-object v15, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v15, v15, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v15, v15, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v15}, Lcom/sec/ims/ImsRegistration;->getNetwork()Landroid/net/Network;

    move-result-object v15

    invoke-interface {v12, v15}, Lcom/sec/internal/ims/volte2/util/IImsMediaController;->bindToNetwork(Landroid/net/Network;)V

    .line 1123
    :cond_9
    iget-object v12, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v15, v12, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v12, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    .line 1124
    invoke-virtual {v12}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v16

    .line 1125
    if-nez v10, :cond_a

    goto :goto_4

    :cond_a
    invoke-virtual {v10}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v8

    :goto_4
    move-object/from16 v19, v8

    .line 1124
    move-object/from16 v17, v7

    move-object/from16 v18, v4

    move-object/from16 v20, v9

    invoke-interface/range {v15 .. v20}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->pullingCall(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sec/ims/Dialog;)I

    move-result v2

    .line 1128
    iget-object v8, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v8}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v8

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "[ReadyToCall] pullingCall() returned session id "

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v8, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1131
    if-gez v2, :cond_b

    .line 1132
    iget-object v8, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    new-instance v12, Lcom/sec/ims/util/SipError;

    const-string/jumbo v15, "stack return -1"

    invoke-direct {v12, v11, v15}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    invoke-virtual {v8, v14, v5, v13, v12}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 1135
    goto/16 :goto_13

    .line 1138
    :cond_b
    iget-object v8, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v8, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->setSessionId(I)V

    .line 1140
    iget-object v8, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v9}, Lcom/sec/ims/Dialog;->getCallType()I

    move-result v11

    invoke-virtual {v8, v11, v5}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->determineCamera(IZ)I

    move-result v5

    .line 1141
    .local v5, "cameraId":I
    if-ltz v5, :cond_c

    .line 1142
    iget-object v8, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v8}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v8

    const-string v11, "[ReadyToCall] pullingCall is VT call"

    invoke-static {v8, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1143
    iget-object v8, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v8, v5}, Lcom/sec/internal/ims/volte2/ImsCallSession;->startCamera(I)V

    .line 1146
    :cond_c
    const/4 v8, 0x2

    .line 1147
    .local v8, "callDirection":I
    invoke-virtual {v9}, Lcom/sec/ims/Dialog;->getRemoteNumber()Ljava/lang/String;

    move-result-object v11

    .line 1149
    .local v11, "remoteNumber":Ljava/lang/String;
    invoke-virtual {v9}, Lcom/sec/ims/Dialog;->getDirection()I

    move-result v12

    if-ne v12, v6, :cond_f

    .line 1150
    const/4 v8, 0x3

    .line 1151
    iget-object v12, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v13, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v12, v13, :cond_e

    .line 1152
    new-instance v12, Lcom/sec/ims/util/NameAddr;

    invoke-virtual {v9}, Lcom/sec/ims/Dialog;->getRemoteUri()Ljava/lang/String;

    move-result-object v13

    const-string v14, ""

    invoke-direct {v12, v14, v13}, Lcom/sec/ims/util/NameAddr;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 1153
    .local v12, "addr":Lcom/sec/ims/util/NameAddr;
    iget-object v13, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v13, v13, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v13, v13, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-static {v12, v13}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->getRemoteCallerId(Lcom/sec/ims/util/NameAddr;Lcom/sec/internal/ims/util/Mno;)Ljava/lang/String;

    move-result-object v11

    .line 1154
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v13

    invoke-virtual {v13}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getPdnController()Lcom/sec/internal/ims/imsservice/PdnController;

    move-result-object v13

    iget-object v14, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v14, v14, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v14, v14, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    .line 1155
    invoke-virtual {v13, v14}, Lcom/sec/internal/ims/imsservice/PdnController;->isVoiceRoaming(I)Z

    move-result v13

    if-nez v13, :cond_d

    .line 1156
    invoke-static {v11}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->removeUriPlusPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 1158
    .end local v12    # "addr":Lcom/sec/ims/util/NameAddr;
    :cond_d
    goto :goto_5

    .line 1159
    :cond_e
    new-instance v12, Lcom/sec/ims/util/NameAddr;

    invoke-virtual {v9}, Lcom/sec/ims/Dialog;->getRemoteDispName()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v9}, Lcom/sec/ims/Dialog;->getRemoteUri()Ljava/lang/String;

    move-result-object v14

    invoke-direct {v12, v13, v14}, Lcom/sec/ims/util/NameAddr;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 1160
    .restart local v12    # "addr":Lcom/sec/ims/util/NameAddr;
    iget-object v13, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v13, v13, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v13, v13, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-static {v12, v13}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->getRemoteCallerId(Lcom/sec/ims/util/NameAddr;Lcom/sec/internal/ims/util/Mno;)Ljava/lang/String;

    move-result-object v11

    .line 1164
    .end local v12    # "addr":Lcom/sec/ims/util/NameAddr;
    :cond_f
    :goto_5
    iget-object v12, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v12}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v12

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v14, "remoteNumber : "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v11}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1166
    iget-object v12, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v9}, Lcom/sec/ims/Dialog;->isVideoPortZero()Z

    move-result v13

    invoke-virtual {v12, v13}, Lcom/sec/ims/volte2/data/CallProfile;->setDowngradedVideoCall(Z)V

    .line 1167
    iget-object v12, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v12, v8}, Lcom/sec/ims/volte2/data/CallProfile;->setDirection(I)V

    .line 1168
    iget-object v12, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v9}, Lcom/sec/ims/Dialog;->getDialogId()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Lcom/sec/ims/volte2/data/CallProfile;->setDialogId(Ljava/lang/String;)V

    .line 1169
    iget-object v12, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMdecType:I

    if-lez v12, :cond_10

    .line 1171
    iget-object v12, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v12}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v12

    const-string v13, "Update DialingNumber from sessionDescription for CMC call pull"

    invoke-static {v12, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1172
    iget-object v12, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v9}, Lcom/sec/ims/Dialog;->getSessionDescription()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Lcom/sec/ims/volte2/data/CallProfile;->setDialingNumber(Ljava/lang/String;)V

    goto :goto_6

    .line 1174
    :cond_10
    iget-object v12, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v12, v11}, Lcom/sec/ims/volte2/data/CallProfile;->setDialingNumber(Ljava/lang/String;)V

    .line 1176
    :goto_6
    iget-object v12, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v12}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v12

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "DialingNumber : "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v14, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v14, v14, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v14, v14, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v14}, Lcom/sec/ims/volte2/data/CallProfile;->getDialingNumber()Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1177
    goto/16 :goto_13

    .line 1083
    .end local v5    # "cameraId":I
    .end local v7    # "targetUri":Ljava/lang/String;
    .end local v8    # "callDirection":I
    .end local v11    # "remoteNumber":Ljava/lang/String;
    .local v10, "targetUri":Ljava/lang/String;
    :cond_11
    :goto_7
    iget-object v8, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v8}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v8

    const-string/jumbo v12, "pulling: registration is not available."

    invoke-static {v8, v12}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1084
    iget-object v8, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    new-instance v12, Lcom/sec/ims/util/SipError;

    invoke-direct {v12, v11, v7}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    invoke-virtual {v8, v14, v5, v13, v12}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 1087
    goto/16 :goto_13

    .line 817
    .end local v4    # "msisdn":Ljava/lang/String;
    .end local v9    # "targetDialog":Lcom/sec/ims/Dialog;
    .end local v10    # "targetUri":Ljava/lang/String;
    :pswitch_2
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    if-eqz v4, :cond_31

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v8, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-interface {v4, v8}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->isProhibited(I)Z

    move-result v4

    if-eqz v4, :cond_12

    goto/16 :goto_d

    .line 852
    :cond_12
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v7, 0xd3

    invoke-static {v4, v7}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$600(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;I)Z

    move-result v4

    if-eqz v4, :cond_13

    .line 853
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-static {v4, v7}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$700(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;I)V

    .line 856
    :cond_13
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v7, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v7}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v7

    iput v7, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    .line 858
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getMdecType()I

    move-result v4

    const/4 v7, 0x2

    if-ne v4, v7, :cond_14

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    if-ne v4, v7, :cond_14

    .line 860
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v4

    const-string/jumbo v7, "start: SD is not supported VT."

    invoke-static {v4, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 861
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v4, v5}, Lcom/sec/ims/volte2/data/CallProfile;->setDirection(I)V

    .line 862
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    new-instance v7, Lcom/sec/ims/util/SipError;

    const/16 v8, 0x19f

    const-string v9, "SD_NOT_SUPPORTED_VT"

    invoke-direct {v7, v8, v9}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    invoke-virtual {v4, v14, v5, v13, v7}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 865
    goto/16 :goto_13

    .line 868
    :cond_14
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    iget-object v8, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    invoke-interface {v4, v7, v8}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->isCallBarredBySSAC(II)Z

    move-result v4

    if-ne v4, v6, :cond_16

    .line 869
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v4

    const-string/jumbo v7, "start: call barred by ssac."

    invoke-static {v4, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 870
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->KDDI:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v7, :cond_15

    .line 871
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    new-instance v7, Lcom/sec/ims/util/SipError;

    const/16 v8, 0xa8b

    const-string v9, "Call Barred due to SSAC"

    invoke-direct {v7, v8, v9}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    invoke-virtual {v4, v14, v5, v13, v7}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    goto/16 :goto_13

    .line 875
    :cond_15
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    new-instance v7, Lcom/sec/ims/util/SipError;

    const/16 v8, 0x45c

    const-string v9, "Call Barred due to SSAC"

    invoke-direct {v7, v8, v9}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    invoke-virtual {v4, v14, v5, v13, v7}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 879
    goto/16 :goto_13

    .line 882
    :cond_16
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v7, :cond_17

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    const/16 v7, 0xc

    if-ne v4, v7, :cond_17

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    .line 883
    invoke-virtual {v4}, Lcom/sec/ims/ImsRegistration;->getCurrentRat()I

    move-result v4

    const/16 v7, 0xd

    if-ne v4, v7, :cond_17

    .line 884
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getPdnController()Lcom/sec/internal/ims/imsservice/PdnController;

    move-result-object v4

    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    .line 885
    invoke-virtual {v4, v7}, Lcom/sec/internal/ims/imsservice/PdnController;->getVopsIndication(I)Lcom/sec/internal/ims/util/VoPsIndication;

    move-result-object v4

    sget-object v7, Lcom/sec/internal/ims/util/VoPsIndication;->NOT_SUPPORTED:Lcom/sec/internal/ims/util/VoPsIndication;

    if-ne v4, v7, :cond_17

    .line 886
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    new-instance v7, Lcom/sec/ims/util/SipError;

    const/16 v8, 0x193

    const-string v9, "VoPS is not supported"

    invoke-direct {v7, v8, v9}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    invoke-virtual {v4, v14, v5, v13, v7}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 889
    goto/16 :goto_13

    .line 892
    :cond_17
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v7}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v7

    invoke-interface {v4, v7}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->isSuspended(I)Z

    move-result v4

    if-eqz v4, :cond_18

    .line 893
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v4

    const-string v7, "cannot make new call session. currently in suspend"

    invoke-static {v4, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 894
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    new-instance v7, Lcom/sec/ims/util/SipError;

    const/16 v8, 0x9cf

    const-string v9, "Suspended."

    invoke-direct {v7, v8, v9}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    invoke-virtual {v4, v14, v5, v13, v7}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 896
    goto/16 :goto_13

    .line 899
    :cond_18
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isTtyCall(I)Z

    move-result v4

    if-eqz v4, :cond_1a

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    if-eqz v4, :cond_1a

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    .line 900
    invoke-virtual {v4}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/ims/settings/ImsProfile;->getTtyType()I

    move-result v4

    if-eq v4, v6, :cond_19

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    .line 901
    invoke-virtual {v4}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/ims/settings/ImsProfile;->getTtyType()I

    move-result v4

    const/4 v7, 0x3

    if-ne v4, v7, :cond_1a

    .line 902
    :cond_19
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v4

    const-string v7, "CS TTY Enable so do not allow outgoing IMS TTY call"

    invoke-static {v4, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 903
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iput v6, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    .line 906
    :cond_1a
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isVideoCall(I)Z

    move-result v4

    if-eqz v4, :cond_1b

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    .line 907
    const-string v8, "mmtel-video"

    invoke-interface {v4, v7, v8}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->isCallServiceAvailable(ILjava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_1b

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    const/16 v7, 0x8

    if-eq v4, v7, :cond_1b

    .line 909
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v4

    const-string v7, "Call Type change Video to Voice for no video feature tag"

    invoke-static {v4, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 910
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iput v6, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    .line 913
    :cond_1b
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    invoke-interface {v4}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getAutomaticMode()Z

    move-result v4

    if-ne v4, v6, :cond_22

    .line 914
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    if-ne v4, v6, :cond_1c

    .line 915
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iput v10, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    goto :goto_8

    .line 916
    :cond_1c
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    const/4 v7, 0x2

    if-ne v4, v7, :cond_1d

    .line 919
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v7, :cond_21

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v7, :cond_21

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v7, :cond_21

    .line 920
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v7, 0xf

    iput v7, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    goto :goto_8

    .line 922
    :cond_1d
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    const/4 v7, 0x7

    if-ne v4, v7, :cond_1e

    .line 923
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v7, 0x12

    iput v7, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    goto :goto_8

    .line 924
    :cond_1e
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    const/16 v7, 0x8

    if-ne v4, v7, :cond_1f

    .line 925
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v7, 0x13

    iput v7, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    goto :goto_8

    .line 926
    :cond_1f
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    const/4 v7, 0x5

    if-ne v4, v7, :cond_20

    .line 927
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v7, 0x10

    iput v7, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    goto :goto_8

    .line 928
    :cond_20
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    const/4 v7, 0x6

    if-ne v4, v7, :cond_21

    .line 929
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v7, 0x11

    iput v7, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    .line 931
    :cond_21
    :goto_8
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    invoke-virtual {v4, v7}, Lcom/sec/ims/volte2/data/CallProfile;->setCallType(I)V

    .line 932
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isRttCall(I)Z

    move-result v4

    if-eqz v4, :cond_22

    .line 933
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getPdnController()Lcom/sec/internal/ims/imsservice/PdnController;

    move-result-object v4

    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-virtual {v4, v7}, Lcom/sec/internal/ims/imsservice/PdnController;->isEpdgConnected(I)Z

    move-result v4

    if-nez v4, :cond_22

    .line 934
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v8, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-interface {v7, v8}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getRttDbrTimer(I)J

    move-result-wide v7

    invoke-virtual {v4, v7, v8}, Lcom/sec/internal/ims/volte2/ImsCallSession;->startRttDedicatedBearerTimer(J)V

    .line 938
    :cond_22
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v4}, Lcom/sec/ims/volte2/data/CallProfile;->getDialingNumber()Ljava/lang/String;

    move-result-object v4

    .line 941
    .local v4, "dialingNumber":Ljava/lang/String;
    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v7}, Lcom/sec/ims/volte2/data/CallProfile;->getUrn()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_23

    .line 942
    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v7}, Lcom/sec/ims/volte2/data/CallProfile;->getUrn()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v7

    .local v7, "destUri":Lcom/sec/ims/util/ImsUri;
    goto :goto_9

    .line 944
    .end local v7    # "destUri":Lcom/sec/ims/util/ImsUri;
    :cond_23
    const/4 v7, 0x0

    .line 945
    .local v7, "deviceId":Ljava/lang/String;
    iget-object v8, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v8}, Lcom/sec/ims/volte2/data/CallProfile;->isSamsungMdmnCall()Z

    move-result v8

    if-eqz v8, :cond_24

    .line 946
    iget-object v8, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    move-object v7, v8

    check-cast v7, Ljava/lang/String;

    .line 947
    iget-object v8, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v8}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v10, "put deviceID as "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 949
    :cond_24
    iget-object v8, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v9, Lcom/sec/internal/ims/util/Mno;->LGU:Lcom/sec/internal/ims/util/Mno;

    if-ne v8, v9, :cond_25

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v8

    if-le v8, v6, :cond_25

    .line 950
    const-string v8, "#"

    invoke-virtual {v4, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_25

    .line 951
    iget-object v8, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 952
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v9

    sub-int/2addr v9, v6

    invoke-virtual {v4, v5, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    iget-object v10, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v10, v10, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    .line 951
    invoke-virtual {v8, v9, v7, v10}, Lcom/sec/internal/ims/volte2/ImsCallSession;->buildUri(Ljava/lang/String;Ljava/lang/String;I)Lcom/sec/ims/util/ImsUri;

    move-result-object v8

    move-object v7, v8

    .local v8, "destUri":Lcom/sec/ims/util/ImsUri;
    goto :goto_9

    .line 955
    .end local v8    # "destUri":Lcom/sec/ims/util/ImsUri;
    :cond_25
    iget-object v8, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v9, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v9, v9, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    invoke-virtual {v8, v4, v7, v9}, Lcom/sec/internal/ims/volte2/ImsCallSession;->buildUri(Ljava/lang/String;Ljava/lang/String;I)Lcom/sec/ims/util/ImsUri;

    move-result-object v7

    .line 959
    .local v7, "destUri":Lcom/sec/ims/util/ImsUri;
    :goto_9
    if-nez v7, :cond_26

    .line 960
    iget-object v8, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v8}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "dest Uri couldn\'t be null!!!!"

    invoke-static {v8, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 961
    iget-object v8, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    new-instance v9, Lcom/sec/ims/util/SipError;

    const-string v10, "invalid remote uri"

    invoke-direct {v9, v11, v10}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    invoke-virtual {v8, v14, v5, v13, v9}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 964
    goto/16 :goto_13

    .line 967
    :cond_26
    new-instance v8, Lcom/sec/internal/ims/volte2/data/CallSetupData;

    iget-object v9, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v9, v9, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    iget-object v10, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v10, v10, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v10, v10, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 968
    invoke-virtual {v10}, Lcom/sec/ims/volte2/data/CallProfile;->getCLI()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v8, v7, v4, v9, v10}, Lcom/sec/internal/ims/volte2/data/CallSetupData;-><init>(Lcom/sec/ims/util/ImsUri;Ljava/lang/String;ILjava/lang/String;)V

    .line 970
    .local v8, "data":Lcom/sec/internal/ims/volte2/data/CallSetupData;
    iget-object v9, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v9}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "CLI : "

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v12, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v12}, Lcom/sec/ims/volte2/data/CallProfile;->getCLI()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, " LetteringText : "

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v12, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 971
    invoke-virtual {v12}, Lcom/sec/ims/volte2/data/CallProfile;->getLetteringText()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 970
    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 973
    iget-object v9, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v9, v9, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMdecType:I

    if-ne v9, v6, :cond_27

    iget-object v9, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 974
    invoke-virtual {v9}, Lcom/sec/ims/volte2/data/CallProfile;->getCLI()Ljava/lang/String;

    move-result-object v9

    const-string v10, "#31#"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_27

    iget-object v9, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v9}, Lcom/sec/ims/volte2/data/CallProfile;->getLetteringText()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_27

    .line 975
    iget-object v9, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v9}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v9

    const-string v10, "change cli to unknown"

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 976
    const-string/jumbo v9, "unknown"

    invoke-virtual {v8, v9}, Lcom/sec/internal/ims/volte2/data/CallSetupData;->setCli(Ljava/lang/String;)V

    .line 980
    :cond_27
    iget-object v9, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v10, Lcom/sec/internal/ims/util/Mno;->LGU:Lcom/sec/internal/ims/util/Mno;

    if-ne v9, v10, :cond_28

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v9

    if-le v9, v6, :cond_28

    .line 981
    const-string v9, "#"

    invoke-virtual {v4, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_28

    .line 982
    iget-object v9, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v10, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v10, v10, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v10, v10, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    invoke-static {v9, v10}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$800(Lcom/sec/internal/ims/volte2/ImsCallSession;Lcom/sec/ims/ImsRegistration;)Lcom/sec/ims/util/ImsUri;

    move-result-object v9

    invoke-virtual {v8, v9}, Lcom/sec/internal/ims/volte2/data/CallSetupData;->setOriginatingUri(Lcom/sec/ims/util/ImsUri;)V

    goto :goto_a

    .line 985
    :cond_28
    iget-object v9, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v9}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getOriginatingUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v9

    invoke-virtual {v8, v9}, Lcom/sec/internal/ims/volte2/data/CallSetupData;->setOriginatingUri(Lcom/sec/ims/util/ImsUri;)V

    .line 988
    :goto_a
    iget-object v9, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v9}, Lcom/sec/ims/volte2/data/CallProfile;->getLetteringText()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Lcom/sec/internal/ims/volte2/data/CallSetupData;->setLetteringText(Ljava/lang/String;)V

    .line 989
    iget-object v9, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v9}, Lcom/sec/ims/volte2/data/CallProfile;->getAlertInfo()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Lcom/sec/internal/ims/volte2/data/CallSetupData;->setAlertInfo(Ljava/lang/String;)V

    .line 990
    iget-object v9, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v10, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v10, v10, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v10, v10, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-interface {v9, v10}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getLteEpsOnlyAttached(I)Z

    move-result v9

    invoke-virtual {v8, v9}, Lcom/sec/internal/ims/volte2/data/CallSetupData;->setLteEpsOnlyAttached(Z)V

    .line 991
    iget-object v9, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v9}, Lcom/sec/ims/volte2/data/CallProfile;->getP2p()Ljava/util/List;

    move-result-object v9

    invoke-virtual {v8, v9}, Lcom/sec/internal/ims/volte2/data/CallSetupData;->setP2p(Ljava/util/List;)V

    .line 992
    iget-object v9, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v9}, Lcom/sec/ims/volte2/data/CallProfile;->getMdecBoundSessionId()I

    move-result v9

    invoke-virtual {v8, v9}, Lcom/sec/internal/ims/volte2/data/CallSetupData;->setMdecBoundSessionId(I)V

    .line 993
    iget-object v9, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v9}, Lcom/sec/ims/volte2/data/CallProfile;->getComposerData()Landroid/os/Bundle;

    move-result-object v9

    invoke-virtual {v8, v9}, Lcom/sec/internal/ims/volte2/data/CallSetupData;->setComposerData(Landroid/os/Bundle;)V

    .line 996
    iget-object v9, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    if-eqz v9, :cond_29

    iget-object v9, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    .line 997
    invoke-virtual {v9}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v9

    invoke-virtual {v9}, Lcom/sec/ims/settings/ImsProfile;->isSoftphoneEnabled()Z

    move-result v9

    if-eqz v9, :cond_29

    iget-object v9, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v9, v9, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    const/16 v10, 0xd

    if-ne v9, v10, :cond_29

    .line 1000
    iget-object v9, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v10, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v10, v10, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v10, v10, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    .line 1001
    invoke-virtual {v10}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v10

    iget-object v12, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    .line 1000
    invoke-interface {v9, v10, v12}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getPrivateUserIdentity(Lcom/sec/ims/settings/ImsProfile;I)Ljava/lang/String;

    move-result-object v9

    .line 1002
    .local v9, "impi":Ljava/lang/String;
    iget-object v10, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v10, v10, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v10, v9}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getPEmergencyInfoOfAtt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Lcom/sec/internal/ims/volte2/data/CallSetupData;->setPEmergencyInfoOfAtt(Ljava/lang/String;)V

    .line 1006
    .end local v9    # "impi":Ljava/lang/String;
    :cond_29
    iget-object v9, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v10, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v10, v10, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v10, v10, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-interface {v9, v10}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->isCallBarringByNetwork(I)Z

    move-result v9

    .line 1008
    .local v9, "callBarringByNetwork":Z
    if-nez v9, :cond_2b

    .line 1009
    iget-object v10, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v10, v10, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v10}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v10

    const-string v12, "checkRejectOutgoingCall: Call barring"

    invoke-static {v10, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1010
    const/4 v10, 0x0

    .line 1011
    .local v10, "setValue":I
    iget-object v12, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    const/4 v15, 0x2

    if-ne v12, v15, :cond_2a

    .line 1013
    iget-object v12, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession;->mContext:Landroid/content/Context;

    iget-object v15, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v15, v15, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v15, v15, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    const-string/jumbo v11, "ss_video_cb_pref"

    invoke-static {v12, v15, v11, v5}, Lcom/sec/ims/settings/UserConfiguration;->getUserConfig(Landroid/content/Context;ILjava/lang/String;I)I

    move-result v10

    goto :goto_b

    .line 1017
    :cond_2a
    iget-object v11, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v11, v11, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v11, v11, Lcom/sec/internal/ims/volte2/ImsCallSession;->mContext:Landroid/content/Context;

    iget-object v12, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    const-string/jumbo v15, "ss_volte_cb_pref"

    invoke-static {v11, v12, v15, v5}, Lcom/sec/ims/settings/UserConfiguration;->getUserConfig(Landroid/content/Context;ILjava/lang/String;I)I

    move-result v10

    .line 1021
    :goto_b
    and-int/lit8 v11, v10, 0x1

    if-ne v11, v6, :cond_2b

    .line 1023
    iget-object v11, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v11, v11, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v11}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v11

    const-string v12, "checkRejectOutgoingCall: Outgoing call is barried"

    invoke-static {v11, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1025
    iget-object v11, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v11, v11, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    new-instance v12, Lcom/sec/ims/util/SipError;

    const/16 v15, 0x195

    const-string v6, "Call is Barred by terminal"

    invoke-direct {v12, v15, v6}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    invoke-virtual {v11, v14, v5, v13, v12}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 1029
    goto/16 :goto_13

    .line 1033
    .end local v10    # "setValue":I
    :cond_2b
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    if-eqz v6, :cond_2e

    .line 1034
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMdecType:I

    const/4 v10, 0x1

    if-eq v6, v10, :cond_2c

    .line 1035
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v6}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v6

    const-string v10, "bindToNetwork for MO"

    invoke-static {v6, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1036
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMediaController:Lcom/sec/internal/ims/volte2/util/IImsMediaController;

    iget-object v10, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v10, v10, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v10, v10, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v10}, Lcom/sec/ims/ImsRegistration;->getNetwork()Landroid/net/Network;

    move-result-object v10

    invoke-interface {v6, v10}, Lcom/sec/internal/ims/volte2/util/IImsMediaController;->bindToNetwork(Landroid/net/Network;)V

    .line 1038
    :cond_2c
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMdecType:I

    const/4 v10, 0x1

    if-ne v6, v10, :cond_2d

    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    sget-object v11, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->InCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    .line 1039
    invoke-interface {v6, v10, v11}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getSessionByMdecTypeAndState(ILcom/sec/internal/ims/volte2/ImsCallSession$STATE;)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v6

    if-eqz v6, :cond_2d

    .line 1040
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    .line 1041
    .local v6, "additionalSipHeaders":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v10, "Pull-State"

    const-string v11, "disabled"

    invoke-virtual {v6, v10, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1042
    iget-object v10, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v10, v10, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v10, v10, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v11, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v11, v11, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v11, v11, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v11}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v11

    iget-object v12, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-interface {v10, v11, v8, v6, v12}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->makeCall(ILcom/sec/internal/ims/volte2/data/CallSetupData;Ljava/util/HashMap;I)I

    move-result v2

    .line 1044
    .end local v6    # "additionalSipHeaders":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    goto :goto_c

    .line 1045
    :cond_2d
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v10, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v10, v10, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v10, v10, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v10}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v10

    iget-object v11, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v11, v11, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v11, v11, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 1046
    invoke-virtual {v11}, Lcom/sec/ims/volte2/data/CallProfile;->getAdditionalSipHeaders()Ljava/util/HashMap;

    move-result-object v11

    iget-object v12, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    .line 1045
    invoke-interface {v6, v10, v8, v11, v12}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->makeCall(ILcom/sec/internal/ims/volte2/data/CallSetupData;Ljava/util/HashMap;I)I

    move-result v2

    .line 1049
    :cond_2e
    :goto_c
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v6}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v6

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "[ReadyToCall] makeCall() returned session id "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, ", p2p = "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v11, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v11, v11, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v11, v11, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 1050
    invoke-virtual {v11}, Lcom/sec/ims/volte2/data/CallProfile;->getP2p()Ljava/util/List;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 1049
    invoke-static {v6, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1051
    if-gez v2, :cond_2f

    .line 1052
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    new-instance v10, Lcom/sec/ims/util/SipError;

    const-string/jumbo v11, "stack return -1"

    const/16 v12, 0x3e9

    invoke-direct {v10, v12, v11}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    invoke-virtual {v6, v14, v5, v13, v10}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 1055
    goto/16 :goto_13

    .line 1058
    :cond_2f
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v6}, Lcom/sec/ims/volte2/data/CallProfile;->getMdecBoundSessionId()I

    move-result v6

    .line 1059
    .local v6, "boundSessionId":I
    if-lez v6, :cond_30

    .line 1060
    iget-object v10, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v10, v10, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v10, v10, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    invoke-interface {v10, v6}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getSession(I)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v10

    .line 1061
    .local v10, "boundSession":Lcom/sec/internal/ims/volte2/ImsCallSession;
    if-eqz v10, :cond_30

    .line 1062
    invoke-virtual {v10}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallProfile()Lcom/sec/ims/volte2/data/CallProfile;

    move-result-object v11

    invoke-virtual {v11, v2}, Lcom/sec/ims/volte2/data/CallProfile;->setMdecBoundSessionId(I)V

    .line 1063
    iget-object v11, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v11, v11, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v11}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "[ReadyToCall] updated boundSessionId : "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1064
    invoke-virtual {v10}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallProfile()Lcom/sec/ims/volte2/data/CallProfile;

    move-result-object v13

    invoke-virtual {v13}, Lcom/sec/ims/volte2/data/CallProfile;->getMdecBoundSessionId()I

    move-result v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 1063
    invoke-static {v11, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1068
    .end local v10    # "boundSession":Lcom/sec/internal/ims/volte2/ImsCallSession;
    :cond_30
    iget-object v10, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v10, v10, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v10, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->setSessionId(I)V

    .line 1069
    iget-object v10, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v10, v10, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v10, v10, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v10, v5}, Lcom/sec/ims/volte2/data/CallProfile;->setDirection(I)V

    .line 1071
    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v10, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mOutgoingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;

    invoke-static {v5, v10}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$900(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 1072
    goto/16 :goto_13

    .line 818
    .end local v4    # "dialingNumber":Ljava/lang/String;
    .end local v6    # "boundSessionId":I
    .end local v7    # "destUri":Lcom/sec/ims/util/ImsUri;
    .end local v8    # "data":Lcom/sec/internal/ims/volte2/data/CallSetupData;
    .end local v9    # "callBarringByNetwork":Z
    :cond_31
    :goto_d
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$400(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z

    move-result v4

    if-eqz v4, :cond_34

    .line 819
    const/16 v4, 0x2710

    .line 820
    .local v4, "timeout":I
    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v5, v6, :cond_33

    .line 822
    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-static {v5, v6}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$500(Lcom/sec/internal/ims/volte2/ImsCallSession;I)Z

    move-result v5

    if-eqz v5, :cond_32

    .line 823
    const/4 v4, 0x0

    goto :goto_e

    .line 825
    :cond_32
    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession;->mContext:Landroid/content/Context;

    const/16 v6, 0x78

    .line 826
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 825
    const-string v7, "omadm/./3GPP_IMS/VZW_TIMS_TIMER"

    invoke-static {v5, v7, v6}, Lcom/sec/internal/ims/config/DmConfigHelper;->readInt(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    mul-int/lit16 v4, v5, 0x3e8

    .line 829
    :cond_33
    :goto_e
    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v5}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "IMS is not registered. Wait to "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, "msec"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 830
    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    int-to-long v6, v4

    const/16 v8, 0xd3

    invoke-virtual {v5, v8, v6, v7}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessageDelayed(IJ)V

    .line 831
    .end local v4    # "timeout":I
    goto/16 :goto_13

    .line 832
    :cond_34
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v4}, Lcom/sec/ims/volte2/data/CallProfile;->isForceCSFB()Z

    move-result v4

    if-eqz v4, :cond_35

    .line 833
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v4

    const-string/jumbo v6, "start: Volte not registered. ForceCSFB"

    invoke-static {v4, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 834
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    new-instance v6, Lcom/sec/ims/util/SipError;

    const/16 v7, 0x177a

    const-string v8, "VOLTE_NOT_REGISTERED"

    invoke-direct {v6, v7, v8}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    invoke-virtual {v4, v14, v5, v13, v6}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    goto/16 :goto_13

    .line 837
    :cond_35
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getMdecType()I

    move-result v4

    const/4 v6, 0x2

    if-ne v4, v6, :cond_36

    .line 838
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v4

    const-string/jumbo v6, "start: SD registration is not available."

    invoke-static {v4, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 839
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    new-instance v6, Lcom/sec/ims/util/SipError;

    const/16 v7, 0x194

    const-string v8, "SD_NOT_REGISTERED"

    invoke-direct {v6, v7, v8}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    invoke-virtual {v4, v14, v5, v13, v6}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    goto/16 :goto_13

    .line 843
    :cond_36
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v4

    const-string/jumbo v6, "start: registration is not available."

    invoke-static {v4, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 844
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    new-instance v6, Lcom/sec/ims/util/SipError;

    const/16 v8, 0x3e9

    invoke-direct {v6, v8, v7}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    invoke-virtual {v4, v14, v5, v13, v6}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 849
    goto/16 :goto_13

    .line 1256
    :cond_37
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-boolean v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->isLocationAcquiringTriggered:Z

    const/4 v6, 0x1

    if-ne v4, v6, :cond_48

    .line 1257
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v4

    const-string v6, "[ReadyToCall] Location Acquiring Success -> Start Call"

    invoke-static {v4, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1259
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v4

    .line 1260
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getGeolocationController()Lcom/sec/internal/ims/imsservice/GeolocationController;

    move-result-object v4

    .line 1261
    .local v4, "geolocationCon":Lcom/sec/internal/ims/imsservice/GeolocationController;
    if-eqz v4, :cond_38

    .line 1262
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-static {v6, v15}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$1400(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;I)V

    .line 1263
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iput-boolean v5, v6, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->isLocationAcquiringTriggered:Z

    .line 1266
    :cond_38
    const v5, 0x30000031

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v7}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 1267
    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    if-eqz v5, :cond_39

    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    .line 1268
    invoke-virtual {v5}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/ims/settings/ImsProfile;->isSoftphoneEnabled()Z

    move-result v5

    if-eqz v5, :cond_39

    .line 1269
    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v5, v12}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(I)V

    goto :goto_f

    .line 1271
    :cond_39
    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v5, v10}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(I)V

    .line 1273
    .end local v4    # "geolocationCon":Lcom/sec/internal/ims/imsservice/GeolocationController;
    :goto_f
    goto/16 :goto_13

    .line 1277
    :cond_3a
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-boolean v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->isLocationAcquiringTriggered:Z

    const/4 v6, 0x1

    if-ne v4, v6, :cond_48

    .line 1278
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v4

    const-string v6, "[ReadyToCall] Location Acquiring Timeout & Get Last known Location -> Start Call"

    invoke-static {v4, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1281
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iput-boolean v5, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->isLocationAcquiringTriggered:Z

    .line 1282
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v4

    .line 1283
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getGeolocationController()Lcom/sec/internal/ims/imsservice/GeolocationController;

    move-result-object v4

    .line 1284
    .restart local v4    # "geolocationCon":Lcom/sec/internal/ims/imsservice/GeolocationController;
    if-eqz v4, :cond_3b

    .line 1285
    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/imsservice/GeolocationController;->updateGeolocationFromLastKnown(I)Z

    .line 1288
    :cond_3b
    const v5, 0x30000032

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v7}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 1289
    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    if-eqz v5, :cond_3c

    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    .line 1290
    invoke-virtual {v5}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/ims/settings/ImsProfile;->isSoftphoneEnabled()Z

    move-result v5

    if-eqz v5, :cond_3c

    .line 1291
    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v5, v12}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(I)V

    goto :goto_10

    .line 1293
    :cond_3c
    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v5, v10}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(I)V

    .line 1295
    .end local v4    # "geolocationCon":Lcom/sec/internal/ims/imsservice/GeolocationController;
    :goto_10
    goto/16 :goto_13

    .line 1210
    :cond_3d
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v4}, Lcom/sec/ims/volte2/data/CallProfile;->getDirection()I

    move-result v4

    const/4 v6, 0x1

    if-ne v4, v6, :cond_48

    .line 1211
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v7, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v7}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v7

    iput v7, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    .line 1212
    iget v4, v1, Landroid/os/Message;->arg1:I

    .line 1213
    .local v4, "qci":I
    if-ne v4, v6, :cond_3f

    .line 1214
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v7}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v7

    iget-object v8, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    sget-object v9, Lcom/sec/internal/ims/util/SipErrorBase;->PRECONDITION_FAILURE:Lcom/sec/ims/util/SipError;

    invoke-interface {v6, v7, v8, v9}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->rejectCall(IILcom/sec/ims/util/SipError;)I

    move-result v6

    const/16 v7, 0x4b1

    if-gez v6, :cond_3e

    .line 1216
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    new-instance v8, Lcom/sec/ims/util/SipError;

    const-string v9, ""

    invoke-direct {v8, v7, v9}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    invoke-virtual {v6, v14, v5, v13, v8}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 1219
    goto/16 :goto_13

    .line 1221
    :cond_3e
    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v5, v7}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnEnded(I)V

    .line 1222
    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v6, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mEndingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$EndingCall;

    invoke-static {v5, v6}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$1300(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 1223
    goto/16 :goto_13

    .line 1225
    .end local v4    # "qci":I
    :cond_3f
    goto/16 :goto_13

    .line 1308
    :cond_40
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v4

    const-string/jumbo v6, "registration is not available."

    invoke-static {v4, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1309
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v4}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v4

    if-eqz v4, :cond_41

    const/16 v4, 0x7d5

    goto :goto_11

    .line 1310
    :cond_41
    const/16 v4, 0x641

    :goto_11
    nop

    .line 1312
    .local v4, "code":I
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v6, v4, v7, v5}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnError(ILjava/lang/String;I)V

    .line 1313
    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v6, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mEndingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$EndingCall;

    invoke-static {v5, v6}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$1500(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 1314
    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/4 v6, 0x3

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(I)V

    .line 1315
    goto/16 :goto_13

    .line 1305
    .end local v4    # "code":I
    :cond_42
    return v5

    .line 1204
    :cond_43
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "[ReadyToCall] Postpone update request till established state"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1206
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-static {v4, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$1200(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V

    .line 1207
    goto :goto_13

    .line 1184
    :cond_44
    const/4 v6, 0x2

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v4}, Lcom/sec/ims/volte2/data/CallProfile;->isPullCall()Z

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_48

    .line 1185
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "Pulling Call Establish"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1187
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    if-eqz v4, :cond_46

    .line 1188
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    .line 1190
    invoke-virtual {v5}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v5

    .line 1189
    invoke-interface {v4, v5}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getRegistrationGovernor(I)Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    move-result-object v4

    .line 1191
    .local v4, "regGov":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
    if-eqz v4, :cond_46

    .line 1192
    sget-object v5, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;->EVENT_CALL_ESTABLISHED:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;

    .line 1194
    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v7}, Lcom/sec/ims/volte2/data/CallProfile;->isDowngradedVideoCall()Z

    move-result v7

    if-eqz v7, :cond_45

    .line 1195
    goto :goto_12

    .line 1196
    :cond_45
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v6}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v9

    move v6, v9

    .line 1192
    :goto_12
    invoke-virtual {v4, v5, v8, v6}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->onCallStatus(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;Lcom/sec/ims/util/SipError;I)V

    .line 1199
    .end local v4    # "regGov":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
    :cond_46
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mInCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$InCall;

    invoke-static {v4, v5}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$1100(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V

    goto :goto_13

    .line 1180
    :cond_47
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mIncomingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$IncomingCall;

    invoke-static {v4, v5}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$1000(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 1181
    nop

    .line 1319
    :cond_48
    :goto_13
    const/4 v4, 0x1

    return v4

    .line 1301
    :cond_49
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v4

    const-string v6, "[ReadyToCall] Call session got dropped early!"

    invoke-static {v4, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1302
    return v5

    nop

    :pswitch_data_0
    .packed-switch 0xb
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
