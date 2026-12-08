.class public abstract Lcom/sec/internal/ims/csh/CshModuleBase;
.super Lcom/sec/internal/ims/ServiceModuleBase;
.source "CshModuleBase.java"


# static fields
.field private static LOG_TAG:Ljava/lang/String;


# instance fields
.field protected mCache:Lcom/sec/internal/ims/csh/CshCache;

.field protected mContext:Landroid/content/Context;

.field protected mIsDuringMultipartyCall:Z

.field protected mIsServiceReady:Z

.field protected mNPrevConnectedCalls:I

.field protected mRemoteCapabilities:Lcom/sec/ims/options/Capabilities;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 28
    const-class v0, Lcom/sec/internal/ims/csh/CshModuleBase;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/csh/CshModuleBase;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method protected constructor <init>(Landroid/os/Looper;Landroid/content/Context;)V
    .locals 2
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;

    .line 37
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/ServiceModuleBase;-><init>(Landroid/os/Looper;)V

    .line 31
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/csh/CshModuleBase;->mIsDuringMultipartyCall:Z

    .line 32
    iput-boolean v0, p0, Lcom/sec/internal/ims/csh/CshModuleBase;->mIsServiceReady:Z

    .line 33
    new-instance v1, Lcom/sec/ims/options/Capabilities;

    invoke-direct {v1}, Lcom/sec/ims/options/Capabilities;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/csh/CshModuleBase;->mRemoteCapabilities:Lcom/sec/ims/options/Capabilities;

    .line 34
    iput v0, p0, Lcom/sec/internal/ims/csh/CshModuleBase;->mNPrevConnectedCalls:I

    .line 38
    iput-object p2, p0, Lcom/sec/internal/ims/csh/CshModuleBase;->mContext:Landroid/content/Context;

    .line 39
    return-void
.end method


# virtual methods
.method public deleteSession(I)V
    .locals 1
    .param p1, "sessionId"    # I

    .line 61
    iget-object v0, p0, Lcom/sec/internal/ims/csh/CshModuleBase;->mCache:Lcom/sec/internal/ims/csh/CshCache;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/csh/CshCache;->deleteSession(I)V

    .line 62
    return-void
.end method

.method public getSession(J)Lcom/sec/internal/ims/csh/IContentShare;
    .locals 2
    .param p1, "sharedId"    # J

    .line 65
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-gez v0, :cond_0

    .line 66
    const/4 v0, 0x0

    return-object v0

    .line 68
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/csh/CshModuleBase;->mCache:Lcom/sec/internal/ims/csh/CshCache;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/csh/CshCache;->getSession(J)Lcom/sec/internal/ims/csh/IContentShare;

    move-result-object v0

    return-object v0
.end method

.method public init()V
    .locals 0

    .line 43
    invoke-super {p0}, Lcom/sec/internal/ims/ServiceModuleBase;->init()V

    .line 44
    return-void
.end method

.method public notifyContentChange(Lcom/sec/internal/ims/csh/IContentShare;)V
    .locals 3
    .param p1, "session"    # Lcom/sec/internal/ims/csh/IContentShare;

    .line 72
    sget-object v0, Lcom/sec/internal/ims/csh/CshModuleBase;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Update share ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Lcom/sec/internal/ims/csh/IContentShare;->getContent()Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 73
    iget-object v0, p0, Lcom/sec/internal/ims/csh/CshModuleBase;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 74
    .local v0, "contentResolver":Landroid/content/ContentResolver;
    sget-object v1, Lcom/sec/internal/ims/csh/ICshConstants$ShareDatabase;->ACTIVE_SESSIONS_URI:Landroid/net/Uri;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    .line 75
    return-void
.end method

