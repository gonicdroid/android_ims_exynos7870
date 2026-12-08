.class public Lcom/sec/internal/ims/entitlement/util/LineNameHelper;
.super Ljava/lang/Object;
.source "LineNameHelper.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 20
    const-class v0, Lcom/sec/internal/ims/entitlement/util/LineNameHelper;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/util/LineNameHelper;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static getFriendlyNameFromDeviceInstance(Ljava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInstance;)Ljava/lang/String;
    .locals 4
    .param p0, "msisdn"    # Ljava/lang/String;
    .param p1, "deviceInstance"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInstance;

    .line 45
    iget-object v0, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInstance;->serviceInstances:Ljava/util/ArrayList;

    const-string v1, ""

    if-nez v0, :cond_0

    .line 46
    return-object v1

    .line 48
    :cond_0
    iget-object v0, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInstance;->serviceInstances:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;

    .line 49
    .local v2, "serviceInstance":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;
    iget-object v3, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->msisdn:Ljava/lang/String;

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 50
    iget-object v0, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->friendlyName:Ljava/lang/String;

    return-object v0

    .line 52
    .end local v2    # "serviceInstance":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;
    :cond_1
    goto :goto_0

    .line 53
    :cond_2
    return-object v1
.end method

.method public static getLineName(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RegisteredMSISDN;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;)Ljava/lang/String;
    .locals 5
    .param p0, "registeredMsisdn"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RegisteredMSISDN;
    .param p1, "responseRegisteredDevices"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;

    .line 23
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RegisteredMSISDN;->lineName:Ljava/lang/String;

    .line 24
    .local v0, "lineName":Ljava/lang/String;
    iget-object v1, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;->deviceInstance:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInstance;

    .line 25
    .local v2, "deviceInstance":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInstance;
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RegisteredMSISDN;->msisdn:Ljava/lang/String;

    invoke-static {v3, v2}, Lcom/sec/internal/ims/entitlement/util/LineNameHelper;->getFriendlyNameFromDeviceInstance(Ljava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInstance;)Ljava/lang/String;

    move-result-object v3

    .line 26
    .local v3, "friendlyNameFromDeviceInstnace":Ljava/lang/String;
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 27
    move-object v0, v3

    .line 28
    goto :goto_1

    .line 30
    .end local v2    # "deviceInstance":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInstance;
    .end local v3    # "friendlyNameFromDeviceInstnace":Ljava/lang/String;
    :cond_0
    goto :goto_0

    .line 31
    :cond_1
    :goto_1
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 32
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RegisteredMSISDN;->msisdn:Ljava/lang/String;

    .line 34
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RegisteredMSISDN;->msisdn:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0xa

    if-le v1, v2, :cond_2

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RegisteredMSISDN;->msisdn:Ljava/lang/String;

    const-string v2, "1"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 35
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RegisteredMSISDN;->msisdn:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 38
    :cond_2
    sget-object v1, Lcom/sec/internal/ims/entitlement/util/LineNameHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Friendly line Name for msisdn:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RegisteredMSISDN;->msisdn:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " is :"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 39
    return-object v0
.end method

.method public static getLineNameFromDB(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 9
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "msisdn"    # Ljava/lang/String;

    .line 57
    const/4 v0, 0x0

    .line 58
    .local v0, "lineName":Ljava/lang/String;
    const-string v7, "msisdn = ?"

    .line 59
    .local v7, "selection":Ljava/lang/String;
    const/4 v1, 0x1

    new-array v5, v1, [Ljava/lang/String;

    const/4 v8, 0x0

    aput-object p1, v5, v8

    .line 60
    .local v5, "selectionArgs":[Ljava/lang/String;
    const-string v1, "friendly_name"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v3

    .line 62
    .local v3, "projection":[Ljava/lang/String;
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Lines;->CONTENT_URI:Landroid/net/Uri;

    const/4 v6, 0x0

    move-object v4, v7

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 64
    .local v1, "cursor":Landroid/database/Cursor;
    if-eqz v1, :cond_0

    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 65
    invoke-interface {v1, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, v2

    goto :goto_1

    .line 62
    :catchall_0
    move-exception v2

    .end local v0    # "lineName":Ljava/lang/String;
    .end local v1    # "cursor":Landroid/database/Cursor;
    .end local v3    # "projection":[Ljava/lang/String;
    .end local v5    # "selectionArgs":[Ljava/lang/String;
    .end local v7    # "selection":Ljava/lang/String;
    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "msisdn":Ljava/lang/String;
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 67
    .restart local v0    # "lineName":Ljava/lang/String;
    .restart local v1    # "cursor":Landroid/database/Cursor;
    .restart local v3    # "projection":[Ljava/lang/String;
    .restart local v5    # "selectionArgs":[Ljava/lang/String;
    .restart local v7    # "selection":Ljava/lang/String;
    .restart local p0    # "context":Landroid/content/Context;
    .restart local p1    # "msisdn":Ljava/lang/String;
    :catchall_1
    move-exception v4

    :try_start_2
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_0

    :catchall_2
    move-exception v6

    invoke-virtual {v2, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v4

    :cond_0
    :goto_1
    if-eqz v1, :cond_1

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 69
    .end local v1    # "cursor":Landroid/database/Cursor;
    :cond_1
    if-nez v0, :cond_2

    .line 70
    move-object v0, p1

    .line 72
    :cond_2
    sget-object v1, Lcom/sec/internal/ims/entitlement/util/LineNameHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getLineName from db: msisdn "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " lineName "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 74
    return-object v0
.end method
