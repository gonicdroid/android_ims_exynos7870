.class public Lcom/sec/internal/ims/imsservice/SimManagerFactory;
.super Ljava/lang/Object;
.source "SimManagerFactory.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "SimManagerFactory"

.field public static final PHONE_ID_NON_EXISTING:I = -0x1

.field private static mContext:Landroid/content/Context;

.field private static mCreated:Z

.field private static mDDSChangeRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private static mDefaultPhoneId:I

.field private static mDefaultSimSubId:I

.field private static mIsMultiSimSupported:Z

.field private static mLooper:Landroid/os/Looper;

.field private static mPhoneCount:I

.field private static final mSimFactoryIntentReceiver:Landroid/content/BroadcastReceiver;

.field private static volatile mSimManagerInstancesList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/imsservice/SimManager;",
            ">;"
        }
    .end annotation
.end field

.field private static mSubIdChangeRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private static mSubMan:Landroid/telephony/SubscriptionManager;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 44
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mSimManagerInstancesList:Ljava/util/List;

    .line 45
    const/4 v0, 0x0

    sput-boolean v0, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mCreated:Z

    .line 47
    new-instance v1, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v1}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    sput-object v1, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mDDSChangeRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 48
    new-instance v1, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v1}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    sput-object v1, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mSubIdChangeRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 50
    sput v0, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mDefaultSimSubId:I

    .line 51
    sput v0, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mDefaultPhoneId:I

    .line 52
    sput-boolean v0, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mIsMultiSimSupported:Z

    .line 53
    sput v0, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mPhoneCount:I

    .line 202
    new-instance v0, Lcom/sec/internal/ims/imsservice/SimManagerFactory$2;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory$2;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mSimFactoryIntentReceiver:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Landroid/telephony/SubscriptionManager;
    .locals 1

    .line 36
    sget-object v0, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mSubMan:Landroid/telephony/SubscriptionManager;

    return-object v0
.end method

.method static synthetic access$100()Ljava/util/List;
    .locals 1

    .line 36
    sget-object v0, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mSimManagerInstancesList:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$200()Lcom/sec/internal/ims/util/RegistrantList;
    .locals 1

    .line 36
    sget-object v0, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mSubIdChangeRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    return-object v0
.end method

.method static synthetic access$300()I
    .locals 1

    .line 36
    sget v0, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mDefaultPhoneId:I

    return v0
.end method

.method static synthetic access$302(I)I
    .locals 0
    .param p0, "x0"    # I

    .line 36
    sput p0, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mDefaultPhoneId:I

    return p0
.end method

.method static synthetic access$400()I
    .locals 1

    .line 36
    sget v0, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mDefaultSimSubId:I

    return v0
.end method

.method static synthetic access$402(I)I
    .locals 0
    .param p0, "x0"    # I

    .line 36
    sput p0, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mDefaultSimSubId:I

    return p0
.end method

.method static synthetic access$500()Z
    .locals 1

    .line 36
    sget-boolean v0, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mIsMultiSimSupported:Z

    return v0
.end method

.method static synthetic access$600()Lcom/sec/internal/ims/util/RegistrantList;
    .locals 1

    .line 36
    sget-object v0, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mDDSChangeRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    return-object v0
.end method

