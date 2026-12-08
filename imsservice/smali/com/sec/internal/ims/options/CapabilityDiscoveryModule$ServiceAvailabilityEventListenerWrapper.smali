.class Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;
.super Ljava/lang/Object;
.source "CapabilityDiscoveryModule.java"

# interfaces
.implements Lcom/sec/internal/ims/options/IServiceAvailabilityEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ServiceAvailabilityEventListenerWrapper"
.end annotation


# instance fields
.field private mProfileList:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mServiceAvailabilityEventListenerList:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/sec/internal/ims/options/IServiceAvailabilityEventListener;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)V
    .locals 1

    .line 4002
    iput-object p1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4003
    new-instance p1, Landroid/util/SparseArray;

    const/4 v0, 0x2

    invoke-direct {p1, v0}, Landroid/util/SparseArray;-><init>(I)V

    iput-object p1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;->mServiceAvailabilityEventListenerList:Landroid/util/SparseArray;

    .line 4004
    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1, v0}, Landroid/util/SparseArray;-><init>(I)V

    iput-object p1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;->mProfileList:Landroid/util/SparseArray;

    .line 4005
    return-void
.end method

.method static synthetic access$2800(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;ILjava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;
    .param p1, "x1"    # I
    .param p2, "x2"    # Ljava/lang/String;

    .line 3995
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;->attachServiceAvailabilityEventListener(ILjava/lang/String;)V

    return-void
.end method

.method static synthetic access$2900(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;
    .param p1, "x1"    # I

    .line 3995
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;->detachServiceAvailabilityEventListener(I)V

    return-void
.end method

.method static synthetic access$3000(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;
    .param p1, "x1"    # I

    .line 3995
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;->updateServiceAvailabilityEventListener(I)V

    return-void
.end method

.method private attach(ILjava/lang/String;)V
    .locals 5
    .param p1, "phoneId"    # I
    .param p2, "rcsProfile"    # Ljava/lang/String;

    .line 4024
    const/4 v0, 0x0

    .line 4026
    .local v0, "listener":Lcom/sec/internal/ims/options/IServiceAvailabilityEventListener;
    invoke-static {p2}, Lcom/sec/ims/settings/ImsProfile;->isRcsUpProfile(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "CapabilityDiscModule"

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 4027
    invoke-static {v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$300(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/options/CapabilityConfig;->getDefaultDisc(I)I

    move-result v1

    const/4 v3, 0x2

    if-eq v1, v3, :cond_0

    .line 4028
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "attaching ServiceAvailabilityEventListenerUp phoneId: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4029
    new-instance v1, Lcom/sec/internal/ims/options/ServiceAvailabilityEventListenerUp;

    iget-object v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-virtual {v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getLooper()Landroid/os/Looper;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-virtual {v3, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilitiesCache(I)Lcom/sec/internal/ims/options/CapabilitiesCache;

    move-result-object v3

    iget-object v4, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 4030
    invoke-static {v4}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$3200(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Lcom/sec/internal/ims/util/UriGenerator;

    move-result-object v4

    invoke-direct {v1, v2, v3, v4}, Lcom/sec/internal/ims/options/ServiceAvailabilityEventListenerUp;-><init>(Landroid/os/Looper;Lcom/sec/internal/ims/options/CapabilitiesCache;Lcom/sec/internal/ims/util/UriGenerator;)V

    move-object v0, v1

    goto :goto_0

    .line 4032
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "attaching ServiceAvailabilityEventListenerBasic phoneId: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4034
    new-instance v1, Lcom/sec/internal/ims/options/ServiceAvailabilityEventListenerBasic;

    invoke-direct {v1}, Lcom/sec/internal/ims/options/ServiceAvailabilityEventListenerBasic;-><init>()V

    move-object v0, v1

    .line 4037
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;->mServiceAvailabilityEventListenerList:Landroid/util/SparseArray;

    invoke-virtual {v1, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 4038
    return-void
.end method

.method private attachServiceAvailabilityEventListener(ILjava/lang/String;)V
    .locals 1
    .param p1, "phoneId"    # I
    .param p2, "rcsProfile"    # Ljava/lang/String;

    .line 4008
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$5200(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Lcom/sec/internal/ims/im/ImModule;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 4009
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;->mServiceAvailabilityEventListenerList:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    if-nez v0, :cond_0

    .line 4010
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$5200(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Lcom/sec/internal/ims/im/ImModule;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/sec/internal/ims/im/ImModule;->registerServiceAvailabilityEventListener(Lcom/sec/internal/ims/options/IServiceAvailabilityEventListener;)V

    .line 4013
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;->attach(ILjava/lang/String;)V

    .line 4014
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;->mProfileList:Landroid/util/SparseArray;

    invoke-virtual {v0, p1, p2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 4016
    :cond_1
    return-void
.end method

.method private detachServiceAvailabilityEventListener(I)V
    .locals 1
    .param p1, "phoneId"    # I

    .line 4041
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$5200(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Lcom/sec/internal/ims/im/ImModule;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;->mServiceAvailabilityEventListenerList:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 4042
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;->mServiceAvailabilityEventListenerList:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 4043
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;->mProfileList:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 4045
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;->mServiceAvailabilityEventListenerList:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    if-nez v0, :cond_0

    .line 4046
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$5200(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Lcom/sec/internal/ims/im/ImModule;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/sec/internal/ims/im/ImModule;->unregisterServiceAvailabilityEventListener(Lcom/sec/internal/ims/options/IServiceAvailabilityEventListener;)V

    .line 4049
    :cond_0
    return-void
.end method

.method private updateServiceAvailabilityEventListener(I)V
    .locals 1
    .param p1, "phoneId"    # I

    .line 4052
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$5200(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Lcom/sec/internal/ims/im/ImModule;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;->mServiceAvailabilityEventListenerList:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;->mProfileList:Landroid/util/SparseArray;

    .line 4053
    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 4054
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;->mProfileList:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-direct {p0, p1, v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;->attach(ILjava/lang/String;)V

    .line 4056
    :cond_0
    return-void
.end method


# virtual methods
.method public onServiceAvailabilityUpdate(Ljava/lang/String;Lcom/sec/ims/util/ImsUri;Ljava/util/Date;)V
    .locals 5
    .param p1, "ownIdentity"    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "uri"    # Lcom/sec/ims/util/ImsUri;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "timestamp"    # Ljava/util/Date;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 4061
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getPhoneId(Ljava/lang/String;)I

    move-result v0

    .line 4062
    .local v0, "phoneId":I
    const-string v1, "!"

    const-string v2, "CapabilityDiscModule"

    const/4 v3, -0x1

    if-ne v0, v3, :cond_0

    .line 4063
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onServiceAvailabilityUpdate: failed to find phoneId for ownIdentity: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4065
    invoke-static {p1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 4063
    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4066
    return-void

    .line 4069
    :cond_0
    iget-object v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;->mServiceAvailabilityEventListenerList:Landroid/util/SparseArray;

    invoke-virtual {v3, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 4070
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;->mServiceAvailabilityEventListenerList:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/options/IServiceAvailabilityEventListener;

    invoke-interface {v1, p1, p2, p3}, Lcom/sec/internal/ims/options/IServiceAvailabilityEventListener;->onServiceAvailabilityUpdate(Ljava/lang/String;Lcom/sec/ims/util/ImsUri;Ljava/util/Date;)V

    goto :goto_0

    .line 4073
    :cond_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onServiceAvailabilityUpdate: ServiceAvailability listener is not attached for ownIdentity: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4075
    invoke-static {p1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 4073
    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4077
    :goto_0
    return-void
.end method
