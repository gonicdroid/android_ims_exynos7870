.class public Lcom/sec/internal/ims/imsservice/ServiceModuleManager;
.super Landroid/os/Handler;
.source "ServiceModuleManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/imsservice/ServiceModuleManager$SimEventListener;
    }
.end annotation


# static fields
.field private static final EVT_CONFIG_CHANGED:I = 0x2

.field private static final EVT_IMS_SWITCH_UPDATED:I = 0x1

.field private static final EVT_SIM_READY:I = 0x3

.field private static final IMS_SETTINGS_UPDATED:Ljava/lang/String; = "android.intent.action.IMS_SETTINGS_UPDATED"

.field private static final LOG_TAG:Ljava/lang/String; = "ServiceModuleManager"

.field private static OBSERVE_DM_SET:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static OBSERVE_PREFIX_DM_SET:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mAutoConfigCompletedList:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private mBinders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/os/Binder;",
            ">;"
        }
    .end annotation
.end field

.field private mCdm:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

.field private mConfigObserver:Landroid/database/ContentObserver;

.field private final mContext:Landroid/content/Context;

.field private mLastImsServiceSwitches:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/content/ContentValues;",
            ">;"
        }
    .end annotation
.end field

.field private mServiceModules:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/ServiceModuleBase;",
            ">;"
        }
    .end annotation
.end field

.field private mSimEventListener:Lcom/sec/internal/ims/imsservice/ServiceModuleManager$SimEventListener;

.field private mSimManagers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/imsservice/SimManager;",
            ">;"
        }
    .end annotation
.end field

