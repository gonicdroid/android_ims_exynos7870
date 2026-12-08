.class public Lcom/google/ims/SecCompatImsService;
.super Landroid/telephony/ims/compat/ImsService;
.source "SecCompatImsService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/ims/SecCompatImsService$SecMMTelFeature;,
        Lcom/google/ims/SecCompatImsService$RemoteAction;,
        Lcom/google/ims/SecCompatImsService$RemoteCall;
    }
.end annotation


# static fields
.field private static final CARRIERS_URI:Landroid/net/Uri;

.field private static final IMS6_SERVICE:Ljava/lang/String; = "ims6"

.field private static final TAG:Ljava/lang/String; = "SecCompatImsService"


# instance fields
.field private mSimReceiver:Landroid/content/BroadcastReceiver;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 50
    const-string v0, "content://telephony/carriers"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/google/ims/SecCompatImsService;->CARRIERS_URI:Landroid/net/Uri;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 47
    invoke-direct {p0}, Landroid/telephony/ims/compat/ImsService;-><init>()V

    return-void
.end method

.method static ensureImsApnAsync(Landroid/content/Context;I)V
    .registers 5

    .line 79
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

    .line 80
    return-void
.end method

.method static declared-synchronized ensureImsApnForSlot(Landroid/content/Context;I)V
    .registers 15

    const-class v0, Lcom/google/ims/SecCompatImsService;

    monitor-enter v0

    .line 83
    :try_start_3
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_111

    .line 85
    :try_start_7
    const-class v3, Landroid/telephony/TelephonyManager;

    invoke-virtual {p0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/telephony/TelephonyManager;
    :try_end_f
    .catchall {:try_start_7 .. :try_end_f} :catchall_ef

    .line 86
    if-nez v3, :cond_16

    .line 119
    :try_start_11
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V
    :try_end_14
    .catchall {:try_start_11 .. :try_end_14} :catchall_111

    .line 86
    monitor-exit v0

    return-void

    .line 87
    :cond_16
    :try_start_16
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->getSubId(I)[I

    move-result-object v4

    .line 88
    const/4 v5, 0x0

    if-eqz v4, :cond_2e

    array-length v6, v4

    if-lez v6, :cond_2e

    aget v6, v4, v5

    .line 89
    invoke-static {v6}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v6

    if-eqz v6, :cond_2e

    .line 90
    aget v4, v4, v5

    invoke-virtual {v3, v4}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object v3

    .line 92
    :cond_2e
    invoke-virtual {v3}, Landroid/telephony/TelephonyManager;->getSimOperator()Ljava/lang/String;

    move-result-object v3

    .line 93
    if-eqz v3, :cond_ea

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v6, 0x5

    if-ge v4, v6, :cond_3d

    goto/16 :goto_ea

    .line 96
    :cond_3d
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 97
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

    .line 99
    if-eqz v4, :cond_77

    :try_start_5d
    invoke-interface {v4}, Landroid/database/Cursor;->getCount()I

    move-result v7
    :try_end_61
    .catchall {:try_start_5d .. :try_end_61} :catchall_6b

    if-lez v7, :cond_77

    .line 102
    :try_start_63
    invoke-interface {v4}, Landroid/database/Cursor;->close()V
    :try_end_66
    .catchall {:try_start_63 .. :try_end_66} :catchall_ef

    .line 119
    :try_start_66
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V
    :try_end_69
    .catchall {:try_start_66 .. :try_end_69} :catchall_111

    .line 100
    monitor-exit v0

    return-void

    .line 97
    :catchall_6b
    move-exception p0

    :try_start_6c
    throw p0
    :try_end_6d
    .catchall {:try_start_6c .. :try_end_6d} :catchall_6d

    .line 102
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

    .line 103
    :cond_7c
    new-instance v4, Landroid/content/ContentValues;

    invoke-direct {v4}, Landroid/content/ContentValues;-><init>()V

    .line 104
    const-string v7, "name"

    const-string v8, "IMS"

    invoke-virtual {v4, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 105
    const-string v7, "numeric"

    invoke-virtual {v4, v7, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 106
    const-string v7, "mcc"

    const/4 v8, 0x3

    invoke-virtual {v3, v5, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v7, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 107
    const-string v5, "mnc"

    invoke-virtual {v3, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v5, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 108
    const-string v5, "apn"

    const-string v7, "ims"

    invoke-virtual {v4, v5, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 109
    const-string v5, "type"

    const-string v7, "ims"

    invoke-virtual {v4, v5, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 110
    const-string v5, "protocol"

    const-string v7, "IPV4V6"

    invoke-virtual {v4, v5, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 111
    const-string v5, "roaming_protocol"

    const-string v7, "IPV4V6"

    invoke-virtual {v4, v5, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 112
    const-string v5, "carrier_enabled"

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v4, v5, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 113
    const-string v5, "current"

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 114
    sget-object v5, Lcom/google/ims/SecCompatImsService;->CARRIERS_URI:Landroid/net/Uri;

    invoke-virtual {p0, v5, v4}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    .line 115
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

    .line 119
    :cond_ea
    :goto_ea
    :try_start_ea
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V
    :try_end_ed
    .catchall {:try_start_ea .. :try_end_ed} :catchall_111

    .line 94
    monitor-exit v0

    return-void

    .line 116
    :catchall_ef
    move-exception p0

    .line 117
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

    .line 119
    :goto_106
    :try_start_106
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V
    :try_end_109
    .catchall {:try_start_106 .. :try_end_109} :catchall_111

    .line 120
    nop

    .line 121
    monitor-exit v0

    return-void

    .line 119
    :catchall_10c
    move-exception p0

    :try_start_10d
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw p0
    :try_end_111
    .catchall {:try_start_10d .. :try_end_111} :catchall_111

    .line 82
    :catchall_111
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static synthetic lambda$ensureImsApnAsync$0(Landroid/content/Context;I)V
    .registers 2

    .line 79
    invoke-static {p0, p1}, Lcom/google/ims/SecCompatImsService;->ensureImsApnForSlot(Landroid/content/Context;I)V

    return-void
.end method


# virtual methods
.method public onCreate()V
    .registers 3

    .line 55
    invoke-super {p0}, Landroid/telephony/ims/compat/ImsService;->onCreate()V

    .line 56
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.SIM_STATE_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 57
    new-instance v1, Lcom/google/ims/SecCompatImsService$1;

    invoke-direct {v1, p0}, Lcom/google/ims/SecCompatImsService$1;-><init>(Lcom/google/ims/SecCompatImsService;)V

    iput-object v1, p0, Lcom/google/ims/SecCompatImsService;->mSimReceiver:Landroid/content/BroadcastReceiver;

    .line 66
    iget-object v1, p0, Lcom/google/ims/SecCompatImsService;->mSimReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lcom/google/ims/SecCompatImsService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 67
    return-void
.end method

.method public onCreateEmergencyMMTelImsFeature(I)Landroid/telephony/ims/compat/feature/MMTelFeature;
    .registers 4

    .line 131
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onCreateEmergencyMMTelImsFeature slot="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SecCompatImsService"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    new-instance v0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

    invoke-direct {v0, p0, p1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;-><init>(Landroid/content/Context;I)V

    return-object v0
.end method

.method public onCreateMMTelImsFeature(I)Landroid/telephony/ims/compat/feature/MMTelFeature;
    .registers 4

    .line 125
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onCreateMMTelImsFeature slot="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SecCompatImsService"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 126
    new-instance v0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

    invoke-direct {v0, p0, p1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;-><init>(Landroid/content/Context;I)V

    return-object v0
.end method

.method public onDestroy()V
    .registers 2

    .line 71
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService;->mSimReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_a

    .line 72
    invoke-virtual {p0, v0}, Lcom/google/ims/SecCompatImsService;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 73
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/ims/SecCompatImsService;->mSimReceiver:Landroid/content/BroadcastReceiver;

    .line 75
    :cond_a
    invoke-super {p0}, Landroid/telephony/ims/compat/ImsService;->onDestroy()V

    .line 76
    return-void
.end method
