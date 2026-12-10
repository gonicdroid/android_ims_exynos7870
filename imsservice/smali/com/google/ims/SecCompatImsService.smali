.class public Lcom/google/ims/SecCompatImsService;
.super Landroid/telephony/ims/ImsService;
.source "SecCompatImsService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/ims/SecCompatImsService$SecMmTelFeature;,
        Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;,
        Lcom/google/ims/SecCompatImsService$ConfigListener;,
        Lcom/google/ims/SecCompatImsService$SecImsConfig;,
        Lcom/google/ims/SecCompatImsService$SecImsRegistration;,
        Lcom/google/ims/SecCompatImsService$RemoteAction;,
        Lcom/google/ims/SecCompatImsService$RemoteCall;
    }
.end annotation


# static fields
.field private static final CARRIERS_URI:Landroid/net/Uri;

.field private static final FEATURE_DISABLED:I = 0x0

.field private static final FEATURE_ENABLED:I = 0x1

.field private static final FEATURE_TYPE_SMS_OVER_LTE:I = 0x6

.field private static final FEATURE_TYPE_SMS_OVER_WIFI:I = 0x7

.field private static final FEATURE_TYPE_UNKNOWN:I = -0x1

.field private static final FEATURE_TYPE_UT_OVER_LTE:I = 0x4

.field private static final FEATURE_TYPE_UT_OVER_WIFI:I = 0x5

.field private static final FEATURE_TYPE_VIDEO_OVER_LTE:I = 0x1

.field private static final FEATURE_TYPE_VIDEO_OVER_WIFI:I = 0x3

.field private static final FEATURE_TYPE_VOICE_OVER_LTE:I = 0x0

.field private static final FEATURE_TYPE_VOICE_OVER_WIFI:I = 0x2

.field private static final IMS6_SERVICE:Ljava/lang/String; = "ims6"

.field private static final INCOMING_CALL_ACTION_PREFIX:Ljava/lang/String; = "com.google.ims.IMS_INCOMING_CALL_"

.field private static final MAX_SLOTS:I = 0x2

.field private static final TAG:Ljava/lang/String; = "SecCompatImsService"


