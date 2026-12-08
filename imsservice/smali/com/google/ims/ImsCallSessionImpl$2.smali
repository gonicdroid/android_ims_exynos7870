.class Lcom/google/ims/ImsCallSessionImpl$2;
.super Lcom/sec/ims/volte2/IImsCallSessionEventListener$Stub;
.source "ImsCallSessionImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/ims/ImsCallSessionImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/google/ims/ImsCallSessionImpl;


# direct methods
.method constructor <init>(Lcom/google/ims/ImsCallSessionImpl;)V
    .locals 0
    .param p1, "this$0"    # Lcom/google/ims/ImsCallSessionImpl;

    .line 814
    iput-object p1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-direct {p0}, Lcom/sec/ims/volte2/IImsCallSessionEventListener$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onCalling()V
    .locals 7

    .line 818
    :try_start_0
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$300(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$300(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/ims/volte2/IImsCallSession;->getMdecType()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 819
    const-string v0, "ImsCallSessionImpl"

    const-string v1, "onCalling()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 820
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$400(Lcom/google/ims/ImsCallSessionImpl;)V

    .line 821
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 822
    new-instance v0, Landroid/telephony/ims/ImsStreamMediaProfile;

    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    .line 823
    invoke-static {v1}, Lcom/google/ims/ImsCallSessionImpl;->access$200(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/ImsCallProfile;

    move-result-object v1

    iget-object v1, v1, Landroid/telephony/ims/ImsCallProfile;->mMediaProfile:Landroid/telephony/ims/ImsStreamMediaProfile;

    invoke-virtual {v1}, Landroid/telephony/ims/ImsStreamMediaProfile;->getAudioQuality()I

    move-result v2

    const/4 v3, 0x0

    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    .line 824
    invoke-static {v1}, Lcom/google/ims/ImsCallSessionImpl;->access$200(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/ImsCallProfile;

    move-result-object v1

    iget-object v1, v1, Landroid/telephony/ims/ImsCallProfile;->mMediaProfile:Landroid/telephony/ims/ImsStreamMediaProfile;

    invoke-virtual {v1}, Landroid/telephony/ims/ImsStreamMediaProfile;->getVideoQuality()I

    move-result v4

    const/4 v5, -0x1

    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    .line 825
    invoke-static {v1}, Lcom/google/ims/ImsCallSessionImpl;->access$200(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/ImsCallProfile;

    move-result-object v1

    iget-object v1, v1, Landroid/telephony/ims/ImsCallProfile;->mMediaProfile:Landroid/telephony/ims/ImsStreamMediaProfile;

    invoke-virtual {v1}, Landroid/telephony/ims/ImsStreamMediaProfile;->getRttMode()I

    move-result v6

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Landroid/telephony/ims/ImsStreamMediaProfile;-><init>(IIIII)V

    .line 826
    .local v0, "profile":Landroid/telephony/ims/ImsStreamMediaProfile;
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v1}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v1

    iget-object v2, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-virtual {v2}, Lcom/google/ims/ImsCallSessionImpl;->getCallProfile()Landroid/telephony/ims/ImsCallProfile;

    move-result-object v2

    invoke-interface {v1, v2}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionUpdated(Landroid/telephony/ims/ImsCallProfile;)V

    .line 827
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v1}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v1

    invoke-interface {v1, v0}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionProgressing(Landroid/telephony/ims/ImsStreamMediaProfile;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 832
    .end local v0    # "profile":Landroid/telephony/ims/ImsStreamMediaProfile;
    :cond_0
    goto :goto_0

    .line 830
    :catch_0
    move-exception v0

    .line 831
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 833
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void
.end method

.method public onConfParticipantHeld(IZ)V
    .locals 10
    .param p1, "sessionId"    # I
    .param p2, "initiator"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1427
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1428
    const/4 v0, 0x1

    .line 1429
    .local v0, "notificationType":I
    const/16 v8, 0x20

    .line 1430
    .local v8, "code":I
    new-instance v9, Landroid/telephony/ims/ImsSuppServiceNotification;

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v1, v9

    move v2, v0

    move v3, v8

    invoke-direct/range {v1 .. v7}, Landroid/telephony/ims/ImsSuppServiceNotification;-><init>(IIIILjava/lang/String;[Ljava/lang/String;)V

    .line 1432
    .local v1, "suppServiceNoti":Landroid/telephony/ims/ImsSuppServiceNotification;
    iget-object v2, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v2}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v2

    invoke-interface {v2, v1}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionSuppServiceReceived(Landroid/telephony/ims/ImsSuppServiceNotification;)V

    .line 1434
    .end local v0    # "notificationType":I
    .end local v1    # "suppServiceNoti":Landroid/telephony/ims/ImsSuppServiceNotification;
    .end local v8    # "code":I
    :cond_0
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    const-string v1, "on-hold"

    invoke-static {v0, p1, v1}, Lcom/google/ims/ImsCallSessionImpl;->access$3100(Lcom/google/ims/ImsCallSessionImpl;ILjava/lang/String;)V

    .line 1435
    return-void
.end method

.method public onConfParticipantResumed(IZ)V
    .locals 10
    .param p1, "sessionId"    # I
    .param p2, "initiator"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1439
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1440
    const/4 v0, 0x1

    .line 1441
    .local v0, "notificationType":I
    const/4 v8, 0x3

    .line 1442
    .local v8, "code":I
    new-instance v9, Landroid/telephony/ims/ImsSuppServiceNotification;

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v1, v9

    move v2, v0

    move v3, v8

    invoke-direct/range {v1 .. v7}, Landroid/telephony/ims/ImsSuppServiceNotification;-><init>(IIIILjava/lang/String;[Ljava/lang/String;)V

    .line 1444
    .local v1, "suppServiceNoti":Landroid/telephony/ims/ImsSuppServiceNotification;
    iget-object v2, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v2}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v2

    invoke-interface {v2, v1}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionSuppServiceReceived(Landroid/telephony/ims/ImsSuppServiceNotification;)V

    .line 1446
    .end local v0    # "notificationType":I
    .end local v1    # "suppServiceNoti":Landroid/telephony/ims/ImsSuppServiceNotification;
    .end local v8    # "code":I
    :cond_0
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    const-string v1, "connected"

    invoke-static {v0, p1, v1}, Lcom/google/ims/ImsCallSessionImpl;->access$3100(Lcom/google/ims/ImsCallSessionImpl;ILjava/lang/String;)V

    .line 1447
    return-void
.end method

.method public onConferenceEstablished()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1335
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    const/4 v1, 0x4

    invoke-static {v0, v1}, Lcom/google/ims/ImsCallSessionImpl;->access$502(Lcom/google/ims/ImsCallSessionImpl;I)I

    .line 1336
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$400(Lcom/google/ims/ImsCallSessionImpl;)V

    .line 1337
    return-void
.end method

.method public onEPdgUnavailable(I)V
    .locals 0
    .param p1, "reason"    # I

    .line 1479
    return-void
.end method

.method public onEarlyMediaStarted(I)V
    .locals 13
    .param p1, "event"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 891
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$300(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/ims/volte2/IImsCallSession;->getPhoneId()I

    move-result v0

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 893
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onEarlyMediaStarted() : mnoName = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", event = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ImsCallSessionImpl"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 895
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->DOCOMO:Lcom/sec/internal/ims/util/Mno;

    const/4 v2, 0x2

    if-ne v0, v1, :cond_0

    const/16 v1, 0xb4

    if-ne p1, v1, :cond_1

    .line 896
    :cond_0
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v1, v2}, Lcom/google/ims/ImsCallSessionImpl;->access$502(Lcom/google/ims/ImsCallSessionImpl;I)I

    .line 899
    :cond_1
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v1}, Lcom/google/ims/ImsCallSessionImpl;->access$400(Lcom/google/ims/ImsCallSessionImpl;)V

    .line 900
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v1}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 901
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v1}, Lcom/google/ims/ImsCallSessionImpl;->access$300(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v1

    invoke-interface {v1}, Lcom/sec/ims/volte2/IImsCallSession;->getCallProfile()Lcom/sec/ims/volte2/data/CallProfile;

    move-result-object v1

    .line 902
    .local v1, "cp":Lcom/sec/ims/volte2/data/CallProfile;
    invoke-virtual {v1}, Lcom/sec/ims/volte2/data/CallProfile;->getAlertInfo()Ljava/lang/String;

    move-result-object v3

    const-string v4, "<urn:alert:service:call-waiting>"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v3}, Lcom/google/ims/ImsCallSessionImpl;->access$600(Lcom/google/ims/ImsCallSessionImpl;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 903
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    const/4 v4, 0x1

    invoke-static {v3, v4}, Lcom/google/ims/ImsCallSessionImpl;->access$602(Lcom/google/ims/ImsCallSessionImpl;Z)Z

    .line 904
    const/4 v3, 0x0

    .line 905
    .local v3, "notificationType":I
    const/4 v4, 0x3

    .line 906
    .local v4, "code":I
    new-instance v12, Landroid/telephony/ims/ImsSuppServiceNotification;

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v5, v12

    move v6, v3

    move v7, v4

    invoke-direct/range {v5 .. v11}, Landroid/telephony/ims/ImsSuppServiceNotification;-><init>(IIIILjava/lang/String;[Ljava/lang/String;)V

    .line 908
    .local v5, "suppServiceNoti":Landroid/telephony/ims/ImsSuppServiceNotification;
    iget-object v6, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v6}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v6

    invoke-interface {v6, v5}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionSuppServiceReceived(Landroid/telephony/ims/ImsSuppServiceNotification;)V

    .line 910
    .end local v3    # "notificationType":I
    .end local v4    # "code":I
    .end local v5    # "suppServiceNoti":Landroid/telephony/ims/ImsSuppServiceNotification;
    :cond_2
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v3}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v3

    iget-object v4, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-virtual {v4}, Lcom/google/ims/ImsCallSessionImpl;->getCallProfile()Landroid/telephony/ims/ImsCallProfile;

    move-result-object v4

    invoke-interface {v3, v4}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionUpdated(Landroid/telephony/ims/ImsCallProfile;)V

    .line 911
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v3}, Lcom/google/ims/ImsCallSessionImpl;->access$500(Lcom/google/ims/ImsCallSessionImpl;)I

    move-result v3

    if-ne v3, v2, :cond_3

    .line 912
    iget-object v2, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v2}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v2

    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v3}, Lcom/google/ims/ImsCallSessionImpl;->access$700(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/ImsStreamMediaProfile;

    move-result-object v3

    invoke-interface {v2, v3}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionProgressing(Landroid/telephony/ims/ImsStreamMediaProfile;)V

    .line 915
    .end local v1    # "cp":Lcom/sec/ims/volte2/data/CallProfile;
    :cond_3
    return-void
.end method

.method public onEnded(I)V
    .locals 13
    .param p1, "error"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1023
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$300(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v0

    const-string v1, "ImsCallSessionImpl"

    if-nez v0, :cond_0

    .line 1024
    const-string v0, "already ended!!"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1025
    return-void

    .line 1027
    :cond_0
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$300(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/ims/volte2/IImsCallSession;->getPhoneId()I

    move-result v0

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 1028
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    iget-object v2, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v2}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isChn()Z

    move-result v2

    if-nez v2, :cond_1

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->DTAC:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v2, :cond_2

    .line 1029
    :cond_1
    iget-object v2, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v2}, Lcom/google/ims/ImsCallSessionImpl;->access$400(Lcom/google/ims/ImsCallSessionImpl;)V

    .line 1030
    iget-object v2, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v2}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v2

    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-virtual {v3}, Lcom/google/ims/ImsCallSessionImpl;->getCallProfile()Landroid/telephony/ims/ImsCallProfile;

    move-result-object v3

    invoke-interface {v2, v3}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionUpdated(Landroid/telephony/ims/ImsCallProfile;)V

    .line 1032
    :cond_2
    iget-object v2, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v2}, Lcom/google/ims/ImsCallSessionImpl;->access$300(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v2

    invoke-interface {v2}, Lcom/sec/ims/volte2/IImsCallSession;->getCallProfile()Lcom/sec/ims/volte2/data/CallProfile;

    move-result-object v2

    .line 1034
    .local v2, "cp":Lcom/sec/ims/volte2/data/CallProfile;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onEnded() : error = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", mIsEcbmSupport = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v4}, Lcom/google/ims/ImsCallSessionImpl;->access$1000(Lcom/google/ims/ImsCallSessionImpl;)Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, ", mState = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v4}, Lcom/google/ims/ImsCallSessionImpl;->access$500(Lcom/google/ims/ImsCallSessionImpl;)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1036
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v3}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v3

    if-eqz v3, :cond_9

    .line 1037
    const-string v3, "mListener is not null!!"

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1038
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v1}, Lcom/google/ims/ImsCallSessionImpl;->access$1600(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v1

    .line 1040
    .local v1, "prevInternalState":Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;
    sget-object v3, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->HeldCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-ne v1, v3, :cond_3

    const/16 v3, 0xd2

    if-ne p1, v3, :cond_3

    .line 1041
    const/4 v3, 0x1

    .line 1042
    .local v3, "notificationType":I
    const/4 v11, 0x5

    .line 1043
    .local v11, "code":I
    new-instance v12, Landroid/telephony/ims/ImsSuppServiceNotification;

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v4, v12

    move v5, v3

    move v6, v11

    invoke-direct/range {v4 .. v10}, Landroid/telephony/ims/ImsSuppServiceNotification;-><init>(IIIILjava/lang/String;[Ljava/lang/String;)V

    .line 1045
    .local v4, "suppServiceNoti":Landroid/telephony/ims/ImsSuppServiceNotification;
    iget-object v5, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v5}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v5

    invoke-interface {v5, v4}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionSuppServiceReceived(Landroid/telephony/ims/ImsSuppServiceNotification;)V

    .line 1048
    .end local v3    # "notificationType":I
    .end local v4    # "suppServiceNoti":Landroid/telephony/ims/ImsSuppServiceNotification;
    .end local v11    # "code":I
    :cond_3
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v3}, Lcom/google/ims/ImsCallSessionImpl;->access$500(Lcom/google/ims/ImsCallSessionImpl;)I

    move-result v3

    const/4 v4, 0x2

    if-ge v3, v4, :cond_7

    .line 1049
    if-eqz v2, :cond_4

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->isMTCall()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 1050
    new-instance v3, Landroid/telephony/ims/ImsReasonInfo;

    iget-object v4, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v4, p1}, Lcom/google/ims/ImsCallSessionImpl;->access$1200(Lcom/google/ims/ImsCallSessionImpl;I)I

    move-result v4

    invoke-direct {v3, v4, p1}, Landroid/telephony/ims/ImsReasonInfo;-><init>(II)V

    .line 1051
    .local v3, "reasonInfo":Landroid/telephony/ims/ImsReasonInfo;
    iget-object v4, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v4}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v4

    invoke-interface {v4, v3}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionTerminated(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 1052
    .end local v3    # "reasonInfo":Landroid/telephony/ims/ImsReasonInfo;
    goto/16 :goto_0

    :cond_4
    if-eqz v2, :cond_5

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->isMOCall()Z

    move-result v3

    if-eqz v3, :cond_5

    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    .line 1053
    invoke-static {v3}, Lcom/google/ims/ImsCallSessionImpl;->access$1400(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/internal/ims/volte2/VolteServiceModule;

    move-result-object v3

    iget-object v4, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v4}, Lcom/google/ims/ImsCallSessionImpl;->access$300(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v4

    invoke-interface {v4}, Lcom/sec/ims/volte2/IImsCallSession;->getPhoneId()I

    move-result v4

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v5

    new-instance v6, Lcom/sec/ims/util/SipError;

    invoke-direct {v6, p1}, Lcom/sec/ims/util/SipError;-><init>(I)V

    invoke-virtual {v3, v4, v5, v6}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->isVolteRetryRequired(IILcom/sec/ims/util/SipError;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 1054
    new-instance v3, Landroid/telephony/ims/ImsReasonInfo;

    const/16 v4, 0x93

    invoke-direct {v3, v4, p1}, Landroid/telephony/ims/ImsReasonInfo;-><init>(II)V

    .line 1056
    .restart local v3    # "reasonInfo":Landroid/telephony/ims/ImsReasonInfo;
    iget-object v4, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v4}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v4

    invoke-interface {v4, v3}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionInitiatedFailed(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 1057
    .end local v3    # "reasonInfo":Landroid/telephony/ims/ImsReasonInfo;
    goto :goto_0

    :cond_5
    if-eqz v2, :cond_6

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->hasCSFBError()Z

    move-result v3

    if-eqz v3, :cond_6

    .line 1058
    new-instance v3, Landroid/telephony/ims/ImsReasonInfo;

    const/16 v4, 0x92

    invoke-direct {v3, v4, p1}, Landroid/telephony/ims/ImsReasonInfo;-><init>(II)V

    .line 1060
    .restart local v3    # "reasonInfo":Landroid/telephony/ims/ImsReasonInfo;
    iget-object v4, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v4}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v4

    invoke-interface {v4, v3}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionInitiatedFailed(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 1061
    .end local v3    # "reasonInfo":Landroid/telephony/ims/ImsReasonInfo;
    goto :goto_0

    .line 1062
    :cond_6
    new-instance v3, Landroid/telephony/ims/ImsReasonInfo;

    iget-object v4, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    .line 1063
    invoke-static {v4, p1}, Lcom/google/ims/ImsCallSessionImpl;->access$1200(Lcom/google/ims/ImsCallSessionImpl;I)I

    move-result v4

    invoke-direct {v3, v4, p1}, Landroid/telephony/ims/ImsReasonInfo;-><init>(II)V

    .line 1064
    .restart local v3    # "reasonInfo":Landroid/telephony/ims/ImsReasonInfo;
    iget-object v4, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v4}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v4

    invoke-interface {v4, v3}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionInitiatedFailed(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 1065
    .end local v3    # "reasonInfo":Landroid/telephony/ims/ImsReasonInfo;
    goto :goto_0

    .line 1067
    :cond_7
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v3}, Lcom/google/ims/ImsCallSessionImpl;->access$300(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v3

    invoke-interface {v3}, Lcom/sec/ims/volte2/IImsCallSession;->getMdecType()I

    move-result v3

    if-lez v3, :cond_8

    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    .line 1068
    invoke-static {v3}, Lcom/google/ims/ImsCallSessionImpl;->access$500(Lcom/google/ims/ImsCallSessionImpl;)I

    move-result v3

    const/4 v4, 0x4

    if-ne v3, v4, :cond_8

    .line 1069
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v3}, Lcom/google/ims/ImsCallSessionImpl;->access$300(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v4

    invoke-interface {v4}, Lcom/sec/ims/volte2/IImsCallSession;->getMdecType()I

    move-result v4

    invoke-static {v3, v4, p1}, Lcom/google/ims/ImsCallSessionImpl;->access$1700(Lcom/google/ims/ImsCallSessionImpl;II)Landroid/telephony/ims/ImsReasonInfo;

    move-result-object v3

    .line 1070
    .restart local v3    # "reasonInfo":Landroid/telephony/ims/ImsReasonInfo;
    iget-object v4, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v4}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v4

    invoke-interface {v4, v3}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionTerminated(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 1071
    .end local v3    # "reasonInfo":Landroid/telephony/ims/ImsReasonInfo;
    goto :goto_0

    .line 1072
    :cond_8
    new-instance v3, Landroid/telephony/ims/ImsReasonInfo;

    iget-object v4, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v4, p1}, Lcom/google/ims/ImsCallSessionImpl;->access$1200(Lcom/google/ims/ImsCallSessionImpl;I)I

    move-result v4

    invoke-direct {v3, v4, p1}, Landroid/telephony/ims/ImsReasonInfo;-><init>(II)V

    .line 1073
    .restart local v3    # "reasonInfo":Landroid/telephony/ims/ImsReasonInfo;
    iget-object v4, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v4}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v4

    invoke-interface {v4, v3}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionTerminated(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 1076
    .end local v1    # "prevInternalState":Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;
    .end local v3    # "reasonInfo":Landroid/telephony/ims/ImsReasonInfo;
    :goto_0
    goto/16 :goto_1

    .line 1077
    :cond_9
    const-string v3, "mListener is null!!"

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1078
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v3}, Lcom/google/ims/ImsCallSessionImpl;->access$1800(Lcom/google/ims/ImsCallSessionImpl;)Lcom/google/ims/GoogleImsService;

    move-result-object v3

    invoke-virtual {v3}, Lcom/google/ims/GoogleImsService;->hasConferenceHost()Z

    move-result v3

    if-eqz v3, :cond_a

    .line 1079
    const-string v3, "onEnded() : Initial Merge not completed"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1080
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v1}, Lcom/google/ims/ImsCallSessionImpl;->access$1800(Lcom/google/ims/ImsCallSessionImpl;)Lcom/google/ims/GoogleImsService;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/ims/GoogleImsService;->getConferenceHost()Lcom/google/ims/ImsCallSessionImpl;

    move-result-object v1

    .line 1081
    .local v1, "host":Lcom/google/ims/ImsCallSessionImpl;
    new-instance v3, Landroid/telephony/ims/ImsReasonInfo;

    iget-object v4, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v4, p1}, Lcom/google/ims/ImsCallSessionImpl;->access$1200(Lcom/google/ims/ImsCallSessionImpl;I)I

    move-result v4

    const-string v5, ""

    invoke-direct {v3, v4, p1, v5}, Landroid/telephony/ims/ImsReasonInfo;-><init>(IILjava/lang/String;)V

    .line 1083
    .restart local v3    # "reasonInfo":Landroid/telephony/ims/ImsReasonInfo;
    invoke-static {v1}, Lcom/google/ims/ImsCallSessionImpl;->access$1900(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v4

    invoke-interface {v4, v3}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionMergeFailed(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 1086
    .end local v1    # "host":Lcom/google/ims/ImsCallSessionImpl;
    .end local v3    # "reasonInfo":Landroid/telephony/ims/ImsReasonInfo;
    :cond_a
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v1}, Lcom/google/ims/ImsCallSessionImpl;->access$500(Lcom/google/ims/ImsCallSessionImpl;)I

    move-result v1

    if-nez v1, :cond_b

    .line 1087
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    new-instance v3, Landroid/os/HandlerThread;

    const-string v4, "DelayedOnEnded"

    invoke-direct {v3, v4}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    invoke-static {v1, v3}, Lcom/google/ims/ImsCallSessionImpl;->access$2002(Lcom/google/ims/ImsCallSessionImpl;Landroid/os/HandlerThread;)Landroid/os/HandlerThread;

    .line 1088
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v1}, Lcom/google/ims/ImsCallSessionImpl;->access$2000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/os/HandlerThread;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/HandlerThread;->start()V

    .line 1089
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    new-instance v3, Lcom/google/ims/ImsCallSessionImpl$2$1;

    invoke-static {v1}, Lcom/google/ims/ImsCallSessionImpl;->access$2000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/os/HandlerThread;

    move-result-object v4

    invoke-virtual {v4}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v3, p0, v4}, Lcom/google/ims/ImsCallSessionImpl$2$1;-><init>(Lcom/google/ims/ImsCallSessionImpl$2;Landroid/os/Looper;)V

    invoke-static {v1, v3}, Lcom/google/ims/ImsCallSessionImpl;->access$2102(Lcom/google/ims/ImsCallSessionImpl;Landroid/os/Handler;)Landroid/os/Handler;

    .line 1108
    new-instance v1, Landroid/telephony/ims/ImsReasonInfo;

    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v3, p1}, Lcom/google/ims/ImsCallSessionImpl;->access$1200(Lcom/google/ims/ImsCallSessionImpl;I)I

    move-result v3

    invoke-direct {v1, v3, p1}, Landroid/telephony/ims/ImsReasonInfo;-><init>(II)V

    .line 1109
    .local v1, "reasonInfo":Landroid/telephony/ims/ImsReasonInfo;
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v3}, Lcom/google/ims/ImsCallSessionImpl;->access$2100(Lcom/google/ims/ImsCallSessionImpl;)Landroid/os/Handler;

    move-result-object v3

    const/16 v4, 0x66

    invoke-virtual {v3, v4, v1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v3

    .line 1110
    .local v3, "msg":Landroid/os/Message;
    iget-object v4, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v4}, Lcom/google/ims/ImsCallSessionImpl;->access$2100(Lcom/google/ims/ImsCallSessionImpl;)Landroid/os/Handler;

    move-result-object v4

    const-wide/16 v5, 0x12c

    invoke-virtual {v4, v3, v5, v6}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 1114
    .end local v1    # "reasonInfo":Landroid/telephony/ims/ImsReasonInfo;
    .end local v3    # "msg":Landroid/os/Message;
    :cond_b
    :goto_1
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-virtual {v1}, Lcom/google/ims/ImsCallSessionImpl;->isMultiparty()Z

    move-result v1

    const/4 v3, 0x0

    if-eqz v1, :cond_c

    .line 1115
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v1}, Lcom/google/ims/ImsCallSessionImpl;->access$1800(Lcom/google/ims/ImsCallSessionImpl;)Lcom/google/ims/GoogleImsService;

    move-result-object v1

    invoke-virtual {v1, v3}, Lcom/google/ims/GoogleImsService;->setConferenceHost(Lcom/google/ims/ImsCallSessionImpl;)V

    .line 1118
    :cond_c
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v1}, Lcom/google/ims/ImsCallSessionImpl;->access$1000(Lcom/google/ims/ImsCallSessionImpl;)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 1119
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v1}, Lcom/google/ims/ImsCallSessionImpl;->access$1800(Lcom/google/ims/ImsCallSessionImpl;)Lcom/google/ims/GoogleImsService;

    move-result-object v1

    iget-object v4, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v4}, Lcom/google/ims/ImsCallSessionImpl;->access$300(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v4

    invoke-interface {v4}, Lcom/sec/ims/volte2/IImsCallSession;->getPhoneId()I

    move-result v4

    invoke-virtual {v1, v4}, Lcom/google/ims/GoogleImsService;->enterEmergencyCallbackMode(I)V

    .line 1122
    :cond_d
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    const/16 v4, 0x8

    invoke-static {v1, v4}, Lcom/google/ims/ImsCallSessionImpl;->access$502(Lcom/google/ims/ImsCallSessionImpl;I)I

    .line 1123
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    const/4 v4, 0x0

    invoke-static {v1, v4}, Lcom/google/ims/ImsCallSessionImpl;->access$1002(Lcom/google/ims/ImsCallSessionImpl;Z)Z

    .line 1124
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v1}, Lcom/google/ims/ImsCallSessionImpl;->access$300(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v1

    if-eqz v1, :cond_e

    .line 1125
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v1}, Lcom/google/ims/ImsCallSessionImpl;->access$1400(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/internal/ims/volte2/VolteServiceModule;

    move-result-object v1

    iget-object v4, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v4}, Lcom/google/ims/ImsCallSessionImpl;->access$300(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v4

    invoke-interface {v4}, Lcom/sec/ims/volte2/IImsCallSession;->getPhoneId()I

    move-result v4

    iget-object v5, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v5}, Lcom/google/ims/ImsCallSessionImpl;->access$1300(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/ims/IRttEventListener;

    move-result-object v5

    invoke-virtual {v1, v4, v5}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->unregisterRttEventListener(ILcom/sec/ims/IRttEventListener;)V

    .line 1126
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v1, v3}, Lcom/google/ims/ImsCallSessionImpl;->access$302(Lcom/google/ims/ImsCallSessionImpl;Lcom/sec/ims/volte2/IImsCallSession;)Lcom/sec/ims/volte2/IImsCallSession;

    .line 1129
    :cond_e
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v1}, Lcom/google/ims/ImsCallSessionImpl;->access$2200(Lcom/google/ims/ImsCallSessionImpl;)Lcom/google/ims/ImsVideoCallProviderImpl;

    move-result-object v1

    if-eqz v1, :cond_f

    .line 1130
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v1}, Lcom/google/ims/ImsCallSessionImpl;->access$2200(Lcom/google/ims/ImsCallSessionImpl;)Lcom/google/ims/ImsVideoCallProviderImpl;

    move-result-object v1

    invoke-virtual {v1, v3}, Lcom/google/ims/ImsVideoCallProviderImpl;->setCallback(Lcom/android/ims/internal/IImsVideoCallCallback;)V

    .line 1132
    :cond_f
    return-void
