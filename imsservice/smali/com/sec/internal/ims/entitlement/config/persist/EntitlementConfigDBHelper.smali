.class public Lcom/sec/internal/ims/entitlement/config/persist/EntitlementConfigDBHelper;
.super Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
.source "EntitlementConfigDBHelper.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# direct methods
.method private static synthetic $closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    .locals 1
    .param p0, "x0"    # Ljava/lang/Throwable;
    .param p1, "x1"    # Ljava/lang/AutoCloseable;

    .line 47
    if-eqz p0, :cond_0

    :try_start_0
    invoke-interface {p1}, Ljava/lang/AutoCloseable;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Ljava/lang/AutoCloseable;->close()V

    :goto_0
    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 18
    const-class v0, Lcom/sec/internal/ims/entitlement/config/persist/EntitlementConfigDBHelper;

    .line 19
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/config/persist/EntitlementConfigDBHelper;->LOG_TAG:Ljava/lang/String;

    .line 18
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;

    .line 22
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;-><init>(Landroid/content/Context;)V

    .line 23
    return-void
.end method

.method public static deleteConfig(Landroid/content/Context;Ljava/lang/String;)V
    .locals 7
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "imsi"    # Ljava/lang/String;

    .line 120
    invoke-virtual {p0}, Landroid/content/Context;->createCredentialProtectedStorageContext()Landroid/content/Context;

    move-result-object v0

    .line 121
    .local v0, "ceContext":Landroid/content/Context;
    const-string v1, "imsi = ?"

    .line 122
    .local v1, "selection":Ljava/lang/String;
    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    .line 123
    .local v2, "selectionArgs":[Ljava/lang/String;
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/entitlement/config/contracts/EntitlementConfigContract$DeviceConfig;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v3, v4, v1, v2}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v3

    .line 125
    .local v3, "noDeletes":I
    if-lez v3, :cond_0

    .line 126
    sget-object v4, Lcom/sec/internal/ims/entitlement/config/persist/EntitlementConfigDBHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Deleted device config: successfully for imsi:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 128
    :cond_0
    return-void
.end method

