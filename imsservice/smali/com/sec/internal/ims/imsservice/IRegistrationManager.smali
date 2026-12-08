.class public interface abstract Lcom/sec/internal/ims/imsservice/IRegistrationManager;
.super Ljava/lang/Object;
.source "IRegistrationManager.java"


# static fields
.field public static final EVENT_ACTION_SHUTDOWN:I = 0xd

.field public static final EVENT_FLIGHT_MODE_ON:I = 0xc

.field public static final IKE_AUTH_ERROR:Ljava/lang/String; = "IKE_AUTH_ERROR"


# virtual methods
.method public abstract addPendingUpdateRegistration(Lcom/sec/internal/ims/imsservice/RegisterTask;I)V
.end method

.method public abstract deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZILjava/lang/String;)V
.end method

.method public abstract deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V
.end method

.method public abstract doPendingUpdateRegistration()V
.end method

.method public abstract findBestNetwork(Lcom/sec/ims/settings/ImsProfile;Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;)I
.end method

.method public abstract forceNotifyToApp(I)V
.end method

.method public abstract getCallState()I
.end method

.method public abstract getCsfbSupported(I)Z
.end method

.method public abstract getCurrentNetwork(I)I
.end method

.method public abstract getCurrentNetworkByPhoneId(I)I
.end method

