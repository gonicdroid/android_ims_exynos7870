.class Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;
.super Lcom/sec/ims/volte2/IVideoServiceEventListener$Stub;
.source "ImsVideoCallProviderImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/ims/ImsVideoCallProviderImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ImsVideoCallEventListener"
.end annotation


# instance fields
.field private mCallback:Lcom/android/ims/internal/IImsVideoCallCallback;

.field final synthetic this$0:Lcom/google/ims/ImsVideoCallProviderImpl;


# direct methods
.method public constructor <init>(Lcom/google/ims/ImsVideoCallProviderImpl;Lcom/android/ims/internal/IImsVideoCallCallback;)V
    .locals 0
    .param p2, "callback"    # Lcom/android/ims/internal/IImsVideoCallCallback;

    .line 470
    iput-object p1, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->this$0:Lcom/google/ims/ImsVideoCallProviderImpl;

    invoke-direct {p0}, Lcom/sec/ims/volte2/IVideoServiceEventListener$Stub;-><init>()V

    .line 468
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->mCallback:Lcom/android/ims/internal/IImsVideoCallCallback;

    .line 471
    iput-object p2, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->mCallback:Lcom/android/ims/internal/IImsVideoCallCallback;

    .line 472
    return-void
.end method

.method private convertCallProfileToVideoProfile(Lcom/sec/ims/volte2/data/CallProfile;)Landroid/telecom/VideoProfile;
    .locals 5
    .param p1, "profile"    # Lcom/sec/ims/volte2/data/CallProfile;

    .line 1066
    const/4 v0, 0x0

    const-string v1, "ImsVTProviderImpl"

    if-nez p1, :cond_0

    .line 1067
    const-string/jumbo v2, "profile null"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1068
    return-object v0

    .line 1071
    :cond_0
    invoke-virtual {p1}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v2

    invoke-direct {p0, v2}, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->convertStateToVideoProfile(I)I

    move-result v2

    .line 1072
    .local v2, "videoState":I
    invoke-virtual {p1}, Lcom/sec/ims/volte2/data/CallProfile;->getMediaProfile()Lcom/sec/ims/volte2/data/MediaProfile;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/volte2/data/MediaProfile;->getVideoPause()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 1073
    or-int/lit8 v2, v2, 0x4

    .line 1075
    :cond_1
    invoke-virtual {p1}, Lcom/sec/ims/volte2/data/CallProfile;->getMediaProfile()Lcom/sec/ims/volte2/data/MediaProfile;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/volte2/data/MediaProfile;->getVideoQuality()I

    move-result v3

    invoke-direct {p0, v3}, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->convertQualityToVideoProfile(I)I

    move-result v3

    .line 1077
    .local v3, "quality":I
    invoke-virtual {p1}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v4

    if-nez v4, :cond_2

    .line 1078
    const-string v4, "calltype unknown"

    invoke-static {v1, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1079
    return-object v0

    .line 1081
    :cond_2
    const-string v0, "create new VideoProfile"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1082
    new-instance v0, Landroid/telecom/VideoProfile;

    invoke-direct {v0, v2, v3}, Landroid/telecom/VideoProfile;-><init>(II)V

    return-object v0
.end method

.method private convertQualityToVideoProfile(I)I
    .locals 2
    .param p1, "quality"    # I

    .line 1015
    const/4 v0, 0x4

    .line 1016
    .local v0, "ret":I
    const/16 v1, 0xc

    if-eq p1, v1, :cond_2

    const/16 v1, 0xd

    if-eq p1, v1, :cond_1

    const/16 v1, 0xf

    if-eq p1, v1, :cond_0

    .line 1027
    const/4 v0, 0x4

    goto :goto_0

    .line 1018
    :cond_0
    const/4 v0, 0x1

    .line 1019
    goto :goto_0

    .line 1021
    :cond_1
    const/4 v0, 0x2

    .line 1022
    goto :goto_0

    .line 1024
    :cond_2
    const/4 v0, 0x3

    .line 1025
    nop

    .line 1030
    :goto_0
    return v0
.end method

.method private convertStateToVideoProfile(I)I
    .locals 2
    .param p1, "state"    # I

    .line 1037
    const/4 v0, 0x0

    .line 1038
    .local v0, "ret":I
    const/4 v1, 0x1

    if-eq p1, v1, :cond_3

    const/4 v1, 0x2

    if-eq p1, v1, :cond_2

    const/4 v1, 0x3

    if-eq p1, v1, :cond_1

    const/4 v1, 0x4

    if-eq p1, v1, :cond_0

    goto :goto_0

    .line 1046
    :cond_0
    const/4 v0, 0x2

    .line 1047
    goto :goto_0

    .line 1043
    :cond_1
    const/4 v0, 0x1

    .line 1044
    goto :goto_0

    .line 1049
    :cond_2
    const/4 v0, 0x3

    .line 1050
    goto :goto_0

    .line 1040
    :cond_3
    const/4 v0, 0x0

    .line 1041
    nop

    .line 1059
    :goto_0
    return v0
.end method


# virtual methods
.method public changeCameraCapabilities(III)V
    .locals 2
    .param p1, "sessionId"    # I
    .param p2, "width"    # I
    .param p3, "height"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 844
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "changeCameraCapabilities() width : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " height : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ImsVTProviderImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 845
    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->this$0:Lcom/google/ims/ImsVideoCallProviderImpl;

    invoke-static {v0}, Lcom/google/ims/ImsVideoCallProviderImpl;->access$000(Lcom/google/ims/ImsVideoCallProviderImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->this$0:Lcom/google/ims/ImsVideoCallProviderImpl;

    invoke-static {v0}, Lcom/google/ims/ImsVideoCallProviderImpl;->access$100(Lcom/google/ims/ImsVideoCallProviderImpl;)Lcom/sec/ims/volte2/IImsMediaCallProvider;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 850
    :cond_0
    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->this$0:Lcom/google/ims/ImsVideoCallProviderImpl;

    invoke-static {v0}, Lcom/google/ims/ImsVideoCallProviderImpl;->access$000(Lcom/google/ims/ImsVideoCallProviderImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/ims/volte2/IImsCallSession;->getSessionId()I

    move-result v0

    if-eq p1, v0, :cond_1

    .line 851
    return-void

    .line 854
    :cond_1
    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->mCallback:Lcom/android/ims/internal/IImsVideoCallCallback;

    if-nez v0, :cond_2

    .line 855
    const-string v0, "callBack is null, nobody listen"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 856
    return-void

    .line 859
    :cond_2
    new-instance v0, Landroid/telecom/VideoProfile$CameraCapabilities;

    invoke-direct {v0, p2, p3}, Landroid/telecom/VideoProfile$CameraCapabilities;-><init>(II)V

    .line 861
    .local v0, "cameraCapabilities":Landroid/telecom/VideoProfile$CameraCapabilities;
    :try_start_0
    iget-object v1, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->mCallback:Lcom/android/ims/internal/IImsVideoCallCallback;

    invoke-interface {v1, v0}, Lcom/android/ims/internal/IImsVideoCallCallback;->changeCameraCapabilities(Landroid/telecom/VideoProfile$CameraCapabilities;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 864
    goto :goto_0

    .line 862
    :catch_0
    move-exception v1

    .line 863
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->printStackTrace()V

    .line 865
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void

    .line 846
    .end local v0    # "cameraCapabilities":Landroid/telecom/VideoProfile$CameraCapabilities;
    :cond_3
    :goto_1
    const-string v0, "Already Detach from CallSession"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 847
    return-void
.end method

.method public getSession()Lcom/sec/ims/volte2/IImsCallSession;
    .locals 1

    .line 479
    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->this$0:Lcom/google/ims/ImsVideoCallProviderImpl;

    invoke-static {v0}, Lcom/google/ims/ImsVideoCallProviderImpl;->access$000(Lcom/google/ims/ImsVideoCallProviderImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v0

    return-object v0
.end method

.method public onCameraState(II)V
    .locals 4
    .param p1, "sessionId"    # I
    .param p2, "state"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 600
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onCameraState() "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ImsVTProviderImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 602
    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->this$0:Lcom/google/ims/ImsVideoCallProviderImpl;

    invoke-static {v0}, Lcom/google/ims/ImsVideoCallProviderImpl;->access$000(Lcom/google/ims/ImsVideoCallProviderImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->this$0:Lcom/google/ims/ImsVideoCallProviderImpl;

    invoke-static {v0}, Lcom/google/ims/ImsVideoCallProviderImpl;->access$100(Lcom/google/ims/ImsVideoCallProviderImpl;)Lcom/sec/ims/volte2/IImsMediaCallProvider;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 607
    :cond_0
    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->this$0:Lcom/google/ims/ImsVideoCallProviderImpl;

    invoke-static {v0}, Lcom/google/ims/ImsVideoCallProviderImpl;->access$000(Lcom/google/ims/ImsVideoCallProviderImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/ims/volte2/IImsCallSession;->getSessionId()I

    move-result v0

    if-eq p1, v0, :cond_1

    .line 608
    return-void

    .line 610
    :cond_1
    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->mCallback:Lcom/android/ims/internal/IImsVideoCallCallback;

    if-nez v0, :cond_2

    .line 611
    const-string v0, "callBack is null, nobody listen"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 612
    return-void

    .line 614
    :cond_2
    const v0, 0x30000026

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->this$0:Lcom/google/ims/ImsVideoCallProviderImpl;

    invoke-static {v3}, Lcom/google/ims/ImsVideoCallProviderImpl;->access$000(Lcom/google/ims/ImsVideoCallProviderImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v3

    invoke-interface {v3}, Lcom/sec/ims/volte2/IImsCallSession;->getPhoneId()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ","

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 617
    packed-switch p2, :pswitch_data_0

    goto :goto_0

    .line 650
    :pswitch_0
    const-string v0, "Camera stop success"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 652
    :try_start_0
    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->mCallback:Lcom/android/ims/internal/IImsVideoCallCallback;

    const/4 v1, 0x4

    invoke-interface {v0, v1}, Lcom/android/ims/internal/IImsVideoCallCallback;->handleCallSessionEvent(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 655
    goto :goto_0

    .line 653
    :catch_0
    move-exception v0

    .line 654
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 656
    .end local v0    # "e":Landroid/os/RemoteException;
    goto :goto_0

    .line 641
    :pswitch_1
    const-string v0, "Camera fail"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 643
    :try_start_1
    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->mCallback:Lcom/android/ims/internal/IImsVideoCallCallback;

    const/4 v1, 0x5

    invoke-interface {v0, v1}, Lcom/android/ims/internal/IImsVideoCallCallback;->handleCallSessionEvent(I)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_1

    .line 646
    goto :goto_0

    .line 644
    :catch_1
    move-exception v0

    .line 645
    .restart local v0    # "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 647
    .end local v0    # "e":Landroid/os/RemoteException;
    goto :goto_0

    .line 629
    :pswitch_2
    const-string v0, "Camera success"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 631
    :try_start_2
    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->mCallback:Lcom/android/ims/internal/IImsVideoCallCallback;

    const/4 v1, 0x6

    invoke-interface {v0, v1}, Lcom/android/ims/internal/IImsVideoCallCallback;->handleCallSessionEvent(I)V
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_2

    .line 634
    goto :goto_0

    .line 632
    :catch_2
    move-exception v0

    .line 633
    .restart local v0    # "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 635
    .end local v0    # "e":Landroid/os/RemoteException;
    goto :goto_0

    .line 619
    :pswitch_3
    const-string v0, "Camera First Frame ready"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 621
    :try_start_3
    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->mCallback:Lcom/android/ims/internal/IImsVideoCallCallback;

    const/4 v1, 0x3

    invoke-interface {v0, v1}, Lcom/android/ims/internal/IImsVideoCallCallback;->handleCallSessionEvent(I)V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_3} :catch_3

    .line 624
    goto :goto_0

    .line 622
    :catch_3
    move-exception v0

    .line 623
    .restart local v0    # "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 625
    .end local v0    # "e":Landroid/os/RemoteException;
    nop

    .line 661
    :goto_0
    return-void

    .line 603
    :cond_3
    :goto_1
    const-string v0, "Already Detach from CallSession"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 604
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method

.method public onChangePeerDimension(III)V
    .locals 2
    .param p1, "sessionId"    # I
    .param p2, "width"    # I
    .param p3, "height"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 797
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onChangePeerDimension() width : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " height : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ImsVTProviderImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 798
    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->this$0:Lcom/google/ims/ImsVideoCallProviderImpl;

    invoke-static {v0}, Lcom/google/ims/ImsVideoCallProviderImpl;->access$000(Lcom/google/ims/ImsVideoCallProviderImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->this$0:Lcom/google/ims/ImsVideoCallProviderImpl;

    invoke-static {v0}, Lcom/google/ims/ImsVideoCallProviderImpl;->access$100(Lcom/google/ims/ImsVideoCallProviderImpl;)Lcom/sec/ims/volte2/IImsMediaCallProvider;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 803
    :cond_0
    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->this$0:Lcom/google/ims/ImsVideoCallProviderImpl;

    invoke-static {v0}, Lcom/google/ims/ImsVideoCallProviderImpl;->access$000(Lcom/google/ims/ImsVideoCallProviderImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/ims/volte2/IImsCallSession;->getSessionId()I

    move-result v0

    if-eq p1, v0, :cond_1

    .line 804
    return-void

    .line 807
    :cond_1
    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->mCallback:Lcom/android/ims/internal/IImsVideoCallCallback;

    if-nez v0, :cond_2

    .line 808
    const-string v0, "callBack is null, nobody listen"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 809
    return-void

    .line 813
    :cond_2
    :try_start_0
    invoke-interface {v0, p2, p3}, Lcom/android/ims/internal/IImsVideoCallCallback;->changePeerDimensions(II)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 816
    goto :goto_0

    .line 814
    :catch_0
    move-exception v0

    .line 815
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 817
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void

    .line 799
    :cond_3
    :goto_1
    const-string v0, "Already Detach from CallSession"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 800
    return-void
.end method

.method public onEmojiState(II)V
    .locals 2
    .param p1, "sessionId"    # I
    .param p2, "state"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 957
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onEmojiState() "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ImsVTProviderImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 959
    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->this$0:Lcom/google/ims/ImsVideoCallProviderImpl;

    invoke-static {v0}, Lcom/google/ims/ImsVideoCallProviderImpl;->access$000(Lcom/google/ims/ImsVideoCallProviderImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->this$0:Lcom/google/ims/ImsVideoCallProviderImpl;

    invoke-static {v0}, Lcom/google/ims/ImsVideoCallProviderImpl;->access$100(Lcom/google/ims/ImsVideoCallProviderImpl;)Lcom/sec/ims/volte2/IImsMediaCallProvider;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 964
    :cond_0
    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->mCallback:Lcom/android/ims/internal/IImsVideoCallCallback;

    if-nez v0, :cond_1

    .line 965
    const-string v0, "callBack is null, nobody listen"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 966
    return-void

    .line 969
    :cond_1
    if-eqz p2, :cond_5

    const/4 v0, 0x1

    if-eq p2, v0, :cond_4

    const/4 v0, 0x2

    if-eq p2, v0, :cond_3

    const/4 v0, 0x3

    if-eq p2, v0, :cond_2

    goto :goto_0

    .line 998
    :cond_2
    const-string v0, "Emoji Stop Failure"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1000
    :try_start_0
    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->mCallback:Lcom/android/ims/internal/IImsVideoCallCallback;

    const/16 v1, 0x4b3

    invoke-interface {v0, v1}, Lcom/android/ims/internal/IImsVideoCallCallback;->handleCallSessionEvent(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1003
    goto :goto_0

    .line 1001
    :catch_0
    move-exception v0

    .line 1002
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 1004
    .end local v0    # "e":Landroid/os/RemoteException;
    goto :goto_0

    .line 989
    :cond_3
    const-string v0, "Emoji Stop Success"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 991
    :try_start_1
    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->mCallback:Lcom/android/ims/internal/IImsVideoCallCallback;

    const/16 v1, 0x4b2

    invoke-interface {v0, v1}, Lcom/android/ims/internal/IImsVideoCallCallback;->handleCallSessionEvent(I)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_1

    .line 994
    goto :goto_0

    .line 992
    :catch_1
    move-exception v0

    .line 993
    .restart local v0    # "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 995
    .end local v0    # "e":Landroid/os/RemoteException;
    goto :goto_0

    .line 980
    :cond_4
    const-string v0, "Emoji Start Failure"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 982
    :try_start_2
    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->mCallback:Lcom/android/ims/internal/IImsVideoCallCallback;

    const/16 v1, 0x4b1

    invoke-interface {v0, v1}, Lcom/android/ims/internal/IImsVideoCallCallback;->handleCallSessionEvent(I)V
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_2

    .line 985
    goto :goto_0

    .line 983
    :catch_2
    move-exception v0

    .line 984
    .restart local v0    # "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 986
    .end local v0    # "e":Landroid/os/RemoteException;
    goto :goto_0

    .line 971
    :cond_5
    const-string v0, "Emoji Start Success"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 973
    :try_start_3
    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->mCallback:Lcom/android/ims/internal/IImsVideoCallCallback;

    const/16 v1, 0x4b0

    invoke-interface {v0, v1}, Lcom/android/ims/internal/IImsVideoCallCallback;->handleCallSessionEvent(I)V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_3} :catch_3

    .line 976
    goto :goto_0

    .line 974
    :catch_3
    move-exception v0

    .line 975
    .restart local v0    # "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 977
    .end local v0    # "e":Landroid/os/RemoteException;
    nop

    .line 1009
    :goto_0
    return-void

    .line 960
    :cond_6
    :goto_1
    const-string v0, "Already Detach from CallSession"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 961
    return-void
.end method

.method public onRecordState(II)V
    .locals 2
    .param p1, "sessionId"    # I
    .param p2, "state"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 877
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onRecordState() "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ImsVTProviderImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 879
    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->this$0:Lcom/google/ims/ImsVideoCallProviderImpl;

    invoke-static {v0}, Lcom/google/ims/ImsVideoCallProviderImpl;->access$000(Lcom/google/ims/ImsVideoCallProviderImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v0

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->this$0:Lcom/google/ims/ImsVideoCallProviderImpl;

    invoke-static {v0}, Lcom/google/ims/ImsVideoCallProviderImpl;->access$100(Lcom/google/ims/ImsVideoCallProviderImpl;)Lcom/sec/ims/volte2/IImsMediaCallProvider;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 884
    :cond_0
    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->mCallback:Lcom/android/ims/internal/IImsVideoCallCallback;

    if-nez v0, :cond_1

    .line 885
    const-string v0, "callBack is null, nobody listen"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 886
    return-void

    .line 889
    :cond_1
    if-eqz p2, :cond_7

    const/4 v0, 0x1

    if-eq p2, v0, :cond_6

    const/4 v0, 0x2

    if-eq p2, v0, :cond_5

    const/4 v0, 0x3

    if-eq p2, v0, :cond_4

    const/4 v0, 0x4

    if-eq p2, v0, :cond_3

    const/4 v0, 0x5

    if-eq p2, v0, :cond_2

    goto/16 :goto_0

    .line 936
    :cond_2
    const-string v0, "Record Stop No Space"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 938
    :try_start_0
    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->mCallback:Lcom/android/ims/internal/IImsVideoCallCallback;

    const/16 v1, 0x457

    invoke-interface {v0, v1}, Lcom/android/ims/internal/IImsVideoCallCallback;->handleCallSessionEvent(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 941
    goto :goto_0

    .line 939
    :catch_0
    move-exception v0

    .line 940
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 942
    .end local v0    # "e":Landroid/os/RemoteException;
    goto :goto_0

    .line 927
    :cond_3
    const-string v0, "Record Stop Failure"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 929
    :try_start_1
    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->mCallback:Lcom/android/ims/internal/IImsVideoCallCallback;

    const/16 v1, 0x44f

    invoke-interface {v0, v1}, Lcom/android/ims/internal/IImsVideoCallCallback;->handleCallSessionEvent(I)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_1

    .line 932
    goto :goto_0

    .line 930
    :catch_1
    move-exception v0

    .line 931
    .restart local v0    # "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 933
    .end local v0    # "e":Landroid/os/RemoteException;
    goto :goto_0

    .line 918
    :cond_4
    const-string v0, "Record Stop Success"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 920
    :try_start_2
    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->mCallback:Lcom/android/ims/internal/IImsVideoCallCallback;

    const/16 v1, 0x44e

    invoke-interface {v0, v1}, Lcom/android/ims/internal/IImsVideoCallCallback;->handleCallSessionEvent(I)V
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_2

    .line 923
    goto :goto_0

    .line 921
    :catch_2
    move-exception v0

    .line 922
    .restart local v0    # "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 924
    .end local v0    # "e":Landroid/os/RemoteException;
    goto :goto_0

    .line 909
    :cond_5
    const-string v0, "Record Start fail No Space"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 911
    :try_start_3
    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->mCallback:Lcom/android/ims/internal/IImsVideoCallCallback;

    const/16 v1, 0x456

    invoke-interface {v0, v1}, Lcom/android/ims/internal/IImsVideoCallCallback;->handleCallSessionEvent(I)V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_3} :catch_3

    .line 914
    goto :goto_0

    .line 912
    :catch_3
    move-exception v0

    .line 913
    .restart local v0    # "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 915
    .end local v0    # "e":Landroid/os/RemoteException;
    goto :goto_0

    .line 900
    :cond_6
    const-string v0, "Record Start Failure"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 902
    :try_start_4
    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->mCallback:Lcom/android/ims/internal/IImsVideoCallCallback;

    const/16 v1, 0x44d

    invoke-interface {v0, v1}, Lcom/android/ims/internal/IImsVideoCallCallback;->handleCallSessionEvent(I)V
    :try_end_4
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_4} :catch_4

    .line 905
    goto :goto_0

    .line 903
    :catch_4
    move-exception v0

    .line 904
    .restart local v0    # "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 906
    .end local v0    # "e":Landroid/os/RemoteException;
    goto :goto_0

    .line 891
    :cond_7
    const-string v0, "Record Start Success"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 893
    :try_start_5
    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->mCallback:Lcom/android/ims/internal/IImsVideoCallCallback;

    const/16 v1, 0x44c

    invoke-interface {v0, v1}, Lcom/android/ims/internal/IImsVideoCallCallback;->handleCallSessionEvent(I)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_5} :catch_5

    .line 896
    goto :goto_0

    .line 894
    :catch_5
    move-exception v0

    .line 895
    .restart local v0    # "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 897
    .end local v0    # "e":Landroid/os/RemoteException;
    nop

    .line 947
    :goto_0
    return-void

    .line 880
    :cond_8
    :goto_1
    const-string v0, "Already Detach from CallSession"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 881
    return-void
.end method

.method public onVideoOrientChanged(I)V
    .locals 2
    .param p1, "sessionId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 576
    const-string v0, "ImsVTProviderImpl"

    const-string/jumbo v1, "onVideoOrientChanged()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 577
    iget-object v1, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->this$0:Lcom/google/ims/ImsVideoCallProviderImpl;

    invoke-static {v1}, Lcom/google/ims/ImsVideoCallProviderImpl;->access$000(Lcom/google/ims/ImsVideoCallProviderImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->this$0:Lcom/google/ims/ImsVideoCallProviderImpl;

    invoke-static {v1}, Lcom/google/ims/ImsVideoCallProviderImpl;->access$100(Lcom/google/ims/ImsVideoCallProviderImpl;)Lcom/sec/ims/volte2/IImsMediaCallProvider;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 582
    :cond_0
    iget-object v1, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->this$0:Lcom/google/ims/ImsVideoCallProviderImpl;

    invoke-static {v1}, Lcom/google/ims/ImsVideoCallProviderImpl;->access$000(Lcom/google/ims/ImsVideoCallProviderImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v1

    invoke-interface {v1}, Lcom/sec/ims/volte2/IImsCallSession;->getSessionId()I

    move-result v1

    if-eq p1, v1, :cond_1

    .line 583
    return-void

    .line 585
    :cond_1
    iget-object v1, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->mCallback:Lcom/android/ims/internal/IImsVideoCallCallback;

    if-nez v1, :cond_2

    .line 586
    const-string v1, "callBack is null, nobody listen"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 587
    return-void

    .line 589
    :cond_2
    return-void

    .line 578
    :cond_3
    :goto_0
    const-string v1, "Already Detach from CallSession"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 579
    return-void
.end method

.method public onVideoQualityChanged(II)V
    .locals 3
    .param p1, "sessionId"    # I
    .param p2, "quality"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 740
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "onVideoQualityChanged() "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ImsVTProviderImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 741
    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->this$0:Lcom/google/ims/ImsVideoCallProviderImpl;

    invoke-static {v0}, Lcom/google/ims/ImsVideoCallProviderImpl;->access$000(Lcom/google/ims/ImsVideoCallProviderImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->this$0:Lcom/google/ims/ImsVideoCallProviderImpl;

    invoke-static {v0}, Lcom/google/ims/ImsVideoCallProviderImpl;->access$100(Lcom/google/ims/ImsVideoCallProviderImpl;)Lcom/sec/ims/volte2/IImsMediaCallProvider;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 746
    :cond_0
    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->this$0:Lcom/google/ims/ImsVideoCallProviderImpl;

    invoke-static {v0}, Lcom/google/ims/ImsVideoCallProviderImpl;->access$000(Lcom/google/ims/ImsVideoCallProviderImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/ims/volte2/IImsCallSession;->getSessionId()I

    move-result v0

    if-eq p1, v0, :cond_1

    .line 747
    return-void

    .line 750
    :cond_1
    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->mCallback:Lcom/android/ims/internal/IImsVideoCallCallback;

    if-nez v0, :cond_2

    .line 751
    const-string v0, "callBack is null, nobody listen"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 752
    return-void

    .line 755
    :cond_2
    if-eqz p2, :cond_5

    const/4 v0, 0x2

    const/4 v2, 0x1

    if-eq p2, v2, :cond_4

    if-eq p2, v0, :cond_3

    goto :goto_0

    .line 775
    :cond_3
    const-string/jumbo v0, "video quality changed to HIGH"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 777
    :try_start_0
    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->mCallback:Lcom/android/ims/internal/IImsVideoCallCallback;

    invoke-interface {v0, v2}, Lcom/android/ims/internal/IImsVideoCallCallback;->changeVideoQuality(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 780
    goto :goto_0

    .line 778
    :catch_0
    move-exception v0

    .line 779
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 781
    .end local v0    # "e":Landroid/os/RemoteException;
    goto :goto_0

    .line 766
    :cond_4
    const-string/jumbo v2, "video quality changed to MEDIUM"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 768
    :try_start_1
    iget-object v1, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->mCallback:Lcom/android/ims/internal/IImsVideoCallCallback;

    invoke-interface {v1, v0}, Lcom/android/ims/internal/IImsVideoCallCallback;->changeVideoQuality(I)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_1

    .line 771
    goto :goto_0

    .line 769
    :catch_1
    move-exception v0

    .line 770
    .restart local v0    # "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 772
    .end local v0    # "e":Landroid/os/RemoteException;
    goto :goto_0

    .line 757
    :cond_5
    const-string/jumbo v0, "video quality changed to LOW"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 759
    :try_start_2
    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->mCallback:Lcom/android/ims/internal/IImsVideoCallCallback;

    const/4 v1, 0x3

    invoke-interface {v0, v1}, Lcom/android/ims/internal/IImsVideoCallCallback;->changeVideoQuality(I)V
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_2

    .line 762
    goto :goto_0

    .line 760
    :catch_2
    move-exception v0

    .line 761
    .restart local v0    # "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 763
    .end local v0    # "e":Landroid/os/RemoteException;
    nop

    .line 786
    :goto_0
    return-void

    .line 742
    :cond_6
    :goto_1
    const-string v0, "Already Detach from CallSession"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 743
    return-void
.end method

.method public onVideoState(II)V
    .locals 4
    .param p1, "sessionId"    # I
    .param p2, "state"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 672
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "onVideoState() "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ImsVTProviderImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 673
    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->this$0:Lcom/google/ims/ImsVideoCallProviderImpl;

    invoke-static {v0}, Lcom/google/ims/ImsVideoCallProviderImpl;->access$000(Lcom/google/ims/ImsVideoCallProviderImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v0

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->this$0:Lcom/google/ims/ImsVideoCallProviderImpl;

    invoke-static {v0}, Lcom/google/ims/ImsVideoCallProviderImpl;->access$100(Lcom/google/ims/ImsVideoCallProviderImpl;)Lcom/sec/ims/volte2/IImsMediaCallProvider;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 678
    :cond_0
    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->this$0:Lcom/google/ims/ImsVideoCallProviderImpl;

    invoke-static {v0}, Lcom/google/ims/ImsVideoCallProviderImpl;->access$000(Lcom/google/ims/ImsVideoCallProviderImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/ims/volte2/IImsCallSession;->getSessionId()I

    move-result v0

    if-eq p1, v0, :cond_1

    .line 679
    return-void

    .line 681
    :cond_1
    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->mCallback:Lcom/android/ims/internal/IImsVideoCallCallback;

    if-nez v0, :cond_2

    .line 682
    const-string v0, "callBack is null, nobody listen"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 683
    return-void

    .line 685
    :cond_2
    const v0, 0x30000027

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->this$0:Lcom/google/ims/ImsVideoCallProviderImpl;

    invoke-static {v3}, Lcom/google/ims/ImsVideoCallProviderImpl;->access$000(Lcom/google/ims/ImsVideoCallProviderImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v3

    invoke-interface {v3}, Lcom/sec/ims/volte2/IImsCallSession;->getPhoneId()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ","

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 688
    const/4 v0, 0x2

    if-eqz p2, :cond_6

    const/4 v2, 0x1

    if-eq p2, v2, :cond_5

    if-eq p2, v0, :cond_4

    const/4 v0, 0x3

    if-eq p2, v0, :cond_3

    goto :goto_0

    .line 718
    :cond_3
    const-string/jumbo v0, "video downgraded"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 720
    :try_start_0
    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->mCallback:Lcom/android/ims/internal/IImsVideoCallCallback;

    const/16 v1, 0x3e9

    invoke-interface {v0, v1}, Lcom/android/ims/internal/IImsVideoCallCallback;->handleCallSessionEvent(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 723
    goto :goto_0

    .line 721
    :catch_0
    move-exception v0

    .line 722
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 724
    .end local v0    # "e":Landroid/os/RemoteException;
    goto :goto_0

    .line 708
    :cond_4
    const-string/jumbo v0, "video resumed"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 709
    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->this$0:Lcom/google/ims/ImsVideoCallProviderImpl;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/google/ims/ImsVideoCallProviderImpl;->access$202(Lcom/google/ims/ImsVideoCallProviderImpl;Z)Z

    .line 711
    :try_start_1
    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->mCallback:Lcom/android/ims/internal/IImsVideoCallCallback;

    const/16 v1, 0x3e8

    invoke-interface {v0, v1}, Lcom/android/ims/internal/IImsVideoCallCallback;->handleCallSessionEvent(I)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_1

    .line 714
    goto :goto_0

    .line 712
    :catch_1
    move-exception v0

    .line 713
    .restart local v0    # "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 715
    .end local v0    # "e":Landroid/os/RemoteException;
    goto :goto_0

    .line 699
    :cond_5
    const-string/jumbo v0, "video held"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 701
    :try_start_2
    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->mCallback:Lcom/android/ims/internal/IImsVideoCallCallback;

    invoke-interface {v0, v2}, Lcom/android/ims/internal/IImsVideoCallCallback;->handleCallSessionEvent(I)V
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_2

    .line 704
    goto :goto_0

    .line 702
    :catch_2
    move-exception v0

    .line 703
    .restart local v0    # "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 705
    .end local v0    # "e":Landroid/os/RemoteException;
    goto :goto_0

    .line 690
    :cond_6
    const-string v2, "Far frame ready"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 692
    :try_start_3
    iget-object v1, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->mCallback:Lcom/android/ims/internal/IImsVideoCallCallback;

    invoke-interface {v1, v0}, Lcom/android/ims/internal/IImsVideoCallCallback;->handleCallSessionEvent(I)V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_3} :catch_3

    .line 695
    goto :goto_0

    .line 693
    :catch_3
    move-exception v0

    .line 694
    .restart local v0    # "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 696
    .end local v0    # "e":Landroid/os/RemoteException;
    nop

    .line 729
    :goto_0
    return-void

    .line 674
    :cond_7
    :goto_1
    const-string v0, "Already Detach from CallSession"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 675
    return-void
.end method

.method public receiveSessionModifyRequest(ILcom/sec/ims/volte2/data/CallProfile;)V
    .locals 4
    .param p1, "sessionId"    # I
    .param p2, "mediaProfile"    # Lcom/sec/ims/volte2/data/CallProfile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 490
    const-string v0, "ImsVTProviderImpl"

    const-string/jumbo v1, "receiveSessionModifyRequest()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 491
    iget-object v1, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->this$0:Lcom/google/ims/ImsVideoCallProviderImpl;

    invoke-static {v1}, Lcom/google/ims/ImsVideoCallProviderImpl;->access$000(Lcom/google/ims/ImsVideoCallProviderImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v1

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->this$0:Lcom/google/ims/ImsVideoCallProviderImpl;

    invoke-static {v1}, Lcom/google/ims/ImsVideoCallProviderImpl;->access$100(Lcom/google/ims/ImsVideoCallProviderImpl;)Lcom/sec/ims/volte2/IImsMediaCallProvider;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 496
    :cond_0
    iget-object v1, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->this$0:Lcom/google/ims/ImsVideoCallProviderImpl;

    invoke-static {v1}, Lcom/google/ims/ImsVideoCallProviderImpl;->access$000(Lcom/google/ims/ImsVideoCallProviderImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v1

    invoke-interface {v1}, Lcom/sec/ims/volte2/IImsCallSession;->getSessionId()I

    move-result v1

    if-eq p1, v1, :cond_1

    .line 497
    return-void

    .line 499
    :cond_1
    iget-object v1, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->mCallback:Lcom/android/ims/internal/IImsVideoCallCallback;

    if-nez v1, :cond_2

    .line 500
    const-string v1, "callBack is null, nobody listen"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 501
    return-void

    .line 503
    :cond_2
    invoke-direct {p0, p2}, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->convertCallProfileToVideoProfile(Lcom/sec/ims/volte2/data/CallProfile;)Landroid/telecom/VideoProfile;

    move-result-object v1

    .line 504
    .local v1, "videoProfile":Landroid/telecom/VideoProfile;
    if-nez v1, :cond_3

    .line 505
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "receiveSessionModifyRequest() - Invalid video state - videoState : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 506
    invoke-virtual {p2}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 505
    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 507
    return-void

    .line 511
    :cond_3
    :try_start_0
    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->mCallback:Lcom/android/ims/internal/IImsVideoCallCallback;

    invoke-interface {v0, v1}, Lcom/android/ims/internal/IImsVideoCallCallback;->receiveSessionModifyRequest(Landroid/telecom/VideoProfile;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 514
    goto :goto_0

    .line 512
    :catch_0
    move-exception v0

    .line 513
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 515
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void

    .line 492
    .end local v1    # "videoProfile":Landroid/telecom/VideoProfile;
    :cond_4
    :goto_1
    const-string v1, "Already Detach from CallSession"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 493
    return-void
.end method

.method public receiveSessionModifyResponse(IILcom/sec/ims/volte2/data/CallProfile;Lcom/sec/ims/volte2/data/CallProfile;)V
    .locals 6
    .param p1, "sessionId"    # I
    .param p2, "status"    # I
    .param p3, "requestedProfile"    # Lcom/sec/ims/volte2/data/CallProfile;
    .param p4, "responseProfile"    # Lcom/sec/ims/volte2/data/CallProfile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 525
    const-string v0, "ImsVTProviderImpl"

    const-string/jumbo v1, "receiveSessionModifyResponse()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 526
    iget-object v1, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->this$0:Lcom/google/ims/ImsVideoCallProviderImpl;

    invoke-static {v1}, Lcom/google/ims/ImsVideoCallProviderImpl;->access$000(Lcom/google/ims/ImsVideoCallProviderImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v1

    if-eqz v1, :cond_9

    iget-object v1, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->this$0:Lcom/google/ims/ImsVideoCallProviderImpl;

    invoke-static {v1}, Lcom/google/ims/ImsVideoCallProviderImpl;->access$100(Lcom/google/ims/ImsVideoCallProviderImpl;)Lcom/sec/ims/volte2/IImsMediaCallProvider;

    move-result-object v1

    if-nez v1, :cond_0

    goto/16 :goto_3

    .line 531
    :cond_0
    iget-object v1, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->this$0:Lcom/google/ims/ImsVideoCallProviderImpl;

    invoke-static {v1}, Lcom/google/ims/ImsVideoCallProviderImpl;->access$000(Lcom/google/ims/ImsVideoCallProviderImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v1

    invoke-interface {v1}, Lcom/sec/ims/volte2/IImsCallSession;->getSessionId()I

    move-result v1

    if-eq p1, v1, :cond_1

    .line 532
    return-void

    .line 534
    :cond_1
    iget-object v1, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->mCallback:Lcom/android/ims/internal/IImsVideoCallCallback;

    if-nez v1, :cond_2

    .line 535
    const-string v1, "callBack is null, nobody listen"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 536
    return-void

    .line 538
    :cond_2
    const/4 v1, 0x0

    .line 539
    .local v1, "result":I
    invoke-direct {p0, p3}, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->convertCallProfileToVideoProfile(Lcom/sec/ims/volte2/data/CallProfile;)Landroid/telecom/VideoProfile;

    move-result-object v2

    .line 540
    .local v2, "reqVideoProfile":Landroid/telecom/VideoProfile;
    invoke-direct {p0, p4}, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->convertCallProfileToVideoProfile(Lcom/sec/ims/volte2/data/CallProfile;)Landroid/telecom/VideoProfile;

    move-result-object v3

    .line 542
    .local v3, "resVideoProfile":Landroid/telecom/VideoProfile;
    const/16 v4, 0xc8

    if-ne p2, v4, :cond_5

    .line 543
    const-string v4, "accepted"

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 544
    const/4 v1, 0x1

    .line 545
    if-eqz v2, :cond_4

    if-nez v3, :cond_3

    goto :goto_0

    .line 551
    :cond_3
    invoke-virtual {p4}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_8

    .line 552
    iget-object v4, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->this$0:Lcom/google/ims/ImsVideoCallProviderImpl;

    const/4 v5, 0x0

    invoke-static {v4, v5}, Lcom/google/ims/ImsVideoCallProviderImpl;->access$202(Lcom/google/ims/ImsVideoCallProviderImpl;Z)Z

    .line 553
    const-string/jumbo v4, "reset mIsVideoPause."

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 546
    :cond_4
    :goto_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "receiveSessionModifyResponse() - Invalid video state - videoState : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 547
    invoke-virtual {p3}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 546
    invoke-static {v0, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 548
    return-void

    .line 555
    :cond_5
    const/16 v4, 0x456

    if-ne p2, v4, :cond_6

    .line 556
    const-string/jumbo v4, "rejected"

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 557
    const/4 v1, 0x5

    goto :goto_1

    .line 558
    :cond_6
    const/16 v4, 0x455

    if-eq p2, v4, :cond_7

    const/16 v4, 0x1e7

    if-ne p2, v4, :cond_8

    .line 560
    :cond_7
    const-string v4, "invalid"

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 561
    const/4 v1, 0x2

    .line 565
    :cond_8
    :goto_1
    :try_start_0
    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->mCallback:Lcom/android/ims/internal/IImsVideoCallCallback;

    invoke-interface {v0, v1, v2, v3}, Lcom/android/ims/internal/IImsVideoCallCallback;->receiveSessionModifyResponse(ILandroid/telecom/VideoProfile;Landroid/telecom/VideoProfile;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 568
    goto :goto_2

    .line 566
    :catch_0
    move-exception v0

    .line 567
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 569
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_2
    return-void

    .line 527
    .end local v1    # "result":I
    .end local v2    # "reqVideoProfile":Landroid/telecom/VideoProfile;
    .end local v3    # "resVideoProfile":Landroid/telecom/VideoProfile;
    :cond_9
    :goto_3
    const-string v1, "Already Detach from CallSession"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 528
    return-void
.end method

.method public setVideoPause(IZ)V
    .locals 2
    .param p1, "sessionId"    # I
    .param p2, "isVideoPause"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 824
    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->this$0:Lcom/google/ims/ImsVideoCallProviderImpl;

    invoke-static {v0}, Lcom/google/ims/ImsVideoCallProviderImpl;->access$000(Lcom/google/ims/ImsVideoCallProviderImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->this$0:Lcom/google/ims/ImsVideoCallProviderImpl;

    invoke-static {v0}, Lcom/google/ims/ImsVideoCallProviderImpl;->access$100(Lcom/google/ims/ImsVideoCallProviderImpl;)Lcom/sec/ims/volte2/IImsMediaCallProvider;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 829
    :cond_0
    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->this$0:Lcom/google/ims/ImsVideoCallProviderImpl;

    invoke-static {v0}, Lcom/google/ims/ImsVideoCallProviderImpl;->access$000(Lcom/google/ims/ImsVideoCallProviderImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/ims/volte2/IImsCallSession;->getSessionId()I

    move-result v0

    if-eq p1, v0, :cond_1

    .line 830
    return-void

    .line 832
    :cond_1
    iget-object v0, p0, Lcom/google/ims/ImsVideoCallProviderImpl$ImsVideoCallEventListener;->this$0:Lcom/google/ims/ImsVideoCallProviderImpl;

    invoke-static {v0, p2}, Lcom/google/ims/ImsVideoCallProviderImpl;->access$202(Lcom/google/ims/ImsVideoCallProviderImpl;Z)Z

    .line 833
    return-void

    .line 825
    :cond_2
    :goto_0
    const-string v0, "ImsVTProviderImpl"

    const-string v1, "Already Detach from CallSession"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 826
    return-void
.end method
