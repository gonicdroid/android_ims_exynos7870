.class public Lcom/sec/internal/ims/scab/CABModule;
.super Lcom/sec/internal/ims/ServiceModuleBase;
.source "CABModule.java"


# static fields
.field private static final EVENT_GETPROFILE:I = 0x3

.field private static final EVENT_SIM_READY:I = 0x1

.field private static final EVENT_SIM_REFRESH:I = 0x2

.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private mCABManager:Lcom/sec/ims/scab/CABManager;

.field private final mContext:Landroid/content/Context;

.field private mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 25
    const-class v0, Lcom/sec/internal/ims/scab/CABModule;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/scab/CABModule;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;)V
    .locals 0
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;

    .line 36
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/ServiceModuleBase;-><init>(Landroid/os/Looper;)V

    .line 37
    iput-object p2, p0, Lcom/sec/internal/ims/scab/CABModule;->mContext:Landroid/content/Context;

    .line 38
    return-void
.end method

.method static synthetic access$000(Lcom/sec/internal/ims/scab/CABModule;)Lcom/sec/ims/scab/CABManager;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/scab/CABModule;

    .line 24
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABModule;->mCABManager:Lcom/sec/ims/scab/CABManager;

    return-object v0
.end method

.method static synthetic access$100()Ljava/lang/String;
    .locals 1

    .line 24
    sget-object v0, Lcom/sec/internal/ims/scab/CABModule;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method private onProfileReady()V
    .locals 7

    .line 75
    sget-object v0, Lcom/sec/internal/ims/scab/CABModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onProfileReady: "

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 76
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABModule;->mContext:Landroid/content/Context;

    .line 77
    const/4 v1, 0x0

    const-string/jumbo v2, "services"

    const-string v3, ""

    invoke-static {v0, v1, v2, v3}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 78
    .local v0, "servicesFromGs":Ljava/lang/String;
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 79
    .local v2, "services":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-eqz v0, :cond_0

    .line 80
    const-string v3, ","

    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    array-length v4, v3

    move v5, v1

    :goto_0
    if-ge v5, v4, :cond_0

    aget-object v6, v3, v5

    .line 81
    .local v6, "service":Ljava/lang/String;
    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 80
    .end local v6    # "service":Ljava/lang/String;
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 85
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/util/os/ImsCscFeature;->getInstance()Lcom/sec/internal/ims/util/os/ImsCscFeature;

    move-result-object v3

    const-string v4, "CscFeature_IMS_ConfigMdmnType"

    invoke-virtual {v3, v1, v4}, Lcom/sec/internal/ims/util/os/ImsCscFeature;->getString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 87
    .local v1, "mdmnType":Ljava/lang/String;
    sget-object v3, Lcom/sec/internal/ims/scab/CABModule;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "mdmnType: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", services: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 88
    const-string v3, "Jansky"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 89
    const-string v3, "cab"

    invoke-interface {v2, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 90
    sget-object v3, Lcom/sec/internal/ims/scab/CABModule;->LOG_TAG:Ljava/lang/String;

    const-string v4, "has CAB profile defined, enable CAB"

    invoke-static {v3, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 92
    iget-object v3, p0, Lcom/sec/internal/ims/scab/CABModule;->mCABManager:Lcom/sec/ims/scab/CABManager;

    if-nez v3, :cond_2

    .line 93
    new-instance v3, Lcom/sec/ims/scab/CABManager;

    iget-object v4, p0, Lcom/sec/internal/ims/scab/CABModule;->mContext:Landroid/content/Context;

    invoke-direct {v3, v4}, Lcom/sec/ims/scab/CABManager;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/sec/internal/ims/scab/CABModule;->mCABManager:Lcom/sec/ims/scab/CABManager;

    .line 94
    iget-object v3, p0, Lcom/sec/internal/ims/scab/CABModule;->mCABManager:Lcom/sec/ims/scab/CABManager;

    new-instance v4, Lcom/sec/internal/ims/scab/CABModule$1;

    invoke-direct {v4, p0}, Lcom/sec/internal/ims/scab/CABModule$1;-><init>(Lcom/sec/internal/ims/scab/CABModule;)V

    invoke-virtual {v3, v4}, Lcom/sec/ims/scab/CABManager;->setCABServiceListener(Lcom/sec/ims/scab/CABManager$CABServiceListener;)V

    .line 105
    iget-object v3, p0, Lcom/sec/internal/ims/scab/CABModule;->mCABManager:Lcom/sec/ims/scab/CABManager;

    invoke-virtual {v3}, Lcom/sec/ims/scab/CABManager;->connectService()V

    goto :goto_1

    .line 108
    :cond_1
    sget-object v3, Lcom/sec/internal/ims/scab/CABModule;->LOG_TAG:Ljava/lang/String;

    const-string v4, "no CAB profile defined, disable CAB"

    invoke-static {v3, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 110
    :cond_2
    :goto_1
    return-void
.end method

.method private onSimReady(Z)V
    .locals 3
    .param p1, "isAbsent"    # Z

    .line 113
    sget-object v0, Lcom/sec/internal/ims/scab/CABModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onSimReady: isAbsent "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 114
    if-eqz p1, :cond_0

    .line 115
    return-void

    .line 117
    :cond_0
    const/4 v0, 0x3

    const-wide/16 v1, 0x320

    invoke-virtual {p0, v0, v1, v2}, Lcom/sec/internal/ims/scab/CABModule;->sendEmptyMessageDelayed(IJ)Z

    .line 118
    return-void
.end method

.method private onSimRefresh()V
    .locals 2

    .line 121
    sget-object v0, Lcom/sec/internal/ims/scab/CABModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "onSimRefresh"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 122
    return-void
.end method


# virtual methods
.method public getServicesRequiring()[Ljava/lang/String;
    .locals 1

    .line 42
    const-string v0, "cab"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public handleIntent(Landroid/content/Intent;)V
    .locals 2
    .param p1, "intent"    # Landroid/content/Intent;

    .line 49
    sget-object v0, Lcom/sec/internal/ims/scab/CABModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleIntent"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 50
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 54
    invoke-super {p0, p1}, Lcom/sec/internal/ims/ServiceModuleBase;->handleMessage(Landroid/os/Message;)V

    .line 55
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eq v0, v2, :cond_2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 68
    :cond_0
    invoke-direct {p0}, Lcom/sec/internal/ims/scab/CABModule;->onProfileReady()V

    goto :goto_0

    .line 65
    :cond_1
    invoke-direct {p0}, Lcom/sec/internal/ims/scab/CABModule;->onSimRefresh()V

    .line 66
    goto :goto_0

    .line 57
    :cond_2
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/scab/CABModule;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 58
    sget-object v0, Lcom/sec/internal/ims/scab/CABModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Sim refresh is ongoing. SIM readyretry after"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 59
    const-wide/16 v0, 0x320

    invoke-virtual {p0, v2, v0, v1}, Lcom/sec/internal/ims/scab/CABModule;->sendEmptyMessageDelayed(IJ)Z

    .line 60
    goto :goto_0

    .line 62
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABModule;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->hasNoSim()Z

    move-result v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/scab/CABModule;->onSimReady(Z)V

    .line 63
    nop

    .line 72
    :goto_0
    return-void
.end method

.method public init()V
    .locals 3

    .line 132
    invoke-super {p0}, Lcom/sec/internal/ims/ServiceModuleBase;->init()V

    .line 133
    sget-object v0, Lcom/sec/internal/ims/scab/CABModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "init"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 134
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/scab/CABModule;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    .line 135
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABModule;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, p0, v2, v1}, Lcom/sec/internal/ims/imsservice/SimManager;->registerForSimReady(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 136
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABModule;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    const/4 v2, 0x2

    invoke-virtual {v0, p0, v2, v1}, Lcom/sec/internal/ims/imsservice/SimManager;->registerForSimRefresh(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 137
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABModule;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    invoke-virtual {v0, p0, v2, v1}, Lcom/sec/internal/ims/imsservice/SimManager;->registerForSimRemoved(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 138
    return-void
.end method

.method public onConfigured(I)V
    .locals 2
    .param p1, "phoneId"    # I

    .line 160
    invoke-super {p0, p1}, Lcom/sec/internal/ims/ServiceModuleBase;->onConfigured(I)V

    .line 161
    sget-object v0, Lcom/sec/internal/ims/scab/CABModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onConfigured"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 162
    return-void
.end method

.method public onDeregistered(Lcom/sec/ims/ImsRegistration;I)V
    .locals 2
    .param p1, "regiInfo"    # Lcom/sec/ims/ImsRegistration;
    .param p2, "errorCode"    # I

    .line 154
    invoke-super {p0, p1, p2}, Lcom/sec/internal/ims/ServiceModuleBase;->onDeregistered(Lcom/sec/ims/ImsRegistration;I)V

    .line 155
    sget-object v0, Lcom/sec/internal/ims/scab/CABModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onDeregistered"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 156
    return-void
.end method

.method public onRegistered(Lcom/sec/ims/ImsRegistration;)V
    .locals 2
    .param p1, "regiInfo"    # Lcom/sec/ims/ImsRegistration;

    .line 148
    invoke-super {p0, p1}, Lcom/sec/internal/ims/ServiceModuleBase;->onRegistered(Lcom/sec/ims/ImsRegistration;)V

    .line 149
    sget-object v0, Lcom/sec/internal/ims/scab/CABModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onRegistered"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 150
    return-void
.end method

.method public start()V
    .locals 2

    .line 126
    invoke-super {p0}, Lcom/sec/internal/ims/ServiceModuleBase;->start()V

    .line 127
    sget-object v0, Lcom/sec/internal/ims/scab/CABModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 128
    return-void
.end method

.method public stop()V
    .locals 2

    .line 142
    invoke-super {p0}, Lcom/sec/internal/ims/ServiceModuleBase;->stop()V

    .line 143
    sget-object v0, Lcom/sec/internal/ims/scab/CABModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "stop"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 144
    return-void
.end method
