.class public Lcom/sec/internal/ims/openapi/OpenApiService;
.super Lcom/sec/ims/openapi/IOpenApiService$Stub;
.source "OpenApiService.java"


# instance fields
.field mModule:Lcom/sec/internal/ims/openapi/OpenApiServiceModule;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/ServiceModuleBase;)V
    .locals 1
    .param p1, "service"    # Lcom/sec/internal/ims/ServiceModuleBase;

    .line 34
    invoke-direct {p0}, Lcom/sec/ims/openapi/IOpenApiService$Stub;-><init>()V

    .line 35
    move-object v0, p1

    check-cast v0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;

    iput-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiService;->mModule:Lcom/sec/internal/ims/openapi/OpenApiServiceModule;

    .line 36
    return-void
.end method


# virtual methods
.method public deregisterAdhocProfile(I)V
    .locals 1
    .param p1, "id"    # I

    .line 106
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiService;->mModule:Lcom/sec/internal/ims/openapi/OpenApiServiceModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->deregisterAdhocProfile(I)V

    .line 107
    return-void
.end method

.method public getPullingSession(I)Lcom/sec/ims/volte2/IImsCallSession;
    .locals 1
    .param p1, "callId"    # I

    .line 127
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiService;->mModule:Lcom/sec/internal/ims/openapi/OpenApiServiceModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->getPullingSession(I)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v0

    return-object v0
.end method

.method public getSession(I)Lcom/sec/ims/volte2/IImsCallSession;
    .locals 1
    .param p1, "callId"    # I

    .line 122
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiService;->mModule:Lcom/sec/internal/ims/openapi/OpenApiServiceModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->getSession(I)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v0

    return-object v0
.end method

.method public makeCall(ILjava/lang/String;Ljava/lang/String;IZLjava/util/List;I)Lcom/sec/ims/volte2/IImsCallSession;
    .locals 8
    .param p1, "regId"    # I
    .param p2, "dialFrom"    # Ljava/lang/String;
    .param p3, "dialTo"    # Ljava/lang/String;
    .param p4, "callType"    # I
    .param p5, "isMdmnCall"    # Z
    .param p7, "mdecBoundSessionId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "IZ",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I)",
            "Lcom/sec/ims/volte2/IImsCallSession;"
        }
    .end annotation

    .line 117
    .local p6, "p2p":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiService;->mModule:Lcom/sec/internal/ims/openapi/OpenApiServiceModule;

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    move-object v6, p6

    move v7, p7

    invoke-virtual/range {v0 .. v7}, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->makeCall(ILjava/lang/String;Ljava/lang/String;IZLjava/util/List;I)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v0

    return-object v0
.end method

