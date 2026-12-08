.class public abstract Lcom/sec/internal/ims/config/workflow/WorkflowBase;
.super Landroid/os/Handler;
.source "WorkflowBase.java"

# interfaces
.implements Lcom/sec/internal/ims/config/interfaces/IWorkflow;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/config/workflow/WorkflowBase$ReadyState;,
        Lcom/sec/internal/ims/config/workflow/WorkflowBase$IdleState;,
        Lcom/sec/internal/ims/config/workflow/WorkflowBase$State;,
        Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;,
        Lcom/sec/internal/ims/config/workflow/WorkflowBase$Finish;,
        Lcom/sec/internal/ims/config/workflow/WorkflowBase$Store;,
        Lcom/sec/internal/ims/config/workflow/WorkflowBase$FetchOtp;,
        Lcom/sec/internal/ims/config/workflow/WorkflowBase$Authorize;,
        Lcom/sec/internal/ims/config/workflow/WorkflowBase$Parse;,
        Lcom/sec/internal/ims/config/workflow/WorkflowBase$FetchHttps;,
        Lcom/sec/internal/ims/config/workflow/WorkflowBase$FetchHttp;,
        Lcom/sec/internal/ims/config/workflow/WorkflowBase$Initialize;,
        Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    }
.end annotation


# static fields
.field private static final ALGORITHM:Ljava/lang/String; = "AES"

.field protected static final AUTO_CONFIG_MAX_FLOWCOUNT:I = 0x14

.field protected static final AUTO_CONFIG_MAX_TIMEOUT:J = 0xea60L

.field protected static final AUTO_CONFIG_RETRY_INTERVAL:I = 0x12c

.field protected static final CHARSET:Ljava/lang/String; = "utf-8"

.field public static final DEFAULT_ERROR_CODE:I = 0x3db

.field protected static final HANDLE_AUTO_CONFIG_CLEAR_DB:I = 0x2

.field protected static final HANDLE_AUTO_CONFIG_DUALSIM:I = 0x6

.field protected static final HANDLE_AUTO_CONFIG_FORCE:I = 0x0

.field protected static final HANDLE_AUTO_CONFIG_LOAD_CUR_CONFIG:I = 0xb

.field protected static final HANDLE_AUTO_CONFIG_MOBILE_CONNECTION_FAILURE:I = 0x4

.field protected static final HANDLE_AUTO_CONFIG_MOBILE_CONNECTION_SUCCESSFUL:I = 0x3

.field protected static final HANDLE_AUTO_CONFIG_RESET:I = 0x8

.field protected static final HANDLE_AUTO_CONFIG_SHARED_PREFERENCE_CHANGED:I = 0xa

.field protected static final HANDLE_AUTO_CONFIG_SMS_DEFAULT_APPLICATION_CHANGED:I = 0x5

.field protected static final HANDLE_AUTO_CONFIG_START:I = 0x1

.field protected static final HANDLE_SHOW_MSISDN_DIALOG:I = 0x7

.field private static final INTENT_VALIDITY_TIMEOUT:Ljava/lang/String; = "com.sec.internal.ims.config.workflow.validity_timeout"

.field private static final LAST_RCS_PROFILE:Ljava/lang/String; = "lastRcsProfile"

.field private static final LAST_SW_VERSION:Ljava/lang/String; = "lastSwVersion"

.field private static LOG_TAG:Ljava/lang/String; = null

.field private static final LOG_TAG_BASE:Ljava/lang/String; = "WorkflowBase"

.field private static final MSISDN_KEYS_ARRAY:Ljava/lang/String; = "msisdnArray"

.field private static final MSISDN_VALUE:Ljava/lang/String; = "msisdnValue"

.field protected static final NOTIFY_AUTO_CONFIGURATION_COMPLETED:I = 0x34

.field private static final PREFERENCE_NAME:Ljava/lang/String; = "workflowbase"

.field private static final RCS_PROFILE:Ljava/lang/String; = "rcsprofile"

.field protected static final TIMESTAMP_FORMAT:Ljava/lang/String; = "EEE, dd MMM yyyy HH:mm:ss ZZZZ"

.field private static final TRANSFORMATION:Ljava/lang/String; = "AES/CBC/PKCS5Padding"

.field private static final UTF8:Ljava/lang/String; = "UTF-8"