# instance fields
.field private final mConfigs:[Lcom/google/ims/SecCompatImsService$SecImsConfig;

.field private final mLock:Ljava/lang/Object;

.field private final mMmTelFeatures:[Lcom/google/ims/SecCompatImsService$SecMmTelFeature;

.field private final mRegistrations:[Lcom/google/ims/SecCompatImsService$SecImsRegistration;

.field private mSimReceiver:Landroid/content/BroadcastReceiver;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 63
    const-string v0, "content://telephony/carriers"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/google/ims/SecCompatImsService;->CARRIERS_URI:Landroid/net/Uri;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 59
    invoke-direct {p0}, Landroid/telephony/ims/ImsService;-><init>()V

    .line 80
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/google/ims/SecCompatImsService;->mLock:Ljava/lang/Object;

    .line 81
    const/4 v0, 0x2

    new-array v1, v0, [Lcom/google/ims/SecCompatImsService$SecMmTelFeature;

    iput-object v1, p0, Lcom/google/ims/SecCompatImsService;->mMmTelFeatures:[Lcom/google/ims/SecCompatImsService$SecMmTelFeature;

    .line 82
    new-array v1, v0, [Lcom/google/ims/SecCompatImsService$SecImsRegistration;

    iput-object v1, p0, Lcom/google/ims/SecCompatImsService;->mRegistrations:[Lcom/google/ims/SecCompatImsService$SecImsRegistration;

    .line 83
    new-array v0, v0, [Lcom/google/ims/SecCompatImsService$SecImsConfig;

    iput-object v0, p0, Lcom/google/ims/SecCompatImsService;->mConfigs:[Lcom/google/ims/SecCompatImsService$SecImsConfig;

    return-void
.end method

.method static synthetic access$100(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;
    .registers 3

    .line 59
    invoke-static {p0, p1, p2}, Lcom/google/ims/SecCompatImsService;->callIms(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1000(Ljava/lang/String;Lcom/google/ims/SecCompatImsService$RemoteAction;)V
    .registers 2

    .line 59
    invoke-static {p0, p1}, Lcom/google/ims/SecCompatImsService;->runIms(Ljava/lang/String;Lcom/google/ims/SecCompatImsService$RemoteAction;)V

    return-void
.end method

.method static synthetic access$900()Lcom/android/ims/internal/IImsService;
    .registers 1

    .line 59
    invoke-static {}, Lcom/google/ims/SecCompatImsService;->getIms()Lcom/android/ims/internal/IImsService;

    move-result-object v0

    return-object v0
.end method

.method private static callIms(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "TT;",
            "Lcom/google/ims/SecCompatImsService$RemoteCall<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 169
    invoke-static {}, Lcom/google/ims/SecCompatImsService;->getIms()Lcom/android/ims/internal/IImsService;

    move-result-object v0

    .line 170
    if-nez v0, :cond_7

    return-object p1

    .line 171
    :cond_7
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 173
    :try_start_b
    invoke-interface {p2, v0}, Lcom/google/ims/SecCompatImsService$RemoteCall;->run(Lcom/android/ims/internal/IImsService;)Ljava/lang/Object;

    move-result-object p0
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_f} :catch_15
    .catchall {:try_start_b .. :try_end_f} :catchall_13

    .line 178
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 173
    return-object p0

    .line 178
    :catchall_13
    move-exception p0

    goto :goto_31

    .line 174
    :catch_15
    move-exception p2

    .line 175
    :try_start_16
    const-string v0, "SecCompatImsService"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " failed"

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2c
    .catchall {:try_start_16 .. :try_end_2c} :catchall_13

    .line 176
    nop

    .line 178
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 176
    return-object p1

    .line 178
    :goto_31
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw p0
.end method

.method static ensureImsApnAsync(Landroid/content/Context;I)V
    .registers 5

    .line 111
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$3GzqJol8aAR3fE6uf7TGD8JfCg4;

    invoke-direct {v1, p0, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$3GzqJol8aAR3fE6uf7TGD8JfCg4;-><init>(Landroid/content/Context;I)V

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ImsApnEnsure-"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 112
    return-void
.end method

.method static declared-synchronized ensureImsApnForSlot(Landroid/content/Context;I)V
    .registers 15

    const-class v0, Lcom/google/ims/SecCompatImsService;

    monitor-enter v0

    .line 115
    :try_start_3
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_111

    .line 117
    :try_start_7
    const-class v3, Landroid/telephony/TelephonyManager;

    invoke-virtual {p0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/telephony/TelephonyManager;
    :try_end_f
    .catchall {:try_start_7 .. :try_end_f} :catchall_ef

    .line 118
    if-nez v3, :cond_16

    .line 151
    :try_start_11
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V
    :try_end_14
    .catchall {:try_start_11 .. :try_end_14} :catchall_111

    .line 118
    monitor-exit v0

    return-void

    .line 119
    :cond_16
    :try_start_16
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->getSubId(I)[I

    move-result-object v4

    .line 120
    const/4 v5, 0x0

    if-eqz v4, :cond_2e

    array-length v6, v4

    if-lez v6, :cond_2e

    aget v6, v4, v5

    .line 121
    invoke-static {v6}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v6

    if-eqz v6, :cond_2e

    .line 122
    aget v4, v4, v5

    invoke-virtual {v3, v4}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object v3

    .line 124
    :cond_2e
    invoke-virtual {v3}, Landroid/telephony/TelephonyManager;->getSimOperator()Ljava/lang/String;

    move-result-object v3

    .line 125
    if-eqz v3, :cond_ea

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v6, 0x5

    if-ge v4, v6, :cond_3d

    goto/16 :goto_ea

    .line 128
    :cond_3d
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 129
    sget-object v8, Lcom/google/ims/SecCompatImsService;->CARRIERS_URI:Landroid/net/Uri;

    const-string v4, "_id"

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v9

    const-string v10, "numeric=? AND type LIKE ?"

    const/4 v4, 0x2

    new-array v11, v4, [Ljava/lang/String;

    aput-object v3, v11, v5

    const-string v4, "%ims%"

    const/4 v6, 0x1

    aput-object v4, v11, v6

    const/4 v12, 0x0

    move-object v7, p0

    invoke-virtual/range {v7 .. v12}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4
    :try_end_5b
    .catchall {:try_start_16 .. :try_end_5b} :catchall_ef

    .line 131
    if-eqz v4, :cond_77

    :try_start_5d
    invoke-interface {v4}, Landroid/database/Cursor;->getCount()I

    move-result v7
    :try_end_61
    .catchall {:try_start_5d .. :try_end_61} :catchall_6b

    if-lez v7, :cond_77

    .line 134
    :try_start_63
    invoke-interface {v4}, Landroid/database/Cursor;->close()V
    :try_end_66
    .catchall {:try_start_63 .. :try_end_66} :catchall_ef

    .line 151
    :try_start_66
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V
    :try_end_69
    .catchall {:try_start_66 .. :try_end_69} :catchall_111

    .line 132
    monitor-exit v0

    return-void

    .line 129
    :catchall_6b
    move-exception p0

    :try_start_6c
    throw p0
    :try_end_6d
    .catchall {:try_start_6c .. :try_end_6d} :catchall_6d

    .line 134
    :catchall_6d
    move-exception v3

    :try_start_6e
    invoke-interface {v4}, Landroid/database/Cursor;->close()V
    :try_end_71
    .catchall {:try_start_6e .. :try_end_71} :catchall_72

    goto :goto_76

    :catchall_72
    move-exception v4

    :try_start_73
    invoke-virtual {p0, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_76
    throw v3

    :cond_77
    if-eqz v4, :cond_7c

    invoke-interface {v4}, Landroid/database/Cursor;->close()V

    .line 135
    :cond_7c
    new-instance v4, Landroid/content/ContentValues;

    invoke-direct {v4}, Landroid/content/ContentValues;-><init>()V

    .line 136
    const-string v7, "name"

    const-string v8, "IMS"

    invoke-virtual {v4, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 137
    const-string v7, "numeric"

    invoke-virtual {v4, v7, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 138
    const-string v7, "mcc"

    const/4 v8, 0x3

    invoke-virtual {v3, v5, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v7, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 139
    const-string v5, "mnc"

    invoke-virtual {v3, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v5, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 140
    const-string v5, "apn"

    const-string v7, "ims"

    invoke-virtual {v4, v5, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 141
    const-string v5, "type"

    const-string v7, "ims"

    invoke-virtual {v4, v5, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 142
    const-string v5, "protocol"

    const-string v7, "IPV4V6"

    invoke-virtual {v4, v5, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 143
    const-string v5, "roaming_protocol"

    const-string v7, "IPV4V6"

    invoke-virtual {v4, v5, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 144
    const-string v5, "carrier_enabled"

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v4, v5, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 145
    const-string v5, "current"

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 146
    sget-object v5, Lcom/google/ims/SecCompatImsService;->CARRIERS_URI:Landroid/net/Uri;

    invoke-virtual {p0, v5, v4}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    .line 147
    const-string p0, "SecCompatImsService"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Inserted fallback GSMA IR.92 IMS APN for "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_e9
    .catchall {:try_start_73 .. :try_end_e9} :catchall_ef

    goto :goto_106

    .line 151
    :cond_ea
    :goto_ea
    :try_start_ea
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V
    :try_end_ed
    .catchall {:try_start_ea .. :try_end_ed} :catchall_111

    .line 126
    monitor-exit v0

    return-void

    .line 148
    :catchall_ef
    move-exception p0

    .line 149
    :try_start_f0
    const-string v3, "SecCompatImsService"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ensureImsApnForSlot failed slot="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_106
    .catchall {:try_start_f0 .. :try_end_106} :catchall_10c

    .line 151
    :goto_106
    :try_start_106
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V
    :try_end_109
    .catchall {:try_start_106 .. :try_end_109} :catchall_111

    .line 152
    nop

    .line 153
    monitor-exit v0

    return-void

    .line 151
    :catchall_10c
    move-exception p0

    :try_start_10d
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw p0
    :try_end_111
    .catchall {:try_start_10d .. :try_end_111} :catchall_111

    .line 114
    :catchall_111
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private getClampedPhoneCount()I
    .registers 4

    .line 196
    const-class v0, Landroid/telephony/TelephonyManager;

    invoke-virtual {p0, v0}, Lcom/google/ims/SecCompatImsService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 197
    const/4 v1, 0x1

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getPhoneCount()I

    move-result v0

    goto :goto_11

    :cond_10
    move v0, v1

    .line 198
    :goto_11
    const/4 v2, 0x2

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method private static getIms()Lcom/android/ims/internal/IImsService;
    .registers 1

    .line 164
    const-string v0, "ims6"

    invoke-static {v0}, Landroid/os/ServiceManager;->checkService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 165
    if-eqz v0, :cond_d

    invoke-static {v0}, Lcom/android/ims/internal/IImsService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/ims/internal/IImsService;

    move-result-object v0

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :goto_e
    return-object v0
.end method

.method private getOrCreateRegistration(I)Lcom/google/ims/SecCompatImsService$SecImsRegistration;
    .registers 6

    .line 206
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 207
    :try_start_3
    iget-object v1, p0, Lcom/google/ims/SecCompatImsService;->mRegistrations:[Lcom/google/ims/SecCompatImsService$SecImsRegistration;

    aget-object v1, v1, p1

    if-nez v1, :cond_13

    .line 208
    iget-object v1, p0, Lcom/google/ims/SecCompatImsService;->mRegistrations:[Lcom/google/ims/SecCompatImsService$SecImsRegistration;

    new-instance v2, Lcom/google/ims/SecCompatImsService$SecImsRegistration;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lcom/google/ims/SecCompatImsService$SecImsRegistration;-><init>(Lcom/google/ims/SecCompatImsService$1;)V

    aput-object v2, v1, p1

    .line 210
    :cond_13
    iget-object v1, p0, Lcom/google/ims/SecCompatImsService;->mRegistrations:[Lcom/google/ims/SecCompatImsService$SecImsRegistration;

    aget-object p1, v1, p1

    monitor-exit v0

    return-object p1

    .line 211
    :catchall_19
    move-exception p1

    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_19

    throw p1
.end method

.method private isValidSlot(I)Z
    .registers 3

    .line 202
    if-ltz p1, :cond_7

    const/4 v0, 0x2

    if-ge p1, v0, :cond_7

    const/4 p1, 0x1

    goto :goto_8

    :cond_7
    const/4 p1, 0x0

    :goto_8
    return p1
.end method

.method static synthetic lambda$disableIms$2(ILcom/android/ims/internal/IImsService;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 271
    invoke-interface {p1, p0}, Lcom/android/ims/internal/IImsService;->turnOffIms(I)V

    return-void
.end method

.method static synthetic lambda$enableIms$1(ILcom/android/ims/internal/IImsService;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 265
    invoke-interface {p1, p0}, Lcom/android/ims/internal/IImsService;->turnOnIms(I)V

    return-void
.end method

.method static synthetic lambda$ensureImsApnAsync$0(Landroid/content/Context;I)V
    .registers 2

    .line 111
    invoke-static {p0, p1}, Lcom/google/ims/SecCompatImsService;->ensureImsApnForSlot(Landroid/content/Context;I)V

    return-void
.end method

.method private static runIms(Ljava/lang/String;Lcom/google/ims/SecCompatImsService$RemoteAction;)V
    .registers 6

    .line 183
    invoke-static {}, Lcom/google/ims/SecCompatImsService;->getIms()Lcom/android/ims/internal/IImsService;

    move-result-object v0

    .line 184
    if-nez v0, :cond_7

    return-void

    .line 185
    :cond_7
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 187
    :try_start_b
    invoke-interface {p1, v0}, Lcom/google/ims/SecCompatImsService$RemoteAction;->run(Lcom/android/ims/internal/IImsService;)V
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_e} :catch_14
    .catchall {:try_start_b .. :try_end_e} :catchall_12

    .line 191
    :goto_e
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 192
    goto :goto_2c

    .line 191
    :catchall_12
    move-exception p0

    goto :goto_2d

    .line 188
    :catch_14
    move-exception p1

    .line 189
    :try_start_15
    const-string v0, "SecCompatImsService"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " failed"

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2b
    .catchall {:try_start_15 .. :try_end_2b} :catchall_12

    goto :goto_e

    .line 193
    :goto_2c
    return-void

    .line 191
    :goto_2d
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw p0
.end method


# virtual methods
.method public createMmTelFeature(I)Landroid/telephony/ims/feature/MmTelFeature;
    .registers 5

    .line 229
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "createMmTelFeature slot="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SecCompatImsService"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 230
    invoke-direct {p0, p1}, Lcom/google/ims/SecCompatImsService;->isValidSlot(I)Z

    move-result v0

    if-nez v0, :cond_1e

    .line 231
    const/4 p1, 0x0

    return-object p1

    .line 233
    :cond_1e
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 234
    :try_start_21
    invoke-direct {p0, p1}, Lcom/google/ims/SecCompatImsService;->getOrCreateRegistration(I)Lcom/google/ims/SecCompatImsService$SecImsRegistration;

    move-result-object v1

    .line 235
    new-instance v2, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;

    invoke-direct {v2, p0, p1, v1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;-><init>(Landroid/content/Context;ILcom/google/ims/SecCompatImsService$SecImsRegistration;)V

    .line 236
    iget-object v1, p0, Lcom/google/ims/SecCompatImsService;->mMmTelFeatures:[Lcom/google/ims/SecCompatImsService$SecMmTelFeature;

    aput-object v2, v1, p1

    .line 237
    monitor-exit v0

    return-object v2

    .line 238
    :catchall_30
    move-exception p1

    monitor-exit v0
    :try_end_32
    .catchall {:try_start_21 .. :try_end_32} :catchall_30

    throw p1
.end method

.method public disableIms(I)V
    .registers 4

    .line 270
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "disableIms slot="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SecCompatImsService"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 271
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$dfrasS4fWMxUZKOrASyBl5jPT2s;

    invoke-direct {v0, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$dfrasS4fWMxUZKOrASyBl5jPT2s;-><init>(I)V

    const-string p1, "disableIms"

    invoke-static {p1, v0}, Lcom/google/ims/SecCompatImsService;->runIms(Ljava/lang/String;Lcom/google/ims/SecCompatImsService$RemoteAction;)V

    .line 272
    return-void
.end method

.method public enableIms(I)V
    .registers 4

    .line 264
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "enableIms slot="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SecCompatImsService"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 265
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$1wse1Yv1CjC9cSo3BXLFtimJnsE;

    invoke-direct {v0, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$1wse1Yv1CjC9cSo3BXLFtimJnsE;-><init>(I)V

    const-string p1, "enableIms"

    invoke-static {p1, v0}, Lcom/google/ims/SecCompatImsService;->runIms(Ljava/lang/String;Lcom/google/ims/SecCompatImsService$RemoteAction;)V

    .line 266
    return-void
.end method

.method public getConfig(I)Landroid/telephony/ims/stub/ImsConfigImplBase;
    .registers 5

    .line 251
    invoke-direct {p0, p1}, Lcom/google/ims/SecCompatImsService;->isValidSlot(I)Z

    move-result v0

    if-nez v0, :cond_b

    .line 252
    invoke-super {p0, p1}, Landroid/telephony/ims/ImsService;->getConfig(I)Landroid/telephony/ims/stub/ImsConfigImplBase;

    move-result-object p1

    return-object p1

    .line 254
    :cond_b
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 255
    :try_start_e
    iget-object v1, p0, Lcom/google/ims/SecCompatImsService;->mConfigs:[Lcom/google/ims/SecCompatImsService$SecImsConfig;

    aget-object v1, v1, p1

    if-nez v1, :cond_1d

    .line 256
    iget-object v1, p0, Lcom/google/ims/SecCompatImsService;->mConfigs:[Lcom/google/ims/SecCompatImsService$SecImsConfig;

    new-instance v2, Lcom/google/ims/SecCompatImsService$SecImsConfig;

    invoke-direct {v2, p1}, Lcom/google/ims/SecCompatImsService$SecImsConfig;-><init>(I)V

    aput-object v2, v1, p1

    .line 258
    :cond_1d
    iget-object v1, p0, Lcom/google/ims/SecCompatImsService;->mConfigs:[Lcom/google/ims/SecCompatImsService$SecImsConfig;

    aget-object p1, v1, p1

    monitor-exit v0

    return-object p1

    .line 259
    :catchall_23
    move-exception p1

    monitor-exit v0
    :try_end_25
    .catchall {:try_start_e .. :try_end_25} :catchall_23

    throw p1
.end method

.method public getRegistration(I)Landroid/telephony/ims/stub/ImsRegistrationImplBase;
    .registers 3

    .line 243
    invoke-direct {p0, p1}, Lcom/google/ims/SecCompatImsService;->isValidSlot(I)Z

    move-result v0

    if-nez v0, :cond_b

    .line 244
    invoke-super {p0, p1}, Landroid/telephony/ims/ImsService;->getRegistration(I)Landroid/telephony/ims/stub/ImsRegistrationImplBase;

    move-result-object p1

    return-object p1

    .line 246
    :cond_b
    invoke-direct {p0, p1}, Lcom/google/ims/SecCompatImsService;->getOrCreateRegistration(I)Lcom/google/ims/SecCompatImsService$SecImsRegistration;

    move-result-object p1

    return-object p1
.end method

.method public onCreate()V
    .registers 3

    .line 87
    invoke-super {p0}, Landroid/telephony/ims/ImsService;->onCreate()V

    .line 88
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.SIM_STATE_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 89
    new-instance v1, Lcom/google/ims/SecCompatImsService$1;

    invoke-direct {v1, p0}, Lcom/google/ims/SecCompatImsService$1;-><init>(Lcom/google/ims/SecCompatImsService;)V

    iput-object v1, p0, Lcom/google/ims/SecCompatImsService;->mSimReceiver:Landroid/content/BroadcastReceiver;

    .line 98
    iget-object v1, p0, Lcom/google/ims/SecCompatImsService;->mSimReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lcom/google/ims/SecCompatImsService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 99
    return-void
.end method

.method public onDestroy()V
    .registers 2

    .line 103
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService;->mSimReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_a

    .line 104
    invoke-virtual {p0, v0}, Lcom/google/ims/SecCompatImsService;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 105
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/ims/SecCompatImsService;->mSimReceiver:Landroid/content/BroadcastReceiver;

    .line 107
    :cond_a
    invoke-super {p0}, Landroid/telephony/ims/ImsService;->onDestroy()V

    .line 108
    return-void
.end method

.method public querySupportedImsFeatures()Landroid/telephony/ims/stub/ImsFeatureConfiguration;
    .registers 6

    .line 216
    new-instance v0, Landroid/telephony/ims/stub/ImsFeatureConfiguration$Builder;

    invoke-direct {v0}, Landroid/telephony/ims/stub/ImsFeatureConfiguration$Builder;-><init>()V

    .line 217
    invoke-direct {p0}, Lcom/google/ims/SecCompatImsService;->getClampedPhoneCount()I

    move-result v1

    .line 218
    const/4 v2, 0x0

    move v3, v2

    :goto_b
    if-ge v3, v1, :cond_17

    .line 219
    const/4 v4, 0x1

    invoke-virtual {v0, v3, v4}, Landroid/telephony/ims/stub/ImsFeatureConfiguration$Builder;->addFeature(II)Landroid/telephony/ims/stub/ImsFeatureConfiguration$Builder;

    .line 220
    invoke-virtual {v0, v3, v2}, Landroid/telephony/ims/stub/ImsFeatureConfiguration$Builder;->addFeature(II)Landroid/telephony/ims/stub/ImsFeatureConfiguration$Builder;

    .line 218
    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    .line 222
    :cond_17
    invoke-virtual {v0}, Landroid/telephony/ims/stub/ImsFeatureConfiguration$Builder;->build()Landroid/telephony/ims/stub/ImsFeatureConfiguration;

    move-result-object v0

    .line 223
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "querySupportedImsFeatures count="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "SecCompatImsService"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 224
    return-object v0
.end method
