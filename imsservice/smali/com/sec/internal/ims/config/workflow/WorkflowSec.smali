.class public Lcom/sec/internal/ims/config/workflow/WorkflowSec;
.super Lcom/sec/internal/ims/config/workflow/WorkflowUpBase;
.source "WorkflowSec.java"


# static fields
.field protected static final AUTH_HIDDEN_TRY_MAX_COUNT:I = 0x3

.field protected static final AUTH_TRY_MAX_COUNT:I = 0x1

.field protected static final INTENT_EXTRA_CAUSE:Ljava/lang/String; = "CAUSE"

.field protected static final INTENT_LTE_REJECT:Ljava/lang/String; = "android.intent.action.LTE_REJECT"

.field protected static final INTENT_REGIST_REJECT:Ljava/lang/String; = "com.android.server.status.regist_reject"

.field protected static final INTERNALERR_RETRY_MAX_COUNT:I = 0x1

.field protected static final INTERNAL_503_ERR_RETRY_MAX_COUNT:I = 0x1

.field protected static final INTERNAL_511_ERR_RETRY_MAX_COUNT:I = 0x1

.field protected static final LOG_TAG:Ljava/lang/String;

.field protected static final OTP_SMS_BINARY_TYPE:Ljava/lang/String; = "binary"

.field protected static final OTP_SMS_TEXT_TYPE:Ljava/lang/String; = "text"

.field protected static final OTP_SMS_TIME_OUT:I = 0x2bc

.field protected static final RESET_RETRY_MAX_COUNT:I = 0x3

.field private static final RETRY_INTERVAL:[I

.field private static final RETRY_INTERVAL_DAILY:I = 0x15180

.field protected static final STORAGE_STATE_READY:I = 0x1


# instance fields
.field private isRetry:Z

.field private mAuthHiddenTryCount:I

.field private mAuthTryCount:I

.field protected mHttpResponse:I

.field private mIntentReceiver:Landroid/content/BroadcastReceiver;

.field private mNewVersion:I

.field private mOldVersion:I

.field private mResetRetryCount:I

.field private mTrialCount:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 53
    const-class v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    .line 55
    const/4 v0, 0x5

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->RETRY_INTERVAL:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x4b0
        0xe10
        0x1c20
        0x3840
        0x7080
    .end array-data
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;Landroid/os/Handler;Lcom/sec/internal/ims/util/Mno;I)V
    .locals 15
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "handler"    # Landroid/os/Handler;
    .param p4, "mno"    # Lcom/sec/internal/ims/util/Mno;
    .param p5, "phoneId"    # I

    .line 103
    move-object v11, p0

    move-object/from16 v12, p2

    move-object/from16 v13, p3

    new-instance v5, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterPrimaryDeviceSec;

    move/from16 v14, p5

    invoke-direct {v5, v12, v13, v14}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterPrimaryDeviceSec;-><init>(Landroid/content/Context;Landroid/os/Handler;I)V

    new-instance v6, Lcom/sec/internal/ims/config/adapters/StorageAdapter;

    invoke-direct {v6}, Lcom/sec/internal/ims/config/adapters/StorageAdapter;-><init>()V

    new-instance v7, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;

    invoke-direct {v7}, Lcom/sec/internal/ims/config/adapters/HttpAdapterSec;-><init>()V

    new-instance v8, Lcom/sec/internal/ims/config/adapters/XmlParserAdapter;

    invoke-direct {v8}, Lcom/sec/internal/ims/config/adapters/XmlParserAdapter;-><init>()V

    new-instance v9, Lcom/sec/internal/ims/config/adapters/DialogAdapter;

    invoke-direct {v9, v12, v13}, Lcom/sec/internal/ims/config/adapters/DialogAdapter;-><init>(Landroid/content/Context;Landroid/os/Handler;)V

    move-object v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move/from16 v10, p5

    invoke-direct/range {v0 .. v10}, Lcom/sec/internal/ims/config/workflow/WorkflowUpBase;-><init>(Landroid/os/Looper;Landroid/content/Context;Landroid/os/Handler;Lcom/sec/internal/ims/util/Mno;Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;Lcom/sec/internal/ims/config/interfaces/IXmlParserAdapter;Lcom/sec/internal/ims/config/interfaces/IDialogAdapter;I)V

    .line 71
    const/4 v0, 0x0

    iput v0, v11, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mOldVersion:I

    .line 72
    iput v0, v11, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mNewVersion:I

    .line 73
    iput v0, v11, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mHttpResponse:I

    .line 74
    iput v0, v11, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mAuthTryCount:I

    .line 75
    iput v0, v11, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mAuthHiddenTryCount:I

    .line 76
    iput v0, v11, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mResetRetryCount:I

    .line 81
    new-instance v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$1;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/config/workflow/WorkflowSec$1;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowSec;)V

    iput-object v0, v11, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    .line 107
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 108
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v1, "com.android.server.status.regist_reject"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 109
    const-string v1, "android.intent.action.LTE_REJECT"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 110
    iget-object v1, v11, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mContext:Landroid/content/Context;

    iget-object v2, v11, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 111
    return-void