.end method

.method public onEpdgStateChanged()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1483
    const-string v0, "ImsCallSessionImpl"

    const-string v1, "onEpdgStateChanged "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1484
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$400(Lcom/google/ims/ImsCallSessionImpl;)V

    .line 1485
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1486
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v0

    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-virtual {v1}, Lcom/google/ims/ImsCallSessionImpl;->getCallProfile()Landroid/telephony/ims/ImsCallProfile;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionUpdated(Landroid/telephony/ims/ImsCallProfile;)V

    .line 1488
    :cond_0
    return-void
.end method

.method public onError(ILjava/lang/String;I)V
    .locals 19
    .param p1, "error"    # I
    .param p2, "errorString"    # Ljava/lang/String;
    .param p3, "retryAfter"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1147
    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    iget-object v4, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v4}, Lcom/google/ims/ImsCallSessionImpl;->access$300(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v4

    const-string v5, "ImsCallSessionImpl"

    if-nez v4, :cond_0

    .line 1148
    const-string v4, "already ended!!"

    invoke-static {v5, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1149
    return-void

    .line 1151
    :cond_0
    iget-object v4, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v4}, Lcom/google/ims/ImsCallSessionImpl;->access$300(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v4

    invoke-interface {v4}, Lcom/sec/ims/volte2/IImsCallSession;->getPhoneId()I

    move-result v4

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v4

    .line 1152
    .local v4, "mno":Lcom/sec/internal/ims/util/Mno;
    iget-object v6, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v6}, Lcom/google/ims/ImsCallSessionImpl;->access$300(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v6

    invoke-interface {v6}, Lcom/sec/ims/volte2/IImsCallSession;->getCallProfile()Lcom/sec/ims/volte2/data/CallProfile;

    move-result-object v6

    .line 1153
    .local v6, "cp":Lcom/sec/ims/volte2/data/CallProfile;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "onError() : error = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " errorString = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " retryAfter = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " mState = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    .line 1154
    invoke-static {v8}, Lcom/google/ims/ImsCallSessionImpl;->access$500(Lcom/google/ims/ImsCallSessionImpl;)I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 1153
    invoke-static {v5, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1156
    iget-object v7, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v7}, Lcom/google/ims/ImsCallSessionImpl;->access$300(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v7

    invoke-interface {v7}, Lcom/sec/ims/volte2/IImsCallSession;->getMdecType()I

    move-result v7

    if-lez v7, :cond_1

    .line 1157
    iget-object v7, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v7}, Lcom/google/ims/ImsCallSessionImpl;->access$400(Lcom/google/ims/ImsCallSessionImpl;)V

    .line 1158
    iget-object v7, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v7}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v7

    if-eqz v7, :cond_1

    .line 1159
    iget-object v7, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v7}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v7

    iget-object v8, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-virtual {v8}, Lcom/google/ims/ImsCallSessionImpl;->getCallProfile()Landroid/telephony/ims/ImsCallProfile;

    move-result-object v8

    invoke-interface {v7, v8}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionUpdated(Landroid/telephony/ims/ImsCallProfile;)V

    .line 1162
    :cond_1
    iget-object v7, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v7}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v7

    const/16 v8, 0x451

    const/4 v9, 0x0

    if-eqz v7, :cond_1d

    .line 1163
    const/16 v7, 0x25b

    if-eqz v6, :cond_2

    if-ne v1, v7, :cond_2

    .line 1164
    const-string v10, "Outgoing Call Barred"

    invoke-virtual {v10, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_2

    .line 1165
    const-string v10, "onError: sending Outgoing Call Barred SS notification"

    invoke-static {v5, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1166
    const/4 v10, 0x5

    .line 1167
    .local v10, "code":I
    new-instance v18, Landroid/telephony/ims/ImsSuppServiceNotification;

    .line 1168
    invoke-virtual {v6}, Lcom/sec/ims/volte2/data/CallProfile;->getDirection()I

    move-result v12

    const/4 v14, 0x1

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    move-object/from16 v11, v18

    move v13, v10

    invoke-direct/range {v11 .. v17}, Landroid/telephony/ims/ImsSuppServiceNotification;-><init>(IIIILjava/lang/String;[Ljava/lang/String;)V

    .line 1169
    .local v11, "suppServiceNoti":Landroid/telephony/ims/ImsSuppServiceNotification;
    iget-object v12, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v12}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v12

    invoke-interface {v12, v11}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionSuppServiceReceived(Landroid/telephony/ims/ImsSuppServiceNotification;)V

    .line 1172
    .end local v10    # "code":I
    .end local v11    # "suppServiceNoti":Landroid/telephony/ims/ImsSuppServiceNotification;
    :cond_2
    iget-object v10, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v10}, Lcom/google/ims/ImsCallSessionImpl;->access$500(Lcom/google/ims/ImsCallSessionImpl;)I

    move-result v10

    const/4 v13, 0x2

    if-ge v10, v13, :cond_d

    .line 1173
    if-eqz v6, :cond_4

    invoke-virtual {v6}, Lcom/sec/ims/volte2/data/CallProfile;->isMTCall()Z

    move-result v7

    if-eqz v7, :cond_4

    .line 1174
    iget-object v5, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v5}, Lcom/google/ims/ImsCallSessionImpl;->access$300(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v5

    invoke-interface {v5}, Lcom/sec/ims/volte2/IImsCallSession;->getMdecType()I

    move-result v5

    if-ne v5, v13, :cond_3

    invoke-virtual {v6}, Lcom/sec/ims/volte2/data/CallProfile;->isPullCall()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 1175
    iget-object v5, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v5, v13, v1, v2}, Lcom/google/ims/ImsCallSessionImpl;->access$2300(Lcom/google/ims/ImsCallSessionImpl;IILjava/lang/String;)Landroid/telephony/ims/ImsReasonInfo;

    move-result-object v5

    .line 1176
    .local v5, "reasonInfo":Landroid/telephony/ims/ImsReasonInfo;
    iget-object v7, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v7}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v7

    invoke-interface {v7, v5}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionInitiatedFailed(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 1177
    .end local v5    # "reasonInfo":Landroid/telephony/ims/ImsReasonInfo;
    goto/16 :goto_0

    .line 1178
    :cond_3
    new-instance v5, Landroid/telephony/ims/ImsReasonInfo;

    iget-object v7, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v7, v1}, Lcom/google/ims/ImsCallSessionImpl;->access$1200(Lcom/google/ims/ImsCallSessionImpl;I)I

    move-result v7

    invoke-direct {v5, v7, v1}, Landroid/telephony/ims/ImsReasonInfo;-><init>(II)V

    .line 1179
    .restart local v5    # "reasonInfo":Landroid/telephony/ims/ImsReasonInfo;
    iget-object v7, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v7}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v7

    invoke-interface {v7, v5}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionTerminated(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 1180
    .end local v5    # "reasonInfo":Landroid/telephony/ims/ImsReasonInfo;
    goto/16 :goto_0

    .line 1181
    :cond_4
    if-eqz v6, :cond_8

    invoke-virtual {v6}, Lcom/sec/ims/volte2/data/CallProfile;->isMOCall()Z

    move-result v7

    if-eqz v7, :cond_8

    iget-object v7, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    .line 1182
    invoke-static {v7}, Lcom/google/ims/ImsCallSessionImpl;->access$1400(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/internal/ims/volte2/VolteServiceModule;

    move-result-object v7

    iget-object v8, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v8}, Lcom/google/ims/ImsCallSessionImpl;->access$300(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v8

    invoke-interface {v8}, Lcom/sec/ims/volte2/IImsCallSession;->getPhoneId()I

    move-result v8

    invoke-virtual {v6}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v10

    new-instance v14, Lcom/sec/ims/util/SipError;

    invoke-direct {v14, v1, v2}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    invoke-virtual {v7, v8, v10, v14, v3}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->isVolteRetryRequired(IILcom/sec/ims/util/SipError;I)Z

    move-result v7

    if-eqz v7, :cond_8

    .line 1183
    new-instance v7, Landroid/telephony/ims/ImsReasonInfo;

    const/16 v8, 0x93

    invoke-direct {v7, v8, v1}, Landroid/telephony/ims/ImsReasonInfo;-><init>(II)V

    .line 1185
    .local v7, "reasonInfo":Landroid/telephony/ims/ImsReasonInfo;
    sget-object v8, Lcom/sec/internal/ims/util/Mno;->KDDI:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v8, :cond_7

    .line 1186
    invoke-static {}, Lcom/google/ims/ImsCallSessionImpl;->access$2400()I

    move-result v8

    add-int/2addr v8, v3

    invoke-static {v8}, Lcom/google/ims/ImsCallSessionImpl;->access$2402(I)I

    .line 1187
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "onError() : retryAfter value : "

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, ", mEventCallRetryCounter : "

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1188
    invoke-static {}, Lcom/google/ims/ImsCallSessionImpl;->access$2500()I

    move-result v10

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " ,mEventCallRetryTotalTimer : "

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/google/ims/ImsCallSessionImpl;->access$2400()I

    move-result v10

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 1187
    invoke-static {v5, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1189
    iget-object v8, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    new-instance v10, Landroid/os/HandlerThread;

    invoke-direct {v10, v5}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    invoke-static {v8, v10}, Lcom/google/ims/ImsCallSessionImpl;->access$2002(Lcom/google/ims/ImsCallSessionImpl;Landroid/os/HandlerThread;)Landroid/os/HandlerThread;

    .line 1190
    iget-object v8, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v8}, Lcom/google/ims/ImsCallSessionImpl;->access$2000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/os/HandlerThread;

    move-result-object v8

    invoke-virtual {v8}, Landroid/os/HandlerThread;->start()V

    .line 1191
    iget-object v8, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    new-instance v10, Lcom/google/ims/ImsCallSessionImpl$2$2;

    invoke-static {v8}, Lcom/google/ims/ImsCallSessionImpl;->access$2000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/os/HandlerThread;

    move-result-object v13

    invoke-virtual {v13}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v13

    invoke-direct {v10, v0, v13}, Lcom/google/ims/ImsCallSessionImpl$2$2;-><init>(Lcom/google/ims/ImsCallSessionImpl$2;Landroid/os/Looper;)V

    invoke-static {v8, v10}, Lcom/google/ims/ImsCallSessionImpl;->access$2102(Lcom/google/ims/ImsCallSessionImpl;Landroid/os/Handler;)Landroid/os/Handler;

    .line 1211
    const-wide/16 v13, 0x3e8

    if-lez v3, :cond_5

    .line 1212
    iget-object v8, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v8}, Lcom/google/ims/ImsCallSessionImpl;->access$2100(Lcom/google/ims/ImsCallSessionImpl;)Landroid/os/Handler;

    move-result-object v8

    const/16 v10, 0x65

    invoke-virtual {v8, v10, v7}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v8

    .line 1213
    .local v8, "msg":Landroid/os/Message;
    iget-object v10, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v10}, Lcom/google/ims/ImsCallSessionImpl;->access$2100(Lcom/google/ims/ImsCallSessionImpl;)Landroid/os/Handler;

    move-result-object v10

    int-to-long v11, v3

    mul-long/2addr v11, v13

    invoke-virtual {v10, v8, v11, v12}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 1215
    .end local v8    # "msg":Landroid/os/Message;
    :cond_5
    invoke-static {}, Lcom/google/ims/ImsCallSessionImpl;->access$2508()I

    .line 1216
    if-lez v3, :cond_6

    invoke-static {}, Lcom/google/ims/ImsCallSessionImpl;->access$2500()I

    move-result v8

    const/4 v10, 0x5

    if-ge v8, v10, :cond_6

    invoke-static {}, Lcom/google/ims/ImsCallSessionImpl;->access$2400()I

    move-result v8

    const/16 v10, 0x2d

    if-ge v8, v10, :cond_6

    .line 1217
    const-string v8, "onError: Going to call Retry for SIP Error"

    invoke-static {v5, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1219
    iget-object v5, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v5}, Lcom/google/ims/ImsCallSessionImpl;->access$2100(Lcom/google/ims/ImsCallSessionImpl;)Landroid/os/Handler;

    move-result-object v5

    const/16 v8, 0x64

    invoke-virtual {v5, v8, v7}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v5

    .line 1220
    .local v5, "msg":Landroid/os/Message;
    iget-object v8, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v8}, Lcom/google/ims/ImsCallSessionImpl;->access$2100(Lcom/google/ims/ImsCallSessionImpl;)Landroid/os/Handler;

    move-result-object v8

    int-to-long v9, v3

    mul-long/2addr v9, v13

    invoke-virtual {v8, v5, v9, v10}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 1221
    return-void

    .line 1223
    .end local v5    # "msg":Landroid/os/Message;
    :cond_6
    const/4 v5, 0x0

    invoke-static {v5}, Lcom/google/ims/ImsCallSessionImpl;->access$2502(I)I

    .line 1224
    invoke-static {v5}, Lcom/google/ims/ImsCallSessionImpl;->access$2402(I)I

    .line 1225
    iget-object v5, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v5}, Lcom/google/ims/ImsCallSessionImpl;->access$2000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/os/HandlerThread;

    move-result-object v5

    invoke-virtual {v5}, Landroid/os/HandlerThread;->quit()Z

    .line 1226
    new-instance v5, Landroid/telephony/ims/ImsReasonInfo;

    iget-object v8, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v8, v1}, Lcom/google/ims/ImsCallSessionImpl;->access$1200(Lcom/google/ims/ImsCallSessionImpl;I)I

    move-result v8

    invoke-direct {v5, v8, v1, v2}, Landroid/telephony/ims/ImsReasonInfo;-><init>(IILjava/lang/String;)V

    move-object v7, v5

    .line 1228
    :cond_7
    iget-object v5, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v5}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v5

    invoke-interface {v5, v7}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionInitiatedFailed(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 1229
    .end local v7    # "reasonInfo":Landroid/telephony/ims/ImsReasonInfo;
    goto/16 :goto_0

    :cond_8
    iget-object v7, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v7}, Lcom/google/ims/ImsCallSessionImpl;->access$300(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v7

    invoke-interface {v7}, Lcom/sec/ims/volte2/IImsCallSession;->getMdecType()I

    move-result v7

    if-ne v7, v13, :cond_9

    .line 1230
    iget-object v5, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v5, v13, v1, v2}, Lcom/google/ims/ImsCallSessionImpl;->access$2300(Lcom/google/ims/ImsCallSessionImpl;IILjava/lang/String;)Landroid/telephony/ims/ImsReasonInfo;

    move-result-object v5

    .line 1231
    .local v5, "reasonInfo":Landroid/telephony/ims/ImsReasonInfo;
    iget-object v7, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v7}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v7

    invoke-interface {v7, v5}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionInitiatedFailed(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 1232
    .end local v5    # "reasonInfo":Landroid/telephony/ims/ImsReasonInfo;
    goto :goto_0

    :cond_9
    const/16 v7, 0x17e

    const/16 v8, 0x17d

    if-eqz v6, :cond_a

    invoke-virtual {v6}, Lcom/sec/ims/volte2/data/CallProfile;->hasCSFBError()Z

    move-result v10

    if-eqz v10, :cond_a

    if-eq v1, v8, :cond_a

    if-eq v1, v7, :cond_a

    .line 1234
    new-instance v5, Landroid/telephony/ims/ImsReasonInfo;

    const/16 v7, 0x92

    invoke-direct {v5, v7, v1, v2}, Landroid/telephony/ims/ImsReasonInfo;-><init>(IILjava/lang/String;)V

    .line 1237
    .restart local v5    # "reasonInfo":Landroid/telephony/ims/ImsReasonInfo;
    iget-object v7, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v7}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v7

    invoke-interface {v7, v5}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionInitiatedFailed(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 1238
    .end local v5    # "reasonInfo":Landroid/telephony/ims/ImsReasonInfo;
    goto :goto_0

    .line 1239
    :cond_a
    new-instance v10, Landroid/telephony/ims/ImsReasonInfo;

    iget-object v11, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    .line 1240
    invoke-static {v11, v1}, Lcom/google/ims/ImsCallSessionImpl;->access$1200(Lcom/google/ims/ImsCallSessionImpl;I)I

    move-result v11

    invoke-direct {v10, v11, v1, v2}, Landroid/telephony/ims/ImsReasonInfo;-><init>(IILjava/lang/String;)V

    .line 1242
    .local v10, "reasonInfo":Landroid/telephony/ims/ImsReasonInfo;
    if-eq v1, v8, :cond_b

    if-ne v1, v7, :cond_c

    .line 1244
    :cond_b
    iput v1, v10, Landroid/telephony/ims/ImsReasonInfo;->mExtraCode:I

    .line 1245
    invoke-static/range {p2 .. p2}, Lcom/google/ims/internal/DataTypeConvertor;->convertUrnToEccCat(Ljava/lang/String;)I

    move-result v7

    .line 1246
    .local v7, "eccCat":I
    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v10, Landroid/telephony/ims/ImsReasonInfo;->mExtraMessage:Ljava/lang/String;

    .line 1247
    const/16 v8, 0xfe

    if-ne v7, v8, :cond_c

    .line 1248
    iget-object v8, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v8}, Lcom/google/ims/ImsCallSessionImpl;->access$1800(Lcom/google/ims/ImsCallSessionImpl;)Lcom/google/ims/GoogleImsService;

    move-result-object v8

    invoke-virtual {v8, v2}, Lcom/google/ims/GoogleImsService;->setServiceUrn(Ljava/lang/String;)V

    .line 1249
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "onError: Set GoogleImsService mServiceUrn: "

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1252
    .end local v7    # "eccCat":I
    :cond_c
    iget-object v5, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v5}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v5

    invoke-interface {v5, v10}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionInitiatedFailed(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 1254
    .end local v10    # "reasonInfo":Landroid/telephony/ims/ImsReasonInfo;
    :goto_0
    iget-object v5, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    const/16 v7, 0x8

    invoke-static {v5, v7}, Lcom/google/ims/ImsCallSessionImpl;->access$502(Lcom/google/ims/ImsCallSessionImpl;I)I

    .line 1255
    iget-object v5, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v5}, Lcom/google/ims/ImsCallSessionImpl;->access$300(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v5

    if-eqz v5, :cond_1e

    .line 1256
    iget-object v5, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v5}, Lcom/google/ims/ImsCallSessionImpl;->access$1400(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/internal/ims/volte2/VolteServiceModule;

    move-result-object v5

    iget-object v7, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v7}, Lcom/google/ims/ImsCallSessionImpl;->access$300(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v7

    invoke-interface {v7}, Lcom/sec/ims/volte2/IImsCallSession;->getPhoneId()I

    move-result v7

    iget-object v8, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v8}, Lcom/google/ims/ImsCallSessionImpl;->access$1300(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/ims/IRttEventListener;

    move-result-object v8

    invoke-virtual {v5, v7, v8}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->unregisterRttEventListener(ILcom/sec/ims/IRttEventListener;)V

    .line 1257
    iget-object v5, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v5, v9}, Lcom/google/ims/ImsCallSessionImpl;->access$302(Lcom/google/ims/ImsCallSessionImpl;Lcom/sec/ims/volte2/IImsCallSession;)Lcom/sec/ims/volte2/IImsCallSession;

    goto/16 :goto_3

    .line 1260
    :cond_d
    new-instance v5, Landroid/telephony/ims/ImsReasonInfo;

    iget-object v10, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v10, v1}, Lcom/google/ims/ImsCallSessionImpl;->access$1200(Lcom/google/ims/ImsCallSessionImpl;I)I

    move-result v10

    invoke-direct {v5, v10, v1, v2}, Landroid/telephony/ims/ImsReasonInfo;-><init>(IILjava/lang/String;)V

    .line 1261
    .restart local v5    # "reasonInfo":Landroid/telephony/ims/ImsReasonInfo;
    const/16 v10, 0x457

    if-ne v1, v10, :cond_e

    .line 1262
    iget-object v7, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v7}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v7

    invoke-interface {v7, v5}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionHoldFailed(Landroid/telephony/ims/ImsReasonInfo;)V

    goto/16 :goto_2

    .line 1263
    :cond_e
    const/16 v10, 0x458

    if-ne v1, v10, :cond_f

    .line 1264
    iget-object v7, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v7}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v7

    invoke-interface {v7, v5}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionResumeFailed(Landroid/telephony/ims/ImsReasonInfo;)V

    goto/16 :goto_2

    .line 1265
    :cond_f
    const/16 v10, 0x45f

    if-ne v1, v10, :cond_10

    .line 1266
    iget-object v7, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v7}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v7

    invoke-interface {v7, v5}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionTransferFailed(Landroid/telephony/ims/ImsReasonInfo;)V

    goto/16 :goto_2

    .line 1267
    :cond_10
    const/16 v10, 0x45e

    if-ne v1, v10, :cond_11

    .line 1268
    iget-object v7, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v7}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v7

    invoke-interface {v7}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionTransferred()V

    goto/16 :goto_2

    .line 1269
    :cond_11
    const/16 v10, 0x461

    if-ne v1, v10, :cond_12

    .line 1270
    iget-object v7, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v7}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v7

    invoke-interface {v7, v5}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionCancelTransferFailed(Landroid/telephony/ims/ImsReasonInfo;)V

    goto/16 :goto_2

    .line 1271
    :cond_12
    const/16 v10, 0x460

    if-ne v1, v10, :cond_13

    .line 1272
    iget-object v7, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v7}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v7

    invoke-interface {v7}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionCancelTransferred()V

    goto/16 :goto_2

    .line 1273
    :cond_13
    if-ne v1, v8, :cond_14

    .line 1274
    iget-object v7, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v7}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v7

    invoke-interface {v7, v5}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionMergeFailed(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 1275
    return-void

    .line 1276
    :cond_14
    const/16 v8, 0x452

    if-ne v1, v8, :cond_15

    .line 1278
    return-void

    .line 1280
    :cond_15
    iget-object v8, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v8}, Lcom/google/ims/ImsCallSessionImpl;->access$300(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v8

    invoke-interface {v8}, Lcom/sec/ims/volte2/IImsCallSession;->getMdecType()I

    move-result v8

    const/4 v10, 0x1

    if-eq v8, v10, :cond_16

    iget-object v8, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    .line 1281
    invoke-static {v8}, Lcom/google/ims/ImsCallSessionImpl;->access$300(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v8

    invoke-interface {v8}, Lcom/sec/ims/volte2/IImsCallSession;->getMdecType()I

    move-result v8

    if-ne v8, v13, :cond_18

    .line 1282
    :cond_16
    iget-object v8, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v8}, Lcom/google/ims/ImsCallSessionImpl;->access$500(Lcom/google/ims/ImsCallSessionImpl;)I

    move-result v8

    const/4 v11, 0x3

    if-eq v8, v11, :cond_17

    iget-object v8, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    .line 1283
    invoke-static {v8}, Lcom/google/ims/ImsCallSessionImpl;->access$500(Lcom/google/ims/ImsCallSessionImpl;)I

    move-result v8

    const/4 v11, 0x4

    if-ne v8, v11, :cond_18

    .line 1284
    :cond_17
    iget-object v8, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v8}, Lcom/google/ims/ImsCallSessionImpl;->access$300(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v11

    invoke-interface {v11}, Lcom/sec/ims/volte2/IImsCallSession;->getMdecType()I

    move-result v11

    invoke-static {v8, v11, v1}, Lcom/google/ims/ImsCallSessionImpl;->access$1700(Lcom/google/ims/ImsCallSessionImpl;II)Landroid/telephony/ims/ImsReasonInfo;

    move-result-object v5

    .line 1288
    :cond_18
    iget-object v8, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v8}, Lcom/google/ims/ImsCallSessionImpl;->access$300(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v8

    invoke-interface {v8}, Lcom/sec/ims/volte2/IImsCallSession;->getMdecType()I

    move-result v8

    if-ne v8, v10, :cond_19

    iget-object v8, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v8}, Lcom/google/ims/ImsCallSessionImpl;->access$500(Lcom/google/ims/ImsCallSessionImpl;)I

    move-result v8

    if-ne v8, v13, :cond_19

    const/16 v8, 0xc8

    if-eq v1, v8, :cond_19

    const/16 v8, 0xd2

    if-eq v1, v8, :cond_19

    if-eq v1, v7, :cond_19

    .line 1290
    iget-object v7, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v7}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v7

    invoke-interface {v7, v5}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionInitiatedFailed(Landroid/telephony/ims/ImsReasonInfo;)V

    goto :goto_1

    .line 1291
    :cond_19
    iget-object v8, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v8}, Lcom/google/ims/ImsCallSessionImpl;->access$300(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v8

    invoke-interface {v8}, Lcom/sec/ims/volte2/IImsCallSession;->getMdecType()I

    move-result v8

    if-ne v8, v13, :cond_1a

    if-eqz v6, :cond_1a

    .line 1292
    invoke-virtual {v6}, Lcom/sec/ims/volte2/data/CallProfile;->isPullCall()Z

    move-result v8

    if-eqz v8, :cond_1a

    if-ne v1, v7, :cond_1a

    .line 1293
    iget-object v7, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v7}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v7

    invoke-interface {v7, v5}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionInitiatedFailed(Landroid/telephony/ims/ImsReasonInfo;)V

    goto :goto_1

    .line 1295
    :cond_1a
    iget-object v7, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v7}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v7

    invoke-interface {v7, v5}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionTerminated(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 1297
    :goto_1
    iget-object v7, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    const/16 v8, 0x8

    invoke-static {v7, v8}, Lcom/google/ims/ImsCallSessionImpl;->access$502(Lcom/google/ims/ImsCallSessionImpl;I)I

    .line 1298
    iget-object v7, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v7}, Lcom/google/ims/ImsCallSessionImpl;->access$1000(Lcom/google/ims/ImsCallSessionImpl;)Z

    move-result v7

    if-eqz v7, :cond_1b

    .line 1299
    iget-object v7, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v7}, Lcom/google/ims/ImsCallSessionImpl;->access$1800(Lcom/google/ims/ImsCallSessionImpl;)Lcom/google/ims/GoogleImsService;

    move-result-object v7

    iget-object v8, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v8}, Lcom/google/ims/ImsCallSessionImpl;->access$300(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v8

    invoke-interface {v8}, Lcom/sec/ims/volte2/IImsCallSession;->getPhoneId()I

    move-result v8

    invoke-virtual {v7, v8}, Lcom/google/ims/GoogleImsService;->enterEmergencyCallbackMode(I)V

    .line 1300
    iget-object v7, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    const/4 v8, 0x0

    invoke-static {v7, v8}, Lcom/google/ims/ImsCallSessionImpl;->access$1002(Lcom/google/ims/ImsCallSessionImpl;Z)Z

    .line 1302
    :cond_1b
    iget-object v7, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v7}, Lcom/google/ims/ImsCallSessionImpl;->access$300(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v7

    if-eqz v7, :cond_1c

    .line 1303
    iget-object v7, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v7}, Lcom/google/ims/ImsCallSessionImpl;->access$1400(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/internal/ims/volte2/VolteServiceModule;

    move-result-object v7

    iget-object v8, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v8}, Lcom/google/ims/ImsCallSessionImpl;->access$300(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v8

    invoke-interface {v8}, Lcom/sec/ims/volte2/IImsCallSession;->getPhoneId()I

    move-result v8

    iget-object v10, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v10}, Lcom/google/ims/ImsCallSessionImpl;->access$1300(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/ims/IRttEventListener;

    move-result-object v10

    invoke-virtual {v7, v8, v10}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->unregisterRttEventListener(ILcom/sec/ims/IRttEventListener;)V

    .line 1304
    iget-object v7, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v7, v9}, Lcom/google/ims/ImsCallSessionImpl;->access$302(Lcom/google/ims/ImsCallSessionImpl;Lcom/sec/ims/volte2/IImsCallSession;)Lcom/sec/ims/volte2/IImsCallSession;

    .line 1307
    .end local v5    # "reasonInfo":Landroid/telephony/ims/ImsReasonInfo;
    :cond_1c
    :goto_2
    goto :goto_3

    .line 1308
    :cond_1d
    iget-object v5, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v5}, Lcom/google/ims/ImsCallSessionImpl;->access$1800(Lcom/google/ims/ImsCallSessionImpl;)Lcom/google/ims/GoogleImsService;

    move-result-object v5

    invoke-virtual {v5}, Lcom/google/ims/GoogleImsService;->hasConferenceHost()Z

    move-result v5

    if-eqz v5, :cond_1e

    .line 1309
    iget-object v5, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v5}, Lcom/google/ims/ImsCallSessionImpl;->access$1800(Lcom/google/ims/ImsCallSessionImpl;)Lcom/google/ims/GoogleImsService;

    move-result-object v5

    invoke-virtual {v5}, Lcom/google/ims/GoogleImsService;->getConferenceHost()Lcom/google/ims/ImsCallSessionImpl;

    move-result-object v5

    .line 1310
    .local v5, "host":Lcom/google/ims/ImsCallSessionImpl;
    new-instance v7, Landroid/telephony/ims/ImsReasonInfo;

    iget-object v10, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    .line 1311
    invoke-static {v10, v1}, Lcom/google/ims/ImsCallSessionImpl;->access$1200(Lcom/google/ims/ImsCallSessionImpl;I)I

    move-result v10

    invoke-direct {v7, v10, v1, v2}, Landroid/telephony/ims/ImsReasonInfo;-><init>(IILjava/lang/String;)V

    .line 1312
    .local v7, "reasonInfo":Landroid/telephony/ims/ImsReasonInfo;
    invoke-static {v5}, Lcom/google/ims/ImsCallSessionImpl;->access$1900(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v10

    invoke-interface {v10, v7}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionMergeFailed(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 1313
    iget-object v10, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v10}, Lcom/google/ims/ImsCallSessionImpl;->access$1800(Lcom/google/ims/ImsCallSessionImpl;)Lcom/google/ims/GoogleImsService;

    move-result-object v10

    invoke-virtual {v10}, Lcom/google/ims/GoogleImsService;->isInitialMerge()Z

    move-result v10

    if-eqz v10, :cond_1e

    if-ne v1, v8, :cond_1e

    .line 1314
    invoke-static {v5}, Lcom/google/ims/ImsCallSessionImpl;->access$1900(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v8

    invoke-interface {v8, v7}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionTerminated(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 1318
    .end local v5    # "host":Lcom/google/ims/ImsCallSessionImpl;
    .end local v7    # "reasonInfo":Landroid/telephony/ims/ImsReasonInfo;
    :cond_1e
    :goto_3
    if-eqz v6, :cond_1f

    invoke-virtual {v6}, Lcom/sec/ims/volte2/data/CallProfile;->isConferenceCall()Z

    move-result v5

    if-eqz v5, :cond_1f

    .line 1319
    iget-object v5, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v5}, Lcom/google/ims/ImsCallSessionImpl;->access$1800(Lcom/google/ims/ImsCallSessionImpl;)Lcom/google/ims/GoogleImsService;

    move-result-object v5

    invoke-virtual {v5, v9}, Lcom/google/ims/GoogleImsService;->setConferenceHost(Lcom/google/ims/ImsCallSessionImpl;)V

    .line 1321
    :cond_1f
    return-void
.end method

.method public onEstablished(I)V
    .locals 5
    .param p1, "callType"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 919
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    const/4 v1, 0x4

    invoke-static {v0, v1}, Lcom/google/ims/ImsCallSessionImpl;->access$502(Lcom/google/ims/ImsCallSessionImpl;I)I

    .line 920
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$300(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/ims/volte2/IImsCallSession;->getPhoneId()I

    move-result v0

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 921
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v1}, Lcom/google/ims/ImsCallSessionImpl;->access$800(Lcom/google/ims/ImsCallSessionImpl;)Z

    move-result v1

    const-string v2, "ImsCallSessionImpl"

    if-eqz v1, :cond_1

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_0

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->USCC:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_0

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->SPRINT:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_1

    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v1}, Lcom/google/ims/ImsCallSessionImpl;->access$900(Lcom/google/ims/ImsCallSessionImpl;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 922
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ECBM for "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 923
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    const/4 v3, 0x1

    invoke-static {v1, v3}, Lcom/google/ims/ImsCallSessionImpl;->access$1002(Lcom/google/ims/ImsCallSessionImpl;Z)Z

    .line 926
    :cond_1
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v1}, Lcom/google/ims/ImsCallSessionImpl;->access$400(Lcom/google/ims/ImsCallSessionImpl;)V

    .line 927
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v1}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 928
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v1}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v1

    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-virtual {v3}, Lcom/google/ims/ImsCallSessionImpl;->getCallProfile()Landroid/telephony/ims/ImsCallProfile;

    move-result-object v3

    invoke-interface {v1, v3}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionInitiated(Landroid/telephony/ims/ImsCallProfile;)V

    .line 930
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v1}, Lcom/google/ims/ImsCallSessionImpl;->access$300(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v3

    invoke-interface {v3}, Lcom/sec/ims/volte2/IImsCallSession;->getPhoneId()I

    move-result v3

    invoke-static {v1, v3, p1}, Lcom/google/ims/ImsCallSessionImpl;->access$1100(Lcom/google/ims/ImsCallSessionImpl;II)I

    move-result v1

    .line 931
    .local v1, "ttyModeFromCallType":I
    if-eqz v1, :cond_2

    .line 932
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "call established with "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", notify ttymode="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 933
    iget-object v2, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v2}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v2

    invoke-interface {v2, v1}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionTtyModeReceived(I)V

    .line 936
    .end local v1    # "ttyModeFromCallType":I
    :cond_2
    return-void