.method public static createInstance(Landroid/os/Looper;Landroid/content/Context;)V
    .locals 11
    .param p0, "looper"    # Landroid/os/Looper;
    .param p1, "context"    # Landroid/content/Context;

    .line 58
    sget-boolean v0, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mCreated:Z

    if-eqz v0, :cond_0

    .line 59
    return-void

    .line 62
    :cond_0
    sput-object p1, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mContext:Landroid/content/Context;

    .line 63
    sput-object p0, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mLooper:Landroid/os/Looper;

    .line 65
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->from(Landroid/content/Context;)Landroid/telephony/SubscriptionManager;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mSubMan:Landroid/telephony/SubscriptionManager;

    .line 67
    sget-object v0, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/sec/internal/ims/util/os/TelephonyManagerWrapper;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/util/os/ITelephonyManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getPhoneCount()I

    move-result v0

    sput v0, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mPhoneCount:I

    .line 68
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "maxSimCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mPhoneCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SimManagerFactory"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 69
    sget v0, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mPhoneCount:I

    const/4 v2, 0x1

    if-le v0, v2, :cond_1

    move v0, v2

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    sput-boolean v0, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mIsMultiSimSupported:Z

    .line 73
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    sget v3, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mPhoneCount:I

    if-ge v0, v3, :cond_2

    .line 74
    sget-object v3, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mSubMan:Landroid/telephony/SubscriptionManager;

    invoke-virtual {v3, v0}, Landroid/telephony/SubscriptionManager;->getActiveSubscriptionInfoForSimSlotIndex(I)Landroid/telephony/SubscriptionInfo;

    move-result-object v9

    .line 75
    .local v9, "subInfo":Landroid/telephony/SubscriptionInfo;
    new-instance v10, Lcom/sec/internal/ims/imsservice/SimManager;

    sget-object v4, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mLooper:Landroid/os/Looper;

    sget-object v5, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mContext:Landroid/content/Context;

    .line 76
    invoke-static {p1}, Lcom/sec/internal/ims/util/os/TelephonyManagerWrapper;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/util/os/ITelephonyManager;

    move-result-object v8

    move-object v3, v10

    move v6, v0

    move-object v7, v9

    invoke-direct/range {v3 .. v8}, Lcom/sec/internal/ims/imsservice/SimManager;-><init>(Landroid/os/Looper;Landroid/content/Context;ILandroid/telephony/SubscriptionInfo;Lcom/sec/internal/ims/util/os/ITelephonyManager;)V

    .line 77
    .local v3, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    sget-object v4, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mSimManagerInstancesList:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 78
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/SimManager;->initializeSimState()V

    .line 73
    .end local v3    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    .end local v9    # "subInfo":Landroid/telephony/SubscriptionInfo;
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 81
    .end local v0    # "i":I
    :cond_2
    invoke-static {}, Lcom/sec/ims/extensions/Extensions$SubscriptionManager;->getDefaultDataSubscriptionId()I

    move-result v0

    sput v0, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mDefaultSimSubId:I

    .line 82
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Current default subId="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v3, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mDefaultSimSubId:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " slot="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v3, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mDefaultPhoneId:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 83
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getConfigDualIMS = "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getConfigDualIMS()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 86
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v1, "android.intent.action.ACTION_DEFAULT_DATA_SUBSCRIPTION_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 87
    sget-object v1, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mContext:Landroid/content/Context;

    sget-object v3, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mSimFactoryIntentReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v3, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 89
    sget-object v1, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mSubMan:Landroid/telephony/SubscriptionManager;

    new-instance v3, Lcom/sec/internal/ims/imsservice/SimManagerFactory$1;

    invoke-direct {v3}, Lcom/sec/internal/ims/imsservice/SimManagerFactory$1;-><init>()V

    invoke-virtual {v1, v3}, Landroid/telephony/SubscriptionManager;->addOnSubscriptionsChangedListener(Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;)V

    .line 143
    sput-boolean v2, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mCreated:Z

    .line 144
    return-void
.end method

.method public static dump()V
    .locals 2

    .line 262
    const-string v0, "SimManagerFactory"

    const-string v1, "Dump of SimManagerFactory:"

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V

    .line 263
    sget-object v0, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mSimManagerInstancesList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/SimManager;

    .line 264
    .local v1, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->dump()V

    .line 265
    .end local v1    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    goto :goto_0

    .line 266
    :cond_0
    return-void
.end method

.method public static getAllSimManagers()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/imsservice/SimManager;",
            ">;"
        }
    .end annotation

    .line 147
    sget-object v0, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mSimManagerInstancesList:Ljava/util/List;

    return-object v0
.end method

.method public static getDefaultPhoneId()I
    .locals 1

    .line 165
    sget v0, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mDefaultPhoneId:I

    return v0
.end method