.method public static getNsdsUrlFromDeviceConfig(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 10
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "defaultUrl"    # Ljava/lang/String;

    .line 131
    const-string v0, "getNsdsUrlFromDeviceConfig: "

    invoke-virtual {p0}, Landroid/content/Context;->createCredentialProtectedStorageContext()Landroid/content/Context;

    move-result-object v1

    .line 132
    .local v1, "ceContext":Landroid/content/Context;
    const/4 v2, 0x0

    .line 133
    .local v2, "entitlementUrl":Ljava/lang/String;
    const-string v3, "//janskyConfig/entitlement_server_FQDN"

    .line 134
    .local v3, "xpathExpr":Ljava/lang/String;
    :try_start_0
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    .line 135
    invoke-static {v3}, Lcom/sec/internal/ims/entitlement/config/contracts/EntitlementConfigContract$DeviceConfig;->buildXPathExprUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    .line 134
    invoke-virtual/range {v4 .. v9}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4
    :try_end_0
    .catch Landroid/database/SQLException; {:try_start_0 .. :try_end_0} :catch_0

    .local v4, "cursor":Landroid/database/Cursor;
    const/4 v5, 0x0

    .line 136
    if-eqz v4, :cond_0

    :try_start_1
    invoke-interface {v4}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 137
    const/4 v6, 0x1

    invoke-interface {v4, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v2, v6

    goto :goto_0

    .line 134
    :catchall_0
    move-exception v5

    .end local v1    # "ceContext":Landroid/content/Context;
    .end local v2    # "entitlementUrl":Ljava/lang/String;
    .end local v3    # "xpathExpr":Ljava/lang/String;
    .end local v4    # "cursor":Landroid/database/Cursor;
    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "defaultUrl":Ljava/lang/String;
    :try_start_2
    throw v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 139
    .restart local v1    # "ceContext":Landroid/content/Context;
    .restart local v2    # "entitlementUrl":Ljava/lang/String;
    .restart local v3    # "xpathExpr":Ljava/lang/String;
    .restart local v4    # "cursor":Landroid/database/Cursor;
    .restart local p0    # "context":Landroid/content/Context;
    .restart local p1    # "defaultUrl":Ljava/lang/String;
    :catchall_1
    move-exception v6

    :try_start_3
    invoke-static {v5, v4}, Lcom/sec/internal/ims/entitlement/config/persist/EntitlementConfigDBHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v1    # "ceContext":Landroid/content/Context;
    .end local v2    # "entitlementUrl":Ljava/lang/String;
    .end local v3    # "xpathExpr":Ljava/lang/String;
    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "defaultUrl":Ljava/lang/String;
    throw v6

    .restart local v1    # "ceContext":Landroid/content/Context;
    .restart local v2    # "entitlementUrl":Ljava/lang/String;
    .restart local v3    # "xpathExpr":Ljava/lang/String;
    .restart local p0    # "context":Landroid/content/Context;
    .restart local p1    # "defaultUrl":Ljava/lang/String;
    :cond_0
    :goto_0
    if-eqz v4, :cond_1

    invoke-static {v5, v4}, Lcom/sec/internal/ims/entitlement/config/persist/EntitlementConfigDBHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_3
    .catch Landroid/database/SQLException; {:try_start_3 .. :try_end_3} :catch_0

    .line 141
    .end local v4    # "cursor":Landroid/database/Cursor;
    :cond_1
    goto :goto_1

    .line 139
    :catch_0
    move-exception v4

    .line 140
    .local v4, "sqe":Landroid/database/SQLException;
    sget-object v5, Lcom/sec/internal/ims/entitlement/config/persist/EntitlementConfigDBHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Landroid/database/SQLException;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 143
    .end local v4    # "sqe":Landroid/database/SQLException;
    :goto_1
    if-eqz v2, :cond_3

    .line 144
    const-string v4, "generic_devices"

    invoke-virtual {v2, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 145
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "/generic_devices"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 147
    :cond_2
    sget-object v4, Lcom/sec/internal/ims/entitlement/config/persist/EntitlementConfigDBHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 148
    return-object v2

    .line 150
    :cond_3
    return-object p1
.end method

.method public static insertDeviceConfig(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 5
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "xmlDeviceConfig"    # Ljava/lang/String;
    .param p2, "version"    # Ljava/lang/String;
    .param p3, "imsi"    # Ljava/lang/String;

    .line 62
    invoke-virtual {p0}, Landroid/content/Context;->createCredentialProtectedStorageContext()Landroid/content/Context;

    move-result-object v0

    .line 63
    .local v0, "ceContext":Landroid/content/Context;
    const/4 v1, 0x0

    .line 64
    .local v1, "values":Landroid/content/ContentValues;
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 65
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    move-object v1, v2

    .line 66
    if-eqz p2, :cond_0

    .line 67
    const-string/jumbo v2, "version"

    invoke-virtual {v1, v2, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 69
    :cond_0
    const-string v2, "imsi"

    invoke-virtual {v1, v2, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 70
    const-string v2, "device_config"

    invoke-virtual {v1, v2, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 72
    :cond_1
    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/content/ContentValues;->size()I

    move-result v2

    if-eqz v2, :cond_2

    .line 73
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    sget-object v3, Lcom/sec/internal/ims/entitlement/config/contracts/EntitlementConfigContract$DeviceConfig;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v2, v3, v1}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v2

    .line 74
    .local v2, "configUri":Landroid/net/Uri;
    if-eqz v2, :cond_2

    .line 75
    sget-object v3, Lcom/sec/internal/ims/entitlement/config/persist/EntitlementConfigDBHelper;->LOG_TAG:Ljava/lang/String;

    const-string v4, "inserted device config in device config successfully"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 78
    .end local v2    # "configUri":Landroid/net/Uri;
    :cond_2
    return-void
.end method

.method public static migrationToCe(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "db"    # Ljava/lang/String;

    .line 154
    invoke-virtual {p0}, Landroid/content/Context;->createCredentialProtectedStorageContext()Landroid/content/Context;

    move-result-object v0

    .line 155
    .local v0, "ceContext":Landroid/content/Context;
    invoke-virtual {v0, p0, p1}, Landroid/content/Context;->moveDatabaseFrom(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 156
    sget-object v1, Lcom/sec/internal/ims/entitlement/config/persist/EntitlementConfigDBHelper;->LOG_TAG:Ljava/lang/String;

    const-string v3, "Failed to maigrate DB."

    invoke-static {v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 157
    return v2

    .line 159
    :cond_0
    invoke-virtual {p0, p1}, Landroid/content/Context;->deleteDatabase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 160
    sget-object v1, Lcom/sec/internal/ims/entitlement/config/persist/EntitlementConfigDBHelper;->LOG_TAG:Ljava/lang/String;

    const-string v3, "Failed delete DB on DE."

    invoke-static {v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 161
    return v2

    .line 163
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/entitlement/config/persist/EntitlementConfigDBHelper;->LOG_TAG:Ljava/lang/String;

    const-string v2, "migration is done"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 164
    const/4 v1, 0x1

    return v1
.end method

.method public static updateDeviceConfig(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "xmlDeviceConfig"    # Ljava/lang/String;
    .param p2, "version"    # Ljava/lang/String;
    .param p3, "imsi"    # Ljava/lang/String;

    .line 100
    sget-object v0, Lcom/sec/internal/ims/entitlement/config/persist/EntitlementConfigDBHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updateDeviceConfig: version:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 101
    invoke-virtual {p0}, Landroid/content/Context;->createCredentialProtectedStorageContext()Landroid/content/Context;

    move-result-object v0

    .line 102
    .local v0, "ceContext":Landroid/content/Context;
    const/4 v1, 0x0

    .line 103
    .local v1, "values":Landroid/content/ContentValues;
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 104
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    move-object v1, v2

    .line 105
    if-eqz p2, :cond_0

    .line 106
    const-string/jumbo v2, "version"

    invoke-virtual {v1, v2, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 108
    :cond_0
    const-string v2, "device_config"

    invoke-virtual {v1, v2, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 111
    :cond_1
    const-string v2, "imsi = ?"

    .line 112
    .local v2, "selection":Ljava/lang/String;
    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    aput-object p3, v3, v4

    .line 113
    .local v3, "selectionArgs":[Ljava/lang/String;
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    sget-object v5, Lcom/sec/internal/ims/entitlement/config/contracts/EntitlementConfigContract$DeviceConfig;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v4, v5, v1, v2, v3}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v4

    .line 114
    .local v4, "noUpdates":I
    if-lez v4, :cond_2

    .line 115
    sget-object v5, Lcom/sec/internal/ims/entitlement/config/persist/EntitlementConfigDBHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "updated device config in device config successfully with version:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 117
    :cond_2
    return-void
.end method


# virtual methods
.method public getDeviceConfig(Ljava/lang/String;)Ljava/lang/String;
    .locals 8
    .param p1, "imsi"    # Ljava/lang/String;

    .line 35
    const-string v6, "imsi = ?"

    .line 36
    .local v6, "selection":Ljava/lang/String;
    const/4 v0, 0x1

    new-array v4, v0, [Ljava/lang/String;

    const/4 v7, 0x0

    aput-object p1, v4, v7

    .line 38
    .local v4, "selectionArgs":[Ljava/lang/String;
    const-string v0, "device_config"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v2

    .line 42
    .local v2, "projection":[Ljava/lang/String;
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/config/persist/EntitlementConfigDBHelper;->mResolver:Landroid/content/ContentResolver;

    sget-object v1, Lcom/sec/internal/ims/entitlement/config/contracts/EntitlementConfigContract$DeviceConfig;->CONTENT_URI:Landroid/net/Uri;

    const/4 v5, 0x0

    move-object v3, v6

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 44
    .local v0, "cursor":Landroid/database/Cursor;
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    :try_start_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 45
    invoke-interface {v0, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 47
    invoke-static {v1, v0}, Lcom/sec/internal/ims/entitlement/config/persist/EntitlementConfigDBHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 45
    return-object v3

    .line 42
    :catchall_0
    move-exception v1

    .end local v0    # "cursor":Landroid/database/Cursor;
    .end local v2    # "projection":[Ljava/lang/String;
    .end local v4    # "selectionArgs":[Ljava/lang/String;
    .end local v6    # "selection":Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/entitlement/config/persist/EntitlementConfigDBHelper;
    .end local p1    # "imsi":Ljava/lang/String;
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 47
    .restart local v0    # "cursor":Landroid/database/Cursor;
    .restart local v2    # "projection":[Ljava/lang/String;
    .restart local v4    # "selectionArgs":[Ljava/lang/String;
    .restart local v6    # "selection":Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/entitlement/config/persist/EntitlementConfigDBHelper;
    .restart local p1    # "imsi":Ljava/lang/String;
    :catchall_1
    move-exception v3

    invoke-static {v1, v0}, Lcom/sec/internal/ims/entitlement/config/persist/EntitlementConfigDBHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_0
    if-eqz v0, :cond_1

    invoke-static {v1, v0}, Lcom/sec/internal/ims/entitlement/config/persist/EntitlementConfigDBHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 49
    .end local v0    # "cursor":Landroid/database/Cursor;
    :cond_1
    return-object v1
.end method

.method public insertDeviceConfig(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "resManageConn"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;
    .param p2, "version"    # Ljava/lang/String;
    .param p3, "imsi"    # Ljava/lang/String;

    .line 58
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/config/persist/EntitlementConfigDBHelper;->mContext:Landroid/content/Context;

    iget-object v1, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->deviceConfig:Ljava/lang/String;

    invoke-static {v0, v1, p2, p3}, Lcom/sec/internal/ims/entitlement/config/persist/EntitlementConfigDBHelper;->insertDeviceConfig(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 59
    return-void
.end method

.method public isDeviceConfigAvailable(Ljava/lang/String;)Z
    .locals 2
    .param p1, "imsi"    # Ljava/lang/String;

    .line 26
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/entitlement/config/persist/EntitlementConfigDBHelper;->getDeviceConfig(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 27
    sget-object v0, Lcom/sec/internal/ims/entitlement/config/persist/EntitlementConfigDBHelper;->LOG_TAG:Ljava/lang/String;

    const-string v1, "isDeviceConfigAvailable: no config"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 28
    const/4 v0, 0x0

    return v0

    .line 30
    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public updateDeviceConfig(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "resManageConn"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;
    .param p2, "version"    # Ljava/lang/String;
    .param p3, "imsi"    # Ljava/lang/String;

    .line 95
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/config/persist/EntitlementConfigDBHelper;->mContext:Landroid/content/Context;

    iget-object v1, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->deviceConfig:Ljava/lang/String;

    invoke-static {v0, v1, p2, p3}, Lcom/sec/internal/ims/entitlement/config/persist/EntitlementConfigDBHelper;->updateDeviceConfig(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 96
    return-void
.end method