.method public abstract getCurrentPcscf(I)[Ljava/lang/String;
.end method

.method public abstract getEmergencyGovernor(I)Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
.end method

.method public abstract getEventLog()Lcom/sec/internal/ims/util/SimpleEventLog;
.end method

.method public abstract getImsProfile(ILcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;)Lcom/sec/ims/settings/ImsProfile;
.end method

.method public abstract getIsDnsQueryInprogress(I)Z
.end method

.method public abstract getJanskyAccountManager()Lcom/sec/internal/ims/imsservice/JanskyAccountManager;
.end method

.method public abstract getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;
.end method

.method public abstract getPaniGenerator()Lcom/sec/internal/ims/imsservice/PaniGenerator;
.end method

.method public abstract getPrivateUserIdentity(Lcom/sec/ims/settings/ImsProfile;I)Ljava/lang/String;
.end method

.method public abstract getRegistrationGovernor(I)Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
.end method

.method public abstract getRegistrationGovernorByProfileId(I)Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
.end method

.method public abstract getRegistrationInfo()[Lcom/sec/ims/ImsRegistration;
.end method

.method public abstract getRegistrationInfoByPhoneId(I)[Lcom/sec/ims/ImsRegistration;
.end method

.method public abstract getRegistrationList()Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/sec/ims/ImsRegistration;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getServiceForNetwork(Lcom/sec/ims/settings/ImsProfile;IZI)Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/ims/settings/ImsProfile;",
            "IZI)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getServiceList(I)Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getSimManager(I)Lcom/sec/internal/ims/imsservice/ISimManager;
.end method

.method public abstract getTelephonyCallStatus(I)I
.end method

.method public abstract getTtyMode(I)Z
.end method

.method public abstract getUserAgentByRegId(I)Lcom/sec/internal/ims/imsservice/UserAgent;
.end method

.method public abstract getVolteAllowedWithDsac()Z
.end method

.method public abstract hasMessages(I)Z
.end method

.method public abstract hasMessages(ILjava/lang/Object;)Z
.end method

.method public abstract hasOmaDmFinished()Z
.end method

.method public abstract init()V
.end method

.method public abstract isCdmaAvailableForVoice(I)Z
.end method

.method public abstract isEmergencyCallProhibited(I)Z
.end method

.method public abstract isEpdnRequestPending(I)Z
.end method

.method public abstract isInvite403DisabledService(I)Z
.end method

.method public abstract isPdnConnected(Lcom/sec/ims/settings/ImsProfile;)Z
.end method

.method public abstract isRcsRegistered(I)Z
.end method

.method public abstract isSelfActivationRequired(I)Z
.end method

.method public abstract isShuttingDown()Z
.end method

.method public abstract isSuspended(I)Z
.end method

.method public abstract isVoWiFiSupported(I)Z
.end method

.method public abstract moveNextPcscf(ILandroid/os/Message;)V
.end method

.method public abstract notifyAirplaneModeChanged(I)V
.end method

.method public abstract notifyChatbotAgreementChanged(I)V
.end method

.method public abstract notifyConfigChanged(Landroid/net/Uri;I)V
.end method

.method public abstract notifyImsNotAvailable(Lcom/sec/internal/ims/imsservice/RegisterTask;Z)V
.end method

.method public abstract notifyImsSettingChanged(Landroid/net/Uri;I)V
.end method

.method public abstract notifyImsSettingUpdated(I)V
.end method

.method public abstract notifyLocalIpChanged(Lcom/sec/internal/ims/imsservice/RegisterTask;Z)V
.end method

.method public abstract notifyLocationModeChanged()V
.end method

.method public abstract notifyLteDataNetworkModeSettingChanged(ZI)V
.end method

.method public abstract notifyMnoMapUpdated(Landroid/net/Uri;I)V
.end method

.method public abstract notifyMobileDataSettingeChanged(II)V
.end method

.method public abstract notifyRCSAllowedChangedbyMDM()V
.end method

.method public abstract notifyRcsUserSettingChanged(II)V
.end method

.method public abstract notifyRoamingDataSettigChanged(II)V
.end method

.method public abstract notifyRoamingLteSettigChanged(Z)V
.end method

.method public abstract notifyRomaingSettingsChanged(II)V
.end method

.method public abstract notifySetupWizardCompleted()V
.end method

.method public abstract notifyVolteRoamingSettingChanged(ZI)V
.end method

.method public abstract notifyVolteSettingChanged(ZZI)V
.end method

.method public abstract notifyVowifiSettingChanged(I)V
.end method

.method public abstract obtainMessage(I)Landroid/os/Message;
.end method

.method public abstract obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;
.end method

.method public abstract obtainMessage(ILjava/lang/Object;)Landroid/os/Message;
.end method

.method public abstract onPdnConnected(Lcom/sec/internal/ims/imsservice/RegisterTask;I)V
.end method

.method public abstract onPdnDisconnected(Lcom/sec/internal/ims/imsservice/RegisterTask;I)V
.end method

.method public abstract releasePermanentBlock(II)V
.end method

.method public abstract removeMessages(I)V
.end method

.method public abstract removeMessages(ILjava/lang/Object;)V
.end method

.method public abstract resetNotifiedImsNotAvailable()V
.end method

.method public abstract sendDeregister(I)V
.end method

.method public abstract sendDummyDnsQuery()V
.end method

.method public abstract sendEmptyMessage(I)Z
.end method

.method public abstract sendEmptyMessageDelayed(IJ)Z
.end method

.method public abstract sendMessage(Landroid/os/Message;)Z
.end method

.method public abstract sendMessageDelayed(Landroid/os/Message;J)Z
.end method

.method public abstract sendOmadmProvisioningUpdateStarted(Lcom/sec/internal/ims/imsservice/RegisterTask;)V
.end method

.method public abstract sendReRegister(II)V
.end method

.method public abstract sendReRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V
.end method

.method public abstract sendTryRegister(I)V
.end method

.method public abstract sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V
.end method

.method public abstract sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;J)V
.end method

.method public abstract setInvite403DisableService(ZI)V
.end method

.method public abstract setOwnCapabilities(ILcom/sec/ims/options/Capabilities;)V
.end method

.method public abstract setRttMode(IZ)V
.end method

.method public abstract setSilentLogEnabled(Z)V
.end method

.method public abstract setTtyMode(II)V
.end method

.method public abstract setVolteAllowedWithDsac(Z)V
.end method

.method public abstract startEmergencyRegistration(ILandroid/os/Message;)I
.end method

.method public abstract stopEmergencyPdnOnly(I)V
.end method

.method public abstract stopEmergencyRegistration(I)V
.end method

.method public abstract stopPdnConnectivity(ILcom/sec/internal/ims/imsservice/RegisterTask;)V
.end method

.method public abstract suspendRegister(ZI)V
.end method

.method public abstract suspended(Lcom/sec/internal/ims/imsservice/RegisterTask;Z)V
.end method

.method public abstract updateTelephonyCallStatus(II)V
.end method

.method public abstract updateVceConfig(ZI)V
.end method