.method public pullCall(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "msisdn"    # Ljava/lang/String;
    .param p2, "dialogId"    # Ljava/lang/String;

    .line 147
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiService;->mModule:Lcom/sec/internal/ims/openapi/OpenApiServiceModule;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->pullCall(Ljava/lang/String;Ljava/lang/String;)V

    .line 148
    return-void
.end method

.method public pushCall(ILjava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "callId"    # I
    .param p2, "msisdn"    # Ljava/lang/String;
    .param p3, "targetDevice"    # Ljava/lang/String;

    .line 142
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiService;->mModule:Lcom/sec/internal/ims/openapi/OpenApiServiceModule;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->pushCall(ILjava/lang/String;Ljava/lang/String;)V

    .line 143
    return-void
.end method

.method public registerAdhocProfile(Lcom/sec/ims/settings/ImsProfile;)I
    .locals 1
    .param p1, "imsProfile"    # Lcom/sec/ims/settings/ImsProfile;

    .line 101
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiService;->mModule:Lcom/sec/internal/ims/openapi/OpenApiServiceModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->registerAdhocProfile(Lcom/sec/ims/settings/ImsProfile;)I

    move-result v0

    return v0
.end method

.method public registerDialogEventListener(Lcom/sec/ims/IDialogEventListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/sec/ims/IDialogEventListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 68
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiService;->mModule:Lcom/sec/internal/ims/openapi/OpenApiServiceModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->registerDialogEventListener(Lcom/sec/ims/IDialogEventListener;)V

    .line 69
    return-void
.end method

.method public registerImsCallEventListener(Lcom/sec/ims/volte2/IImsCallEventListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/sec/ims/volte2/IImsCallEventListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 56
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiService;->mModule:Lcom/sec/internal/ims/openapi/OpenApiServiceModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->registerImsCallEventListener(Lcom/sec/ims/volte2/IImsCallEventListener;)V

    .line 57
    return-void
.end method

.method public registerImsRegistrationListener(Lcom/sec/ims/IImsRegistrationListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/sec/ims/IImsRegistrationListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 80
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiService;->mModule:Lcom/sec/internal/ims/openapi/OpenApiServiceModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->registerImsRegistrationListener(Lcom/sec/ims/IImsRegistrationListener;)V

    .line 81
    return-void
.end method

.method public registerIncomingSipMessageListener(Lcom/sec/ims/openapi/ISipDialogListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/sec/ims/openapi/ISipDialogListener;

    .line 45
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiService;->mModule:Lcom/sec/internal/ims/openapi/OpenApiServiceModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->registerIncomingSipMessageListener(Lcom/sec/ims/openapi/ISipDialogListener;)V

    .line 46
    return-void
.end method

.method public requestFakeCallEstablished(I)V
    .locals 1
    .param p1, "sessionId"    # I

    .line 137
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiService;->mModule:Lcom/sec/internal/ims/openapi/OpenApiServiceModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->requestFakeCallEstablished(I)V

    .line 138
    return-void
.end method

.method public requestFakeEnd(I)V
    .locals 1
    .param p1, "sessionId"    # I

    .line 132
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiService;->mModule:Lcom/sec/internal/ims/openapi/OpenApiServiceModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->requestFakeEnd(I)V

    .line 133
    return-void
.end method

.method public sendPublishDialog(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 6
    .param p1, "regId"    # I
    .param p2, "origUri"    # Ljava/lang/String;
    .param p3, "dispName"    # Ljava/lang/String;
    .param p4, "xmlBody"    # Ljava/lang/String;
    .param p5, "expires"    # I

    .line 153
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiService;->mModule:Lcom/sec/internal/ims/openapi/OpenApiServiceModule;

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->sendPublishDialog(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 154
    return-void
.end method

.method public sendSip(Lcom/sec/ims/util/ImsUri;Ljava/lang/String;Lcom/sec/ims/openapi/ISipDialogListener;)Z
    .locals 1
    .param p1, "impu"    # Lcom/sec/ims/util/ImsUri;
    .param p2, "sipMessage"    # Ljava/lang/String;
    .param p3, "listener"    # Lcom/sec/ims/openapi/ISipDialogListener;

    .line 91
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiService;->mModule:Lcom/sec/internal/ims/openapi/OpenApiServiceModule;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->sendSip(Lcom/sec/ims/util/ImsUri;Ljava/lang/String;Lcom/sec/ims/openapi/ISipDialogListener;)Z

    move-result v0

    return v0
.end method

.method public setFeatureTags([Ljava/lang/String;)V
    .locals 1
    .param p1, "featureTags"    # [Ljava/lang/String;

    .line 40
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiService;->mModule:Lcom/sec/internal/ims/openapi/OpenApiServiceModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->setFeatureTags([Ljava/lang/String;)V

    .line 41
    return-void
.end method

.method public setIsMdmnPrimaryDevice(Z)V
    .locals 1
    .param p1, "value"    # Z

    .line 158
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiService;->mModule:Lcom/sec/internal/ims/openapi/OpenApiServiceModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->setIsMdmnPrimaryDevice(Z)V

    .line 159
    return-void
.end method

.method public setupMediaPath([Ljava/lang/String;)V
    .locals 1
    .param p1, "remoteIP"    # [Ljava/lang/String;

    .line 96
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiService;->mModule:Lcom/sec/internal/ims/openapi/OpenApiServiceModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->setupMediaPath([Ljava/lang/String;)V

    .line 97
    return-void
.end method

.method public unregisterDialogEventListener(Lcom/sec/ims/IDialogEventListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/sec/ims/IDialogEventListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 74
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiService;->mModule:Lcom/sec/internal/ims/openapi/OpenApiServiceModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->unregisterDialogEventListener(Lcom/sec/ims/IDialogEventListener;)V

    .line 75
    return-void
.end method

.method public unregisterImsCallEventListener(Lcom/sec/ims/volte2/IImsCallEventListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/sec/ims/volte2/IImsCallEventListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 62
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiService;->mModule:Lcom/sec/internal/ims/openapi/OpenApiServiceModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->unregisterImsCallEventListener(Lcom/sec/ims/volte2/IImsCallEventListener;)V

    .line 63
    return-void
.end method

.method public unregisterImsRegistrationListener(Lcom/sec/ims/IImsRegistrationListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/sec/ims/IImsRegistrationListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 86
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiService;->mModule:Lcom/sec/internal/ims/openapi/OpenApiServiceModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->unregisterImsRegistrationListener(Lcom/sec/ims/IImsRegistrationListener;)V

    .line 87
    return-void
.end method

.method public unregisterIncomingSipMessageListener(Lcom/sec/ims/openapi/ISipDialogListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/sec/ims/openapi/ISipDialogListener;

    .line 50
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiService;->mModule:Lcom/sec/internal/ims/openapi/OpenApiServiceModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->unregisterIncomingSipMessageListener(Lcom/sec/ims/openapi/ISipDialogListener;)V

    .line 51
    return-void
.end method

.method public updateRegistration(Lcom/sec/ims/settings/ImsProfile;)I
    .locals 1
    .param p1, "imsProfile"    # Lcom/sec/ims/settings/ImsProfile;

    .line 111
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiService;->mModule:Lcom/sec/internal/ims/openapi/OpenApiServiceModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->updateRegistration(Lcom/sec/ims/settings/ImsProfile;)I

    move-result v0

    return v0
.end method
