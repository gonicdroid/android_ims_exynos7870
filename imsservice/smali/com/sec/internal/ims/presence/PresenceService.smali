.class public Lcom/sec/internal/ims/presence/PresenceService;
.super Lcom/sec/ims/presence/IPresenceService$Stub;
.source "PresenceService.java"


# instance fields
.field mPresence:Lcom/sec/internal/ims/presence/PresenceModule;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)V
    .locals 1
    .param p1, "capex"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 27
    invoke-direct {p0}, Lcom/sec/ims/presence/IPresenceService$Stub;-><init>()V

    .line 25
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/presence/PresenceService;->mPresence:Lcom/sec/internal/ims/presence/PresenceModule;

    .line 28
    invoke-virtual {p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getPresenceModule()Lcom/sec/internal/ims/presence/PresenceModule;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/presence/PresenceService;->mPresence:Lcom/sec/internal/ims/presence/PresenceModule;

    .line 29
    return-void
.end method


# virtual methods
.method public getOwnPresenceInfo()Lcom/sec/ims/presence/PresenceInfo;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 33
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v0

    .line 34
    .local v0, "phoneId":I
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceService;->mPresence:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/presence/PresenceModule;->getOwnPresenceInfo(I)Lcom/sec/ims/presence/PresenceInfo;

    move-result-object v1

    return-object v1
.end method

.method public getPresenceInfo(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/presence/PresenceInfo;
    .locals 2
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 39
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v0

    .line 40
    .local v0, "phoneId":I
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceService;->mPresence:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-virtual {v1, p1, v0}, Lcom/sec/internal/ims/presence/PresenceModule;->getPresenceInfo(Lcom/sec/ims/util/ImsUri;I)Lcom/sec/ims/presence/PresenceInfo;

    move-result-object v1

    return-object v1
.end method

.method public getPresenceInfoByContactId(Ljava/lang/String;)Lcom/sec/ims/presence/PresenceInfo;
    .locals 2
    .param p1, "contactId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 45
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v0

    .line 46
    .local v0, "phoneId":I
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceService;->mPresence:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-virtual {v1, p1, v0}, Lcom/sec/internal/ims/presence/PresenceModule;->getPresenceInfoByContactId(Ljava/lang/String;I)Lcom/sec/ims/presence/PresenceInfo;

    move-result-object v1

    return-object v1
.end method