.method public static getImsiFromPhoneId(I)Ljava/lang/String;
    .locals 2
    .param p0, "phoneId"    # I

    .line 296
    invoke-static {p0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 297
    .local v0, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->isSimLoaded()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 298
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 300
    :cond_0
    const/4 v1, 0x0

    return-object v1
.end method

.method public static getPhoneCount()I
    .locals 1

    .line 169
    sget v0, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mPhoneCount:I

    return v0
.end method

.method public static getPhoneId(Ljava/lang/String;)I
    .locals 3
    .param p0, "ownIMSI"    # Ljava/lang/String;

    .line 279
    sget-object v0, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mSimManagerInstancesList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/SimManager;

    .line 280
    .local v1, "simManager":Lcom/sec/internal/ims/imsservice/SimManager;
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->isSimLoaded()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 281
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 282
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v0

    return v0

    .line 285
    .end local v1    # "simManager":Lcom/sec/internal/ims/imsservice/SimManager;
    :cond_0
    goto :goto_0

    .line 286
    :cond_1
    const/4 v0, -0x1

    return v0
.end method

.method public static declared-synchronized getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;
    .locals 5

    const-class v0, Lcom/sec/internal/ims/imsservice/SimManagerFactory;

    monitor-enter v0

    .line 151
    :try_start_0
    sget-object v1, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mSimManagerInstancesList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_2

    .line 152
    sget-object v1, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mSimManagerInstancesList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/imsservice/SimManager;

    .line 153
    .local v2, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v3

    sget v4, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mDefaultPhoneId:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v3, v4, :cond_0

    .line 154
    monitor-exit v0

    return-object v2

    .line 156
    .end local v2    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    :cond_0
    goto :goto_0

    .line 157
    :cond_1
    :try_start_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SimManagerFactory["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v2, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mDefaultPhoneId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Not exist SimManager. Return sInstance(0).."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 158
    sget-object v1, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mSimManagerInstancesList:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/SimManager;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-object v1

    .line 160
    :cond_2
    :try_start_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SimManagerFactory["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v2, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mDefaultPhoneId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "no SimManager. Return null"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 161
    const/4 v1, 0x0

    monitor-exit v0

    return-object v1

    .line 150
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;
    .locals 4
    .param p0, "simSlot"    # I

    const-class v0, Lcom/sec/internal/ims/imsservice/SimManagerFactory;

    monitor-enter v0

    .line 173
    :try_start_0
    sget-object v1, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mSimManagerInstancesList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/imsservice/SimManager;

    .line 174
    .local v2, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v3, p0, :cond_0

    .line 175
    monitor-exit v0

    return-object v2

    .line 177
    .end local v2    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    :cond_0
    goto :goto_0

    .line 178
    :cond_1
    :try_start_1
    const-string v1, "SimManagerFactory"

    const-string v2, "getSimManagerFromSimSlot, No matched SimManager. Return null.."

    invoke-static {v1, p0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 179
    const/4 v1, 0x0

    monitor-exit v0

    return-object v1

    .line 172
    .end local p0    # "simSlot":I
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized getSimManagerFromSubId(I)Lcom/sec/internal/ims/imsservice/SimManager;
    .locals 4
    .param p0, "subId"    # I

    const-class v0, Lcom/sec/internal/ims/imsservice/SimManagerFactory;

    monitor-enter v0

    .line 183
    :try_start_0
    sget-object v1, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mSimManagerInstancesList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/imsservice/SimManager;

    .line 184
    .local v2, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/SimManager;->getSubscriptionId()I

    move-result v3

    if-ne v3, p0, :cond_1

    .line 185
    if-ltz p0, :cond_0

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/SimManager;->hasNoSim()Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v3, :cond_1

    .line 186
    :cond_0
    monitor-exit v0

    return-object v2

    .line 189
    .end local v2    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    :cond_1
    goto :goto_0

    .line 190
    :cond_2
    :try_start_1
    const-string v1, "SimManagerFactory"

    const-string v2, "getSimManagerFromSubId, No matched SimManager. Return null.."

    invoke-static {v1, p0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 191
    const/4 v1, 0x0

    monitor-exit v0

    return-object v1

    .line 182
    .end local p0    # "subId":I
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;
    .locals 1
    .param p0, "phoneId"    # I

    .line 326
    sget-object v0, Lcom/sec/internal/ims/util/Mno;->UNKNOWN:Lcom/sec/internal/ims/util/Mno;

    invoke-static {p0, v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(ILcom/sec/internal/ims/util/Mno;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    return-object v0
.end method

.method public static getSimMnoForPhoneId(ILcom/sec/internal/ims/util/Mno;)Lcom/sec/internal/ims/util/Mno;
    .locals 2
    .param p0, "phoneId"    # I
    .param p1, "defaultMno"    # Lcom/sec/internal/ims/util/Mno;

    .line 311
    invoke-static {p0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 312
    .local v0, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    if-eqz v0, :cond_0

    .line 313
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    return-object v1

    .line 316
    :cond_0
    return-object p1
.end method

.method public static getSimSlotPriority()I
    .locals 8

    .line 227
    const/4 v0, 0x0

    .line 228
    .local v0, "defaultSimSlot":I
    sget-object v1, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mSubMan:Landroid/telephony/SubscriptionManager;

    const/4 v2, 0x0

    const-string v3, "SimManagerFactory"

    if-nez v1, :cond_0

    .line 229
    const-string v1, "getSimSlotPriority: mSubMan is not created. Return 0.."

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 230
    return v2

    .line 234
    :cond_0
    invoke-static {v1}, Lcom/sec/ims/extensions/Extensions$SubscriptionManager;->getDefaultDataPhoneId(Landroid/telephony/SubscriptionManager;)I

    move-result v1

    .line 235
    .local v1, "simSlot":I
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->isValidSimSlot(I)Z

    move-result v4

    if-nez v4, :cond_3

    .line 236
    const-string v4, "getSimSlotPriority: No DDS simslot."

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 239
    sget-object v4, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mSimManagerInstancesList:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/SimManager;

    .line 240
    .local v4, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    sget-object v5, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mSubMan:Landroid/telephony/SubscriptionManager;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/telephony/SubscriptionManager;->getActiveSubscriptionInfoForSimSlotIndex(I)Landroid/telephony/SubscriptionInfo;

    move-result-object v5

    .line 241
    .local v5, "subinfo":Landroid/telephony/SubscriptionInfo;
    if-eqz v5, :cond_2

    invoke-virtual {v5}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v6

    const/4 v7, -0x1

    if-ne v6, v7, :cond_1

    goto :goto_0

    .line 245
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "getSimSlotPriority: slot : "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 246
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v2

    return v2

    .line 242
    :cond_2
    :goto_0
    const-string/jumbo v6, "subInfo is null. Return 0.."

    invoke-static {v3, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 243
    return v2

    .line 250
    .end local v4    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    .end local v5    # "subinfo":Landroid/telephony/SubscriptionInfo;
    :cond_3
    return v1
.end method

.method public static isValidSimSlot(I)Z
    .locals 1
    .param p0, "simSlot"    # I

    .line 254
    if-ltz p0, :cond_0

    sget v0, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mPhoneCount:I

    if-ge p0, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static notifySubscriptionIdChanged(Landroid/telephony/SubscriptionInfo;)V
    .locals 1
    .param p0, "subInfo"    # Landroid/telephony/SubscriptionInfo;

    .line 269
    sget-object v0, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mSubIdChangeRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p0}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 270
    return-void
.end method

.method public static registerForDDSChange(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p0, "h"    # Landroid/os/Handler;
    .param p1, "what"    # I
    .param p2, "obj"    # Ljava/lang/Object;

    .line 195
    sget-object v0, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mDDSChangeRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v1, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v1, p0, p1, p2}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V

    .line 196
    return-void
.end method

.method public static registerForSubIdChange(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p0, "h"    # Landroid/os/Handler;
    .param p1, "what"    # I
    .param p2, "obj"    # Ljava/lang/Object;

    .line 199
    sget-object v0, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->mSubIdChangeRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v1, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v1, p0, p1, p2}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V

    .line 200
    return-void
.end method

.method protected static updateSimInfo(II)V
    .locals 1
    .param p0, "phoneId"    # I
    .param p1, "simInfo"    # I

    .line 258
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->getInstance()Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->updateSimInfo(II)V

    .line 259
    return-void
.end method