.method public onCallStateChanged(ILjava/util/List;)V
    .locals 4
    .param p1, "phoneId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;",
            ">;)V"
        }
    .end annotation

    .line 79
    .local p2, "calls":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;>;"
    const/4 v0, 0x0

    .line 80
    .local v0, "nConnectedCalls":I
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;

    .line 81
    .local v2, "call":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->isConnected()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 82
    add-int/lit8 v0, v0, 0x1

    .line 84
    .end local v2    # "call":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    :cond_0
    goto :goto_0

    .line 86
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/csh/CshModuleBase;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onCallStateChanged: nConnectedCalls="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " mNPrevConnectedCalls="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/csh/CshModuleBase;->mNPrevConnectedCalls:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, p1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 89
    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    iget v2, p0, Lcom/sec/internal/ims/csh/CshModuleBase;->mNPrevConnectedCalls:I

    if-nez v2, :cond_2

    .line 90
    sget-object v2, Lcom/sec/internal/ims/csh/CshModuleBase;->LOG_TAG:Ljava/lang/String;

    const-string v3, "new call. CshCache init"

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 91
    iget-object v2, p0, Lcom/sec/internal/ims/csh/CshModuleBase;->mCache:Lcom/sec/internal/ims/csh/CshCache;

    invoke-virtual {v2}, Lcom/sec/internal/ims/csh/CshCache;->init()V

    .line 94
    :cond_2
    iput v0, p0, Lcom/sec/internal/ims/csh/CshModuleBase;->mNPrevConnectedCalls:I

    .line 96
    if-le v0, v1, :cond_3

    .line 97
    sget-object v2, Lcom/sec/internal/ims/csh/CshModuleBase;->LOG_TAG:Ljava/lang/String;

    const-string v3, "Multiparty call detected, disalbe csh."

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 98
    iput-boolean v1, p0, Lcom/sec/internal/ims/csh/CshModuleBase;->mIsDuringMultipartyCall:Z

    goto :goto_1

    .line 100
    :cond_3
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/sec/internal/ims/csh/CshModuleBase;->mIsDuringMultipartyCall:Z

    .line 102
    :goto_1
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/csh/CshModuleBase;->updateServiceStatus(I)V

    .line 103
    return-void
.end method

.method public onRemoteCapabilitiesChanged(Lcom/sec/ims/options/Capabilities;)V
    .locals 3
    .param p1, "cap"    # Lcom/sec/ims/options/Capabilities;

    .line 113
    sget-object v0, Lcom/sec/internal/ims/csh/CshModuleBase;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onRemoteCapabilitiesChanged: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 114
    iput-object p1, p0, Lcom/sec/internal/ims/csh/CshModuleBase;->mRemoteCapabilities:Lcom/sec/ims/options/Capabilities;

    .line 115
    iget v0, p0, Lcom/sec/internal/ims/csh/CshModuleBase;->mDefaultPhoneId:I

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/csh/CshModuleBase;->updateServiceStatus(I)V

    .line 116
    return-void
.end method

.method public putSession(Lcom/sec/internal/ims/csh/IContentShare;)V
    .locals 1
    .param p1, "session"    # Lcom/sec/internal/ims/csh/IContentShare;

    .line 57
    iget-object v0, p0, Lcom/sec/internal/ims/csh/CshModuleBase;->mCache:Lcom/sec/internal/ims/csh/CshCache;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/csh/CshCache;->putSession(Lcom/sec/internal/ims/csh/IContentShare;)V

    .line 58
    return-void
.end method

.method public start()V
    .locals 0

    .line 48
    invoke-super {p0}, Lcom/sec/internal/ims/ServiceModuleBase;->start()V

    .line 49
    return-void
.end method

.method public stop()V
    .locals 0

    .line 53
    invoke-super {p0}, Lcom/sec/internal/ims/ServiceModuleBase;->stop()V

    .line 54
    return-void
.end method

.method protected updateServiceStatus(I)V
    .locals 4
    .param p1, "phoneId"    # I

    .line 106
    sget-object v0, Lcom/sec/internal/ims/csh/CshModuleBase;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updateServiceStatus: mIsServiceReady="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/sec/internal/ims/csh/CshModuleBase;->mIsServiceReady:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", mEnabledFeatures="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/csh/CshModuleBase;->mEnabledFeatures:[J

    aget-wide v2, v2, p1

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ", mRemoteCapabilities="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/csh/CshModuleBase;->mRemoteCapabilities:Lcom/sec/ims/options/Capabilities;

    .line 108
    invoke-virtual {v2}, Lcom/sec/ims/options/Capabilities;->getFeature()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ", mIsDuringMultipartyCall="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/sec/internal/ims/csh/CshModuleBase;->mIsDuringMultipartyCall:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 106
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 110
    return-void
.end method