.end method

.method public onFailure(I)V
    .locals 3
    .param p1, "reason"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 940
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onFailure() : reason = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ImsCallSessionImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 942
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$300(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v0

    if-nez v0, :cond_0

    .line 943
    const-string v0, "already ended!!"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 944
    return-void

    .line 947
    :cond_0
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 948
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$500(Lcom/google/ims/ImsCallSessionImpl;)I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_1

    .line 949
    new-instance v0, Landroid/telephony/ims/ImsReasonInfo;

    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v1, p1}, Lcom/google/ims/ImsCallSessionImpl;->access$1200(Lcom/google/ims/ImsCallSessionImpl;I)I

    move-result v1

    invoke-direct {v0, v1, p1}, Landroid/telephony/ims/ImsReasonInfo;-><init>(II)V

    .line 950
    .local v0, "reasonInfo":Landroid/telephony/ims/ImsReasonInfo;
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v1}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v1

    invoke-interface {v1, v0}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionInitiatedFailed(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 951
    .end local v0    # "reasonInfo":Landroid/telephony/ims/ImsReasonInfo;
    goto :goto_0

    .line 952
    :cond_1
    new-instance v0, Landroid/telephony/ims/ImsReasonInfo;

    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v1, p1}, Lcom/google/ims/ImsCallSessionImpl;->access$1200(Lcom/google/ims/ImsCallSessionImpl;I)I

    move-result v1

    invoke-direct {v0, v1, p1}, Landroid/telephony/ims/ImsReasonInfo;-><init>(II)V

    .line 953
    .restart local v0    # "reasonInfo":Landroid/telephony/ims/ImsReasonInfo;
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v1}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v1

    invoke-interface {v1, v0}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionTerminated(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 955
    .end local v0    # "reasonInfo":Landroid/telephony/ims/ImsReasonInfo;
    :goto_0
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$300(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 956
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$1400(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/internal/ims/volte2/VolteServiceModule;

    move-result-object v0

    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v1}, Lcom/google/ims/ImsCallSessionImpl;->access$300(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v1

    invoke-interface {v1}, Lcom/sec/ims/volte2/IImsCallSession;->getPhoneId()I

    move-result v1

    iget-object v2, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v2}, Lcom/google/ims/ImsCallSessionImpl;->access$1300(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/ims/IRttEventListener;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->unregisterRttEventListener(ILcom/sec/ims/IRttEventListener;)V

    .line 957
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/google/ims/ImsCallSessionImpl;->access$302(Lcom/google/ims/ImsCallSessionImpl;Lcom/sec/ims/volte2/IImsCallSession;)Lcom/sec/ims/volte2/IImsCallSession;

    .line 960
    :cond_2
    return-void
.end method

.method public onForwarded()V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1006
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$400(Lcom/google/ims/ImsCallSessionImpl;)V

    .line 1007
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1008
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$300(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/ims/volte2/IImsCallSession;->getCallProfile()Lcom/sec/ims/volte2/data/CallProfile;

    move-result-object v0

    .line 1009
    .local v0, "cp":Lcom/sec/ims/volte2/data/CallProfile;
    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getDirection()I

    move-result v8

    .line 1010
    .local v8, "callDirection":I
    const/4 v1, 0x0

    .line 1011
    .local v1, "code":I
    if-nez v8, :cond_0

    .line 1012
    const/4 v9, 0x2

    .line 1013
    .end local v1    # "code":I
    .local v9, "code":I
    new-instance v10, Landroid/telephony/ims/ImsSuppServiceNotification;

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v1, v10

    move v2, v8

    move v3, v9

    invoke-direct/range {v1 .. v7}, Landroid/telephony/ims/ImsSuppServiceNotification;-><init>(IIIILjava/lang/String;[Ljava/lang/String;)V

    .line 1015
    .local v1, "suppServiceNoti":Landroid/telephony/ims/ImsSuppServiceNotification;
    iget-object v2, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v2}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v2

    invoke-interface {v2, v1}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionSuppServiceReceived(Landroid/telephony/ims/ImsSuppServiceNotification;)V

    move v1, v9

    .line 1017
    .end local v9    # "code":I
    .local v1, "code":I
    :cond_0
    iget-object v2, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v2}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v2

    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-virtual {v3}, Lcom/google/ims/ImsCallSessionImpl;->getCallProfile()Landroid/telephony/ims/ImsCallProfile;

    move-result-object v3

    invoke-interface {v2, v3}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionUpdated(Landroid/telephony/ims/ImsCallProfile;)V

    .line 1019
    .end local v0    # "cp":Lcom/sec/ims/volte2/data/CallProfile;
    .end local v1    # "code":I
    .end local v8    # "callDirection":I
    :cond_1
    return-void
.end method

.method public onHeld(ZZ)V
    .locals 2
    .param p1, "initiator"    # Z
    .param p2, "localHoldTone"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 979
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$400(Lcom/google/ims/ImsCallSessionImpl;)V

    .line 980
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0, p2}, Lcom/google/ims/ImsCallSessionImpl;->access$1500(Lcom/google/ims/ImsCallSessionImpl;Z)V

    .line 981
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 982
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v0

    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-virtual {v1}, Lcom/google/ims/ImsCallSessionImpl;->getCallProfile()Landroid/telephony/ims/ImsCallProfile;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionUpdated(Landroid/telephony/ims/ImsCallProfile;)V

    .line 983
    if-eqz p1, :cond_0

    .line 984
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v0

    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-virtual {v1}, Lcom/google/ims/ImsCallSessionImpl;->getCallProfile()Landroid/telephony/ims/ImsCallProfile;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionHeld(Landroid/telephony/ims/ImsCallProfile;)V

    goto :goto_0

    .line 986
    :cond_0
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v0

    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-virtual {v1}, Lcom/google/ims/ImsCallSessionImpl;->getCallProfile()Landroid/telephony/ims/ImsCallProfile;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionHoldReceived(Landroid/telephony/ims/ImsCallProfile;)V

    .line 989
    :cond_1
    :goto_0
    return-void
.end method

.method public onParticipantAdded(I)V
    .locals 9
    .param p1, "addedSessionId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1368
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$1800(Lcom/google/ims/ImsCallSessionImpl;)Lcom/google/ims/GoogleImsService;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/google/ims/GoogleImsService;->getCallSession(I)Lcom/google/ims/ImsCallSessionImpl;

    move-result-object v0

    .line 1369
    .local v0, "participant":Lcom/google/ims/ImsCallSessionImpl;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Participant #"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " Added "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ImsCallSessionImpl"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1371
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v1}, Lcom/google/ims/ImsCallSessionImpl;->access$1800(Lcom/google/ims/ImsCallSessionImpl;)Lcom/google/ims/GoogleImsService;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/ims/GoogleImsService;->hasConferenceHost()Z

    move-result v1

    if-eqz v1, :cond_5

    if-eqz v0, :cond_5

    .line 1372
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v1}, Lcom/google/ims/ImsCallSessionImpl;->access$1800(Lcom/google/ims/ImsCallSessionImpl;)Lcom/google/ims/GoogleImsService;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/ims/GoogleImsService;->getConferenceHost()Lcom/google/ims/ImsCallSessionImpl;

    move-result-object v1

    .line 1374
    .local v1, "host":Lcom/google/ims/ImsCallSessionImpl;
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v3}, Lcom/google/ims/ImsCallSessionImpl;->access$1400(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/internal/ims/volte2/VolteServiceModule;

    move-result-object v3

    invoke-virtual {v3, p1}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->getSessionByCallId(I)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v3

    .line 1375
    .local v3, "secCallSession":Lcom/sec/ims/volte2/IImsCallSession;
    const/4 v4, 0x0

    if-eqz v3, :cond_2

    .line 1376
    invoke-interface {v3}, Lcom/sec/ims/volte2/IImsCallSession;->getCallProfile()Lcom/sec/ims/volte2/data/CallProfile;

    move-result-object v5

    .line 1378
    .local v5, "secCallProfile":Lcom/sec/ims/volte2/data/CallProfile;
    invoke-virtual {v5}, Lcom/sec/ims/volte2/data/CallProfile;->getDialingNumber()Ljava/lang/String;

    move-result-object v6

    .line 1380
    .local v6, "user":Ljava/lang/String;
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_0

    .line 1381
    iget-object v7, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v7}, Lcom/google/ims/ImsCallSessionImpl;->access$1800(Lcom/google/ims/ImsCallSessionImpl;)Lcom/google/ims/GoogleImsService;

    move-result-object v7

    const-string v8, "connected"

    invoke-virtual {v7, p1, v6, v4, v8}, Lcom/google/ims/GoogleImsService;->putConferenceState(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1384
    :cond_0
    iget-object v7, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v7}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v7

    if-nez v7, :cond_1

    .line 1385
    iget-object v7, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v7}, Lcom/google/ims/ImsCallSessionImpl;->access$1800(Lcom/google/ims/ImsCallSessionImpl;)Lcom/google/ims/GoogleImsService;

    move-result-object v7

    iget-object v8, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v8}, Lcom/google/ims/ImsCallSessionImpl;->access$200(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/ImsCallProfile;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/google/ims/GoogleImsService;->updateSecConferenceInfo(Landroid/telephony/ims/ImsCallProfile;)V

    .line 1386
    invoke-static {v1}, Lcom/google/ims/ImsCallSessionImpl;->access$1900(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v7

    iget-object v8, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v8}, Lcom/google/ims/ImsCallSessionImpl;->access$200(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/ImsCallProfile;

    move-result-object v8

    invoke-interface {v7, v8}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionUpdated(Landroid/telephony/ims/ImsCallProfile;)V

    .line 1387
    invoke-static {v1}, Lcom/google/ims/ImsCallSessionImpl;->access$1900(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v7

    iget-object v8, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v8}, Lcom/google/ims/ImsCallSessionImpl;->access$1800(Lcom/google/ims/ImsCallSessionImpl;)Lcom/google/ims/GoogleImsService;

    move-result-object v8

    invoke-virtual {v8}, Lcom/google/ims/GoogleImsService;->getImsConferenceState()Landroid/telephony/ims/ImsConferenceState;

    move-result-object v8

    invoke-interface {v7, v8}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionConferenceStateUpdated(Landroid/telephony/ims/ImsConferenceState;)V

    goto :goto_0

    .line 1389
    :cond_1
    iget-object v7, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v7}, Lcom/google/ims/ImsCallSessionImpl;->access$1800(Lcom/google/ims/ImsCallSessionImpl;)Lcom/google/ims/GoogleImsService;

    move-result-object v7

    iget-object v8, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v8}, Lcom/google/ims/ImsCallSessionImpl;->access$200(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/ImsCallProfile;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/google/ims/GoogleImsService;->updateSecConferenceInfo(Landroid/telephony/ims/ImsCallProfile;)V

    .line 1390
    iget-object v7, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v7}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v7

    iget-object v8, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v8}, Lcom/google/ims/ImsCallSessionImpl;->access$200(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/ImsCallProfile;

    move-result-object v8

    invoke-interface {v7, v8}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionUpdated(Landroid/telephony/ims/ImsCallProfile;)V

    .line 1391
    iget-object v7, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v7}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v7

    iget-object v8, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v8}, Lcom/google/ims/ImsCallSessionImpl;->access$1800(Lcom/google/ims/ImsCallSessionImpl;)Lcom/google/ims/GoogleImsService;

    move-result-object v8

    invoke-virtual {v8}, Lcom/google/ims/GoogleImsService;->getImsConferenceState()Landroid/telephony/ims/ImsConferenceState;

    move-result-object v8

    invoke-interface {v7, v8}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionConferenceStateUpdated(Landroid/telephony/ims/ImsConferenceState;)V

    .line 1394
    :goto_0
    const/4 v7, 0x1

    invoke-static {v0, v7}, Lcom/google/ims/ImsCallSessionImpl;->access$2702(Lcom/google/ims/ImsCallSessionImpl;Z)Z

    .line 1397
    .end local v5    # "secCallProfile":Lcom/sec/ims/volte2/data/CallProfile;
    .end local v6    # "user":Ljava/lang/String;
    :cond_2
    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$2800(Lcom/google/ims/ImsCallSessionImpl;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 1398
    const-string v5, "Notify conference established"

    invoke-static {v2, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1399
    invoke-static {v1}, Lcom/google/ims/ImsCallSessionImpl;->access$1900(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v5

    iget-object v6, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v6}, Lcom/google/ims/ImsCallSessionImpl;->access$2900(Lcom/google/ims/ImsCallSessionImpl;)Lcom/android/ims/internal/IImsCallSession;

    move-result-object v6

    invoke-interface {v5, v6}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionMergeComplete(Lcom/android/ims/internal/IImsCallSession;)V

    .line 1400
    iget-object v5, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v5}, Lcom/google/ims/ImsCallSessionImpl;->access$1800(Lcom/google/ims/ImsCallSessionImpl;)Lcom/google/ims/GoogleImsService;

    move-result-object v5

    iget-object v6, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v6}, Lcom/google/ims/ImsCallSessionImpl;->access$2900(Lcom/google/ims/ImsCallSessionImpl;)Lcom/android/ims/internal/IImsCallSession;

    move-result-object v6

    check-cast v6, Lcom/google/ims/ImsCallSessionImpl;

    invoke-virtual {v5, v6}, Lcom/google/ims/GoogleImsService;->setConferenceHost(Lcom/google/ims/ImsCallSessionImpl;)V

    .line 1401
    iget-object v5, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v5}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v5

    if-nez v5, :cond_3

    .line 1402
    invoke-static {v1}, Lcom/google/ims/ImsCallSessionImpl;->access$1900(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v5

    iget-object v6, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-virtual {v6}, Lcom/google/ims/ImsCallSessionImpl;->getCallProfile()Landroid/telephony/ims/ImsCallProfile;

    move-result-object v6

    invoke-interface {v5, v6}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionResumed(Landroid/telephony/ims/ImsCallProfile;)V

    goto :goto_1

    .line 1404
    :cond_3
    iget-object v5, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v5}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v5

    iget-object v6, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-virtual {v6}, Lcom/google/ims/ImsCallSessionImpl;->getCallProfile()Landroid/telephony/ims/ImsCallProfile;

    move-result-object v6

    invoke-interface {v5, v6}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionResumed(Landroid/telephony/ims/ImsCallProfile;)V

    .line 1408
    :cond_4
    :goto_1
    iget-object v5, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v5}, Lcom/google/ims/ImsCallSessionImpl;->access$1800(Lcom/google/ims/ImsCallSessionImpl;)Lcom/google/ims/GoogleImsService;

    move-result-object v5

    invoke-virtual {v5}, Lcom/google/ims/GoogleImsService;->isInitialMerge()Z

    move-result v5

    if-nez v5, :cond_5

    .line 1409
    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$1900(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v5

    invoke-interface {v5, v4}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionMergeComplete(Lcom/android/ims/internal/IImsCallSession;)V

    .line 1411
    iget-object v5, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v5}, Lcom/google/ims/ImsCallSessionImpl;->access$1800(Lcom/google/ims/ImsCallSessionImpl;)Lcom/google/ims/GoogleImsService;

    move-result-object v5

    invoke-virtual {v5}, Lcom/google/ims/GoogleImsService;->getConferenceHost()Lcom/google/ims/ImsCallSessionImpl;

    move-result-object v5

    invoke-static {v5}, Lcom/google/ims/ImsCallSessionImpl;->access$3000(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v5

    sget-object v6, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->HeldCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-ne v5, v6, :cond_5

    .line 1412
    const-string v5, "conf host was held trigger resume"

    invoke-static {v2, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1413
    iget-object v2, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v2}, Lcom/google/ims/ImsCallSessionImpl;->access$1800(Lcom/google/ims/ImsCallSessionImpl;)Lcom/google/ims/GoogleImsService;

    move-result-object v2

    invoke-virtual {v2}, Lcom/google/ims/GoogleImsService;->getConferenceHost()Lcom/google/ims/ImsCallSessionImpl;

    move-result-object v2

    invoke-virtual {v2, v4}, Lcom/google/ims/ImsCallSessionImpl;->resume(Landroid/telephony/ims/ImsStreamMediaProfile;)V

    .line 1417
    .end local v1    # "host":Lcom/google/ims/ImsCallSessionImpl;
    .end local v3    # "secCallSession":Lcom/sec/ims/volte2/IImsCallSession;
    :cond_5
    return-void
.end method

.method public onParticipantRemoved(I)V
    .locals 2
    .param p1, "removeSessionId"    # I

    .line 1421
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    const-string v1, "disconnected"

    invoke-static {v0, p1, v1}, Lcom/google/ims/ImsCallSessionImpl;->access$3100(Lcom/google/ims/ImsCallSessionImpl;ILjava/lang/String;)V

    .line 1422
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$1800(Lcom/google/ims/ImsCallSessionImpl;)Lcom/google/ims/GoogleImsService;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/google/ims/GoogleImsService;->removeConferenceState(I)V

    .line 1423
    return-void
.end method

.method public onParticipantUpdated(I[Ljava/lang/String;[I)V
    .locals 12
    .param p1, "sessId"    # I
    .param p2, "updatedList"    # [Ljava/lang/String;
    .param p3, "statusList"    # [I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1341
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onParticipantUpdated updatedList: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ImsCallSessionImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1342
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onParticipantUpdated statusList: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p3}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1344
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$300(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/ims/volte2/IImsCallSession;->getCallProfile()Lcom/sec/ims/volte2/data/CallProfile;

    move-result-object v0

    .line 1345
    .local v0, "cp":Lcom/sec/ims/volte2/data/CallProfile;
    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getDialingNumber()Ljava/lang/String;

    move-result-object v2

    .line 1346
    .local v2, "user":Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getDialingNumber: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1348
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    array-length v4, p3

    if-ge v3, v4, :cond_2

    .line 1349
    aget-object v4, p2, v3

    .line 1350
    .local v4, "userId":Ljava/lang/String;
    const-string v5, "[^0-9]"

    const-string v6, ""

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1351
    const-string v5, "010"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 1352
    const/4 v5, 0x3

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 1355
    :cond_0
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    const/16 v6, 0x8

    if-le v5, v6, :cond_1

    .line 1356
    const/4 v5, 0x0

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 1358
    :cond_1
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "userId: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1359
    iget-object v5, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v5}, Lcom/google/ims/ImsCallSessionImpl;->access$1800(Lcom/google/ims/ImsCallSessionImpl;)Lcom/google/ims/GoogleImsService;

    move-result-object v6

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    iget-object v5, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v5}, Lcom/google/ims/ImsCallSessionImpl;->access$300(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v5

    invoke-interface {v5}, Lcom/sec/ims/volte2/IImsCallSession;->getCallId()I

    move-result v8

    aget-object v9, p2, v3

    const/4 v10, 0x0

    iget-object v5, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    aget v11, p3, v3

    invoke-static {v5, v11}, Lcom/google/ims/ImsCallSessionImpl;->access$2600(Lcom/google/ims/ImsCallSessionImpl;I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual/range {v6 .. v11}, Lcom/google/ims/GoogleImsService;->putConferenceStateList(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1348
    .end local v4    # "userId":Ljava/lang/String;
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1361
    .end local v3    # "i":I
    :cond_2
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v1}, Lcom/google/ims/ImsCallSessionImpl;->access$1800(Lcom/google/ims/ImsCallSessionImpl;)Lcom/google/ims/GoogleImsService;

    move-result-object v1

    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v3}, Lcom/google/ims/ImsCallSessionImpl;->access$200(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/ImsCallProfile;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/google/ims/GoogleImsService;->updateSecConferenceInfo(Landroid/telephony/ims/ImsCallProfile;)V

    .line 1362
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v1}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v1

    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v3}, Lcom/google/ims/ImsCallSessionImpl;->access$200(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/ImsCallProfile;

    move-result-object v3

    invoke-interface {v1, v3}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionUpdated(Landroid/telephony/ims/ImsCallProfile;)V

    .line 1363
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v1}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v1

    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v3}, Lcom/google/ims/ImsCallSessionImpl;->access$1800(Lcom/google/ims/ImsCallSessionImpl;)Lcom/google/ims/GoogleImsService;

    move-result-object v3

    invoke-virtual {v3}, Lcom/google/ims/GoogleImsService;->getImsConferenceState()Landroid/telephony/ims/ImsConferenceState;

    move-result-object v3

    invoke-interface {v1, v3}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionConferenceStateUpdated(Landroid/telephony/ims/ImsConferenceState;)V

    .line 1364
    return-void
