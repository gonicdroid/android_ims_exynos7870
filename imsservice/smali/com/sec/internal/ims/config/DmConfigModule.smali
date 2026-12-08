.class public Lcom/sec/internal/ims/config/DmConfigModule;
.super Landroid/os/Handler;
.source "DmConfigModule.java"


# static fields
.field public static final CONFIG_DM_PROVIDER:Ljava/lang/String; = "content://com.samsung.rcs.dmconfigurationprovider/omadm/"

.field public static final DM_PATH:Ljava/lang/String; = "omadm/"

.field private static final DM_SERVER_FETCH_FAIL:I = -0x2

.field private static final EVT_FINISH_DM_CONFIG:I = 0x1

.field private static final EVT_FINISH_OMADM_PROV_UPDATE:I = 0x2

.field private static final INTENT_ACTION_DM_VALUE_UPDATE:Ljava/lang/String; = "com.samsung.ims.action.DM_UPDATE"

.field public static final INTERNAL_KEY_PROCESS_NAME:Ljava/lang/String; = "INTERNAL_KEY_PROCESS_NAME"

.field private static final LOG_TAG:Ljava/lang/String; = "DmConfigModule"

.field private static final VZW_OMADM_PENDING_DELAY:I = 0x1388


# instance fields
.field private mContext:Landroid/content/Context;

.field private mDmContentValues:Lcom/sec/internal/ims/config/DmContentValues;

.field private mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

.field mMnoUpdateObserver:Landroid/database/ContentObserver;

.field private mNvList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mOmadmProvisioningTransactionId:I

.field private mService:Lcom/sec/internal/ims/imsservice/ImsServiceStub;

.field private mVzwTestModeReceiver:Landroid/content/BroadcastReceiver;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/imsservice/ImsServiceStub;Landroid/os/Looper;)V
    .locals 4
    .param p1, "service"    # Lcom/sec/internal/ims/imsservice/ImsServiceStub;
    .param p2, "looper"    # Landroid/os/Looper;

    .line 131
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 121
    const/4 v0, -0x1

    iput v0, p0, Lcom/sec/internal/ims/config/DmConfigModule;->mOmadmProvisioningTransactionId:I

    .line 126
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/config/DmConfigModule;->mVzwTestModeReceiver:Landroid/content/BroadcastReceiver;

    .line 128
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/config/DmConfigModule;->mNvList:Ljava/util/ArrayList;

    .line 539
    new-instance v0, Lcom/sec/internal/ims/config/DmConfigModule$2;

    invoke-direct {v0, p0, p0}, Lcom/sec/internal/ims/config/DmConfigModule$2;-><init>(Lcom/sec/internal/ims/config/DmConfigModule;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/sec/internal/ims/config/DmConfigModule;->mMnoUpdateObserver:Landroid/database/ContentObserver;

    .line 132
    iput-object p1, p0, Lcom/sec/internal/ims/config/DmConfigModule;->mService:Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    .line 133
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/config/DmConfigModule;->mContext:Landroid/content/Context;

    .line 134
    new-instance v0, Lcom/sec/internal/ims/config/DmContentValues;

    invoke-direct {v0}, Lcom/sec/internal/ims/config/DmContentValues;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/config/DmConfigModule;->mDmContentValues:Lcom/sec/internal/ims/config/DmContentValues;

    .line 135
    new-instance v0, Lcom/sec/internal/ims/util/SimpleEventLog;

    iget-object v1, p0, Lcom/sec/internal/ims/config/DmConfigModule;->mContext:Landroid/content/Context;

    const-string v2, "DmConfigModule"

    const/16 v3, 0xc8

    invoke-direct {v0, v1, v2, v3}, Lcom/sec/internal/ims/util/SimpleEventLog;-><init>(Landroid/content/Context;Ljava/lang/String;I)V

    iput-object v0, p0, Lcom/sec/internal/ims/config/DmConfigModule;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    .line 137
    invoke-direct {p0}, Lcom/sec/internal/ims/config/DmConfigModule;->registerObserver()V

    .line 138
    invoke-static {}, Lcom/sec/internal/ims/util/IMSLog;->isEngMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 139
    invoke-direct {p0}, Lcom/sec/internal/ims/config/DmConfigModule;->registerVzwTestReceiver()V

    .line 141
    :cond_0
    return-void
.end method

.method static synthetic access$000(Lcom/sec/internal/ims/config/DmConfigModule;)Landroid/content/Context;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/DmConfigModule;

    .line 101
    iget-object v0, p0, Lcom/sec/internal/ims/config/DmConfigModule;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/config/DmConfigModule;)Ljava/util/ArrayList;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/DmConfigModule;

    .line 101
    iget-object v0, p0, Lcom/sec/internal/ims/config/DmConfigModule;->mNvList:Ljava/util/ArrayList;

    return-object v0
.end method