.field private static final mAesIvBytes:[B

.field private static final mAesKeyBytes:[B

.field private static mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;


# instance fields
.field private isGlobalsettingsObserverRegisted:Z

.field protected mClientVersion:Ljava/lang/String;

.field protected final mContext:Landroid/content/Context;

.field protected final mCookieManager:Ljava/net/CookieManager;

.field protected mDialog:Lcom/sec/internal/ims/config/interfaces/IDialogAdapter;

.field protected mHttp:Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;

.field protected mHttpRedirect:Z

.field protected mIdentity:Ljava/lang/String;

.field private mIntentReceiver:Landroid/content/BroadcastReceiver;

.field protected mIsUsingcheckSetToGS:Z

.field protected mLastErrorCode:I

.field protected mLastErrorCodeNonRemote:I

.field private final mLock:Ljava/lang/Object;

.field protected final mMno:Lcom/sec/internal/ims/util/Mno;

.field protected mMobileNetwork:Z

.field protected final mModuleHandler:Landroid/os/Handler;

.field protected mNeedToStopWork:Z

.field protected mPhoneId:I

.field protected final mPowerController:Lcom/sec/internal/ims/config/PowerController;

.field protected mRcsAppList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mRcsAutoconfigSource:I

.field protected mRcsCustomServerUrl:Ljava/lang/String;

.field private final mRcsCustomServerUrlObserver:Landroid/database/ContentObserver;

.field protected mRcsProfile:Ljava/lang/String;

.field protected mRcsProvisioningVersion:Ljava/lang/String;

.field protected mRcsUPProfile:Ljava/lang/String;

.field protected mRcsVersion:Ljava/lang/String;

.field protected mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

.field private mSharedPreferences:Landroid/content/SharedPreferences;

.field protected mStartForce:Z

.field private mState:Lcom/sec/internal/ims/config/workflow/WorkflowBase$State;

.field protected mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

.field protected mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

.field private mValidityIntent:Landroid/app/PendingIntent;

.field protected final mXmlParser:Lcom/sec/internal/ims/config/interfaces/IXmlParserAdapter;

.field private msisdnKeys:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected sIsConfigOngoing:Z


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 111
    const-string v0, "WorkflowBase"

    sput-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    .line 120
    const/16 v0, 0x20

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mAesKeyBytes:[B

    .line 129
    const/16 v0, 0x10

    new-array v0, v0, [B

    fill-array-data v0, :array_1

    sput-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mAesIvBytes:[B

    .line 203
    new-instance v0, Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string v1, "Workflow"

    const/16 v2, 0xc8

    invoke-direct {v0, v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    return-void

    :array_0
    .array-data 1
        0x1t
        0x2t
        0x3t
        0x4t
        0x5t
        0x6t
        0x7t
        0x8t
        0x9t
        0x0t
        0x1t
        0x2t
        0x3t
        0x4t
        0x5t
        0x6t
        0x1t
        0x2t
        0x3t
        0x4t
        0x5t
        0x6t
        0x7t
        0x8t
        0x9t
        0x0t
        0x1t
        0x2t
        0x3t
        0x4t
        0x5t
        0x6t
    .end array-data

    :array_1
    .array-data 1
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;Landroid/os/Handler;Lcom/sec/internal/ims/util/Mno;I)V
    .locals 14
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "handler"    # Landroid/os/Handler;
    .param p4, "mno"    # Lcom/sec/internal/ims/util/Mno;
    .param p5, "phoneId"    # I

    .line 530
    move-object/from16 v11, p2

    move-object/from16 v12, p3

    new-instance v5, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterPrimaryDevice;

    move/from16 v13, p5

    invoke-direct {v5, v11, v12, v13}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterPrimaryDevice;-><init>(Landroid/content/Context;Landroid/os/Handler;I)V

    new-instance v6, Lcom/sec/internal/ims/config/adapters/StorageAdapter;

    invoke-direct {v6}, Lcom/sec/internal/ims/config/adapters/StorageAdapter;-><init>()V

    new-instance v7, Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-direct {v7}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;-><init>()V

    new-instance v8, Lcom/sec/internal/ims/config/adapters/XmlParserAdapter;

    invoke-direct {v8}, Lcom/sec/internal/ims/config/adapters/XmlParserAdapter;-><init>()V

    new-instance v9, Lcom/sec/internal/ims/config/adapters/DialogAdapter;

    invoke-direct {v9, v11, v12}, Lcom/sec/internal/ims/config/adapters/DialogAdapter;-><init>(Landroid/content/Context;Landroid/os/Handler;)V

    move-object v0, p0

    move-object v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move/from16 v10, p5

    invoke-direct/range {v0 .. v10}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;-><init>(Landroid/os/Looper;Landroid/content/Context;Landroid/os/Handler;Lcom/sec/internal/ims/util/Mno;Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;Lcom/sec/internal/ims/config/interfaces/IXmlParserAdapter;Lcom/sec/internal/ims/config/interfaces/IDialogAdapter;I)V

    .line 533
    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;Landroid/os/Handler;Lcom/sec/internal/ims/util/Mno;Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;Lcom/sec/internal/ims/config/interfaces/IXmlParserAdapter;Lcom/sec/internal/ims/config/interfaces/IDialogAdapter;I)V
    .locals 18
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "moduleHandler"    # Landroid/os/Handler;
    .param p4, "mno"    # Lcom/sec/internal/ims/util/Mno;
    .param p5, "telephonyAdapter"    # Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;
    .param p6, "storageAdapter"    # Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;
    .param p7, "httpAdapter"    # Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;
    .param p8, "xmlParserAdapter"    # Lcom/sec/internal/ims/config/interfaces/IXmlParserAdapter;
    .param p9, "dialogAdapter"    # Lcom/sec/internal/ims/config/interfaces/IDialogAdapter;
    .param p10, "phoneId"    # I

    .line 486
    move-object/from16 v0, p0

    move-object/from16 v8, p2

    move-object/from16 v9, p9

    move/from16 v10, p10

    invoke-direct/range {p0 .. p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 136
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mLock:Ljava/lang/Object;

    .line 137
    const/16 v1, 0x3db

    iput v1, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mLastErrorCode:I

    .line 138
    const/16 v1, 0xc8

    iput v1, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mLastErrorCodeNonRemote:I

    .line 173
    new-instance v1, Ljava/net/CookieManager;

    invoke-direct {v1}, Ljava/net/CookieManager;-><init>()V

    iput-object v1, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mCookieManager:Ljava/net/CookieManager;

    .line 176
    const-string v1, ""

    iput-object v1, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mRcsProfile:Ljava/lang/String;

    .line 177
    iput-object v1, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mClientVersion:Ljava/lang/String;

    .line 178
    iput-object v1, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mRcsVersion:Ljava/lang/String;

    .line 182
    const/4 v11, 0x0

    iput-boolean v11, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mStartForce:Z

    .line 183
    iput-boolean v11, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mMobileNetwork:Z

    .line 184
    iput-boolean v11, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mHttpRedirect:Z

    .line 185
    iput-boolean v11, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->sIsConfigOngoing:Z

    .line 186
    iput-boolean v11, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mIsUsingcheckSetToGS:Z

    .line 187
    const/4 v12, 0x0

    iput-object v12, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mRcsCustomServerUrl:Ljava/lang/String;

    .line 188
    iput-object v12, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mRcsUPProfile:Ljava/lang/String;

    .line 189
    iput v11, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    .line 190
    iput-boolean v11, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mNeedToStopWork:Z

    .line 191
    const/4 v1, -0x1

    iput v1, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mRcsAutoconfigSource:I

    .line 192
    iput-object v12, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mIdentity:Ljava/lang/String;

    .line 193
    iput-boolean v11, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->isGlobalsettingsObserverRegisted:Z

    .line 199
    iput-object v12, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mValidityIntent:Landroid/app/PendingIntent;

    .line 205
    new-instance v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase$1;

    invoke-direct {v1, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$1;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowBase;)V

    iput-object v1, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    .line 2197
    new-instance v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase$2;

    invoke-direct {v1, v0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$2;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowBase;Landroid/os/Handler;)V

    iput-object v1, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mRcsCustomServerUrlObserver:Landroid/database/ContentObserver;

    .line 488
    iput v10, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    .line 489
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "WorkflowBase["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    .line 490
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v2, "WorkflowBase is created"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 492
    iput-object v8, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mContext:Landroid/content/Context;

    .line 493
    move-object/from16 v13, p3

    iput-object v13, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mModuleHandler:Landroid/os/Handler;

    .line 494
    move-object/from16 v14, p5

    iput-object v14, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    .line 495
    move-object/from16 v15, p6

    iput-object v15, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    .line 496
    move-object/from16 v7, p7

    iput-object v7, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mHttp:Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;

    .line 497
    move-object/from16 v6, p8

    iput-object v6, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mXmlParser:Lcom/sec/internal/ims/config/interfaces/IXmlParserAdapter;

    .line 498
    iget-object v1, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mContext:Landroid/content/Context;

    invoke-virtual/range {p4 .. p4}, Lcom/sec/internal/ims/util/Mno;->getName()Ljava/lang/String;

    move-result-object v2

    iget v3, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/config/ImsUtil;->getRcsProfileLoaderInternalWithFeature(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mRcsProfile:Ljava/lang/String;

    .line 499
    iget-object v1, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mContext:Landroid/content/Context;

    iget v2, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    const-string v3, "6.0"

    const-string/jumbo v4, "rcs_version"

    invoke-static {v1, v2, v4, v3}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mRcsVersion:Ljava/lang/String;

    .line 501
    iget-object v1, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mContext:Landroid/content/Context;

    iget v2, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    const-string/jumbo v4, "rcs_client_version"

    invoke-static {v1, v2, v4, v3}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mClientVersion:Ljava/lang/String;

    .line 503
    iget-object v1, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mContext:Landroid/content/Context;

    iget v2, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    const-string/jumbo v3, "rcs_provisioning_version"

    const-string v4, "2.0"

    invoke-static {v1, v2, v3, v4}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mRcsProvisioningVersion:Ljava/lang/String;

    .line 505
    iget-object v1, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mContext:Landroid/content/Context;

    iget v2, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    new-array v3, v11, [Ljava/lang/String;

    const-string/jumbo v4, "rcs_app_list"

    invoke-static {v1, v2, v4, v3}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getStringArray(Landroid/content/Context;ILjava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mRcsAppList:Ljava/util/List;

    .line 507
    new-instance v5, Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v3, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mRcsProfile:Ljava/lang/String;

    iget-object v4, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mRcsVersion:Ljava/lang/String;

    iget-object v2, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mClientVersion:Ljava/lang/String;

    iget-object v1, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mRcsProvisioningVersion:Ljava/lang/String;

    iget-object v12, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mRcsAppList:Ljava/util/List;

    move-object/from16 v16, v1

    move-object v1, v5

    move-object/from16 v17, v2

    move-object/from16 v2, p2

    move-object v11, v5

    move-object/from16 v5, v17

    move-object/from16 v6, v16

    move-object v7, v12

    invoke-direct/range {v1 .. v7}, Lcom/sec/internal/ims/config/SharedInfo;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    iput-object v11, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    .line 510
    if-eqz v9, :cond_0

    .line 511
    new-instance v1, Lcom/sec/internal/ims/config/adapters/DialogAdapterConsentDecorator;

    invoke-direct {v1, v9, v10}, Lcom/sec/internal/ims/config/adapters/DialogAdapterConsentDecorator;-><init>(Lcom/sec/internal/ims/config/interfaces/IDialogAdapter;I)V

    iput-object v1, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mDialog:Lcom/sec/internal/ims/config/interfaces/IDialogAdapter;

    .line 514
    :cond_0
    iget-object v1, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mContext:Landroid/content/Context;

    const-string/jumbo v2, "workflowbase"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mSharedPreferences:Landroid/content/SharedPreferences;

    .line 516
    new-instance v1, Lcom/sec/internal/ims/config/PowerController;

    const-wide/32 v2, 0xea60

    invoke-direct {v1, v8, v2, v3}, Lcom/sec/internal/ims/config/PowerController;-><init>(Landroid/content/Context;J)V

    iput-object v1, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPowerController:Lcom/sec/internal/ims/config/PowerController;

    .line 517
    new-instance v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase$IdleState;

    const/4 v2, 0x0

    invoke-direct {v1, v0, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$IdleState;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowBase;Lcom/sec/internal/ims/config/workflow/WorkflowBase$1;)V

    iput-object v1, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mState:Lcom/sec/internal/ims/config/workflow/WorkflowBase$State;

    .line 519
    move-object/from16 v1, p4

    iput-object v1, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mMno:Lcom/sec/internal/ims/util/Mno;

    .line 521
    new-instance v2, Landroid/content/IntentFilter;

    invoke-direct {v2}, Landroid/content/IntentFilter;-><init>()V

    .line 522
    .local v2, "filter":Landroid/content/IntentFilter;
    const-string v3, "com.sec.internal.ims.config.workflow.validity_timeout"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 523
    iget-object v3, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mContext:Landroid/content/Context;

    iget-object v4, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v3, v4, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 525
    iget-object v3, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mCookieManager:Ljava/net/CookieManager;

    invoke-static {v3}, Ljava/net/CookieHandler;->setDefault(Ljava/net/CookieHandler;)V

    .line 526
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->registerGlobalSettingsObserver()V

    .line 527
    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 109
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$102(Lcom/sec/internal/ims/config/workflow/WorkflowBase;Landroid/app/PendingIntent;)Landroid/app/PendingIntent;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowBase;
    .param p1, "x1"    # Landroid/app/PendingIntent;

    .line 109
    iput-object p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mValidityIntent:Landroid/app/PendingIntent;

    return-object p1
.end method

.method static synthetic access$200()Lcom/sec/internal/ims/util/SimpleEventLog;
    .locals 1

    .line 109
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    return-object v0
.end method

.method static synthetic access$300()[B
    .locals 1

    .line 109
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mAesKeyBytes:[B

    return-object v0
.end method

.method static synthetic access$400()[B
    .locals 1

    .line 109
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mAesIvBytes:[B

    return-object v0
.end method

.method static synthetic access$600(Lcom/sec/internal/ims/config/workflow/WorkflowBase;)Ljava/lang/Object;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowBase;

    .line 109
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mLock:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$702(Lcom/sec/internal/ims/config/workflow/WorkflowBase;Lcom/sec/internal/ims/config/workflow/WorkflowBase$State;)Lcom/sec/internal/ims/config/workflow/WorkflowBase$State;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowBase;
    .param p1, "x1"    # Lcom/sec/internal/ims/config/workflow/WorkflowBase$State;

    .line 109
    iput-object p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mState:Lcom/sec/internal/ims/config/workflow/WorkflowBase$State;

    return-object p1
.end method

.method static synthetic access$900(Lcom/sec/internal/ims/config/workflow/WorkflowBase;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowBase;

    .line 109
    iget v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mRcsAutoconfigSource:I

    return v0
.end method

.method static synthetic access$902(Lcom/sec/internal/ims/config/workflow/WorkflowBase;I)I
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowBase;
    .param p1, "x1"    # I

    .line 109
    iput p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mRcsAutoconfigSource:I

    return p1
.end method

.method public static dump()V
    .locals 2

    .line 2396
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Dump of Workflow:"

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V

    .line 2397
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    invoke-static {v0}, Lcom/sec/internal/ims/util/IMSLog;->increaseIndent(Ljava/lang/String;)V

    .line 2398
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/SimpleEventLog;->dump()V

    .line 2399
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    invoke-static {v0}, Lcom/sec/internal/ims/util/IMSLog;->decreaseIndent(Ljava/lang/String;)V

    .line 2400
    return-void
.end method

.method private getSetting(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "key"    # Ljava/lang/String;

    .line 1741
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mContext:Landroid/content/Context;

    iget v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    .line 1742
    const-string v2, ""

    invoke-static {v0, v1, p1, v2}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1741
    return-object v0
.end method

.method private registerGlobalSettingsObserver()V
    .locals 6

    .line 2172
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 2173
    .local v0, "cr":Landroid/content/ContentResolver;
    sget-object v1, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->CONTENT_URI:Landroid/net/Uri;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mRcsCustomServerUrlObserver:Landroid/database/ContentObserver;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 2175
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->isGlobalsettingsObserverRegisted:Z

    .line 2177
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mContext:Landroid/content/Context;

    iget v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    .line 2178
    const-string v4, ""

    const-string/jumbo v5, "rcs_custom_config_server_url"

    invoke-static {v1, v2, v5, v4}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mRcsCustomServerUrl:Ljava/lang/String;

    .line 2179
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mContext:Landroid/content/Context;

    iget v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/config/ImsUtil;->getAutoconfigSourceWithFeature(Landroid/content/Context;II)I

    move-result v1

    iput v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mRcsAutoconfigSource:I

    .line 2181
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mContext:Landroid/content/Context;

    iget v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    .line 2182
    const-string/jumbo v3, "rcs_up_profile"

    invoke-static {v1, v2, v3, v4}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mRcsUPProfile:Ljava/lang/String;

    .line 2183
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mRcsCustomConfigServerUrl= "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mRcsCustomServerUrl:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", mRcsAutoconfigSource="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mRcsAutoconfigSource:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", mRcsUPProfile="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mRcsUPProfile:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2185
    .local v1, "mGlobalSettingsValues":Ljava/lang/String;
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "registerGlobalSettingsObserver: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2186
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ": registerGlobalSettingsObserver : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->addEventLog(Ljava/lang/String;)V

    .line 2187
    return-void
.end method

.method private unregisterGlobalSettingsObserver()V
    .locals 2

    .line 2190
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "unregisterGlobalSettingsObserver"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2191
    iget-boolean v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->isGlobalsettingsObserverRegisted:Z

    if-eqz v0, :cond_0

    .line 2192
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mRcsCustomServerUrlObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 2193
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->isGlobalsettingsObserverRegisted:Z

    .line 2195
    :cond_0
    return-void
.end method


# virtual methods
.method public IsConfigOngoing()Z
    .locals 1

    .line 781
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mState:Lcom/sec/internal/ims/config/workflow/WorkflowBase$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$State;->IsConfigOngoing()Z

    move-result v0

    return v0
.end method

.method public addEventLog(Ljava/lang/String;)V
    .locals 2
    .param p1, "eventLog"    # Ljava/lang/String;

    .line 2392
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    iget v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    invoke-virtual {v0, v1, p1}, Lcom/sec/internal/ims/util/SimpleEventLog;->add(ILjava/lang/String;)V

    .line 2393
    return-void
.end method

.method protected cancelValidityTimer()V
    .locals 2

    .line 2089
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mValidityIntent:Landroid/app/PendingIntent;

    if-nez v0, :cond_0

    .line 2090
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v1, "cancelValidityTimer: validityTimer is not running."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2091
    return-void

    .line 2093
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v1, "cancelValidityTimer:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2094
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mValidityIntent:Landroid/app/PendingIntent;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/AlarmTimer;->stop(Landroid/content/Context;Landroid/app/PendingIntent;)V

    .line 2095
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mValidityIntent:Landroid/app/PendingIntent;

    .line 2096
    return-void
.end method

.method public changeOpMode(Z)V
    .locals 1
    .param p1, "isRcsEnabled"    # Z

    .line 771
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mState:Lcom/sec/internal/ims/config/workflow/WorkflowBase$State;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$State;->changeOpMode(Z)V

    .line 772
    return-void
.end method

.method public checkNetworkConnectivity()Z
    .locals 1

    .line 2100
    const/4 v0, 0x1

    return v0
.end method

.method protected checkRcsSwitchEur()Z
    .locals 6

    .line 618
    iget v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 620
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-static {v0}, Lcom/sec/internal/ims/config/ImsUtil;->isRcsEur(Lcom/sec/internal/ims/util/Mno;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    .line 621
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mContext:Landroid/content/Context;

    iget v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    const/4 v4, 0x0

    invoke-static {v1, v4, v3}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->getRcsUserSetting(Landroid/content/Context;II)I

    move-result v1

    if-ne v1, v2, :cond_0

    goto :goto_0

    :cond_0
    move v2, v4

    :goto_0
    move v1, v2

    .line 624
    .local v1, "rcsSwitch":Z
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    iget v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "RCS switch : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 626
    return v1

    .line 628
    .end local v1    # "rcsSwitch":Z
    :cond_1
    return v2
.end method

.method protected checkSetToGS(Ljava/util/Map;)V
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1746
    .local p1, "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v3, "checkSetToGS()"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1747
    const-string v2, "chat_auth"

    invoke-direct {v0, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getSetting(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1748
    .local v2, "chatAuth":Ljava/lang/String;
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 1749
    const-string/jumbo v3, "root/application/1/services/ChatAuth"

    .line 1750
    .local v3, "path":Ljava/lang/String;
    sget-object v4, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "ChatAuth set to "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1751
    if-nez v1, :cond_0

    .line 1752
    iget-object v4, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v3, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5, v2}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->write(Ljava/lang/String;Ljava/lang/String;)Z

    goto :goto_0

    .line 1754
    :cond_0
    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1758
    .end local v3    # "path":Ljava/lang/String;
    :cond_1
    :goto_0
    const-string v3, "group_chat_auth"

    invoke-direct {v0, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getSetting(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1759
    .local v3, "groupChatAuth":Ljava/lang/String;
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 1760
    const-string/jumbo v4, "root/application/1/services/GroupChatAuth"

    .line 1761
    .local v4, "path":Ljava/lang/String;
    sget-object v5, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "GroupChatAuth set to "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1762
    if-nez v1, :cond_2

    .line 1763
    iget-object v5, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v4, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6, v3}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->write(Ljava/lang/String;Ljava/lang/String;)Z

    goto :goto_1

    .line 1765
    :cond_2
    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1769
    .end local v4    # "path":Ljava/lang/String;
    :cond_3
    :goto_1
    const-string/jumbo v4, "standalone_msg_auth"

    invoke-direct {v0, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getSetting(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1770
    .local v4, "slmAuth":Ljava/lang/String;
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_5

    .line 1771
    const-string/jumbo v5, "root/application/1/services/standaloneMsgAuth"

    .line 1772
    .local v5, "path":Ljava/lang/String;
    sget-object v6, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "SlmAuth set to "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1773
    if-nez v1, :cond_4

    .line 1774
    iget-object v6, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v5, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v7, v4}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->write(Ljava/lang/String;Ljava/lang/String;)Z

    goto :goto_2

    .line 1776
    :cond_4
    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v1, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1780
    .end local v5    # "path":Ljava/lang/String;
    :cond_5
    :goto_2
    const-string v5, "geopush_auth"

    invoke-direct {v0, v5}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getSetting(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 1781
    .local v5, "geoPushAuth":Ljava/lang/String;
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_7

    .line 1782
    const-string/jumbo v6, "root/application/1/services/geolocPushAuth"

    .line 1783
    .local v6, "path":Ljava/lang/String;
    sget-object v7, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "GeoPushAuth set to "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1784
    if-nez v1, :cond_6

    .line 1785
    iget-object v7, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v6, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v7, v8, v5}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->write(Ljava/lang/String;Ljava/lang/String;)Z

    goto :goto_3

    .line 1787
    :cond_6
    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v1, v7, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1791
    .end local v6    # "path":Ljava/lang/String;
    :cond_7
    :goto_3
    const-string/jumbo v6, "user_alias_auth"

    invoke-direct {v0, v6}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getSetting(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 1792
    .local v6, "userAliasAuth":Ljava/lang/String;
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_9

    .line 1793
    const-string/jumbo v7, "root/application/1/ux/userAliasAuth"

    .line 1794
    .local v7, "path":Ljava/lang/String;
    sget-object v8, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "UserAliasAuth set to "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1795
    if-nez v1, :cond_8

    .line 1796
    iget-object v8, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    sget-object v9, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v7, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v8, v9, v6}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->write(Ljava/lang/String;Ljava/lang/String;)Z

    goto :goto_4

    .line 1798
    :cond_8
    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v7, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v1, v8, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1802
    .end local v7    # "path":Ljava/lang/String;
    :cond_9
    :goto_4
    const-string v7, "auto_accept_group_chat"

    invoke-direct {v0, v7}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getSetting(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 1803
    .local v7, "autoAccpetGroupChat":Ljava/lang/String;
    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_b

    .line 1804
    const-string/jumbo v8, "root/application/1/im/autacceptgroupchat"

    .line 1805
    .local v8, "path":Ljava/lang/String;
    sget-object v9, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "AutoAcceptGroupChat set to "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1806
    if-nez v1, :cond_a

    .line 1807
    iget-object v9, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    sget-object v10, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v8, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v9, v10, v7}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->write(Ljava/lang/String;Ljava/lang/String;)Z

    goto :goto_5

    .line 1809
    :cond_a
    sget-object v9, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v8, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v1, v9, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1813
    .end local v8    # "path":Ljava/lang/String;
    :cond_b
    :goto_5
    const-string v8, "max_1to_many_recipients"

    invoke-direct {v0, v8}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getSetting(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1814
    .local v8, "maxOneToOneRecipients":Ljava/lang/String;
    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_d

    .line 1815
    const-string/jumbo v9, "root/application/1/clientControl/max1toManyRecipients"

    .line 1816
    .local v9, "path":Ljava/lang/String;
    sget-object v10, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Max1ToManyRecipients set to "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1817
    if-nez v1, :cond_c

    .line 1818
    iget-object v10, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    sget-object v11, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v9, v11}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v11

    invoke-interface {v10, v11, v8}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->write(Ljava/lang/String;Ljava/lang/String;)Z

    goto :goto_6

    .line 1820
    :cond_c
    sget-object v10, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v9, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v1, v10, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1824
    .end local v9    # "path":Ljava/lang/String;
    :cond_d
    :goto_6
    const-string v9, "max_adhoc_group_size"

    invoke-direct {v0, v9}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getSetting(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 1825
    .local v9, "maxAdhocGroupSize":Ljava/lang/String;
    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_f

    .line 1826
    const-string/jumbo v10, "root/application/1/im/max_adhoc_group_size"

    .line 1827
    .local v10, "path":Ljava/lang/String;
    sget-object v11, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "MaxAdhocGroupSize set to "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1828
    if-nez v1, :cond_e

    .line 1829
    iget-object v11, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    sget-object v12, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v10, v12}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v12

    invoke-interface {v11, v12, v9}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->write(Ljava/lang/String;Ljava/lang/String;)Z

    goto :goto_7

    .line 1831
    :cond_e
    sget-object v11, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v10, v11}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v11

    invoke-interface {v1, v11, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1835
    .end local v10    # "path":Ljava/lang/String;
    :cond_f
    :goto_7
    const-string v10, "messaging_ux"

    invoke-direct {v0, v10}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getSetting(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 1836
    .local v10, "messagingUx":Ljava/lang/String;
    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_11

    .line 1837
    const-string/jumbo v11, "root/application/1/ux/messagingUX"

    .line 1838
    .local v11, "path":Ljava/lang/String;
    sget-object v12, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "MessagingUx set to "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1839
    if-nez v1, :cond_10

    .line 1840
    iget-object v12, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    sget-object v13, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v11, v13}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v13

    invoke-interface {v12, v13, v10}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->write(Ljava/lang/String;Ljava/lang/String;)Z

    goto :goto_8

    .line 1842
    :cond_10
    sget-object v12, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v11, v12}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v12

    invoke-interface {v1, v12, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1846
    .end local v11    # "path":Ljava/lang/String;
    :cond_11
    :goto_8
    const-string v11, "im_session_timer"

    invoke-direct {v0, v11}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getSetting(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 1847
    .local v11, "imSessionTimer":Ljava/lang/String;
    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_13

    .line 1848
    const-string/jumbo v12, "root/application/1/im/TimerIdle"

    .line 1849
    .local v12, "path":Ljava/lang/String;
    sget-object v13, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "ImSessionTimer set to "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1850
    if-nez v1, :cond_12

    .line 1851
    iget-object v13, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    sget-object v14, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v12, v14}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v14

    invoke-interface {v13, v14, v11}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->write(Ljava/lang/String;Ljava/lang/String;)Z

    goto :goto_9

    .line 1853
    :cond_12
    sget-object v13, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v12, v13}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v13

    invoke-interface {v1, v13, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1857
    .end local v12    # "path":Ljava/lang/String;
    :cond_13
    :goto_9
    const-string v12, "ft_default_mech"

    invoke-direct {v0, v12}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getSetting(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 1858
    .local v12, "ftDefaultMech":Ljava/lang/String;
    invoke-static {v12}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v13

    if-nez v13, :cond_15

    .line 1859
    const-string/jumbo v13, "root/application/1/im/ftDefaultMech"

    .line 1860
    .local v13, "path":Ljava/lang/String;
    sget-object v14, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v16, v2

    .end local v2    # "chatAuth":Ljava/lang/String;
    .local v16, "chatAuth":Ljava/lang/String;
    const-string v2, "FtDefaultMech set to "

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v14, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1861
    if-nez v1, :cond_14

    .line 1862
    iget-object v2, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    sget-object v14, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v13, v14}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v14

    invoke-interface {v2, v14, v12}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->write(Ljava/lang/String;Ljava/lang/String;)Z

    goto :goto_a

    .line 1864
    :cond_14
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v13, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_a

    .line 1858
    .end local v13    # "path":Ljava/lang/String;
    .end local v16    # "chatAuth":Ljava/lang/String;
    .restart local v2    # "chatAuth":Ljava/lang/String;
    :cond_15
    move-object/from16 v16, v2

    .line 1868
    .end local v2    # "chatAuth":Ljava/lang/String;
    .restart local v16    # "chatAuth":Ljava/lang/String;
    :goto_a
    const-string/jumbo v2, "reconnect_guard_timer"

    invoke-direct {v0, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getSetting(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1869
    .local v2, "reconnectGuardTimer":Ljava/lang/String;
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v13

    if-nez v13, :cond_17

    .line 1870
    const-string/jumbo v13, "root/application/1/clientControl/reconnectGuardTimer"

    .line 1871
    .restart local v13    # "path":Ljava/lang/String;
    sget-object v14, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v17, v3

    .end local v3    # "groupChatAuth":Ljava/lang/String;
    .local v17, "groupChatAuth":Ljava/lang/String;
    const-string v3, "ReconGuardTimer set to "

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v14, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1872
    if-nez v1, :cond_16

    .line 1873
    iget-object v3, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    sget-object v14, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v13, v14}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v14

    invoke-interface {v3, v14, v2}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->write(Ljava/lang/String;Ljava/lang/String;)Z

    goto :goto_b

    .line 1875
    :cond_16
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v13, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_b

    .line 1869
    .end local v13    # "path":Ljava/lang/String;
    .end local v17    # "groupChatAuth":Ljava/lang/String;
    .restart local v3    # "groupChatAuth":Ljava/lang/String;
    :cond_17
    move-object/from16 v17, v3

    .line 1879
    .end local v3    # "groupChatAuth":Ljava/lang/String;
    .restart local v17    # "groupChatAuth":Ljava/lang/String;
    :goto_b
    const-string v3, "capdisc_mech"

    invoke-direct {v0, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getSetting(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1880
    .local v3, "capabilityDefaultDisc":Ljava/lang/String;
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v13

    if-nez v13, :cond_19

    .line 1881
    const-string/jumbo v13, "root/application/1/capdiscovery/defaultdisc"

    .line 1882
    .restart local v13    # "path":Ljava/lang/String;
    sget-object v14, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v18, v2

    .end local v2    # "reconnectGuardTimer":Ljava/lang/String;
    .local v18, "reconnectGuardTimer":Ljava/lang/String;
    const-string v2, "CapDiscMech set to "

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v14, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1883
    if-nez v1, :cond_18

    .line 1884
    iget-object v2, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    sget-object v14, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v13, v14}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v14

    invoke-interface {v2, v14, v3}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->write(Ljava/lang/String;Ljava/lang/String;)Z

    goto :goto_c

    .line 1886
    :cond_18
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v13, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_c

    .line 1880
    .end local v13    # "path":Ljava/lang/String;
    .end local v18    # "reconnectGuardTimer":Ljava/lang/String;
    .restart local v2    # "reconnectGuardTimer":Ljava/lang/String;
    :cond_19
    move-object/from16 v18, v2

    .line 1889
    .end local v2    # "reconnectGuardTimer":Ljava/lang/String;
    .restart local v18    # "reconnectGuardTimer":Ljava/lang/String;
    :goto_c
    return-void
.end method

.method protected checkStorage()V
    .locals 5

    .line 1906
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->STORAGE_DEFAULT:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 1907
    .local v1, "item":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2, v3}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->read(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    .line 1908
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " is null"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1909
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v2, v3, v4}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->write(Ljava/lang/String;Ljava/lang/String;)Z

    .line 1911
    .end local v1    # "item":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    :cond_0
    goto :goto_0

    .line 1912
    :cond_1
    return-void
.end method

.method public cleanup()V
    .locals 2

    .line 696
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->cleanup()V

    .line 697
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mState:Lcom/sec/internal/ims/config/workflow/WorkflowBase$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$State;->cleanup()V

    .line 698
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mDialog:Lcom/sec/internal/ims/config/interfaces/IDialogAdapter;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/interfaces/IDialogAdapter;->cleanup()V

    .line 699
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mHttp:Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;->close()Z

    .line 700
    invoke-direct {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->unregisterGlobalSettingsObserver()V

    .line 701
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 702
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->cancelValidityTimer()V

    .line 703
    return-void
.end method

.method public clearAutoConfigStorage()V
    .locals 1

    .line 707
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mState:Lcom/sec/internal/ims/config/workflow/WorkflowBase$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$State;->clearAutoConfigStorage()V

    .line 708
    return-void
.end method

.method protected clearCookie()V
    .locals 9

    .line 1219
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v1, "clear cookie."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1222
    :try_start_0
    new-instance v0, Ljava/net/URI;

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    .line 1223
    .local v0, "uri":Ljava/net/URI;
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mCookieManager:Ljava/net/CookieManager;

    invoke-virtual {v1}, Ljava/net/CookieManager;->getCookieStore()Ljava/net/CookieStore;

    move-result-object v1

    .line 1224
    .local v1, "cookieStore":Ljava/net/CookieStore;
    invoke-interface {v1, v0}, Ljava/net/CookieStore;->get(Ljava/net/URI;)Ljava/util/List;

    move-result-object v2

    .line 1226
    .local v2, "cookies":Ljava/util/List;, "Ljava/util/List<Ljava/net/HttpCookie;>;"
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/net/HttpCookie;

    .line 1227
    .local v4, "cookie":Ljava/net/HttpCookie;
    sget-object v5, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "cookie name:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/net/HttpCookie;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1228
    sget-object v5, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "cookie value:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/net/HttpCookie;->getValue()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1229
    sget-object v5, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "cookie domain:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/net/HttpCookie;->getDomain()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1230
    sget-object v5, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "cookie path:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/net/HttpCookie;->getPath()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1231
    sget-object v5, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "cookie max age:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/net/HttpCookie;->getMaxAge()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1232
    invoke-interface {v1, v0, v4}, Ljava/net/CookieStore;->remove(Ljava/net/URI;Ljava/net/HttpCookie;)Z

    .line 1233
    sget-object v5, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v6, "removed."

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/net/URISyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1234
    nop

    .end local v4    # "cookie":Ljava/net/HttpCookie;
    goto/16 :goto_0

    .line 1237
    .end local v1    # "cookieStore":Ljava/net/CookieStore;
    .end local v2    # "cookies":Ljava/util/List;, "Ljava/util/List<Ljava/net/HttpCookie;>;"
    :cond_0
    goto :goto_1

    .line 1235
    .end local v0    # "uri":Ljava/net/URI;
    :catch_0
    move-exception v0

    .line 1236
    .local v0, "e":Ljava/net/URISyntaxException;
    invoke-virtual {v0}, Ljava/net/URISyntaxException;->printStackTrace()V

    .line 1238
    .end local v0    # "e":Ljava/net/URISyntaxException;
    :goto_1
    return-void
.end method

.method protected clearStorage()V
    .locals 1

    .line 1901
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->deleteAll()Z

    .line 1902
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->checkStorage()V

    .line 1903
    return-void
.end method

.method public clearToken()V
    .locals 2

    .line 712
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v1, "clearToken"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 713
    const-string v0, ""

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->setToken(Ljava/lang/String;)V

    .line 714
    return-void
.end method

.method public closeStorage()V
    .locals 1

    .line 1916
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mState:Lcom/sec/internal/ims/config/workflow/WorkflowBase$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$State;->closeStorage()V

    .line 1917
    return-void
.end method

.method protected encodeRFC3986(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .param p1, "value"    # Ljava/lang/String;

    .line 2043
    :try_start_0
    const-string/jumbo v0, "utf-8"

    invoke-static {p1, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2044
    .local v0, "encoded":Ljava/lang/String;
    const-string v1, "+"

    const-string v2, "%20"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "*"

    const-string v3, "%2A"

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "%7E"

    const-string/jumbo v3, "~"

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    .line 2045
    .end local v0    # "encoded":Ljava/lang/String;
    :catch_0
    move-exception v0

    .line 2046
    .local v0, "e":Ljava/io/UnsupportedEncodingException;
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/UnsupportedEncodingException;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2047
    invoke-virtual {v0}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    .line 2049
    .end local v0    # "e":Ljava/io/UnsupportedEncodingException;
    return-object p1
.end method

.method protected encodeRFC7254(Ljava/lang/String;)Ljava/lang/String;
    .locals 8
    .param p1, "value"    # Ljava/lang/String;

    .line 2053
    move-object v0, p1

    .line 2054
    .local v0, "result":Ljava/lang/String;
    const-string v1, "0"

    .line 2055
    .local v1, "last":Ljava/lang/String;
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 2056
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0xe

    if-le v2, v3, :cond_0

    .line 2057
    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 2059
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "urn%3agsma%3aimei%3a"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/Object;

    const/16 v5, 0x8

    const/4 v6, 0x0

    invoke-virtual {p1, v6, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v4, v6

    const/4 v6, 0x1

    .line 2060
    invoke-virtual {p1, v5, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v4, v6

    const/4 v3, 0x2

    aput-object v1, v4, v3

    .line 2059
    const-string v3, "%s-%s-%s"

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2062
    :cond_1
    return-object v0
.end method

.method public forceAutoConfig(Z)V
    .locals 1
    .param p1, "mobile"    # Z

    .line 728
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mState:Lcom/sec/internal/ims/config/workflow/WorkflowBase$State;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$State;->forceAutoConfig(Z)V

    .line 729
    return-void
.end method

.method public forceAutoConfigNeedResetConfig(Z)V
    .locals 2
    .param p1, "mobile"    # Z

    .line 744
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_TEMPORARY:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->setOpMode(Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;Ljava/util/Map;)V

    .line 745
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mState:Lcom/sec/internal/ims/config/workflow/WorkflowBase$State;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$State;->forceAutoConfig(Z)V

    .line 746
    return-void
.end method

.method protected getHttpResponse()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;
    .locals 3

    .line 1178
    invoke-static {}, Landroid/os/Process;->myTid()I

    move-result v0

    .line 1179
    .local v0, "threadId":I
    invoke-static {v0}, Landroid/net/TrafficStats;->setThreadStatsTag(I)V

    .line 1180
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mHttp:Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;

    invoke-interface {v1}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;->close()Z

    .line 1181
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mHttp:Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/SharedInfo;->getHttpHeaders()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;->setHeaders(Ljava/util/Map;)V

    .line 1182
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mHttp:Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/SharedInfo;->getHttpParams()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;->setParams(Ljava/util/Map;)V

    .line 1183
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mHttp:Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mContext:Landroid/content/Context;

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;->setContext(Landroid/content/Context;)V

    .line 1184
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mHttp:Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;->open(Ljava/lang/String;)Z

    .line 1185
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mHttp:Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;

    invoke-interface {v1}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;->request()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v1

    .line 1186
    .local v1, "response":Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mHttp:Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;

    invoke-interface {v2}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;->close()Z

    .line 1187
    return-object v1
.end method

.method public getLastErrorCode()I
    .locals 3

    .line 738
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mLastErrorCode "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mLastErrorCode:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 739
    iget v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mLastErrorCode:I

    return v0
.end method

.method protected getLastMsisdnValue()Ljava/lang/String;
    .locals 4

    .line 2299
    const/4 v0, 0x0

    .line 2301
    .local v0, "lastMsisdn":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mSharedPreferences:Landroid/content/SharedPreferences;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "msisdnValue"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    invoke-interface {v3}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getImsi()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2303
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getLastMsisdnValue: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2304
    return-object v0
.end method

.method protected getLastRcsProfile()Ljava/lang/String;
    .locals 5

    .line 2157
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mContext:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "rcsprofile_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 2158
    .local v0, "sp":Landroid/content/SharedPreferences;
    const-string v1, "lastRcsProfile"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2159
    .local v1, "lastRcsProfile":Ljava/lang/String;
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getLastRcsProfile:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2160
    return-object v1
.end method

.method protected getLastSwVersion()Ljava/lang/String;
    .locals 5

    .line 2141
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mContext:Landroid/content/Context;

    const-string/jumbo v1, "workflowbase"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 2142
    .local v0, "sp":Landroid/content/SharedPreferences;
    const-string v1, "lastSwVersion"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2143
    .local v1, "mLastSwVersion":Ljava/lang/String;
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getLastSwVersion:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2144
    return-object v1
.end method

.method protected getModelName()Ljava/lang/String;
    .locals 4

    .line 2403
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mContext:Landroid/content/Context;

    .line 2404
    const/4 v1, 0x0

    const-string/jumbo v2, "rcs_model_name"

    const-string v3, ""

    invoke-static {v0, v1, v2, v3}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2403
    return-object v0
.end method

.method public getMsisdnSkipCount()I
    .locals 5

    .line 2249
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getMsisdnSkipCount"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2250
    const/4 v0, 0x0

    .line 2251
    .local v0, "result":I
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    const-string v2, "info/msisdn/skip_count"

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->read(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2253
    .local v1, "skipCount":Ljava/lang/String;
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 2255
    :try_start_0
    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    invoke-interface {v3, v2}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->read(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    move v0, v2

    .line 2260
    :goto_0
    goto :goto_1

    .line 2258
    :catch_0
    move-exception v2

    .line 2259
    .local v2, "e":Ljava/lang/NullPointerException;
    invoke-virtual {v2}, Ljava/lang/NullPointerException;->printStackTrace()V

    .end local v2    # "e":Ljava/lang/NullPointerException;
    goto :goto_0

    .line 2256
    :catch_1
    move-exception v2

    .line 2257
    .local v2, "e":Ljava/lang/NumberFormatException;
    invoke-virtual {v2}, Ljava/lang/NumberFormatException;->printStackTrace()V

    .end local v2    # "e":Ljava/lang/NumberFormatException;
    goto :goto_0

    .line 2262
    :cond_0
    const/4 v0, -0x1

    .line 2264
    :goto_1
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getMsisdnSkipCount :"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2265
    return v0
.end method

.method protected getNextAutoconfigTime()J
    .locals 6

    .line 2104
    const-wide/16 v0, 0x0

    .line 2105
    .local v0, "result":J
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    const-string v3, "info/next_autoconfig_time"

    invoke-interface {v2, v3}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->read(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 2107
    .local v2, "nextTime":Ljava/lang/String;
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 2109
    :try_start_0
    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    move-wide v0, v3

    .line 2112
    goto :goto_0

    .line 2110
    :catch_0
    move-exception v3

    .line 2111
    .local v3, "e":Ljava/lang/NumberFormatException;
    invoke-virtual {v3}, Ljava/lang/NumberFormatException;->printStackTrace()V

    .line 2114
    .end local v3    # "e":Ljava/lang/NumberFormatException;
    :cond_0
    :goto_0
    sget-object v3, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getNextAutoconfigTime = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2115
    return-wide v0
.end method

.method protected abstract getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
.end method

.method protected getOpMode()Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;
    .locals 7

    .line 1623
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->ACTIVE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    .line 1624
    .local v0, "mode":Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getVersion()I

    move-result v1

    .line 1625
    .local v1, "version":I
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getOpMode :"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1627
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->ACTIVE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v2

    if-gt v2, v1, :cond_0

    .line 1628
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "OpMode.ACTIVE.value(): "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->ACTIVE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v4}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1629
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->ACTIVE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    return-object v2

    .line 1632
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->values()[Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_2

    aget-object v5, v2, v4

    .line 1633
    .local v5, "currentMode":Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;
    invoke-virtual {v5}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v6

    if-ne v6, v1, :cond_1

    .line 1634
    move-object v0, v5

    .line 1635
    goto :goto_1

    .line 1632
    .end local v5    # "currentMode":Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;
    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1639
    :cond_2
    :goto_1
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "operation mode :"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->name()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1640
    return-object v0
.end method

.method protected getOpMode(Ljava/util/Map;)Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;"
        }
    .end annotation

    .line 1603
    .local p1, "data":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->ACTIVE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    .line 1604
    .local v0, "mode":Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getVersion(Ljava/util/Map;)I

    move-result v1

    .line 1606
    .local v1, "version":I
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->ACTIVE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v2

    if-gt v2, v1, :cond_0

    .line 1607
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "version :"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1608
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->ACTIVE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    return-object v2

    .line 1611
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->values()[Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_2

    aget-object v5, v2, v4

    .line 1612
    .local v5, "currentMode":Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;
    invoke-virtual {v5}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v6

    if-ne v6, v1, :cond_1

    .line 1613
    move-object v0, v5

    .line 1614
    goto :goto_1

    .line 1611
    .end local v5    # "currentMode":Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;
    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1618
    :cond_2
    :goto_1
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "operation mode :"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->name()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1619
    return-object v0
.end method

.method protected getRetryAfter()J
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/config/exception/InvalidHeaderException;
        }
    .end annotation

    .line 2356
    const/4 v0, 0x0

    .line 2357
    .local v0, "retryAfter":Ljava/lang/String;
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/SharedInfo;->getHttpResponse()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->getHeader()Ljava/util/Map;

    move-result-object v1

    const-string v2, "Retry-After"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    move-object v0, v1

    .line 2358
    const-string v1, "[0-9]+"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2359
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    int-to-long v1, v1

    .local v1, "rtn":J
    goto :goto_0

    .line 2361
    .end local v1    # "rtn":J
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/SharedInfo;->getHttpResponse()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->getHeader()Ljava/util/Map;

    move-result-object v1

    const-string v3, "Date"

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 2362
    .local v1, "date":Ljava/lang/String;
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "EEE, dd MMM yyyy HH:mm:ss ZZZZ"

    sget-object v4, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-direct {v2, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 2364
    .local v2, "dateFormat":Ljava/text/SimpleDateFormat;
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v3

    .line 2365
    .local v3, "cal":Ljava/util/Calendar;
    invoke-virtual {v2, v0}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    .line 2366
    invoke-virtual {v3}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v4

    .line 2367
    .local v4, "rtn":J
    invoke-virtual {v2, v1}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    .line 2368
    invoke-virtual {v3}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v6
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    sub-long/2addr v4, v6

    move-wide v1, v4

    .line 2371
    .end local v2    # "dateFormat":Ljava/text/SimpleDateFormat;
    .end local v3    # "cal":Ljava/util/Calendar;
    .end local v4    # "rtn":J
    .local v1, "rtn":J
    :goto_0
    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    if-gtz v3, :cond_1

    .line 2372
    const-wide/16 v1, 0xa

    .line 2385
    .end local v0    # "retryAfter":Ljava/lang/String;
    :cond_1
    nop

    .line 2387
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "retry after "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " sec"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2388
    return-wide v1

    .line 2380
    .end local v1    # "rtn":J
    :catch_0
    move-exception v0

    .line 2381
    .local v0, "e":Ljava/text/ParseException;
    invoke-virtual {v0}, Ljava/text/ParseException;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 2382
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "retry after related header is invalid: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/text/ParseException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2384
    :cond_2
    new-instance v1, Lcom/sec/internal/ims/config/exception/InvalidHeaderException;

    const-string/jumbo v2, "retry after related header is invalid"

    invoke-direct {v1, v2}, Lcom/sec/internal/ims/config/exception/InvalidHeaderException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 2374
    .end local v0    # "e":Ljava/text/ParseException;
    :catch_1
    move-exception v0

    .line 2375
    .local v0, "e":Ljava/lang/IndexOutOfBoundsException;
    invoke-virtual {v0}, Ljava/lang/IndexOutOfBoundsException;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 2376
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "retry after related header do not exist: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2377
    invoke-virtual {v0}, Ljava/lang/IndexOutOfBoundsException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 2376
    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2379
    :cond_3
    new-instance v1, Lcom/sec/internal/ims/config/exception/InvalidHeaderException;

    const-string/jumbo v2, "retry after related header do not exist"

    invoke-direct {v1, v2}, Lcom/sec/internal/ims/config/exception/InvalidHeaderException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method protected getSmsPort()Ljava/lang/String;
    .locals 4

    .line 2413
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mContext:Landroid/content/Context;

    iget v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    .line 2414
    const-string/jumbo v2, "rcs_otp_sms_port"

    const-string v3, ""

    invoke-static {v0, v1, v2, v3}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2413
    return-object v0
.end method

.method protected getSmsType()Ljava/lang/String;
    .locals 4

    .line 2408
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mContext:Landroid/content/Context;

    iget v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    .line 2409
    const-string/jumbo v2, "rcs_otp_sms_type"

    const-string v3, ""

    invoke-static {v0, v1, v2, v3}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2408
    return-object v0
.end method

.method protected getStorageState()I
    .locals 1

    .line 1892
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->getState()I

    move-result v0

    return v0
.end method

.method protected getToken()Ljava/lang/String;
    .locals 2

    .line 2033
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    const-string/jumbo v1, "root/token/token"

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->read(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected getToken(Ljava/util/Map;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 2029
    .local p1, "data":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    const-string/jumbo v0, "root/token/token"

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method protected getUserMessage(Ljava/util/Map;)Ljava/util/Map;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1584
    .local p1, "data":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 1586
    .local v0, "message":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v2, "get user message from received xml"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1587
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 1588
    .local v2, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string/jumbo v4, "root/msg"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 1589
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1591
    .end local v2    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    :cond_0
    goto :goto_0

    .line 1596
    :cond_1
    invoke-static {v0}, Lcom/sec/internal/ims/config/util/WorkflowHelper;->isFullMsgCharacteristic(Ljava/util/Map;)Z

    move-result v1

    if-nez v1, :cond_2

    invoke-static {v0}, Lcom/sec/internal/ims/config/util/WorkflowHelper;->isValidMsgCharacteristic(Ljava/util/Map;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1597
    const-string/jumbo v1, "root/msg/reject_btn"

    const-string v2, "0"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1599
    :cond_2
    return-object v0
.end method

.method protected getValidity()I
    .locals 4

    .line 2006
    const/4 v0, 0x0

    .line 2009
    .local v0, "result":I
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    const-string/jumbo v2, "root/vers/validity"

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->read(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    move v0, v1

    .line 2014
    :goto_0
    goto :goto_1

    .line 2012
    :catch_0
    move-exception v1

    .line 2013
    .local v1, "e":Ljava/lang/NullPointerException;
    invoke-virtual {v1}, Ljava/lang/NullPointerException;->printStackTrace()V

    goto :goto_1

    .line 2010
    .end local v1    # "e":Ljava/lang/NullPointerException;
    :catch_1
    move-exception v1

    .line 2011
    .local v1, "e":Ljava/lang/NumberFormatException;
    invoke-virtual {v1}, Ljava/lang/NumberFormatException;->printStackTrace()V

    .end local v1    # "e":Ljava/lang/NumberFormatException;
    goto :goto_0

    .line 2015
    :goto_1
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getValidity from config DB :"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2016
    return v0
.end method

.method protected getValidity(Ljava/util/Map;)I
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation

    .line 1992
    .local p1, "data":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    const/4 v0, 0x0

    .line 1995
    .local v0, "result":I
    :try_start_0
    const-string/jumbo v1, "root/vers/validity"

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    move v0, v1

    .line 2000
    :goto_0
    goto :goto_1

    .line 1998
    :catch_0
    move-exception v1

    .line 1999
    .local v1, "e":Ljava/lang/NullPointerException;
    invoke-virtual {v1}, Ljava/lang/NullPointerException;->printStackTrace()V

    goto :goto_1

    .line 1996
    .end local v1    # "e":Ljava/lang/NullPointerException;
    :catch_1
    move-exception v1

    .line 1997
    .local v1, "e":Ljava/lang/NumberFormatException;
    invoke-virtual {v1}, Ljava/lang/NumberFormatException;->printStackTrace()V

    .end local v1    # "e":Ljava/lang/NumberFormatException;
    goto :goto_0

    .line 2001
    :goto_1
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getValidity from config.xml :"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2002
    return v0
.end method

.method protected getVersion()I
    .locals 3

    .line 1944
    const/4 v0, 0x0

    .line 1947
    .local v0, "result":I
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    const-string/jumbo v2, "root/vers/version"

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->read(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    move v0, v1

    .line 1952
    :goto_0
    goto :goto_1

    .line 1950
    :catch_0
    move-exception v1

    .line 1951
    .local v1, "e":Ljava/lang/NullPointerException;
    invoke-virtual {v1}, Ljava/lang/NullPointerException;->printStackTrace()V

    goto :goto_1

    .line 1948
    .end local v1    # "e":Ljava/lang/NullPointerException;
    :catch_1
    move-exception v1

    .line 1949
    .local v1, "e":Ljava/lang/NumberFormatException;
    invoke-virtual {v1}, Ljava/lang/NumberFormatException;->printStackTrace()V

    .end local v1    # "e":Ljava/lang/NumberFormatException;
    goto :goto_0

    .line 1954
    :goto_1
    return v0
.end method

.method protected getVersion(Ljava/util/Map;)I
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation

    .line 1928
    .local p1, "data":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    const/4 v0, 0x0

    .line 1931
    .local v0, "result":I
    :try_start_0
    const-string/jumbo v1, "root/vers/version"

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    move v0, v1

    goto :goto_0

    .line 1935
    :catch_0
    move-exception v1

    .line 1936
    .local v1, "e":Ljava/lang/NullPointerException;
    invoke-virtual {v1}, Ljava/lang/NullPointerException;->printStackTrace()V

    .line 1937
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getVersion()I

    move-result v0

    goto :goto_1

    .line 1932
    .end local v1    # "e":Ljava/lang/NullPointerException;
    :catch_1
    move-exception v1

    .line 1933
    .local v1, "e":Ljava/lang/NumberFormatException;
    invoke-virtual {v1}, Ljava/lang/NumberFormatException;->printStackTrace()V

    .line 1934
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getVersion()I

    move-result v0

    .line 1938
    .end local v1    # "e":Ljava/lang/NumberFormatException;
    :goto_0
    nop

    .line 1940
    :goto_1
    return v0
.end method

.method protected getVersionBackup()Ljava/lang/String;
    .locals 2

    .line 1980
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    const-string v1, "backup/vers/version"

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->read(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1981
    .local v0, "result":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1982
    const-string v0, "0"

    .line 1984
    :cond_0
    return-object v0
.end method

.method protected getVersionFromServer()I
    .locals 3

    .line 1963
    const/4 v0, 0x0

    .line 1966
    .local v0, "result":I
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    const-string/jumbo v2, "root/vers/version_from_server"

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->read(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    move v0, v1

    .line 1969
    :goto_0
    goto :goto_1

    .line 1968
    :catch_0
    move-exception v1

    goto :goto_1

    .line 1967
    :catch_1
    move-exception v1

    goto :goto_0

    .line 1971
    :goto_1
    return v0
.end method

.method protected handleCookie(Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;)V
    .locals 14
    .param p1, "response"    # Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    .line 1241
    if-eqz p1, :cond_9

    invoke-virtual {p1}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->getHeader()Ljava/util/Map;

    move-result-object v0

    const-string v1, "Set-Cookie"

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 1242
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/sec/internal/ims/util/Mno;->fromSim(Landroid/content/Context;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 1243
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v3, "handleCookie: cookie exists, adding in header"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1246
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    const/4 v3, 0x0

    const-string v4, "Cookie"

    const-string v5, ";"

    if-ne v0, v2, :cond_4

    .line 1247
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1248
    .local v2, "newCookie":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v6}, Lcom/sec/internal/ims/config/SharedInfo;->getHttpResponse()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->getHeader()Ljava/util/Map;

    move-result-object v6

    invoke-interface {v6, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 1249
    .local v1, "cookie":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    sget-object v6, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "handleCookie: cookie = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1252
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 1253
    .local v7, "cookieValue":Ljava/lang/String;
    invoke-virtual {v7, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    .line 1254
    .local v8, "values":[Ljava/lang/String;
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    .line 1256
    .local v9, "sb":Ljava/lang/StringBuilder;
    array-length v10, v8

    move v11, v3

    :goto_1
    if-ge v11, v10, :cond_2

    aget-object v12, v8, v11

    .line 1257
    .local v12, "obj":Ljava/lang/String;
    const-string v13, "Max-Age"

    invoke-virtual {v12, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v13

    if-nez v13, :cond_1

    .line 1258
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->length()I

    move-result v13

    if-nez v13, :cond_0

    .line 1259
    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 1261
    :cond_0
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1256
    .end local v12    # "obj":Ljava/lang/String;
    :cond_1
    :goto_2
    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    .line 1265
    :cond_2
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v2, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1266
    .end local v7    # "cookieValue":Ljava/lang/String;
    .end local v8    # "values":[Ljava/lang/String;
    .end local v9    # "sb":Ljava/lang/StringBuilder;
    goto :goto_0

    .line 1267
    :cond_3
    sget-object v3, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "handleCookie: remove Max-Age = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1268
    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v3, v4, v2}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpHeader(Ljava/lang/String;Ljava/util/List;)V

    .line 1269
    .end local v1    # "cookie":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v2    # "newCookie":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    goto :goto_5

    .line 1272
    :cond_4
    invoke-virtual {p1}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->getStatusCode()I

    move-result v2

    invoke-static {v2, v0}, Lcom/sec/internal/ims/config/util/WorkflowHelper;->shallUsePreviousCookie(ILcom/sec/internal/ims/util/Mno;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 1273
    return-void

    .line 1276
    :cond_5
    invoke-virtual {p1}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->getHeader()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 1277
    .local v1, "headerValues":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 1278
    .local v2, "sb":Ljava/lang/StringBuilder;
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_8

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 1279
    .local v7, "headerValue":Ljava/lang/String;
    invoke-virtual {v7, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    .line 1280
    .local v8, "cookies":[Ljava/lang/String;
    array-length v9, v8

    move v10, v3

    :goto_4
    if-ge v10, v9, :cond_7

    aget-object v11, v8, v10

    .line 1281
    .local v11, "cookie":Ljava/lang/String;
    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    .line 1283
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v12

    if-eqz v12, :cond_6

    .line 1284
    sget-object v12, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v13, "handleCookie: multiple Cookies"

    invoke-static {v12, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1285
    const-string v12, "; "

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1287
    :cond_6
    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1280
    .end local v11    # "cookie":Ljava/lang/String;
    add-int/lit8 v10, v10, 0x1

    goto :goto_4

    .line 1289
    .end local v7    # "headerValue":Ljava/lang/String;
    .end local v8    # "cookies":[Ljava/lang/String;
    :cond_7
    goto :goto_3

    .line 1290
    :cond_8
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-eqz v3, :cond_9

    .line 1291
    new-instance v3, Ljava/util/ArrayList;

    const/4 v5, 0x1

    invoke-direct {v3, v5}, Ljava/util/ArrayList;-><init>(I)V

    .line 1292
    .local v3, "valueList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1293
    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v5, v4, v3}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpHeader(Ljava/lang/String;Ljava/util/List;)V

    .line 1297
    .end local v0    # "mno":Lcom/sec/internal/ims/util/Mno;
    .end local v1    # "headerValues":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v2    # "sb":Ljava/lang/StringBuilder;
    .end local v3    # "valueList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_9
    :goto_5
    return-void
.end method

.method public handleMSISDNDialog()V
    .locals 1

    .line 799
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mState:Lcom/sec/internal/ims/config/workflow/WorkflowBase$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$State;->handleMSISDNDialog()V

    .line 800
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 6
    .param p1, "msg"    # Landroid/os/Message;

    .line 537
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "message: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 538
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->addEventLog(Ljava/lang/String;)V

    .line 539
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eqz v0, :cond_3

    if-eq v0, v1, :cond_6

    const/4 v2, 0x2

    if-eq v0, v2, :cond_2

    const/4 v2, 0x6

    if-eq v0, v2, :cond_1

    const/4 v1, 0x7

    if-eq v0, v1, :cond_0

    .line 591
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "unknown message!!!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    .line 588
    :cond_0
    goto/16 :goto_0

    .line 581
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v2, "autoconfig dualsim"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 582
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->resetStorage()V

    .line 583
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->sendEmptyMessage(I)Z

    .line 584
    goto/16 :goto_0

    .line 576
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v1, "clearStorage"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 577
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->clearStorage()V

    .line 578
    goto/16 :goto_0

    .line 541
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v2, "forced startAutoConfig"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 542
    iget v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 543
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v2, :cond_4

    invoke-static {v0}, Lcom/sec/internal/ims/config/ImsUtil;->isRcsEur(Lcom/sec/internal/ims/util/Mno;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 544
    :cond_4
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->resetStorage()V

    .line 546
    :cond_5
    iput-boolean v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mStartForce:Z

    .line 549
    .end local v0    # "mno":Lcom/sec/internal/ims/util/Mno;
    :cond_6
    iget-boolean v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->sIsConfigOngoing:Z

    if-eqz v0, :cond_7

    .line 550
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v1, "AutoConfig:Already started"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 551
    goto :goto_0

    .line 553
    :cond_7
    iput-boolean v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->sIsConfigOngoing:Z

    .line 554
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v2, "AutoConfig:START"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 555
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPowerController:Lcom/sec/internal/ims/config/PowerController;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/PowerController;->lock()V

    .line 556
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getVersion()I

    move-result v0

    .line 557
    .local v0, "oldVersion":I
    iget v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->needScheduleAutoconfig(I)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 558
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->scheduleAutoconfig(I)V

    .line 560
    :cond_8
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getVersion()I

    move-result v2

    .line 561
    .local v2, "newVersion":I
    sget-object v3, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "oldVersion : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " newVersion : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 562
    sget-object v3, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v4, "AutoConfig:FINISH"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 563
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->setCompleted(Z)V

    .line 565
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mModuleHandler:Landroid/os/Handler;

    iget v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x3

    invoke-virtual {v1, v4, v3}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    .line 567
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mModuleHandler:Landroid/os/Handler;

    iget v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    .line 569
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 567
    invoke-virtual {p0, v4, v0, v2, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 570
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mStartForce:Z

    .line 571
    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPowerController:Lcom/sec/internal/ims/config/PowerController;

    invoke-virtual {v3}, Lcom/sec/internal/ims/config/PowerController;->release()V

    .line 572
    iput-boolean v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->sIsConfigOngoing:Z

    .line 573
    nop

    .line 593
    .end local v0    # "oldVersion":I
    .end local v2    # "newVersion":I
    :goto_0
    return-void
.end method

.method protected handleRcsProfileChange(Ljava/lang/String;)V
    .locals 6
    .param p1, "lastRcsProfile"    # Ljava/lang/String;

    .line 2333
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleRcsProfileChange"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2335
    iget v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    invoke-static {v0}, Lcom/sec/internal/ims/config/ImsUtil;->getRcsProfile(I)Ljava/lang/String;

    move-result-object v0

    .line 2337
    .local v0, "rcsProfile":Ljava/lang/String;
    iget v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    .line 2338
    .local v1, "mno":Lcom/sec/internal/ims/util/Mno;
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mContext:Landroid/content/Context;

    iget v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    .line 2339
    const-string/jumbo v4, "rcs_application_server"

    const-string v5, ""

    invoke-static {v2, v3, v4, v5}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 2341
    .local v2, "rcsAs":Ljava/lang/String;
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 2342
    invoke-virtual {v1}, Lcom/sec/internal/ims/util/Mno;->isVodafone()Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, "UP_1.0"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, "UP_2.0"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 2343
    :cond_0
    const-string v3, "jibe"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 2344
    const-string/jumbo v3, "sec"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 2345
    :cond_1
    sget-object v3, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v4, "There is RCS profile update found"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2346
    sget-object v3, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_TEMPORARY:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v3}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->setVersion(I)V

    .line 2347
    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    .line 2348
    .local v3, "current":Ljava/util/Date;
    invoke-virtual {v3}, Ljava/util/Date;->getTime()J

    move-result-wide v4

    invoke-virtual {p0, v4, v5}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->setNextAutoconfigTime(J)V

    .line 2349
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->setLastRcsProfile(Ljava/lang/String;)V

    .line 2351
    .end local v3    # "current":Ljava/util/Date;
    :cond_2
    return-void
.end method

.method protected handleResponse(Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    .locals 9
    .param p1, "response"    # Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;
    .param p2, "init"    # Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    .param p3, "fetch"    # Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    .param p4, "finish"    # Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/config/exception/InvalidHeaderException;,
            Lcom/sec/internal/ims/config/exception/UnknownStatusException;
        }
    .end annotation

    .line 1401
    const/4 v0, 0x0

    .line 1402
    .local v0, "next":Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    invoke-virtual {p1}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->getStatusCode()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->setLastErrorCode(I)V

    .line 1403
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handleResponse: mLastErrorCode: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getLastErrorCode()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1405
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getLastErrorCode()I

    move-result v1

    const/16 v2, 0xc8

    if-eq v1, v2, :cond_8

    const/16 v2, 0x193

    if-eq v1, v2, :cond_7

    const/16 v2, 0x1f4

    if-eq v1, v2, :cond_6

    const/16 v2, 0x1f7

    if-eq v1, v2, :cond_1

    const/16 v2, 0x1ff

    if-ne v1, v2, :cond_0

    .line 1460
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "proceed non-ps step"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1461
    move-object v0, p3

    .line 1462
    goto/16 :goto_1

    .line 1464
    :cond_0
    new-instance v1, Lcom/sec/internal/ims/config/exception/UnknownStatusException;

    const-string/jumbo v2, "unknown http status code"

    invoke-direct {v1, v2}, Lcom/sec/internal/ims/config/exception/UnknownStatusException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1423
    :cond_1
    const/4 v1, 0x0

    .line 1424
    .local v1, "retryAfter":Ljava/lang/String;
    const/4 v2, 0x0

    .line 1425
    .local v2, "date":Ljava/lang/String;
    const-wide/16 v3, 0x0

    .line 1427
    .local v3, "retryAfterTime":J
    :try_start_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->getHeader()Ljava/util/Map;

    move-result-object v5

    const-string v6, "Retry-After"

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    const/4 v6, 0x0

    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    move-object v1, v5

    .line 1428
    const-string v5, "[0-9]+"

    invoke-virtual {v1, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 1429
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    int-to-long v3, v5

    goto :goto_0

    .line 1431
    :cond_2
    invoke-virtual {p1}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->getHeader()Ljava/util/Map;

    move-result-object v5

    const-string v7, "Date"

    invoke-interface {v5, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    move-object v2, v5

    .line 1432
    new-instance v5, Ljava/text/SimpleDateFormat;

    const-string v6, "EEE, dd MMM yyyy HH:mm:ss ZZZZ"

    sget-object v7, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-direct {v5, v6, v7}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 1434
    .local v5, "dateFormat":Ljava/text/SimpleDateFormat;
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v6

    .line 1435
    .local v6, "cal":Ljava/util/Calendar;
    invoke-virtual {v5, v1}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    .line 1436
    invoke-virtual {v6}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v7

    move-wide v3, v7

    .line 1437
    invoke-virtual {v5, v2}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    .line 1438
    invoke-virtual {v6}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v7
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    sub-long/2addr v3, v7

    .line 1440
    .end local v5    # "dateFormat":Ljava/text/SimpleDateFormat;
    .end local v6    # "cal":Ljava/util/Calendar;
    :goto_0
    const-wide/16 v5, 0x0

    cmp-long v5, v3, v5

    if-gtz v5, :cond_3

    .line 1441
    const-wide/16 v3, 0xa

    .line 1453
    :cond_3
    nop

    .line 1454
    sget-object v5, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "retry after "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, " sec"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1455
    const-wide/16 v5, 0x3e8

    mul-long/2addr v5, v3

    invoke-virtual {p0, v5, v6}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->sleep(J)V

    .line 1456
    move-object v0, p2

    .line 1457
    goto/16 :goto_1

    .line 1448
    :catch_0
    move-exception v5

    .line 1449
    .local v5, "e":Ljava/text/ParseException;
    invoke-virtual {v5}, Ljava/text/ParseException;->getMessage()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_4

    .line 1450
    sget-object v6, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "retry after related header is invalid:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/text/ParseException;->getMessage()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1452
    :cond_4
    new-instance v6, Lcom/sec/internal/ims/config/exception/InvalidHeaderException;

    const-string/jumbo v7, "retry after related header is invalid"

    invoke-direct {v6, v7}, Lcom/sec/internal/ims/config/exception/InvalidHeaderException;-><init>(Ljava/lang/String;)V

    throw v6

    .line 1443
    .end local v5    # "e":Ljava/text/ParseException;
    :catch_1
    move-exception v5

    .line 1444
    .local v5, "e":Ljava/lang/IndexOutOfBoundsException;
    invoke-virtual {v5}, Ljava/lang/IndexOutOfBoundsException;->getMessage()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_5

    .line 1445
    sget-object v6, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "retry after related header do not exist:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/IndexOutOfBoundsException;->getMessage()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1447
    :cond_5
    new-instance v6, Lcom/sec/internal/ims/config/exception/InvalidHeaderException;

    const-string/jumbo v7, "retry after related header do not exist"

    invoke-direct {v6, v7}, Lcom/sec/internal/ims/config/exception/InvalidHeaderException;-><init>(Ljava/lang/String;)V

    throw v6

    .line 1418
    .end local v1    # "retryAfter":Ljava/lang/String;
    .end local v2    # "date":Ljava/lang/String;
    .end local v3    # "retryAfterTime":J
    .end local v5    # "e":Ljava/lang/IndexOutOfBoundsException;
    :cond_6
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v2, "fail. retry next boot"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1419
    move-object v0, p4

    .line 1420
    goto :goto_1

    .line 1412
    :cond_7
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "set version to 0. retry next boot"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1413
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_TEMPORARY:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->setOpMode(Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;Ljava/util/Map;)V

    .line 1414
    move-object v0, p4

    .line 1415
    goto :goto_1

    .line 1407
    :cond_8
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v2, "normal case"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1408
    move-object v0, p3

    .line 1409
    nop

    .line 1466
    :goto_1
    return-object v0
.end method

.method protected handleResponse(Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    .locals 7
    .param p1, "current"    # Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    .param p2, "errorCode"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/config/exception/InvalidHeaderException;,
            Lcom/sec/internal/ims/config/exception/UnknownStatusException;
        }
    .end annotation

    .line 1326
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleResponse: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1327
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->addEventLog(Ljava/lang/String;)V

    .line 1329
    const/4 v0, 0x0

    .line 1330
    .local v0, "next":Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    iput p2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mLastErrorCode:I

    .line 1331
    iget v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mLastErrorCode:I

    const/16 v2, 0x8

    if-eqz v1, :cond_7

    const/16 v3, 0xc8

    const/4 v4, 0x3

    if-eq v1, v3, :cond_4

    const/16 v3, 0x193

    if-eq v1, v3, :cond_3

    const/16 v3, 0x1f4

    if-eq v1, v3, :cond_2

    const/16 v3, 0x1f7

    if-eq v1, v3, :cond_1

    const/16 v3, 0x1ff

    if-eq v1, v3, :cond_0

    packed-switch v1, :pswitch_data_0

    .line 1394
    new-instance v1, Lcom/sec/internal/ims/config/exception/UnknownStatusException;

    const-string/jumbo v2, "unknown http status code"

    invoke-direct {v1, v2}, Lcom/sec/internal/ims/config/exception/UnknownStatusException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1389
    :pswitch_0
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v3, "Unknown Host error happened"

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1390
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v0

    .line 1391
    goto/16 :goto_0

    .line 1384
    :pswitch_1
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v3, "Socket error happened"

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1385
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v0

    .line 1386
    goto/16 :goto_0

    .line 1375
    :pswitch_2
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v3, "SSL error happened"

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1376
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v0

    .line 1377
    goto/16 :goto_0

    .line 1362
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v2, "The token isn\'t valid"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1363
    const-string v1, ""

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->setToken(Ljava/lang/String;)V

    .line 1364
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v0

    .line 1365
    goto/16 :goto_0

    .line 1355
    :cond_1
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getRetryAfter()J

    move-result-wide v1

    .line 1356
    .local v1, "retryAfterTime":J
    sget-object v3, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "retry after "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, " sec"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1357
    const-wide/16 v5, 0x3e8

    mul-long/2addr v5, v1

    invoke-virtual {p0, v5, v6}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->sleep(J)V

    .line 1358
    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v0

    .line 1359
    goto :goto_0

    .line 1350
    .end local v1    # "retryAfterTime":J
    :cond_2
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v3, "internal server error"

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1351
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v0

    .line 1352
    goto :goto_0

    .line 1344
    :cond_3
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "set version to zero"

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1345
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_TEMPORARY:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    const/4 v3, 0x0

    invoke-virtual {p0, v1, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->setOpMode(Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;Ljava/util/Map;)V

    .line 1346
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v0

    .line 1347
    goto :goto_0

    .line 1333
    :cond_4
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Normal case: current ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1334
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1333
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1335
    instance-of v1, p1, Lcom/sec/internal/ims/config/workflow/WorkflowBase$FetchHttp;

    if-eqz v1, :cond_5

    .line 1336
    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v0

    goto :goto_0

    .line 1337
    :cond_5
    instance-of v1, p1, Lcom/sec/internal/ims/config/workflow/WorkflowBase$FetchHttps;

    if-nez v1, :cond_6

    instance-of v1, p1, Lcom/sec/internal/ims/config/workflow/WorkflowBase$FetchOtp;

    if-eqz v1, :cond_8

    .line 1338
    :cond_6
    const/4 v1, 0x6

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v0

    goto :goto_0

    .line 1368
    :cond_7
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v3, "RCS configuration server is unreachable"

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1369
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v0

    .line 1370
    nop

    .line 1396
    :cond_8
    :goto_0
    return-object v0

    :pswitch_data_0
    .packed-switch 0x320
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected handleResponse2(Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    .locals 9
    .param p1, "init"    # Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    .param p2, "fetchHttps"    # Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    .param p3, "finish"    # Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/config/exception/InvalidHeaderException;,
            Lcom/sec/internal/ims/config/exception/UnknownStatusException;,
            Ljava/net/ConnectException;
        }
    .end annotation

    .line 1471
    const/4 v0, 0x0

    .line 1472
    .local v0, "next":Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/SharedInfo;->getHttpResponse()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->getStatusCode()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->setLastErrorCode(I)V

    .line 1473
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handleResponse2: mLastErrorCode: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getLastErrorCode()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1475
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getLastErrorCode()I

    move-result v1

    if-eqz v1, :cond_e

    const/16 v2, 0xc8

    if-eq v1, v2, :cond_d

    const/16 v2, 0x12d

    const/4 v3, 0x0

    if-eq v1, v2, :cond_c

    const/16 v2, 0x193

    if-eq v1, v2, :cond_b

    const/16 v2, 0x1f4

    if-eq v1, v2, :cond_a

    const/16 v2, 0x1f7

    if-eq v1, v2, :cond_4

    const/16 v2, 0x1ff

    if-eq v1, v2, :cond_2

    const/16 v2, 0x320

    if-eq v1, v2, :cond_1

    const/16 v2, 0x321

    if-eq v1, v2, :cond_0

    .line 1578
    new-instance v1, Lcom/sec/internal/ims/config/exception/UnknownStatusException;

    const-string/jumbo v2, "unknown http status code"

    invoke-direct {v1, v2}, Lcom/sec/internal/ims/config/exception/UnknownStatusException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1574
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Connect exception, please retry"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1575
    new-instance v1, Ljava/net/ConnectException;

    const-string v2, "Connection failed"

    invoke-direct {v1, v2}, Ljava/net/ConnectException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1569
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v2, "SSL handshake failed"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1570
    move-object v0, p3

    .line 1571
    goto/16 :goto_1

    .line 1549
    :cond_2
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v2, "RCC07_RCS 5.1 Specification 2.3.3.4.2.1 - The token is no longer valid"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1550
    const-string v1, ""

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->setToken(Ljava/lang/String;)V

    .line 1552
    iget v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    invoke-static {v1}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v1

    .line 1553
    .local v1, "mnoStrategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    const-string/jumbo v2, "ps_only_network"

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 1554
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mModuleHandler:Landroid/os/Handler;

    const/4 v4, 0x3

    invoke-virtual {v2, v4}, Landroid/os/Handler;->removeMessages(I)V

    .line 1555
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mModuleHandler:Landroid/os/Handler;

    iget v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    .line 1557
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 1555
    invoke-virtual {p0, v4, v3, v3, v5}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 1559
    :cond_3
    move-object v0, p1

    .line 1560
    goto/16 :goto_1

    .line 1501
    .end local v1    # "mnoStrategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    :cond_4
    const/4 v1, 0x0

    .line 1502
    .local v1, "retryAfter":Ljava/lang/String;
    const/4 v2, 0x0

    .line 1503
    .local v2, "date":Ljava/lang/String;
    const-wide/16 v4, 0x0

    .line 1505
    .local v4, "retryAfterTime":J
    :try_start_0
    iget-object v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v6}, Lcom/sec/internal/ims/config/SharedInfo;->getHttpResponse()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->getHeader()Ljava/util/Map;

    move-result-object v6

    const-string v7, "Retry-After"

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    .line 1506
    invoke-interface {v6, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    move-object v1, v6

    .line 1507
    const-string v6, "[0-9]+"

    invoke-virtual {v1, v6}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 1508
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    int-to-long v3, v3

    .end local v4    # "retryAfterTime":J
    .local v3, "retryAfterTime":J
    goto :goto_0

    .line 1510
    .end local v3    # "retryAfterTime":J
    .restart local v4    # "retryAfterTime":J
    :cond_5
    iget-object v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v6}, Lcom/sec/internal/ims/config/SharedInfo;->getHttpResponse()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->getHeader()Ljava/util/Map;

    move-result-object v6

    const-string v7, "Date"

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    invoke-interface {v6, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    move-object v2, v3

    .line 1511
    new-instance v3, Ljava/text/SimpleDateFormat;

    const-string v6, "EEE, dd MMM yyyy HH:mm:ss ZZZZ"

    sget-object v7, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-direct {v3, v6, v7}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 1513
    .local v3, "dateFormat":Ljava/text/SimpleDateFormat;
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v6

    .line 1514
    .local v6, "cal":Ljava/util/Calendar;
    invoke-virtual {v3, v1}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    .line 1515
    invoke-virtual {v6}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v7

    move-wide v4, v7

    .line 1516
    invoke-virtual {v3, v2}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    .line 1517
    invoke-virtual {v6}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v7
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    sub-long/2addr v4, v7

    move-wide v3, v4

    .line 1519
    .end local v4    # "retryAfterTime":J
    .end local v6    # "cal":Ljava/util/Calendar;
    .local v3, "retryAfterTime":J
    :goto_0
    const-wide/16 v5, 0x0

    cmp-long v5, v3, v5

    if-gtz v5, :cond_6

    .line 1520
    const-wide/16 v3, 0xa

    .line 1532
    :cond_6
    nop

    .line 1534
    sget-object v5, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "retry after "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, " sec"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1535
    const-wide/16 v5, 0x3e8

    mul-long/2addr v5, v3

    invoke-virtual {p0, v5, v6}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->sleep(J)V

    .line 1538
    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mContext:Landroid/content/Context;

    invoke-static {v5}, Lcom/sec/internal/ims/util/Mno;->fromSim(Landroid/content/Context;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v5

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    if-ne v5, v6, :cond_7

    .line 1539
    sget-object v5, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v6, "CMCC - next init"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1540
    move-object v0, p1

    goto/16 :goto_1

    .line 1542
    :cond_7
    move-object v0, p2

    .line 1544
    goto/16 :goto_1

    .line 1527
    .end local v3    # "retryAfterTime":J
    .restart local v4    # "retryAfterTime":J
    :catch_0
    move-exception v3

    .line 1528
    .local v3, "e":Ljava/text/ParseException;
    invoke-virtual {v3}, Ljava/text/ParseException;->getMessage()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_8

    .line 1529
    sget-object v6, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "retry after related header is invalid:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/text/ParseException;->getMessage()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1531
    :cond_8
    new-instance v6, Lcom/sec/internal/ims/config/exception/InvalidHeaderException;

    const-string/jumbo v7, "retry after related header is invalid"

    invoke-direct {v6, v7}, Lcom/sec/internal/ims/config/exception/InvalidHeaderException;-><init>(Ljava/lang/String;)V

    throw v6

    .line 1522
    .end local v3    # "e":Ljava/text/ParseException;
    :catch_1
    move-exception v3

    .line 1523
    .local v3, "e":Ljava/lang/IndexOutOfBoundsException;
    invoke-virtual {v3}, Ljava/lang/IndexOutOfBoundsException;->getMessage()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_9

    .line 1524
    sget-object v6, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "retry after related header do not exist:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/IndexOutOfBoundsException;->getMessage()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1526
    :cond_9
    new-instance v6, Lcom/sec/internal/ims/config/exception/InvalidHeaderException;

    const-string/jumbo v7, "retry after related header do not exist"

    invoke-direct {v6, v7}, Lcom/sec/internal/ims/config/exception/InvalidHeaderException;-><init>(Ljava/lang/String;)V

    throw v6

    .line 1496
    .end local v1    # "retryAfter":Ljava/lang/String;
    .end local v2    # "date":Ljava/lang/String;
    .end local v3    # "e":Ljava/lang/IndexOutOfBoundsException;
    .end local v4    # "retryAfterTime":J
    :cond_a
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v2, "fail. retry next boot"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1497
    move-object v0, p3

    .line 1498
    goto :goto_1

    .line 1490
    :cond_b
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "set version to 0. retry next boot"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1491
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_TEMPORARY:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->setOpMode(Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;Ljava/util/Map;)V

    .line 1492
    move-object v0, p3

    .line 1493
    goto :goto_1

    .line 1482
    :cond_c
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v2, "http redirects"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1483
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/SharedInfo;->getHttpResponse()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->getHeader()Ljava/util/Map;

    move-result-object v1

    const-string v2, "Location"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 1484
    .local v1, "newUrl":Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/config/SharedInfo;->setUrl(Ljava/lang/String;)V

    .line 1485
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mHttpRedirect:Z

    .line 1486
    move-object v0, p1

    .line 1487
    goto :goto_1

    .line 1477
    .end local v1    # "newUrl":Ljava/lang/String;
    :cond_d
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v2, "normal case"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1478
    move-object v0, p2

    .line 1479
    goto :goto_1

    .line 1564
    :cond_e
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v2, "RCS configuration server is unreachable. retry next boot"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1565
    move-object v0, p3

    .line 1566
    nop

    .line 1580
    :goto_1
    return-object v0
.end method

.method protected handleSwVersionChange(Ljava/lang/String;)V
    .locals 4
    .param p1, "lastSwVersion"    # Ljava/lang/String;

    .line 2318
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleSwVersionChange"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2320
    iget v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 2321
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v1, Lcom/sec/internal/ims/config/ConfigContract$BUILD;->TERMINAL_SW_VERSION:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->BELL:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_0

    .line 2322
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 2323
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "there is fota upgrade found"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2325
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    .line 2326
    .local v1, "current":Ljava/util/Date;
    invoke-virtual {v1}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    invoke-virtual {p0, v2, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->setNextAutoconfigTime(J)V

    .line 2327
    sget-object v2, Lcom/sec/internal/ims/config/ConfigContract$BUILD;->TERMINAL_SW_VERSION:Ljava/lang/String;

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->setLastSwVersion(Ljava/lang/String;)V

    .line 2328
    iget v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    sget-object v3, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;->CHANGE_SWVERSION:Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    invoke-virtual {p0, v2, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->setAcsTryReason(ILcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;)V

    .line 2330
    .end local v1    # "current":Ljava/util/Date;
    :cond_1
    return-void
.end method

.method public init()V
    .locals 1

    .line 691
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mState:Lcom/sec/internal/ims/config/workflow/WorkflowBase$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$State;->init()V

    .line 692
    return-void
.end method

.method protected initStorage()Z
    .locals 8

    .line 1694
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v1, "initStorage()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1695
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->getState()I

    move-result v0

    const-string v1, ""

    const/4 v2, 0x1

    if-eq v0, v2, :cond_4

    .line 1696
    const/16 v0, 0x1e

    .line 1697
    .local v0, "retryCount":I
    :goto_0
    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    invoke-interface {v3}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->isReady()Z

    move-result v3

    const-wide/16 v4, 0x3e8

    if-nez v3, :cond_0

    if-lez v0, :cond_0

    .line 1698
    sget-object v3, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "wait telephony ready :"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1699
    invoke-virtual {p0, v4, v5}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->sleep(J)V

    .line 1700
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 1702
    :cond_0
    iput-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mIdentity:Ljava/lang/String;

    .line 1703
    :goto_1
    if-lez v0, :cond_2

    .line 1704
    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    iget v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    invoke-interface {v3, v6}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getIdentityByPhoneId(I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mIdentity:Ljava/lang/String;

    .line 1705
    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mIdentity:Ljava/lang/String;

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    .line 1706
    sget-object v3, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v4, "initStorage. getIdentityByPhoneId is valid"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1707
    goto :goto_2

    .line 1709
    :cond_1
    sget-object v3, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "wait identity ready :"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1710
    invoke-virtual {p0, v4, v5}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->sleep(J)V

    .line 1711
    add-int/lit8 v0, v0, -0x1

    goto :goto_1

    .line 1713
    :cond_2
    :goto_2
    if-gtz v0, :cond_3

    .line 1714
    const/4 v1, 0x0

    return v1

    .line 1716
    :cond_3
    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mIdentity:Ljava/lang/String;

    invoke-static {v3}, Lcom/sec/internal/ims/config/ImsUtil;->hashMD5(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1717
    .local v3, "hashedIdentity":Ljava/lang/String;
    sget-object v4, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "open storage mIdentity: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mIdentity:Ljava/lang/String;

    invoke-static {v6}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1718
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " open storage: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mIdentity:Ljava/lang/String;

    invoke-static {v5}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->addEventLog(Ljava/lang/String;)V

    .line 1719
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mContext:Landroid/content/Context;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "config_"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iget v7, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    invoke-interface {v4, v5, v6, v7}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->open(Landroid/content/Context;Ljava/lang/String;I)V

    .line 1723
    .end local v0    # "retryCount":I
    .end local v3    # "hashedIdentity":Ljava/lang/String;
    :cond_4
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->checkStorage()V

    .line 1724
    iget v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 1725
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mContext:Landroid/content/Context;

    iget v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    .line 1726
    const-string/jumbo v5, "rcs_application_server"

    invoke-static {v3, v4, v5, v1}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1728
    .local v1, "rcsAs":Ljava/lang/String;
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->TCE:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v3, :cond_5

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v3, :cond_5

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->SPRINT:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v3, :cond_5

    const-string v3, "jibe"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    .line 1729
    const-string/jumbo v3, "sec"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 1730
    :cond_5
    const/4 v3, 0x0

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->checkSetToGS(Ljava/util/Map;)V

    .line 1731
    iput-boolean v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mIsUsingcheckSetToGS:Z

    .line 1733
    :cond_6
    return v2
.end method

.method protected initUrl()Ljava/lang/String;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/config/exception/NoInitialDataException;
        }
    .end annotation

    .line 1114
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getMcc()Ljava/lang/String;

    move-result-object v0

    .line 1115
    .local v0, "mcc":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    invoke-interface {v1}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getMnc()Ljava/lang/String;

    move-result-object v1

    .line 1117
    .local v1, "mnc":Ljava/lang/String;
    if-eqz v0, :cond_2

    if-eqz v1, :cond_2

    .line 1120
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mContext:Landroid/content/Context;

    iget v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    .line 1121
    const-string v4, ""

    const-string/jumbo v5, "rcs_custom_config_server_url"

    invoke-static {v2, v3, v5, v4}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1122
    .local v2, "url":Ljava/lang/String;
    iget v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->isConfigProxy(I)Z

    move-result v3

    const-string v5, "<MNC>"

    const-string v6, "<MCC>"

    if-eqz v3, :cond_0

    .line 1123
    const-string v3, "http://localhost:1080/cookie/mnc<MNC>/mcc<MCC>/"

    invoke-virtual {v3, v6, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v5, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    .line 1125
    :cond_0
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 1126
    const-string v3, "http://config.rcs.mnc<MNC>.mcc<MCC>.pub.3gppnetwork.org"

    invoke-virtual {v3, v6, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v5, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 1128
    sget-object v3, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "url: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "https?://"

    invoke-virtual {v2, v6, v4}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1130
    :try_start_0
    invoke-virtual {v2, v6, v4}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v3

    .line 1131
    .local v3, "netAddr":Ljava/net/InetAddress;
    sget-object v4, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "addr: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/net/InetAddress;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1135
    nop

    .end local v3    # "netAddr":Ljava/net/InetAddress;
    goto :goto_0

    .line 1132
    :catch_0
    move-exception v3

    .line 1133
    .local v3, "e":Ljava/net/UnknownHostException;
    invoke-virtual {v3}, Ljava/net/UnknownHostException;->printStackTrace()V

    .line 1134
    new-instance v4, Lcom/sec/internal/ims/config/exception/NoInitialDataException;

    const-string v5, "connection is not prepared"

    invoke-direct {v4, v5}, Lcom/sec/internal/ims/config/exception/NoInitialDataException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 1137
    .end local v3    # "e":Ljava/net/UnknownHostException;
    :cond_1
    :goto_0
    return-object v2

    .line 1118
    .end local v2    # "url":Ljava/lang/String;
    :cond_2
    new-instance v2, Lcom/sec/internal/ims/config/exception/NoInitialDataException;

    const-string v3, "MCC or MNC is not prepared"

    invoke-direct {v2, v3}, Lcom/sec/internal/ims/config/exception/NoInitialDataException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method protected isConfigProxy(I)Z
    .locals 8
    .param p1, "phoneId"    # I

    .line 1141
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mContext:Landroid/content/Context;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/config/ImsUtil;->getAutoconfigSourceWithFeature(Landroid/content/Context;II)I

    move-result v0

    .line 1143
    .local v0, "autoConfigSource":I
    const/4 v2, 0x1

    if-eq v0, v2, :cond_0

    .line 1144
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v3, "config proxy is disabled."

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1145
    return v1

    .line 1148
    :cond_0
    const/4 v1, 0x0

    .line 1150
    .local v1, "response":Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;
    const/4 v3, 0x0

    .local v3, "retry":I
    :goto_0
    const/16 v4, 0xf

    if-ge v3, v4, :cond_2

    .line 1152
    :try_start_0
    new-instance v4, Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-direct {v4}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;-><init>()V

    .line 1153
    .local v4, "http":Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;
    const-string v5, "http://127.0.0.1:1080/test/"

    invoke-interface {v4, v5}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;->open(Ljava/lang/String;)Z

    .line 1154
    invoke-interface {v4}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;->request()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v5

    move-object v1, v5

    .line 1155
    invoke-interface {v4}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;->close()Z

    .line 1157
    if-eqz v1, :cond_1

    .line 1158
    invoke-virtual {v1}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->getStatusCode()I

    move-result v5

    const/16 v6, 0xc8

    if-ne v5, v6, :cond_1

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->getBody()[B

    move-result-object v5

    if-eqz v5, :cond_1

    .line 1159
    new-instance v5, Ljava/lang/String;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->getBody()[B

    move-result-object v6

    const-string/jumbo v7, "utf-8"

    invoke-direct {v5, v6, v7}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    const-string v6, "89148ec7-de3f-42de-b2c5-b33298e1f4c6"

    .line 1160
    invoke-virtual {v5, v6}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v5, :cond_1

    .line 1162
    return v2

    .line 1168
    .end local v4    # "http":Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;
    :cond_1
    goto :goto_1

    .line 1166
    :catch_0
    move-exception v4

    .line 1167
    .local v4, "e":Ljava/lang/Exception;
    invoke-virtual {v4}, Ljava/lang/Exception;->printStackTrace()V

    .line 1170
    .end local v4    # "e":Ljava/lang/Exception;
    :goto_1
    const-wide/16 v4, 0x7d0

    invoke-virtual {p0, v4, v5}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->sleep(J)V

    .line 1171
    sget-object v4, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "config proxy is enabled and got exception - retrying("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ")..."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1150
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1174
    .end local v3    # "retry":I
    :cond_2
    return v2
.end method

.method protected isCookie(Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;)Z
    .locals 9
    .param p1, "response"    # Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    .line 1191
    invoke-virtual {p1}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->getHeader()Ljava/util/Map;

    move-result-object v0

    const-string v1, "Set-Cookie"

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1192
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v1, "cookie exist."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1195
    :try_start_0
    new-instance v0, Ljava/net/URI;

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    .line 1196
    .local v0, "uri":Ljava/net/URI;
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mCookieManager:Ljava/net/CookieManager;

    invoke-virtual {v1}, Ljava/net/CookieManager;->getCookieStore()Ljava/net/CookieStore;

    move-result-object v1

    .line 1197
    .local v1, "cookieStore":Ljava/net/CookieStore;
    invoke-interface {v1, v0}, Ljava/net/CookieStore;->get(Ljava/net/URI;)Ljava/util/List;

    move-result-object v2

    .line 1199
    .local v2, "cookies":Ljava/util/List;, "Ljava/util/List<Ljava/net/HttpCookie;>;"
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/net/HttpCookie;

    .line 1200
    .local v4, "cookie":Ljava/net/HttpCookie;
    sget-object v5, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "cookie name:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/net/HttpCookie;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1201
    sget-object v5, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "cookie value:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/net/HttpCookie;->getValue()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1202
    sget-object v5, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "cookie domain:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/net/HttpCookie;->getDomain()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1203
    sget-object v5, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "cookie path:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/net/HttpCookie;->getPath()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1204
    sget-object v5, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "cookie max age:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/net/HttpCookie;->getMaxAge()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/net/URISyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1205
    nop

    .end local v4    # "cookie":Ljava/net/HttpCookie;
    goto/16 :goto_0

    .line 1208
    .end local v1    # "cookieStore":Ljava/net/CookieStore;
    .end local v2    # "cookies":Ljava/util/List;, "Ljava/util/List<Ljava/net/HttpCookie;>;"
    :cond_0
    goto :goto_1

    .line 1206
    .end local v0    # "uri":Ljava/net/URI;
    :catch_0
    move-exception v0

    .line 1207
    .local v0, "e":Ljava/net/URISyntaxException;
    invoke-virtual {v0}, Ljava/net/URISyntaxException;->printStackTrace()V

    .line 1209
    .end local v0    # "e":Ljava/net/URISyntaxException;
    :goto_1
    const/4 v0, 0x1

    return v0

    .line 1211
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v1, "no cookie."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1212
    const v0, 0x13020008

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ",NOC"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 1213
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ": no cookie."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->addEventLog(Ljava/lang/String;)V

    .line 1214
    const/4 v0, 0x0

    return v0
.end method

.method protected isNetworkAvailable()Z
    .locals 5

    .line 596
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mContext:Landroid/content/Context;

    iget v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    invoke-static {v0, v1}, Lcom/sec/internal/ims/config/ConfigModule;->getNetworkType(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    .line 597
    .local v0, "networkType":Ljava/lang/String;
    const-string v1, "internet"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mModuleHandler:Landroid/os/Handler;

    check-cast v1, Lcom/sec/internal/ims/config/ConfigModule;

    iget v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    .line 598
    invoke-virtual {v1, v3, v2}, Lcom/sec/internal/ims/config/ConfigModule;->getAvailableNetworkForNetworkType(II)Landroid/net/Network;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 600
    return v2

    .line 603
    :cond_0
    const-string v1, "ims"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mModuleHandler:Landroid/os/Handler;

    check-cast v1, Lcom/sec/internal/ims/config/ConfigModule;

    iget v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    const/4 v4, 0x2

    .line 604
    invoke-virtual {v1, v3, v4}, Lcom/sec/internal/ims/config/ConfigModule;->getAvailableNetworkForNetworkType(II)Landroid/net/Network;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 606
    return v2

    .line 609
    :cond_1
    const-string/jumbo v1, "wifi"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mModuleHandler:Landroid/os/Handler;

    check-cast v1, Lcom/sec/internal/ims/config/ConfigModule;

    iget v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    const/4 v4, 0x3

    .line 610
    invoke-virtual {v1, v3, v4}, Lcom/sec/internal/ims/config/ConfigModule;->getAvailableNetworkForNetworkType(II)Landroid/net/Network;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 612
    return v2

    .line 614
    :cond_2
    const/4 v1, 0x0

    return v1
.end method

.method protected isSmsAppDefault()Z
    .locals 6

    .line 1300
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v1, "get default sms app."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1301
    const/4 v0, 0x0

    .line 1303
    .local v0, "defaultSmsApp":Ljava/lang/String;
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mContext:Landroid/content/Context;

    invoke-static {v1}, Landroid/provider/Telephony$Sms;->getDefaultSmsPackage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v1

    .line 1306
    goto :goto_0

    .line 1304
    :catch_0
    move-exception v1

    .line 1305
    .local v1, "e":Ljava/lang/Exception;
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Failed to getDefaultSmsPackage: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1308
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_0
    if-nez v0, :cond_0

    .line 1309
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v2, "default sms app is null"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1310
    const/4 v1, 0x0

    return v1

    .line 1312
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/sec/internal/ims/rcs/util/RcsUtils;->getMsgAppPkgName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 1313
    .local v1, "samsungPackage":Ljava/lang/String;
    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    .line 1314
    .local v2, "result":Z
    sget-object v3, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "default sms app:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " samsungPackage:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1315
    sget-object v3, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "isDefaultMessageAppInUse : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1316
    return v2
.end method

.method public loadCurConfig(Z)V
    .locals 1
    .param p1, "isAcsCompleted"    # Z

    .line 776
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mState:Lcom/sec/internal/ims/config/workflow/WorkflowBase$State;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$State;->loadCurConfig(Z)V

    .line 777
    return-void
.end method

.method protected needScheduleAutoconfig(I)Z
    .locals 5
    .param p1, "simslot"    # I

    .line 2231
    const/4 v0, 0x1

    .line 2233
    .local v0, "needScheduleAutoconfig":Z
    invoke-static {p1}, Lcom/sec/internal/ims/util/OmcCode;->isTmpSimSwap(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2234
    invoke-static {}, Lcom/samsung/android/feature/SemCscFeature;->getInstance()Lcom/samsung/android/feature/SemCscFeature;

    move-result-object v1

    iget v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    .line 2235
    const-string v3, "CscFeature_GMS_SetClientIDBaseMs"

    invoke-virtual {v1, v2, v3}, Lcom/samsung/android/feature/SemCscFeature;->getString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "samsung"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x1

    xor-int/2addr v1, v2

    .line 2236
    .local v1, "SupportCarrierVersion":Z
    const-string/jumbo v3, "ril.official_cscver"

    const-string v4, ""

    invoke-static {v3, v4}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 2237
    .local v3, "cscVer":Ljava/lang/String;
    if-ne v1, v2, :cond_0

    .line 2238
    const-string v2, "OVF"

    invoke-virtual {v3, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "ODX"

    invoke-virtual {v3, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 2239
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v4, "needScheduleAutoconfig: Temporal SIM swapped, skip autoconfiguration"

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2241
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_TEMPORARY:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->setVersion(I)V

    .line 2242
    const/4 v0, 0x0

    .line 2245
    .end local v1    # "SupportCarrierVersion":Z
    .end local v3    # "cscVer":Ljava/lang/String;
    :cond_0
    return v0
.end method

.method public onBootCompleted()V
    .locals 1

    .line 804
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mState:Lcom/sec/internal/ims/config/workflow/WorkflowBase$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$State;->onBootCompleted()V

    .line 805
    return-void
.end method

.method public onDefaultSmsPackageChanged()V
    .locals 1

    .line 809
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mState:Lcom/sec/internal/ims/config/workflow/WorkflowBase$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$State;->onDefaultSmsPackageChanged()V

    .line 810
    return-void
.end method

.method public reInitIfNeeded()V
    .locals 0

    .line 1738
    return-void
.end method

.method public read(Ljava/lang/String;)Ljava/util/Map;
    .locals 1
    .param p1, "path"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 733
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mState:Lcom/sec/internal/ims/config/workflow/WorkflowBase$State;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$State;->read(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public registerAutoConfigurationListener(Lcom/sec/ims/IAutoConfigurationListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/sec/ims/IAutoConfigurationListener;

    .line 750
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mState:Lcom/sec/internal/ims/config/workflow/WorkflowBase$State;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$State;->registerAutoConfigurationListener(Lcom/sec/ims/IAutoConfigurationListener;)V

    .line 751
    return-void
.end method

.method protected removeToken()I
    .locals 2

    .line 2025
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    const-string/jumbo v1, "root/token/token"

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->delete(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method protected resetStorage()V
    .locals 1

    .line 1896
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->close()V

    .line 1897
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->initStorage()Z

    .line 1898
    return-void
.end method

.method protected scheduleAutoconfig(I)V
    .locals 9
    .param p1, "currentVersion"    # I

    .line 633
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "scheduleAutoconfig enter"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 634
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getVersionFromServer()I

    move-result v0

    .line 635
    .local v0, "versionFromServer":I
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "scheduleAutoconfig: getOpMode(): "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getOpMode()Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " currentVersion: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " getVersionBackup(): "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 637
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getVersionBackup()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " versionFromServer: "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 635
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 639
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getOpMode()Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 641
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getVersionBackup()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 639
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->addEventLog(Ljava/lang/String;)V

    .line 643
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ",OP:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getOpMode()Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ",CV:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ",BV:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 644
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getVersionBackup()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ",SV:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 643
    const/high16 v2, 0x13020000

    invoke-static {v2, v1}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 645
    iget-boolean v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mStartForce:Z

    if-eqz v1, :cond_0

    .line 646
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->cancelValidityTimer()V

    .line 647
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Query autoconfig server now: force"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 648
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->work()V

    goto/16 :goto_3

    .line 649
    :cond_0
    const/4 v1, -0x1

    if-eq p1, v1, :cond_8

    if-ne v0, v1, :cond_1

    goto/16 :goto_2

    .line 651
    :cond_1
    const/4 v1, -0x2

    if-eq p1, v1, :cond_7

    if-ne v0, v1, :cond_2

    goto/16 :goto_1

    .line 658
    :cond_2
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getNextAutoconfigTime()J

    move-result-wide v1

    .line 659
    .local v1, "nextAutoconfigTime":J
    sget-object v3, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "nextAutoconfigTime="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 660
    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    .line 662
    .local v3, "current":Ljava/util/Date;
    invoke-virtual {v3}, Ljava/util/Date;->getTime()J

    move-result-wide v4

    sub-long v4, v1, v4

    const-wide/16 v6, 0x3e8

    div-long/2addr v4, v6

    long-to-int v4, v4

    .line 663
    .local v4, "remainValidity":I
    sget-object v5, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "remainValidity="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 664
    if-gtz v4, :cond_5

    .line 665
    const/4 v5, 0x1

    .line 666
    .local v5, "needQuery":Z
    iget v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    invoke-static {v6}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v6

    .line 667
    .local v6, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v7, Lcom/sec/internal/ims/util/Mno;->TCE:Lcom/sec/internal/ims/util/Mno;

    if-ne v6, v7, :cond_3

    .line 668
    sget-object v7, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v8, "waiting for query autoconfig"

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 669
    iget-object v7, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mDialog:Lcom/sec/internal/ims/config/interfaces/IDialogAdapter;

    invoke-interface {v7}, Lcom/sec/internal/ims/config/interfaces/IDialogAdapter;->getNextCancel()Z

    move-result v5

    .line 671
    :cond_3
    if-eqz v5, :cond_4

    .line 672
    sget-object v7, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v8, "Query autoconfig server now"

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 673
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->work()V

    goto :goto_0

    .line 675
    :cond_4
    sget-object v7, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v8, "Query autoconfig server - cancel by user"

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 676
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getVersion()I

    move-result v7

    if-lez v7, :cond_6

    .line 677
    sget-object v7, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_TEMPORARY:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v7}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v7

    invoke-virtual {p0, v7}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->setVersion(I)V

    goto :goto_0

    .line 680
    .end local v5    # "needQuery":Z
    .end local v6    # "mno":Lcom/sec/internal/ims/util/Mno;
    :cond_5
    const-wide/16 v5, 0x0

    cmp-long v5, v1, v5

    if-lez v5, :cond_6

    .line 681
    sget-object v5, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Query autoconfig server after "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " seconds"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 682
    const v5, 0x13020007

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget v8, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ",RVAL:"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 683
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v6, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ": Query autoconfig server after "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->addEventLog(Ljava/lang/String;)V

    .line 684
    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->setValidityTimer(I)V

    goto :goto_3

    .line 680
    :cond_6
    :goto_0
    goto :goto_3

    .line 652
    .end local v1    # "nextAutoconfigTime":J
    .end local v3    # "current":Ljava/util/Date;
    .end local v4    # "remainValidity":I
    :cond_7
    :goto_1
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mStartForce:Z

    .line 653
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Autoconfig version is -2. If scheduleAutoconfig was called, it means that user enabled RCS in settings. Force autoconfig."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 655
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->scheduleAutoconfig(I)V

    .line 656
    return-void

    .line 650
    :cond_8
    :goto_2
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Skip querying autoconfig server since current version is -1"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 687
    :goto_3
    return-void
.end method

.method public sendMsisdnNumber(Ljava/lang/String;)V
    .locals 1
    .param p1, "value"    # Ljava/lang/String;

    .line 766
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mState:Lcom/sec/internal/ims/config/workflow/WorkflowBase$State;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$State;->sendMsisdnNumber(Ljava/lang/String;)V

    .line 767
    return-void
.end method

.method public sendVerificationCode(Ljava/lang/String;)V
    .locals 2
    .param p1, "value"    # Ljava/lang/String;

    .line 760
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",VC:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const v1, 0x13020002

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 761
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mState:Lcom/sec/internal/ims/config/workflow/WorkflowBase$State;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$State;->sendVerificationCode(Ljava/lang/String;)V

    .line 762
    return-void
.end method

.method public setAcsTryReason(ILcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;)V
    .locals 1
    .param p1, "phoneId"    # I
    .param p2, "autoconfigTryReason"    # Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    .line 2418
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mModuleHandler:Landroid/os/Handler;

    check-cast v0, Lcom/sec/internal/ims/config/ConfigModule;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/config/ConfigModule;->setAcsTryReason(ILcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;)V

    .line 2419
    return-void
.end method

.method protected setCompleted(Z)V
    .locals 5
    .param p1, "value"    # Z

    .line 1920
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 1921
    .local v0, "data":Landroid/content/ContentValues;
    invoke-static {p1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v1

    const-string v2, "info/completed"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1922
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/config/ConfigProvider;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v2}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "simslot"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    .line 1924
    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1923
    invoke-virtual {v2, v3}, Landroid/net/Uri$Builder;->fragment(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v2

    .line 1924
    invoke-virtual {v2}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v2

    .line 1922
    invoke-virtual {v1, v2, v0}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    .line 1925
    return-void
.end method

.method protected setLastErrorCode(I)V
    .locals 2
    .param p1, "error"    # I

    .line 1320
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",LEC:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const v1, 0x13020001

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 1321
    iput p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mLastErrorCode:I

    .line 1322
    return-void
.end method

.method protected setLastRcsProfile(Ljava/lang/String;)V
    .locals 4
    .param p1, "rcsProfile"    # Ljava/lang/String;

    .line 2164
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mContext:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "rcsprofile_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 2165
    .local v0, "sp":Landroid/content/SharedPreferences;
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "setLastRcsProfile:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2166
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 2167
    .local v1, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v2, "lastRcsProfile"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 2168
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2169
    return-void
.end method

.method protected setLastSwVersion(Ljava/lang/String;)V
    .locals 4
    .param p1, "swVersion"    # Ljava/lang/String;

    .line 2148
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mContext:Landroid/content/Context;

    const-string/jumbo v1, "workflowbase"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 2149
    .local v0, "sp":Landroid/content/SharedPreferences;
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "setLastSwVersion:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2151
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 2152
    .local v1, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v2, "lastSwVersion"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 2153
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2154
    return-void
.end method

.method public setMsisdnMsguiDisplay(Ljava/lang/String;)V
    .locals 2
    .param p1, "value"    # Ljava/lang/String;

    .line 2294
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "setMsisdnMsguiDisplay"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2295
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    const-string v1, "info/msisdn/msgui_display"

    invoke-interface {v0, v1, p1}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->write(Ljava/lang/String;Ljava/lang/String;)Z

    .line 2296
    return-void
.end method

.method public setMsisdnSkipCount(I)V
    .locals 3
    .param p1, "count"    # I

    .line 2269
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "setMsisdnSkipValue"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2270
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "info/msisdn/skip_count"

    invoke-interface {v0, v2, v1}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->write(Ljava/lang/String;Ljava/lang/String;)Z

    .line 2271
    return-void
.end method

.method protected setMsisdnValue(Ljava/lang/String;)V
    .locals 5
    .param p1, "msisdnValue"    # Ljava/lang/String;

    .line 2308
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setMsisdnValue: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2309
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mSharedPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 2310
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "msisdnValue"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    invoke-interface {v3}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getImsi()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 2311
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mSharedPreferences:Landroid/content/SharedPreferences;

    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    const-string v4, "msisdnArray"

    invoke-interface {v1, v4, v3}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->msisdnKeys:Ljava/util/Set;

    .line 2312
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->msisdnKeys:Ljava/util/Set;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    invoke-interface {v2}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getImsi()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 2313
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->msisdnKeys:Ljava/util/Set;

    invoke-interface {v0, v4, v1}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    .line 2314
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2315
    return-void
.end method

.method public setNetwork(Landroid/net/Network;I)V
    .locals 2
    .param p1, "network"    # Landroid/net/Network;
    .param p2, "networkType"    # I

    .line 786
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Set it in strategy if required"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 787
    return-void
.end method

.method protected setNextAutoconfigTime(J)V
    .locals 3
    .param p1, "timestamp"    # J

    .line 2119
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    const-string v2, "info/next_autoconfig_time"

    invoke-interface {v0, v2, v1}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->write(Ljava/lang/String;Ljava/lang/String;)Z

    .line 2120
    return-void
.end method

.method protected setNextAutoconfigTimeFromValidity(I)V
    .locals 7
    .param p1, "validity"    # I

    .line 2123
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setNextAutoconfigTimeFromValidity:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2124
    if-lez p1, :cond_0

    .line 2125
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    .line 2126
    .local v0, "current":Ljava/util/Date;
    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v1

    int-to-long v3, p1

    const-wide/16 v5, 0x3e8

    mul-long/2addr v3, v5

    add-long/2addr v1, v3

    invoke-virtual {p0, v1, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->setNextAutoconfigTime(J)V

    .line 2128
    .end local v0    # "current":Ljava/util/Date;
    :cond_0
    return-void
.end method

.method protected setOpMode(Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;Ljava/util/Map;)V
    .locals 6
    .param p1, "mode"    # Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1644
    .local p2, "data":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "new operation mode :"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1645
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",NOP:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const v1, 0x13020003

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 1646
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ": new operation mode :"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->addEventLog(Ljava/lang/String;)V

    .line 1647
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$3;->$SwitchMap$com$sec$internal$ims$config$workflow$WorkflowBase$OpMode:[I

    invoke-virtual {p1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_2

    const/4 v1, 0x5

    if-eq v0, v1, :cond_2

    goto/16 :goto_3

    .line 1685
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getVersion()I

    move-result v0

    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DORMANT:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v1

    if-eq v0, v1, :cond_1

    .line 1686
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getVersion()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->setVersionBackup(I)V

    .line 1688
    :cond_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->setVersion(I)V

    goto/16 :goto_3

    .line 1679
    :cond_2
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->clearStorage()V

    .line 1680
    invoke-virtual {p1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->setVersion(I)V

    .line 1681
    invoke-virtual {p1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->setValidity(I)V

    .line 1682
    goto/16 :goto_3

    .line 1649
    :cond_3
    if-eqz p2, :cond_8

    .line 1650
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "data :"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1652
    iget v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 1653
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v1

    if-nez v1, :cond_6

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->USCC:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_6

    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getVersion()I

    move-result v1

    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getVersion(Ljava/util/Map;)I

    move-result v2

    if-lt v1, v2, :cond_6

    iget-boolean v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mStartForce:Z

    if-nez v1, :cond_6

    .line 1654
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getVersion()I

    move-result v1

    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getVersion(Ljava/util/Map;)I

    move-result v2

    if-eq v1, v2, :cond_4

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->RJIL:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_4

    goto :goto_0

    .line 1659
    :cond_4
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "the same or lower version and not RJIL. remain to previous data"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1660
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getToken()Ljava/lang/String;

    move-result-object v1

    .line 1661
    .local v1, "oldToken":Ljava/lang/String;
    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getToken(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v2

    .line 1662
    .local v2, "newToken":Ljava/lang/String;
    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getValidity(Ljava/util/Map;)I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->setValidity(I)V

    .line 1663
    if-eqz v2, :cond_7

    .line 1664
    if-eqz v1, :cond_5

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    .line 1665
    :cond_5
    sget-object v3, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "token is changed. setToken : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " -> "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1666
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->setToken(Ljava/lang/String;)V

    goto :goto_1

    .line 1656
    .end local v1    # "oldToken":Ljava/lang/String;
    .end local v2    # "newToken":Ljava/lang/String;
    :cond_6
    :goto_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->clearStorage()V

    .line 1657
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    invoke-interface {v1, p2}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->writeAll(Ljava/util/Map;)Z

    .line 1670
    .end local v0    # "mno":Lcom/sec/internal/ims/util/Mno;
    :cond_7
    :goto_1
    goto :goto_2

    .line 1671
    :cond_8
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v1, "null data. remain previous mode & data"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1673
    :goto_2
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getValidity()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->setNextAutoconfigTimeFromValidity(I)V

    .line 1674
    nop

    .line 1691
    :goto_3
    return-void
.end method

.method protected setTcUserAccept(I)V
    .locals 3
    .param p1, "userAccept"    # I

    .line 2131
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setTcUserAccept:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2132
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "info/tc_popup_user_accept"

    invoke-interface {v0, v2, v1}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->write(Ljava/lang/String;Ljava/lang/String;)Z

    .line 2133
    return-void
.end method

.method protected setToken(Ljava/lang/String;)V
    .locals 2
    .param p1, "token"    # Ljava/lang/String;

    .line 2037
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    const-string/jumbo v1, "root/token/token"

    invoke-interface {v0, v1, p1}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->write(Ljava/lang/String;Ljava/lang/String;)Z

    .line 2038
    return-void
.end method

.method protected setValidity(I)V
    .locals 3
    .param p1, "validity"    # I

    .line 2020
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",VAL:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const v1, 0x13020004

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 2021
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "root/vers/validity"

    invoke-interface {v0, v2, v1}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->write(Ljava/lang/String;Ljava/lang/String;)Z

    .line 2022
    return-void
.end method

.method protected setValidityTimer(I)V
    .locals 7
    .param p1, "validityPeriod"    # I

    .line 2070
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mValidityIntent:Landroid/app/PendingIntent;

    if-eqz v0, :cond_0

    .line 2071
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "setValidityTimer: validityTimer is already running. Stopping it."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2072
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->cancelValidityTimer()V

    .line 2074
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setValidityTimer: start validity period timer ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " sec)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2076
    if-nez p1, :cond_1

    .line 2077
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->sendEmptyMessage(I)Z

    goto :goto_0

    .line 2078
    :cond_1
    if-lez p1, :cond_2

    .line 2079
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.sec.internal.ims.config.workflow.validity_timeout"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2080
    .local v0, "intent":Landroid/content/Intent;
    iget v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    const-string/jumbo v2, "phone"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 2081
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    const/high16 v3, 0x8000000

    invoke-static {v1, v2, v0, v3}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mValidityIntent:Landroid/app/PendingIntent;

    .line 2084
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mValidityIntent:Landroid/app/PendingIntent;

    int-to-long v3, p1

    const-wide/16 v5, 0x3e8

    mul-long/2addr v3, v5

    invoke-static {v1, v2, v3, v4}, Lcom/sec/internal/ims/util/AlarmTimer;->start(Landroid/content/Context;Landroid/app/PendingIntent;J)V

    .line 2086
    .end local v0    # "intent":Landroid/content/Intent;
    :cond_2
    :goto_0
    return-void
.end method

.method protected setVersion(I)V
    .locals 3
    .param p1, "version"    # I

    .line 1958
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",VER:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const v1, 0x13020005

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 1959
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "root/vers/version"

    invoke-interface {v0, v2, v1}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->write(Ljava/lang/String;Ljava/lang/String;)Z

    .line 1960
    return-void
.end method

.method protected setVersionBackup(I)V
    .locals 3
    .param p1, "version"    # I

    .line 1988
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "backup/vers/version"

    invoke-interface {v0, v2, v1}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->write(Ljava/lang/String;Ljava/lang/String;)Z

    .line 1989
    return-void
.end method

.method protected setVersionFromServer(I)V
    .locals 3
    .param p1, "version"    # I

    .line 1975
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",VERFS:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const v1, 0x13020006

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 1976
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "root/vers/version_from_server"

    invoke-interface {v0, v2, v1}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->write(Ljava/lang/String;Ljava/lang/String;)Z

    .line 1977
    return-void
.end method

.method protected sleep(J)V
    .locals 1
    .param p1, "time"    # J

    .line 2066
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPowerController:Lcom/sec/internal/ims/config/PowerController;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/config/PowerController;->sleep(J)V

    .line 2067
    return-void
.end method

.method public startAutoConfig(Z)V
    .locals 1
    .param p1, "mobile"    # Z

    .line 718
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mState:Lcom/sec/internal/ims/config/workflow/WorkflowBase$State;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$State;->startAutoConfig(Z)V

    .line 719
    return-void
.end method

.method public startAutoConfigDualsim(Z)V
    .locals 1
    .param p1, "mobile"    # Z

    .line 723
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mState:Lcom/sec/internal/ims/config/workflow/WorkflowBase$State;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$State;->startAutoConfigDualsim(Z)V

    .line 724
    return-void
.end method

.method public stopWorkFlow()V
    .locals 2

    .line 791
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Stop work flow in workflow state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 792
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mNeedToStopWork:Z

    .line 793
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->sIsConfigOngoing:Z

    .line 794
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mHttp:Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;->close()Z

    .line 795
    return-void
.end method

.method public unregisterAutoConfigurationListener(Lcom/sec/ims/IAutoConfigurationListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/sec/ims/IAutoConfigurationListener;

    .line 755
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mState:Lcom/sec/internal/ims/config/workflow/WorkflowBase$State;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$State;->unregisterAutoConfigurationListener(Lcom/sec/ims/IAutoConfigurationListener;)V

    .line 756
    return-void
.end method

.method abstract work()V
.end method
