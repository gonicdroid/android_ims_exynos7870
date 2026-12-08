.class public Lcom/sec/internal/ims/config/workflow/WorkflowUp;
.super Lcom/sec/internal/ims/config/workflow/WorkflowBase;
.source "WorkflowUp.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/config/workflow/WorkflowUp$Finish;,
        Lcom/sec/internal/ims/config/workflow/WorkflowUp$Store;,
        Lcom/sec/internal/ims/config/workflow/WorkflowUp$Parse;,
        Lcom/sec/internal/ims/config/workflow/WorkflowUp$Authorize;,
        Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchOtp;,
        Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;,
        Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttp;,
        Lcom/sec/internal/ims/config/workflow/WorkflowUp$Initialize;
    }
.end annotation


# static fields
.field public static final AUTH_HIDDEN_TRY_MAX_COUNT:I = 0x3

.field public static final AUTH_TRY_MAX_COUNT:I = 0x1

.field public static final INTERNALERR_RETRY_MAX_COUNT:I = 0x5

.field public static final IS_NEEDED:Ljava/lang/String; = "isNeeded"

.field public static final LOG_TAG:Ljava/lang/String;

.field protected static final MSISDN_MAX_TIMEOUT:J = 0x93a80L

.field public static final SET_SHOW_MSISDN_DIALOG:Ljava/lang/String; = "com.sec.rcs.config.action.SET_SHOW_MSISDN_DIALOG"


# instance fields
.field protected mAuthHiddenTryCount:I

.field protected mAuthTryCount:I

.field protected mInternalErrRetryCount:I

.field protected mIsReceicedXml:Z

.field protected mIsheaderEnrichment:Z

.field private mMsisdnTimer:Landroid/os/CountDownTimer;

.field protected mNewVersion:I

.field protected mOldVersion:I

.field protected mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

.field protected mSmsPort:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 62
    const-class v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;Landroid/os/Handler;Lcom/sec/internal/ims/util/Mno;I)V
    .locals 15
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "handler"    # Landroid/os/Handler;
    .param p4, "mno"    # Lcom/sec/internal/ims/util/Mno;
    .param p5, "phoneId"    # I

    .line 87
    move-object v11, p0

    move-object/from16 v12, p2

    move-object/from16 v13, p3

    move/from16 v14, p5

    new-instance v6, Lcom/sec/internal/ims/config/adapters/StorageAdapter;

    invoke-direct {v6}, Lcom/sec/internal/ims/config/adapters/StorageAdapter;-><init>()V

    new-instance v8, Lcom/sec/internal/ims/config/adapters/XmlParserAdapter;

    invoke-direct {v8}, Lcom/sec/internal/ims/config/adapters/XmlParserAdapter;-><init>()V

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x0

    move-object v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move/from16 v10, p5

    invoke-direct/range {v0 .. v10}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;-><init>(Landroid/os/Looper;Landroid/content/Context;Landroid/os/Handler;Lcom/sec/internal/ims/util/Mno;Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;Lcom/sec/internal/ims/config/interfaces/IXmlParserAdapter;Lcom/sec/internal/ims/config/interfaces/IDialogAdapter;I)V

    .line 67
    const/4 v0, 0x0

    iput-object v0, v11, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mMsisdnTimer:Landroid/os/CountDownTimer;

    .line 69
    const/4 v1, 0x0

    iput-boolean v1, v11, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mIsReceicedXml:Z

    .line 74
    iput v1, v11, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mOldVersion:I

    .line 75
    iput v1, v11, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mNewVersion:I

    .line 77
    iput-object v0, v11, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSmsPort:Ljava/lang/String;

    .line 78
    iput v1, v11, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mAuthTryCount:I

    .line 79
    iput v1, v11, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mAuthHiddenTryCount:I

    .line 81
    iput-object v0, v11, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    .line 83
    iput-boolean v1, v11, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mIsheaderEnrichment:Z

    .line 84
    iput v1, v11, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mInternalErrRetryCount:I

    .line 91
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    const-string v1, "WorkflowUp"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 93
    new-instance v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterPrimaryDeviceUp;

    invoke-direct {v0, v12, v13, v14}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterPrimaryDeviceUp;-><init>(Landroid/content/Context;Landroid/os/Handler;I)V

    iput-object v0, v11, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    .line 94
    new-instance v0, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;

    invoke-direct {v0, v14}, Lcom/sec/internal/ims/config/adapters/HttpAdapterUp;-><init>(I)V

    iput-object v0, v11, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mHttp:Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;

    .line 95
    new-instance v0, Lcom/sec/internal/ims/config/adapters/DialogAdapterConsentDecorator;

    new-instance v1, Lcom/sec/internal/ims/config/adapters/DialogAdapter;

    invoke-direct {v1, v12, v13, v14}, Lcom/sec/internal/ims/config/adapters/DialogAdapter;-><init>(Landroid/content/Context;Landroid/os/Handler;I)V

    invoke-direct {v0, v1, v14}, Lcom/sec/internal/ims/config/adapters/DialogAdapterConsentDecorator;-><init>(Lcom/sec/internal/ims/config/interfaces/IDialogAdapter;I)V

    iput-object v0, v11, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mDialog:Lcom/sec/internal/ims/config/interfaces/IDialogAdapter;

    .line 97
    return-void
.end method


# virtual methods
.method public cancelMsisdnTimer(Z)V
    .locals 3
    .param p1, "disableDB"    # Z

    .line 1121
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    const-string v1, "cancelMsisdnTimer"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1122
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mMsisdnTimer:Landroid/os/CountDownTimer;

    if-eqz v0, :cond_0

    .line 1123
    invoke-virtual {v0}, Landroid/os/CountDownTimer;->cancel()V

    .line 1126
    :cond_0
    if-eqz p1, :cond_1

    .line 1127
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    const-string v1, "disable DB of START_MSISDN_TIMER"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1128
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    const-string v1, "info/start_msisdn_timer"

    const-string v2, "-1"

    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->write(Ljava/lang/String;Ljava/lang/String;)Z

    .line 1130
    :cond_1
    return-void
.end method

