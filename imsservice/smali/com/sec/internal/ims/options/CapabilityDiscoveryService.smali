.class public Lcom/sec/internal/ims/options/CapabilityDiscoveryService;
.super Lcom/sec/ims/options/ICapabilityService$Stub;
.source "CapabilityDiscoveryService.java"


# instance fields
.field private final mServiceModule:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/ServiceModuleBase;)V
    .locals 1
    .param p1, "service"    # Lcom/sec/internal/ims/ServiceModuleBase;

    .line 29
    invoke-direct {p0}, Lcom/sec/ims/options/ICapabilityService$Stub;-><init>()V

    .line 30
    move-object v0, p1

    check-cast v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iput-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryService;->mServiceModule:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 31
    return-void
.end method


# virtual methods
.method public addFakeCapabilityInfo(Ljava/util/List;ZI)V
    .locals 1
    .param p2, "feature"    # Z
    .param p3, "phoneId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;ZI)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 102
    .local p1, "uris":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryService;->mServiceModule:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->addFakeCapabilityInfo(Ljava/util/List;ZI)V

    .line 103
    return-void
.end method

.method public deRegisterService(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 118
    .local p1, "serviceIdList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryService;->mServiceModule:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->deRegisterService(Ljava/util/List;)V

    .line 119
    return-void
.end method

.method public getAllCapabilities(I)[Lcom/sec/ims/options/Capabilities;
    .locals 1
    .param p1, "phoneId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 85
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryService;->mServiceModule:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getAllCapabilities(I)[Lcom/sec/ims/options/Capabilities;

    move-result-object v0

    return-object v0
.end method

.method public getCapabilities(Lcom/sec/ims/util/ImsUri;II)Lcom/sec/ims/options/Capabilities;
    .locals 2
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p2, "refreshType"    # I
    .param p3, "phoneId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 40
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryService;->mServiceModule:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {}, Lcom/sec/ims/options/CapabilityRefreshType;->values()[Lcom/sec/ims/options/CapabilityRefreshType;

    move-result-object v1

    aget-object v1, v1, p2

    invoke-virtual {v0, p1, v1, p3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilities(Lcom/sec/ims/util/ImsUri;Lcom/sec/ims/options/CapabilityRefreshType;I)Lcom/sec/ims/options/Capabilities;

    move-result-object v0

    return-object v0
.end method

.method public getCapabilitiesByContactId(Ljava/lang/String;II)[Lcom/sec/ims/options/Capabilities;
    .locals 2
    .param p1, "contactId"    # Ljava/lang/String;
    .param p2, "refreshType"    # I
    .param p3, "phoneId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 79
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryService;->mServiceModule:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 80
    invoke-static {}, Lcom/sec/ims/options/CapabilityRefreshType;->values()[Lcom/sec/ims/options/CapabilityRefreshType;

    move-result-object v1

    aget-object v1, v1, p2

    .line 79
    invoke-virtual {v0, p1, v1, p3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilitiesByContactId(Ljava/lang/String;Lcom/sec/ims/options/CapabilityRefreshType;I)[Lcom/sec/ims/options/Capabilities;

    move-result-object v0

    return-object v0
.end method

.method public getCapabilitiesById(II)Lcom/sec/ims/options/Capabilities;
    .locals 1
    .param p1, "id"    # I
    .param p2, "phoneId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 73
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryService;->mServiceModule:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilities(II)Lcom/sec/ims/options/Capabilities;

    move-result-object v0

    return-object v0
.end method

.method public getCapabilitiesByNumber(Ljava/lang/String;II)Lcom/sec/ims/options/Capabilities;
    .locals 3
    .param p1, "number"    # Ljava/lang/String;
    .param p2, "refreshType"    # I
    .param p3, "phoneId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 46
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryService;->mServiceModule:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {}, Lcom/sec/ims/options/CapabilityRefreshType;->values()[Lcom/sec/ims/options/CapabilityRefreshType;

    move-result-object v1

    aget-object v1, v1, p2

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, v2, p3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilities(Ljava/lang/String;Lcom/sec/ims/options/CapabilityRefreshType;ZI)Lcom/sec/ims/options/Capabilities;

    move-result-object v0

    return-object v0
.end method

.method public getCapabilitiesWithDelay(Ljava/lang/String;II)Lcom/sec/ims/options/Capabilities;
    .locals 3
    .param p1, "number"    # Ljava/lang/String;
    .param p2, "refreshType"    # I
    .param p3, "phoneId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 53
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryService;->mServiceModule:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {}, Lcom/sec/ims/options/CapabilityRefreshType;->values()[Lcom/sec/ims/options/CapabilityRefreshType;

    move-result-object v1

    aget-object v1, v1, p2

    const/4 v2, 0x1

    invoke-virtual {v0, p1, v1, v2, p3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilities(Ljava/lang/String;Lcom/sec/ims/options/CapabilityRefreshType;ZI)Lcom/sec/ims/options/Capabilities;

    move-result-object v0

    return-object v0
.end method

.method public getCapabilitiesWithFeature(Ljava/lang/String;II)Lcom/sec/ims/options/Capabilities;
    .locals 3
    .param p1, "number"    # Ljava/lang/String;
    .param p2, "feature"    # I
    .param p3, "phoneId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 60
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryService;->mServiceModule:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    int-to-long v1, p2

    invoke-virtual {v0, p1, v1, v2, p3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilities(Ljava/lang/String;JI)Lcom/sec/ims/options/Capabilities;

    move-result-object v0

    return-object v0
.end method

.method public getCapabilitiesWithFeatureByUriList(Ljava/util/List;III)[Lcom/sec/ims/options/Capabilities;
    .locals 6
    .param p2, "refreshType"    # I
    .param p3, "feature"    # I
    .param p4, "phoneId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;III)[",
            "Lcom/sec/ims/options/Capabilities;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 67
    .local p1, "uris":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryService;->mServiceModule:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {}, Lcom/sec/ims/options/CapabilityRefreshType;->values()[Lcom/sec/ims/options/CapabilityRefreshType;

    move-result-object v1

    aget-object v2, v1, p2

    int-to-long v3, p3

    move-object v1, p1

    move v5, p4

    invoke-virtual/range {v0 .. v5}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilities(Ljava/util/List;Lcom/sec/ims/options/CapabilityRefreshType;JI)[Lcom/sec/ims/options/Capabilities;

    move-result-object v0

    return-object v0
.end method

.method public getOwnCapabilities(I)Lcom/sec/ims/options/Capabilities;
    .locals 1
    .param p1, "phoneId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 35
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryService;->mServiceModule:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getOwnCapabilities(I)Lcom/sec/ims/options/Capabilities;

    move-result-object v0

    return-object v0
.end method

.method public isOwnInfoPublished()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 108
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryService;->mServiceModule:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-virtual {v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->isOwnInfoPublished()Z

    move-result v0

    return v0
.end method

.method public registerListener(Lcom/sec/ims/options/ICapabilityServiceEventListener;I)V
    .locals 1
    .param p1, "listener"    # Lcom/sec/ims/options/ICapabilityServiceEventListener;
    .param p2, "phoneId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 91
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryService;->mServiceModule:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->registerListener(Lcom/sec/ims/options/ICapabilityServiceEventListener;I)V

    .line 92
    return-void
.end method

.method public registerService(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "serviceId"    # Ljava/lang/String;
    .param p2, "version"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 113
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryService;->mServiceModule:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->registerService(Ljava/lang/String;Ljava/lang/String;)V

    .line 114
    return-void
.end method

.method public setUserActivity(Z)V
    .locals 1
    .param p1, "isActive"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 123
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryService;->mServiceModule:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->setUserActive(Z)V

    .line 124
    return-void
.end method

.method public unregisterListener(Lcom/sec/ims/options/ICapabilityServiceEventListener;I)V
    .locals 1
    .param p1, "listener"    # Lcom/sec/ims/options/ICapabilityServiceEventListener;
    .param p2, "phoneId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 97
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryService;->mServiceModule:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->unregisterListener(Lcom/sec/ims/options/ICapabilityServiceEventListener;I)V

    .line 98
    return-void
.end method