.end method

.method static synthetic access$000(Lcom/sec/internal/ims/config/workflow/WorkflowSec;Ljava/lang/String;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowSec;
    .param p1, "x1"    # Ljava/lang/String;

    .line 52
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->needToProcessRejectCode(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method static synthetic access$102(Lcom/sec/internal/ims/config/workflow/WorkflowSec;I)I
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowSec;
    .param p1, "x1"    # I

    .line 52
    iput p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mResetRetryCount:I

    return p1
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/config/workflow/WorkflowSec;Ljava/lang/Boolean;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowSec;
    .param p1, "x1"    # Ljava/lang/Boolean;

    .line 52
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->resetAutoConfigInfo(Ljava/lang/Boolean;)V

    return-void
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/config/workflow/WorkflowSec;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    .line 52
    iget v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mAuthTryCount:I

    return v0
.end method

.method static synthetic access$308(Lcom/sec/internal/ims/config/workflow/WorkflowSec;)I
    .locals 2
    .param p0, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    .line 52
    iget v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mAuthTryCount:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mAuthTryCount:I

    return v0
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/config/workflow/WorkflowSec;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    .line 52
    iget v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mAuthHiddenTryCount:I

    return v0
.end method

.method static synthetic access$408(Lcom/sec/internal/ims/config/workflow/WorkflowSec;)I
    .locals 2
    .param p0, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    .line 52
    iget v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mAuthHiddenTryCount:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mAuthHiddenTryCount:I

    return v0
.end method

.method static synthetic access$500(Lcom/sec/internal/ims/config/workflow/WorkflowSec;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowSec;
    .param p1, "x1"    # I

    .line 52
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->setInfoLastErrorCode(I)V

    return-void
.end method

.method private getTrialInterval()I
    .locals 3

    .line 259
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mTrialCount="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mTrialCount:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 260
    iget v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mTrialCount:I

    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->RETRY_INTERVAL:[I

    array-length v2, v1

    if-ge v0, v2, :cond_0

    .line 261
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->isRetry:Z

    .line 262
    aget v0, v1, v0

    return v0

    .line 264
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Trial Count is bigger than retry count. So retry once a day"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 265
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->isRetry:Z

    .line 266
    const/4 v0, -0x1

    return v0
.end method

.method private needToProcessRejectCode(Ljava/lang/String;)Z
    .locals 3
    .param p1, "rejectCodeString"    # Ljava/lang/String;

    .line 219
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "rejectCode: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 220
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 221
    return v0

    .line 224
    :cond_0
    const/4 v1, 0x0

    .line 226
    .local v1, "rejectCode":I
    :try_start_0
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    move v1, v2

    .line 229
    goto :goto_0

    .line 227
    :catch_0
    move-exception v2

    .line 228
    .local v2, "e":Ljava/lang/NumberFormatException;
    invoke-virtual {v2}, Ljava/lang/NumberFormatException;->printStackTrace()V

    .line 231
    .end local v2    # "e":Ljava/lang/NumberFormatException;
    :goto_0
    const/4 v2, 0x2

    if-eq v1, v2, :cond_2

    const/4 v2, 0x3

    if-eq v1, v2, :cond_2

    const/4 v2, 0x6

    if-eq v1, v2, :cond_2

    const/16 v2, 0x8

    if-ne v1, v2, :cond_1

    goto :goto_1

    .line 234
    :cond_1
    return v0

    .line 232
    :cond_2
    :goto_1
    const/4 v0, 0x1

    return v0
.end method

.method private resetAutoConfigInfo(Ljava/lang/Boolean;)V
    .locals 2
    .param p1, "isNeedSetVersion"    # Ljava/lang/Boolean;

    .line 238
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "resetAutoConfigInfo"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 239
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 240
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_TEMPORARY:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->setVersion(I)V

    .line 242
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_TEMPORARY:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/config/SharedInfo;->setRcsState(Ljava/lang/String;)V

    .line 243
    const-string v0, ""

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->setRcsDisabledState(Ljava/lang/String;)V

    .line 244
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_TEMPORARY:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->setValidity(I)V

    .line 245
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->cancelValidityTimer()V

    .line 246
    const-wide/16 v0, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->setNextAutoconfigTime(J)V

    .line 248
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mModuleHandler:Landroid/os/Handler;

    if-eqz v0, :cond_1

    .line 249
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mModuleHandler:Landroid/os/Handler;

    check-cast v0, Lcom/sec/internal/ims/config/ConfigModule;

    iget v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mPhoneId:I

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsConfig(I)Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->setAcsCompleteStatus(Z)V

    .line 250
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mModuleHandler:Landroid/os/Handler;

    check-cast v0, Lcom/sec/internal/ims/config/ConfigModule;

    iget v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mPhoneId:I

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsConfig(I)Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->setForceAcs(Z)V

    .line 252
    :cond_1
    return-void
.end method

.method private retryExpBackoff()V
    .locals 6

    .line 271
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->getRcsDisabledState()I

    move-result v0

    .line 272
    .local v0, "rcsDisabledState":I
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_TEMPORARY:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v1

    if-eq v0, v1, :cond_0

    .line 273
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->getVersion()I

    move-result v1

    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_TEMPORARY:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v2

    if-ne v1, v2, :cond_3

    .line 274
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "retryExpBackoff: rcsDisabledState: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " ,Currnet version: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 275
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->getVersion()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 274
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 276
    invoke-direct {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->getTrialInterval()I

    move-result v1

    .line 277
    .local v1, "interval":I
    iget v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mLastErrorCode:I

    const/16 v3, 0x193

    if-ne v2, v3, :cond_1

    .line 278
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    const-string v3, "mLastErrorCode is 403, No retry"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 279
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->isRetry:Z

    .line 280
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->cancelValidityTimer()V

    goto/16 :goto_0

    .line 281
    :cond_1
    const v2, 0x13020500

    if-gez v1, :cond_2

    .line 283
    sget-object v3, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v4, "retryExpBackoff: Once a day"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 284
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mPhoneId:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ",RID"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 285
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ": retryExpBackoff: Once a day"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->addEventLog(Ljava/lang/String;)V

    .line 286
    const v2, 0x15180

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->setValidityTimer(I)V

    .line 287
    const-wide/32 v2, 0x15180

    invoke-virtual {p0, v2, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->setNextAutoconfigTime(J)V

    goto :goto_0

    .line 290
    :cond_2
    sget-object v3, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "retryExpBackoff: interval: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo v5, "sec"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 291
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mPhoneId:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ",RBOI:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 292
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ": retryExpBackoff: interval: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->addEventLog(Ljava/lang/String;)V

    .line 293
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->setValidityTimer(I)V

    .line 294
    int-to-long v2, v1

    invoke-virtual {p0, v2, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->setNextAutoconfigTime(J)V

    .line 295
    iget v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mTrialCount:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mTrialCount:I

    .line 298
    .end local v1    # "interval":I
    :cond_3
    :goto_0
    return-void
.end method

.method private setInfoLastErrorCode(I)V
    .locals 3
    .param p1, "errorCode"    # I

    .line 255
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "info/last_error_code"

    invoke-interface {v0, v2, v1}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->write(Ljava/lang/String;Ljava/lang/String;)Z

    .line 256
    return-void
.end method


# virtual methods
.method public cleanup()V
    .locals 2

    .line 696
    invoke-super {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowUpBase;->cleanup()V

    .line 697
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 698
    return-void
.end method

.method protected getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    .locals 1
    .param p1, "type"    # I

    .line 463
    packed-switch p1, :pswitch_data_0

    .line 691
    const/4 v0, 0x0

    return-object v0

    .line 674
    :pswitch_0
    new-instance v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$9;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/config/workflow/WorkflowSec$9;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowSec;)V

    return-object v0

    .line 644
    :pswitch_1
    new-instance v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$8;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/config/workflow/WorkflowSec$8;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowSec;)V

    return-object v0

    .line 582
    :pswitch_2
    new-instance v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$5;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/config/workflow/WorkflowSec$5;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowSec;)V

    return-object v0

    .line 622
    :pswitch_3
    new-instance v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$7;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/config/workflow/WorkflowSec$7;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowSec;)V

    return-object v0

    .line 591
    :pswitch_4
    new-instance v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$6;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/config/workflow/WorkflowSec$6;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowSec;)V

    return-object v0

    .line 495
    :pswitch_5
    new-instance v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowSec;)V

    return-object v0

    .line 484
    :pswitch_6
    new-instance v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$3;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/config/workflow/WorkflowSec$3;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowSec;)V

    return-object v0

    .line 465
    :pswitch_7
    new-instance v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$2;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/config/workflow/WorkflowSec$2;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowSec;)V

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 7
    .param p1, "msg"    # Landroid/os/Message;

    .line 115
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleMessage: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 116
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->addEventLog(Ljava/lang/String;)V

    .line 117
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x3

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_6

    if-eq v0, v3, :cond_7

    const/4 v4, 0x2

    if-eq v0, v4, :cond_5

    const/4 v4, 0x5

    if-eq v0, v4, :cond_3

    const/16 v2, 0x8

    if-eq v0, v2, :cond_0

    .line 196
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "unknown message"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_1

    .line 177
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mContext:Landroid/content/Context;

    const-string v4, "connectivity"

    invoke-virtual {v0, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 179
    .local v0, "cm":Landroid/net/ConnectivityManager;
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->checkMobileConnection(Landroid/net/ConnectivityManager;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 180
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    const-string v2, "ignore auto config reset in mobile connection state"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 181
    goto/16 :goto_1

    .line 184
    :cond_1
    iget v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mResetRetryCount:I

    add-int/2addr v4, v3

    iput v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mResetRetryCount:I

    .line 185
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->getStorageState()I

    move-result v4

    if-eq v4, v3, :cond_2

    iget v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mResetRetryCount:I

    if-ge v4, v1, :cond_2

    .line 187
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    const-string v3, "StorageAdapter\'s state is idle"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 188
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->removeMessages(I)V

    .line 189
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    const-wide/16 v2, 0x2710

    invoke-virtual {p0, v1, v2, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto/16 :goto_1

    .line 191
    :cond_2
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->resetAutoConfigInfo(Ljava/lang/Boolean;)V

    .line 193
    goto/16 :goto_1

    .line 165
    .end local v0    # "cm":Landroid/net/ConnectivityManager;
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mContext:Landroid/content/Context;

    iget v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mPhoneId:I

    const-string v4, "defaultmsgappinuse"

    invoke-static {v0, v4, v1}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v3, :cond_4

    .line 167
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "sms default application is changed to samsung"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->resetAutoConfigInfo(Ljava/lang/Boolean;)V

    .line 169
    iget v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mPhoneId:I

    sget-object v1, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;->CHANGE_MSG_APP:Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->setAcsTryReason(ILcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;)V

    goto/16 :goto_1

    .line 171
    :cond_4
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "sms default application is changed to non-samsung"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 172
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_RCS_BY_USER:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->setOpMode(Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;Ljava/util/Map;)V

    .line 174
    goto/16 :goto_1

    .line 160
    :cond_5
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    const-string v1, "clear storage"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 161
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->clearStorage()V

    .line 162
    goto/16 :goto_1

    .line 119
    :cond_6
    iput-boolean v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mStartForce:Z

    .line 122
    :cond_7
    iget-boolean v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->sIsConfigOngoing:Z

    if-eqz v0, :cond_8

    .line 123
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    const-string v1, "AutoConfig: ongoing"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 124
    goto/16 :goto_1

    .line 126
    :cond_8
    iput-boolean v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->sIsConfigOngoing:Z

    .line 127
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    const-string v4, "AutoConfig: start"

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 128
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mModuleHandler:Landroid/os/Handler;

    iget v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mPhoneId:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v1, v4}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    .line 130
    iput v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mAuthTryCount:I

    .line 131
    iput v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mAuthHiddenTryCount:I

    .line 132
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/config/SharedInfo;->setInternalErrRetryCount(I)V

    .line 133
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/config/SharedInfo;->setInternal503ErrRetryCount(I)V

    .line 134
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/config/SharedInfo;->setInternal511ErrRetryCount(I)V

    .line 136
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mPowerController:Lcom/sec/internal/ims/config/PowerController;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/PowerController;->lock()V

    .line 137
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->getVersion()I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mOldVersion:I

    .line 138
    iget v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mPhoneId:I

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->needScheduleAutoconfig(I)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 139
    iget v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mOldVersion:I

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->scheduleAutoconfig(I)V

    .line 141
    :cond_9
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->getVersion()I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mNewVersion:I

    .line 142
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "oldVersion: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mOldVersion:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " newVersion: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mNewVersion:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 143
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    const-string v4, "AutoConfig: finish"

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 144
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->getRcsDisabledState()I

    move-result v0

    .line 145
    .local v0, "rcsDisabledState":I
    iget v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mOldVersion:I

    if-ltz v4, :cond_c

    sget-object v4, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->NONE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v4}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v4

    if-eq v0, v4, :cond_a

    sget-object v4, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_TEMPORARY:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    .line 146
    invoke-virtual {v4}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v4

    if-ne v0, v4, :cond_c

    .line 147
    :cond_a
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    const/16 v5, 0x34

    iget v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mNewVersion:I

    if-lez v6, :cond_b

    move v6, v3

    goto :goto_0

    :cond_b
    move v6, v2

    :goto_0
    invoke-interface {v4, v5, v6}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->notifyAutoConfigurationListener(IZ)V

    .line 150
    :cond_c
    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->setCompleted(Z)V

    .line 151
    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mModuleHandler:Landroid/os/Handler;

    iget v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mOldVersion:I

    iget v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mNewVersion:I

    iget v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mPhoneId:I

    .line 153
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 151
    invoke-virtual {p0, v1, v4, v5, v6}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 154
    iput-boolean v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mStartForce:Z

    .line 155
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mPowerController:Lcom/sec/internal/ims/config/PowerController;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/PowerController;->release()V

    .line 156
    iput-boolean v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->sIsConfigOngoing:Z

    .line 157
    nop

    .line 198
    .end local v0    # "rcsDisabledState":I
    :goto_1
    return-void
.end method

.method protected handleResponse(Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    .locals 10
    .param p1, "current"    # Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    .param p2, "errorCode"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/config/exception/InvalidHeaderException;,
            Lcom/sec/internal/ims/config/exception/UnknownStatusException;
        }
    .end annotation

    .line 351
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleResponse: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 352
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->addEventLog(Ljava/lang/String;)V

    .line 355
    iput p2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mLastErrorCode:I

    .line 356
    const/4 v0, 0x3

    const/16 v1, 0x1ff

    const-string v2, ""

    const/16 v3, 0x8

    const/4 v4, 0x1

    if-ne p2, v1, :cond_2

    .line 357
    instance-of v1, p1, Lcom/sec/internal/ims/config/workflow/WorkflowBase$FetchHttp;

    if-eqz v1, :cond_0

    .line 358
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v0

    .local v0, "next":Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    goto/16 :goto_4

    .line 360
    .end local v0    # "next":Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    :cond_0
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->setToken(Ljava/lang/String;)V

    .line 361
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/SharedInfo;->getInternal511ErrRetryCount()I

    move-result v0

    add-int/2addr v0, v4

    .line 362
    .local v0, "retry511Cnt":I
    if-gt v0, v4, :cond_1

    .line 363
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "The token is no longer valid, retry511Cnt: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 364
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/config/SharedInfo;->setInternal511ErrRetryCount(I)V

    .line 365
    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v1

    move-object v0, v1

    .local v1, "next":Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    goto :goto_0

    .line 367
    .end local v1    # "next":Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    const-string v2, "The token is no longer valid, finish"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 368
    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v0

    .line 370
    .local v0, "next":Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    :goto_0
    goto/16 :goto_4

    .line 371
    .end local v0    # "next":Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    :cond_2
    const/16 v5, 0x193

    if-ne p2, v5, :cond_7

    instance-of v5, p1, Lcom/sec/internal/ims/config/workflow/WorkflowBase$FetchHttps;

    if-eqz v5, :cond_7

    .line 372
    iget-boolean v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mMobileNetwork:Z

    if-eqz v0, :cond_3

    iget v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mHttpResponse:I

    if-eq v0, v1, :cond_3

    .line 373
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_TEMPORARY:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->setOpMode(Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;Ljava/util/Map;)V

    .line 374
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    const-string v1, "403 received. Set version to 0. Finish"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 375
    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v0

    .restart local v0    # "next":Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    goto/16 :goto_4

    .line 377
    .end local v0    # "next":Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/SharedInfo;->getHttpParams()Ljava/util/Map;

    move-result-object v0

    const-string v1, "msisdn"

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 378
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    const-string v1, "no msisdn. try to get user"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 379
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mPowerController:Lcom/sec/internal/ims/config/PowerController;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/PowerController;->release()V

    .line 380
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mDialog:Lcom/sec/internal/ims/config/interfaces/IDialogAdapter;

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    invoke-interface {v1}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getSimCountryCode()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/config/interfaces/IDialogAdapter;->getMsisdn(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 382
    .local v0, "msisdn":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mPowerController:Lcom/sec/internal/ims/config/PowerController;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/PowerController;->lock()V

    .line 383
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 384
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "user didn\'t enter msisdn finish process"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 385
    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v1

    move-object v0, v1

    .restart local v1    # "next":Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    goto :goto_1

    .line 387
    .end local v1    # "next":Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    :cond_4
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/config/SharedInfo;->setUserMsisdn(Ljava/lang/String;)V

    .line 388
    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v0

    .line 390
    .local v0, "next":Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    :goto_1
    goto/16 :goto_4

    .end local v0    # "next":Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    :cond_5
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/SharedInfo;->getUserMsisdn()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 391
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    const-string v1, "msisdn is wrong from user, try it again after 300 sec"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 393
    const/16 v0, 0x12c

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->setValidityTimer(I)V

    .line 394
    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v0

    .restart local v0    # "next":Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    goto/16 :goto_4

    .line 396
    .end local v0    # "next":Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    :cond_6
    invoke-super {p0, p1, p2}, Lcom/sec/internal/ims/config/workflow/WorkflowUpBase;->handleResponse(Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v0

    .restart local v0    # "next":Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    goto/16 :goto_4

    .line 399
    .end local v0    # "next":Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    :cond_7
    const/16 v1, 0x1f4

    if-ne p2, v1, :cond_9

    .line 400
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    const-string v1, "internal server error"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 401
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/SharedInfo;->getInternalErrRetryCount()I

    move-result v0

    add-int/2addr v0, v4

    .line 402
    .local v0, "retryCnt":I
    if-gt v0, v4, :cond_8

    .line 403
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "retryCnt: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 404
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/config/SharedInfo;->setInternalErrRetryCount(I)V

    .line 405
    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v1

    move-object v0, v1

    .restart local v1    # "next":Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    goto :goto_2

    .line 407
    .end local v1    # "next":Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    :cond_8
    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v0

    .line 409
    .local v0, "next":Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    :goto_2
    goto/16 :goto_4

    .end local v0    # "next":Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    :cond_9
    const/16 v1, 0x1f7

    if-ne p2, v1, :cond_f

    .line 410
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/SharedInfo;->getInternal503ErrRetryCount()I

    move-result v1

    add-int/2addr v1, v4

    .line 411
    .local v1, "retry503Cnt":I
    if-gt v1, v4, :cond_e

    .line 412
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "retry503Cnt: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 413
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/config/SharedInfo;->setInternal503ErrRetryCount(I)V

    .line 418
    const/4 v2, 0x0

    .line 419
    .local v2, "retryAfter":Ljava/lang/String;
    const/4 v3, 0x0

    .line 420
    .local v3, "date":Ljava/lang/String;
    const-wide/16 v4, 0x0

    .line 422
    .local v4, "retryAfterTime":J
    :try_start_0
    iget-object v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v6}, Lcom/sec/internal/ims/config/SharedInfo;->getHttpResponse()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->getHeader()Ljava/util/Map;

    move-result-object v6

    const-string v7, "Retry-After"

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    .line 423
    const/4 v7, 0x0

    invoke-interface {v6, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    move-object v2, v6

    .line 424
    const-string v6, "[0-9]+"

    invoke-virtual {v2, v6}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_a

    .line 425
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    int-to-long v4, v6

    goto :goto_3

    .line 427
    :cond_a
    iget-object v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v6}, Lcom/sec/internal/ims/config/SharedInfo;->getHttpResponse()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->getHeader()Ljava/util/Map;

    move-result-object v6

    const-string v8, "Date"

    invoke-interface {v6, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    invoke-interface {v6, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    move-object v3, v6

    .line 428
    new-instance v6, Ljava/text/SimpleDateFormat;

    const-string v7, "EEE, dd MMM yyyy HH:mm:ss ZZZZ"

    sget-object v8, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-direct {v6, v7, v8}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 430
    .local v6, "dateFormat":Ljava/text/SimpleDateFormat;
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v7

    .line 431
    .local v7, "cal":Ljava/util/Calendar;
    invoke-virtual {v6, v2}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    .line 432
    invoke-virtual {v7}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v8

    move-wide v4, v8

    .line 433
    invoke-virtual {v6, v3}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    .line 434
    invoke-virtual {v7}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v8
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    sub-long/2addr v4, v8

    .line 436
    .end local v6    # "dateFormat":Ljava/text/SimpleDateFormat;
    .end local v7    # "cal":Ljava/util/Calendar;
    :goto_3
    const-wide/16 v6, 0x0

    cmp-long v6, v4, v6

    if-gtz v6, :cond_b

    .line 437
    const-wide/16 v4, 0xa

    .line 450
    :cond_b
    nop

    .line 451
    sget-object v6, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "retry after "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v8, " sec"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 452
    const-wide/16 v6, 0x3e8

    mul-long/2addr v6, v4

    invoke-virtual {p0, v6, v7}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->sleep(J)V

    .line 453
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v0

    .line 454
    .end local v1    # "retry503Cnt":I
    .end local v2    # "retryAfter":Ljava/lang/String;
    .end local v3    # "date":Ljava/lang/String;
    .end local v4    # "retryAfterTime":J
    .restart local v0    # "next":Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    goto :goto_4

    .line 445
    .end local v0    # "next":Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    .restart local v1    # "retry503Cnt":I
    .restart local v2    # "retryAfter":Ljava/lang/String;
    .restart local v3    # "date":Ljava/lang/String;
    .restart local v4    # "retryAfterTime":J
    :catch_0
    move-exception v0

    .line 446
    .local v0, "e":Ljava/text/ParseException;
    invoke-virtual {v0}, Ljava/text/ParseException;->getMessage()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_c

    .line 447
    sget-object v6, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "retry after related header is invalid: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/text/ParseException;->getMessage()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 449
    :cond_c
    new-instance v6, Lcom/sec/internal/ims/config/exception/InvalidHeaderException;

    const-string/jumbo v7, "retry after related header is invalid"

    invoke-direct {v6, v7}, Lcom/sec/internal/ims/config/exception/InvalidHeaderException;-><init>(Ljava/lang/String;)V

    throw v6

    .line 439
    .end local v0    # "e":Ljava/text/ParseException;
    :catch_1
    move-exception v0

    .line 440
    .local v0, "e":Ljava/lang/IndexOutOfBoundsException;
    invoke-virtual {v0}, Ljava/lang/IndexOutOfBoundsException;->getMessage()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_d

    .line 441
    sget-object v6, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "retry after related header do not exist: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 442
    invoke-virtual {v0}, Ljava/lang/IndexOutOfBoundsException;->getMessage()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 441
    invoke-static {v6, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 444
    :cond_d
    new-instance v6, Lcom/sec/internal/ims/config/exception/InvalidHeaderException;

    const-string/jumbo v7, "retry after related header do not exist"

    invoke-direct {v6, v7}, Lcom/sec/internal/ims/config/exception/InvalidHeaderException;-><init>(Ljava/lang/String;)V

    throw v6

    .line 415
    .end local v0    # "e":Ljava/lang/IndexOutOfBoundsException;
    .end local v2    # "retryAfter":Ljava/lang/String;
    .end local v3    # "date":Ljava/lang/String;
    .end local v4    # "retryAfterTime":J
    :cond_e
    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v0

    return-object v0

    .line 455
    .end local v1    # "retry503Cnt":I
    :cond_f
    invoke-super {p0, p1, p2}, Lcom/sec/internal/ims/config/workflow/WorkflowUpBase;->handleResponse(Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v0

    .line 458
    .local v0, "next":Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    :goto_4
    return-object v0
.end method

.method public reInitIfNeeded()V
    .locals 4

    .line 202
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->getState()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->isReady()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 203
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    iget v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mPhoneId:I

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getIdentityByPhoneId(I)Ljava/lang/String;

    move-result-object v0

    .line 204
    .local v0, "identity":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mIdentity:Ljava/lang/String;

    invoke-static {v1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 205
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    iget v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mPhoneId:I

    const-string/jumbo v3, "reInitIfNeeded: identity changed"

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 206
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->resetStorage()V

    .line 209
    .end local v0    # "identity":Ljava/lang/String;
    :cond_0
    return-void
.end method

.method work()V
    .locals 9

    .line 302
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v1

    .line 303
    .local v1, "next":Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    const/16 v2, 0x14

    .line 305
    .local v2, "count":I
    :goto_0
    if-eqz v1, :cond_2

    if-lez v2, :cond_2

    .line 307
    const/16 v3, 0x8

    :try_start_0
    invoke-interface {v1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;->run()Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v3
    :try_end_0
    .catch Lcom/sec/internal/ims/config/exception/NoInitialDataException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Lcom/sec/internal/ims/config/exception/UnknownStatusException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Landroid/database/sqlite/SQLiteFullException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v3

    .line 337
    :goto_1
    goto/16 :goto_3

    .line 329
    :catch_0
    move-exception v3

    .line 330
    .local v3, "e":Ljava/lang/Exception;
    invoke-virtual {v3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 331
    sget-object v4, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "unknown exception occur:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 333
    :cond_0
    sget-object v4, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v5, "wait 1 sec and retry"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 334
    const-wide/16 v4, 0x3e8

    invoke-virtual {p0, v4, v5}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->sleep(J)V

    .line 335
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v1

    .line 336
    invoke-virtual {v3}, Ljava/lang/Exception;->printStackTrace()V

    goto/16 :goto_3

    .line 325
    .end local v3    # "e":Ljava/lang/Exception;
    :catch_1
    move-exception v4

    .line 326
    .local v4, "e":Landroid/database/sqlite/SQLiteFullException;
    sget-object v5, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "SQLiteFullException occur:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Landroid/database/sqlite/SQLiteFullException;->getMessage()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 327
    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v1

    .line 328
    invoke-virtual {v4}, Landroid/database/sqlite/SQLiteFullException;->printStackTrace()V

    .end local v4    # "e":Landroid/database/sqlite/SQLiteFullException;
    goto :goto_1

    .line 314
    :catch_2
    move-exception v4

    .line 315
    .local v4, "e":Lcom/sec/internal/ims/config/exception/UnknownStatusException;
    invoke-virtual {v4}, Lcom/sec/internal/ims/config/exception/UnknownStatusException;->getMessage()Ljava/lang/String;

    move-result-object v5

    .line 316
    .local v5, "message":Ljava/lang/String;
    sget-object v6, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "UnknownStatusException: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 317
    const-string v6, "body and cookie are null"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 318
    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v1

    goto :goto_2

    .line 320
    :cond_1
    sget-object v3, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v6, "wait 2 sec and retry"

    invoke-static {v3, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 321
    const-wide/16 v6, 0x7d0

    invoke-virtual {p0, v6, v7}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->sleep(J)V

    .line 322
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v1

    .line 324
    :goto_2
    invoke-virtual {v4}, Lcom/sec/internal/ims/config/exception/UnknownStatusException;->printStackTrace()V

    .end local v4    # "e":Lcom/sec/internal/ims/config/exception/UnknownStatusException;
    .end local v5    # "message":Ljava/lang/String;
    goto/16 :goto_1

    .line 308
    :catch_3
    move-exception v3

    .line 309
    .local v3, "e":Lcom/sec/internal/ims/config/exception/NoInitialDataException;
    sget-object v4, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "NoInitialDataException: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/sec/internal/ims/config/exception/NoInitialDataException;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 310
    sget-object v4, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v5, "wait 10 sec and retry"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 311
    const-wide/16 v4, 0x2710

    invoke-virtual {p0, v4, v5}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->sleep(J)V

    .line 312
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v1

    .line 313
    invoke-virtual {v3}, Lcom/sec/internal/ims/config/exception/NoInitialDataException;->printStackTrace()V

    .end local v3    # "e":Lcom/sec/internal/ims/config/exception/NoInitialDataException;
    goto/16 :goto_1

    .line 338
    :goto_3
    add-int/lit8 v2, v2, -0x1

    goto/16 :goto_0

    .line 341
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mContext:Landroid/content/Context;

    iget v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mPhoneId:I

    const/4 v4, 0x0

    const-string/jumbo v5, "rcs_support_exponential_retry_acs"

    invoke-static {v0, v3, v5, v4}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getBoolean(Landroid/content/Context;ILjava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 343
    .local v0, "isSupportExponentialRetryAcs":Ljava/lang/Boolean;
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 344
    invoke-direct {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->retryExpBackoff()V

    .line 346
    :cond_3
    return-void
.end method
