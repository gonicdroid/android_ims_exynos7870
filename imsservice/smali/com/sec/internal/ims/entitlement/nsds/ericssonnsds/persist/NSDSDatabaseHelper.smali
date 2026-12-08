.class public Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
.super Ljava/lang/Object;
.source "NSDSDatabaseHelper.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field protected mContext:Landroid/content/Context;

.field protected mResolver:Landroid/content/ContentResolver;


# direct methods
.method private static synthetic $closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    .locals 1
    .param p0, "x0"    # Ljava/lang/Throwable;
    .param p1, "x1"    # Ljava/lang/AutoCloseable;

    .line 147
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

    .line 62
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    .line 63
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    .line 62
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    invoke-virtual {p1}, Landroid/content/Context;->createCredentialProtectedStorageContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mContext:Landroid/content/Context;

    .line 69
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    .line 70
    return-void
.end method

.method private broadcastE911AID(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageLocationAndTC;)V
    .locals 3
    .param p1, "responseLocation"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageLocationAndTC;

    .line 717
    iget-object v0, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageLocationAndTC;->addressId:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageLocationAndTC;->aidExpiration:Ljava/lang/String;

    if-nez v0, :cond_0

    goto :goto_0

    .line 723
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.samsung.nsds.action.E911_AID_INFO_RECEIVED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 724
    .local v0, "intent":Landroid/content/Intent;
    iget-object v1, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageLocationAndTC;->addressId:Ljava/lang/String;

    const-string v2, "e911_aid"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 725
    iget-object v1, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageLocationAndTC;->aidExpiration:Ljava/lang/String;

    const-string v2, "e911_aid_expiration"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 726
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mContext:Landroid/content/Context;

    sget-object v2, Lcom/sec/ims/extensions/ContextExt;->CURRENT_OR_SELF:Landroid/os/UserHandle;

    invoke-static {v1, v0, v2}, Lcom/sec/internal/ims/config/ImsUtil;->sendBroadcast(Landroid/content/Context;Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 728
    return-void

    .line 719
    .end local v0    # "intent":Landroid/content/Intent;
    :cond_1
    :goto_0
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    const-string v1, "broadcastE911AID: invalid e911 AID info, vail"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 720
    return-void
.end method

.method private cleanUpDummyAccount(JLjava/lang/String;)V
    .locals 6
    .param p1, "accountId"    # J
    .param p3, "deviceUid"    # Ljava/lang/String;

    .line 230
    const-string v0, "_id = ? AND device_uid = ?"

    .line 231
    .local v0, "selection":Ljava/lang/String;
    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    aput-object p3, v1, v2

    .line 233
    .local v1, "selectionArgs":[Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$PendingLines;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v2, v3, v0, v1}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v2

    .line 234
    .local v2, "noDeletes":I
    if-lez v2, :cond_0

    .line 235
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "cleanUpDummyAccount: removed pending lines for "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 237
    :cond_0
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    invoke-static {p1, p2}, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Accounts;->buildAccountUri(J)Landroid/net/Uri;

    move-result-object v4

    invoke-virtual {v3, v4, v0, v1}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v2

    .line 238
    if-lez v2, :cond_1

    .line 239
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "cleanUpDummyAccount: removed dummy account, "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, " for deviceId:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 243
    :cond_1
    invoke-direct {p0, p1, p2, p3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->updateLineAccountIdForDummyAccount(JLjava/lang/String;)V

    .line 244
    return-void
.end method

.method private deleteDevice(Ljava/lang/String;)V
    .locals 10
    .param p1, "deviceUid"    # Ljava/lang/String;

    .line 2017
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getDeviceId(Ljava/lang/String;)I

    move-result v0

    int-to-long v0, v0

    .line 2018
    .local v0, "deviceRowId":J
    const-wide/16 v2, -0x1

    cmp-long v2, v0, v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_0

    .line 2020
    const-string v2, "is_local = 0 AND _id = ?"

    .line 2021
    .local v2, "where":Ljava/lang/String;
    new-array v5, v4, [Ljava/lang/String;

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v3

    .line 2022
    .local v5, "whereArgs":[Ljava/lang/String;
    iget-object v6, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Devices;->buildServicesUri(J)Landroid/net/Uri;

    move-result-object v7

    invoke-virtual {v6, v7, v2, v5}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v6

    .line 2023
    .local v6, "noDeletesForRemote":I
    if-lez v6, :cond_0

    .line 2024
    sget-object v7, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Deleted device services:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " successfully:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 2027
    .end local v2    # "where":Ljava/lang/String;
    .end local v5    # "whereArgs":[Ljava/lang/String;
    .end local v6    # "noDeletesForRemote":I
    :cond_0
    const-string v2, "is_local = 0 AND device_uid = ?"

    .line 2028
    .local v2, "selection":Ljava/lang/String;
    new-array v4, v4, [Ljava/lang/String;

    aput-object p1, v4, v3

    move-object v3, v4

    .line 2029
    .local v3, "selectionArgs":[Ljava/lang/String;
    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    sget-object v5, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Devices;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v4, v5, v2, v3}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v4

    .line 2031
    .local v4, "noDeletes":I
    if-lez v4, :cond_1

    .line 2032
    sget-object v5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Deleted device :"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " successfully"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 2034
    :cond_1
    return-void
.end method

.method private deleteLineAndServices(JJJ)V
    .locals 6
    .param p1, "accountId"    # J
    .param p3, "deviceId"    # J
    .param p5, "lineId"    # J

    .line 1995
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    invoke-static {p3, p4, p5, p6}, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Lines;->buildServicesUri(JJ)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v2}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0

    .line 1996
    .local v0, "noDeletes":I
    if-lez v0, :cond_0

    .line 1997
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "delete LineServices successfully for deviceId: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " and lineId: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p5, p6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 2001
    :cond_0
    const-string v1, "account_id = ? AND _id = ?"

    .line 2002
    .local v1, "selection":Ljava/lang/String;
    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x1

    invoke-static {p5, p6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    .line 2003
    .local v2, "selectionArgs":[Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Lines;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v3, v4, v1, v2}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0

    .line 2005
    if-lez v0, :cond_1

    .line 2006
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Deleted lineId :"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p5, p6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, " from account:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, " successfully"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 2009
    :cond_1
    return-void
.end method

.method private deleteServices(JJZ)V
    .locals 4
    .param p1, "deviceId"    # J
    .param p3, "lineId"    # J
    .param p5, "isLocalDevice"    # Z

    .line 517
    if-eqz p5, :cond_0

    .line 518
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "reprovision the line"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 519
    invoke-direct {p0, p3, p4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->reprovisionLine(J)V

    goto :goto_0

    .line 521
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    invoke-static {p1, p2, p3, p4}, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Lines;->buildServicesUri(JJ)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v2}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0

    .line 522
    .local v0, "noDeletes":I
    if-lez v0, :cond_1

    .line 523
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "deleted LineServices suceccessfully for deviceId:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " and lineId:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 526
    .end local v0    # "noDeletes":I
    :cond_1
    :goto_0
    return-void
.end method

.method private doesServiceExists(JJ)Z
    .locals 6
    .param p1, "deviceId"    # J
    .param p3, "lineId"    # J

    .line 1531
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    invoke-static {p1, p2, p3, p4}, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Lines;->buildServicesUri(JJ)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 1533
    .local v0, "cursor":Landroid/database/Cursor;
    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 1534
    const/4 v2, 0x0

    .line 1537
    if-eqz v0, :cond_0

    invoke-static {v1, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1534
    :cond_0
    return v2

    .line 1536
    :cond_1
    :try_start_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1537
    invoke-static {v1, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1536
    return v2

    .line 1531
    :catchall_0
    move-exception v1

    .end local v0    # "cursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .end local p1    # "deviceId":J
    .end local p3    # "lineId":J
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1537
    .restart local v0    # "cursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .restart local p1    # "deviceId":J
    .restart local p3    # "lineId":J
    :catchall_1
    move-exception v2

    invoke-static {v1, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v2
.end method

.method private getAllDevices()Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1507
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1508
    .local v0, "devicesUids":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const-string v1, "device_uid"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v4

    .line 1510
    .local v4, "projection":[Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Devices;->CONTENT_URI:Landroid/net/Uri;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 1512
    .local v1, "cursor":Landroid/database/Cursor;
    :goto_0
    if-eqz v1, :cond_0

    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1513
    const/4 v2, 0x0

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 1510
    :catchall_0
    move-exception v2

    .end local v0    # "devicesUids":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v1    # "cursor":Landroid/database/Cursor;
    .end local v4    # "projection":[Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1515
    .restart local v0    # "devicesUids":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v1    # "cursor":Landroid/database/Cursor;
    .restart local v4    # "projection":[Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    :catchall_1
    move-exception v3

    invoke-static {v2, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_0
    if-eqz v1, :cond_1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1516
    .end local v1    # "cursor":Landroid/database/Cursor;
    :cond_1
    return-object v0
.end method

.method private getAllLines(JLjava/lang/String;)Ljava/util/Map;
    .locals 14
    .param p1, "accountId"    # J
    .param p3, "deviceUid"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 1456
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    move-object v1, v0

    .line 1457
    .local v1, "msisdnsIdMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Long;>;"
    const-string v0, "msisdn"

    const-string v2, "_id"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v5

    .line 1458
    .local v5, "projection":[Ljava/lang/String;
    const-string v2, "(lines.account_id = ?)"

    .line 1459
    .local v2, "selection":Ljava/lang/String;
    const/4 v0, 0x1

    new-array v7, v0, [Ljava/lang/String;

    invoke-static/range {p1 .. p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    const/4 v9, 0x0

    aput-object v3, v7, v9

    .line 1460
    .local v7, "selectionArgs":[Ljava/lang/String;
    const/4 v10, 0x0

    .line 1462
    .local v10, "cursor":Landroid/database/Cursor;
    move-object v11, p0

    :try_start_0
    iget-object v3, v11, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Lines;->buildAllLinesInternalUri()Landroid/net/Uri;

    move-result-object v4

    const/4 v8, 0x0

    move-object v6, v2

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    move-object v10, v3

    .line 1464
    :goto_0
    if-eqz v10, :cond_0

    invoke-interface {v10}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 1465
    invoke-interface {v10, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v12

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v1, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 1468
    :cond_0
    if-eqz v10, :cond_1

    .line 1469
    invoke-interface {v10}, Landroid/database/Cursor;->close()V

    .line 1472
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getAllLines: accountId: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-wide v8, p1

    invoke-virtual {v3, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " deviceUid: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v4, p3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " count:"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1473
    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1472
    invoke-static {v0, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1474
    return-object v1

    .line 1468
    :catchall_0
    move-exception v0

    move-wide v8, p1

    move-object/from16 v4, p3

    if-eqz v10, :cond_2

    .line 1469
    invoke-interface {v10}, Landroid/database/Cursor;->close()V

    :cond_2
    throw v0
.end method

.method public static getConfigVersion(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 8
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "imsi"    # Ljava/lang/String;

    .line 311
    const-string/jumbo v0, "version"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v3

    .line 315
    .local v3, "projection":[Ljava/lang/String;
    const-string v0, "imsi = ?"

    .line 316
    .local v0, "selection":Ljava/lang/String;
    const/4 v1, 0x1

    new-array v5, v1, [Ljava/lang/String;

    const/4 v7, 0x0

    aput-object p1, v5, v7

    .line 317
    .local v5, "selectionArgs":[Ljava/lang/String;
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/entitlement/config/contracts/EntitlementConfigContract$DeviceConfig;->CONTENT_URI:Landroid/net/Uri;

    const/4 v6, 0x0

    move-object v4, v0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 319
    .local v1, "cursor":Landroid/database/Cursor;
    const/4 v2, 0x0

    if-eqz v1, :cond_0

    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 320
    invoke-interface {v1, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 321
    invoke-interface {v1, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 323
    invoke-static {v2, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 321
    return-object v4

    .line 317
    :catchall_0
    move-exception v2

    .end local v0    # "selection":Ljava/lang/String;
    .end local v1    # "cursor":Landroid/database/Cursor;
    .end local v3    # "projection":[Ljava/lang/String;
    .end local v5    # "selectionArgs":[Ljava/lang/String;
    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "imsi":Ljava/lang/String;
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 323
    .restart local v0    # "selection":Ljava/lang/String;
    .restart local v1    # "cursor":Landroid/database/Cursor;
    .restart local v3    # "projection":[Ljava/lang/String;
    .restart local v5    # "selectionArgs":[Ljava/lang/String;
    .restart local p0    # "context":Landroid/content/Context;
    .restart local p1    # "imsi":Ljava/lang/String;
    :catchall_1
    move-exception v4

    invoke-static {v2, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v4

    :cond_0
    if-eqz v1, :cond_1

    invoke-static {v2, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 324
    .end local v1    # "cursor":Landroid/database/Cursor;
    :cond_1
    const-string v1, "0"

    return-object v1
.end method

.method private getCurrentPendingLines()Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1483
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getCurrentPendingLines:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1485
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1486
    .local v0, "msisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const-string v1, "msisdn"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v4

    .line 1487
    .local v4, "projection":[Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$PendingLines;->CONTENT_URI:Landroid/net/Uri;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 1489
    .local v1, "cursor":Landroid/database/Cursor;
    if-eqz v1, :cond_0

    .line 1490
    :try_start_0
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getCurrentPendingLines: found "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v1}, Landroid/database/Cursor;->getCount()I

    move-result v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " counts."

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1491
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    .line 1492
    :goto_0
    invoke-interface {v1}, Landroid/database/Cursor;->isAfterLast()Z

    move-result v2

    if-nez v2, :cond_0

    .line 1493
    const/4 v2, 0x0

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1494
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 1487
    :catchall_0
    move-exception v2

    .end local v0    # "msisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v1    # "cursor":Landroid/database/Cursor;
    .end local v4    # "projection":[Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1497
    .restart local v0    # "msisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v1    # "cursor":Landroid/database/Cursor;
    .restart local v4    # "projection":[Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    :catchall_1
    move-exception v3

    invoke-static {v2, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_0
    if-eqz v1, :cond_1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1498
    .end local v1    # "cursor":Landroid/database/Cursor;
    :cond_1
    return-object v0
.end method

.method private getLineDetail(Ljava/lang/String;[Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;
    .locals 13
    .param p1, "selection"    # Ljava/lang/String;
    .param p2, "selectionArgs"    # [Ljava/lang/String;

    .line 1363
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;

    invoke-direct {v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;-><init>()V

    .line 1364
    .local v0, "lineDetail":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;
    const-string v1, "_id"

    const-string v2, "msisdn"

    const-string v3, "location_status"

    const-string/jumbo v4, "tc_status"

    const-string v5, "e911_address_id"

    const-string v6, "e911_aid_expiration"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v9

    .line 1367
    .local v9, "projection":[Ljava/lang/String;
    iget-object v7, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    sget-object v8, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Lines;->CONTENT_URI:Landroid/net/Uri;

    const/4 v12, 0x0

    move-object v10, p1

    move-object v11, p2

    invoke-virtual/range {v7 .. v12}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 1369
    .local v1, "cursor":Landroid/database/Cursor;
    if-eqz v1, :cond_0

    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1370
    const/4 v2, 0x0

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    int-to-long v2, v2

    iput-wide v2, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->lineId:J

    .line 1371
    const/4 v2, 0x1

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->msisdn:Ljava/lang/String;

    .line 1372
    const/4 v2, 0x2

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    iput v2, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->locationStatus:I

    .line 1373
    const/4 v2, 0x3

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    iput v2, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->tcStatus:I

    .line 1374
    const/4 v2, 0x4

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->e911AddressId:Ljava/lang/String;

    .line 1375
    const/4 v2, 0x5

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->e911AidExpiration:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 1367
    :catchall_0
    move-exception v2

    .end local v0    # "lineDetail":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;
    .end local v1    # "cursor":Landroid/database/Cursor;
    .end local v9    # "projection":[Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .end local p1    # "selection":Ljava/lang/String;
    .end local p2    # "selectionArgs":[Ljava/lang/String;
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1377
    .restart local v0    # "lineDetail":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;
    .restart local v1    # "cursor":Landroid/database/Cursor;
    .restart local v9    # "projection":[Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .restart local p1    # "selection":Ljava/lang/String;
    .restart local p2    # "selectionArgs":[Ljava/lang/String;
    :catchall_1
    move-exception v3

    invoke-static {v2, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_0
    :goto_0
    if-eqz v1, :cond_1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1378
    .end local v1    # "cursor":Landroid/database/Cursor;
    :cond_1
    return-object v0
.end method

.method private getLineIdFromAllLinesIf(Ljava/lang/String;)J
    .locals 12
    .param p1, "msisdn"    # Ljava/lang/String;

    .line 1043
    const-string v6, "msisdn = ? AND account_id = 0"

    .line 1044
    .local v6, "selection":Ljava/lang/String;
    const/4 v0, 0x1

    new-array v4, v0, [Ljava/lang/String;

    const/4 v7, 0x0

    aput-object p1, v4, v7

    .line 1045
    .local v4, "selectionArgs":[Ljava/lang/String;
    const-string v0, "_id"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v2

    .line 1047
    .local v2, "projection":[Ljava/lang/String;
    const-wide/16 v8, -0x1

    .line 1048
    .local v8, "lineId":J
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Lines;->buildAllLinesInternalUri()Landroid/net/Uri;

    move-result-object v1

    const/4 v5, 0x0

    move-object v3, v6

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 1050
    .local v0, "cursor":Landroid/database/Cursor;
    if-eqz v0, :cond_0

    :try_start_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1051
    invoke-interface {v0, v7}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v10
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-wide v8, v10

    goto :goto_0

    .line 1048
    :catchall_0
    move-exception v1

    .end local v0    # "cursor":Landroid/database/Cursor;
    .end local v2    # "projection":[Ljava/lang/String;
    .end local v4    # "selectionArgs":[Ljava/lang/String;
    .end local v6    # "selection":Ljava/lang/String;
    .end local v8    # "lineId":J
    .end local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .end local p1    # "msisdn":Ljava/lang/String;
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1053
    .restart local v0    # "cursor":Landroid/database/Cursor;
    .restart local v2    # "projection":[Ljava/lang/String;
    .restart local v4    # "selectionArgs":[Ljava/lang/String;
    .restart local v6    # "selection":Ljava/lang/String;
    .restart local v8    # "lineId":J
    .restart local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .restart local p1    # "msisdn":Ljava/lang/String;
    :catchall_1
    move-exception v3

    invoke-static {v1, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_0
    :goto_0
    if-eqz v0, :cond_1

    const/4 v1, 0x0

    invoke-static {v1, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1054
    .end local v0    # "cursor":Landroid/database/Cursor;
    :cond_1
    return-wide v8
.end method

.method private getPendingLineId(Ljava/lang/String;)J
    .locals 13
    .param p1, "msisdn"    # Ljava/lang/String;

    .line 1613
    const-string v6, "msisdn = ?"

    .line 1614
    .local v6, "selection":Ljava/lang/String;
    const/4 v0, 0x1

    new-array v4, v0, [Ljava/lang/String;

    const/4 v7, 0x0

    aput-object p1, v4, v7

    .line 1615
    .local v4, "selectionArgs":[Ljava/lang/String;
    const-string v0, "_id"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v2

    .line 1617
    .local v2, "projection":[Ljava/lang/String;
    const-wide/16 v8, -0x1

    .line 1618
    .local v8, "pendingLineId":J
    sget-object v10, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$PendingLines;->CONTENT_URI:Landroid/net/Uri;

    .line 1620
    .local v10, "uri":Landroid/net/Uri;
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    const/4 v5, 0x0

    move-object v1, v10

    move-object v3, v6

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 1622
    .local v0, "cursor":Landroid/database/Cursor;
    if-eqz v0, :cond_0

    :try_start_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1623
    invoke-interface {v0, v7}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v11
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-wide v8, v11

    goto :goto_0

    .line 1620
    :catchall_0
    move-exception v1

    .end local v0    # "cursor":Landroid/database/Cursor;
    .end local v2    # "projection":[Ljava/lang/String;
    .end local v4    # "selectionArgs":[Ljava/lang/String;
    .end local v6    # "selection":Ljava/lang/String;
    .end local v8    # "pendingLineId":J
    .end local v10    # "uri":Landroid/net/Uri;
    .end local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .end local p1    # "msisdn":Ljava/lang/String;
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1625
    .restart local v0    # "cursor":Landroid/database/Cursor;
    .restart local v2    # "projection":[Ljava/lang/String;
    .restart local v4    # "selectionArgs":[Ljava/lang/String;
    .restart local v6    # "selection":Ljava/lang/String;
    .restart local v8    # "pendingLineId":J
    .restart local v10    # "uri":Landroid/net/Uri;
    .restart local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .restart local p1    # "msisdn":Ljava/lang/String;
    :catchall_1
    move-exception v3

    invoke-static {v1, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_0
    :goto_0
    if-eqz v0, :cond_1

    const/4 v1, 0x0

    invoke-static {v1, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1626
    .end local v0    # "cursor":Landroid/database/Cursor;
    :cond_1
    return-wide v8
.end method

.method private getServiceEntriesForDevice(J)Ljava/util/Map;
    .locals 13
    .param p1, "deviceId"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;",
            ">;"
        }
    .end annotation

    .line 1430
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 1431
    .local v0, "msisdnServiceInstanceMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;>;"
    const-string v1, "line_id"

    const-string/jumbo v2, "service_msisdn"

    const-string/jumbo v3, "service_instance_id"

    filled-new-array {v1, v2, v3}, [Ljava/lang/String;

    move-result-object v6

    .line 1432
    .local v6, "projection":[Ljava/lang/String;
    const-string v1, "device_id = ?"

    .line 1434
    .local v1, "selection":Ljava/lang/String;
    const/4 v2, 0x1

    new-array v8, v2, [Ljava/lang/String;

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    const/4 v10, 0x0

    aput-object v3, v8, v10

    .line 1435
    .local v8, "selectionArgs":[Ljava/lang/String;
    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    sget-object v5, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Services;->CONTENT_URI:Landroid/net/Uri;

    const/4 v9, 0x0

    move-object v7, v1

    invoke-virtual/range {v4 .. v9}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    .line 1437
    .local v3, "cursor":Landroid/database/Cursor;
    :goto_0
    if-eqz v3, :cond_0

    :try_start_0
    invoke-interface {v3}, Landroid/database/Cursor;->moveToNext()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 1438
    new-instance v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;

    invoke-direct {v4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;-><init>()V

    .line 1439
    .local v4, "svcInstDetail":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;
    invoke-interface {v3, v10}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v11

    iput-wide v11, v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;->lineId:J

    .line 1440
    invoke-interface {v3, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;->serviceMsisdn:Ljava/lang/String;

    .line 1441
    const/4 v5, 0x2

    invoke-interface {v3, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;->serviceInstanceId:Ljava/lang/String;

    .line 1442
    iget-object v5, v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;->serviceMsisdn:Ljava/lang/String;

    invoke-interface {v0, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1443
    nop

    .end local v4    # "svcInstDetail":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;
    goto :goto_0

    .line 1435
    :catchall_0
    move-exception v2

    .end local v0    # "msisdnServiceInstanceMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;>;"
    .end local v1    # "selection":Ljava/lang/String;
    .end local v3    # "cursor":Landroid/database/Cursor;
    .end local v6    # "projection":[Ljava/lang/String;
    .end local v8    # "selectionArgs":[Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .end local p1    # "deviceId":J
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1444
    .restart local v0    # "msisdnServiceInstanceMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;>;"
    .restart local v1    # "selection":Ljava/lang/String;
    .restart local v3    # "cursor":Landroid/database/Cursor;
    .restart local v6    # "projection":[Ljava/lang/String;
    .restart local v8    # "selectionArgs":[Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .restart local p1    # "deviceId":J
    :catchall_1
    move-exception v4

    invoke-static {v2, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v4

    :cond_0
    if-eqz v3, :cond_1

    const/4 v2, 0x0

    invoke-static {v2, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1445
    .end local v3    # "cursor":Landroid/database/Cursor;
    :cond_1
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getServiceEntriesForDevice: deviceId "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " size "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1446
    return-object v0
.end method

.method private insertDevice(JLjava/lang/String;Ljava/lang/String;ZIZ)J
    .locals 7
    .param p1, "accountId"    # J
    .param p3, "deviceUId"    # Ljava/lang/String;
    .param p4, "deviceName"    # Ljava/lang/String;
    .param p5, "isPrimary"    # Z
    .param p6, "deviceType"    # I
    .param p7, "isLocal"    # Z

    .line 1069
    const-wide/16 v0, -0x1

    .line 1070
    .local v0, "deviceRowId":J
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 1071
    .local v2, "values":Landroid/content/ContentValues;
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const-string v4, "device_account_id"

    invoke-virtual {v2, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 1072
    const-string v3, "device_uid"

    invoke-virtual {v2, v3, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1073
    const-string v3, "device_name"

    invoke-virtual {v2, v3, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1074
    invoke-static {p5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v4, "is_primary"

    invoke-virtual {v2, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 1075
    invoke-static {p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "device_type"

    invoke-virtual {v2, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1076
    invoke-static {p7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "is_local"

    invoke-virtual {v2, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1077
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Devices;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v3, v4, v2}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v3

    .line 1078
    .local v3, "deviceUri":Landroid/net/Uri;
    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "inserted deviceUri:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1079
    if-eqz v3, :cond_0

    .line 1080
    invoke-virtual {v3}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v4

    const/4 v5, 0x1

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    .line 1082
    :cond_0
    return-wide v0
.end method

.method private insertDeviceIfNotExists(JLjava/lang/String;ZZ)J
    .locals 13
    .param p1, "accountId"    # J
    .param p3, "deviceUId"    # Ljava/lang/String;
    .param p4, "isPrimary"    # Z
    .param p5, "isLocal"    # Z

    .line 1022
    move-object v8, p0

    move-object/from16 v9, p3

    invoke-virtual {p0, v9}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getDeviceId(Ljava/lang/String;)I

    move-result v0

    int-to-long v10, v0

    .line 1023
    .local v10, "deviceRowId":J
    const-wide/16 v0, -0x1

    cmp-long v0, v10, v0

    if-nez v0, :cond_1

    .line 1024
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "device does not exist with :"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " creating one"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1026
    iget-object v0, v8, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/sec/internal/ims/entitlement/util/DeviceNameHelper;->getDeviceName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 1027
    .local v0, "deviceName":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1028
    move-object/from16 v0, p3

    move-object v12, v0

    goto :goto_0

    .line 1027
    :cond_0
    move-object v12, v0

    .line 1031
    .end local v0    # "deviceName":Ljava/lang/String;
    .local v12, "deviceName":Ljava/lang/String;
    :goto_0
    const/4 v6, 0x0

    move-object v0, p0

    move-wide v1, p1

    move-object/from16 v3, p3

    move-object v4, v12

    move/from16 v5, p4

    move/from16 v7, p5

    invoke-direct/range {v0 .. v7}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->insertDevice(JLjava/lang/String;Ljava/lang/String;ZIZ)J

    move-result-wide v10

    .line 1034
    .end local v12    # "deviceName":Ljava/lang/String;
    :cond_1
    return-wide v10
.end method

.method private insertGcmPushToken(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4
    .param p1, "token"    # Ljava/lang/String;
    .param p2, "senderId"    # Ljava/lang/String;
    .param p3, "protocolToServer"    # Ljava/lang/String;
    .param p4, "deviceUid"    # Ljava/lang/String;

    .line 87
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    const-string v1, "insertGcmPushToken()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 89
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 91
    .local v0, "values":Landroid/content/ContentValues;
    const-string v1, "gcm_token"

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 92
    const-string/jumbo v1, "sender_id"

    invoke-virtual {v0, v1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 94
    const-string/jumbo v1, "protocol_to_server"

    invoke-virtual {v0, v1, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 95
    const-string v1, "device_uid"

    invoke-virtual {v0, v1, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 96
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$GcmTokens;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v1, v2, v0}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v1

    .line 97
    .local v1, "gcmTokenUri":Landroid/net/Uri;
    if-eqz v1, :cond_0

    .line 98
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    const-string v3, "inserted GCM token successfully"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    :cond_0
    return-void
.end method

.method private insertLine(JJLcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RegisteredMSISDN;Ljava/lang/String;Ljava/lang/String;)V
    .locals 12
    .param p1, "accountId"    # J
    .param p3, "deviceId"    # J
    .param p5, "registeredMsisdn"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RegisteredMSISDN;
    .param p6, "friendlyLineName"    # Ljava/lang/String;
    .param p7, "lineType"    # Ljava/lang/String;

    .line 898
    move-object/from16 v0, p5

    iget-object v6, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RegisteredMSISDN;->msisdn:Ljava/lang/String;

    iget-object v8, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RegisteredMSISDN;->isOwner:Ljava/lang/Boolean;

    iget-object v10, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RegisteredMSISDN;->serviceName:Ljava/lang/String;

    iget-object v11, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RegisteredMSISDN;->serviceFingerprint:Ljava/lang/String;

    move-object v1, p0

    move-wide v2, p1

    move-wide v4, p3

    move-object/from16 v7, p6

    move-object/from16 v9, p7

    invoke-direct/range {v1 .. v11}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->insertLineWithServiceDetail(JJLjava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)J

    .line 901
    return-void
.end method

.method private insertLineWithServiceDetail(JJLjava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)J
    .locals 18
    .param p1, "accountId"    # J
    .param p3, "deviceId"    # J
    .param p5, "msisdn"    # Ljava/lang/String;
    .param p6, "fiendlyName"    # Ljava/lang/String;
    .param p7, "isOwner"    # Ljava/lang/Boolean;
    .param p8, "lineType"    # Ljava/lang/String;
    .param p9, "serviceName"    # Ljava/lang/String;
    .param p10, "serviceFingerprint"    # Ljava/lang/String;

    .line 922
    move-object/from16 v9, p5

    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    move-object v10, v0

    .line 923
    .local v10, "values":Landroid/content/ContentValues;
    invoke-static/range {p1 .. p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "account_id"

    invoke-virtual {v10, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 924
    const-string v0, "msisdn"

    invoke-virtual {v10, v0, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 925
    const-string v0, "friendly_name"

    move-object/from16 v11, p6

    invoke-virtual {v10, v0, v11}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 926
    const-string v0, "is_owner"

    move-object/from16 v12, p7

    invoke-virtual {v10, v0, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 927
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string/jumbo v1, "status"

    invoke-virtual {v10, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 928
    const-string/jumbo v0, "type"

    move-object/from16 v13, p8

    invoke-virtual {v10, v0, v13}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 929
    move-object/from16 v14, p0

    iget-object v0, v14, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Lines;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v0, v1, v10}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v15

    .line 930
    .local v15, "lineUri":Landroid/net/Uri;
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "inserted lineUri:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 931
    const-wide/16 v0, -0x1

    .line 932
    .local v0, "lineId":J
    if-eqz v15, :cond_0

    invoke-virtual {v15}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 933
    invoke-virtual {v15}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v2

    const/4 v3, 0x1

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v16

    .line 934
    .end local v0    # "lineId":J
    .local v16, "lineId":J
    const/4 v7, 0x0

    move-object/from16 v0, p0

    move-wide/from16 v1, v16

    move-wide/from16 v3, p3

    move-object/from16 v5, p9

    move-object/from16 v6, p10

    move-object/from16 v8, p5

    invoke-direct/range {v0 .. v8}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->insertServiceNameAndFingerPrint(JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 936
    .local v0, "serviceUri":Landroid/net/Uri;
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "insertLineWithServiceDetail: inserted line service Uri:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 937
    .end local v0    # "serviceUri":Landroid/net/Uri;
    move-wide/from16 v0, v16

    goto :goto_0

    .line 938
    .end local v16    # "lineId":J
    .local v0, "lineId":J
    :cond_0
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "insertLineWithServiceDetail: failed for msisdn:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 947
    :goto_0
    return-wide v0
.end method

.method private insertPendingLine(JLjava/lang/String;Ljava/lang/String;I)J
    .locals 7
    .param p1, "accountId"    # J
    .param p3, "msisdn"    # Ljava/lang/String;
    .param p4, "tid"    # Ljava/lang/String;
    .param p5, "status"    # I

    .line 1549
    invoke-direct {p0, p3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getPendingLineId(Ljava/lang/String;)J

    move-result-wide v0

    .line 1550
    .local v0, "pendingLineId":J
    const-wide/16 v2, -0x1

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    .line 1551
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 1552
    .local v2, "values":Landroid/content/ContentValues;
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const-string v4, "account_id"

    invoke-virtual {v2, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 1553
    const-string v3, "msisdn"

    invoke-virtual {v2, v3, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1554
    const-string/jumbo v3, "tid"

    invoke-virtual {v2, v3, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1555
    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string/jumbo v4, "status"

    invoke-virtual {v2, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1556
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$PendingLines;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v3, v4, v2}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v3

    .line 1557
    .local v3, "pendingLineUri":Landroid/net/Uri;
    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "inserted pendingLineUri:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1558
    invoke-virtual {v3}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v4

    const/4 v5, 0x1

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    .line 1561
    .end local v2    # "values":Landroid/content/ContentValues;
    .end local v3    # "pendingLineUri":Landroid/net/Uri;
    :cond_0
    return-wide v0
.end method

.method private insertServiceIfNotExists(JJLcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RegisteredMSISDN;)V
    .locals 10
    .param p1, "deviceId"    # J
    .param p3, "lineId"    # J
    .param p5, "registeredMsisdn"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RegisteredMSISDN;

    .line 1521
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->doesServiceExists(JJ)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1522
    iget-object v6, p5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RegisteredMSISDN;->serviceName:Ljava/lang/String;

    iget-object v7, p5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RegisteredMSISDN;->serviceFingerprint:Ljava/lang/String;

    const/4 v8, 0x0

    iget-object v9, p5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RegisteredMSISDN;->msisdn:Ljava/lang/String;

    move-object v1, p0

    move-wide v2, p3

    move-wide v4, p1

    invoke-direct/range {v1 .. v9}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->insertServiceNameAndFingerPrint(JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 1526
    .local v0, "serviceUri":Landroid/net/Uri;
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "inserted line service Uri:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1528
    .end local v0    # "serviceUri":Landroid/net/Uri;
    :cond_0
    return-void
.end method

.method private insertServiceNameAndFingerPrint(JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;
    .locals 3
    .param p1, "lineId"    # J
    .param p3, "deviceId"    # J
    .param p5, "serviceName"    # Ljava/lang/String;
    .param p6, "serviceFingerprint"    # Ljava/lang/String;
    .param p7, "serviceInstanceId"    # Ljava/lang/String;
    .param p8, "serviceMsisdn"    # Ljava/lang/String;

    .line 961
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 962
    .local v0, "values":Landroid/content/ContentValues;
    const-string/jumbo v1, "service_name"

    invoke-virtual {v0, v1, p5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 963
    const-string/jumbo v1, "service_msisdn"

    invoke-virtual {v0, v1, p8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 964
    const-string/jumbo v1, "service_fingerprint"

    invoke-virtual {v0, v1, p6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 966
    const-string/jumbo v1, "service_instance_id"

    invoke-virtual {v0, v1, p7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 968
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    invoke-static {p3, p4, p1, p2}, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Lines;->buildServicesUri(JJ)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v1

    return-object v1
.end method

.method public static migrationToCe(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "db"    # Ljava/lang/String;

    .line 2228
    invoke-virtual {p0}, Landroid/content/Context;->createCredentialProtectedStorageContext()Landroid/content/Context;

    move-result-object v0

    .line 2229
    .local v0, "ceContext":Landroid/content/Context;
    invoke-virtual {v0, p0, p1}, Landroid/content/Context;->moveDatabaseFrom(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 2230
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    const-string v3, "Failed to maigrate DB."

    invoke-static {v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 2231
    return v2

    .line 2233
    :cond_0
    invoke-virtual {p0, p1}, Landroid/content/Context;->deleteDatabase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 2234
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    const-string v3, "Failed delete DB on DE."

    invoke-static {v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 2235
    return v2

    .line 2237
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    const-string v2, "migration is done"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2238
    const/4 v1, 0x1

    return v1
.end method

.method private reprovisionLine(J)V
    .locals 3
    .param p1, "lineId"    # J

    .line 529
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {p1, p2}, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Lines;->buildReprovisionLineUri(J)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v2, v2}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 530
    return-void
.end method

.method private resetServiceInstanceDetail(JJ)V
    .locals 4
    .param p1, "deviceId"    # J
    .param p3, "lineId"    # J

    .line 743
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "resetServiceInstanceDetail: deviceId "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " lineId "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 745
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 746
    .local v0, "values":Landroid/content/ContentValues;
    const-string/jumbo v1, "service_instance_id"

    invoke-virtual {v0, v1}, Landroid/content/ContentValues;->putNull(Ljava/lang/String;)V

    .line 748
    const-string/jumbo v1, "service_instance_token"

    invoke-virtual {v0, v1}, Landroid/content/ContentValues;->putNull(Ljava/lang/String;)V

    .line 749
    const-string/jumbo v1, "service_token_expire_time"

    invoke-virtual {v0, v1}, Landroid/content/ContentValues;->putNull(Ljava/lang/String;)V

    .line 750
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    invoke-static {p1, p2, p3, p4}, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Lines;->buildServicesUri(JJ)Landroid/net/Uri;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v0, v3, v3}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v1

    .line 752
    .local v1, "noUpdates":I
    if-lez v1, :cond_0

    .line 753
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "resetServiceInstanceDetail: updated"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 755
    :cond_0
    return-void
.end method

.method private syncDeviceInstance(JLjava/util/List;Ljava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInstance;)V
    .locals 10
    .param p1, "accountId"    # J
    .param p4, "localDeviceUniqueId"    # Ljava/lang/String;
    .param p5, "deviceInstance"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInstance;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInstance;",
            ")V"
        }
    .end annotation

    .line 1843
    .local p3, "deviceUidsInDb":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v0, p5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInstance;->deviceId:Ljava/lang/String;

    invoke-static {v0}, Lcom/sec/internal/ims/entitlement/util/Base64Decoder;->decode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1844
    .local v0, "decodedDeviceId":Ljava/lang/String;
    iget-object v1, p5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInstance;->deviceName:Ljava/lang/String;

    .line 1845
    .local v1, "deviceName":Ljava/lang/String;
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1846
    move-object v1, v0

    move-object v9, v1

    goto :goto_0

    .line 1845
    :cond_0
    move-object v9, v1

    .line 1849
    .end local v1    # "deviceName":Ljava/lang/String;
    .local v9, "deviceName":Ljava/lang/String;
    :goto_0
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "syncDevices. incoming device uid: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " accountId "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " localDeviceUniqueId "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1851
    invoke-interface {p3, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 1852
    const/4 v6, 0x0

    iget v7, p5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInstance;->deviceType:I

    const/4 v8, 0x0

    move-object v1, p0

    move-wide v2, p1

    move-object v4, v0

    move-object v5, v9

    invoke-direct/range {v1 .. v8}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->insertDevice(JLjava/lang/String;Ljava/lang/String;ZIZ)J

    .line 1854
    :cond_1
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getDeviceId(Ljava/lang/String;)I

    move-result v1

    int-to-long v7, v1

    .line 1855
    .local v7, "deviceRowId":J
    invoke-virtual {p0, v7, v8, v9}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->updateDeviceName(JLjava/lang/String;)V

    .line 1856
    iget-object v5, p5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInstance;->serviceInstances:Ljava/util/ArrayList;

    move-object v1, p0

    move-wide v2, v7

    move-object v4, p4

    move-object v6, v0

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->syncServiceInstancesForDevice(JLjava/lang/String;Ljava/util/List;Ljava/lang/String;)V

    .line 1858
    return-void
.end method

.method private syncServiceInstancesForDevice(JLjava/lang/String;Ljava/util/List;Ljava/lang/String;)V
    .locals 24
    .param p1, "deviceId"    # J
    .param p3, "localDeviceUniqueId"    # Ljava/lang/String;
    .param p5, "decodedDeviceId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 1631
    .local p4, "serviceInstances":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;>;"
    move-object/from16 v9, p0

    move-wide/from16 v10, p1

    move-object/from16 v12, p3

    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "syncServiceInstancesForDevice: updating existing lines with service instance for deviceId "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1634
    move-object/from16 v13, p5

    invoke-virtual {v12, v13}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v14

    .line 1635
    .local v14, "isLocalDevice":Z
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "syncServiceInstancesForDevice: isLocalDevice "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1637
    if-nez p4, :cond_0

    .line 1638
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "serviceInstances is null"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1639
    return-void

    .line 1642
    :cond_0
    invoke-direct/range {p0 .. p2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getServiceEntriesForDevice(J)Ljava/util/Map;

    move-result-object v15

    .line 1643
    .local v15, "msisdnServiceInstanceMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;>;"
    invoke-interface {v15}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v8

    .line 1644
    .local v8, "serviceMsisdnsInDb":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v7, v0

    .line 1645
    .local v7, "incomingMsisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface/range {p4 .. p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_0
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;

    .line 1646
    .local v6, "serviceInstance":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "syncServiceInstancesForDevice: deviceId "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " serviceInstanceMsisdn: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v6, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->msisdn:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1647
    iget-object v0, v6, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->msisdn:Ljava/lang/String;

    invoke-interface {v7, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1649
    const/4 v0, -0x1

    .line 1650
    .local v0, "status":I
    if-eqz v14, :cond_1

    .line 1651
    const/4 v0, 0x1

    move v5, v0

    goto :goto_1

    .line 1650
    :cond_1
    move v5, v0

    .line 1653
    .end local v0    # "status":I
    .local v5, "status":I
    :goto_1
    iget-object v0, v6, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->msisdn:Ljava/lang/String;

    invoke-virtual {v9, v0, v12, v5}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getLineIdFromAllLines(Ljava/lang/String;Ljava/lang/String;I)J

    move-result-wide v3

    .line 1654
    .local v3, "lineId":J
    iget-object v0, v6, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->msisdn:Ljava/lang/String;

    invoke-interface {v8, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 1657
    if-nez v14, :cond_2

    const-wide/16 v0, -0x1

    cmp-long v0, v3, v0

    if-eqz v0, :cond_2

    .line 1658
    iget-object v1, v6, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->serviceName:Ljava/lang/String;

    const/16 v17, 0x0

    iget-object v2, v6, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->serviceInstanceId:Ljava/lang/String;

    iget-object v0, v6, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->msisdn:Ljava/lang/String;

    move-object/from16 v18, v0

    move-object/from16 v0, p0

    move-object/from16 v19, v1

    move-object/from16 v20, v2

    move-wide v1, v3

    move-wide/from16 v21, v3

    .end local v3    # "lineId":J
    .local v21, "lineId":J
    move-wide/from16 v3, p1

    move/from16 v23, v5

    .end local v5    # "status":I
    .local v23, "status":I
    move-object/from16 v5, v19

    move-object v10, v6

    .end local v6    # "serviceInstance":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;
    .local v10, "serviceInstance":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;
    move-object/from16 v6, v17

    move-object v11, v7

    .end local v7    # "incomingMsisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v11, "incomingMsisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    move-object/from16 v7, v20

    move-object/from16 v17, v8

    .end local v8    # "serviceMsisdnsInDb":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local v17, "serviceMsisdnsInDb":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    move-object/from16 v8, v18

    invoke-direct/range {v0 .. v8}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->insertServiceNameAndFingerPrint(JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 1662
    .local v0, "serviceUri":Landroid/net/Uri;
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "syncServiceInstancesForDevice: inserted line service Uri:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1663
    .end local v0    # "serviceUri":Landroid/net/Uri;
    goto/16 :goto_2

    .line 1657
    .end local v10    # "serviceInstance":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;
    .end local v11    # "incomingMsisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v17    # "serviceMsisdnsInDb":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v21    # "lineId":J
    .end local v23    # "status":I
    .restart local v3    # "lineId":J
    .restart local v5    # "status":I
    .restart local v6    # "serviceInstance":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;
    .restart local v7    # "incomingMsisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v8    # "serviceMsisdnsInDb":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_2
    move-wide/from16 v21, v3

    move/from16 v23, v5

    move-object v10, v6

    move-object v11, v7

    move-object/from16 v17, v8

    .line 1664
    .end local v3    # "lineId":J
    .end local v5    # "status":I
    .end local v6    # "serviceInstance":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;
    .end local v7    # "incomingMsisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v8    # "serviceMsisdnsInDb":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v10    # "serviceInstance":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;
    .restart local v11    # "incomingMsisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v17    # "serviceMsisdnsInDb":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v21    # "lineId":J
    .restart local v23    # "status":I
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "syncServiceInstancesForDevice.There is some mismatch, since this msisdn is not present in db:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v10, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->msisdn:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 1668
    .end local v10    # "serviceInstance":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;
    .end local v11    # "incomingMsisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v17    # "serviceMsisdnsInDb":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v21    # "lineId":J
    .end local v23    # "status":I
    .restart local v3    # "lineId":J
    .restart local v5    # "status":I
    .restart local v6    # "serviceInstance":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;
    .restart local v7    # "incomingMsisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v8    # "serviceMsisdnsInDb":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_3
    move-wide/from16 v21, v3

    move/from16 v23, v5

    move-object v10, v6

    move-object v11, v7

    move-object/from16 v17, v8

    .end local v3    # "lineId":J
    .end local v5    # "status":I
    .end local v6    # "serviceInstance":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;
    .end local v7    # "incomingMsisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v8    # "serviceMsisdnsInDb":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v10    # "serviceInstance":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;
    .restart local v11    # "incomingMsisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v17    # "serviceMsisdnsInDb":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v21    # "lineId":J
    .restart local v23    # "status":I
    iget-object v0, v10, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->msisdn:Ljava/lang/String;

    invoke-interface {v15, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;

    .line 1669
    .local v0, "serviceInstanceInDb":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;
    iget-object v1, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;->serviceInstanceId:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_6

    iget-object v1, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;->serviceInstanceId:Ljava/lang/String;

    iget-object v2, v10, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->serviceInstanceId:Ljava/lang/String;

    .line 1670
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    .line 1671
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "syncServiceInstancesForDevice:service instance mismatch for for msisdn:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v10, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->msisdn:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " msisdn in db:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;->serviceMsisdn:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1673
    if-eqz v14, :cond_4

    .line 1674
    move-wide/from16 v1, v21

    .end local v21    # "lineId":J
    .local v1, "lineId":J
    invoke-direct {v9, v1, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->reprovisionLine(J)V

    goto :goto_2

    .line 1673
    .end local v1    # "lineId":J
    .restart local v21    # "lineId":J
    :cond_4
    move-wide/from16 v1, v21

    .end local v21    # "lineId":J
    .restart local v1    # "lineId":J
    goto :goto_2

    .line 1670
    .end local v1    # "lineId":J
    .restart local v21    # "lineId":J
    :cond_5
    move-wide/from16 v1, v21

    .end local v21    # "lineId":J
    .restart local v1    # "lineId":J
    goto :goto_2

    .line 1669
    .end local v1    # "lineId":J
    .restart local v21    # "lineId":J
    :cond_6
    move-wide/from16 v1, v21

    .line 1681
    .end local v0    # "serviceInstanceInDb":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;
    .end local v10    # "serviceInstance":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;
    .end local v21    # "lineId":J
    .end local v23    # "status":I
    :goto_2
    move-object v7, v11

    move-object/from16 v8, v17

    move-wide/from16 v10, p1

    goto/16 :goto_0

    .line 1691
    .end local v11    # "incomingMsisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v17    # "serviceMsisdnsInDb":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v7    # "incomingMsisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v8    # "serviceMsisdnsInDb":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_7
    move-object v11, v7

    move-object/from16 v17, v8

    .end local v7    # "incomingMsisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v8    # "serviceMsisdnsInDb":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v11    # "incomingMsisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v17    # "serviceMsisdnsInDb":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-interface/range {v17 .. v17}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Ljava/lang/String;

    .line 1692
    .local v7, "msisdnInDb":Ljava/lang/String;
    invoke-interface {v15, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;

    .line 1693
    .local v8, "serviceInstanceInDb":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;
    iget-object v0, v8, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;->serviceMsisdn:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 1694
    invoke-interface {v11, v7}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 1696
    iget-wide v3, v8, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;->lineId:J

    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move v5, v14

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->deleteServices(JJZ)V

    .line 1698
    .end local v7    # "msisdnInDb":Ljava/lang/String;
    .end local v8    # "serviceInstanceInDb":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;
    :cond_8
    goto :goto_3

    .line 1699
    :cond_9
    return-void
.end method

.method private updateGcmPushToken(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7
    .param p1, "token"    # Ljava/lang/String;
    .param p2, "senderId"    # Ljava/lang/String;
    .param p3, "deviceUid"    # Ljava/lang/String;

    .line 103
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "updateGcmPushToken()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 106
    .local v0, "values":Landroid/content/ContentValues;
    const-string v1, "gcm_token"

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 108
    const-string/jumbo v1, "sender_id = ? AND device_uid = ?"

    .line 110
    .local v1, "updateSelection":Ljava/lang/String;
    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object p2, v2, v3

    const/4 v3, 0x1

    aput-object p3, v2, v3

    .line 111
    .local v2, "updateSelectionArgs":[Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$GcmTokens;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v3, v4, v0, v1, v2}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v3

    .line 113
    .local v3, "noUpdates":I
    if-lez v3, :cond_0

    .line 114
    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "update GCM token for sender ID: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " for deviceId:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 117
    :cond_0
    return-void
.end method

.method private updateLineAccountIdForDummyAccount(JLjava/lang/String;)V
    .locals 7
    .param p1, "accountId"    # J
    .param p3, "deviceUid"    # Ljava/lang/String;

    .line 247
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 248
    .local v0, "values":Landroid/content/ContentValues;
    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "account_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 249
    const-string v1, "account_id = ? AND device_uid = ?"

    .line 250
    .local v1, "updateSelection":Ljava/lang/String;
    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/String;

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const/4 v3, 0x1

    aput-object p3, v2, v3

    .line 251
    .local v2, "updateSelectionArgs":[Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Lines;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v3, v4, v0, v1, v2}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v3

    .line 253
    .local v3, "noUpdates":I
    if-lez v3, :cond_0

    .line 254
    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "update line account id for dummy account :"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 257
    :cond_0
    return-void
.end method

.method private updateLineNameAndType(JLjava/lang/String;Ljava/lang/String;)V
    .locals 7
    .param p1, "lineRowId"    # J
    .param p3, "friendlyLineName"    # Ljava/lang/String;
    .param p4, "lineType"    # Ljava/lang/String;

    .line 1947
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 1948
    .local v0, "values":Landroid/content/ContentValues;
    const-string v1, "friendly_name"

    invoke-virtual {v0, v1, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1949
    const-string/jumbo v1, "type"

    invoke-virtual {v0, v1, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1950
    const-string v1, "_id = ?"

    .line 1951
    .local v1, "updateSelection":Ljava/lang/String;
    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 1952
    .local v2, "updateSelectionArgs":[Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Lines;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v3, v4, v0, v1, v2}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v3

    .line 1954
    .local v3, "noUpdates":I
    if-lez v3, :cond_0

    .line 1955
    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Update Successful. Line name: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ", Line type: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1957
    :cond_0
    return-void
.end method

.method private updateServiceInstanceForLine(JJLcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;)V
    .locals 6
    .param p1, "deviceId"    # J
    .param p3, "lineId"    # J
    .param p5, "serviceInstance"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;

    .line 803
    if-eqz p5, :cond_2

    .line 804
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 805
    .local v0, "values":Landroid/content/ContentValues;
    const/4 v1, 0x0

    .line 806
    .local v1, "isOwner":I
    iget-object v2, p5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->isOwner:Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 807
    const/4 v1, 0x1

    .line 809
    :cond_0
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "is_owner"

    invoke-virtual {v0, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 810
    iget-object v2, p5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->expirationTime:Ljava/lang/Integer;

    const-string v3, "expiration_time"

    invoke-virtual {v0, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 811
    iget-object v2, p5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->serviceName:Ljava/lang/String;

    const-string/jumbo v3, "service_name"

    invoke-virtual {v0, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 812
    iget-object v2, p5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->msisdn:Ljava/lang/String;

    const-string/jumbo v3, "service_msisdn"

    invoke-virtual {v0, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 813
    iget-object v2, p5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->serviceInstanceId:Ljava/lang/String;

    const-string/jumbo v3, "service_instance_id"

    invoke-virtual {v0, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 815
    iget-object v2, p5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->friendlyName:Ljava/lang/String;

    const-string v3, "msisdn_friendly_name"

    invoke-virtual {v0, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 817
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    invoke-static {p1, p2, p3, p4}, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Lines;->buildServicesUri(JJ)Landroid/net/Uri;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v0, v4, v4}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v2

    .line 823
    .local v2, "noUpdates":I
    if-lez v2, :cond_1

    .line 824
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Updated LineServices with service-instance-id:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 826
    .end local v0    # "values":Landroid/content/ContentValues;
    .end local v1    # "isOwner":I
    .end local v2    # "noUpdates":I
    :cond_1
    goto :goto_0

    .line 827
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "service instance is NULL!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 829
    :goto_0
    return-void
.end method


# virtual methods
.method public copyConfigEntriesForSimSwap(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 11
    .param p1, "deviceId"    # Ljava/lang/String;
    .param p2, "prevImsi"    # Ljava/lang/String;
    .param p3, "slotId"    # I

    .line 433
    const-string v0, "oauth_session_cookie"

    const-string v1, "oauth_mode_activation"

    const-string v2, "device_state"

    const-string v3, "device_id"

    const-string v4, "imsi_eap"

    const-string v5, "access_token"

    const-string/jumbo v6, "push_token"

    const-string v7, "imsi"

    :try_start_0
    sget-object v8, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    const-string v9, "Copying config entries for sim swap"

    invoke-static {v8, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 434
    new-instance v8, Ljava/util/HashMap;

    invoke-direct {v8}, Ljava/util/HashMap;-><init>()V

    .line 435
    .local v8, "data":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v9, "NATIVE_MSISDN"

    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getNativeMsisdn(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v8, v9, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 436
    const-string v9, "aka_token"

    iget-object v10, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mContext:Landroid/content/Context;

    invoke-static {v10, p2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->getAkaToken(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v8, v9, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 437
    iget-object v9, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mContext:Landroid/content/Context;

    invoke-static {v9, p1, v6}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->get(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v8, v6, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 438
    iget-object v6, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mContext:Landroid/content/Context;

    invoke-static {v6, p1, v5}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->get(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v8, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 440
    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mContext:Landroid/content/Context;

    const-string/jumbo v6, "prev_imsi"

    invoke-static {v5, p3, v6}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->getPrefForSlot(Landroid/content/Context;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v8, v7, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 441
    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mContext:Landroid/content/Context;

    invoke-static {v5, p3, v4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->getPrefForSlot(Landroid/content/Context;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v8, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 442
    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mContext:Landroid/content/Context;

    invoke-static {v4, p3, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->getPrefForSlot(Landroid/content/Context;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v8, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 444
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mContext:Landroid/content/Context;

    invoke-static {v3, p1, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->get(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v8, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 445
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mContext:Landroid/content/Context;

    invoke-static {v2, p1, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->get(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v8, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 448
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mContext:Landroid/content/Context;

    .line 449
    invoke-static {v1, p1, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->get(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 448
    invoke-interface {v8, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 451
    invoke-interface {v8}, Ljava/util/Map;->size()I

    move-result v0

    new-array v0, v0, [Landroid/content/ContentValues;

    .line 452
    .local v0, "contentValuesArr":[Landroid/content/ContentValues;
    const/4 v1, 0x0

    .line 453
    .local v1, "ind":I
    invoke-interface {v8}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 454
    .local v3, "key":Ljava/lang/String;
    new-instance v4, Landroid/content/ContentValues;

    invoke-direct {v4}, Landroid/content/ContentValues;-><init>()V

    aput-object v4, v0, v1

    .line 455
    aget-object v4, v0, v1

    const-string/jumbo v5, "pname"

    invoke-virtual {v4, v5, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 456
    aget-object v4, v0, v1

    const-string/jumbo v5, "pvalue"

    invoke-interface {v8, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 457
    aget-object v4, v0, v1

    invoke-virtual {v4, v7, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 458
    nop

    .end local v3    # "key":Ljava/lang/String;
    add-int/lit8 v1, v1, 0x1

    .line 459
    goto :goto_0

    .line 461
    :cond_0
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$SimSwapNsdsConfigs;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v2}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v2

    .line 462
    .local v2, "builder":Landroid/net/Uri$Builder;
    invoke-virtual {v2, v7, p2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 463
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    invoke-virtual {v2}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v4

    invoke-virtual {v3, v4, v0}, Landroid/content/ContentResolver;->bulkInsert(Landroid/net/Uri;[Landroid/content/ContentValues;)I

    move-result v3

    .line 464
    .local v3, "noRows":I
    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "copied shared pref and nsds config entries for sim swap:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 466
    nop

    .end local v0    # "contentValuesArr":[Landroid/content/ContentValues;
    .end local v1    # "ind":I
    .end local v2    # "builder":Landroid/net/Uri$Builder;
    .end local v3    # "noRows":I
    .end local v8    # "data":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-virtual {p0, p1, p2, p3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->deleteConfigAndResetDeviceAndAccountStatus(Ljava/lang/String;Ljava/lang/String;I)V

    .line 467
    nop

    .line 468
    return-void

    .line 466
    :catchall_0
    move-exception v0

    invoke-virtual {p0, p1, p2, p3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->deleteConfigAndResetDeviceAndAccountStatus(Ljava/lang/String;Ljava/lang/String;I)V

    throw v0
.end method

.method public deactivateLine(Ljava/lang/String;J)V
    .locals 2
    .param p1, "deviceUid"    # Ljava/lang/String;
    .param p2, "lineId"    # J

    .line 738
    const/4 v0, 0x0

    invoke-virtual {p0, p2, p3, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->updateLineStatus(JI)V

    .line 739
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getDeviceId(Ljava/lang/String;)I

    move-result v0

    int-to-long v0, v0

    invoke-direct {p0, v0, v1, p2, p3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->resetServiceInstanceDetail(JJ)V

    .line 740
    return-void
.end method

.method public deleteConfigAndResetDeviceAndAccountStatus(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 3
    .param p1, "deviceId"    # Ljava/lang/String;
    .param p2, "imsi"    # Ljava/lang/String;
    .param p3, "slotId"    # I

    .line 471
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "deleteConfigAndResetDeviceAndAccountStatus: imsi "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 473
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->resetAccountStatus(Ljava/lang/String;)V

    .line 474
    invoke-virtual {p0, p1, p2, p3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->resetDeviceStatus(Ljava/lang/String;Ljava/lang/String;I)V

    .line 476
    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->deleteNsdsConfigs(Ljava/lang/String;)V

    .line 477
    invoke-static {}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->clear()V

    .line 478
    return-void
.end method

.method public deleteLineAndServices(Ljava/lang/String;J)V
    .locals 11
    .param p1, "deviceUid"    # Ljava/lang/String;
    .param p2, "lineId"    # J

    .line 1981
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getActiveAccountId(Ljava/lang/String;)J

    move-result-wide v7

    .line 1982
    .local v7, "accountId":J
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getDeviceId(Ljava/lang/String;)I

    move-result v0

    int-to-long v9, v0

    .line 1983
    .local v9, "deviceId":J
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Deleting line and services for lineId:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1984
    move-object v0, p0

    move-wide v1, v7

    move-wide v3, v9

    move-wide v5, p2

    invoke-direct/range {v0 .. v6}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->deleteLineAndServices(JJJ)V

    .line 1985
    return-void
.end method

.method public deleteNsdsConfigs(Ljava/lang/String;)V
    .locals 5
    .param p1, "imsi"    # Ljava/lang/String;

    .line 422
    const-string v0, "imsi = ?"

    .line 423
    .local v0, "selection":Ljava/lang/String;
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    .line 424
    .local v1, "selectionArgs":[Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$NsdsConfigs;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v2, v3, v0, v1}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v2

    .line 426
    .local v2, "noDeletes":I
    if-lez v2, :cond_0

    .line 427
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    const-string v4, "Deleted NSDS configs: successfully"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 429
    :cond_0
    return-void
.end method

.method public deletePendingLine(Ljava/lang/String;Ljava/lang/String;)V
    .locals 6
    .param p1, "msisdn"    # Ljava/lang/String;
    .param p2, "tid"    # Ljava/lang/String;

    .line 1966
    const-string/jumbo v0, "tid = ? AND msisdn = ?"

    .line 1967
    .local v0, "selection":Ljava/lang/String;
    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p2, v1, v2

    const/4 v2, 0x1

    aput-object p1, v1, v2

    .line 1968
    .local v1, "selectionArgs":[Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$PendingLines;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v2, v3, v0, v1}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v2

    .line 1969
    .local v2, "noDeletes":I
    if-lez v2, :cond_0

    .line 1970
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Deleted pending MSISDN :"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " with TID:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " successfully"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1973
    :cond_0
    return-void
.end method

.method public disableActiveAccount(JLjava/lang/String;)V
    .locals 4
    .param p1, "accountId"    # J
    .param p3, "deviceUid"    # Ljava/lang/String;

    .line 216
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 217
    .local v0, "values":Landroid/content/ContentValues;
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "is_active"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 218
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    invoke-static {p1, p2}, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Accounts;->buildDisableActiveAccountUri(J)Landroid/net/Uri;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v0, v3, v3}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v1

    .line 220
    .local v1, "noDeletes":I
    if-lez v1, :cond_0

    .line 221
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    const-string v3, "deleted active account successfully"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 223
    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->isDummyAccount(JLjava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 225
    invoke-direct {p0, p1, p2, p3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->cleanUpDummyAccount(JLjava/lang/String;)V

    .line 227
    :cond_1
    return-void
.end method

.method public enableAccount(JLjava/lang/String;)V
    .locals 7
    .param p1, "accountId"    # J
    .param p3, "deviceUid"    # Ljava/lang/String;

    .line 265
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 266
    .local v0, "values":Landroid/content/ContentValues;
    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "is_active"

    invoke-virtual {v0, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 267
    const-string v2, "device_uid = ?"

    .line 268
    .local v2, "selection":Ljava/lang/String;
    new-array v1, v1, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object p3, v1, v3

    .line 269
    .local v1, "selectionArgs":[Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    invoke-static {p1, p2}, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Accounts;->buildAccountUri(J)Landroid/net/Uri;

    move-result-object v4

    invoke-virtual {v3, v4, v0, v2, v1}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v3

    .line 271
    .local v3, "noUpdates":I
    if-lez v3, :cond_0

    .line 272
    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "enabled account :"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, " successfully"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 274
    :cond_0
    return-void
.end method

.method public getActiveAccountId(Ljava/lang/String;)J
    .locals 9
    .param p1, "deviceUId"    # Ljava/lang/String;

    .line 176
    const-wide/16 v0, -0x1

    .line 177
    .local v0, "accountRowId":J
    const-string v8, "is_active = ? AND device_uid = ?"

    .line 178
    .local v8, "selection":Ljava/lang/String;
    const/4 v2, 0x2

    new-array v6, v2, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "1"

    aput-object v3, v6, v2

    const/4 v2, 0x1

    aput-object p1, v6, v2

    .line 179
    .local v6, "selectionArgs":[Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Accounts;->CONTENT_URI:Landroid/net/Uri;

    const/4 v4, 0x0

    const/4 v7, 0x0

    move-object v5, v8

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 181
    .local v2, "cursor":Landroid/database/Cursor;
    if-eqz v2, :cond_0

    :try_start_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 182
    const-string v3, "_id"

    .line 183
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    .line 182
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-wide v0, v3

    goto :goto_0

    .line 179
    :catchall_0
    move-exception v3

    .end local v0    # "accountRowId":J
    .end local v2    # "cursor":Landroid/database/Cursor;
    .end local v6    # "selectionArgs":[Ljava/lang/String;
    .end local v8    # "selection":Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .end local p1    # "deviceUId":Ljava/lang/String;
    :try_start_1
    throw v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 185
    .restart local v0    # "accountRowId":J
    .restart local v2    # "cursor":Landroid/database/Cursor;
    .restart local v6    # "selectionArgs":[Ljava/lang/String;
    .restart local v8    # "selection":Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .restart local p1    # "deviceUId":Ljava/lang/String;
    :catchall_1
    move-exception v4

    invoke-static {v3, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v4

    :cond_0
    :goto_0
    if-eqz v2, :cond_1

    const/4 v3, 0x0

    invoke-static {v3, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 186
    .end local v2    # "cursor":Landroid/database/Cursor;
    :cond_1
    return-wide v0
.end method

.method public getActiveMsisdns(Ljava/lang/String;)Ljava/util/Map;
    .locals 9
    .param p1, "deviceUid"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 2108
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 2111
    .local v0, "msisdnsIdMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Long;>;"
    :try_start_0
    const-string v1, "msisdn"

    const-string v2, "_id"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v5

    .line 2112
    .local v5, "projection":[Ljava/lang/String;
    const-string/jumbo v6, "service_instance_id IS NOT NULL"

    .line 2113
    .local v6, "selection":Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    invoke-static {p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Lines;->buildActiveLinesWithServicveUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0

    .local v1, "cursor":Landroid/database/Cursor;
    const/4 v2, 0x0

    .line 2114
    if-eqz v1, :cond_0

    .line 2115
    :goto_0
    :try_start_1
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 2116
    const/4 v3, 0x0

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    .line 2117
    invoke-interface {v1, v4}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    .line 2116
    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 2113
    :catchall_0
    move-exception v2

    .end local v0    # "msisdnsIdMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Long;>;"
    .end local v1    # "cursor":Landroid/database/Cursor;
    .end local v5    # "projection":[Ljava/lang/String;
    .end local v6    # "selection":Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .end local p1    # "deviceUid":Ljava/lang/String;
    :try_start_2
    throw v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 2120
    .restart local v0    # "msisdnsIdMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Long;>;"
    .restart local v1    # "cursor":Landroid/database/Cursor;
    .restart local v5    # "projection":[Ljava/lang/String;
    .restart local v6    # "selection":Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .restart local p1    # "deviceUid":Ljava/lang/String;
    :catchall_1
    move-exception v3

    :try_start_3
    invoke-static {v2, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v0    # "msisdnsIdMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Long;>;"
    .end local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .end local p1    # "deviceUid":Ljava/lang/String;
    throw v3

    .restart local v0    # "msisdnsIdMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Long;>;"
    .restart local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .restart local p1    # "deviceUid":Ljava/lang/String;
    :cond_0
    if-eqz v1, :cond_1

    invoke-static {v2, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_3
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_3 .. :try_end_3} :catch_0

    .line 2123
    .end local v1    # "cursor":Landroid/database/Cursor;
    .end local v5    # "projection":[Ljava/lang/String;
    .end local v6    # "selection":Ljava/lang/String;
    :cond_1
    goto :goto_1

    .line 2121
    :catch_0
    move-exception v1

    .line 2122
    .local v1, "sqe":Landroid/database/sqlite/SQLiteException;
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getActiveLines failed with:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteException;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2124
    .end local v1    # "sqe":Landroid/database/sqlite/SQLiteException;
    :goto_1
    return-object v0
.end method

.method public getActiveVirtualLines(Ljava/lang/String;)Ljava/util/List;
    .locals 10
    .param p1, "deviceUid"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;",
            ">;"
        }
    .end annotation

    .line 2083
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2086
    .local v0, "lineDetails":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;>;"
    :try_start_0
    const-string v1, "_id"

    const-string v2, "msisdn"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v5

    .line 2087
    .local v5, "projection":[Ljava/lang/String;
    const-string v6, "is_native = ?"

    .line 2088
    .local v6, "selection":Ljava/lang/String;
    const-string v1, "0"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v7

    .line 2090
    .local v7, "selectionArgs":[Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    invoke-static {p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Lines;->buildActiveLinesWithServicveUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    const/4 v8, 0x0

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0

    .local v1, "cursor":Landroid/database/Cursor;
    const/4 v2, 0x0

    .line 2092
    if-eqz v1, :cond_0

    .line 2093
    :goto_0
    :try_start_1
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 2094
    new-instance v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;

    invoke-direct {v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;-><init>()V

    .line 2095
    .local v3, "lineDetail":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;
    const/4 v4, 0x0

    invoke-interface {v1, v4}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v8

    iput-wide v8, v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->lineId:J

    .line 2096
    const/4 v4, 0x1

    invoke-interface {v1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->msisdn:Ljava/lang/String;

    .line 2097
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2098
    nop

    .end local v3    # "lineDetail":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;
    goto :goto_0

    .line 2090
    :catchall_0
    move-exception v2

    .end local v0    # "lineDetails":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;>;"
    .end local v1    # "cursor":Landroid/database/Cursor;
    .end local v5    # "projection":[Ljava/lang/String;
    .end local v6    # "selection":Ljava/lang/String;
    .end local v7    # "selectionArgs":[Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .end local p1    # "deviceUid":Ljava/lang/String;
    :try_start_2
    throw v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 2100
    .restart local v0    # "lineDetails":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;>;"
    .restart local v1    # "cursor":Landroid/database/Cursor;
    .restart local v5    # "projection":[Ljava/lang/String;
    .restart local v6    # "selection":Ljava/lang/String;
    .restart local v7    # "selectionArgs":[Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .restart local p1    # "deviceUid":Ljava/lang/String;
    :catchall_1
    move-exception v3

    :try_start_3
    invoke-static {v2, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v0    # "lineDetails":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;>;"
    .end local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .end local p1    # "deviceUid":Ljava/lang/String;
    throw v3

    .restart local v0    # "lineDetails":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;>;"
    .restart local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .restart local p1    # "deviceUid":Ljava/lang/String;
    :cond_0
    if-eqz v1, :cond_1

    invoke-static {v2, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_3
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_3 .. :try_end_3} :catch_0

    .line 2103
    .end local v1    # "cursor":Landroid/database/Cursor;
    .end local v5    # "projection":[Ljava/lang/String;
    .end local v6    # "selection":Ljava/lang/String;
    .end local v7    # "selectionArgs":[Ljava/lang/String;
    :cond_1
    goto :goto_1

    .line 2101
    :catch_0
    move-exception v1

    .line 2102
    .local v1, "sqe":Landroid/database/sqlite/SQLiteException;
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getActiveLines failed with:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteException;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2104
    .end local v1    # "sqe":Landroid/database/sqlite/SQLiteException;
    :goto_1
    return-object v0
.end method

.method public getActiveVirtualLinesForSimSwap(Ljava/lang/String;)Ljava/util/List;
    .locals 12
    .param p1, "localDeviceUid"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;",
            ">;"
        }
    .end annotation

    .line 2128
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2131
    .local v0, "lineDetails":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;>;"
    :try_start_0
    const-string v1, "line_id"

    const-string/jumbo v2, "service_msisdn"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v5

    .line 2132
    .local v5, "projection":[Ljava/lang/String;
    const-string/jumbo v6, "service_instance_token IS NOT NULL AND service_msisdn != ? AND device_id = ?"

    .line 2135
    .local v6, "selection":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mContext:Landroid/content/Context;

    const-string v2, "NATIVE_MSISDN"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/entitlement/util/SimSwapNSDSConfigHelper;->getConfigValue(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2137
    .local v1, "nativeMsisdn":Ljava/lang/String;
    const/4 v2, 0x2

    new-array v7, v2, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v1, v7, v2

    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getDeviceId(Ljava/lang/String;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    const/4 v9, 0x1

    aput-object v3, v7, v9

    .line 2138
    .local v7, "selectionArgs":[Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$SimSwapServices;->CONTENT_URI:Landroid/net/Uri;

    const/4 v8, 0x0

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0

    .local v3, "cursor":Landroid/database/Cursor;
    const/4 v4, 0x0

    .line 2140
    if-eqz v3, :cond_0

    .line 2141
    :goto_0
    :try_start_1
    invoke-interface {v3}, Landroid/database/Cursor;->moveToNext()Z

    move-result v8

    if-eqz v8, :cond_0

    .line 2142
    new-instance v8, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;

    invoke-direct {v8}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;-><init>()V

    .line 2143
    .local v8, "lineDetail":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;
    invoke-interface {v3, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v10

    iput-wide v10, v8, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->lineId:J

    .line 2144
    invoke-interface {v3, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v8, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->msisdn:Ljava/lang/String;

    .line 2145
    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2146
    nop

    .end local v8    # "lineDetail":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;
    goto :goto_0

    .line 2138
    :catchall_0
    move-exception v2

    .end local v0    # "lineDetails":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;>;"
    .end local v1    # "nativeMsisdn":Ljava/lang/String;
    .end local v3    # "cursor":Landroid/database/Cursor;
    .end local v5    # "projection":[Ljava/lang/String;
    .end local v6    # "selection":Ljava/lang/String;
    .end local v7    # "selectionArgs":[Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .end local p1    # "localDeviceUid":Ljava/lang/String;
    :try_start_2
    throw v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 2148
    .restart local v0    # "lineDetails":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;>;"
    .restart local v1    # "nativeMsisdn":Ljava/lang/String;
    .restart local v3    # "cursor":Landroid/database/Cursor;
    .restart local v5    # "projection":[Ljava/lang/String;
    .restart local v6    # "selection":Ljava/lang/String;
    .restart local v7    # "selectionArgs":[Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .restart local p1    # "localDeviceUid":Ljava/lang/String;
    :catchall_1
    move-exception v4

    :try_start_3
    invoke-static {v2, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v0    # "lineDetails":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;>;"
    .end local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .end local p1    # "localDeviceUid":Ljava/lang/String;
    throw v4

    .restart local v0    # "lineDetails":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;>;"
    .restart local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .restart local p1    # "localDeviceUid":Ljava/lang/String;
    :cond_0
    if-eqz v3, :cond_1

    invoke-static {v4, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_3
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_3 .. :try_end_3} :catch_0

    .line 2151
    .end local v1    # "nativeMsisdn":Ljava/lang/String;
    .end local v3    # "cursor":Landroid/database/Cursor;
    .end local v5    # "projection":[Ljava/lang/String;
    .end local v6    # "selection":Ljava/lang/String;
    .end local v7    # "selectionArgs":[Ljava/lang/String;
    :cond_1
    goto :goto_1

    .line 2149
    :catch_0
    move-exception v1

    .line 2150
    .local v1, "sqe":Landroid/database/sqlite/SQLiteException;
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getActiveLineIdsForSimSwap failed with:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteException;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2152
    .end local v1    # "sqe":Landroid/database/sqlite/SQLiteException;
    :goto_1
    return-object v0
.end method

.method public getAllActiveLineDetails(Ljava/lang/String;)Ljava/util/Map;
    .locals 8
    .param p1, "deviceUid"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;",
            ">;"
        }
    .end annotation

    .line 2159
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getActiveLinesDetails:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2160
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 2161
    .local v0, "activeMsidnsLineDetailMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;>;"
    invoke-static {p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Lines;->buildActiveLinesWithServicveUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v7

    .line 2162
    .local v7, "uri":Landroid/net/Uri;
    const-string v1, "_id"

    const-string v2, "msisdn"

    const-string/jumbo v3, "service_instance_id"

    const-string/jumbo v4, "service_token_expire_time"

    filled-new-array {v1, v2, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    .line 2168
    .local v3, "projection":[Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, v7

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 2170
    .local v1, "cursor":Landroid/database/Cursor;
    if-eqz v1, :cond_0

    .line 2171
    :try_start_0
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getAllActiveLineDetails: found "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v1}, Landroid/database/Cursor;->getCount()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " counts."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2172
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    .line 2173
    :goto_0
    invoke-interface {v1}, Landroid/database/Cursor;->isAfterLast()Z

    move-result v2

    if-nez v2, :cond_0

    .line 2174
    new-instance v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;

    invoke-direct {v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;-><init>()V

    .line 2176
    .local v2, "line":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;
    const/4 v4, 0x0

    invoke-interface {v1, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    int-to-long v4, v4

    iput-wide v4, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->lineId:J

    .line 2177
    const/4 v4, 0x1

    invoke-interface {v1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->msisdn:Ljava/lang/String;

    .line 2178
    const/4 v4, 0x2

    invoke-interface {v1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->serviceInstanceId:Ljava/lang/String;

    .line 2179
    const/4 v4, 0x3

    invoke-interface {v1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->serviceTokenExpiryTime:Ljava/lang/String;

    .line 2180
    iget-object v4, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->msisdn:Ljava/lang/String;

    invoke-interface {v0, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2181
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2182
    nop

    .end local v2    # "line":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;
    goto :goto_0

    .line 2168
    :catchall_0
    move-exception v2

    .end local v0    # "activeMsidnsLineDetailMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;>;"
    .end local v1    # "cursor":Landroid/database/Cursor;
    .end local v3    # "projection":[Ljava/lang/String;
    .end local v7    # "uri":Landroid/net/Uri;
    .end local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .end local p1    # "deviceUid":Ljava/lang/String;
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 2184
    .restart local v0    # "activeMsidnsLineDetailMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;>;"
    .restart local v1    # "cursor":Landroid/database/Cursor;
    .restart local v3    # "projection":[Ljava/lang/String;
    .restart local v7    # "uri":Landroid/net/Uri;
    .restart local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .restart local p1    # "deviceUid":Ljava/lang/String;
    :catchall_1
    move-exception v4

    invoke-static {v2, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v4

    :cond_0
    if-eqz v1, :cond_1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 2185
    .end local v1    # "cursor":Landroid/database/Cursor;
    :cond_1
    return-object v0
.end method

.method public getAndsfSenderId(Ljava/lang/String;)Ljava/lang/String;
    .locals 10
    .param p1, "imsi"    # Ljava/lang/String;

    .line 1304
    const-string v0, "getAndsfSenderId: "

    const-string v1, "//ANDSF/service-control/GCM_Sender_ID"

    .line 1305
    .local v1, "xpathExpr":Ljava/lang/String;
    const/4 v2, 0x0

    .line 1308
    .local v2, "senderId":Ljava/lang/String;
    :try_start_0
    invoke-static {v1}, Lcom/sec/internal/ims/entitlement/config/contracts/EntitlementConfigContract$DeviceConfig;->buildXPathExprUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    .line 1309
    .local v4, "uriDeviceConfig":Landroid/net/Uri;
    const-string v6, "imsi = ?"

    .line 1310
    .local v6, "selection":Ljava/lang/String;
    const/4 v9, 0x1

    new-array v7, v9, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object p1, v7, v3

    .line 1311
    .local v7, "selectionArgs":[Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const/4 v5, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .local v3, "cursor":Landroid/database/Cursor;
    const/4 v5, 0x0

    .line 1313
    if-eqz v3, :cond_1

    :try_start_1
    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v8

    if-eqz v8, :cond_1

    .line 1315
    :cond_0
    invoke-interface {v3, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    move-object v2, v8

    .line 1316
    invoke-interface {v3}, Landroid/database/Cursor;->moveToNext()Z

    move-result v8

    if-nez v8, :cond_0

    goto :goto_0

    .line 1318
    :cond_1
    sget-object v8, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    const-string v9, "getAndsfSenderId: cursor null or empty"

    invoke-static {v8, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1320
    :goto_0
    sget-object v8, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1321
    if-eqz v3, :cond_2

    :try_start_2
    invoke-static {v5, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 1324
    .end local v3    # "cursor":Landroid/database/Cursor;
    .end local v4    # "uriDeviceConfig":Landroid/net/Uri;
    .end local v6    # "selection":Ljava/lang/String;
    .end local v7    # "selectionArgs":[Ljava/lang/String;
    :cond_2
    goto :goto_1

    .line 1311
    .restart local v3    # "cursor":Landroid/database/Cursor;
    .restart local v4    # "uriDeviceConfig":Landroid/net/Uri;
    .restart local v6    # "selection":Ljava/lang/String;
    .restart local v7    # "selectionArgs":[Ljava/lang/String;
    :catchall_0
    move-exception v5

    .end local v1    # "xpathExpr":Ljava/lang/String;
    .end local v2    # "senderId":Ljava/lang/String;
    .end local v3    # "cursor":Landroid/database/Cursor;
    .end local v4    # "uriDeviceConfig":Landroid/net/Uri;
    .end local v6    # "selection":Ljava/lang/String;
    .end local v7    # "selectionArgs":[Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .end local p1    # "imsi":Ljava/lang/String;
    :try_start_3
    throw v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 1321
    .restart local v1    # "xpathExpr":Ljava/lang/String;
    .restart local v2    # "senderId":Ljava/lang/String;
    .restart local v3    # "cursor":Landroid/database/Cursor;
    .restart local v4    # "uriDeviceConfig":Landroid/net/Uri;
    .restart local v6    # "selection":Ljava/lang/String;
    .restart local v7    # "selectionArgs":[Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .restart local p1    # "imsi":Ljava/lang/String;
    :catchall_1
    move-exception v8

    if-eqz v3, :cond_3

    :try_start_4
    invoke-static {v5, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v1    # "xpathExpr":Ljava/lang/String;
    .end local v2    # "senderId":Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .end local p1    # "imsi":Ljava/lang/String;
    :cond_3
    throw v8
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 1322
    .end local v3    # "cursor":Landroid/database/Cursor;
    .end local v4    # "uriDeviceConfig":Landroid/net/Uri;
    .end local v6    # "selection":Ljava/lang/String;
    .end local v7    # "selectionArgs":[Ljava/lang/String;
    .restart local v1    # "xpathExpr":Ljava/lang/String;
    .restart local v2    # "senderId":Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .restart local p1    # "imsi":Ljava/lang/String;
    :catch_0
    move-exception v3

    .line 1323
    .local v3, "e":Ljava/lang/Exception;
    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1325
    .end local v3    # "e":Ljava/lang/Exception;
    :goto_1
    return-object v2
.end method

.method public getDeviceConfig(Ljava/lang/String;)Ljava/lang/String;
    .locals 9
    .param p1, "imsi"    # Ljava/lang/String;

    .line 338
    const-string v0, "device_config"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v3

    .line 342
    .local v3, "projection":[Ljava/lang/String;
    sget-object v0, Lcom/sec/internal/ims/entitlement/config/contracts/EntitlementConfigContract$DeviceConfig;->CONTENT_URI:Landroid/net/Uri;

    .line 343
    .local v0, "uriDeviceConfig":Landroid/net/Uri;
    const-string v7, "imsi = ?"

    .line 344
    .local v7, "selection":Ljava/lang/String;
    const/4 v1, 0x1

    new-array v5, v1, [Ljava/lang/String;

    const/4 v8, 0x0

    aput-object p1, v5, v8

    .line 345
    .local v5, "selectionArgs":[Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    const/4 v6, 0x0

    move-object v2, v0

    move-object v4, v7

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 346
    .local v1, "cursor":Landroid/database/Cursor;
    const/4 v2, 0x0

    if-eqz v1, :cond_0

    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 347
    invoke-interface {v1, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 349
    invoke-static {v2, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 347
    return-object v4

    .line 345
    :catchall_0
    move-exception v2

    .end local v0    # "uriDeviceConfig":Landroid/net/Uri;
    .end local v1    # "cursor":Landroid/database/Cursor;
    .end local v3    # "projection":[Ljava/lang/String;
    .end local v5    # "selectionArgs":[Ljava/lang/String;
    .end local v7    # "selection":Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .end local p1    # "imsi":Ljava/lang/String;
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 349
    .restart local v0    # "uriDeviceConfig":Landroid/net/Uri;
    .restart local v1    # "cursor":Landroid/database/Cursor;
    .restart local v3    # "projection":[Ljava/lang/String;
    .restart local v5    # "selectionArgs":[Ljava/lang/String;
    .restart local v7    # "selection":Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .restart local p1    # "imsi":Ljava/lang/String;
    :catchall_1
    move-exception v4

    invoke-static {v2, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v4

    :cond_0
    if-eqz v1, :cond_1

    invoke-static {v2, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 350
    .end local v1    # "cursor":Landroid/database/Cursor;
    :cond_1
    return-object v2
.end method

.method public getDeviceId(Ljava/lang/String;)I
    .locals 9
    .param p1, "deviceUId"    # Ljava/lang/String;

    .line 2040
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getDeviceId: for deviceId :"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 2043
    :try_start_0
    const-string v5, "device_uid = ?"

    .line 2044
    .local v5, "selection":Ljava/lang/String;
    const/4 v0, 0x1

    new-array v6, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    aput-object p1, v6, v0

    .line 2046
    .local v6, "selectionArgs":[Ljava/lang/String;
    const-string v1, "_id"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v4

    .line 2047
    .local v4, "projection":[Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Devices;->CONTENT_URI:Landroid/net/Uri;

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0

    .local v1, "cursor":Landroid/database/Cursor;
    const/4 v2, 0x0

    .line 2048
    if-eqz v1, :cond_0

    :try_start_1
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 2049
    invoke-interface {v1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    .line 2050
    .local v0, "rowId":I
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "getDeviceId: returned :"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v3, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2051
    nop

    .line 2055
    :try_start_2
    invoke-static {v2, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_2
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_2 .. :try_end_2} :catch_0

    .line 2051
    return v0

    .line 2053
    .end local v0    # "rowId":I
    :cond_0
    :try_start_3
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "getDeviceId: Could not find deviceUID :"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 2055
    if-eqz v1, :cond_1

    :try_start_4
    invoke-static {v2, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_4
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_4 .. :try_end_4} :catch_0

    .line 2058
    .end local v1    # "cursor":Landroid/database/Cursor;
    .end local v4    # "projection":[Ljava/lang/String;
    .end local v5    # "selection":Ljava/lang/String;
    .end local v6    # "selectionArgs":[Ljava/lang/String;
    :cond_1
    goto :goto_0

    .line 2047
    .restart local v1    # "cursor":Landroid/database/Cursor;
    .restart local v4    # "projection":[Ljava/lang/String;
    .restart local v5    # "selection":Ljava/lang/String;
    .restart local v6    # "selectionArgs":[Ljava/lang/String;
    :catchall_0
    move-exception v0

    .end local v1    # "cursor":Landroid/database/Cursor;
    .end local v4    # "projection":[Ljava/lang/String;
    .end local v5    # "selection":Ljava/lang/String;
    .end local v6    # "selectionArgs":[Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .end local p1    # "deviceUId":Ljava/lang/String;
    :try_start_5
    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 2055
    .restart local v1    # "cursor":Landroid/database/Cursor;
    .restart local v4    # "projection":[Ljava/lang/String;
    .restart local v5    # "selection":Ljava/lang/String;
    .restart local v6    # "selectionArgs":[Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .restart local p1    # "deviceUId":Ljava/lang/String;
    :catchall_1
    move-exception v2

    if-eqz v1, :cond_2

    :try_start_6
    invoke-static {v0, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .end local p1    # "deviceUId":Ljava/lang/String;
    :cond_2
    throw v2
    :try_end_6
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_6 .. :try_end_6} :catch_0

    .line 2056
    .end local v1    # "cursor":Landroid/database/Cursor;
    .end local v4    # "projection":[Ljava/lang/String;
    .end local v5    # "selection":Ljava/lang/String;
    .end local v6    # "selectionArgs":[Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .restart local p1    # "deviceUId":Ljava/lang/String;
    :catch_0
    move-exception v0

    .line 2057
    .local v0, "sqe":Landroid/database/sqlite/SQLiteException;
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SQL exception while getDeviceId "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteException;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2059
    .end local v0    # "sqe":Landroid/database/sqlite/SQLiteException;
    :goto_0
    const/4 v0, -0x1

    return v0
.end method

.method public getDeviceInfo(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInfo;
    .locals 10
    .param p1, "policyFingerPrint"    # Ljava/lang/String;

    .line 1237
    const/4 v0, 0x0

    .line 1239
    .local v0, "deviceInfo":Ljava/lang/String;
    const/4 v1, 0x0

    .line 1240
    .local v1, "selection":Ljava/lang/String;
    const/4 v2, 0x0

    .line 1241
    .local v2, "selectionArgs":[Ljava/lang/String;
    const/4 v3, 0x0

    if-eqz p1, :cond_0

    .line 1242
    const-string/jumbo v1, "policies_fingerprint = ?"

    .line 1243
    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    aput-object p1, v4, v3

    move-object v2, v4

    .line 1245
    :cond_0
    const-string v4, "device_info"

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v6

    .line 1247
    .local v6, "projection":[Ljava/lang/String;
    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    sget-object v5, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$AccessSteering;->CONTENT_URI:Landroid/net/Uri;

    const/4 v9, 0x0

    move-object v7, v1

    move-object v8, v2

    invoke-virtual/range {v4 .. v9}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4

    .line 1249
    .local v4, "cursor":Landroid/database/Cursor;
    if-eqz v4, :cond_1

    :try_start_0
    invoke-interface {v4}, Landroid/database/Cursor;->moveToLast()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 1250
    invoke-interface {v4, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, v3

    goto :goto_0

    .line 1247
    :catchall_0
    move-exception v3

    .end local v0    # "deviceInfo":Ljava/lang/String;
    .end local v1    # "selection":Ljava/lang/String;
    .end local v2    # "selectionArgs":[Ljava/lang/String;
    .end local v4    # "cursor":Landroid/database/Cursor;
    .end local v6    # "projection":[Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .end local p1    # "policyFingerPrint":Ljava/lang/String;
    :try_start_1
    throw v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1252
    .restart local v0    # "deviceInfo":Ljava/lang/String;
    .restart local v1    # "selection":Ljava/lang/String;
    .restart local v2    # "selectionArgs":[Ljava/lang/String;
    .restart local v4    # "cursor":Landroid/database/Cursor;
    .restart local v6    # "projection":[Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .restart local p1    # "policyFingerPrint":Ljava/lang/String;
    :catchall_1
    move-exception v5

    invoke-static {v3, v4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v5

    :cond_1
    :goto_0
    const/4 v3, 0x0

    if-eqz v4, :cond_2

    invoke-static {v3, v4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1253
    .end local v4    # "cursor":Landroid/database/Cursor;
    :cond_2
    if-eqz v0, :cond_3

    .line 1254
    new-instance v3, Lcom/google/gson/Gson;

    invoke-direct {v3}, Lcom/google/gson/Gson;-><init>()V

    .line 1255
    .local v3, "gson":Lcom/google/gson/Gson;
    const-class v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInfo;

    invoke-virtual {v3, v0, v4}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInfo;

    return-object v4

    .line 1257
    .end local v3    # "gson":Lcom/google/gson/Gson;
    :cond_3
    return-object v3
.end method

.method public getGcmToken(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 8
    .param p1, "senderId"    # Ljava/lang/String;
    .param p2, "deviceUid"    # Ljava/lang/String;

    .line 285
    const-string v0, "gcm_token"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v3

    .line 288
    .local v3, "projection":[Ljava/lang/String;
    const-string/jumbo v0, "sender_id = ? AND device_uid = ?"

    .line 290
    .local v0, "selection":Ljava/lang/String;
    const/4 v1, 0x2

    new-array v5, v1, [Ljava/lang/String;

    const/4 v7, 0x0

    aput-object p1, v5, v7

    const/4 v1, 0x1

    aput-object p2, v5, v1

    .line 292
    .local v5, "selectionArgs":[Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$GcmTokens;->CONTENT_URI:Landroid/net/Uri;

    const/4 v6, 0x0

    move-object v4, v0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 294
    .local v1, "cursor":Landroid/database/Cursor;
    const/4 v2, 0x0

    if-eqz v1, :cond_0

    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 295
    invoke-interface {v1, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 296
    invoke-interface {v1, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 298
    invoke-static {v2, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 296
    return-object v4

    .line 292
    :catchall_0
    move-exception v2

    .end local v0    # "selection":Ljava/lang/String;
    .end local v1    # "cursor":Landroid/database/Cursor;
    .end local v3    # "projection":[Ljava/lang/String;
    .end local v5    # "selectionArgs":[Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .end local p1    # "senderId":Ljava/lang/String;
    .end local p2    # "deviceUid":Ljava/lang/String;
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 298
    .restart local v0    # "selection":Ljava/lang/String;
    .restart local v1    # "cursor":Landroid/database/Cursor;
    .restart local v3    # "projection":[Ljava/lang/String;
    .restart local v5    # "selectionArgs":[Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .restart local p1    # "senderId":Ljava/lang/String;
    .restart local p2    # "deviceUid":Ljava/lang/String;
    :catchall_1
    move-exception v4

    invoke-static {v2, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v4

    :cond_0
    if-eqz v1, :cond_1

    invoke-static {v2, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 299
    .end local v1    # "cursor":Landroid/database/Cursor;
    :cond_1
    return-object v2
.end method

.method public getInactiveLineIds(Ljava/lang/String;)Ljava/util/List;
    .locals 8
    .param p1, "deviceUid"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 2063
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2066
    .local v0, "lineIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    :try_start_0
    const-string v1, "_id"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v4

    .line 2067
    .local v4, "projection":[Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Lines;->buildInactiveLinesWithServicveUri()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v1

    .line 2068
    .local v1, "builder":Landroid/net/Uri$Builder;
    const-string v2, "device_uid"

    invoke-virtual {v1, v2, p1}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 2069
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    invoke-virtual {v1}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v3

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0

    .local v2, "cursor":Landroid/database/Cursor;
    const/4 v3, 0x0

    .line 2070
    if-eqz v2, :cond_0

    .line 2071
    :goto_0
    :try_start_1
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 2072
    const/4 v5, 0x0

    invoke-interface {v2, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 2069
    :catchall_0
    move-exception v3

    .end local v0    # "lineIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    .end local v1    # "builder":Landroid/net/Uri$Builder;
    .end local v2    # "cursor":Landroid/database/Cursor;
    .end local v4    # "projection":[Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .end local p1    # "deviceUid":Ljava/lang/String;
    :try_start_2
    throw v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 2075
    .restart local v0    # "lineIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    .restart local v1    # "builder":Landroid/net/Uri$Builder;
    .restart local v2    # "cursor":Landroid/database/Cursor;
    .restart local v4    # "projection":[Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .restart local p1    # "deviceUid":Ljava/lang/String;
    :catchall_1
    move-exception v5

    :try_start_3
    invoke-static {v3, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v0    # "lineIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    .end local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .end local p1    # "deviceUid":Ljava/lang/String;
    throw v5

    .restart local v0    # "lineIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    .restart local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .restart local p1    # "deviceUid":Ljava/lang/String;
    :cond_0
    if-eqz v2, :cond_1

    invoke-static {v3, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_3
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_3 .. :try_end_3} :catch_0

    .line 2078
    .end local v1    # "builder":Landroid/net/Uri$Builder;
    .end local v2    # "cursor":Landroid/database/Cursor;
    .end local v4    # "projection":[Ljava/lang/String;
    :cond_1
    goto :goto_1

    .line 2076
    :catch_0
    move-exception v1

    .line 2077
    .local v1, "sqe":Landroid/database/sqlite/SQLiteException;
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getActiveLines failed with:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteException;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2079
    .end local v1    # "sqe":Landroid/database/sqlite/SQLiteException;
    :goto_1
    return-object v0
.end method

.method public getLineDetail(JLjava/lang/String;Z)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;
    .locals 5
    .param p1, "lineId"    # J
    .param p3, "localDeviceUid"    # Ljava/lang/String;
    .param p4, "includeServiceDetails"    # Z

    .line 1196
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-gtz v0, :cond_0

    .line 1197
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getLineDetail: lineId is zero/negative"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1198
    const/4 v0, 0x0

    return-object v0

    .line 1200
    :cond_0
    const-string v0, "lines._id = ?"

    .line 1201
    .local v0, "selection":Ljava/lang/String;
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    .line 1202
    .local v1, "selectionArgs":[Ljava/lang/String;
    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getLineDetail(Ljava/lang/String;[Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;

    move-result-object v2

    .line 1203
    .local v2, "lineDetail":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;
    if-eqz p4, :cond_1

    .line 1204
    invoke-virtual {p0, p1, p2, p3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getServiceInstanceForLocalDevice(JLjava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;

    move-result-object v3

    .line 1205
    .local v3, "serviceInstanceDetail":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;
    if-eqz v3, :cond_1

    .line 1206
    iget-object v4, v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;->serviceFingerPrint:Ljava/lang/String;

    iput-object v4, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->serviceFingerPrint:Ljava/lang/String;

    .line 1207
    iget-object v4, v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;->serviceInstanceId:Ljava/lang/String;

    iput-object v4, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->serviceInstanceId:Ljava/lang/String;

    .line 1208
    iget-object v4, v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;->serviceTokenExpiryTime:Ljava/lang/String;

    iput-object v4, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->serviceTokenExpiryTime:Ljava/lang/String;

    .line 1211
    .end local v3    # "serviceInstanceDetail":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;
    :cond_1
    return-object v2
.end method

.method public getLineIdFromAllLines(Ljava/lang/String;Ljava/lang/String;I)J
    .locals 11
    .param p1, "msisdn"    # Ljava/lang/String;
    .param p2, "deviceUid"    # Ljava/lang/String;
    .param p3, "status"    # I

    .line 838
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getLineIdFromAllLines: msisdn: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " status "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 841
    invoke-virtual {p0, p1, p2, p3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getLineIdOnDevice(Ljava/lang/String;Ljava/lang/String;I)J

    move-result-wide v0

    .line 842
    .local v0, "lineId":J
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-gez v2, :cond_2

    .line 843
    const-string v2, "msisdn = ? AND status = ?"

    .line 844
    .local v2, "selection":Ljava/lang/String;
    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x1

    aput-object v5, v3, v6

    .line 845
    .local v3, "selectionArgs":[Ljava/lang/String;
    if-eq p3, v6, :cond_0

    .line 846
    const-string v2, "msisdn = ?"

    .line 847
    new-array v5, v6, [Ljava/lang/String;

    aput-object p1, v5, v4

    move-object v3, v5

    .line 850
    :cond_0
    const-string v5, "_id"

    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object v7

    .line 852
    .local v7, "projection":[Ljava/lang/String;
    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Lines;->buildAllLinesInternalUri()Landroid/net/Uri;

    move-result-object v6

    const/4 v10, 0x0

    move-object v8, v2

    move-object v9, v3

    invoke-virtual/range {v5 .. v10}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v5

    .local v5, "cursor":Landroid/database/Cursor;
    const/4 v6, 0x0

    .line 854
    if-eqz v5, :cond_1

    :try_start_0
    invoke-interface {v5}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v8

    if-eqz v8, :cond_1

    .line 855
    invoke-interface {v5, v4}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-wide v0, v8

    goto :goto_0

    .line 852
    :catchall_0
    move-exception v4

    .end local v0    # "lineId":J
    .end local v2    # "selection":Ljava/lang/String;
    .end local v3    # "selectionArgs":[Ljava/lang/String;
    .end local v5    # "cursor":Landroid/database/Cursor;
    .end local v7    # "projection":[Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .end local p1    # "msisdn":Ljava/lang/String;
    .end local p2    # "deviceUid":Ljava/lang/String;
    .end local p3    # "status":I
    :try_start_1
    throw v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 857
    .restart local v0    # "lineId":J
    .restart local v2    # "selection":Ljava/lang/String;
    .restart local v3    # "selectionArgs":[Ljava/lang/String;
    .restart local v5    # "cursor":Landroid/database/Cursor;
    .restart local v7    # "projection":[Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .restart local p1    # "msisdn":Ljava/lang/String;
    .restart local p2    # "deviceUid":Ljava/lang/String;
    .restart local p3    # "status":I
    :catchall_1
    move-exception v6

    invoke-static {v4, v5}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v6

    :cond_1
    :goto_0
    if-eqz v5, :cond_2

    invoke-static {v6, v5}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 860
    .end local v2    # "selection":Ljava/lang/String;
    .end local v3    # "selectionArgs":[Ljava/lang/String;
    .end local v5    # "cursor":Landroid/database/Cursor;
    .end local v7    # "projection":[Ljava/lang/String;
    :cond_2
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getLineIdFromAllLines: lineId: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 861
    return-wide v0
.end method

.method public getLineIdOnDevice(Ljava/lang/String;Ljava/lang/String;I)J
    .locals 12
    .param p1, "msisdn"    # Ljava/lang/String;
    .param p2, "deviceUid"    # Ljava/lang/String;
    .param p3, "status"    # I

    .line 865
    const-string v0, "msisdn = ? AND status = ?"

    .line 866
    .local v0, "selection":Ljava/lang/String;
    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    aput-object v3, v1, v4

    .line 867
    .local v1, "selectionArgs":[Ljava/lang/String;
    const/4 v3, -0x1

    if-ne p3, v3, :cond_0

    .line 868
    const-string v0, "msisdn = ?"

    .line 869
    new-array v3, v4, [Ljava/lang/String;

    aput-object p1, v3, v2

    move-object v1, v3

    .line 872
    :cond_0
    const-string v3, "_id"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v5

    .line 874
    .local v5, "projection":[Ljava/lang/String;
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Lines;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v3}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v9

    .line 875
    .local v9, "builder":Landroid/net/Uri$Builder;
    const-string v3, "device_uid"

    invoke-virtual {v9, v3, p2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 877
    const-wide/16 v10, -0x1

    .line 878
    .local v10, "lineId":J
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    invoke-virtual {v9}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v4

    const/4 v8, 0x0

    move-object v6, v0

    move-object v7, v1

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    .local v3, "cursor":Landroid/database/Cursor;
    const/4 v4, 0x0

    .line 880
    if-eqz v3, :cond_1

    :try_start_0
    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v6

    if-eqz v6, :cond_1

    .line 881
    invoke-interface {v3, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-wide v10, v6

    goto :goto_0

    .line 878
    :catchall_0
    move-exception v2

    .end local v0    # "selection":Ljava/lang/String;
    .end local v1    # "selectionArgs":[Ljava/lang/String;
    .end local v3    # "cursor":Landroid/database/Cursor;
    .end local v5    # "projection":[Ljava/lang/String;
    .end local v9    # "builder":Landroid/net/Uri$Builder;
    .end local v10    # "lineId":J
    .end local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .end local p1    # "msisdn":Ljava/lang/String;
    .end local p2    # "deviceUid":Ljava/lang/String;
    .end local p3    # "status":I
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 883
    .restart local v0    # "selection":Ljava/lang/String;
    .restart local v1    # "selectionArgs":[Ljava/lang/String;
    .restart local v3    # "cursor":Landroid/database/Cursor;
    .restart local v5    # "projection":[Ljava/lang/String;
    .restart local v9    # "builder":Landroid/net/Uri$Builder;
    .restart local v10    # "lineId":J
    .restart local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .restart local p1    # "msisdn":Ljava/lang/String;
    .restart local p2    # "deviceUid":Ljava/lang/String;
    .restart local p3    # "status":I
    :catchall_1
    move-exception v4

    invoke-static {v2, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v4

    :cond_1
    :goto_0
    if-eqz v3, :cond_2

    invoke-static {v4, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 884
    .end local v3    # "cursor":Landroid/database/Cursor;
    :cond_2
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getLineIdOnDevice(): lineId: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 885
    return-wide v10
.end method

.method public getNativeLineDetail(Ljava/lang/String;Z)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;
    .locals 4
    .param p1, "localDeviceUid"    # Ljava/lang/String;
    .param p2, "includeServiceDetails"    # Z

    .line 1148
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getNativeLineId(Ljava/lang/String;)I

    move-result v0

    int-to-long v0, v0

    .line 1149
    .local v0, "nativeLineId":J
    const-wide/16 v2, -0x1

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    .line 1150
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    const-string v3, "getNativeLineDetail: native line id not found"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1151
    const/4 v2, 0x0

    return-object v2

    .line 1154
    :cond_0
    invoke-virtual {p0, v0, v1, p1, p2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getLineDetail(JLjava/lang/String;Z)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;

    move-result-object v2

    return-object v2
.end method

.method public getNativeLineE911AidExp(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p1, "localDeviceUid"    # Ljava/lang/String;

    .line 1215
    const/4 v0, 0x0

    .line 1216
    .local v0, "e911AidExp":Ljava/lang/String;
    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getNativeLineDetail(Ljava/lang/String;Z)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;

    move-result-object v1

    .line 1217
    .local v1, "nativeLineDetail":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;
    if-eqz v1, :cond_0

    .line 1218
    iget-object v0, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->e911AidExpiration:Ljava/lang/String;

    .line 1220
    :cond_0
    return-object v0
.end method

.method public getNativeLineId(Ljava/lang/String;)I
    .locals 8
    .param p1, "deviceUid"    # Ljava/lang/String;

    .line 1120
    const/4 v0, -0x1

    .line 1122
    .local v0, "nativeLineId":I
    :try_start_0
    const-string v1, "_id"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v4

    .line 1123
    .local v4, "projection":[Ljava/lang/String;
    const-string v5, "is_native = ?"

    .line 1124
    .local v5, "selection":Ljava/lang/String;
    const-string v1, "1"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v6

    .line 1126
    .local v6, "selectionArgs":[Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    invoke-static {p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Lines;->buildLinesUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0

    .local v1, "cursor":Landroid/database/Cursor;
    const/4 v2, 0x0

    .line 1128
    if-eqz v1, :cond_0

    .line 1129
    :goto_0
    :try_start_1
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 1130
    const/4 v3, 0x0

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move v0, v3

    goto :goto_0

    .line 1126
    :catchall_0
    move-exception v2

    .end local v0    # "nativeLineId":I
    .end local v1    # "cursor":Landroid/database/Cursor;
    .end local v4    # "projection":[Ljava/lang/String;
    .end local v5    # "selection":Ljava/lang/String;
    .end local v6    # "selectionArgs":[Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .end local p1    # "deviceUid":Ljava/lang/String;
    :try_start_2
    throw v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1133
    .restart local v0    # "nativeLineId":I
    .restart local v1    # "cursor":Landroid/database/Cursor;
    .restart local v4    # "projection":[Ljava/lang/String;
    .restart local v5    # "selection":Ljava/lang/String;
    .restart local v6    # "selectionArgs":[Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .restart local p1    # "deviceUid":Ljava/lang/String;
    :catchall_1
    move-exception v3

    :try_start_3
    invoke-static {v2, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v0    # "nativeLineId":I
    .end local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .end local p1    # "deviceUid":Ljava/lang/String;
    throw v3

    .restart local v0    # "nativeLineId":I
    .restart local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .restart local p1    # "deviceUid":Ljava/lang/String;
    :cond_0
    if-eqz v1, :cond_1

    invoke-static {v2, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_3
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_3 .. :try_end_3} :catch_0

    .line 1136
    .end local v1    # "cursor":Landroid/database/Cursor;
    .end local v4    # "projection":[Ljava/lang/String;
    .end local v5    # "selection":Ljava/lang/String;
    .end local v6    # "selectionArgs":[Ljava/lang/String;
    :cond_1
    goto :goto_1

    .line 1134
    :catch_0
    move-exception v1

    .line 1135
    .local v1, "sqe":Landroid/database/sqlite/SQLiteException;
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getNativeLineId failed with:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteException;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1137
    .end local v1    # "sqe":Landroid/database/sqlite/SQLiteException;
    :goto_1
    return v0
.end method

.method public getNativeMsisdn(Ljava/lang/String;)Ljava/lang/String;
    .locals 8
    .param p1, "deviceUid"    # Ljava/lang/String;

    .line 1092
    const/4 v0, 0x0

    .line 1095
    .local v0, "nativeMsisdn":Ljava/lang/String;
    :try_start_0
    const-string v1, "msisdn"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v4

    .line 1096
    .local v4, "projection":[Ljava/lang/String;
    const-string v5, "is_native = ?"

    .line 1097
    .local v5, "selection":Ljava/lang/String;
    const-string v1, "1"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v6

    .line 1099
    .local v6, "selectionArgs":[Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    invoke-static {p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Lines;->buildLinesUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0

    .local v1, "cursor":Landroid/database/Cursor;
    const/4 v2, 0x0

    .line 1101
    if-eqz v1, :cond_0

    .line 1102
    :goto_0
    :try_start_1
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 1103
    const/4 v3, 0x0

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v0, v3

    goto :goto_0

    .line 1099
    :catchall_0
    move-exception v2

    .end local v0    # "nativeMsisdn":Ljava/lang/String;
    .end local v1    # "cursor":Landroid/database/Cursor;
    .end local v4    # "projection":[Ljava/lang/String;
    .end local v5    # "selection":Ljava/lang/String;
    .end local v6    # "selectionArgs":[Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .end local p1    # "deviceUid":Ljava/lang/String;
    :try_start_2
    throw v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1106
    .restart local v0    # "nativeMsisdn":Ljava/lang/String;
    .restart local v1    # "cursor":Landroid/database/Cursor;
    .restart local v4    # "projection":[Ljava/lang/String;
    .restart local v5    # "selection":Ljava/lang/String;
    .restart local v6    # "selectionArgs":[Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .restart local p1    # "deviceUid":Ljava/lang/String;
    :catchall_1
    move-exception v3

    :try_start_3
    invoke-static {v2, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v0    # "nativeMsisdn":Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .end local p1    # "deviceUid":Ljava/lang/String;
    throw v3

    .restart local v0    # "nativeMsisdn":Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .restart local p1    # "deviceUid":Ljava/lang/String;
    :cond_0
    if-eqz v1, :cond_1

    invoke-static {v2, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_3
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_3 .. :try_end_3} :catch_0

    .line 1109
    .end local v1    # "cursor":Landroid/database/Cursor;
    .end local v4    # "projection":[Ljava/lang/String;
    .end local v5    # "selection":Ljava/lang/String;
    .end local v6    # "selectionArgs":[Ljava/lang/String;
    :cond_1
    goto :goto_1

    .line 1107
    :catch_0
    move-exception v1

    .line 1108
    .local v1, "sqe":Landroid/database/sqlite/SQLiteException;
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getNativeMsisdn failed with:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteException;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1110
    .end local v1    # "sqe":Landroid/database/sqlite/SQLiteException;
    :goto_1
    return-object v0
.end method

.method public getPendingLineDetail(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineDetail;
    .locals 11
    .param p1, "msisdn"    # Ljava/lang/String;

    .line 1164
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 1165
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    const-string v2, "getPendingLineDetailByTid: tid is null"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1166
    return-object v0

    .line 1169
    :cond_0
    const/4 v1, 0x0

    .line 1171
    .local v1, "detail":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineDetail;
    const-string v8, "msisdn = ?"

    .line 1172
    .local v8, "selection":Ljava/lang/String;
    const/4 v9, 0x1

    new-array v6, v9, [Ljava/lang/String;

    const/4 v10, 0x0

    aput-object p1, v6, v10

    .line 1173
    .local v6, "selectionArgs":[Ljava/lang/String;
    const-string v2, "msisdn"

    const-string/jumbo v3, "tid"

    const-string/jumbo v4, "status"

    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v4

    .line 1175
    .local v4, "projection":[Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$PendingLines;->CONTENT_URI:Landroid/net/Uri;

    const/4 v7, 0x0

    move-object v5, v8

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 1177
    .local v2, "cursor":Landroid/database/Cursor;
    if-eqz v2, :cond_1

    :try_start_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 1178
    new-instance v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineDetail;

    invoke-direct {v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineDetail;-><init>()V

    move-object v1, v3

    .line 1179
    invoke-interface {v2, v10}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineDetail;->msisdn:Ljava/lang/String;

    .line 1180
    invoke-interface {v2, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineDetail;->tid:Ljava/lang/String;

    .line 1181
    const/4 v3, 0x2

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineDetail;->status:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 1175
    :catchall_0
    move-exception v0

    .end local v1    # "detail":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineDetail;
    .end local v2    # "cursor":Landroid/database/Cursor;
    .end local v4    # "projection":[Ljava/lang/String;
    .end local v6    # "selectionArgs":[Ljava/lang/String;
    .end local v8    # "selection":Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .end local p1    # "msisdn":Ljava/lang/String;
    :try_start_1
    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1183
    .restart local v1    # "detail":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineDetail;
    .restart local v2    # "cursor":Landroid/database/Cursor;
    .restart local v4    # "projection":[Ljava/lang/String;
    .restart local v6    # "selectionArgs":[Ljava/lang/String;
    .restart local v8    # "selection":Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .restart local p1    # "msisdn":Ljava/lang/String;
    :catchall_1
    move-exception v3

    invoke-static {v0, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_1
    :goto_0
    if-eqz v2, :cond_2

    invoke-static {v0, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1184
    .end local v2    # "cursor":Landroid/database/Cursor;
    :cond_2
    return-object v1
.end method

.method public getPendingLineMsisdn(Ljava/lang/String;)Ljava/lang/String;
    .locals 10
    .param p1, "tid"    # Ljava/lang/String;

    .line 1335
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 1336
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    const-string v2, "getPendingLineMsisdn: tid is null"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1337
    return-object v0

    .line 1340
    :cond_0
    const/4 v1, 0x0

    .line 1342
    .local v1, "msisdn":Ljava/lang/String;
    const-string/jumbo v8, "tid = ?"

    .line 1343
    .local v8, "selection":Ljava/lang/String;
    const/4 v2, 0x1

    new-array v6, v2, [Ljava/lang/String;

    const/4 v9, 0x0

    aput-object p1, v6, v9

    .line 1344
    .local v6, "selectionArgs":[Ljava/lang/String;
    const-string v2, "msisdn"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v4

    .line 1346
    .local v4, "projection":[Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$PendingLines;->CONTENT_URI:Landroid/net/Uri;

    const/4 v7, 0x0

    move-object v5, v8

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 1348
    .local v2, "cursor":Landroid/database/Cursor;
    if-eqz v2, :cond_1

    :try_start_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 1349
    invoke-interface {v2, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v1, v3

    goto :goto_0

    .line 1346
    :catchall_0
    move-exception v0

    .end local v1    # "msisdn":Ljava/lang/String;
    .end local v2    # "cursor":Landroid/database/Cursor;
    .end local v4    # "projection":[Ljava/lang/String;
    .end local v6    # "selectionArgs":[Ljava/lang/String;
    .end local v8    # "selection":Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .end local p1    # "tid":Ljava/lang/String;
    :try_start_1
    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1351
    .restart local v1    # "msisdn":Ljava/lang/String;
    .restart local v2    # "cursor":Landroid/database/Cursor;
    .restart local v4    # "projection":[Ljava/lang/String;
    .restart local v6    # "selectionArgs":[Ljava/lang/String;
    .restart local v8    # "selection":Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .restart local p1    # "tid":Ljava/lang/String;
    :catchall_1
    move-exception v3

    invoke-static {v0, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_1
    :goto_0
    if-eqz v2, :cond_2

    invoke-static {v0, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1352
    .end local v2    # "cursor":Landroid/database/Cursor;
    :cond_2
    return-object v1
.end method

.method public getPolicyFingerprint()Ljava/lang/String;
    .locals 8

    .line 1224
    const/4 v0, 0x0

    .line 1225
    .local v0, "fingerprint":Ljava/lang/String;
    const-string/jumbo v1, "policies_fingerprint"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v4

    .line 1227
    .local v4, "projection":[Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$AccessSteering;->CONTENT_URI:Landroid/net/Uri;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 1229
    .local v1, "cursor":Landroid/database/Cursor;
    if-eqz v1, :cond_0

    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1230
    const/4 v2, 0x0

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, v2

    goto :goto_0

    .line 1227
    :catchall_0
    move-exception v2

    .end local v0    # "fingerprint":Ljava/lang/String;
    .end local v1    # "cursor":Landroid/database/Cursor;
    .end local v4    # "projection":[Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1232
    .restart local v0    # "fingerprint":Ljava/lang/String;
    .restart local v1    # "cursor":Landroid/database/Cursor;
    .restart local v4    # "projection":[Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    :catchall_1
    move-exception v3

    invoke-static {v2, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_0
    :goto_0
    if-eqz v1, :cond_1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1233
    .end local v1    # "cursor":Landroid/database/Cursor;
    :cond_1
    return-object v0
.end method

.method public getReadyForUseMsisdns(Ljava/lang/String;)Ljava/util/List;
    .locals 8
    .param p1, "deviceUid"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 2189
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2192
    .local v0, "msisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :try_start_0
    const-string/jumbo v4, "reg_status = ?"

    .line 2193
    .local v4, "selection":Ljava/lang/String;
    const/4 v1, 0x1

    new-array v5, v1, [Ljava/lang/String;

    const/4 v1, 0x2

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const/4 v7, 0x0

    aput-object v1, v5, v7

    .line 2194
    .local v5, "selectionArgs":[Ljava/lang/String;
    const-string v1, "msisdn"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v3

    .line 2195
    .local v3, "projection":[Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    invoke-static {p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Lines;->buildLinesUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    const/4 v6, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0

    .local v1, "cursor":Landroid/database/Cursor;
    const/4 v2, 0x0

    .line 2196
    if-eqz v1, :cond_0

    .line 2197
    :goto_0
    :try_start_1
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 2198
    invoke-interface {v1, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 2195
    :catchall_0
    move-exception v2

    .end local v0    # "msisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v1    # "cursor":Landroid/database/Cursor;
    .end local v3    # "projection":[Ljava/lang/String;
    .end local v4    # "selection":Ljava/lang/String;
    .end local v5    # "selectionArgs":[Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .end local p1    # "deviceUid":Ljava/lang/String;
    :try_start_2
    throw v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 2201
    .restart local v0    # "msisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v1    # "cursor":Landroid/database/Cursor;
    .restart local v3    # "projection":[Ljava/lang/String;
    .restart local v4    # "selection":Ljava/lang/String;
    .restart local v5    # "selectionArgs":[Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .restart local p1    # "deviceUid":Ljava/lang/String;
    :catchall_1
    move-exception v6

    :try_start_3
    invoke-static {v2, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v0    # "msisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .end local p1    # "deviceUid":Ljava/lang/String;
    throw v6

    .restart local v0    # "msisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .restart local p1    # "deviceUid":Ljava/lang/String;
    :cond_0
    if-eqz v1, :cond_1

    invoke-static {v2, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_3
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_3 .. :try_end_3} :catch_0

    .line 2204
    .end local v1    # "cursor":Landroid/database/Cursor;
    .end local v3    # "projection":[Ljava/lang/String;
    .end local v4    # "selection":Ljava/lang/String;
    .end local v5    # "selectionArgs":[Ljava/lang/String;
    :cond_1
    goto :goto_1

    .line 2202
    :catch_0
    move-exception v1

    .line 2203
    .local v1, "sqe":Landroid/database/sqlite/SQLiteException;
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getActiveLines failed with:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteException;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2205
    .end local v1    # "sqe":Landroid/database/sqlite/SQLiteException;
    :goto_1
    return-object v0
.end method

.method public getServiceInstanceForLocalDevice(JLjava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;
    .locals 11
    .param p1, "lineId"    # J
    .param p3, "deviceUid"    # Ljava/lang/String;

    .line 1382
    const-string/jumbo v0, "service_name"

    const-string/jumbo v1, "service_fingerprint"

    const-string/jumbo v2, "service_instance_id"

    const-string/jumbo v3, "service_instance_token"

    const-string/jumbo v4, "service_token_expire_time"

    filled-new-array {v0, v1, v2, v3, v4}, [Ljava/lang/String;

    move-result-object v7

    .line 1384
    .local v7, "projection":[Ljava/lang/String;
    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    invoke-virtual {p0, p3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getDeviceId(Ljava/lang/String;)I

    move-result v0

    int-to-long v0, v0

    invoke-static {v0, v1, p1, p2}, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Lines;->buildServicesUri(JJ)Landroid/net/Uri;

    move-result-object v6

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-virtual/range {v5 .. v10}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 1386
    .local v0, "cursor":Landroid/database/Cursor;
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1387
    :try_start_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1388
    new-instance v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;

    invoke-direct {v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;-><init>()V

    .line 1389
    .local v2, "serviceInstanceDetail":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;
    const/4 v3, 0x0

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;->serviceName:Ljava/lang/String;

    .line 1390
    const/4 v3, 0x1

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;->serviceFingerPrint:Ljava/lang/String;

    .line 1391
    const/4 v3, 0x2

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;->serviceInstanceId:Ljava/lang/String;

    .line 1392
    const/4 v3, 0x3

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;->serviceInstanceToken:Ljava/lang/String;

    .line 1393
    const/4 v3, 0x4

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;->serviceTokenExpiryTime:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1394
    nop

    .line 1397
    invoke-static {v1, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1394
    return-object v2

    .line 1384
    .end local v2    # "serviceInstanceDetail":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;
    :catchall_0
    move-exception v1

    .end local v0    # "cursor":Landroid/database/Cursor;
    .end local v7    # "projection":[Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .end local p1    # "lineId":J
    .end local p3    # "deviceUid":Ljava/lang/String;
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1397
    .restart local v0    # "cursor":Landroid/database/Cursor;
    .restart local v7    # "projection":[Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .restart local p1    # "lineId":J
    .restart local p3    # "deviceUid":Ljava/lang/String;
    :catchall_1
    move-exception v2

    invoke-static {v1, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v2

    :cond_0
    if-eqz v0, :cond_1

    invoke-static {v1, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1398
    .end local v0    # "cursor":Landroid/database/Cursor;
    :cond_1
    return-object v1
.end method

.method public getServiceInstanceFromSimSwapServices(JJ)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;
    .locals 12
    .param p1, "lineId"    # J
    .param p3, "deviceId"    # J

    .line 1402
    const-string/jumbo v0, "service_name"

    const-string/jumbo v1, "service_fingerprint"

    const-string/jumbo v2, "service_instance_id"

    const-string/jumbo v3, "service_instance_token"

    const-string/jumbo v4, "service_token_expire_time"

    filled-new-array {v0, v1, v2, v3, v4}, [Ljava/lang/String;

    move-result-object v7

    .line 1404
    .local v7, "projection":[Ljava/lang/String;
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$SimSwapServices;->CONTENT_URI:Landroid/net/Uri;

    .line 1405
    .local v1, "uri":Landroid/net/Uri;
    const-string v2, "line_id = ? AND device_id = ?"

    .line 1406
    .local v2, "selection":Ljava/lang/String;
    const/4 v0, 0x2

    new-array v9, v0, [Ljava/lang/String;

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v9, v4

    invoke-static/range {p3 .. p4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    const/4 v11, 0x1

    aput-object v3, v9, v11

    .line 1407
    .local v9, "selectionArgs":[Ljava/lang/String;
    move-object v3, p0

    iget-object v5, v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    const/4 v10, 0x0

    move-object v6, v1

    move-object v8, v2

    invoke-virtual/range {v5 .. v10}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v5

    .line 1408
    .local v5, "cursor":Landroid/database/Cursor;
    const/4 v6, 0x0

    if-eqz v5, :cond_0

    .line 1409
    :try_start_0
    invoke-interface {v5}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v8

    if-eqz v8, :cond_0

    .line 1410
    new-instance v8, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;

    invoke-direct {v8}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;-><init>()V

    .line 1411
    .local v8, "serviceInstanceDetail":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;
    invoke-interface {v5, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v8, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;->serviceName:Ljava/lang/String;

    .line 1412
    invoke-interface {v5, v11}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v8, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;->serviceFingerPrint:Ljava/lang/String;

    .line 1413
    invoke-interface {v5, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v8, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;->serviceInstanceId:Ljava/lang/String;

    .line 1414
    const/4 v0, 0x3

    invoke-interface {v5, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v8, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;->serviceInstanceToken:Ljava/lang/String;

    .line 1415
    const/4 v0, 0x4

    invoke-interface {v5, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v8, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;->serviceTokenExpiryTime:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1416
    nop

    .line 1419
    invoke-static {v6, v5}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1416
    return-object v8

    .line 1407
    .end local v8    # "serviceInstanceDetail":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;
    :catchall_0
    move-exception v0

    move-object v4, v0

    .end local v1    # "uri":Landroid/net/Uri;
    .end local v2    # "selection":Ljava/lang/String;
    .end local v5    # "cursor":Landroid/database/Cursor;
    .end local v7    # "projection":[Ljava/lang/String;
    .end local v9    # "selectionArgs":[Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .end local p1    # "lineId":J
    .end local p3    # "deviceId":J
    :try_start_1
    throw v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1419
    .restart local v1    # "uri":Landroid/net/Uri;
    .restart local v2    # "selection":Ljava/lang/String;
    .restart local v5    # "cursor":Landroid/database/Cursor;
    .restart local v7    # "projection":[Ljava/lang/String;
    .restart local v9    # "selectionArgs":[Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .restart local p1    # "lineId":J
    .restart local p3    # "deviceId":J
    :catchall_1
    move-exception v0

    move-object v6, v0

    invoke-static {v4, v5}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v6

    :cond_0
    if-eqz v5, :cond_1

    invoke-static {v6, v5}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1420
    .end local v5    # "cursor":Landroid/database/Cursor;
    :cond_1
    return-object v6
.end method

.method public getTobeDeactivatedLines(Ljava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;)Ljava/util/ArrayList;
    .locals 9
    .param p1, "localDeviceUniqueId"    # Ljava/lang/String;
    .param p2, "responseRegisteredDevices"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1869
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1870
    .local v0, "linesTobeDeactitvated":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1871
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Local deviceUniqueid is null.!!!"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1873
    :cond_0
    const/4 v1, 0x0

    .line 1874
    .local v1, "localDeviceInstance":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInstance;
    iget-object v2, p2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;->deviceInstance:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInstance;

    .line 1875
    .local v3, "deviceInstance":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInstance;
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1

    iget-object v4, v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInstance;->deviceId:Ljava/lang/String;

    .line 1876
    invoke-static {v4}, Lcom/sec/internal/ims/entitlement/util/Base64Decoder;->decode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 1877
    move-object v1, v3

    .line 1878
    goto :goto_1

    .line 1880
    .end local v3    # "deviceInstance":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInstance;
    :cond_1
    goto :goto_0

    .line 1881
    :cond_2
    :goto_1
    if-eqz v1, :cond_5

    iget-object v2, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInstance;->serviceInstances:Ljava/util/ArrayList;

    if-eqz v2, :cond_5

    .line 1882
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getAllActiveLineDetails(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    .line 1883
    .local v2, "activeMsisdnsLineDetailsMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;>;"
    iget-object v3, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInstance;->serviceInstances:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;

    .line 1884
    .local v4, "serviceInstance":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;
    iget-object v5, v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->msisdn:Ljava/lang/String;

    invoke-interface {v2, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;

    .line 1885
    .local v5, "lineDetailInDb":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;
    if-eqz v5, :cond_3

    iget-object v6, v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->msisdn:Ljava/lang/String;

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_3

    iget-object v6, v5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->serviceInstanceId:Ljava/lang/String;

    if-eqz v6, :cond_3

    iget-object v6, v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->serviceInstanceId:Ljava/lang/String;

    iget-object v7, v5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->serviceInstanceId:Ljava/lang/String;

    .line 1887
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3

    .line 1888
    sget-object v6, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "!!!Line:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->msisdn:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "  is active in SES but not active locally.!!!"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1889
    iget-object v6, v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->msisdn:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1891
    .end local v4    # "serviceInstance":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;
    .end local v5    # "lineDetailInDb":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;
    :cond_3
    goto :goto_2

    .line 1892
    .end local v2    # "activeMsisdnsLineDetailsMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;>;"
    :cond_4
    goto :goto_3

    .line 1893
    :cond_5
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    const-string v3, "!!!serviceInstances is null for local device!!!"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1895
    :goto_3
    return-object v0
.end method

.method public insertDeviceConfig(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4
    .param p1, "resManageConn"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;
    .param p2, "version"    # Ljava/lang/String;
    .param p3, "deviceId"    # Ljava/lang/String;

    .line 361
    const/4 v0, 0x0

    .line 362
    .local v0, "values":Landroid/content/ContentValues;
    iget-object v1, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->deviceConfig:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 363
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    move-object v0, v1

    .line 364
    const-string v1, "device_id"

    invoke-virtual {v0, v1, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 365
    if-eqz p2, :cond_0

    .line 366
    const-string/jumbo v1, "version"

    invoke-virtual {v0, v1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 368
    :cond_0
    iget-object v1, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->deviceConfig:Ljava/lang/String;

    if-eqz v1, :cond_1

    .line 369
    iget-object v1, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->deviceConfig:Ljava/lang/String;

    const-string v2, "device_config"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 372
    :cond_1
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/content/ContentValues;->size()I

    move-result v1

    if-eqz v1, :cond_2

    .line 373
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$DeviceConfig;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v1, v2, v0}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v1

    .line 374
    .local v1, "configUri":Landroid/net/Uri;
    if-eqz v1, :cond_2

    .line 375
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    const-string v3, "inserted device config in device config successfully"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 378
    .end local v1    # "configUri":Landroid/net/Uri;
    :cond_2
    return-void
.end method

.method public insertJanskyConfig(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration;Ljava/lang/String;)V
    .locals 9
    .param p1, "deviceConfig"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration;
    .param p2, "imsi"    # Ljava/lang/String;

    .line 2210
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$NsdsConfigs;->CONTENT_URI:Landroid/net/Uri;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v2}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0

    .line 2211
    .local v0, "noDeletes":I
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "insertJanskyConfig: No of entries deleted from nsds_config :"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2213
    invoke-static {p1}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->getDataMap(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration;)Ljava/util/Map;

    move-result-object v1

    .line 2214
    .local v1, "data":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v2

    new-array v2, v2, [Landroid/content/ContentValues;

    .line 2215
    .local v2, "contentValuesArr":[Landroid/content/ContentValues;
    const/4 v3, 0x0

    .line 2216
    .local v3, "ind":I
    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 2217
    .local v5, "key":Ljava/lang/String;
    new-instance v6, Landroid/content/ContentValues;

    invoke-direct {v6}, Landroid/content/ContentValues;-><init>()V

    aput-object v6, v2, v3

    .line 2218
    aget-object v6, v2, v3

    const-string v7, "imsi"

    invoke-virtual {v6, v7, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 2219
    aget-object v6, v2, v3

    const-string/jumbo v7, "pname"

    invoke-virtual {v6, v7, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 2220
    aget-object v6, v2, v3

    invoke-interface {v1, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    const-string/jumbo v8, "pvalue"

    invoke-virtual {v6, v8, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 2221
    nop

    .end local v5    # "key":Ljava/lang/String;
    add-int/lit8 v3, v3, 0x1

    .line 2222
    goto :goto_0

    .line 2223
    :cond_0
    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    sget-object v5, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$NsdsConfigs;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v4, v5, v2}, Landroid/content/ContentResolver;->bulkInsert(Landroid/net/Uri;[Landroid/content/ContentValues;)I

    move-result v4

    .line 2224
    .local v4, "noRows":I
    sget-object v5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Inserted NSDS config entries :"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2225
    return-void
.end method

.method public insertOrUpdateAccount(Ljava/lang/String;IILjava/lang/String;)J
    .locals 11
    .param p1, "accountName"    # Ljava/lang/String;
    .param p2, "isActive"    # I
    .param p3, "isMsisdnLogin"    # I
    .param p4, "deviceUid"    # Ljava/lang/String;

    .line 126
    const-wide/16 v0, -0x1

    .line 127
    .local v0, "accountRowId":J
    const-string v8, "account_id = ?"

    .line 128
    .local v8, "selection":Ljava/lang/String;
    const/4 v9, 0x1

    new-array v6, v9, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p1, v6, v2

    .line 129
    .local v6, "selectionArgs":[Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Accounts;->CONTENT_URI:Landroid/net/Uri;

    const/4 v4, 0x0

    const/4 v7, 0x0

    move-object v5, v8

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 131
    .local v2, "cursor":Landroid/database/Cursor;
    if-eqz v2, :cond_0

    :try_start_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 132
    const-string v3, "_id"

    .line 133
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    .line 132
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    move-wide v0, v3

    goto :goto_0

    .line 135
    :cond_0
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    .line 136
    .local v3, "values":Landroid/content/ContentValues;
    const-string v4, "account_id"

    invoke-virtual {v3, v4, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 137
    const-string v4, "is_active"

    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 138
    const-string v4, "is_temporary"

    invoke-static {p3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 139
    const-string v4, "device_uid"

    invoke-virtual {v3, v4, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 140
    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    sget-object v5, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Accounts;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v4, v5, v3}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v4

    .line 141
    .local v4, "accountUri":Landroid/net/Uri;
    sget-object v5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "inserted accountUri:"

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v7}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 142
    if-eqz v4, :cond_1

    .line 143
    invoke-virtual {v4}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v5

    .line 144
    invoke-interface {v5, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 143
    invoke-static {v5}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-wide v0, v9

    .line 147
    .end local v3    # "values":Landroid/content/ContentValues;
    .end local v4    # "accountUri":Landroid/net/Uri;
    :cond_1
    :goto_0
    if-eqz v2, :cond_2

    const/4 v3, 0x0

    invoke-static {v3, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 149
    .end local v2    # "cursor":Landroid/database/Cursor;
    :cond_2
    return-wide v0

    .line 129
    .restart local v2    # "cursor":Landroid/database/Cursor;
    :catchall_0
    move-exception v3

    .end local v0    # "accountRowId":J
    .end local v2    # "cursor":Landroid/database/Cursor;
    .end local v6    # "selectionArgs":[Ljava/lang/String;
    .end local v8    # "selection":Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .end local p1    # "accountName":Ljava/lang/String;
    .end local p2    # "isActive":I
    .end local p3    # "isMsisdnLogin":I
    .end local p4    # "deviceUid":Ljava/lang/String;
    :try_start_1
    throw v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 147
    .restart local v0    # "accountRowId":J
    .restart local v2    # "cursor":Landroid/database/Cursor;
    .restart local v6    # "selectionArgs":[Ljava/lang/String;
    .restart local v8    # "selection":Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .restart local p1    # "accountName":Ljava/lang/String;
    .restart local p2    # "isActive":I
    .restart local p3    # "isMsisdnLogin":I
    .restart local p4    # "deviceUid":Ljava/lang/String;
    :catchall_1
    move-exception v4

    if-eqz v2, :cond_3

    invoke-static {v3, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_3
    throw v4
.end method

.method public insertOrUpdateGcmPushToken(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "senderId"    # Ljava/lang/String;
    .param p2, "token"    # Ljava/lang/String;
    .param p3, "protocolToServer"    # Ljava/lang/String;
    .param p4, "deviceUid"    # Ljava/lang/String;

    .line 73
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "insertOrUpdateForGcmToken: token "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", senderId "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 75
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 79
    :cond_0
    invoke-virtual {p0, p1, p4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->isGcmTokenAvailable(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 80
    invoke-direct {p0, p2, p1, p4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->updateGcmPushToken(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 82
    :cond_1
    invoke-direct {p0, p2, p1, p3, p4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->insertGcmPushToken(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 84
    :goto_0
    return-void

    .line 76
    :cond_2
    :goto_1
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    const-string v1, "insertFcmToken: empty or null input"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    return-void
.end method

.method public insertOrUpdateNativeLine(JLjava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetMSISDN;)J
    .locals 25
    .param p1, "accountId"    # J
    .param p3, "deviceUId"    # Ljava/lang/String;
    .param p4, "reponseGetMsisdn"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetMSISDN;

    .line 974
    move-object/from16 v11, p0

    move-object/from16 v12, p4

    const/4 v4, 0x0

    const/4 v5, 0x1

    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move-object/from16 v3, p3

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->insertDeviceIfNotExists(JLjava/lang/String;ZZ)J

    move-result-wide v13

    .line 975
    .local v13, "deviceRowId":J
    iget-object v0, v12, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetMSISDN;->msisdn:Ljava/lang/String;

    invoke-direct {v11, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getLineIdFromAllLinesIf(Ljava/lang/String;)J

    move-result-wide v9

    .line 976
    .local v9, "lineId":J
    const-wide/16 v0, -0x1

    cmp-long v0, v9, v0

    const-string v15, "insertOrUpdateNativeLine: Updated service.is_native successfully for device:"

    const-string v8, "is_native"

    const-string v7, " and lineId:"

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v5, 0x0

    if-nez v0, :cond_1

    .line 977
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    const-string v2, "native msisdn does not exist in db, creating one"

    invoke-static {v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 978
    iget-object v3, v12, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetMSISDN;->msisdn:Ljava/lang/String;

    iget-object v4, v12, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetMSISDN;->msisdn:Ljava/lang/String;

    .line 979
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v16

    iget-object v1, v12, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetMSISDN;->serviceFingerprint:Ljava/lang/String;

    .line 978
    const-string/jumbo v17, "regular"

    const-string/jumbo v18, "vowifi"

    move-object/from16 v0, p0

    move-object/from16 v19, v1

    move-wide/from16 v1, p1

    move-object/from16 v20, v3

    move-object/from16 v21, v4

    move-wide v3, v13

    move-object v12, v5

    move-object/from16 v5, v20

    move-object v12, v6

    move-object/from16 v6, v21

    move-object/from16 v22, v7

    move-object/from16 v7, v16

    move-object/from16 v16, v15

    move-object v15, v8

    move-object/from16 v8, v17

    move-wide/from16 v23, v9

    .end local v9    # "lineId":J
    .local v23, "lineId":J
    move-object/from16 v9, v18

    move-object/from16 v10, v19

    invoke-direct/range {v0 .. v10}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->insertLineWithServiceDetail(JJLjava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)J

    move-result-wide v9

    .line 981
    .end local v23    # "lineId":J
    .restart local v9    # "lineId":J
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 982
    .local v0, "values":Landroid/content/ContentValues;
    invoke-virtual {v0, v15, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 983
    iget-object v1, v11, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    invoke-static {v13, v14, v9, v10}, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Lines;->buildServicesUri(JJ)Landroid/net/Uri;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v0, v3, v3}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v1

    .line 984
    .local v1, "noUpdates":I
    if-lez v1, :cond_0

    .line 985
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v4, v16

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-object/from16 v5, v22

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 988
    .end local v0    # "values":Landroid/content/ContentValues;
    .end local v1    # "noUpdates":I
    :cond_0
    move-object/from16 v1, p4

    move-wide v6, v9

    goto/16 :goto_0

    .line 989
    :cond_1
    move-object v3, v5

    move-object v12, v6

    move-object v5, v7

    move-wide/from16 v23, v9

    move-object v4, v15

    move-object v15, v8

    .end local v9    # "lineId":J
    .restart local v23    # "lineId":J
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    const-string v1, "native msisdn does exist in db, add service fingerprint and is_native attribute"

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 990
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 991
    .restart local v0    # "values":Landroid/content/ContentValues;
    invoke-virtual {v0, v15, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 992
    const-string/jumbo v1, "service_name"

    const-string/jumbo v2, "vowifi"

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 993
    move-object/from16 v1, p4

    move-object v2, v3

    iget-object v3, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetMSISDN;->msisdn:Ljava/lang/String;

    const-string/jumbo v6, "service_msisdn"

    invoke-virtual {v0, v6, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 994
    iget-object v3, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetMSISDN;->serviceFingerprint:Ljava/lang/String;

    const-string/jumbo v6, "service_fingerprint"

    invoke-virtual {v0, v6, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 996
    move-wide/from16 v6, v23

    .end local v23    # "lineId":J
    .local v6, "lineId":J
    invoke-direct {v11, v13, v14, v6, v7}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->doesServiceExists(JJ)Z

    move-result v3

    if-nez v3, :cond_3

    .line 997
    iget-object v2, v11, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    invoke-static {v13, v14, v6, v7}, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Lines;->buildServicesUri(JJ)Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v2, v3, v0}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v2

    .line 998
    .local v2, "uriService":Landroid/net/Uri;
    if-eqz v2, :cond_2

    .line 999
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "insertOrUpdateNativeLine: created service entry for:"

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1002
    .end local v2    # "uriService":Landroid/net/Uri;
    :cond_2
    goto :goto_0

    .line 1003
    :cond_3
    iget-object v3, v11, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    invoke-static {v13, v14, v6, v7}, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Lines;->buildServicesUri(JJ)Landroid/net/Uri;

    move-result-object v8

    invoke-virtual {v3, v8, v0, v2, v2}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v2

    .line 1005
    .local v2, "noUpdates":I
    if-lez v2, :cond_4

    .line 1006
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1011
    .end local v0    # "values":Landroid/content/ContentValues;
    .end local v2    # "noUpdates":I
    :cond_4
    :goto_0
    return-wide v6
.end method

.method public isConfigParsed()Z
    .locals 6

    .line 328
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$NsdsConfigs;->CONTENT_URI:Landroid/net/Uri;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 330
    .local v0, "cursor":Landroid/database/Cursor;
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    :try_start_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_0

    .line 331
    const/4 v2, 0x1

    .line 333
    invoke-static {v1, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 331
    return v2

    .line 328
    :catchall_0
    move-exception v1

    .end local v0    # "cursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 333
    .restart local v0    # "cursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    :catchall_1
    move-exception v2

    invoke-static {v1, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v2

    :cond_0
    if-eqz v0, :cond_1

    invoke-static {v1, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 334
    .end local v0    # "cursor":Landroid/database/Cursor;
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public isDeviceConfigAvailable(Ljava/lang/String;)Z
    .locals 2
    .param p1, "imsi"    # Ljava/lang/String;

    .line 303
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getDeviceConfig(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 304
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    const-string v1, "isDeviceConfigAvailable: no config"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 305
    const/4 v0, 0x0

    return v0

    .line 307
    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public isDummyAccount(JLjava/lang/String;)Z
    .locals 11
    .param p1, "accountId"    # J
    .param p3, "deviceUid"    # Ljava/lang/String;

    .line 195
    const-wide/16 v0, -0x1

    .line 196
    .local v0, "accountRowId":J
    const-string v8, "_id = ? And is_temporary = ? AND device_uid = ?"

    .line 198
    .local v8, "selection":Ljava/lang/String;
    const/4 v2, 0x3

    new-array v6, v2, [Ljava/lang/String;

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    const/4 v9, 0x0

    aput-object v2, v6, v9

    const/4 v10, 0x1

    const-string v2, "1"

    aput-object v2, v6, v10

    const/4 v2, 0x2

    aput-object p3, v6, v2

    .line 199
    .local v6, "selectionArgs":[Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Accounts;->CONTENT_URI:Landroid/net/Uri;

    const/4 v4, 0x0

    const/4 v7, 0x0

    move-object v5, v8

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 201
    .local v2, "cursor":Landroid/database/Cursor;
    if-eqz v2, :cond_0

    :try_start_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 202
    const-string v3, "_id"

    .line 203
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    .line 202
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-wide v0, v3

    goto :goto_0

    .line 199
    :catchall_0
    move-exception v3

    .end local v0    # "accountRowId":J
    .end local v2    # "cursor":Landroid/database/Cursor;
    .end local v6    # "selectionArgs":[Ljava/lang/String;
    .end local v8    # "selection":Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .end local p1    # "accountId":J
    .end local p3    # "deviceUid":Ljava/lang/String;
    :try_start_1
    throw v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 205
    .restart local v0    # "accountRowId":J
    .restart local v2    # "cursor":Landroid/database/Cursor;
    .restart local v6    # "selectionArgs":[Ljava/lang/String;
    .restart local v8    # "selection":Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .restart local p1    # "accountId":J
    .restart local p3    # "deviceUid":Ljava/lang/String;
    :catchall_1
    move-exception v4

    invoke-static {v3, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v4

    :cond_0
    :goto_0
    if-eqz v2, :cond_1

    const/4 v3, 0x0

    invoke-static {v3, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 206
    .end local v2    # "cursor":Landroid/database/Cursor;
    :cond_1
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-lez v2, :cond_2

    move v9, v10

    :cond_2
    return v9
.end method

.method public isE911InfoAvailForNativeLine(Ljava/lang/String;)Z
    .locals 4
    .param p1, "localDeviceUid"    # Ljava/lang/String;

    .line 562
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getNativeLineDetail(Ljava/lang/String;Z)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;

    move-result-object v1

    .line 563
    .local v1, "detail":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;
    if-nez v1, :cond_0

    .line 564
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    const-string v3, "isE911InfoAvailForNativeLine: line info missing"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 565
    return v0

    .line 567
    :cond_0
    iget-object v2, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->e911AddressId:Ljava/lang/String;

    if-nez v2, :cond_1

    .line 568
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    const-string v3, "isE911InfoAvailForNativeLine: e911 aid missing"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 569
    return v0

    .line 571
    :cond_1
    iget v2, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->locationStatus:I

    const/4 v3, 0x1

    if-eq v2, v3, :cond_2

    .line 572
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    const-string v3, "isE911InfoAvailForNativeLine: loc status false"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 573
    return v0

    .line 575
    :cond_2
    return v3
.end method

.method public isGcmTokenAvailable(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2
    .param p1, "senderId"    # Ljava/lang/String;
    .param p2, "deviceUid"    # Ljava/lang/String;

    .line 277
    if-eqz p1, :cond_1

    invoke-virtual {p0, p1, p2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getGcmToken(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 281
    :cond_0
    const/4 v0, 0x1

    return v0

    .line 278
    :cond_1
    :goto_0
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    const-string v1, "isGcmTokenAvailable: no GCM token"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 279
    const/4 v0, 0x0

    return v0
.end method

.method public resetAccountStatus(Ljava/lang/String;)V
    .locals 4
    .param p1, "deviceUid"    # Ljava/lang/String;

    .line 481
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "resetAccountStatus()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 483
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getActiveAccountId(Ljava/lang/String;)J

    move-result-wide v0

    .line 485
    .local v0, "accountId":J
    invoke-virtual {p0, v0, v1, p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->disableActiveAccount(JLjava/lang/String;)V

    .line 486
    const/4 v2, 0x0

    invoke-virtual {p0, p1, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->setLocalDevicePrimary(Ljava/lang/String;Z)V

    .line 488
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mContext:Landroid/content/Context;

    const-string v3, "oauth_mode_activation"

    invoke-static {v2, p1, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->remove(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 489
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mContext:Landroid/content/Context;

    const-string v3, "access_token"

    invoke-static {v2, p1, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->remove(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 490
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mContext:Landroid/content/Context;

    const-string v3, "access_token_expiry"

    invoke-static {v2, p1, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->remove(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 491
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mContext:Landroid/content/Context;

    const-string v3, "access_token_type"

    invoke-static {v2, p1, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->remove(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 492
    return-void
.end method

.method public resetDeviceStatus(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 3
    .param p1, "deviceUid"    # Ljava/lang/String;
    .param p2, "imsi"    # Ljava/lang/String;
    .param p3, "slotId"    # I

    .line 495
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mContext:Landroid/content/Context;

    const-string v1, "device_state"

    const-string v2, "deactivated"

    invoke-static {v0, p1, v1, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->save(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 498
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mContext:Landroid/content/Context;

    const-string v1, "entitlement_state"

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->remove(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 500
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mContext:Landroid/content/Context;

    const-string v1, "imsi_eap"

    invoke-static {v0, p3, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->removePrefForSlot(Landroid/content/Context;ILjava/lang/String;)V

    .line 501
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mContext:Landroid/content/Context;

    invoke-static {v0, p2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->removeAkaToken(Landroid/content/Context;Ljava/lang/String;)V

    .line 502
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mContext:Landroid/content/Context;

    const-string/jumbo v1, "push_token"

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->remove(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 503
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mContext:Landroid/content/Context;

    const-string/jumbo v1, "sent_token_to_server"

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->remove(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 504
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mContext:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->clearEntitlementServerUrl(Landroid/content/Context;Ljava/lang/String;)V

    .line 505
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mContext:Landroid/content/Context;

    .line 506
    invoke-static {v0, p2}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->getJanskyService(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 505
    const-string v2, "last_nsds_service_status"

    invoke-static {v0, p1, v2, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->save(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 507
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->resetE911AidInfoForNativeLine(Ljava/lang/String;)V

    .line 508
    return-void
.end method

.method public resetE911AidInfoForNativeLine(Ljava/lang/String;)V
    .locals 7
    .param p1, "deviceUid"    # Ljava/lang/String;

    .line 579
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 580
    .local v0, "values":Landroid/content/ContentValues;
    const-string v1, "e911_address_id"

    invoke-virtual {v0, v1}, Landroid/content/ContentValues;->putNull(Ljava/lang/String;)V

    .line 581
    const-string v1, "e911_aid_expiration"

    invoke-virtual {v0, v1}, Landroid/content/ContentValues;->putNull(Ljava/lang/String;)V

    .line 582
    const-string v1, "e911_server_data"

    invoke-virtual {v0, v1}, Landroid/content/ContentValues;->putNull(Ljava/lang/String;)V

    .line 583
    const-string v1, "e911_server_url"

    invoke-virtual {v0, v1}, Landroid/content/ContentValues;->putNull(Ljava/lang/String;)V

    .line 584
    const-string v1, "_id = ?"

    .line 585
    .local v1, "selection":Ljava/lang/String;
    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getNativeLineId(Ljava/lang/String;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 586
    .local v2, "selectionArgs":[Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Lines;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v3, v4, v0, v1, v2}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v3

    .line 587
    .local v3, "noUpdates":I
    if-lez v3, :cond_0

    .line 588
    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "resetE911AidInfoForNativeLine: success "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 590
    :cond_0
    return-void
.end method

.method public setLocalDevicePrimary(Ljava/lang/String;Z)V
    .locals 6
    .param p1, "deviceUid"    # Ljava/lang/String;
    .param p2, "isPrimary"    # Z

    .line 1592
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setLocalDevicePrimary: isPrimary "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1594
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 1595
    .local v0, "values":Landroid/content/ContentValues;
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "is_primary"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1597
    const-string v1, "is_local = ? AND device_uid = ?"

    .line 1598
    .local v1, "updateSelection":Ljava/lang/String;
    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "1"

    aput-object v4, v2, v3

    const/4 v3, 0x1

    aput-object p1, v2, v3

    .line 1599
    .local v2, "updateSelectionArgs":[Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Devices;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v3, v4, v0, v1, v2}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v3

    .line 1601
    .local v3, "noUpdates":I
    if-lez v3, :cond_0

    .line 1602
    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v5, "setLocalDevicePrimary: update success"

    invoke-static {v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1604
    :cond_0
    return-void
.end method

.method public syncDevices(JLjava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;)V
    .locals 10
    .param p1, "accountId"    # J
    .param p3, "localDeviceUniqueId"    # Ljava/lang/String;
    .param p4, "responseRegisteredDevices"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;

    .line 1765
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getAllDevices()Ljava/util/List;

    move-result-object v6

    .line 1766
    .local v6, "deviceUidsInDb":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 1767
    .local v1, "deviceUid":Ljava/lang/String;
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "syncDevices. devices in db:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1768
    .end local v1    # "deviceUid":Ljava/lang/String;
    goto :goto_0

    .line 1769
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v7, v0

    .line 1770
    .local v7, "incomingDeviceUids":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v0, p4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;->deviceInstance:Ljava/util/ArrayList;

    if-nez v0, :cond_1

    .line 1771
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "syncDevices: deviceInstance is null, return..."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1772
    return-void

    .line 1775
    :cond_1
    if-nez p3, :cond_2

    .line 1776
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "syncDevices: localDeviceUniqueId is null, return..."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1777
    return-void

    .line 1780
    :cond_2
    iget-object v0, p4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;->deviceInstance:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInstance;

    .line 1781
    .local v9, "deviceInstance":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInstance;
    iget-object v0, v9, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInstance;->deviceId:Ljava/lang/String;

    invoke-static {v0}, Lcom/sec/internal/ims/entitlement/util/Base64Decoder;->decode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v7, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1782
    move-object v0, p0

    move-wide v1, p1

    move-object v3, v6

    move-object v4, p3

    move-object v5, v9

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->syncDeviceInstance(JLjava/util/List;Ljava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInstance;)V

    .line 1783
    .end local v9    # "deviceInstance":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInstance;
    goto :goto_1

    .line 1786
    :cond_3
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 1787
    .restart local v1    # "deviceUid":Ljava/lang/String;
    invoke-interface {v7, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 1788
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->deleteDevice(Ljava/lang/String;)V

    .line 1790
    .end local v1    # "deviceUid":Ljava/lang/String;
    :cond_4
    goto :goto_2

    .line 1791
    :cond_5
    return-void
.end method

.method public syncLines(JLjava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredMSISDN;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;)V
    .locals 20
    .param p1, "accountId"    # J
    .param p3, "deviceUId"    # Ljava/lang/String;
    .param p4, "responseRegisteredMsisdns"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredMSISDN;
    .param p5, "responseRegisteredDevices"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;

    .line 1713
    move-object/from16 v8, p0

    move-object/from16 v9, p3

    invoke-virtual {v8, v9}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getNativeMsisdn(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 1715
    .local v10, "nativeMsisdn":Ljava/lang/String;
    invoke-virtual {v8, v9}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getDeviceId(Ljava/lang/String;)I

    move-result v0

    int-to-long v11, v0

    .line 1716
    .local v11, "localDeviceId":J
    invoke-direct/range {p0 .. p3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getAllLines(JLjava/lang/String;)Ljava/util/Map;

    move-result-object v13

    .line 1717
    .local v13, "msisdnsIdMapInDb":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Long;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v14, v0

    .line 1720
    .local v14, "incomingMsisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    move-object/from16 v15, p4

    iget-object v0, v15, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredMSISDN;->registeredMSISDNs:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_0
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RegisteredMSISDN;

    .line 1721
    .local v7, "registeredMsisdn":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RegisteredMSISDN;
    iget-object v0, v7, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RegisteredMSISDN;->msisdn:Ljava/lang/String;

    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1722
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "syncLines: ignore for native line"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1723
    goto :goto_0

    .line 1725
    :cond_0
    iget-object v0, v7, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RegisteredMSISDN;->msisdn:Ljava/lang/String;

    invoke-interface {v14, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1726
    move-object/from16 v6, p5

    invoke-static {v7, v6}, Lcom/sec/internal/ims/entitlement/util/LineNameHelper;->getLineName(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RegisteredMSISDN;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;)Ljava/lang/String;

    move-result-object v5

    .line 1727
    .local v5, "friendlyLineName":Ljava/lang/String;
    invoke-static {v7}, Lcom/sec/internal/ims/entitlement/util/LineMetaDataParser;->getLineType(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RegisteredMSISDN;)Ljava/lang/String;

    move-result-object v3

    .line 1728
    .local v3, "lineType":Ljava/lang/String;
    invoke-interface {v13}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    iget-object v1, v7, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RegisteredMSISDN;->msisdn:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1729
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "msisdn :"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v7, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RegisteredMSISDN;->msisdn:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " does not exist with accontId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v17, v14

    move-wide/from16 v14, p1

    .end local v14    # "incomingMsisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v17, "incomingMsisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-virtual {v1, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1731
    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move-object/from16 v18, v3

    .end local v3    # "lineType":Ljava/lang/String;
    .local v18, "lineType":Ljava/lang/String;
    move-wide v3, v11

    move-object/from16 v19, v5

    .end local v5    # "friendlyLineName":Ljava/lang/String;
    .local v19, "friendlyLineName":Ljava/lang/String;
    move-object v5, v7

    move-object/from16 v6, v19

    move-object v9, v7

    .end local v7    # "registeredMsisdn":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RegisteredMSISDN;
    .local v9, "registeredMsisdn":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RegisteredMSISDN;
    move-object/from16 v7, v18

    invoke-direct/range {v0 .. v7}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->insertLine(JJLcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RegisteredMSISDN;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 1739
    .end local v9    # "registeredMsisdn":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RegisteredMSISDN;
    .end local v17    # "incomingMsisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v18    # "lineType":Ljava/lang/String;
    .end local v19    # "friendlyLineName":Ljava/lang/String;
    .restart local v3    # "lineType":Ljava/lang/String;
    .restart local v5    # "friendlyLineName":Ljava/lang/String;
    .restart local v7    # "registeredMsisdn":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RegisteredMSISDN;
    .restart local v14    # "incomingMsisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_1
    move-object/from16 v18, v3

    move-object/from16 v19, v5

    move-object v9, v7

    move-object/from16 v17, v14

    move-wide/from16 v14, p1

    .end local v3    # "lineType":Ljava/lang/String;
    .end local v5    # "friendlyLineName":Ljava/lang/String;
    .end local v7    # "registeredMsisdn":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RegisteredMSISDN;
    .end local v14    # "incomingMsisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v9    # "registeredMsisdn":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RegisteredMSISDN;
    .restart local v17    # "incomingMsisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v18    # "lineType":Ljava/lang/String;
    .restart local v19    # "friendlyLineName":Ljava/lang/String;
    iget-object v0, v9, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RegisteredMSISDN;->msisdn:Ljava/lang/String;

    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 1740
    iget-object v0, v9, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RegisteredMSISDN;->msisdn:Ljava/lang/String;

    invoke-interface {v13, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    move-object/from16 v7, v18

    move-object/from16 v6, v19

    .end local v18    # "lineType":Ljava/lang/String;
    .end local v19    # "friendlyLineName":Ljava/lang/String;
    .local v6, "friendlyLineName":Ljava/lang/String;
    .local v7, "lineType":Ljava/lang/String;
    invoke-direct {v8, v0, v1, v6, v7}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->updateLineNameAndType(JLjava/lang/String;Ljava/lang/String;)V

    .line 1743
    iget-object v0, v9, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RegisteredMSISDN;->msisdn:Ljava/lang/String;

    .line 1744
    invoke-interface {v13, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    .line 1743
    move-object/from16 v0, p0

    move-wide v1, v11

    move-object v5, v9

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->insertServiceIfNotExists(JJLcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RegisteredMSISDN;)V

    goto :goto_1

    .line 1739
    .end local v6    # "friendlyLineName":Ljava/lang/String;
    .end local v7    # "lineType":Ljava/lang/String;
    .restart local v18    # "lineType":Ljava/lang/String;
    .restart local v19    # "friendlyLineName":Ljava/lang/String;
    :cond_2
    move-object/from16 v7, v18

    move-object/from16 v6, v19

    .line 1748
    .end local v9    # "registeredMsisdn":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RegisteredMSISDN;
    .end local v18    # "lineType":Ljava/lang/String;
    .end local v19    # "friendlyLineName":Ljava/lang/String;
    .restart local v6    # "friendlyLineName":Ljava/lang/String;
    .restart local v7    # "lineType":Ljava/lang/String;
    :goto_1
    move-object/from16 v9, p3

    move-object/from16 v15, p4

    move-object/from16 v14, v17

    goto/16 :goto_0

    .line 1750
    .end local v6    # "friendlyLineName":Ljava/lang/String;
    .end local v7    # "lineType":Ljava/lang/String;
    .end local v17    # "incomingMsisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v14    # "incomingMsisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_3
    move-object/from16 v17, v14

    move-wide/from16 v14, p1

    .end local v14    # "incomingMsisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v17    # "incomingMsisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v13}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Ljava/lang/String;

    .line 1755
    .local v9, "msisdn":Ljava/lang/String;
    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    move-object/from16 v5, v17

    .end local v17    # "incomingMsisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v5, "incomingMsisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v5, v9}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 1757
    invoke-interface {v13, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v16

    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move-wide v3, v11

    move-object/from16 v18, v5

    .end local v5    # "incomingMsisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v18, "incomingMsisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    move-wide/from16 v5, v16

    invoke-direct/range {v0 .. v6}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->deleteLineAndServices(JJJ)V

    goto :goto_3

    .line 1755
    .end local v18    # "incomingMsisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v5    # "incomingMsisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_4
    move-object/from16 v18, v5

    .end local v5    # "incomingMsisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v18    # "incomingMsisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    goto :goto_3

    .end local v18    # "incomingMsisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v17    # "incomingMsisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_5
    move-object/from16 v18, v17

    .line 1759
    .end local v9    # "msisdn":Ljava/lang/String;
    .end local v17    # "incomingMsisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v18    # "incomingMsisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :goto_3
    move-object/from16 v17, v18

    goto :goto_2

    .line 1760
    .end local v18    # "incomingMsisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v17    # "incomingMsisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_6
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Successfully synced lines"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1761
    return-void
.end method

.method public syncPendingLine(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8
    .param p1, "accountId"    # J
    .param p3, "msisdn"    # Ljava/lang/String;
    .param p4, "tid"    # Ljava/lang/String;
    .param p5, "status"    # Ljava/lang/String;

    .line 1794
    invoke-static {p5}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->get(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;

    move-result-object v0

    .line 1797
    .local v0, "statusType":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;
    invoke-virtual {v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->ordinal()I

    move-result v1

    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->CANCELLED:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;

    invoke-virtual {v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->ordinal()I

    move-result v2

    if-eq v1, v2, :cond_3

    .line 1798
    invoke-virtual {v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->ordinal()I

    move-result v1

    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->APPROVED:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;

    invoke-virtual {v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->ordinal()I

    move-result v2

    if-ne v1, v2, :cond_0

    goto :goto_1

    .line 1806
    :cond_0
    invoke-virtual {p0, p3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getPendingLineDetail(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineDetail;

    move-result-object v1

    .line 1807
    .local v1, "detail":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineDetail;
    if-nez v1, :cond_1

    .line 1808
    invoke-virtual {v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->ordinal()I

    move-result v7

    move-object v2, p0

    move-wide v3, p1

    move-object v5, p3

    move-object v6, p4

    invoke-direct/range {v2 .. v7}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->insertPendingLine(JLjava/lang/String;Ljava/lang/String;I)J

    goto :goto_0

    .line 1809
    :cond_1
    iget-object v2, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineDetail;->status:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->ordinal()I

    move-result v3

    if-eq v2, v3, :cond_2

    .line 1810
    invoke-virtual {v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->ordinal()I

    move-result v2

    invoke-virtual {p0, p3, p4, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->updatePendingLine(Ljava/lang/String;Ljava/lang/String;I)I

    .line 1813
    :cond_2
    :goto_0
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "syncPendingLine: successfully synced pending line"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1814
    return-void

    .line 1799
    .end local v1    # "detail":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineDetail;
    :cond_3
    :goto_1
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "syncPendingLine: pending line "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " has been "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1801
    invoke-virtual {p0, p3, p4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->deletePendingLine(Ljava/lang/String;Ljava/lang/String;)V

    .line 1802
    return-void
.end method

.method public syncPendingLines(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetMsisdnAuthStatus;)V
    .locals 8
    .param p1, "responseGetMsisdnAuthStatus"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetMsisdnAuthStatus;

    .line 1817
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getCurrentPendingLines()Ljava/util/List;

    move-result-object v0

    .line 1819
    .local v0, "msisdnListInDb":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v1, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetMsisdnAuthStatus;->msisdns:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/PendingMSISDN;

    .line 1820
    .local v2, "pendingMsisdn":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/PendingMSISDN;
    iget-object v3, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/PendingMSISDN;->status:Ljava/lang/String;

    invoke-static {v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->get(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;

    move-result-object v3

    .line 1822
    .local v3, "statusType":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;
    invoke-virtual {v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->ordinal()I

    move-result v4

    sget-object v5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->CANCELLED:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;

    invoke-virtual {v5}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->ordinal()I

    move-result v5

    if-eq v4, v5, :cond_2

    .line 1823
    invoke-virtual {v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->ordinal()I

    move-result v4

    sget-object v5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->APPROVED:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;

    invoke-virtual {v5}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->ordinal()I

    move-result v5

    if-ne v4, v5, :cond_0

    goto :goto_1

    .line 1830
    :cond_0
    iget-object v4, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/PendingMSISDN;->msisdn:Ljava/lang/String;

    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getPendingLineDetail(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineDetail;

    move-result-object v4

    .line 1832
    .local v4, "detail":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineDetail;
    iget-object v5, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/PendingMSISDN;->msisdn:Ljava/lang/String;

    invoke-interface {v0, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    if-eqz v4, :cond_1

    iget-object v5, v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineDetail;->tid:Ljava/lang/String;

    iget-object v6, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/PendingMSISDN;->transactionId:Ljava/lang/String;

    .line 1833
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 1834
    iget-object v5, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/PendingMSISDN;->msisdn:Ljava/lang/String;

    iget-object v6, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/PendingMSISDN;->transactionId:Ljava/lang/String;

    invoke-virtual {v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->ordinal()I

    move-result v7

    invoke-virtual {p0, v5, v6, v7}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->updatePendingLine(Ljava/lang/String;Ljava/lang/String;I)I

    .line 1836
    .end local v2    # "pendingMsisdn":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/PendingMSISDN;
    .end local v3    # "statusType":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;
    .end local v4    # "detail":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineDetail;
    :cond_1
    goto :goto_0

    .line 1824
    .restart local v2    # "pendingMsisdn":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/PendingMSISDN;
    .restart local v3    # "statusType":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;
    :cond_2
    :goto_1
    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "syncPendingLines: pending line "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/PendingMSISDN;->msisdn:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " has been "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1826
    iget-object v4, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/PendingMSISDN;->msisdn:Ljava/lang/String;

    iget-object v5, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/PendingMSISDN;->transactionId:Ljava/lang/String;

    invoke-virtual {p0, v4, v5}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->deletePendingLine(Ljava/lang/String;Ljava/lang/String;)V

    .line 1827
    goto :goto_0

    .line 1838
    .end local v2    # "pendingMsisdn":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/PendingMSISDN;
    .end local v3    # "statusType":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;
    :cond_3
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "syncPendingLines: successfully synced pending lines"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1839
    return-void
.end method

.method public updateAccessSteeringResponse(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageSteering;)V
    .locals 5
    .param p1, "responseManageSteering"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageSteering;

    .line 1265
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 1266
    .local v0, "values":Landroid/content/ContentValues;
    iget-object v1, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageSteering;->policiesFingerprint:Ljava/lang/String;

    const-string/jumbo v2, "policies_fingerprint"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1269
    :try_start_0
    new-instance v1, Lcom/google/gson/Gson;

    invoke-direct {v1}, Lcom/google/gson/Gson;-><init>()V

    .line 1270
    .local v1, "gson":Lcom/google/gson/Gson;
    iget-object v2, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageSteering;->refreshCondition:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RefreshCondition;

    if-eqz v2, :cond_0

    .line 1271
    iget-object v2, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageSteering;->refreshCondition:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RefreshCondition;

    invoke-virtual {v1, v2}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 1272
    .local v2, "refreshCondition":Ljava/lang/String;
    const-string/jumbo v3, "refresh_condition"

    invoke-virtual {v0, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1274
    .end local v2    # "refreshCondition":Ljava/lang/String;
    :cond_0
    iget-object v2, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageSteering;->steeringRules:Ljava/util/ArrayList;

    if-eqz v2, :cond_1

    .line 1275
    iget-object v2, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageSteering;->steeringRules:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 1276
    .local v2, "steeringRules":Ljava/lang/String;
    const-string/jumbo v3, "steering_rule"

    invoke-virtual {v0, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1278
    .end local v2    # "steeringRules":Ljava/lang/String;
    :cond_1
    iget-object v2, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageSteering;->steeringMetadata:Ljava/lang/String;

    if-eqz v2, :cond_2

    .line 1279
    iget-object v2, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageSteering;->steeringMetadata:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 1280
    .local v2, "steeringMetadata":Ljava/lang/String;
    invoke-static {v2}, Lcom/sec/vsim/util/Base64Decoder;->decode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1281
    .local v3, "decodedMetadata":Ljava/lang/String;
    const-string/jumbo v4, "steering_metadata"

    invoke-virtual {v0, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1283
    .end local v2    # "steeringMetadata":Ljava/lang/String;
    .end local v3    # "decodedMetadata":Ljava/lang/String;
    :cond_2
    iget-object v2, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageSteering;->mqttInfo:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/MQTTInfo;

    if-eqz v2, :cond_3

    .line 1284
    iget-object v2, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageSteering;->mqttInfo:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/MQTTInfo;

    invoke-virtual {v1, v2}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 1285
    .local v2, "mqttInfo":Ljava/lang/String;
    const-string v3, "mqtt_info"

    invoke-virtual {v0, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1287
    .end local v2    # "mqttInfo":Ljava/lang/String;
    :cond_3
    iget-object v2, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageSteering;->rawData:Ljava/lang/String;

    if-eqz v2, :cond_4

    .line 1288
    iget-object v2, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageSteering;->rawData:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 1289
    .local v2, "rawData":Ljava/lang/String;
    const-string/jumbo v3, "raw_data"

    invoke-virtual {v0, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1294
    .end local v1    # "gson":Lcom/google/gson/Gson;
    .end local v2    # "rawData":Ljava/lang/String;
    :cond_4
    goto :goto_0

    .line 1291
    :catch_0
    move-exception v1

    .line 1292
    .local v1, "e":Lcom/google/gson/JsonSyntaxException;
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    const-string v3, "Syntax error while converting access steering response"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1293
    invoke-virtual {v1}, Lcom/google/gson/JsonSyntaxException;->printStackTrace()V

    .line 1295
    .end local v1    # "e":Lcom/google/gson/JsonSyntaxException;
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$AccessSteering;->CONTENT_URI:Landroid/net/Uri;

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v0, v3, v3}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v1

    .line 1297
    .local v1, "noUpdates":I
    if-lez v1, :cond_5

    .line 1298
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "updated AccessSteeringResponse"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1301
    :cond_5
    return-void
.end method

.method public updateAccountEmail(Ljava/lang/String;)V
    .locals 6
    .param p1, "email"    # Ljava/lang/String;

    .line 598
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 599
    .local v0, "values":Landroid/content/ContentValues;
    const-string v1, "email"

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 600
    const-string v1, "is_active = ?"

    .line 601
    .local v1, "updateSelection":Ljava/lang/String;
    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    aput-object v2, v3, v4

    move-object v2, v3

    .line 602
    .local v2, "updateSelectionArgs":[Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Accounts;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v3, v4, v0, v1, v2}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v3

    .line 604
    .local v3, "noUpdates":I
    if-lez v3, :cond_0

    .line 605
    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v5, "update email for current account"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 607
    :cond_0
    return-void
.end method

.method public updateAccountNameAndType(JLjava/lang/String;I)V
    .locals 5
    .param p1, "accountId"    # J
    .param p3, "accountName"    # Ljava/lang/String;
    .param p4, "isMsisdnLogin"    # I

    .line 160
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 161
    .local v0, "values":Landroid/content/ContentValues;
    const-string v1, "account_id"

    invoke-virtual {v0, v1, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 162
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "is_temporary"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 163
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    invoke-static {p1, p2}, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Accounts;->buildAccountUri(J)Landroid/net/Uri;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v0, v3, v3}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v1

    .line 165
    .local v1, "noUpdates":I
    if-lez v1, :cond_0

    .line 166
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "updateDummyAccount :"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " successfully"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 168
    :cond_0
    return-void
.end method

.method public updateDeviceConfig(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8
    .param p1, "resManageConn"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;
    .param p2, "version"    # Ljava/lang/String;
    .param p3, "deviceId"    # Ljava/lang/String;

    .line 393
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updateDeviceConfig: version:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 394
    const/4 v0, 0x0

    .line 395
    .local v0, "values":Landroid/content/ContentValues;
    iget-object v1, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->deviceConfig:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 396
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    move-object v0, v1

    .line 397
    if-eqz p2, :cond_0

    .line 398
    const-string/jumbo v1, "version"

    invoke-virtual {v0, v1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 400
    :cond_0
    iget-object v1, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->deviceConfig:Ljava/lang/String;

    if-eqz v1, :cond_1

    .line 401
    iget-object v1, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->deviceConfig:Ljava/lang/String;

    const-string v2, "device_config"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 404
    :cond_1
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/content/ContentValues;->size()I

    move-result v1

    if-eqz v1, :cond_3

    .line 406
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$NsdsConfigs;->CONTENT_URI:Landroid/net/Uri;

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3, v3}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v1

    .line 407
    .local v1, "noDeletes":I
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "No of entries deleted from nsds_config :"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 409
    const-string v2, "device_id = ?"

    .line 410
    .local v2, "selection":Ljava/lang/String;
    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    aput-object p3, v3, v4

    .line 411
    .local v3, "selectionArgs":[Ljava/lang/String;
    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    sget-object v5, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$DeviceConfig;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v4, v5, v0, v2, v3}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v4

    .line 412
    .local v4, "noUpdates":I
    if-lez v4, :cond_2

    .line 413
    sget-object v5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "updated device config in device config successfully with version:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " for deviceId:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 416
    .end local v1    # "noDeletes":I
    .end local v2    # "selection":Ljava/lang/String;
    .end local v3    # "selectionArgs":[Ljava/lang/String;
    .end local v4    # "noUpdates":I
    :cond_2
    goto :goto_0

    .line 417
    :cond_3
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    const-string v2, "No update on the config"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 419
    :goto_0
    return-void
.end method

.method public updateDeviceName(JLjava/lang/String;)V
    .locals 7
    .param p1, "deviceRowId"    # J
    .param p3, "deviceName"    # Ljava/lang/String;

    .line 1916
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 1917
    .local v0, "values":Landroid/content/ContentValues;
    const-string v1, "device_name"

    invoke-virtual {v0, v1, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1918
    const-string v1, "_id = ?"

    .line 1919
    .local v1, "updateSelection":Ljava/lang/String;
    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 1920
    .local v2, "updateSelectionArgs":[Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Devices;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v3, v4, v0, v1, v2}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v3

    .line 1922
    .local v3, "noUpdates":I
    if-lez v3, :cond_0

    .line 1923
    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Updated device name successsfully to: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1925
    :cond_0
    return-void
.end method

.method public updateDeviceName(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "deviceUId"    # Ljava/lang/String;
    .param p2, "deviceName"    # Ljava/lang/String;

    .line 1905
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Updating device name for deviceUID: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1906
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getDeviceId(Ljava/lang/String;)I

    move-result v0

    int-to-long v0, v0

    invoke-virtual {p0, v0, v1, p2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->updateDeviceName(JLjava/lang/String;)V

    .line 1907
    return-void
.end method

.method public updateLineName(JLjava/lang/String;)V
    .locals 7
    .param p1, "lineId"    # J
    .param p3, "friendlyLineName"    # Ljava/lang/String;

    .line 1928
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 1929
    .local v0, "values":Landroid/content/ContentValues;
    const-string v1, "friendly_name"

    invoke-virtual {v0, v1, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1930
    const-string v1, "_id = ?"

    .line 1931
    .local v1, "updateSelection":Ljava/lang/String;
    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 1932
    .local v2, "updateSelectionArgs":[Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Lines;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v3, v4, v0, v1, v2}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v3

    .line 1934
    .local v3, "noUpdates":I
    if-lez v3, :cond_0

    .line 1935
    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "UpdateLineName Successful. Line name: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1937
    :cond_0
    return-void
.end method

.method public updateLineStatus(JI)V
    .locals 7
    .param p1, "lineId"    # J
    .param p3, "status"    # I

    .line 616
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 617
    .local v0, "values":Landroid/content/ContentValues;
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string/jumbo v2, "status"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 618
    const-string v1, "_id = ?"

    .line 619
    .local v1, "updateSelection":Ljava/lang/String;
    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 620
    .local v2, "updateSelectionArgs":[Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Lines;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v3, v4, v0, v1, v2}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v3

    .line 622
    .local v3, "noUpdates":I
    if-lez v3, :cond_0

    .line 623
    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "update line status for msisdn :"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 625
    :cond_0
    return-void
.end method

.method public updateLocationAndTcStatus(JLcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageLocationAndTC;Ljava/lang/String;)V
    .locals 10
    .param p1, "lineId"    # J
    .param p3, "responseLocation"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageLocationAndTC;
    .param p4, "deviceUid"    # Ljava/lang/String;

    .line 672
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updateLocationAndTcStatus: lineId "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 673
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 674
    .local v0, "values":Landroid/content/ContentValues;
    if-eqz p3, :cond_6

    .line 675
    const/4 v1, 0x0

    .line 676
    .local v1, "locationStatus":I
    iget-object v2, p3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageLocationAndTC;->locationStatus:Ljava/lang/Boolean;

    if-nez v2, :cond_0

    .line 677
    const/4 v1, -0x1

    goto :goto_0

    .line 678
    :cond_0
    iget-object v2, p3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageLocationAndTC;->locationStatus:Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 679
    const/4 v1, 0x1

    .line 682
    :cond_1
    :goto_0
    const/4 v2, 0x0

    .line 683
    .local v2, "tcStatus":I
    iget-object v3, p3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageLocationAndTC;->tcStatus:Ljava/lang/Boolean;

    if-nez v3, :cond_2

    .line 684
    const/4 v2, -0x1

    goto :goto_1

    .line 685
    :cond_2
    iget-object v3, p3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageLocationAndTC;->tcStatus:Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 686
    const/4 v2, 0x1

    .line 689
    :cond_3
    :goto_1
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "location_status"

    invoke-virtual {v0, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 690
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string/jumbo v4, "tc_status"

    invoke-virtual {v0, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 691
    iget-object v3, p3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageLocationAndTC;->addressId:Ljava/lang/String;

    const-string v4, "e911_address_id"

    invoke-virtual {v0, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 692
    iget-object v3, p3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageLocationAndTC;->aidExpiration:Ljava/lang/String;

    const-string v4, "e911_aid_expiration"

    invoke-virtual {v0, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 693
    iget-object v3, p3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageLocationAndTC;->serverData:Ljava/lang/String;

    const-string v4, "e911_server_data"

    invoke-virtual {v0, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 694
    iget-object v3, p3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageLocationAndTC;->serverUrl:Ljava/lang/String;

    const-string v4, "e911_server_url"

    invoke-virtual {v0, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 695
    const-string v3, "_id = ?"

    .line 696
    .local v3, "updateSelection":Ljava/lang/String;
    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v4, v6

    .line 697
    .local v4, "updateSelectionArgs":[Ljava/lang/String;
    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    sget-object v7, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Lines;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v5, v7, v0, v3, v4}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v5

    .line 699
    .local v5, "noUpdates":I
    if-lez v5, :cond_4

    .line 700
    sget-object v7, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v8, "updateLocationAndTcStatus: success"

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 702
    :cond_4
    invoke-virtual {p0, p1, p2, p4, v6}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getLineDetail(JLjava/lang/String;Z)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;

    move-result-object v6

    .line 703
    .local v6, "lineDetail":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;
    if-nez v6, :cond_5

    .line 704
    sget-object v7, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v8, "updateLocationAndTcStatus Line detail is NULL"

    invoke-static {v7, v8}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 706
    :cond_5
    sget-object v7, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v9, "updateLocationAndTcStatus location status: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v9, v6, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->locationStatus:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 707
    sget-object v7, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v9, "updateLocationAndTcStatus tc status: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v9, v6, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->tcStatus:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 708
    sget-object v7, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v9, "updateLocationAndTcStatus e911 AID Expirsation: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v6, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->e911AidExpiration:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 709
    sget-object v7, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v9, "updateLocationAndTcStatus e911 AID: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v6, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->e911AddressId:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 711
    invoke-direct {p0, p3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->broadcastE911AID(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageLocationAndTC;)V

    .line 714
    .end local v1    # "locationStatus":I
    .end local v2    # "tcStatus":I
    .end local v3    # "updateSelection":Ljava/lang/String;
    .end local v4    # "updateSelectionArgs":[Ljava/lang/String;
    .end local v5    # "noUpdates":I
    .end local v6    # "lineDetail":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;
    :cond_6
    :goto_2
    return-void
.end method

.method public updatePendingLine(Ljava/lang/String;Ljava/lang/String;I)I
    .locals 7
    .param p1, "msisdn"    # Ljava/lang/String;
    .param p2, "tid"    # Ljava/lang/String;
    .param p3, "status"    # I

    .line 1571
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 1572
    .local v0, "values":Landroid/content/ContentValues;
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string/jumbo v2, "status"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1573
    const-string/jumbo v1, "tid"

    invoke-virtual {v0, v1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1574
    const-string v1, "msisdn = ? AND (status != ? OR tid != ?)"

    .line 1576
    .local v1, "updateSelection":Ljava/lang/String;
    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    aput-object v3, v2, v4

    const/4 v3, 0x2

    aput-object p2, v2, v3

    .line 1577
    .local v2, "updateSelectionArgs":[Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$PendingLines;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v3, v4, v0, v1, v2}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v3

    .line 1579
    .local v3, "noUpdates":I
    if-lez v3, :cond_0

    .line 1580
    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "updated pending line status for msisdn :"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " status "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1583
    :cond_0
    return v3
.end method

.method public updateRegistationStatusForLines(II)V
    .locals 7
    .param p1, "fromStatus"    # I
    .param p2, "toStatus"    # I

    .line 650
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 651
    .local v0, "values":Landroid/content/ContentValues;
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string/jumbo v2, "reg_status"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 653
    const-string/jumbo v1, "reg_status = ?"

    .line 654
    .local v1, "updateSelection":Ljava/lang/String;
    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 655
    .local v2, "updateSelectionArgs":[Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Lines;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v3, v4, v0, v1, v2}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v3

    .line 657
    .local v3, "noUpdates":I
    if-lez v3, :cond_0

    .line 658
    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "updateStatusForLines fromStatus:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " toStatus:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 660
    :cond_0
    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    const-string v5, "Updating lines failed"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 662
    :goto_0
    return-void
.end method

.method public updateRegistationStatusForLines(Ljava/util/List;III)V
    .locals 9
    .param p2, "status"    # I
    .param p3, "fromRegStatus"    # I
    .param p4, "toRegStatus"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;III)V"
        }
    .end annotation

    .line 631
    .local p1, "msisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 632
    .local v0, "values":Landroid/content/ContentValues;
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string/jumbo v2, "reg_status"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 633
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 634
    .local v2, "msisdn":Ljava/lang/String;
    const-string v3, "msisdn = ? AND status = ? AND reg_status = ?"

    .line 635
    .local v3, "updateSelection":Ljava/lang/String;
    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v2, v4, v5

    const/4 v5, 0x1

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v5

    const/4 v5, 0x2

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v5

    .line 636
    .local v4, "updateSelectionArgs":[Ljava/lang/String;
    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    sget-object v6, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Lines;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v5, v6, v0, v3, v4}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v5

    .line 638
    .local v5, "noUpdates":I
    if-lez v5, :cond_0

    .line 639
    sget-object v6, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "updated line status to registered for msisdn:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 641
    :cond_0
    sget-object v6, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    const-string v7, "Updating lines failed"

    invoke-static {v6, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 643
    .end local v2    # "msisdn":Ljava/lang/String;
    .end local v3    # "updateSelection":Ljava/lang/String;
    .end local v4    # "updateSelectionArgs":[Ljava/lang/String;
    .end local v5    # "noUpdates":I
    :goto_1
    goto :goto_0

    .line 644
    :cond_1
    return-void
.end method

.method public updateServiceInstanceToken(JLjava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;)I
    .locals 9
    .param p1, "lineId"    # J
    .param p3, "deviceUid"    # Ljava/lang/String;
    .param p4, "responseManageService"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;

    .line 541
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 543
    .local v0, "values":Landroid/content/ContentValues;
    iget-object v1, p4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;->instanceToken:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/InstanceToken;

    if-eqz v1, :cond_0

    .line 544
    iget-object v1, p4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;->instanceToken:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/InstanceToken;

    iget-object v1, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/InstanceToken;->serviceInstanceToken:Ljava/lang/String;

    const-string/jumbo v2, "service_instance_token"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 546
    iget-object v1, p4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;->instanceToken:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/InstanceToken;

    iget-object v1, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/InstanceToken;->expirationTime:Ljava/lang/String;

    const-string/jumbo v2, "service_token_expire_time"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 549
    :cond_0
    invoke-virtual {p0, p3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getDeviceId(Ljava/lang/String;)I

    move-result v1

    int-to-long v1, v1

    .line 551
    .local v1, "deviceId":J
    const-string/jumbo v3, "service_instance_id != ?"

    .line 552
    .local v3, "selection":Ljava/lang/String;
    const-string v4, "NULL"

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    .line 553
    .local v4, "selectionArgs":[Ljava/lang/String;
    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    invoke-static {v1, v2, p1, p2}, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Lines;->buildServicesUri(JJ)Landroid/net/Uri;

    move-result-object v6

    invoke-virtual {v5, v6, v0, v3, v4}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v5

    .line 555
    .local v5, "noUpdates":I
    if-lez v5, :cond_1

    .line 556
    sget-object v6, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "updateServiceInstanceToken: updated SIT for lineId :"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v8, " successfully"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 558
    :cond_1
    return v5
.end method

.method public updateServiceInstnceForLine(JLcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;Ljava/lang/String;)V
    .locals 7
    .param p1, "lineId"    # J
    .param p3, "serviceInstance"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;
    .param p4, "localDeviceUid"    # Ljava/lang/String;

    .line 799
    invoke-virtual {p0, p4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getDeviceId(Ljava/lang/String;)I

    move-result v0

    int-to-long v2, v0

    move-object v1, p0

    move-wide v4, p1

    move-object v6, p3

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->updateServiceInstanceForLine(JJLcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;)V

    .line 800
    return-void
.end method

.method public updateServiceInstnceForLine(JLjava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;)V
    .locals 9
    .param p1, "lineId"    # J
    .param p3, "deviceUid"    # Ljava/lang/String;
    .param p4, "responseManageService"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;

    .line 767
    iget-object v0, p4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;->serviceInstance:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;

    .line 768
    .local v0, "serviceInstance":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;
    if-eqz v0, :cond_2

    .line 769
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 770
    .local v1, "values":Landroid/content/ContentValues;
    const/4 v2, 0x0

    .line 771
    .local v2, "isOwner":I
    iget-object v3, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->isOwner:Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 772
    const/4 v2, 0x1

    .line 774
    :cond_0
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "is_owner"

    invoke-virtual {v1, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 775
    iget-object v3, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->expirationTime:Ljava/lang/Integer;

    const-string v4, "expiration_time"

    invoke-virtual {v1, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 776
    iget-object v3, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->serviceName:Ljava/lang/String;

    const-string/jumbo v4, "service_name"

    invoke-virtual {v1, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 777
    iget-object v3, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->msisdn:Ljava/lang/String;

    const-string/jumbo v4, "service_msisdn"

    invoke-virtual {v1, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 778
    iget-object v3, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->serviceInstanceId:Ljava/lang/String;

    const-string/jumbo v4, "service_instance_id"

    invoke-virtual {v1, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 780
    iget-object v3, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->friendlyName:Ljava/lang/String;

    const-string v4, "msisdn_friendly_name"

    invoke-virtual {v1, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 782
    invoke-virtual {p0, p3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getDeviceId(Ljava/lang/String;)I

    move-result v3

    int-to-long v3, v3

    .line 783
    .local v3, "deviceId":J
    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->mResolver:Landroid/content/ContentResolver;

    invoke-static {v3, v4, p1, p2}, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Lines;->buildServicesUri(JJ)Landroid/net/Uri;

    move-result-object v6

    const/4 v7, 0x0

    invoke-virtual {v5, v6, v1, v7, v7}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v5

    .line 789
    .local v5, "noUpdates":I
    if-lez v5, :cond_1

    .line 790
    sget-object v6, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Updated LineServices for deviceId"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v8, " with service-instance-id:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 792
    .end local v1    # "values":Landroid/content/ContentValues;
    .end local v2    # "isOwner":I
    .end local v3    # "deviceId":J
    .end local v5    # "noUpdates":I
    :cond_1
    goto :goto_0

    .line 793
    :cond_2
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "service instance is NULL!"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 795
    :goto_0
    return-void
.end method
