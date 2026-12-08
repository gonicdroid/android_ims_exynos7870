.class public Lcom/sec/internal/ims/scab/CABServiceStub;
.super Lcom/sec/ims/scab/ICABService$Stub;
.source "CABServiceStub.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "CABServiceStub"


# instance fields
.field private mCABServiceModule:Lcom/sec/internal/ims/scab/CABServiceModule;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/scab/CABServiceModule;)V
    .locals 2
    .param p1, "handler"    # Lcom/sec/internal/ims/scab/CABServiceModule;

    .line 15
    invoke-direct {p0}, Lcom/sec/ims/scab/ICABService$Stub;-><init>()V

    .line 16
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "constructor, handler:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CABServiceStub"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 17
    iput-object p1, p0, Lcom/sec/internal/ims/scab/CABServiceStub;->mCABServiceModule:Lcom/sec/internal/ims/scab/CABServiceModule;

    .line 18
    return-void
.end method


# virtual methods
.method public addBatchOfContacts(Ljava/util/List;)V
    .locals 2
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

    .line 40
    .local p1, "rawContactIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "addBatchOfContacts:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CABServiceStub"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 41
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceStub;->mCABServiceModule:Lcom/sec/internal/ims/scab/CABServiceModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/scab/CABServiceModule;->addNewContacts(Ljava/util/List;)V

    .line 42
    return-void
.end method

.method public businessLineReadyForSync(Ljava/lang/String;Z)V
    .locals 2
    .param p1, "msisdn"    # Ljava/lang/String;
    .param p2, "isReady"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 58
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "businessLineReadyForSync:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CABServiceStub"

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 59
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceStub;->mCABServiceModule:Lcom/sec/internal/ims/scab/CABServiceModule;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/scab/CABServiceModule;->onBusinessLineSyncStatusChanged(Ljava/lang/String;Z)V

    .line 60
    return-void
.end method

.method public deleteBatchOfContacts(Ljava/util/List;)V
    .locals 2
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

    .line 46
    .local p1, "rawContactIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "deleteBatchOfContacts:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CABServiceStub"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 47
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceStub;->mCABServiceModule:Lcom/sec/internal/ims/scab/CABServiceModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/scab/CABServiceModule;->deleteContacts(Ljava/util/List;)V

    .line 48
    return-void
.end method

.method public disableService()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 28
    const-string v0, "CABServiceStub"

    const-string v1, "disableService()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 29
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceStub;->mCABServiceModule:Lcom/sec/internal/ims/scab/CABServiceModule;

    invoke-virtual {v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->disableService()V

    .line 30
    return-void
.end method

.method public enableService()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 22
    const-string v0, "CABServiceStub"

    const-string v1, "enableService()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 23
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceStub;->mCABServiceModule:Lcom/sec/internal/ims/scab/CABServiceModule;

    invoke-virtual {v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->enableService()V

    .line 24
    return-void
.end method

.method public isPendingUploadContactsExists()Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 76
    const-string v0, "CABServiceStub"

    const-string v1, "isPendingUploadContactsExists"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceStub;->mCABServiceModule:Lcom/sec/internal/ims/scab/CABServiceModule;

    invoke-virtual {v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->isPendingUpload()Z

    move-result v0

    return v0
.end method

.method public onBufferDBReadResult(JZ)V
    .locals 2
    .param p1, "notifyId"    # J
    .param p3, "isSuccess"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 64
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onBufferDBReadResult:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", isSuccess:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CABServiceStub"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 65
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceStub;->mCABServiceModule:Lcom/sec/internal/ims/scab/CABServiceModule;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/scab/CABServiceModule;->bufferDBReadResult(JZ)V

    .line 66
    return-void
.end method

.method public processUndownloadedBusinessContacts(Ljava/lang/String;)V
    .locals 2
    .param p1, "msisdn"    # Ljava/lang/String;

    .line 70
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "processUndownloadedBusinessContacts:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CABServiceStub"

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 71
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceStub;->mCABServiceModule:Lcom/sec/internal/ims/scab/CABServiceModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/scab/CABServiceModule;->processDownloadRequestsInFailedHistory(Ljava/lang/String;)V

    .line 72
    return-void
.end method

.method public updateBatchOfContacts(Ljava/util/List;)V
    .locals 2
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

    .line 52
    .local p1, "rawContactIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "updateBatchOfContacts:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CABServiceStub"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 53
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceStub;->mCABServiceModule:Lcom/sec/internal/ims/scab/CABServiceModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/scab/CABServiceModule;->modifyContacts(Ljava/util/List;)V

    .line 54
    return-void
.end method

.method public uploadAddressBook(Ljava/util/List;)V
    .locals 2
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

    .line 34
    .local p1, "rawContactIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "uploadAddressBook:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CABServiceStub"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 35
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceStub;->mCABServiceModule:Lcom/sec/internal/ims/scab/CABServiceModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/scab/CABServiceModule;->uploadContacts(Ljava/util/List;)V

    .line 36
    return-void
.end method