.end method

.method public onProfileUpdated(Lcom/sec/ims/volte2/data/MediaProfile;Lcom/sec/ims/volte2/data/MediaProfile;)V
    .locals 2
    .param p1, "src"    # Lcom/sec/ims/volte2/data/MediaProfile;
    .param p2, "dst"    # Lcom/sec/ims/volte2/data/MediaProfile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1326
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$400(Lcom/google/ims/ImsCallSessionImpl;)V

    .line 1327
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1328
    const-string v0, "ImsCallSessionImpl"

    const-string v1, "forceNotifyCurrentCodec() case : Do callSessionUpdated()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1329
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v0

    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-virtual {v1}, Lcom/google/ims/ImsCallSessionImpl;->getCallProfile()Landroid/telephony/ims/ImsCallProfile;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionUpdated(Landroid/telephony/ims/ImsCallProfile;)V

    .line 1331
    :cond_0
    return-void
.end method

.method public onResumed(Z)V
    .locals 2
    .param p1, "initiator"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 993
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$400(Lcom/google/ims/ImsCallSessionImpl;)V

    .line 994
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 995
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v0

    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-virtual {v1}, Lcom/google/ims/ImsCallSessionImpl;->getCallProfile()Landroid/telephony/ims/ImsCallProfile;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionUpdated(Landroid/telephony/ims/ImsCallProfile;)V

    .line 996
    if-eqz p1, :cond_0

    .line 997
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v0

    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-virtual {v1}, Lcom/google/ims/ImsCallSessionImpl;->getCallProfile()Landroid/telephony/ims/ImsCallProfile;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionResumed(Landroid/telephony/ims/ImsCallProfile;)V

    goto :goto_0

    .line 999
    :cond_0
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v0

    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-virtual {v1}, Lcom/google/ims/ImsCallSessionImpl;->getCallProfile()Landroid/telephony/ims/ImsCallProfile;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionResumeReceived(Landroid/telephony/ims/ImsCallProfile;)V

    .line 1002
    :cond_1
    :goto_0
    return-void