.method public changeOpMode(Z)V
    .locals 3
    .param p1, "isRcsEnabled"    # Z

    .line 560
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "changeOpMode: isRcsEnabled: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 561
    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 562
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->ENABLE_RCS_BY_USER:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->setOpMode(Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;Ljava/util/Map;)V

    goto :goto_0

    .line 564
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_RCS_BY_USER:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->setOpMode(Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;Ljava/util/Map;)V

    .line 566
    :goto_0
    return-void
.end method

.method public expiredMsisdnTimer()V
    .locals 6

    .line 1133
    const/4 v0, 0x0

    .line 1134
    .local v0, "userSetting":Z
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getConfigModule()Lcom/sec/internal/ims/config/ConfigModule;

    move-result-object v1

    .line 1135
    .local v1, "cm":Lcom/sec/internal/ims/config/ConfigModule;
    if-eqz v1, :cond_0

    .line 1136
    iget v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mPhoneId:I

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/config/ConfigModule;->isRcsAvailable(I)Z

    move-result v0

    .line 1139
    :cond_0
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "HANDLE_MSISDN_TIMER : userSetting is "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1140
    if-eqz v0, :cond_1

    .line 1141
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    .line 1142
    .local v2, "sendIntent":Landroid/content/Intent;
    const-string v3, "com.sec.rcs.config.action.SET_SHOW_MSISDN_DIALOG"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 1143
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getIsNeeded()Z

    move-result v3

    const-string v4, "isNeeded"

    invoke-virtual {v2, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 1144
    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mContext:Landroid/content/Context;

    sget-object v4, Lcom/sec/ims/extensions/ContextExt;->ALL:Landroid/os/UserHandle;

    invoke-static {v3, v2, v4}, Lcom/sec/ims/extensions/ContextExt;->sendBroadcastAsUser(Landroid/content/Context;Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 1145
    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    const-string v4, "info/msisdn/msgui_display"

    const-string/jumbo v5, "true"

    invoke-interface {v3, v4, v5}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->write(Ljava/lang/String;Ljava/lang/String;)Z

    .line 1148
    .end local v2    # "sendIntent":Landroid/content/Intent;
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    const-string v3, "info/start_msisdn_timer"

    const-string v4, "-1"

    invoke-interface {v2, v3, v4}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->write(Ljava/lang/String;Ljava/lang/String;)Z

    .line 1149
    return-void
.end method

.method public forceAutoConfig(Z)V
    .locals 3
    .param p1, "mobile"    # Z

    .line 195
    iget-boolean v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->sIsConfigOngoing:Z

    if-eqz v0, :cond_0

    .line 196
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    const-string v1, "forceAutoConfig ongoing"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 198
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "forceAutoConfig mobile:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 199
    iput-boolean p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mMobileNetwork:Z

    .line 200
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->sendEmptyMessage(I)Z

    .line 202
    :goto_0
    return-void
.end method

.method public forceAutoConfigNeedResetConfig(Z)V
    .locals 5
    .param p1, "mobile"    # Z

    .line 206
    iget-boolean v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->sIsConfigOngoing:Z

    if-eqz v0, :cond_0

    .line 207
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    const-string v1, "forceAutoConfigNeedResetConfig ongoing"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 209
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "forceAutoConfigNeedResetConfig mobile:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 210
    iput-boolean p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mMobileNetwork:Z

    .line 211
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/sec/internal/ims/util/Mno;->fromSim(Landroid/content/Context;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 212
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getConfigModule()Lcom/sec/internal/ims/config/ConfigModule;

    move-result-object v1

    .line 213
    .local v1, "cm":Lcom/sec/internal/ims/config/ConfigModule;
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getVersion()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, -0x2

    if-ne v2, v4, :cond_1

    iget v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mPhoneId:I

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsConfig(I)Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->isTriggeredByNrcr()Z

    move-result v2

    if-eqz v2, :cond_1

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->SWISSCOM:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v2, :cond_1

    .line 216
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {p0, v2, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->setOpMode(Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;Ljava/util/Map;)V

    .line 217
    iget v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mPhoneId:I

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsConfig(I)Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;

    move-result-object v2

    invoke-virtual {v2, v4}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->setAcsVersion(I)V

    goto :goto_0

    .line 219
    :cond_1
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_TEMPORARY:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {p0, v2, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->setOpMode(Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;Ljava/util/Map;)V

    .line 221
    :goto_0
    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->sendEmptyMessage(I)Z

    .line 223
    .end local v0    # "mno":Lcom/sec/internal/ims/util/Mno;
    .end local v1    # "cm":Lcom/sec/internal/ims/config/ConfigModule;
    :goto_1
    return-void
.end method

.method protected getIsNeeded()Z
    .locals 1

    .line 1152
    const/4 v0, 0x1

    return v0
.end method

.method protected getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    .locals 1
    .param p1, "type"    # I

    .line 662
    const/4 v0, 0x0

    return-object v0
.end method

.method protected getRcsDisabledState()Ljava/lang/String;
    .locals 2

    .line 569
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    const-string/jumbo v1, "root/application/1/services/rcsdisabledstate"

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->read(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected getRcsDisabledState(Ljava/util/Map;)Ljava/lang/String;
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

    .line 573
    .local p1, "data":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    const-string/jumbo v0, "root/application/1/services/rcsdisabledstate"

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method protected getRcsDisabledStateWithOpMode()I
    .locals 6

    .line 609
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->NONE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    .line 610
    .local v0, "result":Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;
    const/4 v1, 0x0

    .line 612
    .local v1, "rcsDisabledState":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->isAvailableRcsDisabledState()Z

    move-result v2

    if-nez v2, :cond_0

    .line 613
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    const-string v3, "isAvailableRcsDisabledState: false"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 614
    invoke-virtual {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v2

    return v2

    .line 617
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getRcsDisabledState()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x4

    new-array v3, v3, [Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    const/4 v4, 0x0

    sget-object v5, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    aput-object v5, v3, v4

    const/4 v4, 0x1

    sget-object v5, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_PERMANENTLY:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    aput-object v5, v3, v4

    const/4 v4, 0x2

    sget-object v5, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_TEMPORARY:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    aput-object v5, v3, v4

    const/4 v4, 0x3

    sget-object v5, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DORMANT:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    aput-object v5, v3, v4

    invoke-static {v2, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->fromValueOfSubset(Ljava/lang/String;[Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;)Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    move-result-object v0

    .line 619
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getRcsDisabledStateWithOpMode: result: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 620
    invoke-virtual {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v2

    return v2
.end method

.method protected getRcsDisabledStateWithOpMode(Ljava/util/Map;)Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;
    .locals 6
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

    .line 624
    .local p1, "data":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->NONE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    .line 625
    .local v0, "result":Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;
    const/4 v1, 0x0

    .line 627
    .local v1, "rcsDisabledState":Ljava/lang/String;
    if-nez p1, :cond_0

    .line 628
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    const-string v3, "getRcsDisabledStateWithOpMode: data is null"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 629
    return-object v0

    .line 631
    :cond_0
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->isAvailableRcsDisabledState(Ljava/util/Map;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 632
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    const-string v3, "isAvailableRcsDisabledState: false"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 633
    return-object v0

    .line 636
    :cond_1
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getRcsDisabledState()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x4

    new-array v3, v3, [Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    const/4 v4, 0x0

    sget-object v5, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    aput-object v5, v3, v4

    const/4 v4, 0x1

    sget-object v5, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_PERMANENTLY:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    aput-object v5, v3, v4

    const/4 v4, 0x2

    sget-object v5, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_TEMPORARY:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    aput-object v5, v3, v4

    const/4 v4, 0x3

    sget-object v5, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DORMANT:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    aput-object v5, v3, v4

    invoke-static {v2, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->fromValueOfSubset(Ljava/lang/String;[Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;)Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    move-result-object v0

    .line 638
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getRcsDisabledStateWithOpMode: result: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 639
    return-object v0
.end method

.method protected getRcsStateWithDisabledStateAndVers()I
    .locals 3

    .line 643
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/SharedInfo;->getRcsState()Ljava/lang/String;

    move-result-object v0

    .line 644
    .local v0, "rcsState":Ljava/lang/String;
    if-eqz v0, :cond_0

    const-string v1, ""

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_RCS_BY_USER:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    .line 645
    invoke-virtual {v1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    .line 646
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 647
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    return v1

    .line 649
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getRcsDisabledStateWithOpMode()I

    move-result v1

    .line 650
    .local v1, "rcsDisabledState":I
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->NONE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v2

    if-eq v1, v2, :cond_1

    .line 651
    return v1

    .line 653
    :cond_1
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getVersion()I

    move-result v2

    if-lez v2, :cond_2

    .line 654
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getVersion()I

    move-result v2

    return v2

    .line 656
    :cond_2
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_TEMPORARY:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v2

    return v2
.end method

.method protected getStartMsisdnTime()J
    .locals 5

    .line 1086
    const-wide/16 v0, 0x0

    .line 1089
    .local v0, "result":J
    :try_start_0
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    const-string v3, "info/start_msisdn_timer"

    invoke-interface {v2, v3}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->read(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    move-wide v0, v2

    .line 1094
    :goto_0
    goto :goto_1

    .line 1092
    :catch_0
    move-exception v2

    .line 1093
    .local v2, "e":Ljava/lang/NullPointerException;
    invoke-virtual {v2}, Ljava/lang/NullPointerException;->printStackTrace()V

    goto :goto_1

    .line 1090
    .end local v2    # "e":Ljava/lang/NullPointerException;
    :catch_1
    move-exception v2

    .line 1091
    .local v2, "e":Ljava/lang/NumberFormatException;
    invoke-virtual {v2}, Ljava/lang/NumberFormatException;->printStackTrace()V

    .end local v2    # "e":Ljava/lang/NumberFormatException;
    goto :goto_0

    .line 1095
    :goto_1
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getStartMsisdnTime :"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1096
    return-wide v0
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 6
    .param p1, "msg"    # Landroid/os/Message;

    .line 101
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleMessage: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 102
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->addEventLog(Ljava/lang/String;)V

    .line 103
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_5

    if-eq v0, v2, :cond_6

    const/4 v3, 0x2

    if-eq v0, v3, :cond_4

    const/4 v3, 0x5

    if-eq v0, v3, :cond_2

    const/4 v1, 0x6

    if-eq v0, v1, :cond_1

    const/4 v1, 0x7

    if-eq v0, v1, :cond_0

    .line 178
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "unknown message"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    .line 173
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "show MSISDN dialog,"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 174
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->sendEmptyMessage(I)Z

    .line 175
    goto/16 :goto_0

    .line 150
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    const-string v1, "autoconfig dualsim"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 151
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->resetStorage()V

    .line 152
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->sendEmptyMessage(I)Z

    .line 153
    goto/16 :goto_0

    .line 156
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mContext:Landroid/content/Context;

    iget v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mPhoneId:I

    const-string v4, "defaultmsgappinuse"

    invoke-static {v0, v4, v3}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v2, :cond_3

    .line 158
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "sms default application is changed to samsung"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 159
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_TEMPORARY:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->setVersion(I)V

    .line 160
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_TEMPORARY:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/config/SharedInfo;->setRcsState(Ljava/lang/String;)V

    .line 161
    const-string v0, ""

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->setRcsDisabledState(Ljava/lang/String;)V

    .line 162
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_TEMPORARY:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->setValidity(I)V

    .line 163
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->cancelValidityTimer()V

    .line 164
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_TEMPORARY:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v0

    int-to-long v0, v0

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->setNextAutoconfigTime(J)V

    goto/16 :goto_0

    .line 166
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "sms default application is changed to non-samsung"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 167
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_RCS_BY_USER:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->setOpMode(Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;Ljava/util/Map;)V

    .line 168
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->sendEmptyMessage(I)Z

    .line 170
    goto/16 :goto_0

    .line 145
    :cond_4
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    const-string v1, "clear storage"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 146
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->clearStorage()V

    .line 147
    goto/16 :goto_0

    .line 105
    :cond_5
    iput-boolean v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mStartForce:Z

    .line 108
    :cond_6
    iget-boolean v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->sIsConfigOngoing:Z

    if-eqz v0, :cond_7

    .line 109
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    const-string v1, "AutoConfig: ongoing"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 110
    goto/16 :goto_0

    .line 112
    :cond_7
    iput-boolean v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->sIsConfigOngoing:Z

    .line 113
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    const-string v3, "AutoConfig: start"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 114
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->setMsisdnTimer()V

    .line 115
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mModuleHandler:Landroid/os/Handler;

    iget v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mPhoneId:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x3

    invoke-virtual {v0, v4, v3}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    .line 116
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    .line 117
    iput-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSmsPort:Ljava/lang/String;

    .line 118
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mAuthTryCount:I

    .line 119
    iput v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mAuthHiddenTryCount:I

    .line 120
    iput v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mInternalErrRetryCount:I

    .line 122
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mPowerController:Lcom/sec/internal/ims/config/PowerController;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/PowerController;->lock()V

    .line 123
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getVersion()I

    move-result v1

    iput v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mOldVersion:I

    .line 124
    iget v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mPhoneId:I

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->needScheduleAutoconfig(I)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 125
    iget v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mOldVersion:I

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->scheduleAutoconfig(I)V

    .line 127
    :cond_8
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getVersion()I

    move-result v1

    iput v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mNewVersion:I

    .line 128
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "oldVersion: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mOldVersion:I

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " newVersion: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mNewVersion:I

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 129
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    const-string v3, "AutoConfig: finish"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 130
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->setCompleted(Z)V

    .line 131
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "mIsReceicedXml: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mIsReceicedXml:Z

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    iget-boolean v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mIsReceicedXml:Z

    if-eqz v1, :cond_9

    .line 133
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->cancelMsisdnTimer(Z)V

    .line 134
    iput-boolean v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mIsReceicedXml:Z

    .line 136
    :cond_9
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mModuleHandler:Landroid/os/Handler;

    iget v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mOldVersion:I

    iget v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mNewVersion:I

    iget v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mPhoneId:I

    .line 138
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 136
    invoke-virtual {p0, v4, v2, v3, v5}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 139
    iput-boolean v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mStartForce:Z

    .line 140
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mPowerController:Lcom/sec/internal/ims/config/PowerController;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/PowerController;->release()V

    .line 141
    iput-boolean v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->sIsConfigOngoing:Z

    .line 142
    nop

    .line 180
    :goto_0
    return-void
.end method

.method protected handleResponseForUp(Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    .locals 9
    .param p1, "init"    # Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    .param p2, "fetchHttps"    # Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    .param p3, "finish"    # Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/config/exception/InvalidHeaderException;,
            Lcom/sec/internal/ims/config/exception/UnknownStatusException;
        }
    .end annotation

    .line 300
    const/4 v0, 0x0

    .line 301
    .local v0, "next":Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/SharedInfo;->getHttpResponse()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->getStatusCode()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->setLastErrorCode(I)V

    .line 302
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handleResponseForUp: mLastErrorCode: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getLastErrorCode()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 303
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getLastErrorCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->addEventLog(Ljava/lang/String;)V

    .line 305
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getLastErrorCode()I

    move-result v1

    if-eqz v1, :cond_b

    const/16 v2, 0xc8

    if-eq v1, v2, :cond_a

    const/16 v2, 0x193

    if-eq v1, v2, :cond_9

    const/16 v2, 0x1f4

    if-eq v1, v2, :cond_7

    const/16 v2, 0x1f7

    if-eq v1, v2, :cond_2

    const/16 v2, 0x1ff

    if-eq v1, v2, :cond_1

    const/16 v2, 0x320

    if-ne v1, v2, :cond_0

    .line 378
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    const-string v2, "SSL handshake is failed"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 379
    move-object v0, p3

    .line 380
    goto/16 :goto_1

    .line 383
    :cond_0
    new-instance v1, Lcom/sec/internal/ims/config/exception/UnknownStatusException;

    const-string/jumbo v2, "unknown http status code"

    invoke-direct {v1, v2}, Lcom/sec/internal/ims/config/exception/UnknownStatusException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 367
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    const-string v2, "The token is no longer valid"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 368
    const-string v1, ""

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->setToken(Ljava/lang/String;)V

    .line 369
    move-object v0, p1

    .line 370
    goto/16 :goto_1

    .line 329
    :cond_2
    const/4 v1, 0x0

    .line 330
    .local v1, "retryAfter":Ljava/lang/String;
    const/4 v2, 0x0

    .line 331
    .local v2, "date":Ljava/lang/String;
    const-wide/16 v3, 0x0

    .line 333
    .local v3, "retryAfterTime":J
    :try_start_0
    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v5}, Lcom/sec/internal/ims/config/SharedInfo;->getHttpResponse()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->getHeader()Ljava/util/Map;

    move-result-object v5

    const-string v6, "Retry-After"

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 334
    const/4 v6, 0x0

    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    move-object v1, v5

    .line 335
    const-string v5, "[0-9]+"

    invoke-virtual {v1, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 336
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    int-to-long v3, v5

    goto :goto_0

    .line 338
    :cond_3
    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v5}, Lcom/sec/internal/ims/config/SharedInfo;->getHttpResponse()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->getHeader()Ljava/util/Map;

    move-result-object v5

    const-string v7, "Date"

    invoke-interface {v5, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    move-object v2, v5

    .line 339
    new-instance v5, Ljava/text/SimpleDateFormat;

    const-string v6, "EEE, dd MMM yyyy HH:mm:ss ZZZZ"

    sget-object v7, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-direct {v5, v6, v7}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 341
    .local v5, "dateFormat":Ljava/text/SimpleDateFormat;
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v6

    .line 342
    .local v6, "cal":Ljava/util/Calendar;
    invoke-virtual {v5, v1}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    .line 343
    invoke-virtual {v6}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v7

    move-wide v3, v7

    .line 344
    invoke-virtual {v5, v2}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    .line 345
    invoke-virtual {v6}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v7
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    sub-long/2addr v3, v7

    .line 347
    .end local v5    # "dateFormat":Ljava/text/SimpleDateFormat;
    .end local v6    # "cal":Ljava/util/Calendar;
    :goto_0
    const-wide/16 v5, 0x0

    cmp-long v5, v3, v5

    if-gtz v5, :cond_4

    .line 348
    const-wide/16 v3, 0xa

    .line 360
    :cond_4
    nop

    .line 361
    sget-object v5, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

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

    .line 362
    const-wide/16 v5, 0x3e8

    mul-long/2addr v5, v3

    invoke-virtual {p0, v5, v6}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->sleep(J)V

    .line 363
    move-object v0, p2

    .line 364
    goto/16 :goto_1

    .line 355
    :catch_0
    move-exception v5

    .line 356
    .local v5, "e":Ljava/text/ParseException;
    invoke-virtual {v5}, Ljava/text/ParseException;->getMessage()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_5

    .line 357
    sget-object v6, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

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

    .line 359
    :cond_5
    new-instance v6, Lcom/sec/internal/ims/config/exception/InvalidHeaderException;

    const-string/jumbo v7, "retry after related header is invalid"

    invoke-direct {v6, v7}, Lcom/sec/internal/ims/config/exception/InvalidHeaderException;-><init>(Ljava/lang/String;)V

    throw v6

    .line 350
    .end local v5    # "e":Ljava/text/ParseException;
    :catch_1
    move-exception v5

    .line 351
    .local v5, "e":Ljava/lang/IndexOutOfBoundsException;
    invoke-virtual {v5}, Ljava/lang/IndexOutOfBoundsException;->getMessage()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_6

    .line 352
    sget-object v6, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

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

    .line 354
    :cond_6
    new-instance v6, Lcom/sec/internal/ims/config/exception/InvalidHeaderException;

    const-string/jumbo v7, "retry after related header do not exist"

    invoke-direct {v6, v7}, Lcom/sec/internal/ims/config/exception/InvalidHeaderException;-><init>(Ljava/lang/String;)V

    throw v6

    .line 318
    .end local v1    # "retryAfter":Ljava/lang/String;
    .end local v2    # "date":Ljava/lang/String;
    .end local v3    # "retryAfterTime":J
    .end local v5    # "e":Ljava/lang/IndexOutOfBoundsException;
    :cond_7
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    const-string v2, "internal server error"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 319
    iget v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mInternalErrRetryCount:I

    const/4 v2, 0x5

    if-gt v1, v2, :cond_8

    .line 320
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mInternalErrRetryCount: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mInternalErrRetryCount:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 321
    iget v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mInternalErrRetryCount:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mInternalErrRetryCount:I

    .line 322
    move-object v0, p1

    goto :goto_1

    .line 324
    :cond_8
    move-object v0, p3

    .line 326
    goto :goto_1

    .line 312
    :cond_9
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "set version to 0"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 313
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_TEMPORARY:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->setOpMode(Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;Ljava/util/Map;)V

    .line 314
    move-object v0, p3

    .line 315
    goto :goto_1

    .line 307
    :cond_a
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    const-string v2, "normal case"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 308
    move-object v0, p2

    .line 309
    goto :goto_1

    .line 373
    :cond_b
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    const-string v2, "RCS configuration server is unreachable"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 374
    move-object v0, p3

    .line 375
    nop

    .line 385
    :goto_1
    return-object v0
.end method

.method protected initUrl()Ljava/lang/String;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/config/exception/NoInitialDataException;
        }
    .end annotation

    .line 271
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getMcc()Ljava/lang/String;

    move-result-object v0

    .line 272
    .local v0, "mcc":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    invoke-interface {v1}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getMnc()Ljava/lang/String;

    move-result-object v1

    .line 274
    .local v1, "mnc":Ljava/lang/String;
    if-eqz v0, :cond_2

    if-eqz v1, :cond_2

    .line 278
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mContext:Landroid/content/Context;

    iget v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mPhoneId:I

    invoke-static {v2, v3}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsCustomServerUrl(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v2

    .line 280
    .local v2, "url":Ljava/lang/String;
    iget v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mPhoneId:I

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->isConfigProxy(I)Z

    move-result v3

    const-string v4, "<MNC>"

    const-string v5, "<MCC>"

    if-eqz v3, :cond_0

    .line 281
    const-string v3, "http://localhost:1080/cookie/mnc<MNC>/mcc<MCC>/"

    invoke-virtual {v3, v5, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v4, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    .line 283
    :cond_0
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 284
    const-string v3, "http://config.rcs.mnc<MNC>.mcc<MCC>.pub.3gppnetwork.org"

    invoke-virtual {v3, v5, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v4, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 286
    sget-object v3, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "url: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ""

    const-string v6, "https?://"

    invoke-virtual {v2, v6, v5}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 288
    :try_start_0
    invoke-virtual {v2, v6, v5}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v3

    .line 289
    .local v3, "netAddr":Ljava/net/InetAddress;
    sget-object v4, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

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

    .line 293
    nop

    .end local v3    # "netAddr":Ljava/net/InetAddress;
    goto :goto_0

    .line 290
    :catch_0
    move-exception v3

    .line 291
    .local v3, "e":Ljava/net/UnknownHostException;
    invoke-virtual {v3}, Ljava/net/UnknownHostException;->printStackTrace()V

    .line 292
    new-instance v4, Lcom/sec/internal/ims/config/exception/NoInitialDataException;

    const-string v5, "connection is not prepared"

    invoke-direct {v4, v5}, Lcom/sec/internal/ims/config/exception/NoInitialDataException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 295
    .end local v3    # "e":Ljava/net/UnknownHostException;
    :cond_1
    :goto_0
    return-object v2

    .line 275
    .end local v2    # "url":Ljava/lang/String;
    :cond_2
    new-instance v2, Lcom/sec/internal/ims/config/exception/NoInitialDataException;

    const-string v3, "MCC or MNC is not prepared"

    invoke-direct {v2, v3}, Lcom/sec/internal/ims/config/exception/NoInitialDataException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method protected isAvailableRcsDisabledState()Z
    .locals 3

    .line 581
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getRcsDisabledState()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 582
    return v1

    .line 584
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getRcsDisabledState()Ljava/lang/String;

    move-result-object v0

    const-string v2, ""

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 585
    return v1

    .line 587
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    const-string v1, "isAvailableRcsDisabledState: true"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 588
    const/4 v0, 0x1

    return v0
.end method

.method protected isAvailableRcsDisabledState(Ljava/util/Map;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 592
    .local p1, "data":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    const/4 v0, 0x0

    .line 593
    .local v0, "rcsDisabledState":Ljava/lang/String;
    const/4 v1, 0x0

    if-nez p1, :cond_0

    .line 594
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    const-string v3, "isAvailableRcsDisabledState: data is null"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 595
    return v1

    .line 597
    :cond_0
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getRcsDisabledState(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    .line 598
    if-nez v0, :cond_1

    .line 599
    return v1

    .line 601
    :cond_1
    const-string v2, ""

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 602
    return v1

    .line 604
    :cond_2
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    const-string v2, "isAvailableRcsDisabledState: true"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 605
    const/4 v1, 0x1

    return v1
.end method

.method protected setMsisdnTimer()V
    .locals 7

    .line 1061
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    const-string v1, " setMsisdnTimer() is called"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1063
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mIsReceicedXml:Z

    .line 1065
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getStartMsisdnTime()J

    move-result-wide v0

    .line 1066
    .local v0, "mStartMsisdnTime":J
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " mStartMsisdnTime : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1068
    const-wide/16 v2, -0x1

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    .line 1069
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    const-string v3, " msisdn timer was already called, so skip"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1070
    return-void

    .line 1073
    :cond_0
    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    .line 1075
    .local v2, "current":Ljava/util/Date;
    const-wide/16 v3, 0x0

    cmp-long v3, v0, v3

    if-nez v3, :cond_1

    .line 1076
    invoke-virtual {v2}, Ljava/util/Date;->getTime()J

    move-result-wide v3

    const-wide/32 v5, 0x240c8400

    add-long v0, v3, v5

    .line 1077
    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    const-string v5, "info/start_msisdn_timer"

    invoke-interface {v3, v5, v4}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->write(Ljava/lang/String;Ljava/lang/String;)Z

    .line 1080
    :cond_1
    invoke-virtual {v2}, Ljava/util/Date;->getTime()J

    move-result-wide v3

    sub-long v3, v0, v3

    const-wide/16 v5, 0x3e8

    div-long/2addr v3, v5

    long-to-int v3, v3

    .line 1082
    .local v3, "mNextMsisdnTime":I
    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->startMsisdnTimer(I)V

    .line 1083
    return-void
.end method

.method protected setOpMode(Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;Ljava/util/Map;)V
    .locals 5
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

    .line 390
    .local p2, "data":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setOpMode: mode: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 398
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$2;->$SwitchMap$com$sec$internal$ims$config$workflow$WorkflowBase$OpMode:[I

    invoke-virtual {p1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const-string v1, ""

    const/4 v2, 0x0

    const/4 v3, 0x1

    packed-switch v0, :pswitch_data_0

    .line 552
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "unknown mode"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_5

    .line 532
    :pswitch_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getOpMode()Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    move-result-object v0

    sget-object v4, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->ACTIVE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    if-ne v0, v4, :cond_0

    .line 533
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getVersion()I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/config/SharedInfo;->setRcsState(Ljava/lang/String;)V

    .line 534
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/config/SharedInfo;->setRcsByUser(Z)V

    goto :goto_0

    .line 535
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getVersionBackup()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-lez v0, :cond_1

    .line 536
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getVersionBackup()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->setVersion(I)V

    .line 537
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getVersionBackup()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/config/SharedInfo;->setRcsState(Ljava/lang/String;)V

    .line 538
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/config/SharedInfo;->setRcsByUser(Z)V

    goto :goto_0

    .line 540
    :cond_1
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->clearStorage()V

    .line 541
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_TEMPORARY:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->setVersion(I)V

    .line 542
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    sget-object v3, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_TEMPORARY:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v3}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/config/SharedInfo;->setRcsState(Ljava/lang/String;)V

    .line 544
    :goto_0
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->setRcsDisabledState(Ljava/lang/String;)V

    .line 545
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->cancelValidityTimer()V

    .line 546
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_TEMPORARY:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v0

    int-to-long v0, v0

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->setNextAutoconfigTime(J)V

    .line 547
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getConfigModule()Lcom/sec/internal/ims/config/ConfigModule;

    move-result-object v0

    .line 548
    .local v0, "cm":Lcom/sec/internal/ims/config/ConfigModule;
    iget v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mPhoneId:I

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsConfig(I)Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;

    move-result-object v1

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->disableRcsByAcs(Z)V

    .line 549
    goto/16 :goto_5

    .line 521
    .end local v0    # "cm":Lcom/sec/internal/ims/config/ConfigModule;
    :pswitch_1
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getOpMode()Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->ACTIVE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    if-ne v0, v1, :cond_2

    .line 522
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getVersion()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->setVersionBackup(I)V

    .line 524
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_RCS_BY_USER:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/config/SharedInfo;->setRcsState(Ljava/lang/String;)V

    .line 525
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/config/SharedInfo;->setRcsByUser(Z)V

    .line 526
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "rcsState: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/SharedInfo;->getRcsState()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 527
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->cancelValidityTimer()V

    .line 528
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_TEMPORARY:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v0

    int-to-long v0, v0

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->setNextAutoconfigTime(J)V

    .line 529
    goto/16 :goto_5

    .line 502
    :pswitch_2
    if-eqz p2, :cond_3

    .line 503
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    invoke-interface {v0, p2}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->writeAll(Ljava/util/Map;)Z

    .line 505
    :cond_3
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getOpMode()Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->ACTIVE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    if-ne v0, v2, :cond_4

    .line 506
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getVersion()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->setVersionBackup(I)V

    .line 508
    :cond_4
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_PERMANENTLY_BY_RCS_DISABLED_STATE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    if-ne p1, v0, :cond_5

    .line 509
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_PERMANENTLY:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->setVersion(I)V

    goto :goto_1

    .line 510
    :cond_5
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_BY_RCS_DISABLED_STATE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    if-ne p1, v0, :cond_6

    .line 511
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->setVersion(I)V

    goto :goto_1

    .line 513
    :cond_6
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DORMANT:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->setVersion(I)V

    .line 515
    :goto_1
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/config/SharedInfo;->setRcsState(Ljava/lang/String;)V

    .line 516
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->cancelValidityTimer()V

    .line 517
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_TEMPORARY:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v0

    int-to-long v0, v0

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->setNextAutoconfigTime(J)V

    .line 518
    goto/16 :goto_5

    .line 480
    :pswitch_3
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getVersion()I

    move-result v0

    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DORMANT:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v1

    if-eq v0, v1, :cond_7

    .line 481
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getVersionBackup()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 490
    .local v0, "backupVersion":I
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->ACTIVE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v1

    if-ge v0, v1, :cond_7

    .line 491
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getVersion()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->setVersionBackup(I)V

    .line 494
    .end local v0    # "backupVersion":I
    :cond_7
    invoke-virtual {p1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->setVersion(I)V

    .line 495
    goto/16 :goto_5

    .line 467
    :pswitch_4
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->clearStorage()V

    .line 472
    if-eqz p2, :cond_8

    .line 473
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    invoke-interface {v0, p2}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->writeAll(Ljava/util/Map;)Z

    .line 475
    :cond_8
    invoke-virtual {p1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->setVersion(I)V

    .line 476
    invoke-virtual {p1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->setValidity(I)V

    .line 477
    goto/16 :goto_5

    .line 400
    :pswitch_5
    if-eqz p2, :cond_f

    .line 401
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "data: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 402
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "startForce = "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mStartForce:Z

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, ", isRcsByUser = "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    .line 403
    invoke-virtual {v4}, Lcom/sec/internal/ims/config/SharedInfo;->isRcsByUser()Z

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, ", rcsState = "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    .line 404
    invoke-virtual {v4}, Lcom/sec/internal/ims/config/SharedInfo;->getRcsState()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 402
    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 406
    iget v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mPhoneId:I

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 407
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    const/4 v1, 0x2

    new-array v1, v1, [Lcom/sec/internal/ims/util/Mno;

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->SWISSCOM:Lcom/sec/internal/ims/util/Mno;

    aput-object v4, v1, v2

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->MTS_RUSSIA:Lcom/sec/internal/ims/util/Mno;

    aput-object v2, v1, v3

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/Mno;->isOneOf([Lcom/sec/internal/ims/util/Mno;)Z

    move-result v1

    .line 409
    .local v1, "isMnoRequirement":Z
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getVersion()I

    move-result v2

    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getVersion(Ljava/util/Map;)I

    move-result v3

    if-lt v2, v3, :cond_b

    iget-boolean v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mStartForce:Z

    if-eqz v2, :cond_9

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    .line 410
    invoke-virtual {v2}, Lcom/sec/internal/ims/config/SharedInfo;->isRcsByUser()Z

    move-result v2

    if-eqz v2, :cond_b

    :cond_9
    if-eqz v1, :cond_a

    .line 411
    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getVersion(Ljava/util/Map;)I

    move-result v2

    if-lez v2, :cond_a

    goto :goto_2

    .line 437
    :cond_a
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "the same or lower version, remain previous data"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 438
    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getValidity(Ljava/util/Map;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->setValidity(I)V

    .line 439
    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getToken(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v2

    .line 441
    .local v2, "token":Ljava/lang/String;
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_e

    .line 442
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->setToken(Ljava/lang/String;)V

    goto :goto_3

    .line 413
    .end local v2    # "token":Ljava/lang/String;
    :cond_b
    :goto_2
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_RCS_BY_USER:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    .line 414
    invoke-virtual {v3}, Lcom/sec/internal/ims/config/SharedInfo;->getRcsState()Ljava/lang/String;

    move-result-object v3

    .line 413
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_e

    .line 416
    if-eqz v1, :cond_d

    invoke-static {p2}, Lcom/sec/internal/ims/config/util/WorkflowHelper;->isFullUpConfig(Ljava/util/Map;)Z

    move-result v2

    if-nez v2, :cond_d

    .line 421
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    const-string v3, "Update of client configuration control parameters"

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 423
    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getValidity(Ljava/util/Map;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->setValidity(I)V

    .line 424
    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getToken(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v2

    .line 426
    .restart local v2    # "token":Ljava/lang/String;
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_c

    .line 427
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->setToken(Ljava/lang/String;)V

    .line 429
    .end local v2    # "token":Ljava/lang/String;
    :cond_c
    goto :goto_3

    .line 430
    :cond_d
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    const-string v3, "Full update of configuration"

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 431
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->clearStorage()V

    .line 432
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    invoke-interface {v2, p2}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->writeAll(Ljava/util/Map;)Z

    .line 433
    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getVersion(Ljava/util/Map;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->setVersionBackup(I)V

    .line 445
    :cond_e
    :goto_3
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getValidity()I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->setNextAutoconfigTimeFromValidity(I)V

    .line 446
    .end local v0    # "mno":Lcom/sec/internal/ims/util/Mno;
    .end local v1    # "isMnoRequirement":Z
    goto :goto_5

    .line 452
    :cond_f
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getVersionBackup()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 453
    .local v0, "backupVersion":I
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->ACTIVE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v1

    if-lt v0, v1, :cond_10

    .line 454
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "retreive backup version of configuration"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 455
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->setVersion(I)V

    goto :goto_4

    .line 457
    :cond_10
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    const-string v2, "null data, remain previous data and mode"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 460
    .end local v0    # "backupVersion":I
    :goto_4
    nop

    .line 555
    :goto_5
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected setRcsDisabledState(Ljava/lang/String;)V
    .locals 2
    .param p1, "rcsDisabledState"    # Ljava/lang/String;

    .line 577
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    const-string/jumbo v1, "root/application/1/services/rcsdisabledstate"

    invoke-interface {v0, v1, p1}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->write(Ljava/lang/String;Ljava/lang/String;)Z

    .line 578
    return-void
.end method

.method public startAutoConfig(Z)V
    .locals 3
    .param p1, "mobile"    # Z

    .line 184
    iget-boolean v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->sIsConfigOngoing:Z

    if-eqz v0, :cond_0

    .line 185
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "startAutoConfig ongoing"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 187
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "startAutoConfig mobile: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 188
    iput-boolean p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mMobileNetwork:Z

    .line 189
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->sendEmptyMessage(I)Z

    .line 191
    :goto_0
    return-void
.end method

.method protected startMsisdnTimer(I)V
    .locals 8
    .param p1, "nextMsisdnTime"    # I

    .line 1100
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "start MSISDN timer("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo v2, "sec)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1102
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->cancelMsisdnTimer(Z)V

    .line 1104
    new-instance v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$1;

    int-to-long v1, p1

    const-wide/16 v3, 0x3e8

    mul-long/2addr v3, v1

    int-to-long v1, p1

    const-wide/16 v5, 0x64

    mul-long/2addr v5, v1

    move-object v1, v0

    move-object v2, p0

    move v7, p1

    invoke-direct/range {v1 .. v7}, Lcom/sec/internal/ims/config/workflow/WorkflowUp$1;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowUp;JJI)V

    iput-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mMsisdnTimer:Landroid/os/CountDownTimer;

    .line 1117
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mMsisdnTimer:Landroid/os/CountDownTimer;

    invoke-virtual {v0}, Landroid/os/CountDownTimer;->start()Landroid/os/CountDownTimer;

    .line 1118
    return-void
.end method

.method work()V
    .locals 8

    .line 227
    new-instance v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Initialize;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Initialize;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowUp;Lcom/sec/internal/ims/config/workflow/WorkflowUp$1;)V

    .line 228
    .local v0, "next":Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    const/16 v2, 0x14

    .line 230
    .local v2, "count":I
    :goto_0
    if-eqz v0, :cond_2

    if-lez v2, :cond_2

    .line 232
    :try_start_0
    invoke-interface {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;->run()Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v3
    :try_end_0
    .catch Lcom/sec/internal/ims/config/exception/NoInitialDataException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Lcom/sec/internal/ims/config/exception/UnknownStatusException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Landroid/database/sqlite/SQLiteFullException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v3

    .line 264
    :goto_1
    goto/16 :goto_2

    .line 256
    :catch_0
    move-exception v3

    .line 257
    .local v3, "e":Ljava/lang/Exception;
    invoke-virtual {v3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 258
    sget-object v4, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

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

    .line 260
    :cond_0
    sget-object v4, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v5, "wait 1 sec and retry"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 261
    const-wide/16 v4, 0x3e8

    invoke-virtual {p0, v4, v5}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->sleep(J)V

    .line 262
    new-instance v4, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Initialize;

    invoke-direct {v4, p0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Initialize;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowUp;Lcom/sec/internal/ims/config/workflow/WorkflowUp$1;)V

    move-object v0, v4

    .line 263
    invoke-virtual {v3}, Ljava/lang/Exception;->printStackTrace()V

    goto/16 :goto_2

    .line 251
    .end local v3    # "e":Ljava/lang/Exception;
    :catch_1
    move-exception v3

    .line 252
    .local v3, "e":Landroid/database/sqlite/SQLiteFullException;
    sget-object v4, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "SQLiteFullException occur:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteFullException;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 253
    sget-object v4, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    const-string v5, "finish workflow"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 254
    new-instance v4, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Finish;

    invoke-direct {v4, p0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Finish;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowUp;Lcom/sec/internal/ims/config/workflow/WorkflowUp$1;)V

    move-object v0, v4

    .line 255
    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteFullException;->printStackTrace()V

    .end local v3    # "e":Landroid/database/sqlite/SQLiteFullException;
    goto :goto_1

    .line 239
    :catch_2
    move-exception v3

    .line 240
    .local v3, "e":Lcom/sec/internal/ims/config/exception/UnknownStatusException;
    invoke-virtual {v3}, Lcom/sec/internal/ims/config/exception/UnknownStatusException;->getMessage()Ljava/lang/String;

    move-result-object v4

    .line 241
    .local v4, "message":Ljava/lang/String;
    sget-object v5, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "UnknownStatusException: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 242
    const-string v5, "body and cookie are null"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 243
    new-instance v5, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Finish;

    invoke-direct {v5, p0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Finish;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowUp;Lcom/sec/internal/ims/config/workflow/WorkflowUp$1;)V

    move-object v0, v5

    .line 244
    invoke-virtual {v3}, Lcom/sec/internal/ims/config/exception/UnknownStatusException;->printStackTrace()V

    goto/16 :goto_1

    .line 246
    :cond_1
    sget-object v5, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v6, "wait 2 sec and retry"

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 247
    const-wide/16 v5, 0x7d0

    invoke-virtual {p0, v5, v6}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->sleep(J)V

    .line 248
    new-instance v5, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Initialize;

    invoke-direct {v5, p0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Initialize;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowUp;Lcom/sec/internal/ims/config/workflow/WorkflowUp$1;)V

    move-object v0, v5

    .line 249
    invoke-virtual {v3}, Lcom/sec/internal/ims/config/exception/UnknownStatusException;->printStackTrace()V

    goto/16 :goto_1

    .line 233
    .end local v3    # "e":Lcom/sec/internal/ims/config/exception/UnknownStatusException;
    .end local v4    # "message":Ljava/lang/String;
    :catch_3
    move-exception v3

    .line 234
    .local v3, "e":Lcom/sec/internal/ims/config/exception/NoInitialDataException;
    sget-object v4, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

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

    .line 235
    sget-object v4, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v5, "wait 10 sec and retry"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 236
    const-wide/16 v4, 0x2710

    invoke-virtual {p0, v4, v5}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->sleep(J)V

    .line 237
    new-instance v4, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Initialize;

    invoke-direct {v4, p0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Initialize;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowUp;Lcom/sec/internal/ims/config/workflow/WorkflowUp$1;)V

    move-object v0, v4

    .line 238
    invoke-virtual {v3}, Lcom/sec/internal/ims/config/exception/NoInitialDataException;->printStackTrace()V

    .end local v3    # "e":Lcom/sec/internal/ims/config/exception/NoInitialDataException;
    goto/16 :goto_1

    .line 265
    :goto_2
    add-int/lit8 v2, v2, -0x1

    goto/16 :goto_0

    .line 267
    :cond_2
    return-void
.end method