.method private insertData(Landroid/net/Uri;Landroid/content/ContentValues;)V
    .locals 3
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "cv"    # Landroid/content/ContentValues;

    .line 463
    const-string v0, "INTERNAL_KEY_PROCESS_NAME"

    invoke-virtual {p2, v0}, Landroid/content/ContentValues;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 464
    iget-object v1, p0, Lcom/sec/internal/ims/config/DmConfigModule;->mContext:Landroid/content/Context;

    .line 465
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ImsUtil;->getProcessNameById(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    .line 464
    invoke-virtual {p2, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 468
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/config/DmConfigModule;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    .line 469
    return-void
.end method

.method private registerObserver()V
    .locals 4

    .line 534
    iget-object v0, p0, Lcom/sec/internal/ims/config/DmConfigModule;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 535
    const-string v1, "content://com.sec.ims.settings/mno"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/config/DmConfigModule;->mMnoUpdateObserver:Landroid/database/ContentObserver;

    .line 534
    const/4 v3, 0x1

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 537
    return-void
.end method

.method private registerVzwTestReceiver()V
    .locals 3

    .line 144
    const-string v0, "DmConfigModule"

    const-string/jumbo v1, "registerVzwTestReceiver"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 145
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 146
    .local v0, "vzwTestReceiver":Landroid/content/IntentFilter;
    const-string v1, "com.samsung.ims.action.DM_UPDATE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 148
    new-instance v1, Lcom/sec/internal/ims/config/DmConfigModule$1;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/config/DmConfigModule$1;-><init>(Lcom/sec/internal/ims/config/DmConfigModule;)V

    iput-object v1, p0, Lcom/sec/internal/ims/config/DmConfigModule;->mVzwTestModeReceiver:Landroid/content/BroadcastReceiver;

    .line 167
    iget-object v1, p0, Lcom/sec/internal/ims/config/DmConfigModule;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/config/DmConfigModule;->mVzwTestModeReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 168
    return-void
.end method


# virtual methods
.method public dump()V
    .locals 2

    .line 563
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Dump of "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DmConfigModule"

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V

    .line 564
    iget-object v0, p0, Lcom/sec/internal/ims/config/DmConfigModule;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/SimpleEventLog;->dump()V

    .line 565
    return-void
.end method

.method public finishDmConfig(I)V
    .locals 3
    .param p1, "transactionId"    # I

    .line 181
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "finish getting ims-config by OTA-DM with transactionId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DmConfigModule"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 182
    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p0, v0, p1, v1, v2}, Lcom/sec/internal/ims/config/DmConfigModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/DmConfigModule;->sendMessage(Landroid/os/Message;)Z

    .line 183
    return-void
.end method

.method public getConfigValues([Ljava/lang/String;I)Landroid/content/ContentValues;
    .locals 18
    .param p1, "fields"    # [Ljava/lang/String;
    .param p2, "phoneId"    # I

    .line 186
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p2

    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    move-object v4, v0

    .line 188
    .local v4, "result":Landroid/content/ContentValues;
    const-string v5, "DmConfigModule"

    if-eqz v2, :cond_11

    array-length v0, v2

    if-gtz v0, :cond_0

    goto/16 :goto_a

    .line 193
    :cond_0
    iget-object v0, v1, Lcom/sec/internal/ims/config/DmConfigModule;->mContext:Landroid/content/Context;

    const-string v6, "omadm/*"

    invoke-static {v0, v6, v3}, Lcom/sec/internal/ims/config/DmConfigHelper;->read(Landroid/content/Context;Ljava/lang/String;I)Ljava/util/Map;

    move-result-object v6

    .line 194
    .local v6, "dmDatas":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-interface {v6}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v7

    .line 196
    .local v7, "keySet":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    array-length v8, v2

    const/4 v0, 0x0

    move v9, v0

    :goto_0
    if-ge v9, v8, :cond_10

    aget-object v10, v2, v9

    .line 199
    .local v10, "field":Ljava/lang/String;
    const-string v11, ""

    .line 200
    .local v11, "name":Ljava/lang/String;
    const-string v12, ""

    .line 201
    .local v12, "pathName":Ljava/lang/String;
    const-string v13, ""

    .line 204
    .local v13, "value":Ljava/lang/String;
    :try_start_0
    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 205
    .local v0, "fieldIndex":I
    if-gez v0, :cond_1

    .line 206
    move/from16 v16, v8

    goto/16 :goto_9

    .line 210
    :cond_1
    const/16 v14, 0x384

    if-lt v0, v14, :cond_2

    .line 211
    const/4 v14, 0x3

    .local v14, "type":I
    goto :goto_1

    .line 213
    .end local v14    # "type":I
    :cond_2
    sget-object v14, Lcom/sec/ims/configuration/DATA;->DM_FIELD_LIST:Ljava/util/List;

    invoke-interface {v14, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/sec/ims/configuration/DATA$DM_FIELD_INFO;

    invoke-virtual {v14}, Lcom/sec/ims/configuration/DATA$DM_FIELD_INFO;->getType()I

    move-result v14

    .line 214
    .restart local v14    # "type":I
    sget-object v15, Lcom/sec/ims/configuration/DATA;->DM_FIELD_LIST:Ljava/util/List;

    invoke-interface {v15, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/sec/ims/configuration/DATA$DM_FIELD_INFO;

    invoke-virtual {v15}, Lcom/sec/ims/configuration/DATA$DM_FIELD_INFO;->getName()Ljava/lang/String;

    move-result-object v15

    move-object v11, v15

    .line 215
    sget-object v15, Lcom/sec/ims/configuration/DATA;->DM_FIELD_LIST:Ljava/util/List;

    invoke-interface {v15, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/sec/ims/configuration/DATA$DM_FIELD_INFO;

    invoke-virtual {v15}, Lcom/sec/ims/configuration/DATA$DM_FIELD_INFO;->getPathName()Ljava/lang/String;

    move-result-object v15
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v12, v15

    .line 224
    :goto_1
    goto :goto_2

    .line 217
    .end local v0    # "fieldIndex":I
    .end local v14    # "type":I
    :catch_0
    move-exception v0

    .line 219
    .local v0, "e":Ljava/lang/NumberFormatException;
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "get xNode "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v5, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 220
    const/4 v14, -0x1

    .line 221
    .local v14, "fieldIndex":I
    const/4 v15, 0x0

    .line 222
    .local v15, "type":I
    move-object v11, v10

    .line 223
    move-object/from16 v16, v0

    .end local v0    # "e":Ljava/lang/NumberFormatException;
    .local v16, "e":Ljava/lang/NumberFormatException;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "omadm/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    move v0, v14

    move v14, v15

    .line 226
    .end local v15    # "type":I
    .end local v16    # "e":Ljava/lang/NumberFormatException;
    .local v0, "fieldIndex":I
    .local v14, "type":I
    :goto_2
    const-string v2, ""

    if-eqz v14, :cond_b

    const/4 v15, 0x1

    if-eq v14, v15, :cond_9

    const/4 v15, 0x3

    if-eq v14, v15, :cond_6

    const/4 v2, 0x4

    if-eq v14, v2, :cond_4

    const/4 v2, 0x5

    if-eq v14, v2, :cond_3

    move/from16 v16, v8

    goto/16 :goto_8

    .line 268
    :cond_3
    iget-object v2, v1, Lcom/sec/internal/ims/config/DmConfigModule;->mContext:Landroid/content/Context;

    invoke-static {v2, v11}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->readStringParamWithPath(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 269
    move/from16 v16, v8

    goto/16 :goto_8

    .line 263
    :cond_4
    iget-object v2, v1, Lcom/sec/internal/ims/config/DmConfigModule;->mContext:Landroid/content/Context;

    invoke-static {v2, v11, v3}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    const/4 v15, 0x1

    if-ne v2, v15, :cond_5

    const-string v2, "1"

    goto :goto_3

    :cond_5
    const-string v2, "0"

    :goto_3
    move-object v13, v2

    .line 264
    move/from16 v16, v8

    goto/16 :goto_8

    .line 245
    :cond_6
    const-string v15, "74"

    invoke-static {v15}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v15

    move/from16 v16, v8

    const-string v8, "ap2001"

    if-ne v15, v0, :cond_7

    .line 246
    iget-object v15, v1, Lcom/sec/internal/ims/config/DmConfigModule;->mContext:Landroid/content/Context;

    move-object/from16 v17, v13

    .end local v13    # "value":Ljava/lang/String;
    .local v17, "value":Ljava/lang/String;
    const-string v13, "dm_app_id"

    invoke-static {v15, v3, v13, v8}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .end local v17    # "value":Ljava/lang/String;
    .restart local v13    # "value":Ljava/lang/String;
    goto :goto_4

    .line 247
    :cond_7
    move-object/from16 v17, v13

    .end local v13    # "value":Ljava/lang/String;
    .restart local v17    # "value":Ljava/lang/String;
    const-string v13, "75"

    invoke-static {v13}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v13

    if-ne v13, v0, :cond_8

    .line 248
    iget-object v13, v1, Lcom/sec/internal/ims/config/DmConfigModule;->mContext:Landroid/content/Context;

    const-string v15, "dm_user_disp_name"

    invoke-static {v13, v3, v15, v8}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .end local v17    # "value":Ljava/lang/String;
    .restart local v13    # "value":Ljava/lang/String;
    goto :goto_4

    .line 250
    .end local v13    # "value":Ljava/lang/String;
    .restart local v17    # "value":Ljava/lang/String;
    :cond_8
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Unsupported Segment : Global Type "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v2, v5}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 226
    .end local v17    # "value":Ljava/lang/String;
    .restart local v13    # "value":Ljava/lang/String;
    :cond_9
    move/from16 v16, v8

    move-object/from16 v17, v13

    .line 255
    :goto_4
    const-string v8, "91"

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    if-ne v8, v0, :cond_f

    .line 256
    invoke-static/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v8

    .line 257
    .local v8, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    if-nez v8, :cond_a

    goto :goto_5

    :cond_a
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSerialNumber()Ljava/lang/String;

    move-result-object v2

    :goto_5
    move-object v13, v2

    .line 258
    .end local v8    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    goto :goto_8

    .line 229
    :cond_b
    move/from16 v16, v8

    move-object/from16 v17, v13

    .end local v13    # "value":Ljava/lang/String;
    .restart local v17    # "value":Ljava/lang/String;
    iget-object v8, v1, Lcom/sec/internal/ims/config/DmConfigModule;->mNvList:Ljava/util/ArrayList;

    invoke-virtual {v8, v11}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_c

    .line 230
    iget-object v8, v1, Lcom/sec/internal/ims/config/DmConfigModule;->mContext:Landroid/content/Context;

    invoke-static {v8, v11, v2, v3}, Lcom/sec/ims/settings/NvConfiguration;->get(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v13

    .line 231
    .end local v17    # "value":Ljava/lang/String;
    .restart local v13    # "value":Ljava/lang/String;
    goto :goto_8

    .line 235
    .end local v13    # "value":Ljava/lang/String;
    .restart local v17    # "value":Ljava/lang/String;
    :cond_c
    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 236
    .local v8, "path":Ljava/lang/String;
    invoke-virtual {v12, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_d

    .line 237
    invoke-interface {v6, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 238
    .end local v17    # "value":Ljava/lang/String;
    .local v2, "value":Ljava/lang/String;
    move-object v13, v2

    goto :goto_7

    .line 240
    .end local v2    # "value":Ljava/lang/String;
    .end local v8    # "path":Ljava/lang/String;
    .restart local v17    # "value":Ljava/lang/String;
    :cond_d
    goto :goto_6

    .line 235
    :cond_e
    move-object/from16 v13, v17

    .line 241
    .end local v17    # "value":Ljava/lang/String;
    .restart local v13    # "value":Ljava/lang/String;
    :goto_7
    nop

    .line 276
    :cond_f
    :goto_8
    invoke-virtual {v4, v10, v13}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 277
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "result ("

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ") "

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " [ "

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " ]"

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 196
    .end local v0    # "fieldIndex":I
    .end local v10    # "field":Ljava/lang/String;
    .end local v11    # "name":Ljava/lang/String;
    .end local v12    # "pathName":Ljava/lang/String;
    .end local v13    # "value":Ljava/lang/String;
    .end local v14    # "type":I
    :goto_9
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v2, p1

    move/from16 v8, v16

    goto/16 :goto_0

    .line 280
    :cond_10
    return-object v4

    .line 189
    .end local v6    # "dmDatas":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v7    # "keySet":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_11
    :goto_a
    const-string v0, "Error on fields"

    invoke-static {v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 190
    return-object v4
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 6
    .param p1, "msg"    # Landroid/os/Message;

    .line 473
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleMessage: evt="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DmConfigModule"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 474
    const/4 v0, 0x0

    .line 476
    .local v0, "configData":Landroid/content/ContentValues;
    iget v2, p1, Landroid/os/Message;->what:I

    const/4 v3, 0x1

    if-eq v2, v3, :cond_2

    const/4 v3, 0x2

    if-eq v2, v3, :cond_0

    .line 529
    const-string/jumbo v2, "unknown event"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_2

    .line 513
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/config/DmConfigModule;->mDmContentValues:Lcom/sec/internal/ims/config/DmContentValues;

    iget v4, p0, Lcom/sec/internal/ims/config/DmConfigModule;->mOmadmProvisioningTransactionId:I

    invoke-virtual {v2, v4, v3}, Lcom/sec/internal/ims/config/DmContentValues;->getConfigData(II)Landroid/content/ContentValues;

    move-result-object v0

    .line 515
    if-nez v0, :cond_1

    .line 516
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "no pending transaction for : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/config/DmConfigModule;->mOmadmProvisioningTransactionId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_2

    .line 519
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "EVT_FINISH_OMADM_PROV_UPDATE, completing transaction : "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/sec/internal/ims/config/DmConfigModule;->mOmadmProvisioningTransactionId:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 521
    iget-object v1, p0, Lcom/sec/internal/ims/config/DmConfigModule;->mDmContentValues:Lcom/sec/internal/ims/config/DmContentValues;

    iget v2, p0, Lcom/sec/internal/ims/config/DmConfigModule;->mOmadmProvisioningTransactionId:I

    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/config/DmContentValues;->removeConfigData(II)V

    .line 523
    const/4 v1, -0x1

    iput v1, p0, Lcom/sec/internal/ims/config/DmConfigModule;->mOmadmProvisioningTransactionId:I

    .line 525
    sget-object v1, Lcom/sec/ims/settings/NvConfiguration;->URI:Landroid/net/Uri;

    invoke-direct {p0, v1, v0}, Lcom/sec/internal/ims/config/DmConfigModule;->insertData(Landroid/net/Uri;Landroid/content/ContentValues;)V

    .line 527
    goto/16 :goto_2

    .line 478
    :cond_2
    iget-object v2, p0, Lcom/sec/internal/ims/config/DmConfigModule;->mDmContentValues:Lcom/sec/internal/ims/config/DmContentValues;

    if-nez v2, :cond_3

    .line 479
    goto/16 :goto_2

    .line 482
    :cond_3
    iget v4, p1, Landroid/os/Message;->arg1:I

    const/4 v5, 0x0

    invoke-virtual {v2, v4, v5}, Lcom/sec/internal/ims/config/DmContentValues;->getConfigData(II)Landroid/content/ContentValues;

    move-result-object v0

    .line 484
    if-nez v0, :cond_4

    .line 485
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "no opt transactionId "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 487
    :cond_4
    iget-object v2, p0, Lcom/sec/internal/ims/config/DmConfigModule;->mDmContentValues:Lcom/sec/internal/ims/config/DmContentValues;

    iget v4, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v2, v4, v5}, Lcom/sec/internal/ims/config/DmContentValues;->removeConfigData(II)V

    .line 488
    const-string v2, "content://com.samsung.rcs.dmconfigurationprovider/omadm/"

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {p0, v2, v0}, Lcom/sec/internal/ims/config/DmConfigModule;->insertData(Landroid/net/Uri;Landroid/content/ContentValues;)V

    .line 491
    :goto_0
    iget-object v2, p0, Lcom/sec/internal/ims/config/DmConfigModule;->mDmContentValues:Lcom/sec/internal/ims/config/DmContentValues;

    iget v4, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v2, v4, v3}, Lcom/sec/internal/ims/config/DmContentValues;->getConfigData(II)Landroid/content/ContentValues;

    move-result-object v0

    .line 492
    if-nez v0, :cond_5

    .line 493
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "no nv transactionId "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 495
    :cond_5
    iget-object v2, p0, Lcom/sec/internal/ims/config/DmConfigModule;->mDmContentValues:Lcom/sec/internal/ims/config/DmContentValues;

    iget v4, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v2, v4, v3}, Lcom/sec/internal/ims/config/DmContentValues;->removeConfigData(II)V

    .line 496
    sget-object v2, Lcom/sec/ims/settings/NvConfiguration;->URI:Landroid/net/Uri;

    invoke-direct {p0, v2, v0}, Lcom/sec/internal/ims/config/DmConfigModule;->insertData(Landroid/net/Uri;Landroid/content/ContentValues;)V

    .line 500
    :goto_1
    iget-object v2, p0, Lcom/sec/internal/ims/config/DmConfigModule;->mService:Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->onDmConfigurationComplete()V

    .line 502
    iget-object v2, p0, Lcom/sec/internal/ims/config/DmConfigModule;->mDmContentValues:Lcom/sec/internal/ims/config/DmContentValues;

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/DmContentValues;->allTransactionDone()Z

    move-result v2

    if-eqz v2, :cond_7

    .line 503
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "all config transaction done, "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 504
    iget v1, p1, Landroid/os/Message;->arg1:I

    const/4 v2, -0x2

    if-eq v1, v2, :cond_6

    .line 505
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/sec/internal/ims/config/DmConfigModule;->mDmContentValues:Lcom/sec/internal/ims/config/DmContentValues;

    goto :goto_2

    .line 507
    :cond_6
    iget-object v1, p0, Lcom/sec/internal/ims/config/DmConfigModule;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string/jumbo v2, "socket timeout, don\'t destroy DmContentValues"

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 531
    :cond_7
    :goto_2
    return-void
.end method

.method public startDmConfig()I
    .locals 3

    .line 171
    iget-object v0, p0, Lcom/sec/internal/ims/config/DmConfigModule;->mDmContentValues:Lcom/sec/internal/ims/config/DmContentValues;

    if-nez v0, :cond_0

    .line 172
    new-instance v0, Lcom/sec/internal/ims/config/DmContentValues;

    invoke-direct {v0}, Lcom/sec/internal/ims/config/DmContentValues;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/config/DmConfigModule;->mDmContentValues:Lcom/sec/internal/ims/config/DmContentValues;

    .line 174
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/config/DmConfigModule;->mDmContentValues:Lcom/sec/internal/ims/config/DmContentValues;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/DmContentValues;->getNewTransactionId()I

    move-result v0

    .line 176
    .local v0, "newId":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Start getting ims-config by OTA-DM with TransactionId "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "DmConfigModule"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 177
    return v0
.end method

.method public updateConfigValues(Landroid/content/ContentValues;II)Z
    .locals 28
    .param p1, "updateMap"    # Landroid/content/ContentValues;
    .param p2, "transactionId"    # I
    .param p3, "phoneId"    # I

    .line 284
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    const-string v5, " "

    const-string v6, "./3GPP_IMS/"

    const-string v7, ""

    iget-object v0, v1, Lcom/sec/internal/ims/config/DmConfigModule;->mContext:Landroid/content/Context;

    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v8

    invoke-static {v0, v8}, Lcom/sec/internal/ims/config/ImsUtil;->getProcessNameById(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v8

    .line 285
    .local v8, "caller":Ljava/lang/String;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v9, "updateConfigValues: caller ["

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "] updateMap["

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v9, "] transactionId ["

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, "]"

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v10, "DmConfigModule"

    invoke-static {v10, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 287
    const-string v11, ""

    .line 288
    .local v11, "itemInfo":Ljava/lang/String;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object v12, v0

    .line 290
    .local v12, "dmDataResult":Ljava/lang/StringBuilder;
    const/4 v0, 0x0

    .line 291
    .local v0, "isOmadmProvUpdate":Z
    new-instance v13, Landroid/content/ContentValues;

    invoke-direct {v13}, Landroid/content/ContentValues;-><init>()V

    .line 292
    .local v13, "updateData":Landroid/content/ContentValues;
    new-instance v14, Landroid/content/ContentValues;

    invoke-direct {v14}, Landroid/content/ContentValues;-><init>()V

    .line 293
    .local v14, "nvData":Landroid/content/ContentValues;
    new-instance v15, Landroid/content/ContentValues;

    invoke-direct {v15}, Landroid/content/ContentValues;-><init>()V

    .line 294
    .local v15, "global":Landroid/content/ContentValues;
    move/from16 v16, v0

    .end local v0    # "isOmadmProvUpdate":Z
    .local v16, "isOmadmProvUpdate":Z
    invoke-static {}, Lcom/sec/ims/configuration/DATA$DM_FIELD_INDEX;->values()[Ljava/lang/String;

    move-result-object v0

    move-object/from16 v17, v11

    .end local v11    # "itemInfo":Ljava/lang/String;
    .local v17, "itemInfo":Ljava/lang/String;
    invoke-virtual {v1, v0, v4}, Lcom/sec/internal/ims/config/DmConfigModule;->getConfigValues([Ljava/lang/String;I)Landroid/content/ContentValues;

    move-result-object v11

    .line 295
    .local v11, "config":Landroid/content/ContentValues;
    iget-object v0, v1, Lcom/sec/internal/ims/config/DmConfigModule;->mContext:Landroid/content/Context;

    const-string v3, "omadm/*"

    invoke-static {v0, v3, v4}, Lcom/sec/internal/ims/config/DmConfigHelper;->read(Landroid/content/Context;Ljava/lang/String;I)Ljava/util/Map;

    move-result-object v3

    .line 297
    .local v3, "allConfigSet":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-virtual/range {p1 .. p1}, Landroid/content/ContentValues;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v18

    :goto_0
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const-string v19, "31"

    const-string v20, "94"

    const-string v21, "93"

    move-object/from16 v22, v8

    .end local v8    # "caller":Ljava/lang/String;
    .local v22, "caller":Ljava/lang/String;
    if-eqz v0, :cond_c

    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Ljava/lang/String;

    .line 298
    .local v8, "indexOfField":Ljava/lang/String;
    invoke-virtual {v11, v8}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v23, v0

    check-cast v23, Ljava/lang/String;

    .line 299
    .local v23, "currentValue":Ljava/lang/String;
    invoke-virtual {v2, v8}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Ljava/lang/String;

    .line 303
    .local v2, "updatedValue":Ljava/lang/String;
    :try_start_0
    sget-object v0, Lcom/sec/ims/configuration/DATA;->DM_FIELD_LIST:Ljava/util/List;
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_1

    move-object/from16 v24, v11

    .end local v11    # "config":Landroid/content/ContentValues;
    .local v24, "config":Landroid/content/ContentValues;
    :try_start_1
    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v11

    invoke-interface {v0, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/ims/configuration/DATA$DM_FIELD_INFO;
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0

    .line 319
    .local v0, "fieldInfo":Lcom/sec/ims/configuration/DATA$DM_FIELD_INFO;
    move-object/from16 v26, v3

    move-object/from16 v27, v13

    move-object v3, v2

    move-object/from16 v2, v23

    goto :goto_2

    .line 304
    .end local v0    # "fieldInfo":Lcom/sec/ims/configuration/DATA$DM_FIELD_INFO;
    :catch_0
    move-exception v0

    goto :goto_1

    .end local v24    # "config":Landroid/content/ContentValues;
    .restart local v11    # "config":Landroid/content/ContentValues;
    :catch_1
    move-exception v0

    move-object/from16 v24, v11

    .line 306
    .end local v11    # "config":Landroid/content/ContentValues;
    .local v0, "e":Ljava/lang/NumberFormatException;
    .restart local v24    # "config":Landroid/content/ContentValues;
    :goto_1
    invoke-interface {v3, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    move-object/from16 v23, v11

    check-cast v23, Ljava/lang/String;

    .line 307
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v25, v0

    .end local v0    # "e":Ljava/lang/NumberFormatException;
    .local v25, "e":Ljava/lang/NumberFormatException;
    const-string/jumbo v0, "update xNode "

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " ["

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 308
    new-instance v0, Lcom/sec/ims/configuration/DATA$DM_FIELD_INFO;

    .line 309
    invoke-virtual {v8, v6, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v11

    move-object/from16 v26, v3

    move-object/from16 v27, v13

    const/4 v3, 0x0

    const/4 v13, -0x1

    .end local v3    # "allConfigSet":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v13    # "updateData":Landroid/content/ContentValues;
    .local v26, "allConfigSet":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .local v27, "updateData":Landroid/content/ContentValues;
    invoke-direct {v0, v13, v3, v11}, Lcom/sec/ims/configuration/DATA$DM_FIELD_INFO;-><init>(IILjava/lang/String;)V

    .line 311
    .local v0, "fieldInfo":Lcom/sec/ims/configuration/DATA$DM_FIELD_INFO;
    const-string v3, "LBO_P-CSCF_Address"

    invoke-virtual {v8, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 312
    if-eqz v2, :cond_0

    .line 313
    invoke-virtual {v2, v5, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    move-object v3, v2

    move-object/from16 v2, v23

    goto :goto_2

    .line 316
    :cond_0
    const-string v2, ""

    move-object v3, v2

    move-object/from16 v2, v23

    goto :goto_2

    .line 311
    :cond_1
    move-object v3, v2

    move-object/from16 v2, v23

    .line 321
    .end local v23    # "currentValue":Ljava/lang/String;
    .end local v25    # "e":Ljava/lang/NumberFormatException;
    .local v2, "currentValue":Ljava/lang/String;
    .local v3, "updatedValue":Ljava/lang/String;
    :goto_2
    if-nez v0, :cond_2

    .line 322
    move-object/from16 v2, p1

    move-object/from16 v8, v22

    move-object/from16 v11, v24

    move-object/from16 v3, v26

    move-object/from16 v13, v27

    goto/16 :goto_0

    .line 325
    :cond_2
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Index ["

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, "], Type ["

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/sec/ims/configuration/DATA$DM_FIELD_INFO;->getType()I

    move-result v13

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v13, "], Value ["

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, "] => ["

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 328
    const-string v11, "10"

    invoke-static {v8, v11}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_4

    .line 329
    const-string v11, "72"

    invoke-static {v8, v11}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_4

    .line 330
    const-string v11, "116"

    invoke-static {v8, v11}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_3

    goto :goto_3

    :cond_3
    move-object/from16 v23, v5

    goto :goto_4

    .line 331
    :cond_4
    :goto_3
    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 332
    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 333
    const-string v11, ":"

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 334
    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 335
    const-string v11, ","

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 336
    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 337
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v23, v5

    const-string v5, "OMADM update : "

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v10, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 340
    :goto_4
    invoke-virtual {v0}, Lcom/sec/ims/configuration/DATA$DM_FIELD_INFO;->getType()I

    move-result v5

    if-eqz v5, :cond_7

    const/4 v11, 0x3

    if-eq v5, v11, :cond_6

    const/4 v11, 0x4

    if-eq v5, v11, :cond_5

    move-object/from16 v11, v27

    goto :goto_5

    .line 365
    :cond_5
    const-string v5, "1"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    .line 366
    .local v5, "enabled":Z
    iget-object v11, v1, Lcom/sec/internal/ims/config/DmConfigModule;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Lcom/sec/ims/configuration/DATA$DM_FIELD_INFO;->getName()Ljava/lang/String;

    move-result-object v13

    invoke-static {v11, v13, v5, v4}, Lcom/sec/internal/ims/config/DmConfigHelper;->setImsSwitch(Landroid/content/Context;Ljava/lang/String;ZI)V

    .line 367
    move-object/from16 v11, v27

    goto :goto_5

    .line 361
    .end local v5    # "enabled":Z
    :cond_6
    invoke-virtual {v0}, Lcom/sec/ims/configuration/DATA$DM_FIELD_INFO;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v15, v5, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 362
    move-object/from16 v11, v27

    goto :goto_5

    .line 342
    :cond_7
    iget-object v5, v1, Lcom/sec/internal/ims/config/DmConfigModule;->mNvList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Lcom/sec/ims/configuration/DATA$DM_FIELD_INFO;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11, v6, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v5, v11}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_a

    .line 344
    invoke-virtual {v0}, Lcom/sec/ims/configuration/DATA$DM_FIELD_INFO;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v14, v5, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 346
    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    .line 347
    .local v5, "keyIndex":I
    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v11

    if-eq v11, v5, :cond_8

    .line 348
    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v11

    if-eq v11, v5, :cond_8

    .line 349
    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v11

    if-ne v11, v5, :cond_9

    .line 350
    :cond_8
    const/16 v16, 0x1

    .line 352
    .end local v5    # "keyIndex":I
    :cond_9
    move-object/from16 v11, v27

    goto :goto_5

    .line 353
    :cond_a
    invoke-static {v2, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_b

    .line 354
    invoke-virtual {v0}, Lcom/sec/ims/configuration/DATA$DM_FIELD_INFO;->getName()Ljava/lang/String;

    move-result-object v5

    move-object/from16 v11, v27

    .end local v27    # "updateData":Landroid/content/ContentValues;
    .local v11, "updateData":Landroid/content/ContentValues;
    invoke-virtual {v11, v5, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_5

    .line 353
    .end local v11    # "updateData":Landroid/content/ContentValues;
    .restart local v27    # "updateData":Landroid/content/ContentValues;
    :cond_b
    move-object/from16 v11, v27

    .line 372
    .end local v0    # "fieldInfo":Lcom/sec/ims/configuration/DATA$DM_FIELD_INFO;
    .end local v2    # "currentValue":Ljava/lang/String;
    .end local v3    # "updatedValue":Ljava/lang/String;
    .end local v8    # "indexOfField":Ljava/lang/String;
    .end local v27    # "updateData":Landroid/content/ContentValues;
    .restart local v11    # "updateData":Landroid/content/ContentValues;
    :goto_5
    move-object/from16 v2, p1

    move-object v13, v11

    move-object/from16 v8, v22

    move-object/from16 v5, v23

    move-object/from16 v11, v24

    move-object/from16 v3, v26

    goto/16 :goto_0

    .line 374
    .end local v24    # "config":Landroid/content/ContentValues;
    .end local v26    # "allConfigSet":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .local v3, "allConfigSet":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .local v11, "config":Landroid/content/ContentValues;
    .restart local v13    # "updateData":Landroid/content/ContentValues;
    :cond_c
    move-object/from16 v26, v3

    move-object/from16 v24, v11

    move-object v11, v13

    .line 375
    .end local v3    # "allConfigSet":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v13    # "updateData":Landroid/content/ContentValues;
    .local v11, "updateData":Landroid/content/ContentValues;
    .restart local v24    # "config":Landroid/content/ContentValues;
    .restart local v26    # "allConfigSet":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v0, v1, Lcom/sec/internal/ims/config/DmConfigModule;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "OMADM update :"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 380
    invoke-virtual {v11}, Landroid/content/ContentValues;->size()I

    move-result v0

    const-string v2, "INTERNAL_KEY_PROCESS_NAME"

    if-lez v0, :cond_d

    .line 381
    move-object/from16 v3, v22

    .end local v22    # "caller":Ljava/lang/String;
    .local v3, "caller":Ljava/lang/String;
    invoke-virtual {v11, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_6

    .line 380
    .end local v3    # "caller":Ljava/lang/String;
    .restart local v22    # "caller":Ljava/lang/String;
    :cond_d
    move-object/from16 v3, v22

    .line 384
    .end local v22    # "caller":Ljava/lang/String;
    .restart local v3    # "caller":Ljava/lang/String;
    :goto_6
    invoke-virtual {v14}, Landroid/content/ContentValues;->size()I

    move-result v0

    if-lez v0, :cond_e

    .line 385
    invoke-virtual {v14, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 395
    :cond_e
    const/4 v0, 0x1

    if-eqz v16, :cond_13

    .line 396
    invoke-virtual {v14}, Landroid/content/ContentValues;->keySet()Ljava/util/Set;

    move-result-object v2

    .line 397
    .local v2, "keySet":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    iget v5, v1, Lcom/sec/internal/ims/config/DmConfigModule;->mOmadmProvisioningTransactionId:I

    const/4 v6, 0x2

    const/4 v7, -0x1

    if-eq v5, v7, :cond_11

    .line 398
    iget-object v7, v1, Lcom/sec/internal/ims/config/DmConfigModule;->mDmContentValues:Lcom/sec/internal/ims/config/DmContentValues;

    invoke-virtual {v7, v5, v6, v14}, Lcom/sec/internal/ims/config/DmContentValues;->addConfigData(IILandroid/content/ContentValues;)V

    .line 400
    iget-object v5, v1, Lcom/sec/internal/ims/config/DmConfigModule;->mDmContentValues:Lcom/sec/internal/ims/config/DmContentValues;

    iget v7, v1, Lcom/sec/internal/ims/config/DmConfigModule;->mOmadmProvisioningTransactionId:I

    invoke-virtual {v5, v7, v6}, Lcom/sec/internal/ims/config/DmContentValues;->getConfigData(II)Landroid/content/ContentValues;

    move-result-object v14

    .line 402
    if-nez v14, :cond_f

    .line 403
    return v0

    .line 406
    :cond_f
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_7
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_10

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 407
    .local v7, "key":Ljava/lang/String;
    iget-object v8, v1, Lcom/sec/internal/ims/config/DmConfigModule;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "OMADM update "

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, " = ["

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v7}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v13

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 408
    .end local v7    # "key":Ljava/lang/String;
    goto :goto_7

    .line 410
    :cond_10
    sget-object v5, Lcom/sec/ims/configuration/DATA;->DM_FIELD_LIST:Ljava/util/List;

    .line 411
    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    .line 410
    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/ims/configuration/DATA$DM_FIELD_INFO;

    .line 411
    invoke-virtual {v5}, Lcom/sec/ims/configuration/DATA$DM_FIELD_INFO;->getName()Ljava/lang/String;

    move-result-object v5

    .line 410
    invoke-interface {v2, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_12

    sget-object v5, Lcom/sec/ims/configuration/DATA;->DM_FIELD_LIST:Ljava/util/List;

    .line 413
    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    .line 412
    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/ims/configuration/DATA$DM_FIELD_INFO;

    .line 413
    invoke-virtual {v5}, Lcom/sec/ims/configuration/DATA$DM_FIELD_INFO;->getName()Ljava/lang/String;

    move-result-object v5

    .line 412
    invoke-interface {v2, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_12

    sget-object v5, Lcom/sec/ims/configuration/DATA;->DM_FIELD_LIST:Ljava/util/List;

    .line 415
    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    .line 414
    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/ims/configuration/DATA$DM_FIELD_INFO;

    .line 415
    invoke-virtual {v5}, Lcom/sec/ims/configuration/DATA$DM_FIELD_INFO;->getName()Ljava/lang/String;

    move-result-object v5

    .line 414
    invoke-interface {v2, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_12

    .line 416
    invoke-virtual {v1, v6}, Lcom/sec/internal/ims/config/DmConfigModule;->removeMessages(I)V

    .line 417
    iget-object v5, v1, Lcom/sec/internal/ims/config/DmConfigModule;->mDmContentValues:Lcom/sec/internal/ims/config/DmContentValues;

    iget v7, v1, Lcom/sec/internal/ims/config/DmConfigModule;->mOmadmProvisioningTransactionId:I

    invoke-virtual {v5, v7, v6}, Lcom/sec/internal/ims/config/DmContentValues;->removeConfigData(II)V

    .line 419
    const/4 v5, -0x1

    iput v5, v1, Lcom/sec/internal/ims/config/DmConfigModule;->mOmadmProvisioningTransactionId:I

    .line 421
    sget-object v5, Lcom/sec/ims/settings/NvConfiguration;->URI:Landroid/net/Uri;

    invoke-direct {v1, v5, v14}, Lcom/sec/internal/ims/config/DmConfigModule;->insertData(Landroid/net/Uri;Landroid/content/ContentValues;)V

    goto :goto_8

    .line 424
    :cond_11
    iget-object v5, v1, Lcom/sec/internal/ims/config/DmConfigModule;->mDmContentValues:Lcom/sec/internal/ims/config/DmContentValues;

    invoke-virtual {v5}, Lcom/sec/internal/ims/config/DmContentValues;->getNewTransactionId()I

    move-result v5

    iput v5, v1, Lcom/sec/internal/ims/config/DmConfigModule;->mOmadmProvisioningTransactionId:I

    .line 425
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "OMADM update, created transaction : "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, v1, Lcom/sec/internal/ims/config/DmConfigModule;->mOmadmProvisioningTransactionId:I

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v10, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 427
    iget-object v5, v1, Lcom/sec/internal/ims/config/DmConfigModule;->mDmContentValues:Lcom/sec/internal/ims/config/DmContentValues;

    iget v7, v1, Lcom/sec/internal/ims/config/DmConfigModule;->mOmadmProvisioningTransactionId:I

    invoke-virtual {v5, v7, v6, v14}, Lcom/sec/internal/ims/config/DmContentValues;->addConfigData(IILandroid/content/ContentValues;)V

    .line 429
    invoke-virtual {v1, v6}, Lcom/sec/internal/ims/config/DmConfigModule;->obtainMessage(I)Landroid/os/Message;

    move-result-object v5

    const-wide/16 v6, 0x1388

    invoke-virtual {v1, v5, v6, v7}, Lcom/sec/internal/ims/config/DmConfigModule;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 432
    :cond_12
    :goto_8
    return v0

    .line 435
    .end local v2    # "keySet":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_13
    move/from16 v2, p2

    if-gez v2, :cond_15

    .line 436
    const-string v5, "immediately write DM config"

    invoke-static {v10, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 437
    invoke-virtual {v11}, Landroid/content/ContentValues;->size()I

    move-result v5

    if-eqz v5, :cond_14

    .line 438
    const-string v5, "content://com.samsung.rcs.dmconfigurationprovider/omadm/"

    invoke-static {v5}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    invoke-direct {v1, v5, v11}, Lcom/sec/internal/ims/config/DmConfigModule;->insertData(Landroid/net/Uri;Landroid/content/ContentValues;)V

    .line 440
    :cond_14
    invoke-virtual {v14}, Landroid/content/ContentValues;->size()I

    move-result v5

    if-eqz v5, :cond_17

    .line 441
    sget-object v5, Lcom/sec/ims/settings/NvConfiguration;->URI:Landroid/net/Uri;

    invoke-direct {v1, v5, v14}, Lcom/sec/internal/ims/config/DmConfigModule;->insertData(Landroid/net/Uri;Landroid/content/ContentValues;)V

    goto :goto_9

    .line 444
    :cond_15
    invoke-virtual {v11}, Landroid/content/ContentValues;->size()I

    move-result v5

    if-eqz v5, :cond_16

    .line 445
    iget-object v5, v1, Lcom/sec/internal/ims/config/DmConfigModule;->mDmContentValues:Lcom/sec/internal/ims/config/DmContentValues;

    const/4 v6, 0x0

    invoke-virtual {v5, v2, v6, v11}, Lcom/sec/internal/ims/config/DmContentValues;->addConfigData(IILandroid/content/ContentValues;)V

    .line 448
    :cond_16
    invoke-virtual {v14}, Landroid/content/ContentValues;->size()I

    move-result v5

    if-eqz v5, :cond_17

    .line 449
    iget-object v5, v1, Lcom/sec/internal/ims/config/DmConfigModule;->mDmContentValues:Lcom/sec/internal/ims/config/DmContentValues;

    invoke-virtual {v5, v2, v0, v14}, Lcom/sec/internal/ims/config/DmContentValues;->addConfigData(IILandroid/content/ContentValues;)V

    .line 454
    :cond_17
    :goto_9
    invoke-virtual {v15}, Landroid/content/ContentValues;->size()I

    move-result v5

    if-lez v5, :cond_18

    .line 455
    iget-object v5, v1, Lcom/sec/internal/ims/config/DmConfigModule;->mContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    sget-object v6, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->CONTENT_URI:Landroid/net/Uri;

    const/4 v7, 0x0

    invoke-virtual {v5, v6, v15, v7, v7}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 459
    :cond_18
    return v0
.end method
