.class public Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;
.super Lcom/sec/internal/ims/config/workflow/WorkflowBase;
.source "WorkflowPrimaryDevice.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$Finish;,
        Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$Store;,
        Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$Parse;,
        Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$Authorize;,
        Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$FetchOtp;,
        Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$FetchHttps;,
        Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$FetchHttp;,
        Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$Initialize;
    }
.end annotation


# static fields
.field private static final IMS_SWITCH:Ljava/lang/String; = "imsswitch"

.field private static final LOG_TAG_BASE:Ljava/lang/String;


# instance fields
.field private LOG_TAG:Ljava/lang/String;

.field protected mIsheaderEnrichment:Z

.field private mRcsSwitchListener:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

.field private mRescheduleValidityTimer:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 44
    const-class v0, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->LOG_TAG_BASE:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;Landroid/os/Handler;Lcom/sec/internal/ims/util/Mno;Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;I)V
    .locals 14
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "handler"    # Landroid/os/Handler;
    .param p4, "mno"    # Lcom/sec/internal/ims/util/Mno;
    .param p5, "telephonyAdapter"    # Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;
    .param p6, "phoneId"    # I

    .line 64
    move-object v11, p0

    new-instance v6, Lcom/sec/internal/ims/config/adapters/StorageAdapter;

    invoke-direct {v6}, Lcom/sec/internal/ims/config/adapters/StorageAdapter;-><init>()V

    new-instance v7, Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-direct {v7}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;-><init>()V

    new-instance v8, Lcom/sec/internal/ims/config/adapters/XmlParserAdapter;

    invoke-direct {v8}, Lcom/sec/internal/ims/config/adapters/XmlParserAdapter;-><init>()V

    new-instance v9, Lcom/sec/internal/ims/config/adapters/DialogAdapter;

    move-object/from16 v12, p2

    move-object/from16 v13, p3

    invoke-direct {v9, v12, v13}, Lcom/sec/internal/ims/config/adapters/DialogAdapter;-><init>(Landroid/content/Context;Landroid/os/Handler;)V

    move-object v0, p0

    move-object v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move/from16 v10, p6

    invoke-direct/range {v0 .. v10}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;-><init>(Landroid/os/Looper;Landroid/content/Context;Landroid/os/Handler;Lcom/sec/internal/ims/util/Mno;Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;Lcom/sec/internal/ims/config/interfaces/IXmlParserAdapter;Lcom/sec/internal/ims/config/interfaces/IDialogAdapter;I)V

    .line 45
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->LOG_TAG_BASE:Ljava/lang/String;

    iput-object v0, v11, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->LOG_TAG:Ljava/lang/String;

    .line 48
    const/4 v0, 0x0

    iput-boolean v0, v11, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->mIsheaderEnrichment:Z

    .line 49
    iput-boolean v0, v11, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->mRescheduleValidityTimer:Z

    .line 50
    new-instance v0, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$1;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$1;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;)V

    iput-object v0, v11, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->mRcsSwitchListener:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    .line 68
    iget-object v0, v11, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-static {v0}, Lcom/sec/internal/ims/config/ImsUtil;->isRcsEur(Lcom/sec/internal/ims/util/Mno;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 69
    invoke-direct {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->registerListenersAndObservers()V

    .line 72
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->LOG_TAG_BASE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v1, p6

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v11, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->LOG_TAG:Ljava/lang/String;

    .line 73
    return-void
.end method

.method static synthetic access$000(Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;

    .line 43
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method private registerListenersAndObservers()V
    .locals 3

    .line 111
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->mContext:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "imsswitch_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->mPhoneId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->mRcsSwitchListener:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    .line 112
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 113
    return-void
.end method

.method private unregisterListenersAndObservers()V
    .locals 3

    .line 116
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->mContext:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "imsswitch_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->mPhoneId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->mRcsSwitchListener:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    .line 117
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 118
    return-void
.end method


# virtual methods
.method public cleanup()V
    .locals 0

    .line 481
    invoke-super {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->cleanup()V

    .line 482
    invoke-direct {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->unregisterListenersAndObservers()V

    .line 483
    return-void
.end method

.method protected getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    .locals 1
    .param p1, "type"    # I

    .line 161
    const/4 v0, 0x0

    return-object v0
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 77
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x5

    const/4 v2, 0x1

    if-eq v0, v1, :cond_2

    const/16 v1, 0xa

    if-eq v0, v1, :cond_0

    .line 106
    invoke-super {p0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->handleMessage(Landroid/os/Message;)V

    goto :goto_0

    .line 95
    :cond_0
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 96
    .local v0, "isUserInputRcs":Z
    if-eqz v0, :cond_1

    iget-boolean v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->mRescheduleValidityTimer:Z

    if-eqz v1, :cond_1

    .line 97
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Rescheduling validity timer due to RCS switch change"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 98
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->mRescheduleValidityTimer:Z

    .line 99
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->getVersion()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->scheduleAutoconfig(I)V

    goto :goto_0

    .line 101
    :cond_1
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->cancelValidityTimer()V

    .line 102
    iput-boolean v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->mRescheduleValidityTimer:Z

    .line 104
    goto :goto_0

    .line 79
    .end local v0    # "isUserInputRcs":Z
    :cond_2
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->isSmsAppDefault()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 80
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    iget v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->mPhoneId:I

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->isRcsEnabledByPhoneId(I)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 81
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "sms default application is changed to samsung, schedule autoconf"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->getVersion()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->scheduleAutoconfig(I)V

    goto :goto_0

    .line 86
    :cond_3
    iput-boolean v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->mRescheduleValidityTimer:Z

    goto :goto_0

    .line 88
    :cond_4
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->isSmsAppDefault()Z

    move-result v0

    if-nez v0, :cond_5

    .line 89
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "sms default application is changed to non-samsung, cancel validity timer"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->cancelValidityTimer()V

    .line 108
    :cond_5
    :goto_0
    return-void
.end method

.method work()V
    .locals 7

    .line 122
    new-instance v0, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$Initialize;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$Initialize;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$1;)V

    .line 123
    .local v0, "next":Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    const/16 v2, 0x14

    .line 125
    .local v2, "count":I
    :goto_0
    if-eqz v0, :cond_1

    if-lez v2, :cond_1

    .line 127
    :try_start_0
    invoke-interface {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;->run()Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v3
    :try_end_0
    .catch Lcom/sec/internal/ims/config/exception/NoInitialDataException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Lcom/sec/internal/ims/config/exception/UnknownStatusException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Landroid/database/sqlite/SQLiteFullException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v3

    .line 153
    :goto_1
    goto/16 :goto_2

    .line 145
    :catch_0
    move-exception v3

    .line 146
    .local v3, "e":Ljava/lang/Exception;
    invoke-virtual {v3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 147
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->LOG_TAG:Ljava/lang/String;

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

    .line 149
    :cond_0
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v5, "wait 1 sec. and retry"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 150
    const-wide/16 v4, 0x3e8

    invoke-virtual {p0, v4, v5}, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->sleep(J)V

    .line 151
    new-instance v4, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$Initialize;

    invoke-direct {v4, p0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$Initialize;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$1;)V

    move-object v0, v4

    .line 152
    invoke-virtual {v3}, Ljava/lang/Exception;->printStackTrace()V

    goto/16 :goto_2

    .line 140
    .end local v3    # "e":Ljava/lang/Exception;
    :catch_1
    move-exception v3

    .line 141
    .local v3, "e":Landroid/database/sqlite/SQLiteFullException;
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->LOG_TAG:Ljava/lang/String;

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

    .line 142
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->LOG_TAG:Ljava/lang/String;

    const-string v5, "finish workflow"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 143
    new-instance v4, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$Finish;

    invoke-direct {v4, p0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$Finish;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$1;)V

    move-object v0, v4

    .line 144
    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteFullException;->printStackTrace()V

    .end local v3    # "e":Landroid/database/sqlite/SQLiteFullException;
    goto :goto_1

    .line 134
    :catch_2
    move-exception v3

    .line 135
    .local v3, "e":Lcom/sec/internal/ims/config/exception/UnknownStatusException;
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "UnknownStatusException occur:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/sec/internal/ims/config/exception/UnknownStatusException;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 136
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v5, "wait 2 sec. and retry"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 137
    const-wide/16 v4, 0x7d0

    invoke-virtual {p0, v4, v5}, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->sleep(J)V

    .line 138
    new-instance v4, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$Initialize;

    invoke-direct {v4, p0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$Initialize;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$1;)V

    move-object v0, v4

    .line 139
    invoke-virtual {v3}, Lcom/sec/internal/ims/config/exception/UnknownStatusException;->printStackTrace()V

    .end local v3    # "e":Lcom/sec/internal/ims/config/exception/UnknownStatusException;
    goto/16 :goto_1

    .line 128
    :catch_3
    move-exception v3

    .line 129
    .local v3, "e":Lcom/sec/internal/ims/config/exception/NoInitialDataException;
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "NoInitialDataException occur:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/sec/internal/ims/config/exception/NoInitialDataException;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 130
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v5, "wait 10 sec. and retry"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 131
    const-wide/16 v4, 0x2710

    invoke-virtual {p0, v4, v5}, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->sleep(J)V

    .line 132
    new-instance v4, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$Initialize;

    invoke-direct {v4, p0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$Initialize;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$1;)V

    move-object v0, v4

    .line 133
    invoke-virtual {v3}, Lcom/sec/internal/ims/config/exception/NoInitialDataException;->printStackTrace()V

    .end local v3    # "e":Lcom/sec/internal/ims/config/exception/NoInitialDataException;
    goto/16 :goto_1

    .line 154
    :goto_2
    add-int/lit8 v2, v2, -0x1

    goto/16 :goto_0

    .line 156
    :cond_1
    return-void
.end method
