.class public Lcom/sec/internal/ims/settings/RcsPolicySettings;
.super Ljava/lang/Object;
.source "RcsPolicySettings.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicy;,
        Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;
    }
.end annotation


# static fields
.field private static DEFAULT_POLICY:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType; = null

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final RCS_AS_POLICY:Ljava/lang/String; = "rcs_as_policy"


# instance fields
.field private mContext:Landroid/content/Context;

.field private mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

.field private mPhoneId:I

.field private mRcsPolicy:Lcom/google/gson/JsonElement;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 49
    const-class v0, Lcom/sec/internal/ims/settings/RcsPolicySettings;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/settings/RcsPolicySettings;->LOG_TAG:Ljava/lang/String;

    .line 369
    sget-object v0, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->DEFAULT_RCS:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    sput-object v0, Lcom/sec/internal/ims/settings/RcsPolicySettings;->DEFAULT_POLICY:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "phoneId"    # I

    .line 371
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/settings/RcsPolicySettings;->mContext:Landroid/content/Context;

    .line 365
    sget-object v0, Lcom/google/gson/JsonNull;->INSTANCE:Lcom/google/gson/JsonNull;

    iput-object v0, p0, Lcom/sec/internal/ims/settings/RcsPolicySettings;->mRcsPolicy:Lcom/google/gson/JsonElement;

    .line 366
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/settings/RcsPolicySettings;->mPhoneId:I

    .line 372
    iput-object p1, p0, Lcom/sec/internal/ims/settings/RcsPolicySettings;->mContext:Landroid/content/Context;

    .line 373
    iput p2, p0, Lcom/sec/internal/ims/settings/RcsPolicySettings;->mPhoneId:I

    .line 374
    new-instance v1, Lcom/sec/internal/ims/util/SimpleEventLog;

    sget-object v2, Lcom/sec/internal/ims/settings/RcsPolicySettings;->LOG_TAG:Ljava/lang/String;

    const/16 v3, 0x12c

    invoke-direct {v1, p1, v2, v3}, Lcom/sec/internal/ims/util/SimpleEventLog;-><init>(Landroid/content/Context;Ljava/lang/String;I)V

    iput-object v1, p0, Lcom/sec/internal/ims/settings/RcsPolicySettings;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    .line 375
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/settings/RcsPolicySettings;->load(Z)Z

    .line 376
    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 48
    sget-object v0, Lcom/sec/internal/ims/settings/RcsPolicySettings;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public load(Z)Z
    .locals 22
    .param p1, "forceReload"    # Z

    .line 379
    move-object/from16 v1, p0

    iget v0, v1, Lcom/sec/internal/ims/settings/RcsPolicySettings;->mPhoneId:I

    .line 380
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    iget v2, v1, Lcom/sec/internal/ims/settings/RcsPolicySettings;->mPhoneId:I

    iget-object v3, v1, Lcom/sec/internal/ims/settings/RcsPolicySettings;->mContext:Landroid/content/Context;

    invoke-static {v0, v2, v3}, Lcom/sec/internal/ims/im/strategy/MnoStrategyCreator;->getPolicyType(Lcom/sec/internal/ims/util/Mno;ILandroid/content/Context;)Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    move-result-object v2

    .line 381
    .local v2, "newPolicyType":Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;
    invoke-virtual {v2}, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->getTypeName()Ljava/lang/String;

    move-result-object v3

    .line 382
    .local v3, "newPolicyTypeName":Ljava/lang/String;
    iget-object v0, v1, Lcom/sec/internal/ims/settings/RcsPolicySettings;->mRcsPolicy:Lcom/google/gson/JsonElement;

    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->isJsonNull()Z

    move-result v0

    const-string/jumbo v4, "policy_name"

    if-eqz v0, :cond_0

    .line 383
    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, v1, Lcom/sec/internal/ims/settings/RcsPolicySettings;->mRcsPolicy:Lcom/google/gson/JsonElement;

    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v0

    invoke-virtual {v0, v4}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v0

    .line 385
    .local v0, "currentPolicyName":Ljava/lang/String;
    :goto_0
    invoke-static {v0, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_1

    if-nez p1, :cond_1

    .line 386
    iget-object v4, v1, Lcom/sec/internal/ims/settings/RcsPolicySettings;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    iget v5, v1, Lcom/sec/internal/ims/settings/RcsPolicySettings;->mPhoneId:I

    const-string/jumbo v7, "policy not changed skip reloading"

    invoke-virtual {v4, v5, v7}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 387
    return v6

    .line 389
    :cond_1
    move-object v5, v3

    .line 394
    .end local v0    # "currentPolicyName":Ljava/lang/String;
    .local v5, "currentPolicyName":Ljava/lang/String;
    iget-object v0, v1, Lcom/sec/internal/ims/settings/RcsPolicySettings;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    iget v7, v1, Lcom/sec/internal/ims/settings/RcsPolicySettings;->mPhoneId:I

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "load from rcspolicy.json "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v7, v8}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 397
    :try_start_0
    iget-object v0, v1, Lcom/sec/internal/ims/settings/RcsPolicySettings;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v7, 0x7f050006

    invoke-virtual {v0, v7}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2

    move-object v7, v0

    .line 398
    .local v7, "inputStream":Ljava/io/InputStream;
    :try_start_1
    new-instance v0, Lcom/google/gson/JsonParser;

    invoke-direct {v0}, Lcom/google/gson/JsonParser;-><init>()V

    .line 399
    .local v0, "parser":Lcom/google/gson/JsonParser;
    new-instance v8, Lcom/google/gson/stream/JsonReader;

    new-instance v9, Ljava/io/BufferedReader;

    new-instance v10, Ljava/io/InputStreamReader;

    invoke-direct {v10, v7}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v9, v10}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    invoke-direct {v8, v9}, Lcom/google/gson/stream/JsonReader;-><init>(Ljava/io/Reader;)V

    .line 400
    .local v8, "reader":Lcom/google/gson/stream/JsonReader;
    invoke-virtual {v0, v8}, Lcom/google/gson/JsonParser;->parse(Lcom/google/gson/stream/JsonReader;)Lcom/google/gson/JsonElement;

    move-result-object v9

    .line 401
    .local v9, "element":Lcom/google/gson/JsonElement;
    invoke-virtual {v8}, Lcom/google/gson/stream/JsonReader;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 402
    .end local v0    # "parser":Lcom/google/gson/JsonParser;
    .end local v8    # "reader":Lcom/google/gson/stream/JsonReader;
    if-eqz v7, :cond_2

    :try_start_2
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    .end local v7    # "inputStream":Ljava/io/InputStream;
    .end local v9    # "element":Lcom/google/gson/JsonElement;
    :catch_0
    move-exception v0

    move-object/from16 v20, v2

    move-object/from16 v17, v3

    goto/16 :goto_9

    .line 405
    .restart local v9    # "element":Lcom/google/gson/JsonElement;
    :cond_2
    :goto_1
    nop

    .line 407
    invoke-virtual {v9}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v0

    .line 408
    .local v0, "object":Lcom/google/gson/JsonObject;
    const-string v7, "default_rcs_policy"

    invoke-virtual {v0, v7}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v7

    .line 409
    .local v7, "defaultRcsElement":Lcom/google/gson/JsonElement;
    const-string v8, "default_up_policy"

    invoke-virtual {v0, v8}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v8

    .line 410
    .local v8, "defaultUpElement":Lcom/google/gson/JsonElement;
    invoke-virtual {v7}, Lcom/google/gson/JsonElement;->isJsonNull()Z

    move-result v10

    if-nez v10, :cond_e

    invoke-virtual {v8}, Lcom/google/gson/JsonElement;->isJsonNull()Z

    move-result v10

    if-eqz v10, :cond_3

    move-object/from16 v16, v0

    move-object/from16 v20, v2

    move-object/from16 v17, v3

    move-object/from16 v18, v7

    goto/16 :goto_7

    .line 415
    :cond_3
    move-object v6, v7

    .line 416
    .local v6, "parentPolicy":Lcom/google/gson/JsonElement;
    const-string v10, "default_rcs_policy"

    .line 417
    .local v10, "defaultRcsPolicyTag":Ljava/lang/String;
    invoke-static {v5}, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->fromString(Ljava/lang/String;)Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    move-result-object v11

    invoke-virtual {v11}, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->isUp()Z

    move-result v11

    if-eqz v11, :cond_4

    .line 418
    move-object v6, v8

    .line 419
    const-string v10, "default_up_policy"

    .line 422
    :cond_4
    const-string/jumbo v11, "rcs_policy"

    invoke-virtual {v0, v11}, Lcom/google/gson/JsonObject;->getAsJsonArray(Ljava/lang/String;)Lcom/google/gson/JsonArray;

    move-result-object v11

    .line 423
    .local v11, "imstrategyArray":Lcom/google/gson/JsonArray;
    sget-object v12, Lcom/google/gson/JsonNull;->INSTANCE:Lcom/google/gson/JsonNull;

    .line 425
    .local v12, "currentPolicy":Lcom/google/gson/JsonElement;
    invoke-virtual {v11}, Lcom/google/gson/JsonArray;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_2
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_6

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/google/gson/JsonElement;

    .line 426
    .local v14, "elem":Lcom/google/gson/JsonElement;
    invoke-virtual {v14}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v15

    invoke-virtual {v15, v4}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v15

    invoke-virtual {v15}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v15

    .line 427
    .local v15, "policyName":Ljava/lang/String;
    invoke-static {v5, v15}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v16

    if-eqz v16, :cond_5

    .line 429
    move-object v12, v14

    .line 430
    goto :goto_3

    .line 432
    .end local v14    # "elem":Lcom/google/gson/JsonElement;
    .end local v15    # "policyName":Ljava/lang/String;
    :cond_5
    goto :goto_2

    .line 434
    :cond_6
    :goto_3
    sget-object v13, Lcom/google/gson/JsonNull;->INSTANCE:Lcom/google/gson/JsonNull;

    .line 435
    .local v13, "rcsAsPolicy":Lcom/google/gson/JsonElement;
    const-string v14, ""

    .line 436
    .local v14, "rcsAsPolicyName":Ljava/lang/String;
    sget-object v15, Lcom/google/gson/JsonNull;->INSTANCE:Lcom/google/gson/JsonNull;

    if-ne v12, v15, :cond_7

    .line 437
    iget-object v4, v1, Lcom/sec/internal/ims/settings/RcsPolicySettings;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    iget v15, v1, Lcom/sec/internal/ims/settings/RcsPolicySettings;->mPhoneId:I

    move-object/from16 v16, v0

    .end local v0    # "object":Lcom/google/gson/JsonObject;
    .local v16, "object":Lcom/google/gson/JsonObject;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v17, v3

    .end local v3    # "newPolicyTypeName":Ljava/lang/String;
    .local v17, "newPolicyTypeName":Ljava/lang/String;
    const-string v3, "No policy for "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "in rcspolicy.json"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v15, v0}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    move-object/from16 v18, v7

    goto :goto_5

    .line 438
    .end local v16    # "object":Lcom/google/gson/JsonObject;
    .end local v17    # "newPolicyTypeName":Ljava/lang/String;
    .restart local v0    # "object":Lcom/google/gson/JsonObject;
    .restart local v3    # "newPolicyTypeName":Ljava/lang/String;
    :cond_7
    move-object/from16 v16, v0

    move-object/from16 v17, v3

    .end local v0    # "object":Lcom/google/gson/JsonObject;
    .end local v3    # "newPolicyTypeName":Ljava/lang/String;
    .restart local v16    # "object":Lcom/google/gson/JsonObject;
    .restart local v17    # "newPolicyTypeName":Ljava/lang/String;
    invoke-virtual {v12}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v0

    const-string/jumbo v3, "rcs_as_policy"

    invoke-virtual {v0, v3}, Lcom/google/gson/JsonObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 440
    invoke-virtual {v12}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v0

    invoke-virtual {v0, v3}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v14

    .line 441
    iget-object v0, v1, Lcom/sec/internal/ims/settings/RcsPolicySettings;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    iget v3, v1, Lcom/sec/internal/ims/settings/RcsPolicySettings;->mPhoneId:I

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v18, v7

    .end local v7    # "defaultRcsElement":Lcom/google/gson/JsonElement;
    .local v18, "defaultRcsElement":Lcom/google/gson/JsonElement;
    const-string/jumbo v7, "use RCS AS policy "

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v3, v7}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 442
    invoke-virtual {v11}, Lcom/google/gson/JsonArray;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/gson/JsonElement;

    .line 443
    .local v3, "elem":Lcom/google/gson/JsonElement;
    invoke-virtual {v3}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v7

    invoke-virtual {v7, v4}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v7

    invoke-virtual {v7}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v7

    .line 444
    .local v7, "policyName":Ljava/lang/String;
    invoke-static {v14, v7}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v15

    if-eqz v15, :cond_8

    .line 446
    move-object v13, v3

    .line 447
    goto :goto_5

    .line 449
    .end local v3    # "elem":Lcom/google/gson/JsonElement;
    .end local v7    # "policyName":Ljava/lang/String;
    :cond_8
    goto :goto_4

    .line 438
    .end local v18    # "defaultRcsElement":Lcom/google/gson/JsonElement;
    .local v7, "defaultRcsElement":Lcom/google/gson/JsonElement;
    :cond_9
    move-object/from16 v18, v7

    .line 452
    .end local v7    # "defaultRcsElement":Lcom/google/gson/JsonElement;
    .restart local v18    # "defaultRcsElement":Lcom/google/gson/JsonElement;
    :cond_a
    :goto_5
    sget-object v0, Lcom/google/gson/JsonNull;->INSTANCE:Lcom/google/gson/JsonNull;

    if-ne v13, v0, :cond_b

    .line 453
    iget-object v0, v1, Lcom/sec/internal/ims/settings/RcsPolicySettings;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    iget v3, v1, Lcom/sec/internal/ims/settings/RcsPolicySettings;->mPhoneId:I

    const-string v4, "No rcsAsPolicy in rcspolicy.json"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 456
    :cond_b
    iget-object v0, v1, Lcom/sec/internal/ims/settings/RcsPolicySettings;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/settings/ImsAutoUpdate;

    move-result-object v0

    .line 458
    .local v0, "autoUpdate":Lcom/sec/internal/ims/settings/ImsAutoUpdate;
    invoke-virtual {v2}, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->isUp()Z

    move-result v3

    invoke-virtual {v0, v6, v3}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->getRcsDefaultPolicyUpdate(Lcom/google/gson/JsonElement;Z)Lcom/google/gson/JsonElement;

    move-result-object v3

    .line 459
    .local v3, "updatedParentPolicy":Lcom/google/gson/JsonElement;
    invoke-virtual {v0, v13, v14}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->getRcsPolicyUpdate(Lcom/google/gson/JsonElement;Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v4

    .line 460
    .local v4, "updatedAsPolicy":Lcom/google/gson/JsonElement;
    invoke-virtual {v0, v12, v5}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->getRcsPolicyUpdate(Lcom/google/gson/JsonElement;Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v7

    .line 462
    .local v7, "updatedPolicy":Lcom/google/gson/JsonElement;
    invoke-static {v7}, Lcom/sec/internal/ims/config/ImsUtil;->isValidJsonElement(Lcom/google/gson/JsonElement;)Z

    move-result v15

    if-eqz v15, :cond_d

    .line 463
    iget-object v15, v1, Lcom/sec/internal/ims/settings/RcsPolicySettings;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    move-object/from16 v19, v0

    .end local v0    # "autoUpdate":Lcom/sec/internal/ims/settings/ImsAutoUpdate;
    .local v19, "autoUpdate":Lcom/sec/internal/ims/settings/ImsAutoUpdate;
    iget v0, v1, Lcom/sec/internal/ims/settings/RcsPolicySettings;->mPhoneId:I

    move-object/from16 v20, v2

    .end local v2    # "newPolicyType":Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;
    .local v20, "newPolicyType":Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v21, v6

    .end local v6    # "parentPolicy":Lcom/google/gson/JsonElement;
    .local v21, "parentPolicy":Lcom/google/gson/JsonElement;
    const-string/jumbo v6, "policy updated: "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v15, v0, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 464
    invoke-static {v4}, Lcom/sec/internal/ims/config/ImsUtil;->isValidJsonElement(Lcom/google/gson/JsonElement;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 465
    invoke-static {v4, v7}, Lcom/sec/internal/ims/config/ImsUtil;->merge(Lcom/google/gson/JsonElement;Lcom/google/gson/JsonElement;)Lcom/google/gson/JsonElement;

    move-result-object v0

    move-object v7, v0

    .line 467
    :cond_c
    invoke-static {v3, v7}, Lcom/sec/internal/ims/config/ImsUtil;->merge(Lcom/google/gson/JsonElement;Lcom/google/gson/JsonElement;)Lcom/google/gson/JsonElement;

    move-result-object v0

    iput-object v0, v1, Lcom/sec/internal/ims/settings/RcsPolicySettings;->mRcsPolicy:Lcom/google/gson/JsonElement;

    goto :goto_6

    .line 469
    .end local v19    # "autoUpdate":Lcom/sec/internal/ims/settings/ImsAutoUpdate;
    .end local v20    # "newPolicyType":Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;
    .end local v21    # "parentPolicy":Lcom/google/gson/JsonElement;
    .restart local v0    # "autoUpdate":Lcom/sec/internal/ims/settings/ImsAutoUpdate;
    .restart local v2    # "newPolicyType":Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;
    .restart local v6    # "parentPolicy":Lcom/google/gson/JsonElement;
    :cond_d
    move-object/from16 v19, v0

    move-object/from16 v20, v2

    move-object/from16 v21, v6

    .end local v0    # "autoUpdate":Lcom/sec/internal/ims/settings/ImsAutoUpdate;
    .end local v2    # "newPolicyType":Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;
    .end local v6    # "parentPolicy":Lcom/google/gson/JsonElement;
    .restart local v19    # "autoUpdate":Lcom/sec/internal/ims/settings/ImsAutoUpdate;
    .restart local v20    # "newPolicyType":Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;
    .restart local v21    # "parentPolicy":Lcom/google/gson/JsonElement;
    iget-object v0, v1, Lcom/sec/internal/ims/settings/RcsPolicySettings;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    iget v2, v1, Lcom/sec/internal/ims/settings/RcsPolicySettings;->mPhoneId:I

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v15, "policy not valid "

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, " use updated default policy "

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v2, v6}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 471
    iput-object v3, v1, Lcom/sec/internal/ims/settings/RcsPolicySettings;->mRcsPolicy:Lcom/google/gson/JsonElement;

    .line 474
    :goto_6
    const/4 v0, 0x1

    return v0

    .line 410
    .end local v4    # "updatedAsPolicy":Lcom/google/gson/JsonElement;
    .end local v10    # "defaultRcsPolicyTag":Ljava/lang/String;
    .end local v11    # "imstrategyArray":Lcom/google/gson/JsonArray;
    .end local v12    # "currentPolicy":Lcom/google/gson/JsonElement;
    .end local v13    # "rcsAsPolicy":Lcom/google/gson/JsonElement;
    .end local v14    # "rcsAsPolicyName":Ljava/lang/String;
    .end local v16    # "object":Lcom/google/gson/JsonObject;
    .end local v17    # "newPolicyTypeName":Ljava/lang/String;
    .end local v18    # "defaultRcsElement":Lcom/google/gson/JsonElement;
    .end local v19    # "autoUpdate":Lcom/sec/internal/ims/settings/ImsAutoUpdate;
    .end local v20    # "newPolicyType":Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;
    .end local v21    # "parentPolicy":Lcom/google/gson/JsonElement;
    .local v0, "object":Lcom/google/gson/JsonObject;
    .restart local v2    # "newPolicyType":Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;
    .local v3, "newPolicyTypeName":Ljava/lang/String;
    .local v7, "defaultRcsElement":Lcom/google/gson/JsonElement;
    :cond_e
    move-object/from16 v16, v0

    move-object/from16 v20, v2

    move-object/from16 v17, v3

    move-object/from16 v18, v7

    .line 411
    .end local v0    # "object":Lcom/google/gson/JsonObject;
    .end local v2    # "newPolicyType":Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;
    .end local v3    # "newPolicyTypeName":Ljava/lang/String;
    .end local v7    # "defaultRcsElement":Lcom/google/gson/JsonElement;
    .restart local v16    # "object":Lcom/google/gson/JsonObject;
    .restart local v17    # "newPolicyTypeName":Ljava/lang/String;
    .restart local v18    # "defaultRcsElement":Lcom/google/gson/JsonElement;
    .restart local v20    # "newPolicyType":Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;
    :goto_7
    iget-object v0, v1, Lcom/sec/internal/ims/settings/RcsPolicySettings;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    iget v2, v1, Lcom/sec/internal/ims/settings/RcsPolicySettings;->mPhoneId:I

    const-string v3, "load: No default_rcs_policy or default_up_policy. load failed"

    invoke-virtual {v0, v2, v3}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 412
    return v6

    .line 397
    .end local v8    # "defaultUpElement":Lcom/google/gson/JsonElement;
    .end local v9    # "element":Lcom/google/gson/JsonElement;
    .end local v16    # "object":Lcom/google/gson/JsonObject;
    .end local v17    # "newPolicyTypeName":Ljava/lang/String;
    .end local v18    # "defaultRcsElement":Lcom/google/gson/JsonElement;
    .end local v20    # "newPolicyType":Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;
    .restart local v2    # "newPolicyType":Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;
    .restart local v3    # "newPolicyTypeName":Ljava/lang/String;
    .local v7, "inputStream":Ljava/io/InputStream;
    :catchall_0
    move-exception v0

    move-object/from16 v20, v2

    move-object/from16 v17, v3

    move-object v2, v0

    .end local v2    # "newPolicyType":Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;
    .end local v3    # "newPolicyTypeName":Ljava/lang/String;
    .end local v5    # "currentPolicyName":Ljava/lang/String;
    .end local v7    # "inputStream":Ljava/io/InputStream;
    .end local p0    # "this":Lcom/sec/internal/ims/settings/RcsPolicySettings;
    .end local p1    # "forceReload":Z
    :try_start_3
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 402
    .restart local v5    # "currentPolicyName":Ljava/lang/String;
    .restart local v7    # "inputStream":Ljava/io/InputStream;
    .restart local v17    # "newPolicyTypeName":Ljava/lang/String;
    .restart local v20    # "newPolicyType":Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;
    .restart local p0    # "this":Lcom/sec/internal/ims/settings/RcsPolicySettings;
    .restart local p1    # "forceReload":Z
    :catchall_1
    move-exception v0

    move-object v3, v0

    if-eqz v7, :cond_f

    :try_start_4
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_8

    :catchall_2
    move-exception v0

    move-object v4, v0

    :try_start_5
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v5    # "currentPolicyName":Ljava/lang/String;
    .end local v17    # "newPolicyTypeName":Ljava/lang/String;
    .end local v20    # "newPolicyType":Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;
    .end local p0    # "this":Lcom/sec/internal/ims/settings/RcsPolicySettings;
    .end local p1    # "forceReload":Z
    :cond_f
    :goto_8
    throw v3
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1

    .end local v7    # "inputStream":Ljava/io/InputStream;
    .restart local v5    # "currentPolicyName":Ljava/lang/String;
    .restart local v17    # "newPolicyTypeName":Ljava/lang/String;
    .restart local v20    # "newPolicyType":Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;
    .restart local p0    # "this":Lcom/sec/internal/ims/settings/RcsPolicySettings;
    .restart local p1    # "forceReload":Z
    :catch_1
    move-exception v0

    goto :goto_9

    .end local v17    # "newPolicyTypeName":Ljava/lang/String;
    .end local v20    # "newPolicyType":Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;
    .restart local v2    # "newPolicyType":Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;
    .restart local v3    # "newPolicyTypeName":Ljava/lang/String;
    :catch_2
    move-exception v0

    move-object/from16 v20, v2

    move-object/from16 v17, v3

    .line 403
    .end local v2    # "newPolicyType":Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;
    .end local v3    # "newPolicyTypeName":Ljava/lang/String;
    .local v0, "e":Ljava/io/IOException;
    .restart local v17    # "newPolicyTypeName":Ljava/lang/String;
    .restart local v20    # "newPolicyType":Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;
    :goto_9
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 404
    return v6
.end method

.method public readBool(Ljava/lang/String;)Z
    .locals 5
    .param p1, "name"    # Ljava/lang/String;

    .line 479
    const/4 v0, 0x0

    .line 480
    .local v0, "ret":Z
    iget-object v1, p0, Lcom/sec/internal/ims/settings/RcsPolicySettings;->mRcsPolicy:Lcom/google/gson/JsonElement;

    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v1

    .line 481
    .local v1, "policy":Lcom/google/gson/JsonObject;
    invoke-virtual {v1, p1}, Lcom/google/gson/JsonObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 482
    invoke-virtual {v1, p1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v2

    invoke-virtual {v2}, Lcom/google/gson/JsonElement;->getAsBoolean()Z

    move-result v0

    .line 488
    sget-object v2, Lcom/sec/internal/ims/settings/RcsPolicySettings;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "readBool:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 489
    return v0

    .line 484
    :cond_0
    sget-object v2, Lcom/sec/internal/ims/settings/RcsPolicySettings;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "readBool: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "not exist"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 485
    return v0
.end method

.method public readInt(Ljava/lang/String;)I
    .locals 5
    .param p1, "name"    # Ljava/lang/String;

    .line 493
    const/4 v0, 0x0

    .line 494
    .local v0, "ret":I
    iget-object v1, p0, Lcom/sec/internal/ims/settings/RcsPolicySettings;->mRcsPolicy:Lcom/google/gson/JsonElement;

    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v1

    .line 495
    .local v1, "policy":Lcom/google/gson/JsonObject;
    invoke-virtual {v1, p1}, Lcom/google/gson/JsonObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 496
    invoke-virtual {v1, p1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v2

    invoke-virtual {v2}, Lcom/google/gson/JsonElement;->getAsInt()I

    move-result v0

    .line 502
    sget-object v2, Lcom/sec/internal/ims/settings/RcsPolicySettings;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "readInt:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 503
    return v0

    .line 498
    :cond_0
    sget-object v2, Lcom/sec/internal/ims/settings/RcsPolicySettings;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "readInt: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "not exist"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 499
    return v0
.end method

.method public readString(Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .param p1, "name"    # Ljava/lang/String;

    .line 507
    const-string v0, ""

    .line 508
    .local v0, "ret":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/settings/RcsPolicySettings;->mRcsPolicy:Lcom/google/gson/JsonElement;

    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v1

    .line 509
    .local v1, "policy":Lcom/google/gson/JsonObject;
    invoke-virtual {v1, p1}, Lcom/google/gson/JsonObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 510
    invoke-virtual {v1, p1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v2

    invoke-virtual {v2}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v0

    .line 516
    sget-object v2, Lcom/sec/internal/ims/settings/RcsPolicySettings;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "readString:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 517
    return-object v0

    .line 512
    :cond_0
    sget-object v2, Lcom/sec/internal/ims/settings/RcsPolicySettings;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "readString: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "not exist"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 513
    return-object v0
.end method