.end method

.method public onRingingBack()V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 850
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    const/4 v1, 0x2

    invoke-static {v0, v1}, Lcom/google/ims/ImsCallSessionImpl;->access$502(Lcom/google/ims/ImsCallSessionImpl;I)I

    .line 851
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$400(Lcom/google/ims/ImsCallSessionImpl;)V

    .line 852
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 853
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$300(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/ims/volte2/IImsCallSession;->getCallProfile()Lcom/sec/ims/volte2/data/CallProfile;

    move-result-object v0

    .line 854
    .local v0, "cp":Lcom/sec/ims/volte2/data/CallProfile;
    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getAlertInfo()Ljava/lang/String;

    move-result-object v1

    const-string v2, "<urn:alert:service:call-waiting>"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v1}, Lcom/google/ims/ImsCallSessionImpl;->access$600(Lcom/google/ims/ImsCallSessionImpl;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 855
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/google/ims/ImsCallSessionImpl;->access$602(Lcom/google/ims/ImsCallSessionImpl;Z)Z

    .line 856
    const/4 v1, 0x0

    .line 857
    .local v1, "notificationType":I
    const/4 v2, 0x3

    .line 858
    .local v2, "code":I
    new-instance v10, Landroid/telephony/ims/ImsSuppServiceNotification;

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v3, v10

    move v4, v1

    move v5, v2

    invoke-direct/range {v3 .. v9}, Landroid/telephony/ims/ImsSuppServiceNotification;-><init>(IIIILjava/lang/String;[Ljava/lang/String;)V

    .line 860
    .local v3, "suppServiceNoti":Landroid/telephony/ims/ImsSuppServiceNotification;
    iget-object v4, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v4}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v4

    invoke-interface {v4, v3}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionSuppServiceReceived(Landroid/telephony/ims/ImsSuppServiceNotification;)V

    .line 863
    .end local v1    # "notificationType":I
    .end local v2    # "code":I
    .end local v3    # "suppServiceNoti":Landroid/telephony/ims/ImsSuppServiceNotification;
    :cond_0
    new-instance v1, Landroid/telephony/ims/ImsStreamMediaProfile;

    iget-object v2, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    .line 864
    invoke-static {v2}, Lcom/google/ims/ImsCallSessionImpl;->access$200(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/ImsCallProfile;

    move-result-object v2

    iget-object v2, v2, Landroid/telephony/ims/ImsCallProfile;->mMediaProfile:Landroid/telephony/ims/ImsStreamMediaProfile;

    invoke-virtual {v2}, Landroid/telephony/ims/ImsStreamMediaProfile;->getAudioQuality()I

    move-result v6

    const/4 v7, 0x0

    iget-object v2, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    .line 865
    invoke-static {v2}, Lcom/google/ims/ImsCallSessionImpl;->access$200(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/ImsCallProfile;

    move-result-object v2

    iget-object v2, v2, Landroid/telephony/ims/ImsCallProfile;->mMediaProfile:Landroid/telephony/ims/ImsStreamMediaProfile;

    invoke-virtual {v2}, Landroid/telephony/ims/ImsStreamMediaProfile;->getVideoQuality()I

    move-result v8

    const/4 v9, -0x1

    iget-object v2, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    .line 866
    invoke-static {v2}, Lcom/google/ims/ImsCallSessionImpl;->access$200(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/ImsCallProfile;

    move-result-object v2

    iget-object v2, v2, Landroid/telephony/ims/ImsCallProfile;->mMediaProfile:Landroid/telephony/ims/ImsStreamMediaProfile;

    invoke-virtual {v2}, Landroid/telephony/ims/ImsStreamMediaProfile;->getRttMode()I

    move-result v10

    move-object v5, v1

    invoke-direct/range {v5 .. v10}, Landroid/telephony/ims/ImsStreamMediaProfile;-><init>(IIIII)V

    .line 868
    .local v1, "profile":Landroid/telephony/ims/ImsStreamMediaProfile;
    iget-object v2, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v2}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v2

    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-virtual {v3}, Lcom/google/ims/ImsCallSessionImpl;->getCallProfile()Landroid/telephony/ims/ImsCallProfile;

    move-result-object v3

    invoke-interface {v2, v3}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionUpdated(Landroid/telephony/ims/ImsCallProfile;)V

    .line 869
    iget-object v2, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v2}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v2

    invoke-interface {v2, v1}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionProgressing(Landroid/telephony/ims/ImsStreamMediaProfile;)V

    .line 871
    .end local v0    # "cp":Lcom/sec/ims/volte2/data/CallProfile;
    .end local v1    # "profile":Landroid/telephony/ims/ImsStreamMediaProfile;
    :cond_1
    return-void
.end method

.method public onSessionChanged(I)V
    .locals 2
    .param p1, "callId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1492
    const-string v0, "ImsCallSessionImpl"

    const-string v1, "onSessionChanged "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1493
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$1400(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/internal/ims/volte2/VolteServiceModule;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->getSessionByCallId(I)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v0

    .line 1494
    .local v0, "session":Lcom/sec/ims/volte2/IImsCallSession;
    if-eqz v0, :cond_0

    .line 1495
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v1, v0}, Lcom/google/ims/ImsCallSessionImpl;->access$302(Lcom/google/ims/ImsCallSessionImpl;Lcom/sec/ims/volte2/IImsCallSession;)Lcom/sec/ims/volte2/IImsCallSession;

    .line 1497
    :cond_0
    return-void
.end method

.method public onSessionProgress(I)V
    .locals 7
    .param p1, "audioEarlyMediaDir"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 875
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    const/4 v1, 0x2

    invoke-static {v0, v1}, Lcom/google/ims/ImsCallSessionImpl;->access$502(Lcom/google/ims/ImsCallSessionImpl;I)I

    .line 876
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$400(Lcom/google/ims/ImsCallSessionImpl;)V

    .line 877
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 879
    new-instance v0, Landroid/telephony/ims/ImsStreamMediaProfile;

    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    .line 880
    invoke-static {v1}, Lcom/google/ims/ImsCallSessionImpl;->access$200(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/ImsCallProfile;

    move-result-object v1

    iget-object v1, v1, Landroid/telephony/ims/ImsCallProfile;->mMediaProfile:Landroid/telephony/ims/ImsStreamMediaProfile;

    invoke-virtual {v1}, Landroid/telephony/ims/ImsStreamMediaProfile;->getAudioQuality()I

    move-result v2

    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    .line 881
    invoke-static {v1}, Lcom/google/ims/ImsCallSessionImpl;->access$200(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/ImsCallProfile;

    move-result-object v1

    iget-object v1, v1, Landroid/telephony/ims/ImsCallProfile;->mMediaProfile:Landroid/telephony/ims/ImsStreamMediaProfile;

    invoke-virtual {v1}, Landroid/telephony/ims/ImsStreamMediaProfile;->getVideoQuality()I

    move-result v4

    const/4 v5, -0x1

    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    .line 882
    invoke-static {v1}, Lcom/google/ims/ImsCallSessionImpl;->access$200(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/ImsCallProfile;

    move-result-object v1

    iget-object v1, v1, Landroid/telephony/ims/ImsCallProfile;->mMediaProfile:Landroid/telephony/ims/ImsStreamMediaProfile;

    invoke-virtual {v1}, Landroid/telephony/ims/ImsStreamMediaProfile;->getRttMode()I

    move-result v6

    move-object v1, v0

    move v3, p1

    invoke-direct/range {v1 .. v6}, Landroid/telephony/ims/ImsStreamMediaProfile;-><init>(IIIII)V

    .line 884
    .local v0, "profile":Landroid/telephony/ims/ImsStreamMediaProfile;
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v1}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v1

    iget-object v2, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-virtual {v2}, Lcom/google/ims/ImsCallSessionImpl;->getCallProfile()Landroid/telephony/ims/ImsCallProfile;

    move-result-object v2

    invoke-interface {v1, v2}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionUpdated(Landroid/telephony/ims/ImsCallProfile;)V

    .line 885
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v1}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v1

    invoke-interface {v1, v0}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionProgressing(Landroid/telephony/ims/ImsStreamMediaProfile;)V

    .line 887
    .end local v0    # "profile":Landroid/telephony/ims/ImsStreamMediaProfile;
    :cond_0
    return-void
.end method

.method public onSessionUpdateRequested(I[B)V
    .locals 0
    .param p1, "type"    # I
    .param p2, "data"    # [B

    .line 1137
    return-void
.end method

.method public onStopAlertTone()V
    .locals 0

    .line 1142
    return-void
.end method

.method public onSwitched(I)V
    .locals 3
    .param p1, "callType"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 964
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$400(Lcom/google/ims/ImsCallSessionImpl;)V

    .line 965
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 966
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v0

    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-virtual {v1}, Lcom/google/ims/ImsCallSessionImpl;->getCallProfile()Landroid/telephony/ims/ImsCallProfile;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionUpdated(Landroid/telephony/ims/ImsCallProfile;)V

    .line 968
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$300(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v1

    invoke-interface {v1}, Lcom/sec/ims/volte2/IImsCallSession;->getPhoneId()I

    move-result v1

    invoke-static {v0, v1, p1}, Lcom/google/ims/ImsCallSessionImpl;->access$1100(Lcom/google/ims/ImsCallSessionImpl;II)I

    move-result v0

    .line 969
    .local v0, "ttyModeFromCallType":I
    if-eqz v0, :cond_0

    .line 970
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "call switched with "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", notify ttymode="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ImsCallSessionImpl"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 971
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v1}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v1

    invoke-interface {v1, v0}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionTtyModeReceived(I)V

    .line 974
    .end local v0    # "ttyModeFromCallType":I
    :cond_0
    return-void
.end method

.method public onTrying()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 839
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$300(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$300(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/ims/volte2/IImsCallSession;->getMdecType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 840
    const-string v0, "ImsCallSessionImpl"

    const-string/jumbo v1, "onTrying()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 841
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$400(Lcom/google/ims/ImsCallSessionImpl;)V

    .line 842
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 843
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v0

    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-virtual {v1}, Lcom/google/ims/ImsCallSessionImpl;->getCallProfile()Landroid/telephony/ims/ImsCallProfile;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionUpdated(Landroid/telephony/ims/ImsCallProfile;)V

    .line 846
    :cond_0
    return-void
.end method

.method public onTtyTextRequest(I[B)V
    .locals 0
    .param p1, "event"    # I
    .param p2, "data"    # [B

    .line 1452
    return-void
.end method

.method public onUssdReceived(II[B)V
    .locals 3
    .param p1, "status"    # I
    .param p2, "dcs"    # I
    .param p3, "data"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1461
    const/4 v0, 0x0

    .line 1463
    .local v0, "ussdMessage":Ljava/lang/String;
    :try_start_0
    new-instance v1, Ljava/lang/String;

    const-string v2, "UTF-8"

    invoke-direct {v1, p3, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v1

    .line 1466
    goto :goto_0

    .line 1464
    :catch_0
    move-exception v1

    .line 1465
    .local v1, "e":Ljava/io/UnsupportedEncodingException;
    invoke-virtual {v1}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    .line 1467
    .end local v1    # "e":Ljava/io/UnsupportedEncodingException;
    :goto_0
    const/4 v1, 0x2

    if-ne p1, v1, :cond_0

    .line 1468
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v1}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v1

    const/4 v2, 0x1

    invoke-interface {v1, v2, v0}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionUssdMessageReceived(ILjava/lang/String;)V

    goto :goto_1

    .line 1471
    :cond_0
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v1}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v1, v2, v0}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionUssdMessageReceived(ILjava/lang/String;)V

    .line 1474
    :goto_1
    return-void
.end method

.method public onUssdResponse(I)V
    .locals 0
    .param p1, "result"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1457
    return-void
.end method