.field private mStarted:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 91
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->OBSERVE_DM_SET:Ljava/util/Set;

    .line 92
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->OBSERVE_PREFIX_DM_SET:Ljava/util/Set;

    .line 94
    sget-object v0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->OBSERVE_DM_SET:Ljava/util/Set;

    const-string v1, "EAB_SETTING"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 95
    sget-object v0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->OBSERVE_DM_SET:Ljava/util/Set;

    const-string v1, "LVC_ENABLED"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 96
    sget-object v0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->OBSERVE_DM_SET:Ljava/util/Set;

    const-string v1, "VOLTE_ENABLED"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 97
    sget-object v0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->OBSERVE_DM_SET:Ljava/util/Set;

    const-string v1, "CAP_CACHE_EXP"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 98
    sget-object v0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->OBSERVE_DM_SET:Ljava/util/Set;

    const-string v1, "CAP_POLL_INTERVAL"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 99
    sget-object v0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->OBSERVE_DM_SET:Ljava/util/Set;

    const-string v1, "SRC_THROTTLE_PUBLISH"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 100
    sget-object v0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->OBSERVE_DM_SET:Ljava/util/Set;

    const-string v1, "SUBSCRIBE_MAX_ENTRY"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 101
    sget-object v0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->OBSERVE_DM_SET:Ljava/util/Set;

    const-string v1, "AVAIL_CACHE_EXP"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 102
    sget-object v0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->OBSERVE_DM_SET:Ljava/util/Set;

    const-string v1, "POLL_LIST_SUB_EXP"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 103
    sget-object v0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->OBSERVE_DM_SET:Ljava/util/Set;

    const-string v1, "PUBLISH_TIMER"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 104
    sget-object v0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->OBSERVE_DM_SET:Ljava/util/Set;

    const-string v1, "PUBLISH_TIMER_EXTEND"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 105
    sget-object v0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->OBSERVE_DM_SET:Ljava/util/Set;

    const-string v1, "PUBLISH_ERR_RETRY_TIMER"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 106
    sget-object v0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->OBSERVE_DM_SET:Ljava/util/Set;

    const-string v1, "CAP_DISCOVERY"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 109
    sget-object v0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->OBSERVE_PREFIX_DM_SET:Ljava/util/Set;

    const-string v1, "omadm/./3GPP_IMS/EAB_SETTING"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 110
    sget-object v0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->OBSERVE_PREFIX_DM_SET:Ljava/util/Set;

    const-string v1, "omadm/./3GPP_IMS/LVC_ENABLED"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 111
    sget-object v0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->OBSERVE_PREFIX_DM_SET:Ljava/util/Set;

    const-string v1, "omadm/./3GPP_IMS/VOLTE_ENABLED"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 112
    sget-object v0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->OBSERVE_PREFIX_DM_SET:Ljava/util/Set;

    const-string v1, "omadm/./3GPP_IMS/CAP_CACHE_EXP"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 113
    sget-object v0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->OBSERVE_PREFIX_DM_SET:Ljava/util/Set;

    const-string v1, "omadm/./3GPP_IMS/CAP_POLL_INTERVAL"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 114
    sget-object v0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->OBSERVE_PREFIX_DM_SET:Ljava/util/Set;

    const-string v1, "omadm/./3GPP_IMS/SRC_THROTTLE_PUBLISH"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 115
    sget-object v0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->OBSERVE_PREFIX_DM_SET:Ljava/util/Set;

    const-string v1, "omadm/./3GPP_IMS/SUBSCRIBE_MAX_ENTRY"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 116
    sget-object v0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->OBSERVE_PREFIX_DM_SET:Ljava/util/Set;

    const-string v1, "omadm/./3GPP_IMS/AVAIL_CACHE_EXP"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 117
    sget-object v0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->OBSERVE_PREFIX_DM_SET:Ljava/util/Set;

    const-string v1, "omadm/./3GPP_IMS/POLL_LIST_SUB_EXP"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 118
    sget-object v0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->OBSERVE_PREFIX_DM_SET:Ljava/util/Set;

    const-string v1, "omadm/./3GPP_IMS/PUBLISH_TIMER"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 119
    sget-object v0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->OBSERVE_PREFIX_DM_SET:Ljava/util/Set;

    const-string v1, "omadm/./3GPP_IMS/PUBLISH_TIMER_EXTEND"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 120
    sget-object v0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->OBSERVE_PREFIX_DM_SET:Ljava/util/Set;

    const-string v1, "omadm/./3GPP_IMS/PUBLISH_ERR_RETRY_TIMER"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 121
    sget-object v0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->OBSERVE_PREFIX_DM_SET:Ljava/util/Set;

    const-string v1, "omadm/./3GPP_IMS/CAP_DISCOVERY"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 122
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/util/List;Landroid/os/Looper;)V
    .locals 8
    .param p1, "context"    # Landroid/content/Context;
    .param p3, "looper"    # Landroid/os/Looper;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/imsservice/SimManager;",
            ">;",
            "Landroid/os/Looper;",
            ")V"
        }
    .end annotation

    .line 148
    .local p2, "simManagers":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/SimManager;>;"
    invoke-direct {p0, p3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 125
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mServiceModules:Ljava/util/List;

    .line 126
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mBinders:Ljava/util/Map;

    .line 127
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mCdm:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 129
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mStarted:Z

    .line 130
    new-instance v2, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v2}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v2, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mAutoConfigCompletedList:Ljava/util/Map;

    .line 131
    new-instance v2, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v2}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v2, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mLastImsServiceSwitches:Ljava/util/Map;

    .line 132
    new-instance v2, Lcom/sec/internal/ims/imsservice/ServiceModuleManager$SimEventListener;

    invoke-direct {v2, p0, v0}, Lcom/sec/internal/ims/imsservice/ServiceModuleManager$SimEventListener;-><init>(Lcom/sec/internal/ims/imsservice/ServiceModuleManager;Lcom/sec/internal/ims/imsservice/ServiceModuleManager$1;)V

    iput-object v2, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mSimEventListener:Lcom/sec/internal/ims/imsservice/ServiceModuleManager$SimEventListener;

    .line 133
    new-instance v2, Lcom/sec/internal/ims/imsservice/ServiceModuleManager$1;

    invoke-direct {v2, p0, p0}, Lcom/sec/internal/ims/imsservice/ServiceModuleManager$1;-><init>(Lcom/sec/internal/ims/imsservice/ServiceModuleManager;Landroid/os/Handler;)V

    iput-object v2, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mConfigObserver:Landroid/database/ContentObserver;

    .line 150
    const-string v2, "ServiceModuleManager"

    const-string v3, "created"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 152
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mContext:Landroid/content/Context;

    .line 155
    iput-object p2, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mSimManagers:Ljava/util/List;

    .line 156
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mSimManagers:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/SimManager;

    .line 157
    .local v4, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/SimManager;->isSimLoaded()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 158
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v5

    .line 159
    .local v5, "phoneId":I
    const/4 v6, 0x3

    invoke-virtual {p0, v6, v5, v1, v0}, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v6

    invoke-virtual {p0, v6}, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->sendMessage(Landroid/os/Message;)Z

    .line 160
    const-string v6, "SIM is ready subId:"

    invoke-static {v2, v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 162
    .end local v5    # "phoneId":I
    :cond_0
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mSimEventListener:Lcom/sec/internal/ims/imsservice/ServiceModuleManager$SimEventListener;

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/imsservice/SimManager;->registerSimCardEventListener(Lcom/sec/internal/ims/imsservice/ISimEventListener;)V

    .line 163
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mLastImsServiceSwitches:Ljava/util/Map;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    new-instance v7, Landroid/content/ContentValues;

    invoke-direct {v7}, Landroid/content/ContentValues;-><init>()V

    invoke-interface {v5, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 165
    .end local v4    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    goto :goto_0

    .line 166
    :cond_1
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->registerConfigObserver()V

    .line 167
    return-void
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/imsservice/ServiceModuleManager;)Landroid/content/Context;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/ServiceModuleManager;

    .line 85
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method private getSimManager(I)Lcom/sec/internal/ims/imsservice/SimManager;
    .locals 3
    .param p1, "phoneId"    # I

    .line 170
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mSimManagers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/SimManager;

    .line 171
    .local v1, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v2

    if-ne v2, p1, :cond_0

    .line 172
    return-object v1

    .line 174
    .end local v1    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    :cond_0
    goto :goto_0

    .line 176
    :cond_1
    const-string v0, "ServiceModuleManager"

    const-string v1, "SimManager is not exist. Return null.."

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 177
    const/4 v0, 0x0

    return-object v0
.end method

.method private needRegistrationNotification(Lcom/sec/internal/ims/ServiceModuleBase;Ljava/util/Set;)Z
    .locals 3
    .param p1, "module"    # Lcom/sec/internal/ims/ServiceModuleBase;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/ServiceModuleBase;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 354
    .local p2, "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    new-instance v0, Ljava/util/HashSet;

    invoke-virtual {p1}, Lcom/sec/internal/ims/ServiceModuleBase;->getServicesRequiring()[Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 356
    .local v0, "dst":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Service not matched. Not notified to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/ServiceModuleBase;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ServiceModuleManager"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 358
    invoke-static {p2, v0}, Ljava/util/Collections;->disjoint(Ljava/util/Collection;Ljava/util/Collection;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    return v1
.end method

.method private onSimReady(I)V
    .locals 3
    .param p1, "phoneId"    # I

    .line 721
    const-string v0, "ServiceModuleManager"

    const-string v1, "ServiceModuleManager : onSimReady"

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 722
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mServiceModules:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/ServiceModuleBase;

    .line 723
    .local v1, "module":Lcom/sec/internal/ims/ServiceModuleBase;
    invoke-virtual {v1}, Lcom/sec/internal/ims/ServiceModuleBase;->isRunning()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 724
    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/ServiceModuleBase;->onSimReady(I)V

    .line 726
    .end local v1    # "module":Lcom/sec/internal/ims/ServiceModuleBase;
    :cond_0
    goto :goto_0

    .line 727
    :cond_1
    return-void
.end method

.method private registerConfigObserver()V
    .locals 7

    .line 181
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 183
    .local v0, "cr":Landroid/content/ContentResolver;
    sget-object v1, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->OBSERVE_DM_SET:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    const-string v4, "content://com.samsung.rcs.dmconfigurationprovider/"

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 184
    .local v2, "dm":Ljava/lang/String;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mConfigObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v4, v3, v5}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 185
    .end local v2    # "dm":Ljava/lang/String;
    goto :goto_0

    .line 186
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->OBSERVE_PREFIX_DM_SET:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 187
    .local v2, "prefix_dm":Ljava/lang/String;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mConfigObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v5, v3, v6}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 188
    .end local v2    # "prefix_dm":Ljava/lang/String;
    goto :goto_1

    .line 189
    :cond_1
    return-void
.end method


# virtual methods
.method public cleanUpModules()V
    .locals 3

    .line 755
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mServiceModules:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/ServiceModuleBase;

    .line 756
    .local v1, "module":Lcom/sec/internal/ims/ServiceModuleBase;
    invoke-virtual {v1}, Lcom/sec/internal/ims/ServiceModuleBase;->isRunning()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 757
    invoke-virtual {v1}, Lcom/sec/internal/ims/ServiceModuleBase;->cleanUp()V

    .line 759
    .end local v1    # "module":Lcom/sec/internal/ims/ServiceModuleBase;
    :cond_0
    goto :goto_0

    .line 760
    :cond_1
    return-void
.end method

.method public createServiceModules(Lcom/sec/internal/ims/imsservice/IRegistrationManager;)V
    .locals 13
    .param p1, "regMan"    # Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    .line 192
    const-string v0, "ServiceModuleManager"

    const-string v1, "createServiceModules"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 196
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "ServiceModule"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 197
    .local v0, "thread":Landroid/os/HandlerThread;
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 199
    new-instance v1, Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2, v3}, Lcom/sec/internal/ims/im/ImModule;-><init>(Landroid/os/Looper;Landroid/content/Context;)V

    .line 200
    .local v1, "imModule":Lcom/sec/internal/ims/im/ImModule;
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mServiceModules:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 202
    new-instance v2, Lcom/sec/internal/ims/gls/GlsModule;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v3

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mContext:Landroid/content/Context;

    invoke-direct {v2, v3, v4}, Lcom/sec/internal/ims/gls/GlsModule;-><init>(Landroid/os/Looper;Landroid/content/Context;)V

    .line 203
    .local v2, "glsModule":Lcom/sec/internal/ims/gls/GlsModule;
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mServiceModules:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 205
    new-instance v3, Lcom/sec/internal/ims/options/OptionsModule;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/sec/internal/ims/options/OptionsModule;-><init>(Landroid/os/Looper;)V

    .line 206
    .local v3, "options":Lcom/sec/internal/ims/ServiceModuleBase;
    new-instance v4, Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v5

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mContext:Landroid/content/Context;

    invoke-direct {v4, v5, v6}, Lcom/sec/internal/ims/presence/PresenceModule;-><init>(Landroid/os/Looper;Landroid/content/Context;)V

    .line 208
    .local v4, "presence":Lcom/sec/internal/ims/ServiceModuleBase;
    new-instance v11, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v6

    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mContext:Landroid/content/Context;

    move-object v8, v3

    check-cast v8, Lcom/sec/internal/ims/options/OptionsModule;

    move-object v9, v4

    check-cast v9, Lcom/sec/internal/ims/presence/PresenceModule;

    move-object v5, v11

    move-object v10, p1

    invoke-direct/range {v5 .. v10}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/options/OptionsModule;Lcom/sec/internal/ims/presence/PresenceModule;Lcom/sec/internal/ims/imsservice/IRegistrationManager;)V

    iput-object v11, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mCdm:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 210
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mServiceModules:Ljava/util/List;

    invoke-interface {v5, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 211
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mServiceModules:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 213
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mBinders:Ljava/util/Map;

    new-instance v6, Lcom/sec/internal/ims/options/CapabilityDiscoveryService;

    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mCdm:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-direct {v6, v7}, Lcom/sec/internal/ims/options/CapabilityDiscoveryService;-><init>(Lcom/sec/internal/ims/ServiceModuleBase;)V

    const-string/jumbo v7, "options"

    invoke-interface {v5, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 214
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mBinders:Ljava/util/Map;

    new-instance v6, Lcom/sec/internal/ims/presence/PresenceService;

    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mCdm:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-direct {v6, v7}, Lcom/sec/internal/ims/presence/PresenceService;-><init>(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)V

    const-string/jumbo v7, "presence"

    invoke-interface {v5, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 216
    new-instance v5, Lcom/sec/internal/ims/euc/EucModule;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v6

    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mContext:Landroid/content/Context;

    invoke-direct {v5, v6, v7}, Lcom/sec/internal/ims/euc/EucModule;-><init>(Landroid/os/Looper;Landroid/content/Context;)V

    .line 217
    .local v5, "module":Lcom/sec/internal/ims/ServiceModuleBase;
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mServiceModules:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 219
    new-instance v6, Lcom/sec/internal/ims/sms/SmsServiceModule;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v7

    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mContext:Landroid/content/Context;

    invoke-direct {v6, v7, v8}, Lcom/sec/internal/ims/sms/SmsServiceModule;-><init>(Landroid/os/Looper;Landroid/content/Context;)V

    move-object v5, v6

    .line 220
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mServiceModules:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 221
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mBinders:Ljava/util/Map;

    new-instance v7, Lcom/sec/internal/ims/sms/SmsService;

    invoke-direct {v7, v5}, Lcom/sec/internal/ims/sms/SmsService;-><init>(Lcom/sec/internal/ims/ServiceModuleBase;)V

    const-string/jumbo v8, "smsip"

    invoke-interface {v6, v8, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 223
    new-instance v6, Lcom/sec/internal/ims/session/SessionModule;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v7

    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mContext:Landroid/content/Context;

    invoke-direct {v6, v7, v8}, Lcom/sec/internal/ims/session/SessionModule;-><init>(Landroid/os/Looper;Landroid/content/Context;)V

    move-object v5, v6

    .line 224
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mServiceModules:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 227
    new-instance v6, Lcom/sec/internal/ims/scab/CABModule;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v7

    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mContext:Landroid/content/Context;

    invoke-direct {v6, v7, v8}, Lcom/sec/internal/ims/scab/CABModule;-><init>(Landroid/os/Looper;Landroid/content/Context;)V

    move-object v5, v6

    .line 228
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mServiceModules:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 231
    new-instance v6, Lcom/sec/internal/ims/cmstore/CmsModule;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v7

    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mContext:Landroid/content/Context;

    invoke-direct {v6, v7, v8}, Lcom/sec/internal/ims/cmstore/CmsModule;-><init>(Landroid/os/Looper;Landroid/content/Context;)V

    move-object v5, v6

    .line 232
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mServiceModules:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 235
    new-instance v6, Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v8

    iget-object v9, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mContext:Landroid/content/Context;

    .line 236
    invoke-static {v9}, Lcom/sec/internal/ims/util/os/TelephonyManagerWrapper;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/util/os/ITelephonyManager;

    move-result-object v10

    .line 237
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getPdnController()Lcom/sec/internal/ims/imsservice/PdnController;

    move-result-object v12

    move-object v7, v6

    move-object v11, p1

    invoke-direct/range {v7 .. v12}, Lcom/sec/internal/ims/volte2/VolteServiceModule;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/imsservice/PdnController;)V

    move-object v5, v6

    .line 238
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mServiceModules:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 240
    new-instance v6, Lcom/sec/internal/ims/volte2/VolteService;

    invoke-direct {v6, v5}, Lcom/sec/internal/ims/volte2/VolteService;-><init>(Lcom/sec/internal/ims/ServiceModuleBase;)V

    .line 241
    .local v6, "volteService":Lcom/sec/internal/ims/volte2/VolteService;
    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mBinders:Ljava/util/Map;

    const-string v8, "mmtel"

    invoke-interface {v7, v8, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 244
    new-instance v7, Lcom/sec/internal/ims/openapi/ImsStatusServiceModule;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v8

    iget-object v9, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mContext:Landroid/content/Context;

    .line 245
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v10

    invoke-direct {v7, v8, v9, v6, v10}, Lcom/sec/internal/ims/openapi/ImsStatusServiceModule;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/ims/volte2/IVolteService;Lcom/sec/ims/IImsService;)V

    move-object v5, v7

    .line 246
    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mServiceModules:Ljava/util/List;

    invoke-interface {v7, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 247
    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mBinders:Ljava/util/Map;

    new-instance v8, Lcom/sec/internal/ims/openapi/ImsStatusService;

    invoke-direct {v8, v5}, Lcom/sec/internal/ims/openapi/ImsStatusService;-><init>(Lcom/sec/internal/ims/ServiceModuleBase;)V

    const-string v9, "ImsStatus"

    invoke-interface {v7, v9, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 249
    new-instance v7, Lcom/sec/internal/ims/csh/ImageShareModule;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v8

    iget-object v9, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mContext:Landroid/content/Context;

    invoke-direct {v7, v8, v9}, Lcom/sec/internal/ims/csh/ImageShareModule;-><init>(Landroid/os/Looper;Landroid/content/Context;)V

    move-object v5, v7

    .line 250
    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mServiceModules:Ljava/util/List;

    invoke-interface {v7, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 252
    new-instance v7, Lcom/sec/internal/ims/csh/VideoShareModule;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v8

    iget-object v9, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mContext:Landroid/content/Context;

    invoke-direct {v7, v8, v9}, Lcom/sec/internal/ims/csh/VideoShareModule;-><init>(Landroid/os/Looper;Landroid/content/Context;)V

    move-object v5, v7

    .line 253
    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mServiceModules:Ljava/util/List;

    invoke-interface {v7, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 254
    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mBinders:Ljava/util/Map;

    new-instance v8, Lcom/sec/internal/ims/csh/VshBinderFuntions;

    invoke-direct {v8, v5}, Lcom/sec/internal/ims/csh/VshBinderFuntions;-><init>(Lcom/sec/internal/ims/ServiceModuleBase;)V

    const-string/jumbo v9, "vs"

    invoke-interface {v7, v9, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 256
    new-instance v7, Lcom/sec/internal/tapi/service/api/TapiServiceManager;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v8

    iget-object v9, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mContext:Landroid/content/Context;

    invoke-direct {v7, v8, v9}, Lcom/sec/internal/tapi/service/api/TapiServiceManager;-><init>(Landroid/os/Looper;Landroid/content/Context;)V

    move-object v5, v7

    .line 257
    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mServiceModules:Ljava/util/List;

    invoke-interface {v7, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 260
    new-instance v7, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v8

    iget-object v9, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mContext:Landroid/content/Context;

    invoke-direct {v7, v8, v9}, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;-><init>(Landroid/os/Looper;Landroid/content/Context;)V

    move-object v5, v7

    .line 261
    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mServiceModules:Ljava/util/List;

    invoke-interface {v7, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 263
    new-instance v7, Lcom/sec/internal/ims/openapi/OpenApiService;

    invoke-direct {v7, v5}, Lcom/sec/internal/ims/openapi/OpenApiService;-><init>(Lcom/sec/internal/ims/ServiceModuleBase;)V

    .line 264
    .local v7, "openApiService":Lcom/sec/internal/ims/openapi/OpenApiService;
    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mBinders:Ljava/util/Map;

    const-string v9, "OpenApi"

    invoke-interface {v8, v9, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 267
    new-instance v8, Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v9

    iget-object v10, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mContext:Landroid/content/Context;

    invoke-direct {v8, v9, v10}, Lcom/sec/internal/ims/ss/UtServiceModule;-><init>(Landroid/os/Looper;Landroid/content/Context;)V

    move-object v5, v8

    .line 268
    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mServiceModules:Ljava/util/List;

    invoke-interface {v8, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 269
    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mBinders:Ljava/util/Map;

    new-instance v9, Lcom/sec/internal/ims/ss/UtService;

    invoke-direct {v9, v5}, Lcom/sec/internal/ims/ss/UtService;-><init>(Lcom/sec/internal/ims/ServiceModuleBase;)V

    const-string/jumbo v10, "ss"

    invoke-interface {v8, v10, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 272
    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mServiceModules:Ljava/util/List;

    iget-object v9, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mCdm:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-interface {v8, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 274
    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mServiceModules:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_0

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/sec/internal/ims/ServiceModuleBase;

    .line 275
    .local v9, "m":Lcom/sec/internal/ims/ServiceModuleBase;
    invoke-virtual {v9}, Lcom/sec/internal/ims/ServiceModuleBase;->init()V

    .line 276
    .end local v9    # "m":Lcom/sec/internal/ims/ServiceModuleBase;
    goto :goto_0

    .line 277
    :cond_0
    return-void
.end method

.method public dump()V
    .locals 3

    .line 550
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mServiceModules:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/ServiceModuleBase;

    .line 551
    .local v1, "module":Lcom/sec/internal/ims/ServiceModuleBase;
    invoke-virtual {v1}, Lcom/sec/internal/ims/ServiceModuleBase;->isRunning()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 552
    invoke-virtual {v1}, Lcom/sec/internal/ims/ServiceModuleBase;->dump()V

    .line 554
    .end local v1    # "module":Lcom/sec/internal/ims/ServiceModuleBase;
    :cond_0
    goto :goto_0

    .line 555
    :cond_1
    return-void
.end method

.method public getAllServiceModules()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/ServiceModuleBase;",
            ">;"
        }
    .end annotation

    .line 546
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mServiceModules:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getBinder(Ljava/lang/String;)Landroid/os/Binder;
    .locals 1
    .param p1, "service"    # Ljava/lang/String;

    .line 328
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->getBinder(Ljava/lang/String;Ljava/lang/String;)Landroid/os/Binder;

    move-result-object v0

    return-object v0
.end method

.method public declared-synchronized getBinder(Ljava/lang/String;Ljava/lang/String;)Landroid/os/Binder;
    .locals 4
    .param p1, "service"    # Ljava/lang/String;
    .param p2, "aux"    # Ljava/lang/String;

    monitor-enter p0

    .line 332
    move-object v0, p1

    .line 334
    .local v0, "serviceName":Ljava/lang/String;
    if-eqz p2, :cond_0

    .line 335
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object v0, v1

    .line 337
    .end local p0    # "this":Lcom/sec/internal/ims/imsservice/ServiceModuleManager;
    :cond_0
    const-string v1, "ServiceModuleManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getBinder for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 339
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mBinders:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Binder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v1

    .line 331
    .end local v0    # "serviceName":Ljava/lang/String;
    .end local p1    # "service":Ljava/lang/String;
    .end local p2    # "aux":Ljava/lang/String;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public getServiceModule(Ljava/lang/String;)Landroid/os/Handler;
    .locals 3
    .param p1, "service"    # Ljava/lang/String;

    .line 537
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mServiceModules:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/ServiceModuleBase;

    .line 538
    .local v1, "module":Lcom/sec/internal/ims/ServiceModuleBase;
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 539
    return-object v1

    .line 541
    .end local v1    # "module":Lcom/sec/internal/ims/ServiceModuleBase;
    :cond_0
    goto :goto_0

    .line 542
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public handleIntent(Landroid/content/Intent;)V
    .locals 3
    .param p1, "intent"    # Landroid/content/Intent;

    .line 527
    const-string v0, "ServiceModuleManager"

    const-string v1, "handleIntent:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 529
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mServiceModules:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/ServiceModuleBase;

    .line 530
    .local v1, "module":Lcom/sec/internal/ims/ServiceModuleBase;
    invoke-virtual {v1}, Lcom/sec/internal/ims/ServiceModuleBase;->isRunning()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 531
    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/ServiceModuleBase;->handleIntent(Landroid/content/Intent;)V

    .line 533
    .end local v1    # "module":Lcom/sec/internal/ims/ServiceModuleBase;
    :cond_0
    goto :goto_0

    .line 534
    :cond_1
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 4
    .param p1, "msg"    # Landroid/os/Message;

    .line 731
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleMessage: evt="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ServiceModuleManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 733
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x1

    if-eq v0, v2, :cond_2

    const/4 v3, 0x2

    if-eq v0, v3, :cond_1

    const/4 v2, 0x3

    if-eq v0, v2, :cond_0

    goto :goto_0

    .line 744
    :cond_0
    const-string v0, "ON SIM READY"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 745
    iget v0, p1, Landroid/os/Message;->arg1:I

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->onSimReady(I)V

    .line 746
    goto :goto_0

    .line 740
    :cond_1
    iget v0, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {p0, v2, v0}, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->notifyConfigured(ZI)V

    .line 741
    goto :goto_0

    .line 735
    :cond_2
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/net/Uri;

    invoke-static {v0}, Lcom/sec/internal/ims/config/ImsUtil;->getSimSlotFromUri(Landroid/net/Uri;)I

    move-result v0

    .line 736
    .local v0, "phoneId":I
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->onImsSwitchUpdated(I)V

    .line 737
    nop

    .line 750
    .end local v0    # "phoneId":I
    :goto_0
    return-void
.end method

.method public notifyAutoConfigDone(I)V
    .locals 3
    .param p1, "phoneId"    # I

    .line 564
    const-string v0, "ServiceModuleManager"

    const-string v1, "notifyAutoConfigDone"

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 565
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mAutoConfigCompletedList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 566
    return-void
.end method

.method public notifyCallStateChanged(Ljava/util/List;I)V
    .locals 2
    .param p2, "phoneId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;",
            ">;I)V"
        }
    .end annotation

    .line 558
    .local p1, "calls":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mServiceModules:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/ServiceModuleBase;

    .line 559
    .local v1, "module":Lcom/sec/internal/ims/ServiceModuleBase;
    invoke-virtual {v1, p2, p1}, Lcom/sec/internal/ims/ServiceModuleBase;->onCallStateChanged(ILjava/util/List;)V

    .line 560
    .end local v1    # "module":Lcom/sec/internal/ims/ServiceModuleBase;
    goto :goto_0

    .line 561
    :cond_0
    return-void
.end method

.method public notifyConfigChanged(Ljava/lang/String;I)V
    .locals 3
    .param p1, "dmUri"    # Ljava/lang/String;
    .param p2, "phoneId"    # I

    .line 471
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "notifyConfigChanged: dmUri "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ServiceModuleManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 473
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mServiceModules:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/ServiceModuleBase;

    .line 474
    .local v1, "module":Lcom/sec/internal/ims/ServiceModuleBase;
    invoke-virtual {v1}, Lcom/sec/internal/ims/ServiceModuleBase;->isRunning()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 475
    invoke-virtual {v1, p2, p1}, Lcom/sec/internal/ims/ServiceModuleBase;->onImsConifgChanged(ILjava/lang/String;)V

    .line 477
    .end local v1    # "module":Lcom/sec/internal/ims/ServiceModuleBase;
    :cond_0
    goto :goto_0

    .line 478
    :cond_1
    return-void
.end method

.method public notifyConfigured(ZI)V
    .locals 4
    .param p1, "checkAutoConfig"    # Z
    .param p2, "phoneId"    # I

    .line 481
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "notifyConfigured: phoneId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ServiceModuleManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 483
    if-eqz p1, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mAutoConfigCompletedList:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mAutoConfigCompletedList:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_1

    .line 484
    :cond_0
    return-void

    .line 487
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mServiceModules:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/ServiceModuleBase;

    .line 488
    .local v2, "module":Lcom/sec/internal/ims/ServiceModuleBase;
    invoke-virtual {v2}, Lcom/sec/internal/ims/ServiceModuleBase;->isRunning()Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mCdm:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    if-ne v2, v3, :cond_3

    .line 489
    goto :goto_0

    .line 491
    :cond_3
    invoke-virtual {v2, p2}, Lcom/sec/internal/ims/ServiceModuleBase;->onConfigured(I)V

    .line 492
    .end local v2    # "module":Lcom/sec/internal/ims/ServiceModuleBase;
    goto :goto_0

    .line 494
    :cond_4
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mCdm:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    if-eqz v0, :cond_6

    .line 495
    invoke-virtual {v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 496
    const-string v0, "notifyConfigured: CDM is running"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 497
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mCdm:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->onConfigured(I)V

    goto :goto_1

    .line 499
    :cond_5
    const-string v0, "notifyConfigured: CDM is not running, trigger tryRegister"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 500
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    new-instance v1, Lcom/sec/ims/options/Capabilities;

    invoke-direct {v1}, Lcom/sec/ims/options/Capabilities;-><init>()V

    invoke-virtual {v0, p2, v1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->setOwnCapabilities(ILcom/sec/ims/options/Capabilities;)V

    .line 503
    :cond_6
    :goto_1
    return-void
.end method

.method public notifyDeregistering(Lcom/sec/ims/ImsRegistration;)V
    .locals 4
    .param p1, "reg"    # Lcom/sec/ims/ImsRegistration;

    .line 433
    const/4 v0, 0x0

    .line 435
    .local v0, "isNotified":Z
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mServiceModules:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/ServiceModuleBase;

    .line 436
    .local v2, "module":Lcom/sec/internal/ims/ServiceModuleBase;
    invoke-virtual {v2}, Lcom/sec/internal/ims/ServiceModuleBase;->isRunning()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getServices()Ljava/util/Set;

    move-result-object v3

    invoke-direct {p0, v2, v3}, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->needRegistrationNotification(Lcom/sec/internal/ims/ServiceModuleBase;Ljava/util/Set;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 437
    invoke-virtual {v2, p1}, Lcom/sec/internal/ims/ServiceModuleBase;->onDeregistering(Lcom/sec/ims/ImsRegistration;)V

    .line 438
    const/4 v0, 0x1

    .line 440
    .end local v2    # "module":Lcom/sec/internal/ims/ServiceModuleBase;
    :cond_0
    goto :goto_0

    .line 442
    :cond_1
    if-eqz v0, :cond_2

    .line 443
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->updateCapabilities(I)V

    .line 445
    :cond_2
    return-void
.end method

.method notifyImsRegistration(Lcom/sec/ims/ImsRegistration;ZI)V
    .locals 10
    .param p1, "regiInfo"    # Lcom/sec/ims/ImsRegistration;
    .param p2, "registered"    # Z
    .param p3, "errorCode"    # I

    .line 362
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    .line 363
    .local v0, "profile":Lcom/sec/ims/settings/ImsProfile;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "notifyImsRegistration: ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "] registered: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", errorCode: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ServiceModuleManager"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 366
    new-instance v1, Lcom/sec/ims/ImsRegistration;

    invoke-direct {v1, p1}, Lcom/sec/ims/ImsRegistration;-><init>(Lcom/sec/ims/ImsRegistration;)V

    .line 367
    .local v1, "reg":Lcom/sec/ims/ImsRegistration;
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v3

    invoke-direct {p0, v3}, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->getSimManager(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v3

    .line 368
    .local v3, "sm":Lcom/sec/internal/ims/imsservice/ISimManager;
    if-nez v3, :cond_0

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->DEFAULT:Lcom/sec/internal/ims/util/Mno;

    goto :goto_0

    :cond_0
    invoke-interface {v3}, Lcom/sec/internal/ims/imsservice/ISimManager;->getDevMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v4

    .line 370
    .local v4, "mno":Lcom/sec/internal/ims/util/Mno;
    :goto_0
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getConfigModule()Lcom/sec/internal/ims/config/ConfigModule;

    move-result-object v5

    .line 371
    .local v5, "cm":Lcom/sec/internal/ims/config/ConfigModule;
    if-eqz v5, :cond_1

    .line 372
    invoke-virtual {v5, p2, p3, p1}, Lcom/sec/internal/ims/config/ConfigModule;->onRegistrationStatusChanged(ZILcom/sec/ims/ImsRegistration;)V

    .line 379
    :cond_1
    if-nez p2, :cond_5

    .line 380
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mServiceModules:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/internal/ims/ServiceModuleBase;

    .line 381
    .local v6, "module":Lcom/sec/internal/ims/ServiceModuleBase;
    invoke-virtual {v6}, Lcom/sec/internal/ims/ServiceModuleBase;->isRunning()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-virtual {v1}, Lcom/sec/ims/ImsRegistration;->getServices()Ljava/util/Set;

    move-result-object v7

    invoke-direct {p0, v6, v7}, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->needRegistrationNotification(Lcom/sec/internal/ims/ServiceModuleBase;Ljava/util/Set;)Z

    move-result v7

    if-nez v7, :cond_3

    .line 382
    goto :goto_1

    .line 385
    :cond_3
    invoke-virtual {v6, v1, p3}, Lcom/sec/internal/ims/ServiceModuleBase;->onDeregistered(Lcom/sec/ims/ImsRegistration;I)V

    .line 386
    .end local v6    # "module":Lcom/sec/internal/ims/ServiceModuleBase;
    goto :goto_1

    :cond_4
    goto/16 :goto_5

    .line 388
    :cond_5
    invoke-virtual {v1}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/ims/settings/ImsProfile;->getAllServiceSetFromAllNetwork()Ljava/util/Set;

    move-result-object v6

    .line 390
    .local v6, "deregisteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-virtual {v1}, Lcom/sec/ims/ImsRegistration;->getServices()Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_6

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 391
    .local v8, "service":Ljava/lang/String;
    invoke-interface {v6, v8}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 392
    .end local v8    # "service":Ljava/lang/String;
    goto :goto_2

    .line 395
    :cond_6
    invoke-virtual {v1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v7

    invoke-virtual {v5, v7}, Lcom/sec/internal/ims/config/ConfigModule;->isValidAcsVersion(I)Z

    move-result v7

    if-nez v7, :cond_7

    .line 396
    const-string v7, "RCS disabled : remove rcs services from deregi list"

    invoke-static {v2, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 397
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getRcsServiceList()[Ljava/lang/String;

    move-result-object v2

    array-length v7, v2

    const/4 v8, 0x0

    :goto_3
    if-ge v8, v7, :cond_7

    aget-object v9, v2, v8

    .line 398
    .local v9, "service":Ljava/lang/String;
    invoke-interface {v6, v9}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 397
    .end local v9    # "service":Ljava/lang/String;
    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    .line 402
    :cond_7
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mServiceModules:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sec/internal/ims/ServiceModuleBase;

    .line 403
    .local v7, "module":Lcom/sec/internal/ims/ServiceModuleBase;
    invoke-virtual {v7}, Lcom/sec/internal/ims/ServiceModuleBase;->isRunning()Z

    move-result v8

    if-nez v8, :cond_8

    .line 404
    goto :goto_4

    .line 407
    :cond_8
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getServices()Ljava/util/Set;

    move-result-object v8

    invoke-direct {p0, v7, v8}, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->needRegistrationNotification(Lcom/sec/internal/ims/ServiceModuleBase;Ljava/util/Set;)Z

    move-result v8

    if-eqz v8, :cond_9

    .line 408
    invoke-virtual {v7, v1}, Lcom/sec/internal/ims/ServiceModuleBase;->onRegistered(Lcom/sec/ims/ImsRegistration;)V

    .line 409
    goto :goto_4

    .line 411
    :cond_9
    invoke-direct {p0, v7, v6}, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->needRegistrationNotification(Lcom/sec/internal/ims/ServiceModuleBase;Ljava/util/Set;)Z

    move-result v8

    if-eqz v8, :cond_a

    .line 412
    invoke-virtual {v7, v1, p3}, Lcom/sec/internal/ims/ServiceModuleBase;->onDeregistered(Lcom/sec/ims/ImsRegistration;I)V

    .line 414
    .end local v7    # "module":Lcom/sec/internal/ims/ServiceModuleBase;
    :cond_a
    goto :goto_4

    .line 417
    .end local v6    # "deregisteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_b
    :goto_5
    invoke-virtual {v4}, Lcom/sec/internal/ims/util/Mno;->isAus()Z

    move-result v2

    if-eqz v2, :cond_d

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v2

    if-eqz v2, :cond_d

    .line 418
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v2

    sget-object v6, Lcom/sec/internal/ims/volte2/VolteServiceModule;->NAME:Ljava/lang/String;

    invoke-virtual {v2, v6}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/volte2/VolteServiceModule;

    .line 420
    .local v2, "vsm":Lcom/sec/internal/ims/volte2/VolteServiceModule;
    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->isRunning()Z

    move-result v6

    if-nez v6, :cond_d

    .line 421
    if-eqz p2, :cond_c

    .line 422
    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->onRegistered(Lcom/sec/ims/ImsRegistration;)V

    goto :goto_6

    .line 424
    :cond_c
    invoke-virtual {v2, v1, p3}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->onDeregistered(Lcom/sec/ims/ImsRegistration;I)V

    .line 429
    .end local v2    # "vsm":Lcom/sec/internal/ims/volte2/VolteServiceModule;
    :cond_d
    :goto_6
    invoke-virtual {v1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->updateCapabilities(I)V

    .line 430
    return-void
.end method

.method public notifyImsSwitchUpdateToApp()V
    .locals 2

    .line 580
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.IMS_SETTINGS_UPDATED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 582
    .local v0, "intent":Landroid/content/Intent;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mContext:Landroid/content/Context;

    invoke-static {v1, v0}, Lcom/sec/internal/ims/config/ImsUtil;->sendBroadcast(Landroid/content/Context;Landroid/content/Intent;)V

    .line 583
    return-void
.end method

.method public notifyNetworkChanged(Lcom/sec/internal/ims/net/NetworkEvent;I)V
    .locals 3
    .param p1, "event"    # Lcom/sec/internal/ims/net/NetworkEvent;
    .param p2, "phoneId"    # I

    .line 517
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mServiceModules:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/ServiceModuleBase;

    .line 518
    .local v1, "module":Lcom/sec/internal/ims/ServiceModuleBase;
    invoke-virtual {v1}, Lcom/sec/internal/ims/ServiceModuleBase;->isRunning()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 519
    new-instance v2, Lcom/sec/internal/ims/net/NetworkEvent;

    invoke-direct {v2, p1}, Lcom/sec/internal/ims/net/NetworkEvent;-><init>(Lcom/sec/internal/ims/net/NetworkEvent;)V

    invoke-virtual {v1, v2, p2}, Lcom/sec/internal/ims/ServiceModuleBase;->onNetworkChanged(Lcom/sec/internal/ims/net/NetworkEvent;I)V

    .line 521
    .end local v1    # "module":Lcom/sec/internal/ims/ServiceModuleBase;
    :cond_0
    goto :goto_0

    .line 523
    :cond_1
    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->updateCapabilities(I)V

    .line 524
    return-void
.end method

.method public notifyOmadmVolteConfigDone(I)V
    .locals 3
    .param p1, "phoneId"    # I

    .line 569
    const-string v0, "ServiceModuleManager"

    const-string v1, "notifyOmadmVolteConfigDone()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 572
    const-string v0, "content://com.samsung.rcs.dmconfigurationprovider/"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 573
    invoke-virtual {v0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "simslot"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->fragment(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    .line 575
    .local v0, "uri":Landroid/net/Uri;
    const/4 v1, 0x1

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->sendMessage(Landroid/os/Message;)Z

    .line 576
    return-void
.end method

.method public notifyRcsDeregistering(Ljava/util/Set;Lcom/sec/ims/ImsRegistration;)V
    .locals 7
    .param p2, "reg"    # Lcom/sec/ims/ImsRegistration;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/sec/ims/ImsRegistration;",
            ")V"
        }
    .end annotation

    .line 448
    .local p1, "deregServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    const/4 v0, 0x0

    .line 451
    .local v0, "isNotified":Z
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 452
    .local v1, "deregRcsService":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getRcsServiceList()[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_1

    aget-object v5, v2, v4

    .line 453
    .local v5, "service":Ljava/lang/String;
    invoke-interface {p1, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 454
    invoke-interface {v1, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 452
    .end local v5    # "service":Ljava/lang/String;
    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 458
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mServiceModules:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/ServiceModuleBase;

    .line 459
    .local v3, "module":Lcom/sec/internal/ims/ServiceModuleBase;
    invoke-virtual {v3}, Lcom/sec/internal/ims/ServiceModuleBase;->isRunning()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-direct {p0, v3, v1}, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->needRegistrationNotification(Lcom/sec/internal/ims/ServiceModuleBase;Ljava/util/Set;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 460
    invoke-virtual {v3, p2}, Lcom/sec/internal/ims/ServiceModuleBase;->onDeregistering(Lcom/sec/ims/ImsRegistration;)V

    .line 461
    const/4 v0, 0x1

    .line 463
    .end local v3    # "module":Lcom/sec/internal/ims/ServiceModuleBase;
    :cond_2
    goto :goto_1

    .line 465
    :cond_3
    if-eqz v0, :cond_4

    .line 466
    invoke-virtual {p2}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->updateCapabilities(I)V

    .line 468
    :cond_4
    return-void
.end method

.method public notifyReRegistering(ILjava/util/Set;)V
    .locals 3
    .param p1, "phoneId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 343
    .local p2, "newServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "notify Ims Re-registration : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ServiceModuleManager"

    invoke-static {v1, p1, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 344
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mServiceModules:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/ServiceModuleBase;

    .line 345
    .local v1, "module":Lcom/sec/internal/ims/ServiceModuleBase;
    invoke-virtual {v1}, Lcom/sec/internal/ims/ServiceModuleBase;->isRunning()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 346
    invoke-virtual {v1, p1, p2}, Lcom/sec/internal/ims/ServiceModuleBase;->onReRegistering(ILjava/util/Set;)V

    .line 348
    .end local v1    # "module":Lcom/sec/internal/ims/ServiceModuleBase;
    :cond_0
    goto :goto_0

    .line 350
    :cond_1
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->updateCapabilities(I)V

    .line 351
    return-void
.end method

.method public notifySimChange(I)V
    .locals 4
    .param p1, "phoneId"    # I

    .line 506
    const-string v0, "ServiceModuleManager"

    const-string v1, "notifySimChange"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 508
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 509
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mServiceModules:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/ServiceModuleBase;

    .line 510
    .local v2, "module":Lcom/sec/internal/ims/ServiceModuleBase;
    invoke-virtual {v2}, Lcom/sec/internal/ims/ServiceModuleBase;->isRunning()Z

    move-result v3

    if-nez v3, :cond_0

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mCdm:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    if-eqz v3, :cond_1

    if-ne v2, v3, :cond_1

    invoke-static {v0}, Lcom/sec/internal/ims/config/ImsUtil;->isRcsEur(Lcom/sec/internal/ims/util/Mno;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 511
    :cond_0
    invoke-virtual {v2, p1}, Lcom/sec/internal/ims/ServiceModuleBase;->onSimChanged(I)V

    .line 513
    .end local v2    # "module":Lcom/sec/internal/ims/ServiceModuleBase;
    :cond_1
    goto :goto_0

    .line 514
    :cond_2
    return-void
.end method

.method public onImsSwitchUpdated(I)V
    .locals 23
    .param p1, "phoneId"    # I

    .line 586
    move-object/from16 v0, p0

    move/from16 v1, p1

    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mContext:Landroid/content/Context;

    const/4 v3, 0x0

    check-cast v3, [Ljava/lang/String;

    invoke-static {v2, v3, v1}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;[Ljava/lang/String;I)Landroid/content/ContentValues;

    move-result-object v2

    .line 587
    .local v2, "snapShot":Landroid/content/ContentValues;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onImsSwitchUpdated "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ", old "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mLastImsServiceSwitches:Ljava/util/Map;

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "ServiceModuleManager"

    invoke-static {v4, v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 604
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getMdecAccountManager()Lcom/sec/internal/ims/mdec/MdecAccountManager;

    move-result-object v3

    .line 605
    .local v3, "mdecMgr":Lcom/sec/internal/ims/mdec/MdecAccountManager;
    invoke-virtual {v3}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->isMdecDeviceActivated()Z

    move-result v5

    .line 606
    .local v5, "isMdecActivated":Z
    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mServiceModules:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const/4 v9, 0x1

    if-eqz v7, :cond_c

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sec/internal/ims/ServiceModuleBase;

    .line 607
    .local v7, "module":Lcom/sec/internal/ims/ServiceModuleBase;
    invoke-virtual {v7}, Lcom/sec/internal/ims/ServiceModuleBase;->isRunning()Z

    move-result v10

    if-nez v10, :cond_0

    .line 608
    goto :goto_0

    .line 611
    :cond_0
    const/4 v10, 0x1

    .line 612
    .local v10, "needStop":Z
    const/4 v11, 0x1

    .line 614
    .local v11, "needRemoveFeature":Z
    invoke-virtual {v7}, Lcom/sec/internal/ims/ServiceModuleBase;->getServicesRequiring()[Ljava/lang/String;

    move-result-object v12

    array-length v13, v12

    const/4 v8, 0x0

    :goto_1
    const-string v14, " module."

    if-ge v8, v13, :cond_9

    aget-object v15, v12, v8

    .line 615
    .local v15, "service":Ljava/lang/String;
    invoke-virtual {v2, v15}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v16

    .line 616
    .local v16, "snapService":Ljava/lang/Integer;
    if-eqz v16, :cond_1

    move-object/from16 v17, v3

    .end local v3    # "mdecMgr":Lcom/sec/internal/ims/mdec/MdecAccountManager;
    .local v17, "mdecMgr":Lcom/sec/internal/ims/mdec/MdecAccountManager;
    invoke-virtual/range {v16 .. v16}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ne v3, v9, :cond_2

    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mContext:Landroid/content/Context;

    .line 617
    invoke-static {v3, v15, v9, v1}, Lcom/sec/internal/ims/config/DmConfigHelper;->readSwitch(Landroid/content/Context;Ljava/lang/String;ZI)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 618
    const/4 v10, 0x0

    .line 619
    const/4 v11, 0x0

    goto :goto_2

    .line 616
    .end local v17    # "mdecMgr":Lcom/sec/internal/ims/mdec/MdecAccountManager;
    .restart local v3    # "mdecMgr":Lcom/sec/internal/ims/mdec/MdecAccountManager;
    :cond_1
    move-object/from16 v17, v3

    .line 622
    .end local v3    # "mdecMgr":Lcom/sec/internal/ims/mdec/MdecAccountManager;
    .restart local v17    # "mdecMgr":Lcom/sec/internal/ims/mdec/MdecAccountManager;
    :cond_2
    :goto_2
    invoke-virtual {v7}, Lcom/sec/internal/ims/ServiceModuleBase;->getName()Ljava/lang/String;

    move-result-object v3

    sget-object v9, Lcom/sec/internal/ims/volte2/VolteServiceModule;->NAME:Ljava/lang/String;

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    if-eqz v5, :cond_3

    .line 624
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "onImsSwitchUpdated: MDEC device: "

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Lcom/sec/internal/ims/ServiceModuleBase;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 625
    const/4 v10, 0x0

    .line 626
    const/4 v3, 0x0

    move v11, v3

    .line 630
    :cond_3
    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mSimManagers:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_8

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/sec/internal/ims/imsservice/SimManager;

    .line 631
    .local v9, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    move-object/from16 v19, v3

    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v3

    if-ne v3, v1, :cond_4

    .line 632
    move-object/from16 v3, v19

    goto :goto_3

    .line 635
    :cond_4
    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mLastImsServiceSwitches:Ljava/util/Map;

    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v20

    move/from16 v21, v5

    .end local v5    # "isMdecActivated":Z
    .local v21, "isMdecActivated":Z
    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/ContentValues;

    .line 636
    .local v3, "lastSwitch":Landroid/content/ContentValues;
    if-eqz v3, :cond_6

    invoke-virtual {v3}, Landroid/content/ContentValues;->size()I

    move-result v5

    if-lez v5, :cond_6

    .line 637
    invoke-virtual {v3, v15}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    .line 638
    .local v5, "lastService":Ljava/lang/Integer;
    if-eqz v5, :cond_5

    move-object/from16 v20, v3

    .end local v3    # "lastSwitch":Landroid/content/ContentValues;
    .local v20, "lastSwitch":Landroid/content/ContentValues;
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v3

    move-object/from16 v22, v5

    const/4 v5, 0x1

    .end local v5    # "lastService":Ljava/lang/Integer;
    .local v22, "lastService":Ljava/lang/Integer;
    if-ne v3, v5, :cond_7

    .line 639
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onImsSwitchUpdated: opposite sim slot enabled "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Lcom/sec/internal/ims/ServiceModuleBase;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 640
    const/4 v10, 0x0

    goto :goto_4

    .line 638
    .end local v20    # "lastSwitch":Landroid/content/ContentValues;
    .end local v22    # "lastService":Ljava/lang/Integer;
    .restart local v3    # "lastSwitch":Landroid/content/ContentValues;
    .restart local v5    # "lastService":Ljava/lang/Integer;
    :cond_5
    move-object/from16 v20, v3

    move-object/from16 v22, v5

    .end local v3    # "lastSwitch":Landroid/content/ContentValues;
    .end local v5    # "lastService":Ljava/lang/Integer;
    .restart local v20    # "lastSwitch":Landroid/content/ContentValues;
    .restart local v22    # "lastService":Ljava/lang/Integer;
    goto :goto_4

    .line 636
    .end local v20    # "lastSwitch":Landroid/content/ContentValues;
    .end local v22    # "lastService":Ljava/lang/Integer;
    .restart local v3    # "lastSwitch":Landroid/content/ContentValues;
    :cond_6
    move-object/from16 v20, v3

    .line 643
    .end local v3    # "lastSwitch":Landroid/content/ContentValues;
    .end local v9    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    :cond_7
    :goto_4
    move-object/from16 v3, v19

    move/from16 v5, v21

    goto :goto_3

    .line 630
    .end local v21    # "isMdecActivated":Z
    .local v5, "isMdecActivated":Z
    :cond_8
    move/from16 v21, v5

    .line 614
    .end local v5    # "isMdecActivated":Z
    .end local v15    # "service":Ljava/lang/String;
    .end local v16    # "snapService":Ljava/lang/Integer;
    .restart local v21    # "isMdecActivated":Z
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v3, v17

    const/4 v9, 0x1

    goto/16 :goto_1

    .line 646
    .end local v17    # "mdecMgr":Lcom/sec/internal/ims/mdec/MdecAccountManager;
    .end local v21    # "isMdecActivated":Z
    .local v3, "mdecMgr":Lcom/sec/internal/ims/mdec/MdecAccountManager;
    .restart local v5    # "isMdecActivated":Z
    :cond_9
    move-object/from16 v17, v3

    move/from16 v21, v5

    .end local v3    # "mdecMgr":Lcom/sec/internal/ims/mdec/MdecAccountManager;
    .end local v5    # "isMdecActivated":Z
    .restart local v17    # "mdecMgr":Lcom/sec/internal/ims/mdec/MdecAccountManager;
    .restart local v21    # "isMdecActivated":Z
    if-eqz v11, :cond_a

    .line 647
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onImsSwitchUpdated: Configuring "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Lcom/sec/internal/ims/ServiceModuleBase;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 648
    invoke-virtual {v7, v1}, Lcom/sec/internal/ims/ServiceModuleBase;->onConfigured(I)V

    .line 651
    :cond_a
    if-eqz v10, :cond_b

    .line 652
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onImsSwitchUpdated: Stopping "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Lcom/sec/internal/ims/ServiceModuleBase;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 653
    invoke-virtual {v7}, Lcom/sec/internal/ims/ServiceModuleBase;->stop()V

    .line 656
    .end local v7    # "module":Lcom/sec/internal/ims/ServiceModuleBase;
    .end local v10    # "needStop":Z
    .end local v11    # "needRemoveFeature":Z
    :cond_b
    move-object/from16 v3, v17

    move/from16 v5, v21

    goto/16 :goto_0

    .line 658
    .end local v17    # "mdecMgr":Lcom/sec/internal/ims/mdec/MdecAccountManager;
    .end local v21    # "isMdecActivated":Z
    .restart local v3    # "mdecMgr":Lcom/sec/internal/ims/mdec/MdecAccountManager;
    .restart local v5    # "isMdecActivated":Z
    :cond_c
    move-object/from16 v17, v3

    move/from16 v21, v5

    .end local v3    # "mdecMgr":Lcom/sec/internal/ims/mdec/MdecAccountManager;
    .end local v5    # "isMdecActivated":Z
    .restart local v17    # "mdecMgr":Lcom/sec/internal/ims/mdec/MdecAccountManager;
    .restart local v21    # "isMdecActivated":Z
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v3

    .line 660
    .local v3, "registrationManager":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 662
    .local v5, "modulesToStart":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/ServiceModuleBase;>;"
    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mServiceModules:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_5
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_10

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sec/internal/ims/ServiceModuleBase;

    .line 663
    .restart local v7    # "module":Lcom/sec/internal/ims/ServiceModuleBase;
    invoke-virtual {v7}, Lcom/sec/internal/ims/ServiceModuleBase;->getServicesRequiring()[Ljava/lang/String;

    move-result-object v9

    array-length v10, v9

    const/4 v11, 0x0

    :goto_6
    if-ge v11, v10, :cond_f

    aget-object v12, v9, v11

    .line 664
    .local v12, "service":Ljava/lang/String;
    invoke-virtual {v2, v12}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v13

    .line 665
    .local v13, "snapService":Ljava/lang/Integer;
    invoke-virtual {v7}, Lcom/sec/internal/ims/ServiceModuleBase;->isStopped()Z

    move-result v14

    if-nez v14, :cond_d

    invoke-virtual {v7}, Lcom/sec/internal/ims/ServiceModuleBase;->isReady()Z

    move-result v14

    if-eqz v14, :cond_e

    :cond_d
    if-eqz v13, :cond_e

    .line 666
    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v14

    const/4 v15, 0x1

    if-ne v14, v15, :cond_e

    iget-object v14, v0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mContext:Landroid/content/Context;

    .line 667
    invoke-static {v15}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    invoke-static {v14, v12, v8, v1}, Lcom/sec/internal/ims/config/DmConfigHelper;->readBool(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Boolean;I)Ljava/lang/Boolean;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    if-eqz v8, :cond_e

    .line 668
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Starting "

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Lcom/sec/internal/ims/ServiceModuleBase;->getName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, " module"

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v4, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 669
    invoke-virtual {v7}, Lcom/sec/internal/ims/ServiceModuleBase;->start()V

    .line 670
    invoke-interface {v5, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 663
    .end local v12    # "service":Ljava/lang/String;
    .end local v13    # "snapService":Ljava/lang/Integer;
    :cond_e
    add-int/lit8 v11, v11, 0x1

    goto :goto_6

    .line 673
    .end local v7    # "module":Lcom/sec/internal/ims/ServiceModuleBase;
    :cond_f
    goto :goto_5

    .line 676
    :cond_10
    const-string/jumbo v6, "rcs"

    invoke-virtual {v2, v6}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v6

    .line 677
    .local v6, "rcs":Ljava/lang/Integer;
    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mAutoConfigCompletedList:Ljava/util/Map;

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_11

    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mAutoConfigCompletedList:Ljava/util/Map;

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    if-nez v7, :cond_13

    :cond_11
    if-eqz v6, :cond_12

    .line 678
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v7

    const/4 v8, 0x1

    if-ne v7, v8, :cond_13

    :cond_12
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimSlotPriority()I

    move-result v7

    if-eq v1, v7, :cond_14

    .line 679
    :cond_13
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_7
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_14

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/sec/internal/ims/ServiceModuleBase;

    .line 680
    .local v8, "module":Lcom/sec/internal/ims/ServiceModuleBase;
    invoke-virtual {v8, v1}, Lcom/sec/internal/ims/ServiceModuleBase;->onConfigured(I)V

    .line 681
    .end local v8    # "module":Lcom/sec/internal/ims/ServiceModuleBase;
    goto :goto_7

    .line 684
    :cond_14
    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mLastImsServiceSwitches:Ljava/util/Map;

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/content/ContentValues;

    .line 685
    .local v7, "lastSwitch":Landroid/content/ContentValues;
    if-eqz v7, :cond_1d

    .line 686
    iget-object v8, v0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mServiceModules:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_8
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_1c

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/sec/internal/ims/ServiceModuleBase;

    .line 687
    .local v9, "module":Lcom/sec/internal/ims/ServiceModuleBase;
    new-instance v10, Landroid/util/ArraySet;

    invoke-direct {v10}, Landroid/util/ArraySet;-><init>()V

    .line 688
    .local v10, "switchedServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-virtual {v9}, Lcom/sec/internal/ims/ServiceModuleBase;->getServicesRequiring()[Ljava/lang/String;

    move-result-object v11

    array-length v12, v11

    const/4 v13, 0x0

    :goto_9
    if-ge v13, v12, :cond_1a

    aget-object v14, v11, v13

    .line 689
    .local v14, "service":Ljava/lang/String;
    invoke-virtual {v2, v14}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v15

    .line 690
    .local v15, "snapService":Ljava/lang/Integer;
    invoke-virtual {v7, v14}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v19

    .line 691
    .local v19, "lastService":Ljava/lang/Integer;
    if-eqz v15, :cond_18

    if-nez v19, :cond_15

    move-object/from16 v20, v6

    move-object/from16 v22, v7

    move-object/from16 v18, v8

    const/4 v7, 0x1

    goto :goto_c

    .line 695
    :cond_15
    move-object/from16 v20, v6

    .end local v6    # "rcs":Ljava/lang/Integer;
    .local v20, "rcs":Ljava/lang/Integer;
    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v6

    move-object/from16 v22, v7

    const/4 v7, 0x1

    .end local v7    # "lastSwitch":Landroid/content/ContentValues;
    .local v22, "lastSwitch":Landroid/content/ContentValues;
    if-ne v6, v7, :cond_16

    move v6, v7

    goto :goto_a

    :cond_16
    const/4 v6, 0x0

    :goto_a
    move-object/from16 v18, v8

    invoke-virtual/range {v19 .. v19}, Ljava/lang/Integer;->intValue()I

    move-result v8

    if-ne v8, v7, :cond_17

    move v8, v7

    goto :goto_b

    :cond_17
    const/4 v8, 0x0

    :goto_b
    if-eq v6, v8, :cond_19

    .line 696
    invoke-interface {v10, v14}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_d

    .line 691
    .end local v20    # "rcs":Ljava/lang/Integer;
    .end local v22    # "lastSwitch":Landroid/content/ContentValues;
    .restart local v6    # "rcs":Ljava/lang/Integer;
    .restart local v7    # "lastSwitch":Landroid/content/ContentValues;
    :cond_18
    move-object/from16 v20, v6

    move-object/from16 v22, v7

    move-object/from16 v18, v8

    const/4 v7, 0x1

    .line 692
    .end local v6    # "rcs":Ljava/lang/Integer;
    .end local v7    # "lastSwitch":Landroid/content/ContentValues;
    .restart local v20    # "rcs":Ljava/lang/Integer;
    .restart local v22    # "lastSwitch":Landroid/content/ContentValues;
    :goto_c
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Unknown switch value : "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 693
    nop

    .line 688
    .end local v14    # "service":Ljava/lang/String;
    .end local v15    # "snapService":Ljava/lang/Integer;
    .end local v19    # "lastService":Ljava/lang/Integer;
    :cond_19
    :goto_d
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v8, v18

    move-object/from16 v6, v20

    move-object/from16 v7, v22

    goto :goto_9

    .line 700
    .end local v20    # "rcs":Ljava/lang/Integer;
    .end local v22    # "lastSwitch":Landroid/content/ContentValues;
    .restart local v6    # "rcs":Ljava/lang/Integer;
    .restart local v7    # "lastSwitch":Landroid/content/ContentValues;
    :cond_1a
    move-object/from16 v20, v6

    move-object/from16 v22, v7

    move-object/from16 v18, v8

    const/4 v7, 0x1

    .end local v6    # "rcs":Ljava/lang/Integer;
    .end local v7    # "lastSwitch":Landroid/content/ContentValues;
    .restart local v20    # "rcs":Ljava/lang/Integer;
    .restart local v22    # "lastSwitch":Landroid/content/ContentValues;
    invoke-interface {v10}, Ljava/util/Set;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_1b

    .line 701
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "onImsSwitchUpdated: switchedServices "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 702
    invoke-virtual {v9, v1, v2}, Lcom/sec/internal/ims/ServiceModuleBase;->onServiceSwitched(ILandroid/content/ContentValues;)V

    .line 704
    .end local v9    # "module":Lcom/sec/internal/ims/ServiceModuleBase;
    .end local v10    # "switchedServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_1b
    move-object/from16 v8, v18

    move-object/from16 v6, v20

    move-object/from16 v7, v22

    goto/16 :goto_8

    .line 686
    .end local v20    # "rcs":Ljava/lang/Integer;
    .end local v22    # "lastSwitch":Landroid/content/ContentValues;
    .restart local v6    # "rcs":Ljava/lang/Integer;
    .restart local v7    # "lastSwitch":Landroid/content/ContentValues;
    :cond_1c
    move-object/from16 v20, v6

    move-object/from16 v22, v7

    .end local v6    # "rcs":Ljava/lang/Integer;
    .end local v7    # "lastSwitch":Landroid/content/ContentValues;
    .restart local v20    # "rcs":Ljava/lang/Integer;
    .restart local v22    # "lastSwitch":Landroid/content/ContentValues;
    goto :goto_e

    .line 685
    .end local v20    # "rcs":Ljava/lang/Integer;
    .end local v22    # "lastSwitch":Landroid/content/ContentValues;
    .restart local v6    # "rcs":Ljava/lang/Integer;
    .restart local v7    # "lastSwitch":Landroid/content/ContentValues;
    :cond_1d
    move-object/from16 v20, v6

    move-object/from16 v22, v7

    .line 706
    .end local v6    # "rcs":Ljava/lang/Integer;
    .end local v7    # "lastSwitch":Landroid/content/ContentValues;
    .restart local v20    # "rcs":Ljava/lang/Integer;
    .restart local v22    # "lastSwitch":Landroid/content/ContentValues;
    :goto_e
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mLastImsServiceSwitches:Ljava/util/Map;

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v4, v6, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 709
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_f
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_20

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/internal/ims/ServiceModuleBase;

    .line 710
    .local v6, "module":Lcom/sec/internal/ims/ServiceModuleBase;
    invoke-virtual {v3, v1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v7

    invoke-virtual {v6, v7, v1}, Lcom/sec/internal/ims/ServiceModuleBase;->onNetworkChanged(Lcom/sec/internal/ims/net/NetworkEvent;I)V

    .line 712
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getRegistrationInfo()[Lcom/sec/ims/ImsRegistration;

    move-result-object v7

    array-length v8, v7

    const/4 v9, 0x0

    :goto_10
    if-ge v9, v8, :cond_1f

    aget-object v10, v7, v9

    .line 713
    .local v10, "reg":Lcom/sec/ims/ImsRegistration;
    invoke-virtual {v10}, Lcom/sec/ims/ImsRegistration;->getServices()Ljava/util/Set;

    move-result-object v11

    invoke-direct {v0, v6, v11}, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->needRegistrationNotification(Lcom/sec/internal/ims/ServiceModuleBase;Ljava/util/Set;)Z

    move-result v11

    if-eqz v11, :cond_1e

    .line 714
    invoke-virtual {v6, v10}, Lcom/sec/internal/ims/ServiceModuleBase;->onRegistered(Lcom/sec/ims/ImsRegistration;)V

    .line 712
    .end local v10    # "reg":Lcom/sec/ims/ImsRegistration;
    :cond_1e
    add-int/lit8 v9, v9, 0x1

    goto :goto_10

    .line 717
    .end local v6    # "module":Lcom/sec/internal/ims/ServiceModuleBase;
    :cond_1f
    goto :goto_f

    .line 718
    :cond_20
    return-void
.end method

.method public declared-synchronized startServiceModules()V
    .locals 15

    monitor-enter p0

    .line 280
    :try_start_0
    const-string v0, "ServiceModuleManager"

    const-string/jumbo v1, "startServiceModules"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 282
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mStarted:Z

    if-eqz v0, :cond_0

    .line 283
    const-string v0, "ServiceModuleManager"

    const-string/jumbo v1, "startServiceModules() - already started"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 284
    monitor-exit p0

    return-void

    .line 287
    .end local p0    # "this":Lcom/sec/internal/ims/imsservice/ServiceModuleManager;
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mSimManagers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/ISimManager;

    .line 288
    .local v1, "sm":Lcom/sec/internal/ims/imsservice/ISimManager;
    invoke-interface {v1}, Lcom/sec/internal/ims/imsservice/ISimManager;->getSimSlotIndex()I

    move-result v3

    .line 289
    .local v3, "phoneId":I
    const-string v4, "ServiceModuleManager"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "RCS enabled: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mContext:Landroid/content/Context;

    const-string/jumbo v7, "rcs"

    .line 290
    invoke-static {v6, v7, v3}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 289
    invoke-static {v4, v3, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 291
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mServiceModules:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/ServiceModuleBase;

    .line 292
    .local v5, "module":Lcom/sec/internal/ims/ServiceModuleBase;
    invoke-virtual {v5}, Lcom/sec/internal/ims/ServiceModuleBase;->getServicesRequiring()[Ljava/lang/String;

    move-result-object v6

    array-length v7, v6

    const/4 v8, 0x0

    move v9, v8

    :goto_2
    if-ge v9, v7, :cond_3

    aget-object v10, v6, v9

    .line 293
    .local v10, "service":Ljava/lang/String;
    iget-object v11, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mContext:Landroid/content/Context;

    invoke-static {v11, v10, v2, v3}, Lcom/sec/internal/ims/config/DmConfigHelper;->readSwitch(Landroid/content/Context;Ljava/lang/String;ZI)Z

    move-result v11

    .line 294
    .local v11, "isDmOn":Z
    const-string v12, "mmtel"

    invoke-virtual {v10, v12}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_1

    .line 295
    invoke-interface {v1}, Lcom/sec/internal/ims/imsservice/ISimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v12

    sget-object v13, Lcom/sec/internal/ims/util/Mno;->SPRINT:Lcom/sec/internal/ims/util/Mno;

    if-ne v12, v13, :cond_1

    .line 296
    iget-object v12, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mContext:Landroid/content/Context;

    const-string v13, "omadm/./3GPP_IMS/VWF_ENABLED"

    .line 297
    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v14

    .line 296
    invoke-static {v12, v13, v14, v3}, Lcom/sec/internal/ims/config/DmConfigHelper;->readBool(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Boolean;I)Ljava/lang/Boolean;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v12

    or-int/2addr v11, v12

    .line 300
    :cond_1
    iget-object v12, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mContext:Landroid/content/Context;

    invoke-static {v12, v10, v3}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v12

    if-ne v12, v2, :cond_2

    if-eqz v11, :cond_2

    .line 301
    invoke-virtual {v5}, Lcom/sec/internal/ims/ServiceModuleBase;->isRunning()Z

    move-result v12

    if-nez v12, :cond_2

    .line 302
    const-string v6, "ServiceModuleManager"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "startServiceModule: Starting "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Lcom/sec/internal/ims/ServiceModuleBase;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " module."

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 303
    invoke-virtual {v5}, Lcom/sec/internal/ims/ServiceModuleBase;->start()V

    .line 304
    goto :goto_3

    .line 292
    .end local v10    # "service":Ljava/lang/String;
    .end local v11    # "isDmOn":Z
    :cond_2
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    .line 307
    .end local v5    # "module":Lcom/sec/internal/ims/ServiceModuleBase;
    :cond_3
    :goto_3
    goto :goto_1

    .line 308
    :cond_4
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mLastImsServiceSwitches:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mContext:Landroid/content/Context;

    const/4 v6, 0x0

    check-cast v6, [Ljava/lang/String;

    invoke-static {v5, v6, v3}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;[Ljava/lang/String;I)Landroid/content/ContentValues;

    move-result-object v5

    invoke-interface {v2, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 309
    nop

    .end local v1    # "sm":Lcom/sec/internal/ims/imsservice/ISimManager;
    .end local v3    # "phoneId":I
    goto/16 :goto_0

    .line 311
    :cond_5
    iput-boolean v2, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mStarted:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 312
    monitor-exit p0

    return-void

    .line 279
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized stopServiceModules()V
    .locals 5

    monitor-enter p0

    .line 315
    :try_start_0
    const-string v0, "ServiceModuleManager"

    const-string/jumbo v1, "stopServiceModules"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 317
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mServiceModules:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/ServiceModuleBase;

    .line 318
    .local v1, "module":Lcom/sec/internal/ims/ServiceModuleBase;
    invoke-virtual {v1}, Lcom/sec/internal/ims/ServiceModuleBase;->isRunning()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 319
    const-string v2, "ServiceModuleManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "stopServiceModules: Stopping "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/sec/internal/ims/ServiceModuleBase;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " module."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 320
    invoke-virtual {v1}, Lcom/sec/internal/ims/ServiceModuleBase;->stop()V

    .line 322
    .end local v1    # "module":Lcom/sec/internal/ims/ServiceModuleBase;
    .end local p0    # "this":Lcom/sec/internal/ims/imsservice/ServiceModuleManager;
    :cond_0
    goto :goto_0

    .line 324
    :cond_1
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mStarted:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 325
    monitor-exit p0

    return-void

    .line 314
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public updateCapabilities(I)V
    .locals 4
    .param p1, "phoneId"    # I

    .line 763
    new-instance v0, Landroid/telephony/ims/feature/ImsFeature$Capabilities;

    invoke-direct {v0}, Landroid/telephony/ims/feature/ImsFeature$Capabilities;-><init>()V

    .line 765
    .local v0, "capabilities":Landroid/telephony/ims/feature/ImsFeature$Capabilities;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->mServiceModules:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/ServiceModuleBase;

    .line 766
    .local v2, "module":Lcom/sec/internal/ims/ServiceModuleBase;
    invoke-virtual {v2, p1}, Lcom/sec/internal/ims/ServiceModuleBase;->queryCapabilityStatus(I)Landroid/telephony/ims/feature/ImsFeature$Capabilities;

    move-result-object v3

    invoke-virtual {v3}, Landroid/telephony/ims/feature/ImsFeature$Capabilities;->getMask()I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/telephony/ims/feature/ImsFeature$Capabilities;->addCapabilities(I)V

    .line 767
    .end local v2    # "module":Lcom/sec/internal/ims/ServiceModuleBase;
    goto :goto_0

    .line 769
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updateCapabilities to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ServiceModuleManager"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 770
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getGoogleImsAdaptor()Lcom/google/ims/GoogleImsService;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Lcom/google/ims/GoogleImsService;->updateCapabilities(ILandroid/telephony/ims/feature/ImsFeature$Capabilities;)V

    .line 771
    return-void
.end method
