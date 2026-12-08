.class public Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
.super Landroid/os/Handler;
.source "CloudMessageBufferSchedulingHandler.java"


# static fields
.field protected static final EVENT_BUFFERDBREADBATCHMESSAGE_JSONSUMMARY:I = 0x19

.field protected static final EVENT_BUFFERDBREADMESSAGE_JSONSUMMARY:I = 0x18

.field protected static final EVENT_DELETEMESSAGE_JSONSUMMARY:I = 0x13

.field protected static final EVENT_DOWNLOADMESSAGE_JSONSUMMARY:I = 0x15

.field protected static final EVENT_GCM_RECEIVED:I = 0x1a

.field protected static final EVENT_INITSYNC_TO_BUFFER:I = 0x1

.field protected static final EVENT_INITSYNC_TO_CHECKDUPLICATE:I = 0x2

.field protected static final EVENT_LINE_ACTIVATED:I = 0xc

.field protected static final EVENT_LINE_DEACTIVATED:I = 0xd

.field protected static final EVENT_NOTIFY_DATA:I = 0xa

.field protected static final EVENT_QUERY_FROM_MSGAPP_FAILED_MSG:I = 0x1e

.field protected static final EVENT_RCS_DB_READY:I = 0xb

.field protected static final EVENT_READMESSAGE_JSONSUMMARY:I = 0x11

.field protected static final EVENT_RECEIVEDMESSAGE_JSONSUMMARY:I = 0xf

.field protected static final EVENT_RESTARTSERVICE:I = 0xe

.field protected static final EVENT_RESYNC_PENDING_MSG:I = 0x1f

.field protected static final EVENT_SENDINGFAILMESSAGE_JSONSUMMARY:I = 0x17

.field protected static final EVENT_SENTMESSAGE_JSONSUMMARY:I = 0x10

.field protected static final EVENT_START_SYNC:I = 0x1b

.field protected static final EVENT_STOP_SYNC:I = 0x1c

.field protected static final EVENT_UNREADMESSAGE_JSONSUMMARY:I = 0x12

.field protected static final EVENT_UPDATE_FROM_CLOUD:I = 0x3

.field protected static final EVENT_UPDATE_FROM_DEVICE_IMFT:I = 0x5

.field protected static final EVENT_UPDATE_FROM_DEVICE_LEGACY:I = 0x6

.field protected static final EVENT_UPDATE_FROM_DEVICE_MSGAPP_FAILED:I = 0x1d

.field protected static final EVENT_UPDATE_FROM_DEVICE_MSGAPP_FETCHED:I = 0x8

.field protected static final EVENT_UPDATE_FROM_DEVICE_SESSION_PARTCPTS:I = 0x7

.field protected static final EVENT_UPDATE_NETAPI_WORKINGSTATUS:I = 0x4

.field protected static final EVENT_UPLOADMESSAGE_JSONSUMMARY:I = 0x14

.field protected static final EVENT_WIPEOUTMESSAGE_JSONSUMMARY:I = 0x16

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private mBufferDBChangeNetAPI:Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;

.field private mBufferDBloaded:Z

.field protected final mCallLogScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;

.field private final mCallbackMsgApp:Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;

.field private final mContext:Landroid/content/Context;

.field private final mDeviceDataChangeListener:Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;

.field protected final mFaxScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/FaxScheduler;

.field private mIsGoforwardSync:Z

.field protected final mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

.field protected final mMultiLnScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MultiLineScheduler;

.field private mProvisionSuccess:Z

.field private mRCSDbReady:Z

.field protected final mRcsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

.field private final mScheduleRule:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;

.field protected final mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

.field protected final mSummaryQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

.field protected final mVVMScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;


# direct methods
.method private static synthetic $closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    .locals 1
    .param p0, "x0"    # Ljava/lang/Throwable;
    .param p1, "x1"    # Ljava/lang/AutoCloseable;

    .line 548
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

    .line 80
    const-class v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;)V
    .locals 24
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "deviceDataListener"    # Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;
    .param p4, "callback"    # Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;

    .line 132
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    invoke-direct/range {p0 .. p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 85
    const/4 v2, 0x0

    iput-object v2, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mBufferDBChangeNetAPI:Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;

    .line 86
    const/4 v2, 0x0

    iput-boolean v2, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRCSDbReady:Z

    .line 87
    iput-boolean v2, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mProvisionSuccess:Z

    .line 88
    nop

    .line 89
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getBufferDbLoaded()Z

    move-result v3

    iput-boolean v3, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mBufferDBloaded:Z

    .line 90
    iput-boolean v2, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mIsGoforwardSync:Z

    .line 133
    sget-object v2, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v3, "onCreate"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 134
    iput-object v1, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mContext:Landroid/content/Context;

    .line 135
    new-instance v2, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;

    invoke-direct {v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;-><init>()V

    iput-object v2, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mScheduleRule:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;

    .line 136
    move-object/from16 v2, p3

    iput-object v2, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mDeviceDataChangeListener:Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;

    .line 137
    move-object/from16 v3, p4

    iput-object v3, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mCallbackMsgApp:Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;

    .line 138
    new-instance v4, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;

    invoke-direct {v4}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;-><init>()V

    iput-object v4, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mBufferDBChangeNetAPI:Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;

    .line 139
    new-instance v4, Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    iget-object v5, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mCallbackMsgApp:Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;

    invoke-direct {v4, v1, v5}, Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;-><init>(Landroid/content/Context;Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;)V

    iput-object v4, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSummaryQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    .line 140
    new-instance v4, Lcom/sec/internal/ims/cmstore/syncschedulers/MultiLineScheduler;

    iget-object v7, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mContext:Landroid/content/Context;

    iget-object v8, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mScheduleRule:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;

    iget-object v9, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSummaryQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    iget-object v10, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mDeviceDataChangeListener:Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;

    iget-object v11, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mCallbackMsgApp:Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;

    move-object v6, v4

    move-object/from16 v12, p1

    invoke-direct/range {v6 .. v12}, Lcom/sec/internal/ims/cmstore/syncschedulers/MultiLineScheduler;-><init>(Landroid/content/Context;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;Landroid/os/Looper;)V

    iput-object v4, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMultiLnScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MultiLineScheduler;

    .line 142
    new-instance v4, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    iget-object v13, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mContext:Landroid/content/Context;

    iget-object v14, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mScheduleRule:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;

    iget-object v15, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSummaryQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    iget-object v5, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMultiLnScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MultiLineScheduler;

    iget-object v6, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mDeviceDataChangeListener:Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;

    iget-object v7, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mCallbackMsgApp:Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;

    move-object v12, v4

    move-object/from16 v16, v5

    move-object/from16 v17, v6

    move-object/from16 v18, v7

    move-object/from16 v19, p1

    invoke-direct/range {v12 .. v19}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;-><init>(Landroid/content/Context;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;Lcom/sec/internal/ims/cmstore/syncschedulers/MultiLineScheduler;Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;Landroid/os/Looper;)V

    iput-object v4, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    .line 144
    new-instance v4, Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    iget-object v5, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mContext:Landroid/content/Context;

    iget-object v6, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mScheduleRule:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;

    iget-object v7, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSummaryQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    iget-object v8, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMultiLnScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MultiLineScheduler;

    iget-object v9, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mDeviceDataChangeListener:Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;

    iget-object v10, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mCallbackMsgApp:Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;

    move-object/from16 v16, v4

    move-object/from16 v17, v5

    move-object/from16 v18, v6

    move-object/from16 v19, v7

    move-object/from16 v20, v8

    move-object/from16 v21, v9

    move-object/from16 v22, v10

    move-object/from16 v23, p1

    invoke-direct/range {v16 .. v23}, Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;-><init>(Landroid/content/Context;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;Lcom/sec/internal/ims/cmstore/syncschedulers/MultiLineScheduler;Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;Landroid/os/Looper;)V

    iput-object v4, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    .line 146
    new-instance v4, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

    iget-object v12, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mContext:Landroid/content/Context;

    iget-object v13, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mScheduleRule:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;

    iget-object v14, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSummaryQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    iget-object v15, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mDeviceDataChangeListener:Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;

    iget-object v5, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mCallbackMsgApp:Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;

    iget-object v6, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    iget-object v7, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    move-object v11, v4

    move-object/from16 v16, v5

    move-object/from16 v17, v6

    move-object/from16 v18, v7

    move-object/from16 v19, p1

    invoke-direct/range {v11 .. v19}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;-><init>(Landroid/content/Context;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;Landroid/os/Looper;)V

    iput-object v4, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRcsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

    .line 148
    new-instance v4, Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;

    iget-object v5, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mContext:Landroid/content/Context;

    iget-object v6, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mScheduleRule:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;

    iget-object v7, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSummaryQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    iget-object v8, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mDeviceDataChangeListener:Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;

    iget-object v9, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mCallbackMsgApp:Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;

    move-object/from16 v16, v4

    move-object/from16 v17, v5

    move-object/from16 v18, v6

    move-object/from16 v19, v7

    move-object/from16 v20, v8

    move-object/from16 v21, v9

    move-object/from16 v22, p1

    invoke-direct/range {v16 .. v22}, Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;-><init>(Landroid/content/Context;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;Landroid/os/Looper;)V

    iput-object v4, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mVVMScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;

    .line 150
    new-instance v4, Lcom/sec/internal/ims/cmstore/syncschedulers/FaxScheduler;

    iget-object v11, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mContext:Landroid/content/Context;

    iget-object v12, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mScheduleRule:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;

    iget-object v13, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSummaryQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    iget-object v14, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mDeviceDataChangeListener:Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;

    iget-object v15, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mCallbackMsgApp:Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;

    move-object v10, v4

    move-object/from16 v16, p1

    invoke-direct/range {v10 .. v16}, Lcom/sec/internal/ims/cmstore/syncschedulers/FaxScheduler;-><init>(Landroid/content/Context;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;Landroid/os/Looper;)V

    iput-object v4, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mFaxScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/FaxScheduler;

    .line 152
    new-instance v4, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;

    iget-object v5, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mContext:Landroid/content/Context;

    iget-object v6, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mScheduleRule:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;

    iget-object v7, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSummaryQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    iget-object v8, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mDeviceDataChangeListener:Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;

    iget-object v9, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mCallbackMsgApp:Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;

    move-object/from16 v16, v4

    move-object/from16 v17, v5

    move-object/from16 v18, v6

    move-object/from16 v19, v7

    move-object/from16 v20, v8

    move-object/from16 v21, v9

    invoke-direct/range {v16 .. v22}, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;-><init>(Landroid/content/Context;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;Landroid/os/Looper;)V

    iput-object v4, v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mCallLogScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;

    .line 154
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->registerRegistrants()V

    .line 155
    return-void
.end method

.method private cleanAllBufferDB()V
    .locals 1

    .line 2051
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->cleanAllBufferDB()V

    .line 2052
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;->cleanAllBufferDB()V

    .line 2053
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRcsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->cleanAllBufferDB()V

    .line 2054
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->setBufferDBLoaded(Z)V

    .line 2055
    return-void
.end method

.method private decodeJson(Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;)Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;
    .locals 36
    .param p1, "appType"    # Ljava/lang/String;
    .param p2, "json"    # Ljava/lang/String;
    .param p3, "operation"    # Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    .line 2092
    move-object/from16 v1, p0

    move-object/from16 v13, p3

    const-string v0, "correlationId"

    const-string v14, "correlationTag"

    const-string/jumbo v15, "preferred_line"

    const-string v12, "chatid"

    const-string v11, "id"

    const-string/jumbo v10, "type"

    const-string v9, "islocalonly"

    new-instance v2, Lcom/google/gson/JsonParser;

    invoke-direct {v2}, Lcom/google/gson/JsonParser;-><init>()V

    move-object v8, v2

    .line 2093
    .local v8, "parser":Lcom/google/gson/JsonParser;
    new-instance v2, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;

    invoke-direct {v2}, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;-><init>()V

    move-object v7, v2

    .line 2094
    .local v7, "chgList":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;
    const/4 v2, 0x0

    .line 2096
    .local v2, "jsonElmt":Lcom/google/gson/JsonElement;
    const/16 v16, 0x0

    move-object/from16 v6, p2

    :try_start_0
    invoke-virtual {v8, v6}, Lcom/google/gson/JsonParser;->parse(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v3
    :try_end_0
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_0 .. :try_end_0} :catch_7
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_6

    move-object/from16 v17, v3

    .line 2097
    .end local v2    # "jsonElmt":Lcom/google/gson/JsonElement;
    .local v17, "jsonElmt":Lcom/google/gson/JsonElement;
    :try_start_1
    invoke-virtual/range {v17 .. v17}, Lcom/google/gson/JsonElement;->isJsonArray()Z

    move-result v2

    if-eqz v2, :cond_20

    .line 2098
    invoke-virtual/range {v17 .. v17}, Lcom/google/gson/JsonElement;->getAsJsonArray()Lcom/google/gson/JsonArray;

    move-result-object v2

    move-object v5, v2

    .line 2099
    .local v5, "jArray":Lcom/google/gson/JsonArray;
    const/4 v2, 0x0

    move v4, v2

    .local v4, "i":I
    :goto_0
    invoke-virtual {v5}, Lcom/google/gson/JsonArray;->size()I

    move-result v2

    if-ge v4, v2, :cond_1f

    .line 2100
    invoke-virtual {v5, v4}, Lcom/google/gson/JsonArray;->get(I)Lcom/google/gson/JsonElement;

    move-result-object v2

    move-object/from16 v18, v2

    .line 2101
    .local v18, "elemt":Lcom/google/gson/JsonElement;
    const/4 v2, 0x0

    .line 2103
    .local v2, "type":Ljava/lang/String;
    const/4 v3, 0x0

    .line 2104
    .local v3, "correlationTag":Ljava/lang/String;
    const/16 v19, 0x0

    .line 2105
    .local v19, "correlationId":Ljava/lang/String;
    const/16 v20, 0x0

    .line 2106
    .local v20, "rowId":I
    const/16 v21, 0x0

    .line 2107
    .local v21, "line":Ljava/lang/String;
    const/16 v22, 0x0

    .line 2108
    .local v22, "chatId":Ljava/lang/String;
    const/16 v23, 0x0

    .line 2109
    .local v23, "vvmchange":Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate;
    move-object/from16 v24, v2

    .end local v2    # "type":Ljava/lang/String;
    .local v24, "type":Ljava/lang/String;
    invoke-virtual/range {v18 .. v18}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v2

    invoke-virtual {v2, v9}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v2
    :try_end_1
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_1 .. :try_end_1} :catch_5
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_4

    if-eqz v2, :cond_2

    .line 2111
    :try_start_2
    invoke-virtual/range {v18 .. v18}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v2

    .line 2112
    invoke-virtual {v2, v9}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v2

    .line 2113
    invoke-virtual {v2}, Lcom/google/gson/JsonElement;->isJsonNull()Z

    move-result v2

    if-nez v2, :cond_1

    .line 2114
    invoke-virtual/range {v18 .. v18}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v2

    .line 2115
    invoke-virtual {v2, v9}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v2

    .line 2116
    invoke-virtual {v2}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v2

    .line 2117
    .local v2, "isLocal":Ljava/lang/String;
    move-object/from16 v25, v3

    .end local v3    # "correlationTag":Ljava/lang/String;
    .local v25, "correlationTag":Ljava/lang/String;
    const-string/jumbo v3, "true"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 2118
    sget-object v3, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    move-object/from16 v26, v2

    .end local v2    # "isLocal":Ljava/lang/String;
    .local v26, "isLocal":Ljava/lang/String;
    const-string v2, "local operation only, not updating cloud, skip"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 2120
    move-object/from16 v25, v0

    move/from16 v26, v4

    move-object/from16 v29, v5

    move-object/from16 v30, v7

    move-object/from16 v31, v8

    move-object/from16 v32, v9

    move-object/from16 v33, v10

    move-object/from16 v34, v11

    move-object/from16 v35, v12

    goto/16 :goto_10

    .line 2117
    .end local v26    # "isLocal":Ljava/lang/String;
    .restart local v2    # "isLocal":Ljava/lang/String;
    :cond_0
    move-object/from16 v26, v2

    .end local v2    # "isLocal":Ljava/lang/String;
    .restart local v26    # "isLocal":Ljava/lang/String;
    goto :goto_1

    .line 2113
    .end local v25    # "correlationTag":Ljava/lang/String;
    .end local v26    # "isLocal":Ljava/lang/String;
    .restart local v3    # "correlationTag":Ljava/lang/String;
    :cond_1
    move-object/from16 v25, v3

    .end local v3    # "correlationTag":Ljava/lang/String;
    .restart local v25    # "correlationTag":Ljava/lang/String;
    goto :goto_1

    .line 2245
    .end local v4    # "i":I
    .end local v5    # "jArray":Lcom/google/gson/JsonArray;
    .end local v18    # "elemt":Lcom/google/gson/JsonElement;
    .end local v19    # "correlationId":Ljava/lang/String;
    .end local v20    # "rowId":I
    .end local v21    # "line":Ljava/lang/String;
    .end local v22    # "chatId":Ljava/lang/String;
    .end local v23    # "vvmchange":Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate;
    .end local v24    # "type":Ljava/lang/String;
    .end local v25    # "correlationTag":Ljava/lang/String;
    :catch_0
    move-exception v0

    move-object/from16 v30, v7

    move-object/from16 v31, v8

    goto/16 :goto_12

    .line 2242
    :catch_1
    move-exception v0

    move-object/from16 v30, v7

    move-object/from16 v31, v8

    goto/16 :goto_13

    .line 2109
    .restart local v3    # "correlationTag":Ljava/lang/String;
    .restart local v4    # "i":I
    .restart local v5    # "jArray":Lcom/google/gson/JsonArray;
    .restart local v18    # "elemt":Lcom/google/gson/JsonElement;
    .restart local v19    # "correlationId":Ljava/lang/String;
    .restart local v20    # "rowId":I
    .restart local v21    # "line":Ljava/lang/String;
    .restart local v22    # "chatId":Ljava/lang/String;
    .restart local v23    # "vvmchange":Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate;
    .restart local v24    # "type":Ljava/lang/String;
    :cond_2
    move-object/from16 v25, v3

    .line 2123
    .end local v3    # "correlationTag":Ljava/lang/String;
    .restart local v25    # "correlationTag":Ljava/lang/String;
    :goto_1
    :try_start_3
    invoke-virtual/range {v18 .. v18}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v2

    invoke-virtual {v2, v10}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v2
    :try_end_3
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_3 .. :try_end_3} :catch_5
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_4

    if-eqz v2, :cond_4

    .line 2124
    :try_start_4
    invoke-virtual/range {v18 .. v18}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v2

    .line 2125
    invoke-virtual {v2, v10}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v2

    invoke-virtual {v2}, Lcom/google/gson/JsonElement;->isJsonNull()Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_2

    .line 2128
    :cond_3
    invoke-virtual/range {v18 .. v18}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v2

    .line 2129
    invoke-virtual {v2, v10}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v2

    invoke-virtual {v2}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v2
    :try_end_4
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    move-object v3, v2

    .end local v24    # "type":Ljava/lang/String;
    .local v2, "type":Ljava/lang/String;
    goto :goto_3

    .line 2126
    .end local v2    # "type":Ljava/lang/String;
    .restart local v24    # "type":Ljava/lang/String;
    :cond_4
    :goto_2
    const/4 v2, 0x0

    move-object v3, v2

    .line 2131
    .end local v24    # "type":Ljava/lang/String;
    .local v3, "type":Ljava/lang/String;
    :goto_3
    :try_start_5
    invoke-virtual/range {v18 .. v18}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v2

    invoke-virtual {v2, v11}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v2
    :try_end_5
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_5 .. :try_end_5} :catch_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_4

    if-eqz v2, :cond_6

    .line 2132
    :try_start_6
    invoke-virtual/range {v18 .. v18}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v2

    invoke-virtual {v2, v11}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v2

    .line 2133
    invoke-virtual {v2}, Lcom/google/gson/JsonElement;->isJsonNull()Z

    move-result v2

    if-eqz v2, :cond_5

    goto :goto_4

    .line 2136
    :cond_5
    invoke-virtual/range {v18 .. v18}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v2

    .line 2137
    invoke-virtual {v2, v11}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v2

    invoke-virtual {v2}, Lcom/google/gson/JsonElement;->getAsInt()I

    move-result v2
    :try_end_6
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_6 .. :try_end_6} :catch_1
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    move/from16 v20, v2

    .end local v20    # "rowId":I
    .local v2, "rowId":I
    goto :goto_5

    .line 2134
    .end local v2    # "rowId":I
    .restart local v20    # "rowId":I
    :cond_6
    :goto_4
    const/4 v2, 0x0

    move/from16 v20, v2

    .line 2139
    :goto_5
    :try_start_7
    invoke-virtual/range {v18 .. v18}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v2

    invoke-virtual {v2, v12}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v2
    :try_end_7
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_7 .. :try_end_7} :catch_5
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_4

    if-eqz v2, :cond_8

    .line 2140
    :try_start_8
    invoke-virtual/range {v18 .. v18}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v2

    .line 2141
    invoke-virtual {v2, v12}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v2

    invoke-virtual {v2}, Lcom/google/gson/JsonElement;->isJsonNull()Z

    move-result v2

    if-eqz v2, :cond_7

    goto :goto_6

    .line 2144
    :cond_7
    invoke-virtual/range {v18 .. v18}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v2

    .line 2145
    invoke-virtual {v2, v12}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v2

    invoke-virtual {v2}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v2
    :try_end_8
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_8 .. :try_end_8} :catch_1
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    move-object/from16 v22, v2

    .end local v22    # "chatId":Ljava/lang/String;
    .local v2, "chatId":Ljava/lang/String;
    goto :goto_7

    .line 2142
    .end local v2    # "chatId":Ljava/lang/String;
    .restart local v22    # "chatId":Ljava/lang/String;
    :cond_8
    :goto_6
    const/4 v2, 0x0

    move-object/from16 v22, v2

    .line 2147
    :goto_7
    :try_start_9
    invoke-virtual/range {v18 .. v18}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v2

    invoke-virtual {v2, v15}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v2
    :try_end_9
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_9 .. :try_end_9} :catch_5
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_4

    if-eqz v2, :cond_a

    .line 2149
    :try_start_a
    invoke-virtual/range {v18 .. v18}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v2

    .line 2150
    invoke-virtual {v2, v15}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v2

    .line 2151
    invoke-virtual {v2}, Lcom/google/gson/JsonElement;->isJsonNull()Z

    move-result v2

    if-eqz v2, :cond_9

    goto :goto_8

    .line 2155
    :cond_9
    invoke-virtual/range {v18 .. v18}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v2

    .line 2156
    invoke-virtual {v2, v15}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v2

    .line 2157
    invoke-virtual {v2}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v2

    .line 2155
    invoke-static {v2}, Lcom/sec/internal/ims/cmstore/utils/Util;->getTelUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_a
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_a .. :try_end_a} :catch_1
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_0

    move-object/from16 v21, v2

    .end local v21    # "line":Ljava/lang/String;
    .local v2, "line":Ljava/lang/String;
    goto :goto_9

    .line 2152
    .end local v2    # "line":Ljava/lang/String;
    .restart local v21    # "line":Ljava/lang/String;
    :cond_a
    :goto_8
    :try_start_b
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v2

    .line 2153
    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getUserTelCtn()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v21, v2

    .line 2159
    :goto_9
    invoke-virtual/range {v18 .. v18}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v2

    invoke-virtual {v2, v14}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v2
    :try_end_b
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_b .. :try_end_b} :catch_5
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_4

    if-eqz v2, :cond_c

    .line 2161
    :try_start_c
    invoke-virtual/range {v18 .. v18}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v2

    .line 2162
    invoke-virtual {v2, v14}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v2

    .line 2163
    invoke-virtual {v2}, Lcom/google/gson/JsonElement;->isJsonNull()Z

    move-result v2

    if-eqz v2, :cond_b

    goto :goto_a

    .line 2166
    :cond_b
    invoke-virtual/range {v18 .. v18}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v2

    .line 2167
    invoke-virtual {v2, v14}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v2

    .line 2168
    invoke-virtual {v2}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v2
    :try_end_c
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_c .. :try_end_c} :catch_1
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_0

    move-object/from16 v24, v2

    .end local v25    # "correlationTag":Ljava/lang/String;
    .local v2, "correlationTag":Ljava/lang/String;
    goto :goto_b

    .line 2164
    .end local v2    # "correlationTag":Ljava/lang/String;
    .restart local v25    # "correlationTag":Ljava/lang/String;
    :cond_c
    :goto_a
    const/4 v2, 0x0

    move-object/from16 v24, v2

    .line 2170
    .end local v25    # "correlationTag":Ljava/lang/String;
    .local v24, "correlationTag":Ljava/lang/String;
    :goto_b
    :try_start_d
    invoke-virtual/range {v18 .. v18}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v2
    :try_end_d
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_d .. :try_end_d} :catch_5
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_4

    if-eqz v2, :cond_e

    .line 2172
    :try_start_e
    invoke-virtual/range {v18 .. v18}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v2

    .line 2173
    invoke-virtual {v2, v0}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v2

    .line 2174
    invoke-virtual {v2}, Lcom/google/gson/JsonElement;->isJsonNull()Z

    move-result v2

    if-eqz v2, :cond_d

    goto :goto_c

    .line 2177
    :cond_d
    invoke-virtual/range {v18 .. v18}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v2

    .line 2178
    invoke-virtual {v2, v0}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v2

    .line 2179
    invoke-virtual {v2}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v2
    :try_end_e
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_e .. :try_end_e} :catch_1
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_0

    move-object/from16 v19, v2

    .end local v19    # "correlationId":Ljava/lang/String;
    .local v2, "correlationId":Ljava/lang/String;
    goto :goto_d

    .line 2175
    .end local v2    # "correlationId":Ljava/lang/String;
    .restart local v19    # "correlationId":Ljava/lang/String;
    :cond_e
    :goto_c
    const/4 v2, 0x0

    move-object/from16 v19, v2

    .line 2181
    :goto_d
    :try_start_f
    const-string v2, "SMS"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_f

    .line 2182
    const/4 v2, 0x3

    move-object/from16 v25, v0

    move v0, v2

    move/from16 v26, v4

    .local v2, "tableIndex":I
    goto/16 :goto_f

    .line 2183
    .end local v2    # "tableIndex":I
    :cond_f
    const-string v2, "MMS"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_10

    .line 2184
    const/4 v2, 0x4

    move-object/from16 v25, v0

    move v0, v2

    move/from16 v26, v4

    .restart local v2    # "tableIndex":I
    goto/16 :goto_f

    .line 2185
    .end local v2    # "tableIndex":I
    :cond_10
    const-string v2, "CHAT"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_11

    .line 2186
    const/4 v2, 0x1

    move-object/from16 v25, v0

    move v0, v2

    move/from16 v26, v4

    .restart local v2    # "tableIndex":I
    goto/16 :goto_f

    .line 2187
    .end local v2    # "tableIndex":I
    :cond_11
    const-string v2, "FT"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_12

    .line 2188
    const/4 v2, 0x1

    move-object/from16 v25, v0

    move v0, v2

    move/from16 v26, v4

    .restart local v2    # "tableIndex":I
    goto/16 :goto_f

    .line 2189
    .end local v2    # "tableIndex":I
    :cond_12
    const-string v2, "FAX"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_13

    .line 2190
    const/16 v2, 0x15

    move-object/from16 v25, v0

    move v0, v2

    move/from16 v26, v4

    .restart local v2    # "tableIndex":I
    goto/16 :goto_f

    .line 2191
    .end local v2    # "tableIndex":I
    :cond_13
    const-string v2, "MSG_ALL"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_14

    .line 2193
    const/4 v2, 0x0

    move-object/from16 v25, v0

    move v0, v2

    move/from16 v26, v4

    .restart local v2    # "tableIndex":I
    goto/16 :goto_f

    .line 2194
    .end local v2    # "tableIndex":I
    :cond_14
    const-string v2, "CALLLOGDATA"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_15

    .line 2196
    const/16 v2, 0x10

    move-object/from16 v25, v0

    move v0, v2

    move/from16 v26, v4

    .restart local v2    # "tableIndex":I
    goto/16 :goto_f

    .line 2197
    .end local v2    # "tableIndex":I
    :cond_15
    const-string v2, "VVMDATA"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_16

    .line 2199
    const/16 v2, 0x11

    move-object/from16 v25, v0

    move v0, v2

    move/from16 v26, v4

    .restart local v2    # "tableIndex":I
    goto/16 :goto_f

    .line 2200
    .end local v2    # "tableIndex":I
    :cond_16
    const-string v2, "PIN"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2
    :try_end_f
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_f .. :try_end_f} :catch_5
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_4

    if-eqz v2, :cond_17

    .line 2202
    const/16 v2, 0x13

    .line 2203
    .restart local v2    # "tableIndex":I
    move-object/from16 v25, v0

    :try_start_10
    invoke-virtual/range {v18 .. v18}, Lcom/google/gson/JsonElement;->toString()Ljava/lang/String;

    move-result-object v0

    move/from16 v26, v4

    .end local v4    # "i":I
    .local v26, "i":I
    sget-object v4, Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmTypeChange;->PIN:Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmTypeChange;

    invoke-direct {v1, v0, v2, v4}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->getVvmChangeParam(Ljava/lang/String;ILcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmTypeChange;)Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate;

    move-result-object v0
    :try_end_10
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_10 .. :try_end_10} :catch_1
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_0

    move-object/from16 v23, v0

    move v0, v2

    .end local v23    # "vvmchange":Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate;
    .local v0, "vvmchange":Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate;
    goto/16 :goto_f

    .line 2205
    .end local v0    # "vvmchange":Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate;
    .end local v2    # "tableIndex":I
    .end local v26    # "i":I
    .restart local v4    # "i":I
    .restart local v23    # "vvmchange":Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate;
    :cond_17
    move-object/from16 v25, v0

    move/from16 v26, v4

    .end local v4    # "i":I
    .restart local v26    # "i":I
    :try_start_11
    const-string v0, "PROFILE"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0
    :try_end_11
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_11 .. :try_end_11} :catch_5
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_4

    if-eqz v0, :cond_18

    .line 2207
    const/16 v0, 0x14

    .line 2208
    .local v0, "tableIndex":I
    :try_start_12
    invoke-virtual/range {v18 .. v18}, Lcom/google/gson/JsonElement;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v4, Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmTypeChange;->FULLPROFILE:Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmTypeChange;

    invoke-direct {v1, v2, v0, v4}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->getVvmChangeParam(Ljava/lang/String;ILcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmTypeChange;)Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate;

    move-result-object v2
    :try_end_12
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_12 .. :try_end_12} :catch_1
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_0

    move-object/from16 v23, v2

    .end local v23    # "vvmchange":Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate;
    .local v2, "vvmchange":Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate;
    goto/16 :goto_f

    .line 2210
    .end local v0    # "tableIndex":I
    .end local v2    # "vvmchange":Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate;
    .restart local v23    # "vvmchange":Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate;
    :cond_18
    :try_start_13
    const-string v0, "VOICEMAILTOTEXT"

    .line 2211
    invoke-virtual {v0, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0
    :try_end_13
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_13 .. :try_end_13} :catch_5
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_13} :catch_4

    if-eqz v0, :cond_19

    .line 2213
    const/16 v0, 0x14

    .line 2214
    .restart local v0    # "tableIndex":I
    :try_start_14
    invoke-virtual/range {v18 .. v18}, Lcom/google/gson/JsonElement;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v4, Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmTypeChange;->VOICEMAILTOTEXT:Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmTypeChange;

    invoke-direct {v1, v2, v0, v4}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->getVvmChangeParam(Ljava/lang/String;ILcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmTypeChange;)Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate;

    move-result-object v2
    :try_end_14
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_14 .. :try_end_14} :catch_1
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_14} :catch_0

    move-object/from16 v23, v2

    .end local v23    # "vvmchange":Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate;
    .restart local v2    # "vvmchange":Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate;
    goto :goto_f

    .line 2216
    .end local v0    # "tableIndex":I
    .end local v2    # "vvmchange":Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate;
    .restart local v23    # "vvmchange":Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate;
    :cond_19
    :try_start_15
    const-string v0, "GREETING"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0
    :try_end_15
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_15 .. :try_end_15} :catch_5
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_15} :catch_4

    if-eqz v0, :cond_1a

    .line 2218
    const/16 v0, 0x12

    .line 2219
    .restart local v0    # "tableIndex":I
    :try_start_16
    invoke-virtual/range {v18 .. v18}, Lcom/google/gson/JsonElement;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v4, Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmTypeChange;->GREETING:Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmTypeChange;

    invoke-direct {v1, v2, v0, v4}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->getVvmChangeParam(Ljava/lang/String;ILcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmTypeChange;)Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate;

    move-result-object v2
    :try_end_16
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_16 .. :try_end_16} :catch_1
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_16} :catch_0

    move-object/from16 v23, v2

    .end local v23    # "vvmchange":Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate;
    .restart local v2    # "vvmchange":Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate;
    goto :goto_f

    .line 2221
    .end local v0    # "tableIndex":I
    .end local v2    # "vvmchange":Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate;
    .restart local v23    # "vvmchange":Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate;
    :cond_1a
    :try_start_17
    const-string v0, "ACTIVATE"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0
    :try_end_17
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_17 .. :try_end_17} :catch_5
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_17} :catch_4

    if-eqz v0, :cond_1b

    .line 2223
    const/16 v0, 0x14

    .line 2224
    .restart local v0    # "tableIndex":I
    :try_start_18
    invoke-virtual/range {v18 .. v18}, Lcom/google/gson/JsonElement;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v4, Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmTypeChange;->ACTIVATE:Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmTypeChange;

    invoke-direct {v1, v2, v0, v4}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->getVvmChangeParam(Ljava/lang/String;ILcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmTypeChange;)Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate;

    move-result-object v2
    :try_end_18
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_18 .. :try_end_18} :catch_1
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_18} :catch_0

    move-object/from16 v23, v2

    .end local v23    # "vvmchange":Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate;
    .restart local v2    # "vvmchange":Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate;
    goto :goto_f

    .line 2226
    .end local v0    # "tableIndex":I
    .end local v2    # "vvmchange":Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate;
    .restart local v23    # "vvmchange":Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate;
    :cond_1b
    :try_start_19
    const-string v0, "DEACTIVATE"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0
    :try_end_19
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_19 .. :try_end_19} :catch_5
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_19} :catch_4

    if-eqz v0, :cond_1c

    .line 2228
    const/16 v0, 0x14

    .line 2229
    .restart local v0    # "tableIndex":I
    :try_start_1a
    invoke-virtual/range {v18 .. v18}, Lcom/google/gson/JsonElement;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v4, Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmTypeChange;->DEACTIVATE:Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmTypeChange;

    invoke-direct {v1, v2, v0, v4}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->getVvmChangeParam(Ljava/lang/String;ILcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmTypeChange;)Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate;

    move-result-object v2
    :try_end_1a
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_1a .. :try_end_1a} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_1a} :catch_0

    move-object/from16 v23, v2

    .end local v23    # "vvmchange":Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate;
    .restart local v2    # "vvmchange":Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate;
    goto :goto_f

    .line 2231
    .end local v0    # "tableIndex":I
    .end local v2    # "vvmchange":Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate;
    .restart local v23    # "vvmchange":Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate;
    :cond_1c
    :try_start_1b
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->StartFullSync:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    invoke-virtual {v0, v13}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_1b
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_1b .. :try_end_1b} :catch_5
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_1b} :catch_4

    if-nez v0, :cond_1e

    :try_start_1c
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->StopSync:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    .line 2232
    invoke-virtual {v0, v13}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_1c
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_1c .. :try_end_1c} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1c .. :try_end_1c} :catch_0

    if-eqz v0, :cond_1d

    goto :goto_e

    .line 2235
    :cond_1d
    return-object v16

    .line 2233
    :cond_1e
    :goto_e
    const/4 v0, 0x0

    .line 2237
    .restart local v0    # "tableIndex":I
    :goto_f
    :try_start_1d
    iget-object v4, v7, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;->mOperationList:Ljava/util/ArrayList;

    new-instance v2, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;
    :try_end_1d
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_1d .. :try_end_1d} :catch_5
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_1d} :catch_4

    move-object/from16 v27, v2

    move-object/from16 v28, v3

    .end local v3    # "type":Ljava/lang/String;
    .local v28, "type":Ljava/lang/String;
    move-object/from16 v3, p1

    move-object v1, v4

    move-object/from16 v4, v28

    move-object/from16 v29, v5

    .end local v5    # "jArray":Lcom/google/gson/JsonArray;
    .local v29, "jArray":Lcom/google/gson/JsonArray;
    move v5, v0

    move/from16 v6, v20

    move-object/from16 v30, v7

    .end local v7    # "chgList":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;
    .local v30, "chgList":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;
    move-object/from16 v7, v22

    move-object/from16 v31, v8

    .end local v8    # "parser":Lcom/google/gson/JsonParser;
    .local v31, "parser":Lcom/google/gson/JsonParser;
    move-object/from16 v8, v24

    move-object/from16 v32, v9

    move-object/from16 v9, v19

    move-object/from16 v33, v10

    move-object/from16 v10, p3

    move-object/from16 v34, v11

    move-object/from16 v11, v21

    move-object/from16 v35, v12

    move-object/from16 v12, v23

    :try_start_1e
    invoke-direct/range {v2 .. v12}, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;Ljava/lang/String;Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate;)V

    move-object/from16 v2, v27

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1e
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_1e .. :try_end_1e} :catch_3
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_1e} :catch_2

    .line 2099
    .end local v0    # "tableIndex":I
    .end local v18    # "elemt":Lcom/google/gson/JsonElement;
    .end local v19    # "correlationId":Ljava/lang/String;
    .end local v20    # "rowId":I
    .end local v21    # "line":Ljava/lang/String;
    .end local v22    # "chatId":Ljava/lang/String;
    .end local v23    # "vvmchange":Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate;
    .end local v24    # "correlationTag":Ljava/lang/String;
    .end local v28    # "type":Ljava/lang/String;
    :goto_10
    add-int/lit8 v4, v26, 0x1

    move-object/from16 v1, p0

    move-object/from16 v6, p2

    move-object/from16 v0, v25

    move-object/from16 v5, v29

    move-object/from16 v7, v30

    move-object/from16 v8, v31

    move-object/from16 v9, v32

    move-object/from16 v10, v33

    move-object/from16 v11, v34

    move-object/from16 v12, v35

    .end local v26    # "i":I
    .restart local v4    # "i":I
    goto/16 :goto_0

    .line 2245
    .end local v4    # "i":I
    .end local v29    # "jArray":Lcom/google/gson/JsonArray;
    :catch_2
    move-exception v0

    goto :goto_12

    .line 2242
    :catch_3
    move-exception v0

    goto :goto_13

    .line 2099
    .end local v30    # "chgList":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;
    .end local v31    # "parser":Lcom/google/gson/JsonParser;
    .restart local v4    # "i":I
    .restart local v5    # "jArray":Lcom/google/gson/JsonArray;
    .restart local v7    # "chgList":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;
    .restart local v8    # "parser":Lcom/google/gson/JsonParser;
    :cond_1f
    move/from16 v26, v4

    move-object/from16 v29, v5

    move-object/from16 v30, v7

    move-object/from16 v31, v8

    .end local v4    # "i":I
    .end local v5    # "jArray":Lcom/google/gson/JsonArray;
    .end local v7    # "chgList":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;
    .end local v8    # "parser":Lcom/google/gson/JsonParser;
    .restart local v26    # "i":I
    .restart local v29    # "jArray":Lcom/google/gson/JsonArray;
    .restart local v30    # "chgList":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;
    .restart local v31    # "parser":Lcom/google/gson/JsonParser;
    goto :goto_11

    .line 2097
    .end local v26    # "i":I
    .end local v29    # "jArray":Lcom/google/gson/JsonArray;
    .end local v30    # "chgList":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;
    .end local v31    # "parser":Lcom/google/gson/JsonParser;
    .restart local v7    # "chgList":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;
    .restart local v8    # "parser":Lcom/google/gson/JsonParser;
    :cond_20
    move-object/from16 v30, v7

    move-object/from16 v31, v8

    .line 2248
    .end local v7    # "chgList":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;
    .end local v8    # "parser":Lcom/google/gson/JsonParser;
    .restart local v30    # "chgList":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;
    .restart local v31    # "parser":Lcom/google/gson/JsonParser;
    :goto_11
    nop

    .line 2249
    return-object v30

    .line 2245
    .end local v30    # "chgList":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;
    .end local v31    # "parser":Lcom/google/gson/JsonParser;
    .restart local v7    # "chgList":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;
    .restart local v8    # "parser":Lcom/google/gson/JsonParser;
    :catch_4
    move-exception v0

    move-object/from16 v30, v7

    move-object/from16 v31, v8

    .end local v7    # "chgList":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;
    .end local v8    # "parser":Lcom/google/gson/JsonParser;
    .restart local v30    # "chgList":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;
    .restart local v31    # "parser":Lcom/google/gson/JsonParser;
    goto :goto_12

    .line 2242
    .end local v30    # "chgList":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;
    .end local v31    # "parser":Lcom/google/gson/JsonParser;
    .restart local v7    # "chgList":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;
    .restart local v8    # "parser":Lcom/google/gson/JsonParser;
    :catch_5
    move-exception v0

    move-object/from16 v30, v7

    move-object/from16 v31, v8

    .end local v7    # "chgList":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;
    .end local v8    # "parser":Lcom/google/gson/JsonParser;
    .restart local v30    # "chgList":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;
    .restart local v31    # "parser":Lcom/google/gson/JsonParser;
    goto :goto_13

    .line 2245
    .end local v17    # "jsonElmt":Lcom/google/gson/JsonElement;
    .end local v30    # "chgList":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;
    .end local v31    # "parser":Lcom/google/gson/JsonParser;
    .local v2, "jsonElmt":Lcom/google/gson/JsonElement;
    .restart local v7    # "chgList":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;
    .restart local v8    # "parser":Lcom/google/gson/JsonParser;
    :catch_6
    move-exception v0

    move-object/from16 v30, v7

    move-object/from16 v31, v8

    move-object/from16 v17, v2

    .line 2246
    .end local v2    # "jsonElmt":Lcom/google/gson/JsonElement;
    .end local v7    # "chgList":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;
    .end local v8    # "parser":Lcom/google/gson/JsonParser;
    .local v0, "e1":Ljava/lang/Exception;
    .restart local v17    # "jsonElmt":Lcom/google/gson/JsonElement;
    .restart local v30    # "chgList":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;
    .restart local v31    # "parser":Lcom/google/gson/JsonParser;
    :goto_12
    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "JsonSyntaxException null pointer : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2247
    return-object v16

    .line 2242
    .end local v0    # "e1":Ljava/lang/Exception;
    .end local v17    # "jsonElmt":Lcom/google/gson/JsonElement;
    .end local v30    # "chgList":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;
    .end local v31    # "parser":Lcom/google/gson/JsonParser;
    .restart local v2    # "jsonElmt":Lcom/google/gson/JsonElement;
    .restart local v7    # "chgList":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;
    .restart local v8    # "parser":Lcom/google/gson/JsonParser;
    :catch_7
    move-exception v0

    move-object/from16 v30, v7

    move-object/from16 v31, v8

    move-object/from16 v17, v2

    .line 2243
    .end local v2    # "jsonElmt":Lcom/google/gson/JsonElement;
    .end local v7    # "chgList":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;
    .end local v8    # "parser":Lcom/google/gson/JsonParser;
    .local v0, "e":Lcom/google/gson/JsonSyntaxException;
    .restart local v17    # "jsonElmt":Lcom/google/gson/JsonElement;
    .restart local v30    # "chgList":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;
    .restart local v31    # "parser":Lcom/google/gson/JsonParser;
    :goto_13
    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "JsonSyntaxException: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/google/gson/JsonSyntaxException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2244
    return-object v16
.end method

.method private fetchingPendingMsg()V
    .locals 6

    .line 2686
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v1, "fetchingPendingMsg"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2688
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->ToSendDevice:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    .line 2690
    .local v0, "syncDirection":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    const/4 v2, 0x3

    invoke-virtual {v1, v2, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->querySMSMessagesBySycnDirection(ILjava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 2692
    .local v1, "cs":Landroid/database/Cursor;
    const-string v2, "MessageApp"

    if-eqz v1, :cond_0

    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 2693
    sget-object v3, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v4, "appFetchingPendingMsg: SMS"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2694
    iget-object v3, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    const-string v4, "SMS"

    invoke-virtual {v3, v1, v2, v4}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->msgAppFetchBuffer(Landroid/database/Cursor;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 2690
    :catchall_0
    move-exception v2

    .end local v0    # "syncDirection":Ljava/lang/String;
    .end local v1    # "cs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 2697
    .restart local v0    # "syncDirection":Ljava/lang/String;
    .restart local v1    # "cs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    :catchall_1
    move-exception v3

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_0
    :goto_0
    const/4 v3, 0x0

    if-eqz v1, :cond_1

    invoke-static {v3, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 2698
    .end local v1    # "cs":Landroid/database/Cursor;
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    const/4 v4, 0x4

    invoke-virtual {v1, v4, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;->queryMMSMessagesBySycnDirection(ILjava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 2700
    .restart local v1    # "cs":Landroid/database/Cursor;
    if-eqz v1, :cond_2

    :try_start_2
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 2701
    sget-object v4, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v5, "appFetchingPendingMsg: MMS"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2702
    iget-object v4, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    const-string v5, "MMS"

    invoke-virtual {v4, v1, v2, v5}, Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;->msgAppFetchBuffer(Landroid/database/Cursor;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    .line 2698
    :catchall_2
    move-exception v2

    .end local v0    # "syncDirection":Ljava/lang/String;
    .end local v1    # "cs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    :try_start_3
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 2705
    .restart local v0    # "syncDirection":Ljava/lang/String;
    .restart local v1    # "cs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    :catchall_3
    move-exception v3

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_2
    :goto_1
    if-eqz v1, :cond_3

    invoke-static {v3, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 2706
    .end local v1    # "cs":Landroid/database/Cursor;
    :cond_3
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRcsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

    const/4 v4, 0x1

    invoke-virtual {v1, v4, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->queryRCSMessagesBySycnDirection(ILjava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 2708
    .restart local v1    # "cs":Landroid/database/Cursor;
    if-eqz v1, :cond_4

    :try_start_4
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_4

    .line 2709
    sget-object v4, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v5, "appFetchingPendingMsg: RCS-chat"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2710
    iget-object v4, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRcsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

    const-string v5, "CHAT"

    invoke-virtual {v4, v1, v2, v5}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->msgAppFetchBuffer(Landroid/database/Cursor;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_2

    .line 2706
    :catchall_4
    move-exception v2

    .end local v0    # "syncDirection":Ljava/lang/String;
    .end local v1    # "cs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    :try_start_5
    throw v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    .line 2713
    .restart local v0    # "syncDirection":Ljava/lang/String;
    .restart local v1    # "cs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    :catchall_5
    move-exception v3

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_4
    :goto_2
    if-eqz v1, :cond_5

    invoke-static {v3, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 2714
    .end local v1    # "cs":Landroid/database/Cursor;
    :cond_5
    return-void
.end method

.method private getVvmChangeParam(Ljava/lang/String;ILcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmTypeChange;)Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate;
    .locals 5
    .param p1, "elemt"    # Ljava/lang/String;
    .param p2, "tableIndex"    # I
    .param p3, "vvmchange"    # Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmTypeChange;

    .line 2254
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getVvmChangeParam: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " tableindex: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " VvmTypeChange: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2256
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    .line 2258
    .local v0, "gson":Lcom/google/gson/Gson;
    :try_start_0
    const-class v1, Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate;

    invoke-virtual {v0, p1, v1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate;

    .line 2259
    .local v1, "update":Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate;
    iput-object p3, v1, Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate;->mVvmChange:Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmTypeChange;

    .line 2260
    iget-object v3, v1, Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate;->mLine:Ljava/lang/String;

    invoke-static {v3}, Lcom/sec/internal/ims/cmstore/utils/Util;->getTelUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate;->mLine:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 2261
    return-object v1

    .line 2262
    .end local v1    # "update":Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate;
    :catch_0
    move-exception v1

    .line 2263
    .local v1, "e":Ljava/lang/Exception;
    sget-object v3, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2265
    .end local v1    # "e":Ljava/lang/Exception;
    const/4 v1, 0x0

    return-object v1
.end method

.method private handleBufferDbReadMessageJson(Ljava/lang/String;)V
    .locals 3
    .param p1, "json"    # Ljava/lang/String;

    .line 2305
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleBufferDbReadMessageJson: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2306
    return-void
.end method

.method private handleBulkOpSingleUrlSuccess(Ljava/lang/String;)V
    .locals 5
    .param p1, "url"    # Ljava/lang/String;

    .line 1247
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleBulkDeleteSingleUrlSuccess: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1248
    if-nez p1, :cond_0

    .line 1249
    return-void

    .line 1251
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSummaryQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;->querySummaryDBwithResUrl(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .local v0, "summaryCs":Landroid/database/Cursor;
    const/4 v1, 0x0

    .line 1252
    if-eqz v0, :cond_1

    :try_start_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1253
    invoke-virtual {p1}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v0, v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->onUpdateBufferDBBulkUpdateSuccess(Landroid/database/Cursor;Ljava/lang/String;)V

    goto :goto_0

    .line 1255
    :cond_1
    sget-object v2, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onBulkFlagUpdateComplete: res url not found: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1257
    :goto_0
    if-eqz v0, :cond_2

    invoke-static {v1, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1258
    .end local v0    # "summaryCs":Landroid/database/Cursor;
    :cond_2
    return-void

    .line 1251
    .restart local v0    # "summaryCs":Landroid/database/Cursor;
    :catchall_0
    move-exception v1

    .end local v0    # "summaryCs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .end local p1    # "url":Ljava/lang/String;
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1257
    .restart local v0    # "summaryCs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .restart local p1    # "url":Ljava/lang/String;
    :catchall_1
    move-exception v2

    if-eqz v0, :cond_3

    invoke-static {v1, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_3
    throw v2
.end method

.method private handleCloudNotifyChangedObj(Lcom/sec/internal/omanetapi/nms/data/ChangedObject;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;Z)V
    .locals 17
    .param p1, "objt"    # Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .param p2, "downloadlist"    # Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .param p3, "isgoforwardSync"    # Z

    .line 1669
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v9, p3

    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "handleCloudNotifyChangedObj(), isGoforwardSync"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1698
    iget-object v0, v2, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->resourceURL:Ljava/net/URL;

    invoke-virtual {v0}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/cmstore/utils/Util;->getLineTelUriFromObjUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 1699
    .local v10, "line":Ljava/lang/String;
    const/4 v3, 0x0

    .line 1700
    .local v3, "isObjFoundInbufferDb":Z
    iget-object v0, v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSummaryQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    iget-object v4, v2, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->resourceURL:Ljava/net/URL;

    invoke-virtual {v4}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;->querySummaryDBwithResUrl(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v11

    .line 1701
    .local v11, "summaryCs":Landroid/database/Cursor;
    const/4 v0, 0x0

    if-eqz v11, :cond_1

    :try_start_0
    invoke-interface {v11}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 1702
    const-string/jumbo v4, "syncaction"

    .line 1703
    invoke-interface {v11, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    .line 1702
    invoke-interface {v11, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    .line 1704
    .local v4, "status":I
    sget-object v5, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Deleted:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v5}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v5

    if-ne v4, v5, :cond_0

    .line 1705
    sget-object v5, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string/jumbo v6, "this is a deleted object"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_7

    .line 1767
    invoke-static {v0, v11}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1706
    return-void

    .line 1708
    :cond_0
    :try_start_1
    invoke-direct {v1, v11, v2, v9}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->onNmsEventChangedObjSummaryDbAvailableUsingUrl(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/ChangedObject;Z)V

    .line 1709
    .end local v4    # "status":I
    move v15, v3

    goto/16 :goto_3

    .line 1710
    :cond_1
    iget-object v4, v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSummaryQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    const/4 v5, 0x0

    invoke-virtual {v4, v2, v5}, Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;->insertNmsEventChangedObjToSummaryDB(Lcom/sec/internal/omanetapi/nms/data/ChangedObject;I)J

    move-result-wide v4

    move-wide v12, v4

    .line 1712
    .local v12, "rowId":J
    iget-object v4, v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMultiLnScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MultiLineScheduler;

    sget-object v5, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->DEFAULT:Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    invoke-virtual {v4, v10, v5}, Lcom/sec/internal/ims/cmstore/syncschedulers/MultiLineScheduler;->getLineInitSyncStatus(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;)I

    move-result v4

    move v14, v4

    .line 1714
    .local v14, "initSynStatuc":I
    sget-object v4, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "check initial sync status ::"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1715
    sget-object v4, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->INITIAL_SYNC_COMPLETE:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v4

    if-eq v14, v4, :cond_3

    .line 1716
    sget-object v4, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v5, "initial sync not complete yet, buffer the NMS events until initial sync is finished"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_7

    .line 1767
    if-eqz v11, :cond_2

    invoke-static {v0, v11}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1719
    :cond_2
    return-void

    .line 1721
    :cond_3
    :try_start_2
    iget-object v4, v2, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->correlationId:Ljava/lang/String;

    if-eqz v4, :cond_5

    .line 1722
    sget-object v4, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "handleCloudNotifyChangedObj RCS CloudUpdate: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v2, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->correlationId:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1724
    iget-object v4, v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRcsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

    iget-object v5, v2, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->correlationId:Ljava/lang/String;

    invoke-virtual {v4, v5, v10}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->searchIMFTBufferUsingImdn(Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_7

    .line 1725
    .local v4, "csRcs":Landroid/database/Cursor;
    if-eqz v4, :cond_4

    :try_start_3
    invoke-interface {v4}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v5

    if-eqz v5, :cond_4

    .line 1726
    iget-object v5, v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSummaryQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    const/4 v6, 0x1

    invoke-virtual {v5, v12, v13, v6}, Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;->updateSummaryDbUsingMessageType(JI)J

    .line 1728
    iget-object v5, v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRcsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

    invoke-virtual {v5, v4, v2, v9}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->onNmsEventChangedObjRcsBufferDbAvailableUsingImdnId(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/ChangedObject;Z)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 1730
    const/4 v3, 0x1

    goto :goto_0

    .line 1724
    :catchall_0
    move-exception v0

    move-object v5, v0

    .end local v3    # "isObjFoundInbufferDb":Z
    .end local v4    # "csRcs":Landroid/database/Cursor;
    .end local v10    # "line":Ljava/lang/String;
    .end local v11    # "summaryCs":Landroid/database/Cursor;
    .end local v12    # "rowId":J
    .end local v14    # "initSynStatuc":I
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .end local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .end local p2    # "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .end local p3    # "isgoforwardSync":Z
    :try_start_4
    throw v5
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 1732
    .restart local v3    # "isObjFoundInbufferDb":Z
    .restart local v4    # "csRcs":Landroid/database/Cursor;
    .restart local v10    # "line":Ljava/lang/String;
    .restart local v11    # "summaryCs":Landroid/database/Cursor;
    .restart local v12    # "rowId":J
    .restart local v14    # "initSynStatuc":I
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .restart local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .restart local p2    # "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .restart local p3    # "isgoforwardSync":Z
    :catchall_1
    move-exception v0

    move-object v6, v0

    :try_start_5
    invoke-static {v5, v4}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v3    # "isObjFoundInbufferDb":Z
    .end local v10    # "line":Ljava/lang/String;
    .end local v11    # "summaryCs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .end local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .end local p2    # "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .end local p3    # "isgoforwardSync":Z
    throw v6

    .restart local v3    # "isObjFoundInbufferDb":Z
    .restart local v10    # "line":Ljava/lang/String;
    .restart local v11    # "summaryCs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .restart local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .restart local p2    # "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .restart local p3    # "isgoforwardSync":Z
    :cond_4
    :goto_0
    if-eqz v4, :cond_5

    invoke-static {v0, v4}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1734
    .end local v4    # "csRcs":Landroid/database/Cursor;
    :cond_5
    if-nez v3, :cond_7

    iget-object v4, v2, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->correlationId:Ljava/lang/String;

    if-eqz v4, :cond_7

    .line 1735
    sget-object v4, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "handleCloudNotifyChangedObj MMS CloudUpdate: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v2, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->correlationId:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1737
    iget-object v4, v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    iget-object v5, v2, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->correlationId:Ljava/lang/String;

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;->searchMMsPduBufferUsingCorrelationId(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_7

    .line 1739
    .local v4, "csMms":Landroid/database/Cursor;
    if-eqz v4, :cond_6

    :try_start_6
    invoke-interface {v4}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v5

    if-eqz v5, :cond_6

    .line 1740
    iget-object v5, v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSummaryQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    const/4 v6, 0x4

    invoke-virtual {v5, v12, v13, v6}, Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;->updateSummaryDbUsingMessageType(JI)J

    .line 1742
    iget-object v5, v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    invoke-virtual {v5, v4, v2, v9}, Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;->onNmsEventChangedObjMmsBufferDbAvailableUsingCorrId(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/ChangedObject;Z)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 1744
    const/4 v3, 0x1

    goto :goto_1

    .line 1737
    :catchall_2
    move-exception v0

    move-object v5, v0

    .end local v3    # "isObjFoundInbufferDb":Z
    .end local v4    # "csMms":Landroid/database/Cursor;
    .end local v10    # "line":Ljava/lang/String;
    .end local v11    # "summaryCs":Landroid/database/Cursor;
    .end local v12    # "rowId":J
    .end local v14    # "initSynStatuc":I
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .end local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .end local p2    # "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .end local p3    # "isgoforwardSync":Z
    :try_start_7
    throw v5
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 1746
    .restart local v3    # "isObjFoundInbufferDb":Z
    .restart local v4    # "csMms":Landroid/database/Cursor;
    .restart local v10    # "line":Ljava/lang/String;
    .restart local v11    # "summaryCs":Landroid/database/Cursor;
    .restart local v12    # "rowId":J
    .restart local v14    # "initSynStatuc":I
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .restart local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .restart local p2    # "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .restart local p3    # "isgoforwardSync":Z
    :catchall_3
    move-exception v0

    move-object v6, v0

    :try_start_8
    invoke-static {v5, v4}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v3    # "isObjFoundInbufferDb":Z
    .end local v10    # "line":Ljava/lang/String;
    .end local v11    # "summaryCs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .end local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .end local p2    # "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .end local p3    # "isgoforwardSync":Z
    throw v6

    .restart local v3    # "isObjFoundInbufferDb":Z
    .restart local v10    # "line":Ljava/lang/String;
    .restart local v11    # "summaryCs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .restart local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .restart local p2    # "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .restart local p3    # "isgoforwardSync":Z
    :cond_6
    :goto_1
    if-eqz v4, :cond_7

    invoke-static {v0, v4}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1748
    .end local v4    # "csMms":Landroid/database/Cursor;
    :cond_7
    if-nez v3, :cond_9

    iget-object v4, v2, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->correlationTag:Ljava/lang/String;

    if-eqz v4, :cond_9

    .line 1749
    sget-object v4, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "handleCloudNotifyChangedObj: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v2, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->correlationTag:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1750
    iget-object v4, v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    iget-object v5, v2, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->correlationTag:Ljava/lang/String;

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->searchUnSyncedSMSBufferUsingCorrelationTag(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_7

    .line 1752
    .local v4, "cs":Landroid/database/Cursor;
    if-eqz v4, :cond_8

    :try_start_9
    invoke-interface {v4}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v5

    if-eqz v5, :cond_8

    .line 1753
    iget-object v5, v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSummaryQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    const/4 v6, 0x3

    invoke-virtual {v5, v12, v13, v6}, Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;->updateSummaryDbUsingMessageType(JI)J

    .line 1755
    iget-object v5, v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    invoke-virtual {v5, v4, v2, v9}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->onNmsEventChangedObjSmsBufferDbAvailableUsingCorrTag(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/ChangedObject;Z)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 1757
    const/4 v3, 0x1

    goto :goto_2

    .line 1750
    :catchall_4
    move-exception v0

    move-object v5, v0

    .end local v3    # "isObjFoundInbufferDb":Z
    .end local v4    # "cs":Landroid/database/Cursor;
    .end local v10    # "line":Ljava/lang/String;
    .end local v11    # "summaryCs":Landroid/database/Cursor;
    .end local v12    # "rowId":J
    .end local v14    # "initSynStatuc":I
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .end local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .end local p2    # "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .end local p3    # "isgoforwardSync":Z
    :try_start_a
    throw v5
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    .line 1759
    .restart local v3    # "isObjFoundInbufferDb":Z
    .restart local v4    # "cs":Landroid/database/Cursor;
    .restart local v10    # "line":Ljava/lang/String;
    .restart local v11    # "summaryCs":Landroid/database/Cursor;
    .restart local v12    # "rowId":J
    .restart local v14    # "initSynStatuc":I
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .restart local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .restart local p2    # "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .restart local p3    # "isgoforwardSync":Z
    :catchall_5
    move-exception v0

    move-object v6, v0

    :try_start_b
    invoke-static {v5, v4}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v3    # "isObjFoundInbufferDb":Z
    .end local v10    # "line":Ljava/lang/String;
    .end local v11    # "summaryCs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .end local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .end local p2    # "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .end local p3    # "isgoforwardSync":Z
    throw v6

    .restart local v3    # "isObjFoundInbufferDb":Z
    .restart local v10    # "line":Ljava/lang/String;
    .restart local v11    # "summaryCs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .restart local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .restart local p2    # "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .restart local p3    # "isgoforwardSync":Z
    :cond_8
    :goto_2
    if-eqz v4, :cond_9

    invoke-static {v0, v4}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_7

    .line 1761
    .end local v4    # "cs":Landroid/database/Cursor;
    :cond_9
    move v15, v3

    .end local v3    # "isObjFoundInbufferDb":Z
    .local v15, "isObjFoundInbufferDb":Z
    if-nez v9, :cond_a

    if-nez v15, :cond_a

    .line 1762
    move-object/from16 v8, p2

    :try_start_c
    iget-object v7, v8, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    new-instance v5, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    const/4 v4, 0x7

    move-object v3, v5

    move-object v0, v5

    move-wide v5, v12

    move-object/from16 v16, v7

    move/from16 v7, p3

    move-object v8, v10

    invoke-direct/range {v3 .. v8}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;-><init>(IJZLjava/lang/String;)V

    move-object/from16 v3, v16

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    goto :goto_3

    .line 1700
    .end local v12    # "rowId":J
    .end local v14    # "initSynStatuc":I
    :catchall_6
    move-exception v0

    move-object v3, v0

    goto :goto_4

    .line 1767
    :cond_a
    :goto_3
    if-eqz v11, :cond_b

    const/4 v0, 0x0

    invoke-static {v0, v11}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1768
    .end local v11    # "summaryCs":Landroid/database/Cursor;
    :cond_b
    return-void

    .line 1700
    .end local v15    # "isObjFoundInbufferDb":Z
    .restart local v3    # "isObjFoundInbufferDb":Z
    .restart local v11    # "summaryCs":Landroid/database/Cursor;
    :catchall_7
    move-exception v0

    move v15, v3

    move-object v3, v0

    .end local v3    # "isObjFoundInbufferDb":Z
    .end local v10    # "line":Ljava/lang/String;
    .end local v11    # "summaryCs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .end local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .end local p2    # "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .end local p3    # "isgoforwardSync":Z
    :goto_4
    :try_start_d
    throw v3
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_8

    .line 1767
    .restart local v10    # "line":Ljava/lang/String;
    .restart local v11    # "summaryCs":Landroid/database/Cursor;
    .restart local v15    # "isObjFoundInbufferDb":Z
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .restart local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .restart local p2    # "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .restart local p3    # "isgoforwardSync":Z
    :catchall_8
    move-exception v0

    move-object v4, v0

    if-eqz v11, :cond_c

    invoke-static {v3, v11}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_c
    throw v4
.end method

.method private handleCloudNotifyDeletedObj(Lcom/sec/internal/omanetapi/nms/data/DeletedObject;Z)V
    .locals 11
    .param p1, "objt"    # Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    .param p2, "isgoforwardSync"    # Z

    .line 1855
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v1, "handleCloudNotifyDeletedObj()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1882
    iget-object v0, p1, Lcom/sec/internal/omanetapi/nms/data/DeletedObject;->resourceURL:Ljava/net/URL;

    invoke-virtual {v0}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/cmstore/utils/Util;->getLineTelUriFromObjUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1883
    .local v0, "line":Ljava/lang/String;
    const/4 v1, 0x0

    .line 1884
    .local v1, "isObjFoundInbufferDb":Z
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSummaryQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    iget-object v3, p1, Lcom/sec/internal/omanetapi/nms/data/DeletedObject;->resourceURL:Ljava/net/URL;

    invoke-virtual {v3}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;->querySummaryDBwithResUrl(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 1885
    .local v2, "summaryCs":Landroid/database/Cursor;
    const/4 v3, 0x0

    if-eqz v2, :cond_1

    :try_start_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 1886
    const-string/jumbo v4, "syncaction"

    .line 1887
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    .line 1886
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    .line 1888
    .local v4, "status":I
    sget-object v5, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Deleted:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v5}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v5

    if-ne v4, v5, :cond_0

    .line 1889
    sget-object v5, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string/jumbo v6, "this is a deleted object"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    .line 1954
    invoke-static {v3, v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1890
    return-void

    .line 1892
    :cond_0
    :try_start_1
    invoke-direct {p0, v2, p1, p2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->onNmsEventDeletedObjSummaryDbAvailableUsingUrl(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/DeletedObject;Z)V

    .line 1893
    .end local v4    # "status":I
    goto/16 :goto_5

    .line 1894
    :cond_1
    iget-object v4, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSummaryQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    const/4 v5, 0x0

    invoke-virtual {v4, p1, v5}, Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;->insertNmsEventDeletedObjToSummaryDB(Lcom/sec/internal/omanetapi/nms/data/DeletedObject;I)J

    .line 1896
    iget-object v4, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMultiLnScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MultiLineScheduler;

    sget-object v5, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->DEFAULT:Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    invoke-virtual {v4, v0, v5}, Lcom/sec/internal/ims/cmstore/syncschedulers/MultiLineScheduler;->getLineInitSyncStatus(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;)I

    move-result v4

    .line 1898
    .local v4, "initSynStatuc":I
    sget-object v5, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "check initial sync status ::"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1899
    sget-object v5, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->INITIAL_SYNC_COMPLETE:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    invoke-virtual {v5}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v5

    if-eq v4, v5, :cond_3

    .line 1900
    sget-object v5, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v6, "initial sync not complete yet, buffer the NMS events until initial sync is finished"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_6

    .line 1954
    if-eqz v2, :cond_2

    invoke-static {v3, v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1903
    :cond_2
    return-void

    .line 1905
    :cond_3
    :try_start_2
    iget-object v5, p1, Lcom/sec/internal/omanetapi/nms/data/DeletedObject;->correlationId:Ljava/lang/String;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_6

    const-string v6, "did not find buffer item to delete"

    if-eqz v5, :cond_6

    .line 1906
    :try_start_3
    sget-object v5, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "handleCloudNotifyDeletedObj RCS CloudUpdate: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, p1, Lcom/sec/internal/omanetapi/nms/data/DeletedObject;->correlationId:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1908
    const-wide/16 v7, -0x1

    .line 1909
    .local v7, "rowId":J
    iget-object v5, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRcsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

    iget-object v9, p1, Lcom/sec/internal/omanetapi/nms/data/DeletedObject;->correlationId:Ljava/lang/String;

    invoke-virtual {v5, v9, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->searchIMFTBufferUsingImdn(Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_6

    .line 1910
    .local v5, "csRcs":Landroid/database/Cursor;
    if-eqz v5, :cond_4

    :try_start_4
    invoke-interface {v5}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v9

    if-eqz v9, :cond_4

    .line 1911
    iget-object v9, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSummaryQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    const/4 v10, 0x1

    invoke-virtual {v9, v7, v8, v10}, Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;->updateSummaryDbUsingMessageType(JI)J

    .line 1913
    iget-object v9, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRcsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

    invoke-virtual {v9, v5, p1, p2}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->onNmsEventDeletedObjBufferDbRcsAvailableUsingImdnId(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/DeletedObject;Z)V

    .line 1915
    const/4 v1, 0x1

    goto :goto_0

    .line 1917
    :cond_4
    sget-object v9, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    invoke-static {v9, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 1919
    :goto_0
    if-eqz v5, :cond_6

    :try_start_5
    invoke-static {v3, v5}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_6

    goto :goto_1

    .line 1909
    :catchall_0
    move-exception v3

    .end local v0    # "line":Ljava/lang/String;
    .end local v1    # "isObjFoundInbufferDb":Z
    .end local v2    # "summaryCs":Landroid/database/Cursor;
    .end local v4    # "initSynStatuc":I
    .end local v5    # "csRcs":Landroid/database/Cursor;
    .end local v7    # "rowId":J
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .end local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    .end local p2    # "isgoforwardSync":Z
    :try_start_6
    throw v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 1919
    .restart local v0    # "line":Ljava/lang/String;
    .restart local v1    # "isObjFoundInbufferDb":Z
    .restart local v2    # "summaryCs":Landroid/database/Cursor;
    .restart local v4    # "initSynStatuc":I
    .restart local v5    # "csRcs":Landroid/database/Cursor;
    .restart local v7    # "rowId":J
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .restart local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    .restart local p2    # "isgoforwardSync":Z
    :catchall_1
    move-exception v6

    if-eqz v5, :cond_5

    :try_start_7
    invoke-static {v3, v5}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v0    # "line":Ljava/lang/String;
    .end local v1    # "isObjFoundInbufferDb":Z
    .end local v2    # "summaryCs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .end local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    .end local p2    # "isgoforwardSync":Z
    :cond_5
    throw v6

    .line 1921
    .end local v5    # "csRcs":Landroid/database/Cursor;
    .end local v7    # "rowId":J
    .restart local v0    # "line":Ljava/lang/String;
    .restart local v1    # "isObjFoundInbufferDb":Z
    .restart local v2    # "summaryCs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .restart local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    .restart local p2    # "isgoforwardSync":Z
    :cond_6
    :goto_1
    if-nez v1, :cond_9

    iget-object v5, p1, Lcom/sec/internal/omanetapi/nms/data/DeletedObject;->correlationId:Ljava/lang/String;

    if-eqz v5, :cond_9

    .line 1922
    sget-object v5, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "handleCloudNotifyDeletedObj MMS CloudUpdate: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, p1, Lcom/sec/internal/omanetapi/nms/data/DeletedObject;->correlationId:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1924
    const-wide/16 v7, -0x1

    .line 1925
    .restart local v7    # "rowId":J
    iget-object v5, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    iget-object v9, p1, Lcom/sec/internal/omanetapi/nms/data/DeletedObject;->correlationId:Ljava/lang/String;

    invoke-virtual {v5, v9}, Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;->searchMMsPduBufferUsingCorrelationId(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v5
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    .line 1927
    .local v5, "csMms":Landroid/database/Cursor;
    if-eqz v5, :cond_7

    :try_start_8
    invoke-interface {v5}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v9

    if-eqz v9, :cond_7

    .line 1928
    iget-object v9, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSummaryQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    const/4 v10, 0x4

    invoke-virtual {v9, v7, v8, v10}, Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;->updateSummaryDbUsingMessageType(JI)J

    .line 1930
    iget-object v9, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    invoke-virtual {v9, v5, p1, p2}, Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;->onNmsEventDeletedObjMmsBufferDbAvailableUsingCorrId(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/DeletedObject;Z)V

    .line 1932
    const/4 v1, 0x1

    goto :goto_2

    .line 1934
    :cond_7
    sget-object v9, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    invoke-static {v9, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    .line 1936
    :goto_2
    if-eqz v5, :cond_9

    :try_start_9
    invoke-static {v3, v5}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    goto :goto_3

    .line 1925
    :catchall_2
    move-exception v3

    .end local v0    # "line":Ljava/lang/String;
    .end local v1    # "isObjFoundInbufferDb":Z
    .end local v2    # "summaryCs":Landroid/database/Cursor;
    .end local v4    # "initSynStatuc":I
    .end local v5    # "csMms":Landroid/database/Cursor;
    .end local v7    # "rowId":J
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .end local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    .end local p2    # "isgoforwardSync":Z
    :try_start_a
    throw v3
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    .line 1936
    .restart local v0    # "line":Ljava/lang/String;
    .restart local v1    # "isObjFoundInbufferDb":Z
    .restart local v2    # "summaryCs":Landroid/database/Cursor;
    .restart local v4    # "initSynStatuc":I
    .restart local v5    # "csMms":Landroid/database/Cursor;
    .restart local v7    # "rowId":J
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .restart local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    .restart local p2    # "isgoforwardSync":Z
    :catchall_3
    move-exception v6

    if-eqz v5, :cond_8

    :try_start_b
    invoke-static {v3, v5}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v0    # "line":Ljava/lang/String;
    .end local v1    # "isObjFoundInbufferDb":Z
    .end local v2    # "summaryCs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .end local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    .end local p2    # "isgoforwardSync":Z
    :cond_8
    throw v6

    .line 1938
    .end local v5    # "csMms":Landroid/database/Cursor;
    .end local v7    # "rowId":J
    .restart local v0    # "line":Ljava/lang/String;
    .restart local v1    # "isObjFoundInbufferDb":Z
    .restart local v2    # "summaryCs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .restart local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    .restart local p2    # "isgoforwardSync":Z
    :cond_9
    :goto_3
    if-nez v1, :cond_c

    iget-object v5, p1, Lcom/sec/internal/omanetapi/nms/data/DeletedObject;->correlationTag:Ljava/lang/String;

    if-eqz v5, :cond_c

    .line 1939
    sget-object v5, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "handleCloudNotifyChangedObj: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, p1, Lcom/sec/internal/omanetapi/nms/data/DeletedObject;->correlationTag:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1940
    const-wide/16 v7, -0x1

    .line 1941
    .restart local v7    # "rowId":J
    iget-object v5, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    iget-object v9, p1, Lcom/sec/internal/omanetapi/nms/data/DeletedObject;->correlationTag:Ljava/lang/String;

    invoke-virtual {v5, v9}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->searchUnSyncedSMSBufferUsingCorrelationTag(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v5
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    .line 1943
    .local v5, "cs":Landroid/database/Cursor;
    if-eqz v5, :cond_a

    :try_start_c
    invoke-interface {v5}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v9

    if-eqz v9, :cond_a

    .line 1944
    iget-object v6, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSummaryQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    const/4 v9, 0x3

    invoke-virtual {v6, v7, v8, v9}, Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;->updateSummaryDbUsingMessageType(JI)J

    .line 1946
    iget-object v6, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    invoke-virtual {v6, v5, p1, p2}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->onNmsEventDeletedObjSmsBufferDbAvailableUsingCorrTag(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/DeletedObject;Z)V

    goto :goto_4

    .line 1949
    :cond_a
    sget-object v9, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    invoke-static {v9, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    .line 1951
    :goto_4
    if-eqz v5, :cond_c

    :try_start_d
    invoke-static {v3, v5}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_6

    goto :goto_5

    .line 1941
    :catchall_4
    move-exception v3

    .end local v0    # "line":Ljava/lang/String;
    .end local v1    # "isObjFoundInbufferDb":Z
    .end local v2    # "summaryCs":Landroid/database/Cursor;
    .end local v4    # "initSynStatuc":I
    .end local v5    # "cs":Landroid/database/Cursor;
    .end local v7    # "rowId":J
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .end local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    .end local p2    # "isgoforwardSync":Z
    :try_start_e
    throw v3
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_5

    .line 1951
    .restart local v0    # "line":Ljava/lang/String;
    .restart local v1    # "isObjFoundInbufferDb":Z
    .restart local v2    # "summaryCs":Landroid/database/Cursor;
    .restart local v4    # "initSynStatuc":I
    .restart local v5    # "cs":Landroid/database/Cursor;
    .restart local v7    # "rowId":J
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .restart local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    .restart local p2    # "isgoforwardSync":Z
    :catchall_5
    move-exception v6

    if-eqz v5, :cond_b

    :try_start_f
    invoke-static {v3, v5}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v0    # "line":Ljava/lang/String;
    .end local v1    # "isObjFoundInbufferDb":Z
    .end local v2    # "summaryCs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .end local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    .end local p2    # "isgoforwardSync":Z
    :cond_b
    throw v6
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_6

    .line 1954
    .end local v4    # "initSynStatuc":I
    .end local v5    # "cs":Landroid/database/Cursor;
    .end local v7    # "rowId":J
    .restart local v0    # "line":Ljava/lang/String;
    .restart local v1    # "isObjFoundInbufferDb":Z
    .restart local v2    # "summaryCs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .restart local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    .restart local p2    # "isgoforwardSync":Z
    :cond_c
    :goto_5
    if-eqz v2, :cond_d

    invoke-static {v3, v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1955
    .end local v2    # "summaryCs":Landroid/database/Cursor;
    :cond_d
    return-void

    .line 1884
    .restart local v2    # "summaryCs":Landroid/database/Cursor;
    :catchall_6
    move-exception v3

    .end local v0    # "line":Ljava/lang/String;
    .end local v1    # "isObjFoundInbufferDb":Z
    .end local v2    # "summaryCs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .end local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    .end local p2    # "isgoforwardSync":Z
    :try_start_10
    throw v3
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_7

    .line 1954
    .restart local v0    # "line":Ljava/lang/String;
    .restart local v1    # "isObjFoundInbufferDb":Z
    .restart local v2    # "summaryCs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .restart local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    .restart local p2    # "isgoforwardSync":Z
    :catchall_7
    move-exception v4

    if-eqz v2, :cond_e

    invoke-static {v3, v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_e
    throw v4
.end method

.method private handleDeleteMessageJson(Ljava/lang/String;)V
    .locals 2
    .param p1, "json"    # Ljava/lang/String;

    .line 2289
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->Delete:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    const/4 v1, 0x0

    invoke-direct {p0, v1, p1, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->decodeJson(Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;)Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;

    move-result-object v0

    .line 2290
    .local v0, "list":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->processParamAppJsonList(Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;)V

    .line 2291
    return-void
.end method

.method private handleDftMsgAppChangedToNative()V
    .locals 4

    .line 484
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v1, "handleDftMsgAppChangedToNative()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 485
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getUserTelCtn()Ljava/lang/String;

    move-result-object v0

    .line 486
    .local v0, "linenum":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMultiLnScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MultiLineScheduler;

    sget-object v2, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->DEFAULT:Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    invoke-virtual {v1, v0, v2}, Lcom/sec/internal/ims/cmstore/syncschedulers/MultiLineScheduler;->getLineInitSyncStatus(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;)I

    move-result v1

    .line 487
    .local v1, "initSyncStatus":I
    sget-object v2, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->INITIAL_SYNC_COMPLETE:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v2

    if-ne v1, v2, :cond_0

    .line 488
    sget-object v2, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v3, "Go forward sync in steady state"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 489
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mIsGoforwardSync:Z

    .line 490
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->startGoForwardSyncDbCopyTask()V

    goto :goto_0

    .line 492
    :cond_0
    sget-object v2, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v3, "initial sync not complete, not go forward sync"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 494
    :goto_0
    return-void
.end method

.method private handleDownloadMessageJson(Ljava/lang/String;)V
    .locals 2
    .param p1, "json"    # Ljava/lang/String;

    .line 2299
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->Download:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    const/4 v1, 0x0

    invoke-direct {p0, v1, p1, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->decodeJson(Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;)Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;

    move-result-object v0

    .line 2300
    .local v0, "list":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->processParamAppJsonList(Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;)V

    .line 2301
    return-void
.end method

.method private handleDownloadedAllPayloads(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;Z)V
    .locals 3
    .param p1, "para"    # Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;
    .param p2, "isInitialSync"    # Z

    .line 936
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleDownloadedAllPayloads: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " isInitialSync: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 953
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v0

    if-nez v0, :cond_0

    .line 954
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v1, "handleDownloadedPayload: invalid para"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 955
    return-void

    .line 957
    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v0

    iget v0, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_6

    const/16 v1, 0x15

    if-eq v0, v1, :cond_5

    const/4 v1, 0x3

    if-eq v0, v1, :cond_4

    const/4 v1, 0x4

    if-eq v0, v1, :cond_3

    const/16 v1, 0x11

    if-eq v0, v1, :cond_2

    const/16 v1, 0x12

    if-eq v0, v1, :cond_1

    goto :goto_0

    .line 975
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mVVMScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;

    invoke-virtual {v0, p1, v2}, Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;->onGreetingAllPayloadDownloaded(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;Z)V

    .line 976
    goto :goto_0

    .line 969
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mVVMScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;

    invoke-virtual {v0, p1, v2}, Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;->onVvmAllPayloadDownloaded(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;Z)V

    .line 970
    goto :goto_0

    .line 963
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v1, "Allpayload for MMS: "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 964
    goto :goto_0

    .line 959
    :cond_4
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Illegacy Allpayload for SMS: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 960
    goto :goto_0

    .line 972
    :cond_5
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mFaxScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/FaxScheduler;

    invoke-virtual {v0, p1, v2}, Lcom/sec/internal/ims/cmstore/syncschedulers/FaxScheduler;->onFaxAllPayloadDownloaded(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;Z)V

    .line 973
    goto :goto_0

    .line 966
    :cond_6
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRcsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

    invoke-virtual {v0, p1, v2}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->onRcsAllPayloadsDownloaded(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;Z)V

    .line 967
    nop

    .line 980
    :goto_0
    return-void
.end method

.method private handleDownloadedPayload(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;Z)V
    .locals 3
    .param p1, "para"    # Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;
    .param p2, "isInitialSync"    # Z

    .line 888
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleDownloadedPayload: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " isInitialSync: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 904
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v0

    if-nez v0, :cond_0

    .line 905
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v1, "handleDownloadedPayload: invalid para"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 906
    return-void

    .line 908
    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v0

    iget v0, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_6

    const/4 v1, 0x3

    if-eq v0, v1, :cond_5

    const/4 v1, 0x6

    if-eq v0, v1, :cond_4

    const/16 v1, 0x15

    if-eq v0, v1, :cond_3

    const/16 v1, 0x11

    if-eq v0, v1, :cond_2

    const/16 v1, 0x12

    if-eq v0, v1, :cond_1

    goto :goto_0

    .line 927
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v1, "VVM GREETING Payload part:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 929
    goto :goto_0

    .line 919
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v1, "VVM Payload part:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 921
    goto :goto_0

    .line 923
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v1, "FAX Payload part:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 925
    goto :goto_0

    .line 913
    :cond_4
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    invoke-virtual {v0, p1, v2}, Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;->onMmsPayloadDownloaded(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;Z)V

    .line 914
    goto :goto_0

    .line 910
    :cond_5
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Illegacy payload for SMS: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 911
    goto :goto_0

    .line 916
    :cond_6
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRcsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

    invoke-virtual {v0, p1, v2}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->onRcsPayloadDownloaded(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;Z)V

    .line 917
    nop

    .line 933
    :goto_0
    return-void
.end method

.method private handleExpiredObject(Lcom/sec/internal/omanetapi/nms/data/DeletedObject;)V
    .locals 5
    .param p1, "objt"    # Lcom/sec/internal/omanetapi/nms/data/DeletedObject;

    .line 1837
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v1, "handleExpiredObject()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1838
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSummaryQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    iget-object v1, p1, Lcom/sec/internal/omanetapi/nms/data/DeletedObject;->resourceURL:Ljava/net/URL;

    invoke-virtual {v1}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;->querySummaryDBwithResUrl(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 1839
    .local v0, "summaryCs":Landroid/database/Cursor;
    const/4 v1, 0x0

    if-eqz v0, :cond_1

    :try_start_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1840
    const-string/jumbo v2, "syncaction"

    .line 1841
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    .line 1840
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    .line 1842
    .local v2, "status":I
    sget-object v3, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Deleted:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v3

    if-ne v2, v3, :cond_0

    .line 1843
    sget-object v3, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string/jumbo v4, "this is a deleted object"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1851
    invoke-static {v1, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1844
    return-void

    .line 1846
    :cond_0
    :try_start_1
    invoke-direct {p0, v0, p1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->onNmsEventExpiredObjSummaryDbAvailableUsingUrl(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/DeletedObject;)V

    .line 1847
    iget-object v3, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSummaryQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    iget-object v4, p1, Lcom/sec/internal/omanetapi/nms/data/DeletedObject;->resourceURL:Ljava/net/URL;

    invoke-virtual {v4}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;->deleteSummaryDBwithResUrl(Ljava/lang/String;)I

    .line 1848
    nop

    .end local v2    # "status":I
    goto :goto_0

    .line 1849
    :cond_1
    sget-object v2, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v3, "handleExpiredObject(): expired object not found"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1851
    :goto_0
    if-eqz v0, :cond_2

    invoke-static {v1, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1852
    .end local v0    # "summaryCs":Landroid/database/Cursor;
    :cond_2
    return-void

    .line 1838
    .restart local v0    # "summaryCs":Landroid/database/Cursor;
    :catchall_0
    move-exception v1

    .end local v0    # "summaryCs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .end local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    :try_start_2
    throw v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1851
    .restart local v0    # "summaryCs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .restart local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    :catchall_1
    move-exception v2

    if-eqz v0, :cond_3

    invoke-static {v1, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_3
    throw v2
.end method

.method private handleNotifyObject(Lcom/sec/internal/omanetapi/nms/data/GCMPushNotification;Ljava/lang/String;)V
    .locals 4
    .param p1, "notification"    # Lcom/sec/internal/omanetapi/nms/data/GCMPushNotification;
    .param p2, "line"    # Ljava/lang/String;

    .line 418
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleNotifyObject: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 419
    iget-object v0, p1, Lcom/sec/internal/omanetapi/nms/data/GCMPushNotification;->nmsEventList:Lcom/sec/internal/omanetapi/nms/data/NmsEventList;

    if-eqz v0, :cond_2

    iget-object v0, p1, Lcom/sec/internal/omanetapi/nms/data/GCMPushNotification;->nmsEventList:Lcom/sec/internal/omanetapi/nms/data/NmsEventList;

    iget-object v0, v0, Lcom/sec/internal/omanetapi/nms/data/NmsEventList;->nmsEvent:[Lcom/sec/internal/omanetapi/nms/data/NmsEvent;

    if-eqz v0, :cond_2

    .line 420
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p1, Lcom/sec/internal/omanetapi/nms/data/GCMPushNotification;->nmsEventList:Lcom/sec/internal/omanetapi/nms/data/NmsEventList;

    iget-object v1, v1, Lcom/sec/internal/omanetapi/nms/data/NmsEventList;->nmsEvent:[Lcom/sec/internal/omanetapi/nms/data/NmsEvent;

    array-length v1, v1

    if-ge v0, v1, :cond_2

    .line 421
    iget-object v1, p1, Lcom/sec/internal/omanetapi/nms/data/GCMPushNotification;->nmsEventList:Lcom/sec/internal/omanetapi/nms/data/NmsEventList;

    iget-object v1, v1, Lcom/sec/internal/omanetapi/nms/data/NmsEventList;->nmsEvent:[Lcom/sec/internal/omanetapi/nms/data/NmsEvent;

    aget-object v1, v1, v0

    .line 422
    .local v1, "event":Lcom/sec/internal/omanetapi/nms/data/NmsEvent;
    iget-object v2, v1, Lcom/sec/internal/omanetapi/nms/data/NmsEvent;->notifyObject:Lcom/sec/internal/ims/cmstore/omanetapi/tmoappapi/data/NotifyObject;

    if-eqz v2, :cond_1

    iget-object v2, v1, Lcom/sec/internal/omanetapi/nms/data/NmsEvent;->notifyObject:Lcom/sec/internal/ims/cmstore/omanetapi/tmoappapi/data/NotifyObject;

    iget-object v2, v2, Lcom/sec/internal/ims/cmstore/omanetapi/tmoappapi/data/NotifyObject;->extendedMessage:Lcom/sec/internal/ims/cmstore/omanetapi/tmoappapi/data/TmoGcmMessage;

    if-eqz v2, :cond_1

    iget-object v2, v1, Lcom/sec/internal/omanetapi/nms/data/NmsEvent;->notifyObject:Lcom/sec/internal/ims/cmstore/omanetapi/tmoappapi/data/NotifyObject;

    iget-object v2, v2, Lcom/sec/internal/ims/cmstore/omanetapi/tmoappapi/data/NotifyObject;->extendedMessage:Lcom/sec/internal/ims/cmstore/omanetapi/tmoappapi/data/TmoGcmMessage;

    iget-object v2, v2, Lcom/sec/internal/ims/cmstore/omanetapi/tmoappapi/data/TmoGcmMessage;->folderURL:Ljava/net/URL;

    if-eqz v2, :cond_1

    .line 425
    sget-object v2, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v3, "handleNotifyObject: notifyObject"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 426
    iget-object v2, v1, Lcom/sec/internal/omanetapi/nms/data/NmsEvent;->notifyObject:Lcom/sec/internal/ims/cmstore/omanetapi/tmoappapi/data/NotifyObject;

    iget-object v2, v2, Lcom/sec/internal/ims/cmstore/omanetapi/tmoappapi/data/NotifyObject;->extendedMessage:Lcom/sec/internal/ims/cmstore/omanetapi/tmoappapi/data/TmoGcmMessage;

    iget-object v2, v2, Lcom/sec/internal/ims/cmstore/omanetapi/tmoappapi/data/TmoGcmMessage;->folderURL:Ljava/net/URL;

    invoke-virtual {v2}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoMessageFolderId;->mVVMailGreeting:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 428
    sget-object v2, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v3, "handleNotifyObject: vvm greeting notifyobject"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 429
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mVVMScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;

    invoke-virtual {v2, p2}, Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;->onNotifyObjectReceived(Ljava/lang/String;)V

    goto :goto_1

    .line 431
    :cond_0
    sget-object v2, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v3, "onCloudNotificationReceived: unprocessed notifyobject"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 434
    :cond_1
    sget-object v2, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v3, "handleNotifyObject: illegal"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 420
    .end local v1    # "event":Lcom/sec/internal/omanetapi/nms/data/NmsEvent;
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 438
    .end local v0    # "i":I
    :cond_2
    return-void
.end method

.method private handleProvisionSuccess()V
    .locals 7

    .line 497
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v1, "handleProvisionSuccess()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 498
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mProvisionSuccess:Z

    .line 499
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getUserTelCtn()Ljava/lang/String;

    move-result-object v1

    .line 500
    .local v1, "linenum":Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMultiLnScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MultiLineScheduler;

    sget-object v3, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->DEFAULT:Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    invoke-virtual {v2, v1, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/MultiLineScheduler;->getLineInitSyncStatus(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;)I

    move-result v2

    .line 501
    .local v2, "initSyncStatus":I
    invoke-static {v2}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->valueOf(I)Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    move-result-object v3

    .line 502
    .local v3, "event":Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;
    if-nez v3, :cond_0

    .line 503
    sget-object v4, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string/jumbo v5, "saved OMASyncEventType is null. Set to default"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 504
    sget-object v3, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->DEFAULT:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    .line 506
    :cond_0
    sget-object v4, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "check initial sync status: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 507
    sget-object v4, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler$1;->$SwitchMap$com$sec$internal$ims$cmstore$omanetapi$OMASyncEventType:[I

    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->ordinal()I

    move-result v5

    aget v4, v4, v5

    if-eq v4, v0, :cond_3

    const/4 v0, 0x2

    if-eq v4, v0, :cond_2

    const/4 v0, 0x3

    if-eq v4, v0, :cond_1

    const/4 v0, 0x4

    if-eq v4, v0, :cond_1

    .line 525
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mDeviceDataChangeListener:Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;

    invoke-interface {v0}, Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;->onInitialDBCopyDone()V

    goto :goto_0

    .line 521
    :cond_1
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->startInitialDBCopy()V

    .line 522
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mDeviceDataChangeListener:Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;

    invoke-interface {v0}, Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;->onInitialDBCopyDone()V

    .line 523
    goto :goto_0

    .line 515
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mDeviceDataChangeListener:Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;

    invoke-interface {v0}, Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;->onInitialDBCopyDone()V

    .line 516
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->DEFAULT:Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    const/4 v4, 0x0

    invoke-direct {p0, v1, v0, v4}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->onSendUnDownloadedMessage(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;Z)V

    .line 517
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getBufferDbLoaded()Z

    move-result v0

    iput-boolean v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mBufferDBloaded:Z

    .line 518
    goto :goto_0

    .line 509
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mDeviceDataChangeListener:Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;

    invoke-interface {v0}, Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;->onInitialDBCopyDone()V

    .line 510
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->onSendCloudUnSyncedUpdate()V

    .line 511
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->onSendDeviceUnSyncedUpdate()V

    .line 512
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getBufferDbLoaded()Z

    move-result v0

    iput-boolean v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mBufferDBloaded:Z

    .line 513
    nop

    .line 528
    :goto_0
    return-void
.end method

.method private handleRCSDbReady()V
    .locals 2

    .line 724
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v1, "handleRCSDbReady()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 725
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRCSDbReady:Z

    .line 726
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->startInitialDBCopy()V

    .line 727
    return-void
.end method

.method private handleReadMessageJson(Ljava/lang/String;)V
    .locals 2
    .param p1, "json"    # Ljava/lang/String;

    .line 2279
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->Read:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    const/4 v1, 0x0

    invoke-direct {p0, v1, p1, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->decodeJson(Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;)Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;

    move-result-object v0

    .line 2280
    .local v0, "list":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->processParamAppJsonList(Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;)V

    .line 2281
    return-void
.end method

.method private handleReceivedGcm(Lcom/sec/internal/omanetapi/nms/data/GCMPushNotification;)V
    .locals 6
    .param p1, "pushnotification"    # Lcom/sec/internal/omanetapi/nms/data/GCMPushNotification;

    .line 347
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v1, "handleReceivedGcm"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 348
    if-nez p1, :cond_0

    .line 349
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v1, "handleReceivedGcm: pushnotification is null"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 350
    return-void

    .line 353
    :cond_0
    const/4 v0, 0x0

    .line 355
    .local v0, "line":Ljava/lang/String;
    :try_start_0
    iget-object v1, p1, Lcom/sec/internal/omanetapi/nms/data/GCMPushNotification;->recipients:[Lcom/sec/internal/ims/cmstore/omanetapi/tmoappapi/data/TmoPushNotificationRecipients;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    iget-object v1, v1, Lcom/sec/internal/ims/cmstore/omanetapi/tmoappapi/data/TmoPushNotificationRecipients;->uri:Ljava/lang/String;

    move-object v0, v1

    .line 356
    invoke-static {v0}, Lcom/sec/internal/ims/cmstore/utils/Util;->getTelUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object v0, v1

    .line 357
    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "pushnotification: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    .line 360
    goto :goto_0

    .line 358
    :catch_0
    move-exception v1

    .line 359
    .local v1, "e":Ljava/lang/NullPointerException;
    sget-object v2, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "nullpointer: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/NullPointerException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 361
    .end local v1    # "e":Ljava/lang/NullPointerException;
    :goto_0
    if-nez v0, :cond_1

    .line 362
    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v2, "handleReceivedGcm: invalid uri"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 363
    return-void

    .line 365
    :cond_1
    iget-object v1, p1, Lcom/sec/internal/omanetapi/nms/data/GCMPushNotification;->pnsType:Ljava/lang/String;

    .line 366
    const-string v2, "Notify"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p1, Lcom/sec/internal/omanetapi/nms/data/GCMPushNotification;->pnsSubtype:Ljava/lang/String;

    .line 368
    const-string v2, "FullSync"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 369
    invoke-direct {p0, p1, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->handleNotifyObject(Lcom/sec/internal/omanetapi/nms/data/GCMPushNotification;Ljava/lang/String;)V

    goto/16 :goto_3

    .line 372
    :cond_2
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v1

    iget-object v2, p1, Lcom/sec/internal/omanetapi/nms/data/GCMPushNotification;->pnsType:Ljava/lang/String;

    iget-object v3, p1, Lcom/sec/internal/omanetapi/nms/data/GCMPushNotification;->pnsSubtype:Ljava/lang/String;

    invoke-interface {v1, v2, v3}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->makeParamNotificationType(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/cmstore/strategy/DefaultCloudMessageStrategy$NmsNotificationType;

    move-result-object v1

    .line 375
    .local v1, "dataContract":Lcom/sec/internal/ims/cmstore/strategy/DefaultCloudMessageStrategy$NmsNotificationType;
    if-eqz v1, :cond_a

    .line 376
    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/strategy/DefaultCloudMessageStrategy$NmsNotificationType;->getDataType()Ljava/lang/String;

    move-result-object v2

    .line 377
    .local v2, "dataType":Ljava/lang/String;
    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/strategy/DefaultCloudMessageStrategy$NmsNotificationType;->getContractType()I

    move-result v3

    .line 378
    .local v3, "contractType":I
    new-instance v4, Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;

    invoke-direct {v4, v2, v3, v0, p1}, Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;-><init>(Ljava/lang/String;ILjava/lang/String;Lcom/sec/internal/omanetapi/nms/data/GCMPushNotification;)V

    .line 380
    .local v4, "paramNmsNotificationList":Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;
    const-string v5, "SMS"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 381
    iget-object v5, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    .line 382
    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->onNotificationReceived(Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;)V

    goto :goto_2

    .line 383
    :cond_3
    nop

    .line 384
    const-string v5, "MMS"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 385
    iget-object v5, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    .line 386
    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;->onNotificationReceived(Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;)V

    goto :goto_2

    .line 387
    :cond_4
    nop

    .line 388
    const-string v5, "FAX"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 389
    iget-object v5, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mFaxScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/FaxScheduler;

    .line 390
    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/cmstore/syncschedulers/FaxScheduler;->onNotificationReceived(Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;)V

    goto :goto_2

    .line 391
    :cond_5
    nop

    .line 392
    const-string v5, "CALLLOGDATA"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 393
    iget-object v5, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mCallLogScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;

    .line 394
    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->onNotificationReceived(Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;)V

    goto :goto_2

    .line 395
    :cond_6
    nop

    .line 396
    const-string v5, "CHAT"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_9

    .line 398
    const-string v5, "FT"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_9

    .line 400
    const-string v5, "IMDN"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_7

    goto :goto_1

    .line 403
    :cond_7
    nop

    .line 404
    const-string v5, "GSO"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_8

    .line 405
    iget-object v5, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRcsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->onNotificationGSOReceived(Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;)V

    goto :goto_2

    .line 407
    :cond_8
    iget-object v5, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mVVMScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;

    .line 408
    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;->onNotificationReceived(Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;)V

    goto :goto_2

    .line 401
    :cond_9
    :goto_1
    iget-object v5, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRcsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

    .line 402
    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->onNotificationReceived(Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;)V

    .line 410
    .end local v2    # "dataType":Ljava/lang/String;
    .end local v3    # "contractType":I
    .end local v4    # "paramNmsNotificationList":Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;
    :goto_2
    goto :goto_3

    .line 411
    :cond_a
    sget-object v2, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v3, "handleReceivedGcm: invalid tuple received"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 414
    .end local v1    # "dataContract":Lcom/sec/internal/ims/cmstore/strategy/DefaultCloudMessageStrategy$NmsNotificationType;
    :goto_3
    return-void
.end method

.method private handleReceivedMessageJson(Ljava/lang/String;)V
    .locals 2
    .param p1, "json"    # Ljava/lang/String;

    .line 2269
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->Received:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    const/4 v1, 0x0

    invoke-direct {p0, v1, p1, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->decodeJson(Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;)Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;

    move-result-object v0

    .line 2270
    .local v0, "list":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->processParamAppJsonList(Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;)V

    .line 2271
    return-void
.end method

.method private handleSearchObject(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;Z)V
    .locals 8
    .param p1, "para"    # Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;
    .param p2, "isGoforwardSync"    # Z

    .line 807
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleSearchObject: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 808
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMultiLnScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MultiLineScheduler;

    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getLine()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getSyncMsgType()Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    move-result-object v2

    .line 809
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getSearchCursor()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getOMASyncEventType()Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v4

    .line 808
    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/sec/internal/ims/cmstore/syncschedulers/MultiLineScheduler;->updateLineInitsyncStatus(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;Ljava/lang/String;I)V

    .line 814
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->DEFAULT:Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getSyncMsgType()Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "MessageApp"

    if-nez v0, :cond_1

    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->MESSAGE:Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    .line 815
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getSyncMsgType()Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 820
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->FAX:Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getSyncMsgType()Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 821
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mFaxScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/FaxScheduler;

    .line 824
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getLine()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;->START:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;

    .line 821
    const-string v4, "FAX"

    invoke-virtual {v0, v1, v4, v2, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/FaxScheduler;->notifyInitialSyncStatus(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;)V

    goto :goto_1

    .line 816
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    .line 819
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getLine()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;->START:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;

    .line 816
    const-string v4, "MSG_ALL"

    invoke-virtual {v0, v1, v4, v2, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->notifyInitialSyncStatus(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;)V

    .line 826
    :cond_2
    :goto_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getObjectList()Lcom/sec/internal/omanetapi/nms/data/ObjectList;

    move-result-object v0

    .line 827
    .local v0, "olst":Lcom/sec/internal/omanetapi/nms/data/ObjectList;
    const/4 v1, 0x0

    if-eqz v0, :cond_a

    iget-object v2, v0, Lcom/sec/internal/omanetapi/nms/data/ObjectList;->object:[Lcom/sec/internal/omanetapi/nms/data/Object;

    if-eqz v2, :cond_a

    .line 828
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_2
    iget-object v3, v0, Lcom/sec/internal/omanetapi/nms/data/ObjectList;->object:[Lcom/sec/internal/omanetapi/nms/data/Object;

    array-length v3, v3

    if-ge v2, v3, :cond_a

    .line 829
    iget-object v3, v0, Lcom/sec/internal/omanetapi/nms/data/ObjectList;->object:[Lcom/sec/internal/omanetapi/nms/data/Object;

    aget-object v3, v3, v2

    .line 830
    .local v3, "objt":Lcom/sec/internal/omanetapi/nms/data/Object;
    new-instance v4, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;

    const/4 v5, -0x1

    invoke-direct {v4, v3, v1, v5}, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;-><init>(Lcom/sec/internal/omanetapi/nms/data/Object;ZI)V

    .line 831
    .local v4, "param":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    iget v6, v4, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mObjectType:I

    if-ne v6, v5, :cond_3

    .line 832
    sget-object v5, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v6, "errorL in object list"

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 833
    goto/16 :goto_3

    .line 835
    :cond_3
    sget-object v5, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "param.mObjectType: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, v4, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mObjectType:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 836
    iget v5, v4, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mObjectType:I

    if-eqz v5, :cond_9

    const/16 v6, 0x15

    if-eq v5, v6, :cond_8

    const/16 v6, 0x22

    if-eq v5, v6, :cond_7

    const/4 v6, 0x3

    if-eq v5, v6, :cond_6

    const/4 v6, 0x4

    if-eq v5, v6, :cond_5

    packed-switch v5, :pswitch_data_0

    packed-switch v5, :pswitch_data_1

    goto :goto_3

    .line 868
    :pswitch_0
    iget-object v5, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mVVMScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;

    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;->handleObjectVvmGreetingCloudSearch(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;)J

    .line 869
    goto :goto_3

    .line 856
    :pswitch_1
    iget-object v5, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mVVMScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;

    invoke-virtual {v5, v4, p2}, Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;->handleObjectVvmMessageCloudSearch(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;Z)J

    .line 858
    goto :goto_3

    .line 864
    :pswitch_2
    iget-object v5, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mCallLogScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;

    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->handleObjectCallLogMessageCloudSearch(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;)J

    .line 866
    goto :goto_3

    .line 853
    :pswitch_3
    iget-object v5, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRcsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->handleObjectRCSIMDNCloudSearch(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;)J

    .line 854
    goto :goto_3

    .line 846
    :pswitch_4
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v5

    invoke-interface {v5, v4}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->shouldSkipMessage(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 847
    sget-object v5, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "message skiped: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 849
    :cond_4
    iget-object v5, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRcsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

    invoke-virtual {v5, v4, p2}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->handleObjectRCSMessageCloudSearch(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;Z)J

    .line 851
    goto :goto_3

    .line 841
    :cond_5
    iget-object v5, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;->handleObjectMMSCloudSearch(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;)J

    .line 842
    goto :goto_3

    .line 838
    :cond_6
    iget-object v5, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->handleObjectSMSCloudSearch(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;)J

    .line 839
    goto :goto_3

    .line 871
    :cond_7
    iget-object v5, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRcsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

    invoke-virtual {v5, v4, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->handleCloudNotifyGSOChangedObj(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;Lcom/sec/internal/omanetapi/nms/data/Object;)V

    .line 872
    goto :goto_3

    .line 860
    :cond_8
    iget-object v5, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mFaxScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/FaxScheduler;

    invoke-virtual {v5, v4, p2}, Lcom/sec/internal/ims/cmstore/syncschedulers/FaxScheduler;->handleObjectFaxMessageCloudSearch(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;Z)J

    .line 862
    goto :goto_3

    .line 874
    :cond_9
    sget-object v5, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v6, "invalid message context"

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 875
    nop

    .line 828
    .end local v3    # "objt":Lcom/sec/internal/omanetapi/nms/data/Object;
    .end local v4    # "param":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_2

    .line 881
    .end local v2    # "i":I
    :cond_a
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getActionType()Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$ActionType;

    move-result-object v2

    sget-object v3, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$ActionType;->INIT_SYNC_SUMMARY_COMPLETE:Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$ActionType;

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$ActionType;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b

    .line 883
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getLine()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getSyncMsgType()Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    move-result-object v3

    invoke-direct {p0, v2, v3, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->onSendUnDownloadedMessage(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;Z)V

    .line 885
    :cond_b
    return-void

    :pswitch_data_0
    .packed-switch 0xb
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_4
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x10
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private handleSentMessageJson(Ljava/lang/String;)V
    .locals 2
    .param p1, "json"    # Ljava/lang/String;

    .line 2274
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->Sent:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    const/4 v1, 0x0

    invoke-direct {p0, v1, p1, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->decodeJson(Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;)Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;

    move-result-object v0

    .line 2275
    .local v0, "list":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->processParamAppJsonList(Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;)V

    .line 2276
    return-void
.end method

.method private handleStartFullSync(Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;)V
    .locals 8
    .param p1, "list"    # Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;

    .line 280
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleStartFullSync: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 281
    if-nez p1, :cond_0

    return-void

    .line 282
    :cond_0
    iget-object v0, p1, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;->mOperationList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;

    .line 283
    .local v1, "value":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;
    iget-object v2, v1, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;->mLine:Ljava/lang/String;

    .line 284
    .local v2, "line":Ljava/lang/String;
    iget-object v3, v1, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;->mAppType:Ljava/lang/String;

    .line 285
    .local v3, "appType":Ljava/lang/String;
    iget-object v4, v1, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;->mDataType:Ljava/lang/String;

    .line 286
    .local v4, "dataType":Ljava/lang/String;
    const-string v5, "MessageApp"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 287
    const-string v6, "MSG_ALL"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 288
    iget-object v5, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMultiLnScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MultiLineScheduler;

    sget-object v6, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->MESSAGE:Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    invoke-virtual {v5, v2, v6}, Lcom/sec/internal/ims/cmstore/syncschedulers/MultiLineScheduler;->insertNewLine(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;)V

    .line 289
    iget-object v5, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mDeviceDataChangeListener:Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;

    new-instance v6, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncParam;

    sget-object v7, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->MESSAGE:Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    invoke-direct {v6, v2, v7}, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncParam;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;)V

    invoke-interface {v5, v6}, Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;->sendAppSync(Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncParam;)V

    goto/16 :goto_1

    .line 290
    :cond_1
    invoke-virtual {v5, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 292
    const-string v5, "FAX"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 293
    iget-object v5, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMultiLnScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MultiLineScheduler;

    sget-object v6, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->FAX:Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    invoke-virtual {v5, v2, v6}, Lcom/sec/internal/ims/cmstore/syncschedulers/MultiLineScheduler;->insertNewLine(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;)V

    .line 294
    iget-object v5, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mDeviceDataChangeListener:Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;

    new-instance v6, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncParam;

    sget-object v7, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->FAX:Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    invoke-direct {v6, v2, v7}, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncParam;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;)V

    invoke-interface {v5, v6}, Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;->sendAppSync(Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncParam;)V

    goto :goto_1

    .line 295
    :cond_2
    const-string v5, "CALLLOGDATA"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 297
    iget-object v5, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMultiLnScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MultiLineScheduler;

    sget-object v6, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->CALLLOG:Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    invoke-virtual {v5, v2, v6}, Lcom/sec/internal/ims/cmstore/syncschedulers/MultiLineScheduler;->insertNewLine(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;)V

    .line 298
    iget-object v5, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mDeviceDataChangeListener:Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;

    new-instance v6, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncParam;

    sget-object v7, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->CALLLOG:Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    invoke-direct {v6, v2, v7}, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncParam;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;)V

    invoke-interface {v5, v6}, Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;->sendAppSync(Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncParam;)V

    goto :goto_1

    .line 299
    :cond_3
    const-string v5, "VVMDATA"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 301
    invoke-virtual {v5, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 302
    iget-object v5, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMultiLnScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MultiLineScheduler;

    sget-object v6, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->VM:Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    invoke-virtual {v5, v2, v6}, Lcom/sec/internal/ims/cmstore/syncschedulers/MultiLineScheduler;->insertNewLine(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;)V

    .line 303
    iget-object v5, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mDeviceDataChangeListener:Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;

    new-instance v6, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncParam;

    sget-object v7, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->VM:Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    invoke-direct {v6, v2, v7}, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncParam;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;)V

    invoke-interface {v5, v6}, Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;->sendAppSync(Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncParam;)V

    goto :goto_1

    .line 304
    :cond_4
    invoke-virtual {v5, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 306
    const-string v5, "GREETING"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 307
    iget-object v5, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mVVMScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;

    const/16 v6, 0x12

    invoke-virtual {v5, v6, v2}, Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;->wipeOutData(ILjava/lang/String;)V

    .line 310
    iget-object v5, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mDeviceDataChangeListener:Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;

    new-instance v6, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncParam;

    sget-object v7, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->VM_GREETINGS:Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    invoke-direct {v6, v2, v7}, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncParam;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;)V

    invoke-interface {v5, v6}, Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;->sendAppSync(Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncParam;)V

    .line 316
    .end local v1    # "value":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;
    .end local v2    # "line":Ljava/lang/String;
    .end local v3    # "appType":Ljava/lang/String;
    .end local v4    # "dataType":Ljava/lang/String;
    :goto_1
    goto/16 :goto_0

    .line 313
    .restart local v1    # "value":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;
    .restart local v2    # "line":Ljava/lang/String;
    .restart local v3    # "appType":Ljava/lang/String;
    .restart local v4    # "dataType":Ljava/lang/String;
    :cond_5
    sget-object v5, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "illegal format ParamAppJsonValue : "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 314
    goto/16 :goto_0

    .line 317
    .end local v1    # "value":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;
    .end local v2    # "line":Ljava/lang/String;
    .end local v3    # "appType":Ljava/lang/String;
    .end local v4    # "dataType":Ljava/lang/String;
    :cond_6
    return-void
.end method

.method private handleStopSync(Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;)V
    .locals 7
    .param p1, "list"    # Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;

    .line 320
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleStopSync: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 321
    if-nez p1, :cond_0

    return-void

    .line 322
    :cond_0
    iget-object v0, p1, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;->mOperationList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;

    .line 323
    .local v1, "value":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;
    iget-object v2, v1, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;->mLine:Ljava/lang/String;

    .line 324
    .local v2, "line":Ljava/lang/String;
    iget-object v3, v1, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;->mAppType:Ljava/lang/String;

    .line 325
    .local v3, "type":Ljava/lang/String;
    const-string v4, "MessageApp"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_4

    .line 326
    const-string v4, "RCSDATA"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_1

    .line 331
    :cond_1
    const-string v4, "CALLLOGDATA"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 333
    iget-object v4, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMultiLnScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MultiLineScheduler;

    sget-object v5, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->CALLLOG:Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    invoke-virtual {v4, v2, v5}, Lcom/sec/internal/ims/cmstore/syncschedulers/MultiLineScheduler;->deleteLine(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;)V

    .line 334
    iget-object v4, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mDeviceDataChangeListener:Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;

    new-instance v5, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncParam;

    sget-object v6, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->CALLLOG:Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    invoke-direct {v5, v2, v6}, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncParam;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;)V

    invoke-interface {v4, v5}, Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;->stopAppSync(Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncParam;)V

    goto :goto_2

    .line 335
    :cond_2
    const-string v4, "VVMDATA"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 337
    iget-object v4, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMultiLnScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MultiLineScheduler;

    sget-object v5, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->VM:Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    invoke-virtual {v4, v2, v5}, Lcom/sec/internal/ims/cmstore/syncschedulers/MultiLineScheduler;->deleteLine(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;)V

    .line 338
    iget-object v4, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mDeviceDataChangeListener:Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;

    new-instance v5, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncParam;

    sget-object v6, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->VM:Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    invoke-direct {v5, v2, v6}, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncParam;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;)V

    invoke-interface {v4, v5}, Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;->stopAppSync(Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncParam;)V

    goto :goto_2

    .line 340
    :cond_3
    sget-object v4, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "illegal format ParamAppJsonValue : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 341
    goto :goto_0

    .line 327
    :cond_4
    :goto_1
    iget-object v4, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMultiLnScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MultiLineScheduler;

    sget-object v5, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->MESSAGE:Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    invoke-virtual {v4, v2, v5}, Lcom/sec/internal/ims/cmstore/syncschedulers/MultiLineScheduler;->deleteLine(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;)V

    .line 328
    iget-object v4, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMultiLnScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MultiLineScheduler;

    sget-object v5, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->FAX:Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    invoke-virtual {v4, v2, v5}, Lcom/sec/internal/ims/cmstore/syncschedulers/MultiLineScheduler;->deleteLine(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;)V

    .line 329
    iget-object v4, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mDeviceDataChangeListener:Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;

    new-instance v5, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncParam;

    sget-object v6, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->MESSAGE:Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    invoke-direct {v5, v2, v6}, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncParam;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;)V

    invoke-interface {v4, v5}, Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;->stopAppSync(Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncParam;)V

    .line 330
    iget-object v4, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mDeviceDataChangeListener:Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;

    new-instance v5, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncParam;

    sget-object v6, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->FAX:Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    invoke-direct {v5, v2, v6}, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncParam;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;)V

    invoke-interface {v4, v5}, Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;->stopAppSync(Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncParam;)V

    .line 343
    .end local v1    # "value":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;
    .end local v2    # "line":Ljava/lang/String;
    .end local v3    # "type":Ljava/lang/String;
    :goto_2
    goto/16 :goto_0

    .line 344
    :cond_5
    return-void
.end method

.method private handleUnReadMessageJson(Ljava/lang/String;)V
    .locals 2
    .param p1, "json"    # Ljava/lang/String;

    .line 2284
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->UnRead:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    const/4 v1, 0x0

    invoke-direct {p0, v1, p1, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->decodeJson(Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;)Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;

    move-result-object v0

    .line 2285
    .local v0, "list":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->processParamAppJsonList(Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;)V

    .line 2286
    return-void
.end method

.method private handleUploadMessageJson(Ljava/lang/String;)V
    .locals 2
    .param p1, "json"    # Ljava/lang/String;

    .line 2294
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->Upload:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    const/4 v1, 0x0

    invoke-direct {p0, v1, p1, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->decodeJson(Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;)Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;

    move-result-object v0

    .line 2295
    .local v0, "list":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->processParamAppJsonList(Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;)V

    .line 2296
    return-void
.end method

.method private handleWipeOutMessageJson(Ljava/lang/String;)V
    .locals 2
    .param p1, "json"    # Ljava/lang/String;

    .line 2309
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->WipeOut:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    const/4 v1, 0x0

    invoke-direct {p0, v1, p1, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->decodeJson(Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;)Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;

    move-result-object v0

    .line 2310
    .local v0, "list":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->processWipeOutList(Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;)V

    .line 2311
    return-void
.end method

.method private isDelayProcessGcm(Lcom/sec/internal/omanetapi/nms/data/GCMPushNotification;)Z
    .locals 5
    .param p1, "pushnotification"    # Lcom/sec/internal/omanetapi/nms/data/GCMPushNotification;

    .line 2559
    iget-object v0, p1, Lcom/sec/internal/omanetapi/nms/data/GCMPushNotification;->pnsType:Ljava/lang/String;

    const-string v1, "SMS"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "MOMT"

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p1, Lcom/sec/internal/omanetapi/nms/data/GCMPushNotification;->pnsSubtype:Ljava/lang/String;

    .line 2560
    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2561
    return v2

    .line 2562
    :cond_0
    iget-object v0, p1, Lcom/sec/internal/omanetapi/nms/data/GCMPushNotification;->pnsType:Ljava/lang/String;

    const-string v3, "MMS"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p1, Lcom/sec/internal/omanetapi/nms/data/GCMPushNotification;->pnsSubtype:Ljava/lang/String;

    .line 2563
    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2564
    return v2

    .line 2565
    :cond_1
    iget-object v0, p1, Lcom/sec/internal/omanetapi/nms/data/GCMPushNotification;->pnsType:Ljava/lang/String;

    const-string v1, "RCSSession"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    const-string v3, "Chat"

    if-eqz v0, :cond_2

    iget-object v0, p1, Lcom/sec/internal/omanetapi/nms/data/GCMPushNotification;->pnsSubtype:Ljava/lang/String;

    .line 2566
    invoke-virtual {v3, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 2567
    return v2

    .line 2568
    :cond_2
    iget-object v0, p1, Lcom/sec/internal/omanetapi/nms/data/GCMPushNotification;->pnsType:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p1, Lcom/sec/internal/omanetapi/nms/data/GCMPushNotification;->pnsSubtype:Ljava/lang/String;

    .line 2569
    const-string v1, "FileTransfer"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 2570
    return v2

    .line 2571
    :cond_3
    iget-object v0, p1, Lcom/sec/internal/omanetapi/nms/data/GCMPushNotification;->pnsType:Ljava/lang/String;

    const-string v1, "RCSPage"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p1, Lcom/sec/internal/omanetapi/nms/data/GCMPushNotification;->pnsSubtype:Ljava/lang/String;

    .line 2572
    const-string v4, "LMM"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 2573
    return v2

    .line 2574
    :cond_4
    iget-object v0, p1, Lcom/sec/internal/omanetapi/nms/data/GCMPushNotification;->pnsType:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p1, Lcom/sec/internal/omanetapi/nms/data/GCMPushNotification;->pnsSubtype:Ljava/lang/String;

    .line 2575
    invoke-virtual {v3, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 2576
    return v2

    .line 2577
    :cond_5
    iget-object v0, p1, Lcom/sec/internal/omanetapi/nms/data/GCMPushNotification;->pnsType:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p1, Lcom/sec/internal/omanetapi/nms/data/GCMPushNotification;->pnsSubtype:Ljava/lang/String;

    .line 2578
    const-string v1, "IMDN"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 2579
    return v2

    .line 2581
    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method private isMsgPushNotification(Lcom/sec/internal/omanetapi/nms/data/GCMPushNotification;)Z
    .locals 2
    .param p1, "pushnotification"    # Lcom/sec/internal/omanetapi/nms/data/GCMPushNotification;

    .line 2585
    iget-object v0, p1, Lcom/sec/internal/omanetapi/nms/data/GCMPushNotification;->pnsType:Ljava/lang/String;

    const-string v1, "SMS"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p1, Lcom/sec/internal/omanetapi/nms/data/GCMPushNotification;->pnsType:Ljava/lang/String;

    .line 2586
    const-string v1, "MMS"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p1, Lcom/sec/internal/omanetapi/nms/data/GCMPushNotification;->pnsType:Ljava/lang/String;

    .line 2587
    const-string v1, "RCSSession"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p1, Lcom/sec/internal/omanetapi/nms/data/GCMPushNotification;->pnsType:Ljava/lang/String;

    .line 2588
    const-string v1, "RCSPage"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p1, Lcom/sec/internal/omanetapi/nms/data/GCMPushNotification;->pnsType:Ljava/lang/String;

    .line 2589
    const-string v1, "Fax"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 2585
    :goto_1
    return v0
.end method

.method private notifyNetAPIUploadMessages(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;Z)V
    .locals 15
    .param p1, "linenum"    # Ljava/lang/String;
    .param p2, "syncType"    # Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;
    .param p3, "isGoforwardSync"    # Z

    .line 984
    move-object v1, p0

    move-object/from16 v2, p2

    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "notifyNetAPIUploadMessages(): "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {p1 .. p1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " syncmsgtype: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 985
    if-nez p1, :cond_0

    .line 986
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v3, "invalid linenum"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 989
    :cond_0
    new-instance v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;

    invoke-direct {v0}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;-><init>()V

    move-object v3, v0

    .line 990
    .local v3, "list":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->requiresMsgUploadInInitSync()Z

    move-result v0

    if-nez v0, :cond_7

    .line 991
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v4, "notifyNetAPIUploadMessages: no need for upload"

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 992
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->MESSAGE:Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->DEFAULT:Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_0

    .line 996
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->FAX:Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 997
    iget-object v0, v3, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    new-instance v10, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    const/16 v5, 0x15

    const-wide/16 v6, 0x0

    move-object v4, v10

    move/from16 v8, p3

    move-object/from16 v9, p1

    invoke-direct/range {v4 .. v9}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;-><init>(IJZLjava/lang/String;)V

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    .line 1000
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->VM:Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1001
    iget-object v0, v3, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    new-instance v10, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    const/16 v5, 0x11

    const-wide/16 v6, 0x0

    move-object v4, v10

    move/from16 v8, p3

    move-object/from16 v9, p1

    invoke-direct/range {v4 .. v9}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;-><init>(IJZLjava/lang/String;)V

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1004
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->CALLLOG:Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1005
    iget-object v0, v3, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    new-instance v10, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    const/16 v5, 0x10

    const-wide/16 v6, 0x0

    move-object v4, v10

    move/from16 v8, p3

    move-object/from16 v9, p1

    invoke-direct/range {v4 .. v9}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;-><init>(IJZLjava/lang/String;)V

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1008
    :cond_4
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->VM_GREETINGS:Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 1009
    iget-object v0, v3, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    new-instance v10, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    const/16 v5, 0x12

    const-wide/16 v6, 0x0

    move-object v4, v10

    move/from16 v8, p3

    move-object/from16 v9, p1

    invoke-direct/range {v4 .. v9}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;-><init>(IJZLjava/lang/String;)V

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 993
    :cond_5
    :goto_0
    iget-object v0, v3, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    new-instance v10, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    const/4 v5, 0x1

    const-wide/16 v6, 0x0

    move-object v4, v10

    move/from16 v8, p3

    move-object/from16 v9, p1

    invoke-direct/range {v4 .. v9}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;-><init>(IJZLjava/lang/String;)V

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1013
    :cond_6
    :goto_1
    iget-object v0, v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mDeviceDataChangeListener:Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;

    invoke-interface {v0, v3}, Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;->sendDeviceUpload(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    .line 1014
    return-void

    .line 1016
    :cond_7
    iget-object v0, v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->querySMSMessagesToUpload()Landroid/database/Cursor;

    move-result-object v4

    .line 1017
    .local v4, "cs":Landroid/database/Cursor;
    const-string v0, "_bufferdbid"

    if-eqz v4, :cond_9

    :try_start_0
    invoke-interface {v4}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v5

    if-eqz v5, :cond_9

    .line 1019
    :cond_8
    nop

    .line 1020
    invoke-interface {v4, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    .line 1019
    invoke-interface {v4, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    .line 1021
    .local v5, "rowId":I
    iget-object v6, v3, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    new-instance v13, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    const/4 v8, 0x3

    int-to-long v9, v5

    const/4 v12, 0x0

    move-object v7, v13

    move/from16 v11, p3

    invoke-direct/range {v7 .. v12}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;-><init>(IJZLjava/lang/String;)V

    invoke-virtual {v6, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1024
    nop

    .end local v5    # "rowId":I
    invoke-interface {v4}, Landroid/database/Cursor;->moveToNext()Z

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v5, :cond_8

    goto :goto_2

    .line 1016
    :catchall_0
    move-exception v0

    move-object v5, v0

    .end local v3    # "list":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .end local v4    # "cs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .end local p1    # "linenum":Ljava/lang/String;
    .end local p2    # "syncType":Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;
    .end local p3    # "isGoforwardSync":Z
    :try_start_1
    throw v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1027
    .restart local v3    # "list":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .restart local v4    # "cs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .restart local p1    # "linenum":Ljava/lang/String;
    .restart local p2    # "syncType":Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;
    .restart local p3    # "isGoforwardSync":Z
    :catchall_1
    move-exception v0

    move-object v6, v0

    invoke-static {v5, v4}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v6

    :cond_9
    :goto_2
    const/4 v5, 0x0

    if-eqz v4, :cond_a

    invoke-static {v5, v4}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1028
    .end local v4    # "cs":Landroid/database/Cursor;
    :cond_a
    iget-object v4, v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;->queryMMSMessagesToUpload()Landroid/database/Cursor;

    move-result-object v4

    .line 1029
    .restart local v4    # "cs":Landroid/database/Cursor;
    if-eqz v4, :cond_c

    :try_start_2
    invoke-interface {v4}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v6

    if-eqz v6, :cond_c

    .line 1031
    :cond_b
    nop

    .line 1032
    invoke-interface {v4, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    .line 1031
    invoke-interface {v4, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    .line 1033
    .local v6, "rowId":I
    iget-object v7, v3, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    new-instance v14, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    const/4 v9, 0x4

    int-to-long v10, v6

    const/4 v13, 0x0

    move-object v8, v14

    move/from16 v12, p3

    invoke-direct/range {v8 .. v13}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;-><init>(IJZLjava/lang/String;)V

    invoke-virtual {v7, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1036
    nop

    .end local v6    # "rowId":I
    invoke-interface {v4}, Landroid/database/Cursor;->moveToNext()Z

    move-result v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-nez v6, :cond_b

    goto :goto_3

    .line 1028
    :catchall_2
    move-exception v0

    move-object v5, v0

    .end local v3    # "list":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .end local v4    # "cs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .end local p1    # "linenum":Ljava/lang/String;
    .end local p2    # "syncType":Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;
    .end local p3    # "isGoforwardSync":Z
    :try_start_3
    throw v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 1039
    .restart local v3    # "list":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .restart local v4    # "cs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .restart local p1    # "linenum":Ljava/lang/String;
    .restart local p2    # "syncType":Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;
    .restart local p3    # "isGoforwardSync":Z
    :catchall_3
    move-exception v0

    move-object v6, v0

    invoke-static {v5, v4}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v6

    :cond_c
    :goto_3
    if-eqz v4, :cond_d

    invoke-static {v5, v4}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1040
    .end local v4    # "cs":Landroid/database/Cursor;
    :cond_d
    iget-object v4, v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRcsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->queryRCSMessagesToUpload()Landroid/database/Cursor;

    move-result-object v4

    .line 1041
    .restart local v4    # "cs":Landroid/database/Cursor;
    if-eqz v4, :cond_f

    :try_start_4
    invoke-interface {v4}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v6

    if-eqz v6, :cond_f

    .line 1043
    :cond_e
    nop

    .line 1044
    invoke-interface {v4, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    .line 1043
    invoke-interface {v4, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    .line 1045
    .restart local v6    # "rowId":I
    iget-object v7, v3, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    new-instance v14, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    const/4 v9, 0x1

    int-to-long v10, v6

    const/4 v13, 0x0

    move-object v8, v14

    move/from16 v12, p3

    invoke-direct/range {v8 .. v13}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;-><init>(IJZLjava/lang/String;)V

    invoke-virtual {v7, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1048
    nop

    .end local v6    # "rowId":I
    invoke-interface {v4}, Landroid/database/Cursor;->moveToNext()Z

    move-result v6
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    if-nez v6, :cond_e

    goto :goto_4

    .line 1040
    :catchall_4
    move-exception v0

    move-object v5, v0

    .end local v3    # "list":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .end local v4    # "cs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .end local p1    # "linenum":Ljava/lang/String;
    .end local p2    # "syncType":Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;
    .end local p3    # "isGoforwardSync":Z
    :try_start_5
    throw v5
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    .line 1051
    .restart local v3    # "list":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .restart local v4    # "cs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .restart local p1    # "linenum":Ljava/lang/String;
    .restart local p2    # "syncType":Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;
    .restart local p3    # "isGoforwardSync":Z
    :catchall_5
    move-exception v0

    move-object v6, v0

    invoke-static {v5, v4}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v6

    :cond_f
    :goto_4
    if-eqz v4, :cond_10

    invoke-static {v5, v4}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1052
    .end local v4    # "cs":Landroid/database/Cursor;
    :cond_10
    iget-object v4, v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRcsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->queryImdnMessagesToUpload()Landroid/database/Cursor;

    move-result-object v4

    .line 1053
    .restart local v4    # "cs":Landroid/database/Cursor;
    if-eqz v4, :cond_12

    :try_start_6
    invoke-interface {v4}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v6

    if-eqz v6, :cond_12

    .line 1055
    :cond_11
    nop

    .line 1056
    invoke-interface {v4, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    .line 1055
    invoke-interface {v4, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    .line 1057
    .restart local v6    # "rowId":I
    iget-object v7, v3, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    new-instance v14, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    const/16 v9, 0xd

    int-to-long v10, v6

    const/4 v13, 0x0

    move-object v8, v14

    move/from16 v12, p3

    invoke-direct/range {v8 .. v13}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;-><init>(IJZLjava/lang/String;)V

    invoke-virtual {v7, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1060
    nop

    .end local v6    # "rowId":I
    invoke-interface {v4}, Landroid/database/Cursor;->moveToNext()Z

    move-result v6
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    if-nez v6, :cond_11

    goto :goto_5

    .line 1052
    :catchall_6
    move-exception v0

    move-object v5, v0

    .end local v3    # "list":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .end local v4    # "cs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .end local p1    # "linenum":Ljava/lang/String;
    .end local p2    # "syncType":Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;
    .end local p3    # "isGoforwardSync":Z
    :try_start_7
    throw v5
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_7

    .line 1063
    .restart local v3    # "list":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .restart local v4    # "cs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .restart local p1    # "linenum":Ljava/lang/String;
    .restart local p2    # "syncType":Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;
    .restart local p3    # "isGoforwardSync":Z
    :catchall_7
    move-exception v0

    move-object v6, v0

    invoke-static {v5, v4}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v6

    :cond_12
    :goto_5
    if-eqz v4, :cond_13

    invoke-static {v5, v4}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1064
    .end local v4    # "cs":Landroid/database/Cursor;
    :cond_13
    iget-object v0, v3, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_14

    .line 1065
    iget-object v0, v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mDeviceDataChangeListener:Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;

    invoke-interface {v0, v3}, Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;->sendDeviceUpload(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    goto :goto_6

    .line 1067
    :cond_14
    iget-object v0, v3, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    new-instance v10, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    const/4 v5, 0x1

    const-wide/16 v6, 0x0

    move-object v4, v10

    move/from16 v8, p3

    move-object/from16 v9, p1

    invoke-direct/range {v4 .. v9}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;-><init>(IJZLjava/lang/String;)V

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1070
    iget-object v0, v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mDeviceDataChangeListener:Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;

    invoke-interface {v0, v3}, Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;->sendDeviceUpload(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    .line 1072
    :goto_6
    return-void
.end method

.method private onBufferDBReadBatch(Ljava/lang/String;)V
    .locals 3
    .param p1, "json"    # Ljava/lang/String;

    .line 2402
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onBufferDBReadBatch "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2403
    return-void
.end method

.method private onBulkCreationComplete(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;)V
    .locals 6
    .param p1, "para"    # Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;

    .line 2722
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onBulkCreationComplete: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2724
    if-eqz p1, :cond_6

    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParamList()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 2725
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParamList()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;

    move-result-object v0

    iget-object v0, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 2730
    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBulkResponseList()Lcom/sec/internal/omanetapi/nms/data/BulkResponseList;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBulkResponseList()Lcom/sec/internal/omanetapi/nms/data/BulkResponseList;

    move-result-object v0

    iget-object v0, v0, Lcom/sec/internal/omanetapi/nms/data/BulkResponseList;->response:[Lcom/sec/internal/omanetapi/nms/data/Response;

    if-nez v0, :cond_1

    goto/16 :goto_1

    .line 2734
    :cond_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParamList()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;

    move-result-object v0

    .line 2736
    .local v0, "list":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBulkResponseList()Lcom/sec/internal/omanetapi/nms/data/BulkResponseList;

    move-result-object v1

    iget-object v1, v1, Lcom/sec/internal/omanetapi/nms/data/BulkResponseList;->response:[Lcom/sec/internal/omanetapi/nms/data/Response;

    array-length v1, v1

    .line 2737
    .local v1, "listSize":I
    iget-object v2, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-le v1, v2, :cond_2

    .line 2738
    iget-object v2, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 2741
    :cond_2
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v1, :cond_4

    .line 2742
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBulkResponseList()Lcom/sec/internal/omanetapi/nms/data/BulkResponseList;

    move-result-object v3

    iget-object v3, v3, Lcom/sec/internal/omanetapi/nms/data/BulkResponseList;->response:[Lcom/sec/internal/omanetapi/nms/data/Response;

    aget-object v3, v3, v2

    iget-object v3, v3, Lcom/sec/internal/omanetapi/nms/data/Response;->success:Lcom/sec/internal/omanetapi/nms/data/Reference;

    if-eqz v3, :cond_3

    .line 2743
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBulkResponseList()Lcom/sec/internal/omanetapi/nms/data/BulkResponseList;

    move-result-object v3

    iget-object v3, v3, Lcom/sec/internal/omanetapi/nms/data/BulkResponseList;->response:[Lcom/sec/internal/omanetapi/nms/data/Response;

    aget-object v3, v3, v2

    iget-object v3, v3, Lcom/sec/internal/omanetapi/nms/data/Response;->success:Lcom/sec/internal/omanetapi/nms/data/Reference;

    iget-object v3, v3, Lcom/sec/internal/omanetapi/nms/data/Reference;->resourceURL:Ljava/net/URL;

    if-eqz v3, :cond_3

    .line 2744
    nop

    .line 2745
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBulkResponseList()Lcom/sec/internal/omanetapi/nms/data/BulkResponseList;

    move-result-object v3

    iget-object v3, v3, Lcom/sec/internal/omanetapi/nms/data/BulkResponseList;->response:[Lcom/sec/internal/omanetapi/nms/data/Response;

    aget-object v3, v3, v2

    iget-object v3, v3, Lcom/sec/internal/omanetapi/nms/data/Response;->success:Lcom/sec/internal/omanetapi/nms/data/Reference;

    iget-object v3, v3, Lcom/sec/internal/omanetapi/nms/data/Reference;->resourceURL:Ljava/net/URL;

    invoke-virtual {v3}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v3

    .line 2744
    invoke-direct {p0, v3}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->handleBulkOpSingleUrlSuccess(Ljava/lang/String;)V

    .line 2746
    new-instance v3, Lcom/sec/internal/omanetapi/nms/data/Reference;

    invoke-direct {v3}, Lcom/sec/internal/omanetapi/nms/data/Reference;-><init>()V

    .line 2747
    .local v3, "reference":Lcom/sec/internal/omanetapi/nms/data/Reference;
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBulkResponseList()Lcom/sec/internal/omanetapi/nms/data/BulkResponseList;

    move-result-object v4

    iget-object v4, v4, Lcom/sec/internal/omanetapi/nms/data/BulkResponseList;->response:[Lcom/sec/internal/omanetapi/nms/data/Response;

    aget-object v4, v4, v2

    iget-object v4, v4, Lcom/sec/internal/omanetapi/nms/data/Response;->success:Lcom/sec/internal/omanetapi/nms/data/Reference;

    iget-object v4, v4, Lcom/sec/internal/omanetapi/nms/data/Reference;->resourceURL:Ljava/net/URL;

    iput-object v4, v3, Lcom/sec/internal/omanetapi/nms/data/Reference;->resourceURL:Ljava/net/URL;

    .line 2748
    const-string v4, ""

    iput-object v4, v3, Lcom/sec/internal/omanetapi/nms/data/Reference;->path:Ljava/lang/String;

    .line 2749
    new-instance v4, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;

    invoke-direct {v4}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;-><init>()V

    .line 2751
    invoke-virtual {v4, v3}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;->setReference(Lcom/sec/internal/omanetapi/nms/data/Reference;)Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;

    move-result-object v4

    iget-object v5, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    .line 2752
    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;->setBufferDBChangeParam(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;

    move-result-object v4

    .line 2754
    .local v4, "builder":Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;
    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;->build()Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->onCloudUploadSuccess(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;)V

    .line 2741
    .end local v3    # "reference":Lcom/sec/internal/omanetapi/nms/data/Reference;
    .end local v4    # "builder":Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;
    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2757
    .end local v2    # "i":I
    :cond_4
    return-void

    .line 2731
    .end local v0    # "list":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .end local v1    # "listSize":I
    :cond_5
    :goto_1
    return-void

    .line 2726
    :cond_6
    :goto_2
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v1, "DBchange list is empty: do nothting "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2727
    return-void
.end method

.method private onBulkFlagUpdateComplete(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;)V
    .locals 3
    .param p1, "para"    # Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;

    .line 1221
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onBulkFlagUpdateComplete: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1222
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBulkResponseList()Lcom/sec/internal/omanetapi/nms/data/BulkResponseList;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBulkResponseList()Lcom/sec/internal/omanetapi/nms/data/BulkResponseList;

    move-result-object v0

    iget-object v0, v0, Lcom/sec/internal/omanetapi/nms/data/BulkResponseList;->response:[Lcom/sec/internal/omanetapi/nms/data/Response;

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 1226
    :cond_0
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBulkResponseList()Lcom/sec/internal/omanetapi/nms/data/BulkResponseList;

    move-result-object v1

    iget-object v1, v1, Lcom/sec/internal/omanetapi/nms/data/BulkResponseList;->response:[Lcom/sec/internal/omanetapi/nms/data/Response;

    array-length v1, v1

    if-ge v0, v1, :cond_3

    .line 1227
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBulkResponseList()Lcom/sec/internal/omanetapi/nms/data/BulkResponseList;

    move-result-object v1

    iget-object v1, v1, Lcom/sec/internal/omanetapi/nms/data/BulkResponseList;->response:[Lcom/sec/internal/omanetapi/nms/data/Response;

    aget-object v1, v1, v0

    iget-object v1, v1, Lcom/sec/internal/omanetapi/nms/data/Response;->success:Lcom/sec/internal/omanetapi/nms/data/Reference;

    if-eqz v1, :cond_1

    .line 1228
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBulkResponseList()Lcom/sec/internal/omanetapi/nms/data/BulkResponseList;

    move-result-object v1

    iget-object v1, v1, Lcom/sec/internal/omanetapi/nms/data/BulkResponseList;->response:[Lcom/sec/internal/omanetapi/nms/data/Response;

    aget-object v1, v1, v0

    iget-object v1, v1, Lcom/sec/internal/omanetapi/nms/data/Response;->success:Lcom/sec/internal/omanetapi/nms/data/Reference;

    iget-object v1, v1, Lcom/sec/internal/omanetapi/nms/data/Reference;->resourceURL:Ljava/net/URL;

    if-eqz v1, :cond_1

    .line 1229
    nop

    .line 1230
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBulkResponseList()Lcom/sec/internal/omanetapi/nms/data/BulkResponseList;

    move-result-object v1

    iget-object v1, v1, Lcom/sec/internal/omanetapi/nms/data/BulkResponseList;->response:[Lcom/sec/internal/omanetapi/nms/data/Response;

    aget-object v1, v1, v0

    iget-object v1, v1, Lcom/sec/internal/omanetapi/nms/data/Response;->success:Lcom/sec/internal/omanetapi/nms/data/Reference;

    iget-object v1, v1, Lcom/sec/internal/omanetapi/nms/data/Reference;->resourceURL:Ljava/net/URL;

    invoke-virtual {v1}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1229
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->handleBulkOpSingleUrlSuccess(Ljava/lang/String;)V

    goto :goto_1

    .line 1231
    :cond_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBulkResponseList()Lcom/sec/internal/omanetapi/nms/data/BulkResponseList;

    move-result-object v1

    iget-object v1, v1, Lcom/sec/internal/omanetapi/nms/data/BulkResponseList;->response:[Lcom/sec/internal/omanetapi/nms/data/Response;

    aget-object v1, v1, v0

    iget-object v1, v1, Lcom/sec/internal/omanetapi/nms/data/Response;->failure:Lcom/sec/internal/omanetapi/common/data/RequestError;

    if-eqz v1, :cond_2

    .line 1232
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v1

    .line 1233
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBulkResponseList()Lcom/sec/internal/omanetapi/nms/data/BulkResponseList;

    move-result-object v2

    iget-object v2, v2, Lcom/sec/internal/omanetapi/nms/data/BulkResponseList;->response:[Lcom/sec/internal/omanetapi/nms/data/Response;

    aget-object v2, v2, v0

    iget-short v2, v2, Lcom/sec/internal/omanetapi/nms/data/Response;->code:S

    .line 1232
    invoke-interface {v1, v2}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->bulkOpTreatSuccessIndividualResponse(I)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1234
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBulkResponseList()Lcom/sec/internal/omanetapi/nms/data/BulkResponseList;

    move-result-object v1

    iget-object v1, v1, Lcom/sec/internal/omanetapi/nms/data/BulkResponseList;->response:[Lcom/sec/internal/omanetapi/nms/data/Response;

    aget-object v1, v1, v0

    iget-object v1, v1, Lcom/sec/internal/omanetapi/nms/data/Response;->failure:Lcom/sec/internal/omanetapi/common/data/RequestError;

    if-eqz v1, :cond_2

    .line 1235
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBulkResponseList()Lcom/sec/internal/omanetapi/nms/data/BulkResponseList;

    move-result-object v1

    iget-object v1, v1, Lcom/sec/internal/omanetapi/nms/data/BulkResponseList;->response:[Lcom/sec/internal/omanetapi/nms/data/Response;

    aget-object v1, v1, v0

    iget-object v1, v1, Lcom/sec/internal/omanetapi/nms/data/Response;->failure:Lcom/sec/internal/omanetapi/common/data/RequestError;

    iget-object v1, v1, Lcom/sec/internal/omanetapi/common/data/RequestError;->serviceException:Lcom/sec/internal/omanetapi/common/data/ServiceException;

    if-eqz v1, :cond_2

    .line 1236
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBulkResponseList()Lcom/sec/internal/omanetapi/nms/data/BulkResponseList;

    move-result-object v1

    iget-object v1, v1, Lcom/sec/internal/omanetapi/nms/data/BulkResponseList;->response:[Lcom/sec/internal/omanetapi/nms/data/Response;

    aget-object v1, v1, v0

    iget-object v1, v1, Lcom/sec/internal/omanetapi/nms/data/Response;->failure:Lcom/sec/internal/omanetapi/common/data/RequestError;

    iget-object v1, v1, Lcom/sec/internal/omanetapi/common/data/RequestError;->serviceException:Lcom/sec/internal/omanetapi/common/data/ServiceException;

    iget-object v1, v1, Lcom/sec/internal/omanetapi/common/data/ServiceException;->variables:[Ljava/lang/String;

    if-eqz v1, :cond_2

    .line 1238
    nop

    .line 1239
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBulkResponseList()Lcom/sec/internal/omanetapi/nms/data/BulkResponseList;

    move-result-object v1

    iget-object v1, v1, Lcom/sec/internal/omanetapi/nms/data/BulkResponseList;->response:[Lcom/sec/internal/omanetapi/nms/data/Response;

    aget-object v1, v1, v0

    iget-object v1, v1, Lcom/sec/internal/omanetapi/nms/data/Response;->failure:Lcom/sec/internal/omanetapi/common/data/RequestError;

    iget-object v1, v1, Lcom/sec/internal/omanetapi/common/data/RequestError;->serviceException:Lcom/sec/internal/omanetapi/common/data/ServiceException;

    iget-object v1, v1, Lcom/sec/internal/omanetapi/common/data/ServiceException;->variables:[Ljava/lang/String;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    .line 1238
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->handleBulkOpSingleUrlSuccess(Ljava/lang/String;)V

    .line 1226
    :cond_2
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    .line 1244
    .end local v0    # "i":I
    :cond_3
    return-void

    .line 1223
    :cond_4
    :goto_2
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v1, "onBulkFlagUpdateComplete: invalid return results"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1224
    return-void
.end method

.method private onCloudDeleteObjectFailed(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;)V
    .locals 5
    .param p1, "para"    # Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;

    .line 1168
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onCloudDeleteObjectFailed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1169
    if-eqz p1, :cond_6

    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 1172
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->isNotifyAppOnUpdateCloudFail()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 1173
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v0

    iget v0, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_4

    const/16 v1, 0x15

    if-eq v0, v1, :cond_3

    const/4 v1, 0x3

    if-eq v0, v1, :cond_2

    const/4 v1, 0x4

    if-eq v0, v1, :cond_1

    packed-switch v0, :pswitch_data_0

    .line 1213
    goto/16 :goto_0

    .line 1205
    :pswitch_0
    goto/16 :goto_0

    .line 1199
    :pswitch_1
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mVVMScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;

    .line 1200
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v1

    iget v1, v1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    .line 1201
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v2

    iget-wide v2, v2, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    .line 1202
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v4

    iget-object v4, v4, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mLine:Ljava/lang/String;

    .line 1199
    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;->notifyMsgAppDeleteFail(IJLjava/lang/String;)V

    .line 1203
    goto/16 :goto_0

    .line 1207
    :pswitch_2
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mCallLogScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;

    .line 1208
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v1

    iget v1, v1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    .line 1209
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v2

    iget-wide v2, v2, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    .line 1210
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v4

    iget-object v4, v4, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mLine:Ljava/lang/String;

    .line 1207
    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->notifyMsgAppDeleteFail(IJLjava/lang/String;)V

    .line 1211
    goto :goto_0

    .line 1181
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    .line 1182
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v1

    iget v1, v1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    .line 1183
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v2

    iget-wide v2, v2, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    .line 1184
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v4

    iget-object v4, v4, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mLine:Ljava/lang/String;

    .line 1181
    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;->notifyMsgAppDeleteFail(IJLjava/lang/String;)V

    .line 1185
    goto :goto_0

    .line 1175
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    .line 1176
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v1

    iget v1, v1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    .line 1177
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v2

    iget-wide v2, v2, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    .line 1178
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v4

    iget-object v4, v4, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mLine:Ljava/lang/String;

    .line 1175
    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->notifyMsgAppDeleteFail(IJLjava/lang/String;)V

    .line 1179
    goto :goto_0

    .line 1193
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mFaxScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/FaxScheduler;

    .line 1194
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v1

    iget v1, v1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    .line 1195
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v2

    iget-wide v2, v2, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    .line 1196
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v4

    iget-object v4, v4, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mLine:Ljava/lang/String;

    .line 1193
    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/sec/internal/ims/cmstore/syncschedulers/FaxScheduler;->notifyMsgAppDeleteFail(IJLjava/lang/String;)V

    .line 1197
    goto :goto_0

    .line 1187
    :cond_4
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRcsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

    .line 1188
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v1

    iget v1, v1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    .line 1189
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v2

    iget-wide v2, v2, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    .line 1190
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v4

    iget-object v4, v4, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mLine:Ljava/lang/String;

    .line 1187
    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->notifyMsgAppDeleteFail(IJLjava/lang/String;)V

    .line 1191
    goto :goto_0

    .line 1216
    :cond_5
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v1, "onFlagUpdateFailed: no need to update applications"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1218
    :goto_0
    return-void

    .line 1170
    :cond_6
    :goto_1
    return-void

    :pswitch_data_0
    .packed-switch 0x10
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private onCloudNormalSyncObjectDownload(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;Z)V
    .locals 4
    .param p1, "para"    # Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;
    .param p2, "isGoforwardSync"    # Z

    .line 1441
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onCloudNormalSyncObjectDownload: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1442
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v0

    if-nez v0, :cond_0

    .line 1443
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v1, "invalid para"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1444
    return-void

    .line 1446
    :cond_0
    new-instance v0, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;

    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getObject()Lcom/sec/internal/omanetapi/nms/data/Object;

    move-result-object v1

    .line 1447
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v2

    iget-boolean v2, v2, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mIsGoforwardSync:Z

    .line 1448
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v3

    iget v3, v3, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    invoke-direct {v0, v1, v2, v3}, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;-><init>(Lcom/sec/internal/omanetapi/nms/data/Object;ZI)V

    .line 1449
    .local v0, "paramOMAObj":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    iget v1, v0, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mObjectType:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_1

    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v1

    iget v1, v1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    const/4 v2, 0x7

    if-eq v1, v2, :cond_1

    .line 1451
    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v2, "onCloudNormalSyncObjectDownload: error in object or bufferDbParam"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1452
    return-void

    .line 1454
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSummaryQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    iget v2, v0, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mObjectType:I

    invoke-virtual {v1, v0, v2}, Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;->insertSummaryDbUsingObjectIfNonExist(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;I)J

    .line 1455
    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "paramOMAObj.mObjectType: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v0, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mObjectType:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1456
    iget v1, v0, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mObjectType:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_6

    const/16 v2, 0x15

    if-eq v1, v2, :cond_5

    const/16 v2, 0x22

    if-eq v1, v2, :cond_4

    const/4 v2, 0x3

    if-eq v1, v2, :cond_3

    const/4 v2, 0x4

    if-eq v1, v2, :cond_2

    packed-switch v1, :pswitch_data_0

    packed-switch v1, :pswitch_data_1

    goto :goto_0

    .line 1486
    :pswitch_0
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mVVMScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;->handleNormalSyncDownloadedVVMGreeting(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;)V

    .line 1487
    goto :goto_0

    .line 1483
    :pswitch_1
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mVVMScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;->handleNormalSyncDownloadedVVMMessage(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;)V

    .line 1484
    goto :goto_0

    .line 1489
    :pswitch_2
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mCallLogScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->handleNormalSyncDownloadedCallLog(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;)V

    .line 1490
    goto :goto_0

    .line 1477
    :pswitch_3
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRcsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->handleNormalSyncObjectRcsImdnDownload(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;)J

    .line 1478
    goto :goto_0

    .line 1467
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    invoke-virtual {v1, v0, p2}, Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;->handleNormalSyncObjectMmsDownload(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;Z)J

    .line 1468
    goto :goto_0

    .line 1462
    :cond_3
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->handleNormalSyncObjectSmsDownload(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;)J

    .line 1463
    goto :goto_0

    .line 1492
    :cond_4
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRcsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getObject()Lcom/sec/internal/omanetapi/nms/data/Object;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->handleCloudNotifyGSOChangedObj(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;Lcom/sec/internal/omanetapi/nms/data/Object;)V

    .line 1493
    goto :goto_0

    .line 1480
    :cond_5
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mFaxScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/FaxScheduler;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/FaxScheduler;->handleNormalSyncDownloadedFaxMessage(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;)V

    .line 1481
    goto :goto_0

    .line 1473
    :cond_6
    :pswitch_4
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRcsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

    invoke-virtual {v1, v0, p2}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->handleNormalSyncObjectRcsMessageDownload(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;Z)J

    .line 1475
    nop

    .line 1497
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0xb
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_4
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x10
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private onCloudNotificationReceivedUnknownType(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;)V
    .locals 10
    .param p1, "para"    # Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;

    .line 1500
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onCloudNotificationReceivedUnknownType: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1501
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getNotificationList()[Lcom/sec/internal/omanetapi/nc/data/NotificationList;

    move-result-object v0

    .line 1502
    .local v0, "list":[Lcom/sec/internal/omanetapi/nc/data/NotificationList;
    new-instance v1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;

    invoke-direct {v1}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;-><init>()V

    .line 1503
    .local v1, "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    const/4 v2, 0x0

    if-nez v0, :cond_0

    .line 1504
    sget-object v3, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v4, "NotificationList null pointer"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1505
    iput-boolean v2, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mIsGoforwardSync:Z

    .line 1506
    return-void

    .line 1509
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v3

    invoke-interface {v3}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->isGoForwardSyncSupported()Z

    move-result v3

    if-eqz v3, :cond_1

    iget-boolean v3, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mIsGoforwardSync:Z

    if-eqz v3, :cond_1

    const/4 v3, 0x1

    goto :goto_0

    :cond_1
    move v3, v2

    .line 1511
    .local v3, "shouldSkipDeletedObjt":Z
    :goto_0
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_1
    array-length v5, v0

    if-ge v4, v5, :cond_6

    .line 1512
    aget-object v5, v0, v4

    iget-object v5, v5, Lcom/sec/internal/omanetapi/nc/data/NotificationList;->nmsEventList:Lcom/sec/internal/omanetapi/nms/data/NmsEventList;

    .line 1513
    .local v5, "nmsEvents":Lcom/sec/internal/omanetapi/nms/data/NmsEventList;
    if-eqz v5, :cond_5

    iget-object v6, v5, Lcom/sec/internal/omanetapi/nms/data/NmsEventList;->nmsEvent:[Lcom/sec/internal/omanetapi/nms/data/NmsEvent;

    if-eqz v6, :cond_5

    .line 1514
    const/4 v6, 0x0

    .local v6, "j":I
    :goto_2
    iget-object v7, v5, Lcom/sec/internal/omanetapi/nms/data/NmsEventList;->nmsEvent:[Lcom/sec/internal/omanetapi/nms/data/NmsEvent;

    array-length v7, v7

    if-ge v6, v7, :cond_5

    .line 1515
    iget-object v7, v5, Lcom/sec/internal/omanetapi/nms/data/NmsEventList;->nmsEvent:[Lcom/sec/internal/omanetapi/nms/data/NmsEvent;

    aget-object v7, v7, v6

    .line 1516
    .local v7, "event":Lcom/sec/internal/omanetapi/nms/data/NmsEvent;
    iget-object v8, v7, Lcom/sec/internal/omanetapi/nms/data/NmsEvent;->changedObject:Lcom/sec/internal/omanetapi/nms/data/ChangedObject;

    if-eqz v8, :cond_2

    .line 1517
    sget-object v8, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v9, "onCloudNotificationReceived: changed Object"

    invoke-static {v8, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1518
    iget-object v8, v7, Lcom/sec/internal/omanetapi/nms/data/NmsEvent;->changedObject:Lcom/sec/internal/omanetapi/nms/data/ChangedObject;

    iget-boolean v9, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mIsGoforwardSync:Z

    invoke-direct {p0, v8, v1, v9}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->handleCloudNotifyChangedObj(Lcom/sec/internal/omanetapi/nms/data/ChangedObject;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;Z)V

    .line 1521
    :cond_2
    iget-object v8, v7, Lcom/sec/internal/omanetapi/nms/data/NmsEvent;->deletedObject:Lcom/sec/internal/omanetapi/nms/data/DeletedObject;

    if-eqz v8, :cond_3

    if-nez v3, :cond_3

    .line 1522
    sget-object v8, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v9, "onCloudNotificationReceived: deleted Object"

    invoke-static {v8, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1523
    iget-object v8, v7, Lcom/sec/internal/omanetapi/nms/data/NmsEvent;->deletedObject:Lcom/sec/internal/omanetapi/nms/data/DeletedObject;

    invoke-direct {p0, v8, v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->handleCloudNotifyDeletedObj(Lcom/sec/internal/omanetapi/nms/data/DeletedObject;Z)V

    .line 1525
    :cond_3
    iget-object v8, v7, Lcom/sec/internal/omanetapi/nms/data/NmsEvent;->expiredObject:Lcom/sec/internal/omanetapi/nms/data/DeletedObject;

    if-eqz v8, :cond_4

    .line 1526
    sget-object v8, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v9, "onCloudNotificationReceived: expiredObject"

    invoke-static {v8, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1527
    iget-object v8, v7, Lcom/sec/internal/omanetapi/nms/data/NmsEvent;->expiredObject:Lcom/sec/internal/omanetapi/nms/data/DeletedObject;

    invoke-direct {p0, v8}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->handleExpiredObject(Lcom/sec/internal/omanetapi/nms/data/DeletedObject;)V

    .line 1514
    .end local v7    # "event":Lcom/sec/internal/omanetapi/nms/data/NmsEvent;
    :cond_4
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 1511
    .end local v5    # "nmsEvents":Lcom/sec/internal/omanetapi/nms/data/NmsEventList;
    .end local v6    # "j":I
    :cond_5
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 1532
    .end local v4    # "i":I
    :cond_6
    iget-object v4, v1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-lez v4, :cond_7

    .line 1533
    iget-object v4, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mDeviceDataChangeListener:Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;

    invoke-interface {v4, v1}, Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;->sendDeviceNormalSyncDownload(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    .line 1535
    :cond_7
    iget-boolean v4, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mIsGoforwardSync:Z

    if-eqz v4, :cond_8

    .line 1536
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->onSendCloudUnSyncedUpdate()V

    .line 1537
    iput-boolean v2, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mIsGoforwardSync:Z

    .line 1539
    :cond_8
    return-void
.end method

.method private onCloudUpdateFlagSuccess(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;)V
    .locals 3
    .param p1, "para"    # Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;

    .line 1542
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onCloudUpdateFlagSuccess: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1543
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v0

    if-nez v0, :cond_0

    .line 1544
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v1, "invalid para"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1545
    return-void

    .line 1547
    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v0

    iget v0, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_6

    const/16 v1, 0xe

    if-eq v0, v1, :cond_6

    const/16 v1, 0x15

    if-eq v0, v1, :cond_5

    const/4 v1, 0x3

    if-eq v0, v1, :cond_4

    const/4 v1, 0x4

    if-eq v0, v1, :cond_3

    const/16 v1, 0xb

    if-eq v0, v1, :cond_6

    const/16 v1, 0xc

    if-eq v0, v1, :cond_6

    const/16 v1, 0x10

    if-eq v0, v1, :cond_2

    const/16 v1, 0x11

    if-eq v0, v1, :cond_1

    goto :goto_0

    .line 1564
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mVVMScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;

    invoke-virtual {v0, p1, v2}, Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;->onCloudUpdateFlagSuccess(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;Z)V

    .line 1565
    goto :goto_0

    .line 1561
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mCallLogScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;

    invoke-virtual {v0, p1, v2}, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->onCloudUpdateFlagSuccess(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;Z)V

    .line 1562
    goto :goto_0

    .line 1552
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    invoke-virtual {v0, p1, v2}, Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;->onCloudUpdateFlagSuccess(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;Z)V

    .line 1553
    goto :goto_0

    .line 1549
    :cond_4
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    invoke-virtual {v0, p1, v2}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->onCloudUpdateFlagSuccess(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;Z)V

    .line 1550
    goto :goto_0

    .line 1567
    :cond_5
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mFaxScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/FaxScheduler;

    invoke-virtual {v0, p1, v2}, Lcom/sec/internal/ims/cmstore/syncschedulers/FaxScheduler;->onCloudUpdateFlagSuccess(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;Z)V

    .line 1568
    goto :goto_0

    .line 1558
    :cond_6
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRcsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

    invoke-virtual {v0, p1, v2}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->onCloudUpdateFlagSuccess(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;Z)V

    .line 1559
    nop

    .line 1572
    :goto_0
    return-void
.end method

.method private onCloudUploadSuccess(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;)V
    .locals 4
    .param p1, "para"    # Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;

    .line 1575
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onCloudUploadSuccess: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1576
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v0

    if-nez v0, :cond_0

    .line 1577
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v1, "invalid para"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1578
    return-void

    .line 1580
    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getReference()Lcom/sec/internal/omanetapi/nms/data/Reference;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_4

    .line 1581
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v0

    iget v0, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    if-eq v0, v2, :cond_3

    const/16 v3, 0xe

    if-eq v0, v3, :cond_3

    const/4 v3, 0x3

    if-eq v0, v3, :cond_2

    const/4 v3, 0x4

    if-eq v0, v3, :cond_1

    const/16 v3, 0xb

    if-eq v0, v3, :cond_3

    const/16 v3, 0xc

    if-eq v0, v3, :cond_3

    packed-switch v0, :pswitch_data_0

    .line 1603
    goto :goto_0

    .line 1595
    :pswitch_0
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mFaxScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/FaxScheduler;

    invoke-virtual {v0, p1, v2}, Lcom/sec/internal/ims/cmstore/syncschedulers/FaxScheduler;->handleSendFaxMessageResponse(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;Z)V

    .line 1596
    goto :goto_0

    .line 1600
    :pswitch_1
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mVVMScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;

    invoke-virtual {v0, p1, v2}, Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;->handleUpdateVVMResponse(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;Z)V

    .line 1601
    goto :goto_0

    .line 1586
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    invoke-virtual {v0, p1, v1}, Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;->onCloudUploadSuccess(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;Z)V

    .line 1587
    goto :goto_0

    .line 1583
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    invoke-virtual {v0, p1, v1}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->onCloudUploadSuccess(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;Z)V

    .line 1584
    goto :goto_0

    .line 1592
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRcsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

    invoke-virtual {v0, p1, v1}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->onCloudUploadSuccess(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;Z)V

    .line 1593
    goto :goto_0

    .line 1606
    :cond_4
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v0

    iget v0, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    packed-switch v0, :pswitch_data_1

    goto :goto_0

    .line 1608
    :pswitch_2
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mFaxScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/FaxScheduler;

    invoke-virtual {v0, p1, v1}, Lcom/sec/internal/ims/cmstore/syncschedulers/FaxScheduler;->handleSendFaxMessageResponse(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;Z)V

    .line 1609
    goto :goto_0

    .line 1613
    :pswitch_3
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mVVMScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;

    invoke-virtual {v0, p1, v2}, Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;->handleUpdateVVMResponse(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;Z)V

    .line 1614
    nop

    .line 1619
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x12
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x12
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_2
    .end packed-switch
.end method

.method private onDownloadFailure(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;)V
    .locals 3
    .param p1, "para"    # Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;

    .line 1395
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onDownloadFailure: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1396
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v0

    if-nez v0, :cond_0

    .line 1397
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v1, "invalid para"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1398
    return-void

    .line 1400
    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v0

    iget v0, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    const/16 v1, 0x11

    const/4 v2, 0x0

    if-eq v0, v1, :cond_2

    .line 1401
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v0

    iget v0, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    const/16 v1, 0x12

    if-ne v0, v1, :cond_1

    goto :goto_0

    .line 1403
    :cond_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v0

    iget v0, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_3

    .line 1405
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRcsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

    invoke-virtual {v0, p1, v2}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->handleDownLoadMessageResponse(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;Z)V

    goto :goto_1

    .line 1402
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mVVMScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;

    invoke-virtual {v0, p1, v2}, Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;->handleDownLoadMessageResponse(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;Z)V

    .line 1407
    :cond_3
    :goto_1
    return-void
.end method

.method private onHandlePendingNmsEvent()V
    .locals 11

    .line 2008
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v1, "onHandlePendingNmsEvent: "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2009
    new-instance v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;

    invoke-direct {v0}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;-><init>()V

    .line 2010
    .local v0, "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSummaryQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;->queryAllPendingNmsEventInSummaryDB()Landroid/database/Cursor;

    move-result-object v1

    .line 2011
    .local v1, "nmsEventCusor":Landroid/database/Cursor;
    if-eqz v1, :cond_1

    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 2012
    sget-object v2, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v3, "NmsEvent sync"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2014
    :cond_0
    const-string v2, "_bufferdbid"

    .line 2015
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    .line 2014
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    .line 2016
    .local v2, "rowId":I
    iget-object v3, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    new-instance v10, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    const/4 v5, 0x7

    int-to-long v6, v2

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v4, v10

    invoke-direct/range {v4 .. v9}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;-><init>(IJZLjava/lang/String;)V

    invoke-virtual {v3, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2019
    nop

    .end local v2    # "rowId":I
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v2, :cond_0

    goto :goto_0

    .line 2010
    :catchall_0
    move-exception v2

    .end local v0    # "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .end local v1    # "nmsEventCusor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 2021
    .restart local v0    # "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .restart local v1    # "nmsEventCusor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    :catchall_1
    move-exception v3

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_1
    :goto_0
    if-eqz v1, :cond_2

    const/4 v2, 0x0

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 2022
    .end local v1    # "nmsEventCusor":Landroid/database/Cursor;
    :cond_2
    iget-object v1, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_3

    .line 2023
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mDeviceDataChangeListener:Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;

    invoke-interface {v1, v0}, Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;->sendDeviceNormalSyncDownload(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    .line 2025
    :cond_3
    return-void
.end method

.method private onInitialSyncComplete(ZLjava/lang/String;Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;)V
    .locals 5
    .param p1, "isSuccess"    # Z
    .param p2, "line"    # Ljava/lang/String;
    .param p3, "syncType"    # Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;
    .param p4, "para"    # Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;

    .line 1959
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onInitialSyncComplete: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " line: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " syncType: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1961
    if-nez p2, :cond_0

    .line 1962
    return-void

    .line 1964
    :cond_0
    if-eqz p1, :cond_1

    .line 1965
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMultiLnScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MultiLineScheduler;

    invoke-virtual {p4}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getSyncMsgType()Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    move-result-object v1

    .line 1966
    invoke-virtual {p4}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getSearchCursor()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p4}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getOMASyncEventType()Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v3

    .line 1965
    invoke-virtual {v0, p2, v1, v2, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/MultiLineScheduler;->updateLineInitsyncStatus(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;Ljava/lang/String;I)V

    .line 1968
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->DEFAULT:Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    invoke-virtual {p4}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getSyncMsgType()Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "MessageApp"

    if-nez v0, :cond_4

    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->MESSAGE:Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    .line 1969
    invoke-virtual {p4}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getSyncMsgType()Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    .line 1981
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->FAX:Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    invoke-virtual {p4}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getSyncMsgType()Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 1982
    const-string v0, "FAX"

    if-eqz p1, :cond_3

    .line 1983
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mFaxScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/FaxScheduler;

    sget-object v3, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;->FINISHED:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;

    invoke-virtual {v2, v1, v0, p2, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/FaxScheduler;->notifyInitialSyncStatus(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;)V

    goto :goto_1

    .line 1988
    :cond_3
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mFaxScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/FaxScheduler;

    sget-object v3, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;->FAIL:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;

    invoke-virtual {v2, v1, v0, p2, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/FaxScheduler;->notifyInitialSyncStatus(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;)V

    goto :goto_1

    .line 1970
    :cond_4
    :goto_0
    const-string v0, "MSG_ALL"

    if-eqz p1, :cond_5

    .line 1971
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    sget-object v3, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;->FINISHED:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;

    invoke-virtual {v2, v1, v0, p2, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->notifyInitialSyncStatus(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;)V

    goto :goto_1

    .line 1976
    :cond_5
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    sget-object v3, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;->FAIL:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;

    invoke-virtual {v2, v1, v0, p2, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->notifyInitialSyncStatus(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;)V

    .line 1994
    :cond_6
    :goto_1
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->onHandlePendingNmsEvent()V

    .line 1997
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->getIsInitSyncIndicatorRequired()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 1998
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v2, "Send a to init sync termial flag(RowId = -1) to messaging app"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1999
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    const-wide/16 v2, -0x1

    const-string v4, "SMS"

    invoke-virtual {v0, v1, v4, v2, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->notifyMsgAppCldNotification(Ljava/lang/String;Ljava/lang/String;J)V

    .line 2005
    :cond_7
    return-void
.end method

.method private onLineActivated(Ljava/lang/String;)V
    .locals 3
    .param p1, "teluri"    # Ljava/lang/String;

    .line 441
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onLineActivated: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 443
    return-void
.end method

.method private onLineDeactivated(Ljava/lang/String;)V
    .locals 3
    .param p1, "teluri"    # Ljava/lang/String;

    .line 446
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onLineDeactivated: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 451
    return-void
.end method

.method private onMailBoxReset()V
    .locals 2

    .line 1410
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v1, "onMailBoxReset"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1411
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->cleanAllBufferDB()V

    .line 1412
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->startInitialSyncDBCopyTask()V

    .line 1413
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mDeviceDataChangeListener:Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;

    invoke-interface {v0}, Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;->onMailBoxResetBufferDbDone()V

    .line 1414
    return-void
.end method

.method private onNmsEventChangedObjSummaryDbAvailableUsingUrl(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/ChangedObject;Z)V
    .locals 5
    .param p1, "summaryCs"    # Landroid/database/Cursor;
    .param p2, "objt"    # Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .param p3, "isgoforwardSync"    # Z

    .line 1623
    nop

    .line 1624
    const-string v0, "messagetype"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 1623
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    .line 1625
    .local v0, "type":I
    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onNmsEventChangedObjSummaryDbAvailableUsingUrl(), type: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " isgoforwardSync: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1627
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_7

    const/16 v1, 0xe

    if-eq v0, v1, :cond_7

    const/4 v1, 0x3

    if-eq v0, v1, :cond_3

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    const/16 v1, 0xb

    if-eq v0, v1, :cond_7

    const/16 v1, 0xc

    if-eq v0, v1, :cond_7

    .line 1661
    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onNmsEventChangedObjSummaryDbAvailableUsingUrl(): unknow message type: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_3

    .line 1640
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    iget-object v3, p2, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->resourceURL:Ljava/net/URL;

    .line 1641
    invoke-virtual {v3}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1640
    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;->queryMMSBufferDBwithResUrl(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 1642
    .local v1, "mmsCs":Landroid/database/Cursor;
    if-eqz v1, :cond_1

    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 1643
    iget-object v3, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    invoke-virtual {v3, v1, p2, p3}, Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;->onNmsEventChangedObjBufferDbMmsAvailableUsingUrl(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/ChangedObject;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 1640
    :catchall_0
    move-exception v2

    .end local v0    # "type":I
    .end local v1    # "mmsCs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .end local p1    # "summaryCs":Landroid/database/Cursor;
    .end local p2    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .end local p3    # "isgoforwardSync":Z
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1646
    .restart local v0    # "type":I
    .restart local v1    # "mmsCs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .restart local p1    # "summaryCs":Landroid/database/Cursor;
    .restart local p2    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .restart local p3    # "isgoforwardSync":Z
    :catchall_1
    move-exception v3

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_1
    :goto_0
    if-eqz v1, :cond_2

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1647
    .end local v1    # "mmsCs":Landroid/database/Cursor;
    :cond_2
    goto :goto_3

    .line 1629
    :cond_3
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    iget-object v3, p2, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->resourceURL:Ljava/net/URL;

    .line 1630
    invoke-virtual {v3}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1629
    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->querySMSBufferDBwithResUrl(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 1631
    .local v1, "smsCs":Landroid/database/Cursor;
    if-eqz v1, :cond_4

    :try_start_2
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 1632
    iget-object v3, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    invoke-virtual {v3, v1, p2, p3}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->onNmsEventChangedObjBufferDbSmsAvailableUsingUrl(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/ChangedObject;Z)V

    goto :goto_1

    .line 1635
    :cond_4
    sget-object v3, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v4, "inconsistency between buffer or duplicated nms event"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 1637
    :goto_1
    if-eqz v1, :cond_5

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1638
    .end local v1    # "smsCs":Landroid/database/Cursor;
    :cond_5
    goto :goto_3

    .line 1629
    .restart local v1    # "smsCs":Landroid/database/Cursor;
    :catchall_2
    move-exception v2

    .end local v0    # "type":I
    .end local v1    # "smsCs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .end local p1    # "summaryCs":Landroid/database/Cursor;
    .end local p2    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .end local p3    # "isgoforwardSync":Z
    :try_start_3
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 1637
    .restart local v0    # "type":I
    .restart local v1    # "smsCs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .restart local p1    # "summaryCs":Landroid/database/Cursor;
    .restart local p2    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .restart local p3    # "isgoforwardSync":Z
    :catchall_3
    move-exception v3

    if-eqz v1, :cond_6

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_6
    throw v3

    .line 1652
    .end local v1    # "smsCs":Landroid/database/Cursor;
    :cond_7
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRcsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

    iget-object v3, p2, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->resourceURL:Ljava/net/URL;

    .line 1653
    invoke-virtual {v3}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1652
    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->queryRCSBufferDBwithResUrl(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 1654
    .local v1, "rcsCs":Landroid/database/Cursor;
    if-eqz v1, :cond_8

    :try_start_4
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_8

    .line 1655
    iget-object v3, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRcsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

    invoke-virtual {v3, v1, p2, p3}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->onNmsEventChangedObjBufferDbRcsAvailableUsingUrl(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/ChangedObject;Z)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_2

    .line 1652
    :catchall_4
    move-exception v2

    .end local v0    # "type":I
    .end local v1    # "rcsCs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .end local p1    # "summaryCs":Landroid/database/Cursor;
    .end local p2    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .end local p3    # "isgoforwardSync":Z
    :try_start_5
    throw v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    .line 1658
    .restart local v0    # "type":I
    .restart local v1    # "rcsCs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .restart local p1    # "summaryCs":Landroid/database/Cursor;
    .restart local p2    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .restart local p3    # "isgoforwardSync":Z
    :catchall_5
    move-exception v3

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_8
    :goto_2
    if-eqz v1, :cond_9

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1659
    .end local v1    # "rcsCs":Landroid/database/Cursor;
    :cond_9
    nop

    .line 1665
    :goto_3
    return-void
.end method

.method private onNmsEventDeletedObjSummaryDbAvailableUsingUrl(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/DeletedObject;Z)V
    .locals 5
    .param p1, "summaryCs"    # Landroid/database/Cursor;
    .param p2, "objt"    # Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    .param p3, "isgoforwardSync"    # Z

    .line 1795
    nop

    .line 1796
    const-string v0, "messagetype"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 1795
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    .line 1797
    .local v0, "type":I
    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onNmsEventDeletedObjSummaryDbAvailableUsingUrl(), type: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1798
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_7

    const/16 v1, 0xe

    if-eq v0, v1, :cond_7

    const/4 v1, 0x3

    if-eq v0, v1, :cond_3

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    const/16 v1, 0xb

    if-eq v0, v1, :cond_7

    const/16 v1, 0xc

    if-eq v0, v1, :cond_7

    goto/16 :goto_3

    .line 1811
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    iget-object v3, p2, Lcom/sec/internal/omanetapi/nms/data/DeletedObject;->resourceURL:Ljava/net/URL;

    .line 1812
    invoke-virtual {v3}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1811
    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;->queryMMSBufferDBwithResUrl(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 1813
    .local v1, "mmsCs":Landroid/database/Cursor;
    if-eqz v1, :cond_1

    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 1814
    iget-object v3, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    invoke-virtual {v3, v1, p2, p3}, Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;->onNmsEventDeletedObjBufferDbMmsAvailableUsingUrl(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/DeletedObject;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 1811
    :catchall_0
    move-exception v2

    .end local v0    # "type":I
    .end local v1    # "mmsCs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .end local p1    # "summaryCs":Landroid/database/Cursor;
    .end local p2    # "objt":Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    .end local p3    # "isgoforwardSync":Z
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1817
    .restart local v0    # "type":I
    .restart local v1    # "mmsCs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .restart local p1    # "summaryCs":Landroid/database/Cursor;
    .restart local p2    # "objt":Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    .restart local p3    # "isgoforwardSync":Z
    :catchall_1
    move-exception v3

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_1
    :goto_0
    if-eqz v1, :cond_2

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1818
    .end local v1    # "mmsCs":Landroid/database/Cursor;
    :cond_2
    goto :goto_3

    .line 1800
    :cond_3
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    iget-object v3, p2, Lcom/sec/internal/omanetapi/nms/data/DeletedObject;->resourceURL:Ljava/net/URL;

    .line 1801
    invoke-virtual {v3}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1800
    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->querySMSBufferDBwithResUrl(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 1802
    .local v1, "smsCs":Landroid/database/Cursor;
    if-eqz v1, :cond_4

    :try_start_2
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 1803
    iget-object v3, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    invoke-virtual {v3, v1, p2, p3}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->onNmsEventDeletedObjBufferDbSmsAvailableUsingUrl(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/DeletedObject;Z)V

    goto :goto_1

    .line 1806
    :cond_4
    sget-object v3, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v4, "inconsistency between buffer or duplicated nms event"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 1808
    :goto_1
    if-eqz v1, :cond_5

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1809
    .end local v1    # "smsCs":Landroid/database/Cursor;
    :cond_5
    goto :goto_3

    .line 1800
    .restart local v1    # "smsCs":Landroid/database/Cursor;
    :catchall_2
    move-exception v2

    .end local v0    # "type":I
    .end local v1    # "smsCs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .end local p1    # "summaryCs":Landroid/database/Cursor;
    .end local p2    # "objt":Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    .end local p3    # "isgoforwardSync":Z
    :try_start_3
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 1808
    .restart local v0    # "type":I
    .restart local v1    # "smsCs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .restart local p1    # "summaryCs":Landroid/database/Cursor;
    .restart local p2    # "objt":Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    .restart local p3    # "isgoforwardSync":Z
    :catchall_3
    move-exception v3

    if-eqz v1, :cond_6

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_6
    throw v3

    .line 1823
    .end local v1    # "smsCs":Landroid/database/Cursor;
    :cond_7
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRcsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

    iget-object v3, p2, Lcom/sec/internal/omanetapi/nms/data/DeletedObject;->resourceURL:Ljava/net/URL;

    .line 1824
    invoke-virtual {v3}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1823
    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->queryRCSBufferDBwithResUrl(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 1825
    .local v1, "rcsCs":Landroid/database/Cursor;
    if-eqz v1, :cond_8

    :try_start_4
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_8

    .line 1826
    iget-object v3, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRcsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

    invoke-virtual {v3, v1, p2, p3}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->onNmsEventDeletedObjBufferDbRcsAvailableUsingUrl(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/DeletedObject;Z)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_2

    .line 1823
    :catchall_4
    move-exception v2

    .end local v0    # "type":I
    .end local v1    # "rcsCs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .end local p1    # "summaryCs":Landroid/database/Cursor;
    .end local p2    # "objt":Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    .end local p3    # "isgoforwardSync":Z
    :try_start_5
    throw v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    .line 1829
    .restart local v0    # "type":I
    .restart local v1    # "rcsCs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .restart local p1    # "summaryCs":Landroid/database/Cursor;
    .restart local p2    # "objt":Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    .restart local p3    # "isgoforwardSync":Z
    :catchall_5
    move-exception v3

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_8
    :goto_2
    if-eqz v1, :cond_9

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1830
    .end local v1    # "rcsCs":Landroid/database/Cursor;
    :cond_9
    nop

    .line 1834
    :goto_3
    return-void
.end method

.method private onNmsEventExpiredObjSummaryDbAvailableUsingUrl(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/DeletedObject;)V
    .locals 4
    .param p1, "summaryCs"    # Landroid/database/Cursor;
    .param p2, "objt"    # Lcom/sec/internal/omanetapi/nms/data/DeletedObject;

    .line 1772
    nop

    .line 1773
    const-string v0, "messagetype"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 1772
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    .line 1774
    .local v0, "type":I
    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onNmsEventExpiredObjSummaryDbAvailableUsingUrl(), type: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1775
    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/16 v1, 0xe

    if-eq v0, v1, :cond_2

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    const/16 v1, 0xb

    if-eq v0, v1, :cond_2

    const/16 v1, 0xc

    if-eq v0, v1, :cond_2

    goto :goto_0

    .line 1780
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    iget-object v2, p2, Lcom/sec/internal/omanetapi/nms/data/DeletedObject;->resourceURL:Ljava/net/URL;

    invoke-virtual {v2}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;->deleteMMSBufferDBwithResUrl(Ljava/lang/String;)I

    .line 1781
    goto :goto_0

    .line 1777
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    iget-object v2, p2, Lcom/sec/internal/omanetapi/nms/data/DeletedObject;->resourceURL:Ljava/net/URL;

    invoke-virtual {v2}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->deleteSMSBufferDBwithResUrl(Ljava/lang/String;)I

    .line 1778
    goto :goto_0

    .line 1786
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRcsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

    iget-object v2, p2, Lcom/sec/internal/omanetapi/nms/data/DeletedObject;->resourceURL:Ljava/net/URL;

    invoke-virtual {v2}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->deleteRCSBufferDBwithResUrl(Ljava/lang/String;)I

    .line 1787
    nop

    .line 1791
    :goto_0
    return-void
.end method

.method private onSendCloudUnSyncedUpdate()V
    .locals 14

    .line 635
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v1, "onSendCloudUnSyncedUpdate()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 636
    new-instance v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;

    invoke-direct {v0}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;-><init>()V

    .line 637
    .local v0, "list":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->queryToCloudUnsyncedSms()Landroid/database/Cursor;

    move-result-object v1

    .line 638
    .local v1, "sms":Landroid/database/Cursor;
    const-string v2, "linenum"

    const-string v3, "_bufferdbid"

    if-eqz v1, :cond_1

    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 640
    :cond_0
    nop

    .line 641
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    .line 640
    invoke-interface {v1, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    .line 642
    .local v4, "id":I
    nop

    .line 643
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    .line 642
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v11

    .line 644
    .local v11, "line":Ljava/lang/String;
    iget-object v5, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    new-instance v12, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    const/4 v7, 0x3

    int-to-long v8, v4

    const/4 v10, 0x0

    move-object v6, v12

    invoke-direct/range {v6 .. v11}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;-><init>(IJZLjava/lang/String;)V

    invoke-virtual {v5, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 647
    nop

    .end local v4    # "id":I
    .end local v11    # "line":Ljava/lang/String;
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v4, :cond_0

    goto :goto_0

    .line 637
    :catchall_0
    move-exception v2

    .end local v0    # "list":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .end local v1    # "sms":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 649
    .restart local v0    # "list":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .restart local v1    # "sms":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    :catchall_1
    move-exception v3

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_1
    :goto_0
    const/4 v4, 0x0

    if-eqz v1, :cond_2

    invoke-static {v4, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 650
    .end local v1    # "sms":Landroid/database/Cursor;
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;->queryToCloudUnsyncedMms()Landroid/database/Cursor;

    move-result-object v1

    .line 651
    .local v1, "mms":Landroid/database/Cursor;
    if-eqz v1, :cond_4

    :try_start_2
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v5

    if-eqz v5, :cond_4

    .line 653
    :cond_3
    nop

    .line 654
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    .line 653
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    .line 655
    .local v5, "id":I
    nop

    .line 656
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    .line 655
    invoke-interface {v1, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v12

    .line 657
    .local v12, "line":Ljava/lang/String;
    iget-object v6, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    new-instance v13, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    const/4 v8, 0x4

    int-to-long v9, v5

    const/4 v11, 0x0

    move-object v7, v13

    invoke-direct/range {v7 .. v12}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;-><init>(IJZLjava/lang/String;)V

    invoke-virtual {v6, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 660
    nop

    .end local v5    # "id":I
    .end local v12    # "line":Ljava/lang/String;
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-nez v5, :cond_3

    goto :goto_1

    .line 650
    :catchall_2
    move-exception v2

    .end local v0    # "list":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .end local v1    # "mms":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    :try_start_3
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 662
    .restart local v0    # "list":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .restart local v1    # "mms":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    :catchall_3
    move-exception v3

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_4
    :goto_1
    if-eqz v1, :cond_5

    invoke-static {v4, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 663
    .end local v1    # "mms":Landroid/database/Cursor;
    :cond_5
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRcsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->queryToCloudUnsyncedRcs()Landroid/database/Cursor;

    move-result-object v1

    .line 664
    .local v1, "rcs":Landroid/database/Cursor;
    if-eqz v1, :cond_7

    :try_start_4
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v5

    if-eqz v5, :cond_7

    .line 666
    :cond_6
    nop

    .line 667
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    .line 666
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    .line 668
    .restart local v5    # "id":I
    nop

    .line 669
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    .line 668
    invoke-interface {v1, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v12

    .line 670
    .restart local v12    # "line":Ljava/lang/String;
    iget-object v6, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    new-instance v13, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    const/4 v8, 0x1

    int-to-long v9, v5

    const/4 v11, 0x0

    move-object v7, v13

    invoke-direct/range {v7 .. v12}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;-><init>(IJZLjava/lang/String;)V

    invoke-virtual {v6, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 673
    nop

    .end local v5    # "id":I
    .end local v12    # "line":Ljava/lang/String;
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v5
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    if-nez v5, :cond_6

    goto :goto_2

    .line 663
    :catchall_4
    move-exception v2

    .end local v0    # "list":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .end local v1    # "rcs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    :try_start_5
    throw v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    .line 675
    .restart local v0    # "list":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .restart local v1    # "rcs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    :catchall_5
    move-exception v3

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_7
    :goto_2
    if-eqz v1, :cond_8

    invoke-static {v4, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 676
    .end local v1    # "rcs":Landroid/database/Cursor;
    :cond_8
    iget-object v1, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_9

    .line 677
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mDeviceDataChangeListener:Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;

    invoke-interface {v1, v0}, Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;->sendDeviceUpdate(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    .line 679
    :cond_9
    return-void
.end method

.method private onSendDeviceUnSyncedUpdate()V
    .locals 11

    .line 682
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v1, "onSendDeviceUnSyncedUpdate()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 683
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->queryToDeviceUnsyncedSms()Landroid/database/Cursor;

    move-result-object v0

    .line 684
    .local v0, "sms":Landroid/database/Cursor;
    const/4 v1, 0x0

    const-string v2, "MessageApp"

    const-string v3, "_bufferdbid"

    if-eqz v0, :cond_1

    :try_start_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 686
    :cond_0
    nop

    .line 687
    invoke-interface {v0, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    .line 686
    invoke-interface {v0, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    .line 688
    .local v4, "id":I
    iget-object v5, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    iget-object v6, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    const/4 v7, 0x3

    .line 690
    invoke-virtual {v6, v7, v1}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->getMessageTypeString(IZ)Ljava/lang/String;

    move-result-object v6

    int-to-long v7, v4

    .line 688
    invoke-virtual {v5, v2, v6, v7, v8}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->notifyMsgAppCldNotification(Ljava/lang/String;Ljava/lang/String;J)V

    .line 692
    .end local v4    # "id":I
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v4, :cond_0

    goto :goto_0

    .line 683
    :catchall_0
    move-exception v1

    .end local v0    # "sms":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 694
    .restart local v0    # "sms":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    :catchall_1
    move-exception v2

    invoke-static {v1, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v2

    :cond_1
    :goto_0
    const/4 v4, 0x0

    if-eqz v0, :cond_2

    invoke-static {v4, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 695
    .end local v0    # "sms":Landroid/database/Cursor;
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;->queryToDeviceUnsyncedMms()Landroid/database/Cursor;

    move-result-object v0

    .line 696
    .local v0, "mms":Landroid/database/Cursor;
    if-eqz v0, :cond_4

    :try_start_2
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v5

    if-eqz v5, :cond_4

    .line 698
    :cond_3
    nop

    .line 699
    invoke-interface {v0, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    .line 698
    invoke-interface {v0, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    .line 700
    .local v5, "id":I
    iget-object v6, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    iget-object v7, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    const/4 v8, 0x4

    .line 702
    invoke-virtual {v7, v8, v1}, Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;->getMessageTypeString(IZ)Ljava/lang/String;

    move-result-object v7

    int-to-long v8, v5

    .line 700
    invoke-virtual {v6, v2, v7, v8, v9}, Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;->notifyMsgAppCldNotification(Ljava/lang/String;Ljava/lang/String;J)V

    .line 704
    .end local v5    # "id":I
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-nez v5, :cond_3

    goto :goto_1

    .line 695
    :catchall_2
    move-exception v1

    .end local v0    # "mms":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    :try_start_3
    throw v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 706
    .restart local v0    # "mms":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    :catchall_3
    move-exception v2

    invoke-static {v1, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v2

    :cond_4
    :goto_1
    if-eqz v0, :cond_5

    invoke-static {v4, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 707
    .end local v0    # "mms":Landroid/database/Cursor;
    :cond_5
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRcsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->queryToDeviceUnsyncedRcs()Landroid/database/Cursor;

    move-result-object v0

    .line 708
    .local v0, "rcs":Landroid/database/Cursor;
    if-eqz v0, :cond_8

    :try_start_4
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v5

    if-eqz v5, :cond_8

    .line 710
    :cond_6
    nop

    .line 711
    invoke-interface {v0, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    .line 710
    invoke-interface {v0, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    .line 712
    .restart local v5    # "id":I
    const-string v6, "is_filetransfer"

    invoke-interface {v0, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    invoke-interface {v0, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    const/4 v7, 0x1

    if-ne v6, v7, :cond_7

    move v6, v7

    goto :goto_2

    .line 713
    :cond_7
    move v6, v1

    :goto_2
    nop

    .line 714
    .local v6, "isRCSFT":Z
    iget-object v8, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRcsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

    iget-object v9, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRcsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

    .line 716
    invoke-virtual {v9, v7, v6}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->getMessageTypeString(IZ)Ljava/lang/String;

    move-result-object v7

    int-to-long v9, v5

    .line 714
    invoke-virtual {v8, v2, v7, v9, v10}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->notifyMsgAppCldNotification(Ljava/lang/String;Ljava/lang/String;J)V

    .line 718
    .end local v5    # "id":I
    .end local v6    # "isRCSFT":Z
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v5
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    if-nez v5, :cond_6

    goto :goto_3

    .line 707
    :catchall_4
    move-exception v1

    .end local v0    # "rcs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    :try_start_5
    throw v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    .line 720
    .restart local v0    # "rcs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    :catchall_5
    move-exception v2

    invoke-static {v1, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v2

    :cond_8
    :goto_3
    if-eqz v0, :cond_9

    invoke-static {v4, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 721
    .end local v0    # "rcs":Landroid/database/Cursor;
    :cond_9
    return-void
.end method

.method private onSendUnDownloadedMessage(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;Z)V
    .locals 21
    .param p1, "linenum"    # Ljava/lang/String;
    .param p2, "syncType"    # Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;
    .param p3, "isGoforwardSync"    # Z

    .line 532
    move-object/from16 v1, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p2

    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onSendUnDownloadedMessage(): "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {p1 .. p1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " synctype: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 533
    if-nez v8, :cond_0

    .line 534
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v2, "invalid linenum"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 536
    :cond_0
    new-instance v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;

    invoke-direct {v0}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;-><init>()V

    move-object v10, v0

    .line 537
    .local v10, "list":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->MESSAGE:Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v11, 0x1

    const-string v12, "linenum"

    const-string v13, "_bufferdbid"

    const/4 v14, 0x0

    if-nez v0, :cond_e

    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->DEFAULT:Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_3

    .line 567
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->VM:Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 568
    iget-object v0, v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mVVMScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;

    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;->queryToDeviceUnDownloadedVvm(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 569
    .local v2, "vvm":Landroid/database/Cursor;
    if-eqz v2, :cond_3

    :try_start_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 571
    :cond_2
    nop

    .line 572
    invoke-interface {v2, v13}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 571
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    .line 573
    .local v0, "id":I
    nop

    .line 574
    invoke-interface {v2, v12}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    .line 573
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v20

    .line 575
    .local v20, "line":Ljava/lang/String;
    iget-object v3, v10, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    new-instance v4, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    const/16 v16, 0x11

    int-to-long v5, v0

    move-object v15, v4

    move-wide/from16 v17, v5

    move/from16 v19, p3

    invoke-direct/range {v15 .. v20}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;-><init>(IJZLjava/lang/String;)V

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 578
    nop

    .end local v0    # "id":I
    .end local v20    # "line":Ljava/lang/String;
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_2

    goto :goto_0

    .line 568
    :catchall_0
    move-exception v0

    move-object v3, v0

    .end local v2    # "vvm":Landroid/database/Cursor;
    .end local v10    # "list":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .end local p1    # "linenum":Ljava/lang/String;
    .end local p2    # "syncType":Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;
    .end local p3    # "isGoforwardSync":Z
    :try_start_1
    throw v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 580
    .restart local v2    # "vvm":Landroid/database/Cursor;
    .restart local v10    # "list":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .restart local p1    # "linenum":Ljava/lang/String;
    .restart local p2    # "syncType":Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;
    .restart local p3    # "isGoforwardSync":Z
    :catchall_1
    move-exception v0

    move-object v4, v0

    invoke-static {v3, v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v4

    :cond_3
    :goto_0
    if-eqz v2, :cond_4

    invoke-static {v14, v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 581
    .end local v2    # "vvm":Landroid/database/Cursor;
    :cond_4
    iget-object v0, v10, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v0, v11, :cond_15

    .line 582
    iget-object v0, v10, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    new-instance v11, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    const/16 v3, 0x11

    const-wide/16 v4, 0x0

    move-object v2, v11

    move/from16 v6, p3

    move-object/from16 v7, p1

    invoke-direct/range {v2 .. v7}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;-><init>(IJZLjava/lang/String;)V

    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_6

    .line 586
    :cond_5
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->FAX:Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 587
    iget-object v0, v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mFaxScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/FaxScheduler;

    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/cmstore/syncschedulers/FaxScheduler;->queryToDeviceUnDownloadedFax(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 588
    .local v2, "fax":Landroid/database/Cursor;
    if-eqz v2, :cond_7

    :try_start_2
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 590
    :cond_6
    nop

    .line 591
    invoke-interface {v2, v13}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 590
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    .line 592
    .restart local v0    # "id":I
    nop

    .line 593
    invoke-interface {v2, v12}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    .line 592
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v20

    .line 594
    .restart local v20    # "line":Ljava/lang/String;
    iget-object v3, v10, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    new-instance v4, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    const/16 v16, 0x15

    int-to-long v5, v0

    move-object v15, v4

    move-wide/from16 v17, v5

    move/from16 v19, p3

    invoke-direct/range {v15 .. v20}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;-><init>(IJZLjava/lang/String;)V

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 597
    nop

    .end local v0    # "id":I
    .end local v20    # "line":Ljava/lang/String;
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-nez v0, :cond_6

    goto :goto_1

    .line 587
    :catchall_2
    move-exception v0

    move-object v3, v0

    .end local v2    # "fax":Landroid/database/Cursor;
    .end local v10    # "list":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .end local p1    # "linenum":Ljava/lang/String;
    .end local p2    # "syncType":Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;
    .end local p3    # "isGoforwardSync":Z
    :try_start_3
    throw v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 599
    .restart local v2    # "fax":Landroid/database/Cursor;
    .restart local v10    # "list":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .restart local p1    # "linenum":Ljava/lang/String;
    .restart local p2    # "syncType":Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;
    .restart local p3    # "isGoforwardSync":Z
    :catchall_3
    move-exception v0

    move-object v4, v0

    invoke-static {v3, v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v4

    :cond_7
    :goto_1
    if-eqz v2, :cond_8

    invoke-static {v14, v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 600
    .end local v2    # "fax":Landroid/database/Cursor;
    :cond_8
    iget-object v0, v10, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v0, v11, :cond_15

    .line 601
    iget-object v0, v10, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    new-instance v11, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    const/16 v3, 0x15

    const-wide/16 v4, 0x0

    move-object v2, v11

    move/from16 v6, p3

    move-object/from16 v7, p1

    invoke-direct/range {v2 .. v7}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;-><init>(IJZLjava/lang/String;)V

    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_6

    .line 605
    :cond_9
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->VM_GREETINGS:Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 606
    iget-object v0, v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mVVMScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;

    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;->queryToDeviceUnDownloadedGreeting(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 607
    .local v2, "grtcs":Landroid/database/Cursor;
    if-eqz v2, :cond_b

    :try_start_4
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 609
    :cond_a
    nop

    .line 610
    invoke-interface {v2, v13}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 609
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    .line 611
    .restart local v0    # "id":I
    nop

    .line 612
    invoke-interface {v2, v12}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    .line 611
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v20

    .line 613
    .restart local v20    # "line":Ljava/lang/String;
    iget-object v3, v10, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    new-instance v4, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    const/16 v16, 0x12

    int-to-long v5, v0

    move-object v15, v4

    move-wide/from16 v17, v5

    move/from16 v19, p3

    invoke-direct/range {v15 .. v20}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;-><init>(IJZLjava/lang/String;)V

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 616
    nop

    .end local v0    # "id":I
    .end local v20    # "line":Ljava/lang/String;
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    if-nez v0, :cond_a

    goto :goto_2

    .line 606
    :catchall_4
    move-exception v0

    move-object v3, v0

    .end local v2    # "grtcs":Landroid/database/Cursor;
    .end local v10    # "list":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .end local p1    # "linenum":Ljava/lang/String;
    .end local p2    # "syncType":Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;
    .end local p3    # "isGoforwardSync":Z
    :try_start_5
    throw v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    .line 618
    .restart local v2    # "grtcs":Landroid/database/Cursor;
    .restart local v10    # "list":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .restart local p1    # "linenum":Ljava/lang/String;
    .restart local p2    # "syncType":Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;
    .restart local p3    # "isGoforwardSync":Z
    :catchall_5
    move-exception v0

    move-object v4, v0

    invoke-static {v3, v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v4

    :cond_b
    :goto_2
    if-eqz v2, :cond_c

    invoke-static {v14, v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 619
    .end local v2    # "grtcs":Landroid/database/Cursor;
    :cond_c
    iget-object v0, v10, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v0, v11, :cond_15

    .line 620
    iget-object v0, v10, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    new-instance v11, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    const/16 v3, 0x12

    const-wide/16 v4, 0x0

    move-object v2, v11

    move/from16 v6, p3

    move-object/from16 v7, p1

    invoke-direct/range {v2 .. v7}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;-><init>(IJZLjava/lang/String;)V

    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_6

    .line 624
    :cond_d
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->CALLLOG:Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 625
    iget-object v0, v10, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    new-instance v11, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    const/16 v3, 0x10

    const-wide/16 v4, 0x0

    move-object v2, v11

    move/from16 v6, p3

    move-object/from16 v7, p1

    invoke-direct/range {v2 .. v7}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;-><init>(IJZLjava/lang/String;)V

    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_6

    .line 538
    :cond_e
    :goto_3
    iget-object v0, v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;->queryToDeviceUnDownloadedMms(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v15

    .line 539
    .local v15, "mms":Landroid/database/Cursor;
    if-eqz v15, :cond_10

    :try_start_6
    invoke-interface {v15}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 541
    :cond_f
    nop

    .line 542
    invoke-interface {v15, v13}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 541
    invoke-interface {v15, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    .line 543
    .restart local v0    # "id":I
    nop

    .line 544
    invoke-interface {v15, v12}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    .line 543
    invoke-interface {v15, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 545
    .local v6, "line":Ljava/lang/String;
    iget-object v2, v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    int-to-long v4, v0

    move-object v3, v10

    move/from16 v7, p3

    invoke-virtual/range {v2 .. v7}, Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;->addMmsPartDownloadList(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;JLjava/lang/String;Z)V

    .line 546
    .end local v0    # "id":I
    .end local v6    # "line":Ljava/lang/String;
    invoke-interface {v15}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    if-nez v0, :cond_f

    goto :goto_4

    .line 538
    :catchall_6
    move-exception v0

    move-object v2, v0

    .end local v10    # "list":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .end local v15    # "mms":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .end local p1    # "linenum":Ljava/lang/String;
    .end local p2    # "syncType":Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;
    .end local p3    # "isGoforwardSync":Z
    :try_start_7
    throw v2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_7

    .line 548
    .restart local v10    # "list":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .restart local v15    # "mms":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .restart local p1    # "linenum":Ljava/lang/String;
    .restart local p2    # "syncType":Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;
    .restart local p3    # "isGoforwardSync":Z
    :catchall_7
    move-exception v0

    move-object v3, v0

    invoke-static {v2, v15}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_10
    :goto_4
    if-eqz v15, :cond_11

    invoke-static {v14, v15}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 549
    .end local v15    # "mms":Landroid/database/Cursor;
    :cond_11
    iget-object v0, v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRcsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->queryToDeviceUnDownloadedRcs(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 550
    .local v2, "rcs":Landroid/database/Cursor;
    if-eqz v2, :cond_13

    :try_start_8
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 552
    :cond_12
    nop

    .line 553
    invoke-interface {v2, v13}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 552
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    .line 554
    .restart local v0    # "id":I
    nop

    .line 555
    invoke-interface {v2, v12}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    .line 554
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v20

    .line 556
    .restart local v20    # "line":Ljava/lang/String;
    iget-object v3, v10, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    new-instance v4, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    const/16 v16, 0x1

    int-to-long v5, v0

    move-object v15, v4

    move-wide/from16 v17, v5

    move/from16 v19, p3

    invoke-direct/range {v15 .. v20}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;-><init>(IJZLjava/lang/String;)V

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 559
    nop

    .end local v0    # "id":I
    .end local v20    # "line":Ljava/lang/String;
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_8

    if-nez v0, :cond_12

    goto :goto_5

    .line 549
    :catchall_8
    move-exception v0

    move-object v3, v0

    .end local v2    # "rcs":Landroid/database/Cursor;
    .end local v10    # "list":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .end local p1    # "linenum":Ljava/lang/String;
    .end local p2    # "syncType":Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;
    .end local p3    # "isGoforwardSync":Z
    :try_start_9
    throw v3
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_9

    .line 561
    .restart local v2    # "rcs":Landroid/database/Cursor;
    .restart local v10    # "list":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .restart local p1    # "linenum":Ljava/lang/String;
    .restart local p2    # "syncType":Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;
    .restart local p3    # "isGoforwardSync":Z
    :catchall_9
    move-exception v0

    move-object v4, v0

    invoke-static {v3, v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v4

    :cond_13
    :goto_5
    if-eqz v2, :cond_14

    invoke-static {v14, v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 562
    .end local v2    # "rcs":Landroid/database/Cursor;
    :cond_14
    iget-object v0, v10, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v0, v11, :cond_15

    .line 563
    iget-object v0, v10, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    new-instance v11, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    const/4 v3, 0x1

    const-wide/16 v4, 0x0

    move-object v2, v11

    move/from16 v6, p3

    move-object/from16 v7, p1

    invoke-direct/range {v2 .. v7}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;-><init>(IJZLjava/lang/String;)V

    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 629
    :cond_15
    :goto_6
    iget-object v0, v10, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_16

    .line 630
    iget-object v0, v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mDeviceDataChangeListener:Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;

    invoke-interface {v0, v10}, Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;->sendDeviceInitialSyncDownload(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    .line 632
    :cond_16
    return-void
.end method

.method private onServiceRestarted()V
    .locals 1

    .line 275
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mProvisionSuccess:Z

    .line 276
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->setBufferDBLoaded(Z)V

    .line 277
    return-void
.end method

.method private onUpLoadFailureHandling(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;)V
    .locals 3
    .param p1, "para"    # Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;

    .line 1377
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onUpLoadFailureHandling: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1378
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v0

    if-nez v0, :cond_0

    .line 1379
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v1, "invalid para"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1380
    return-void

    .line 1382
    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v0

    iget v0, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    const/16 v1, 0x15

    const/4 v2, 0x0

    if-ne v0, v1, :cond_1

    .line 1383
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mFaxScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/FaxScheduler;

    invoke-virtual {v0, p1, v2}, Lcom/sec/internal/ims/cmstore/syncschedulers/FaxScheduler;->handleSendFaxMessageResponse(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;Z)V

    goto :goto_0

    .line 1384
    :cond_1
    nop

    .line 1385
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v0

    iget v0, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    const/16 v1, 0x12

    if-eq v0, v1, :cond_2

    .line 1386
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v0

    iget v0, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    const/16 v1, 0x13

    if-eq v0, v1, :cond_2

    .line 1388
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v0

    iget v0, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    const/16 v1, 0x14

    if-ne v0, v1, :cond_3

    .line 1390
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mVVMScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;

    invoke-virtual {v0, p1, v2}, Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;->handleUpdateVVMResponse(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;Z)V

    .line 1392
    :cond_3
    :goto_0
    return-void
.end method

.method private onUpdateBufferDBBulkUpdateSuccess(Landroid/database/Cursor;Ljava/lang/String;)V
    .locals 19
    .param p1, "summaryCs"    # Landroid/database/Cursor;
    .param p2, "resurl"    # Ljava/lang/String;

    .line 1261
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    .line 1262
    const-string/jumbo v0, "syncaction"

    invoke-interface {v2, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 1261
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    .line 1263
    .local v4, "status":I
    nop

    .line 1264
    const-string v0, "messagetype"

    invoke-interface {v2, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 1263
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v11

    .line 1265
    .local v11, "type":I
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "onUpdateBufferDBBulkUpdateSuccess,  status: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " msgtype: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1267
    const-wide/16 v5, 0x0

    .line 1268
    .local v5, "bufferdbId":J
    const/4 v7, 0x0

    .line 1269
    .local v7, "line":Ljava/lang/String;
    const/4 v12, 0x0

    .line 1270
    .local v12, "para":Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;
    const/4 v0, 0x1

    const/4 v13, 0x0

    const-string v8, "linenum"

    const-string v9, "_bufferdbid"

    const-string v10, "inconsistency between buffer or duplicated nms event"

    if-eq v11, v0, :cond_12

    const/16 v0, 0x15

    if-eq v11, v0, :cond_e

    const/4 v0, 0x3

    if-eq v11, v0, :cond_a

    const/4 v0, 0x4

    if-eq v11, v0, :cond_6

    packed-switch v11, :pswitch_data_0

    .line 1371
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v8, "Type not handled"

    invoke-static {v0, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_b

    .line 1352
    :pswitch_0
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v8, "greeting: not handled"

    invoke-static {v0, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1353
    goto/16 :goto_b

    .line 1336
    :pswitch_1
    iget-object v0, v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mVVMScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;->queryVVMwithResUrl(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v15

    .line 1337
    .local v15, "cs":Landroid/database/Cursor;
    if-eqz v15, :cond_0

    :try_start_0
    invoke-interface {v15}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1338
    nop

    .line 1339
    invoke-interface {v15, v9}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 1338
    invoke-interface {v15, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    int-to-long v5, v0

    .line 1340
    nop

    .line 1341
    :try_start_1
    invoke-interface {v15, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 1340
    invoke-interface {v15, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 1342
    .end local v7    # "line":Ljava/lang/String;
    .local v10, "line":Ljava/lang/String;
    :try_start_2
    new-instance v0, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;

    invoke-direct {v0}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;-><init>()V

    new-instance v9, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    const/16 v16, 0x0

    move-wide/from16 v17, v5

    .end local v5    # "bufferdbId":J
    .local v17, "bufferdbId":J
    move-object v5, v9

    move v6, v11

    move-wide/from16 v7, v17

    move-object v14, v9

    move/from16 v9, v16

    :try_start_3
    invoke-direct/range {v5 .. v10}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;-><init>(IJZLjava/lang/String;)V

    .line 1343
    invoke-virtual {v0, v14}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;->setBufferDBChangeParam(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;

    move-result-object v0

    move-object v12, v0

    .line 1345
    iget-object v0, v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mVVMScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;

    invoke-virtual {v12}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;->build()Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;

    move-result-object v5

    invoke-virtual {v0, v5, v13}, Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;->onCloudUpdateFlagSuccess(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;Z)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    move-object v7, v10

    move-wide/from16 v5, v17

    goto :goto_0

    .line 1336
    :catchall_0
    move-exception v0

    move-object v5, v0

    goto :goto_1

    .end local v17    # "bufferdbId":J
    .restart local v5    # "bufferdbId":J
    :catchall_1
    move-exception v0

    move-wide/from16 v17, v5

    move-object v5, v0

    .end local v5    # "bufferdbId":J
    .restart local v17    # "bufferdbId":J
    goto :goto_1

    .end local v10    # "line":Ljava/lang/String;
    .end local v17    # "bufferdbId":J
    .restart local v5    # "bufferdbId":J
    .restart local v7    # "line":Ljava/lang/String;
    :catchall_2
    move-exception v0

    move-wide/from16 v17, v5

    move-object v5, v0

    move-object v10, v7

    .end local v5    # "bufferdbId":J
    .restart local v17    # "bufferdbId":J
    goto :goto_1

    .line 1347
    .end local v17    # "bufferdbId":J
    .restart local v5    # "bufferdbId":J
    :cond_0
    :try_start_4
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    invoke-static {v0, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 1349
    :goto_0
    if-eqz v15, :cond_1

    const/4 v0, 0x0

    invoke-static {v0, v15}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1350
    .end local v15    # "cs":Landroid/database/Cursor;
    :cond_1
    goto/16 :goto_b

    .line 1336
    .restart local v15    # "cs":Landroid/database/Cursor;
    :catchall_3
    move-exception v0

    move-wide/from16 v17, v5

    move-object v10, v7

    move-object v5, v0

    .end local v4    # "status":I
    .end local v5    # "bufferdbId":J
    .end local v7    # "line":Ljava/lang/String;
    .end local v11    # "type":I
    .end local v12    # "para":Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;
    .end local v15    # "cs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .end local p1    # "summaryCs":Landroid/database/Cursor;
    .end local p2    # "resurl":Ljava/lang/String;
    :goto_1
    :try_start_5
    throw v5
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 1349
    .restart local v4    # "status":I
    .restart local v10    # "line":Ljava/lang/String;
    .restart local v11    # "type":I
    .restart local v12    # "para":Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;
    .restart local v15    # "cs":Landroid/database/Cursor;
    .restart local v17    # "bufferdbId":J
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .restart local p1    # "summaryCs":Landroid/database/Cursor;
    .restart local p2    # "resurl":Ljava/lang/String;
    :catchall_4
    move-exception v0

    move-object v6, v0

    if-eqz v15, :cond_2

    invoke-static {v5, v15}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_2
    throw v6

    .line 1355
    .end local v10    # "line":Ljava/lang/String;
    .end local v15    # "cs":Landroid/database/Cursor;
    .end local v17    # "bufferdbId":J
    .restart local v5    # "bufferdbId":J
    .restart local v7    # "line":Ljava/lang/String;
    :pswitch_2
    iget-object v0, v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mCallLogScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->queryCallLogMessageBufferDBwithResUrl(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v14

    .line 1356
    .local v14, "cs":Landroid/database/Cursor;
    if-eqz v14, :cond_3

    :try_start_6
    invoke-interface {v14}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1357
    nop

    .line 1358
    invoke-interface {v14, v9}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 1357
    invoke-interface {v14, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_8

    int-to-long v5, v0

    .line 1359
    nop

    .line 1360
    :try_start_7
    invoke-interface {v14, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 1359
    invoke-interface {v14, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_7

    .line 1361
    .end local v7    # "line":Ljava/lang/String;
    .restart local v10    # "line":Ljava/lang/String;
    :try_start_8
    new-instance v0, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;

    invoke-direct {v0}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;-><init>()V

    new-instance v15, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    const/4 v9, 0x0

    move-wide/from16 v16, v5

    .end local v5    # "bufferdbId":J
    .local v16, "bufferdbId":J
    move-object v5, v15

    move v6, v11

    move-wide/from16 v7, v16

    :try_start_9
    invoke-direct/range {v5 .. v10}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;-><init>(IJZLjava/lang/String;)V

    .line 1362
    invoke-virtual {v0, v15}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;->setBufferDBChangeParam(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;

    move-result-object v0

    move-object v12, v0

    .line 1364
    iget-object v0, v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mCallLogScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;

    invoke-virtual {v12}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;->build()Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;

    move-result-object v5

    invoke-virtual {v0, v5, v13}, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->onCloudUpdateFlagSuccess(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;Z)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    move-object v7, v10

    move-wide/from16 v5, v16

    goto :goto_2

    .line 1355
    :catchall_5
    move-exception v0

    move-object v5, v0

    goto :goto_3

    .end local v16    # "bufferdbId":J
    .restart local v5    # "bufferdbId":J
    :catchall_6
    move-exception v0

    move-wide/from16 v16, v5

    move-object v5, v0

    .end local v5    # "bufferdbId":J
    .restart local v16    # "bufferdbId":J
    goto :goto_3

    .end local v10    # "line":Ljava/lang/String;
    .end local v16    # "bufferdbId":J
    .restart local v5    # "bufferdbId":J
    .restart local v7    # "line":Ljava/lang/String;
    :catchall_7
    move-exception v0

    move-wide/from16 v16, v5

    move-object v5, v0

    move-object v10, v7

    .end local v5    # "bufferdbId":J
    .restart local v16    # "bufferdbId":J
    goto :goto_3

    .line 1366
    .end local v16    # "bufferdbId":J
    .restart local v5    # "bufferdbId":J
    :cond_3
    :try_start_a
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    invoke-static {v0, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_8

    .line 1368
    :goto_2
    if-eqz v14, :cond_4

    const/4 v0, 0x0

    invoke-static {v0, v14}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1369
    .end local v14    # "cs":Landroid/database/Cursor;
    :cond_4
    goto/16 :goto_b

    .line 1355
    .restart local v14    # "cs":Landroid/database/Cursor;
    :catchall_8
    move-exception v0

    move-wide/from16 v16, v5

    move-object v10, v7

    move-object v5, v0

    .end local v4    # "status":I
    .end local v5    # "bufferdbId":J
    .end local v7    # "line":Ljava/lang/String;
    .end local v11    # "type":I
    .end local v12    # "para":Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;
    .end local v14    # "cs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .end local p1    # "summaryCs":Landroid/database/Cursor;
    .end local p2    # "resurl":Ljava/lang/String;
    :goto_3
    :try_start_b
    throw v5
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_9

    .line 1368
    .restart local v4    # "status":I
    .restart local v10    # "line":Ljava/lang/String;
    .restart local v11    # "type":I
    .restart local v12    # "para":Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;
    .restart local v14    # "cs":Landroid/database/Cursor;
    .restart local v16    # "bufferdbId":J
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .restart local p1    # "summaryCs":Landroid/database/Cursor;
    .restart local p2    # "resurl":Ljava/lang/String;
    :catchall_9
    move-exception v0

    move-object v6, v0

    if-eqz v14, :cond_5

    invoke-static {v5, v14}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_5
    throw v6

    .line 1288
    .end local v10    # "line":Ljava/lang/String;
    .end local v14    # "cs":Landroid/database/Cursor;
    .end local v16    # "bufferdbId":J
    .restart local v5    # "bufferdbId":J
    .restart local v7    # "line":Ljava/lang/String;
    :cond_6
    iget-object v0, v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;->queryMMSBufferDBwithResUrl(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v14

    .line 1289
    .restart local v14    # "cs":Landroid/database/Cursor;
    if-eqz v14, :cond_7

    :try_start_c
    invoke-interface {v14}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 1290
    nop

    .line 1291
    invoke-interface {v14, v9}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 1290
    invoke-interface {v14, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_d

    int-to-long v5, v0

    .line 1292
    nop

    .line 1293
    :try_start_d
    invoke-interface {v14, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 1292
    invoke-interface {v14, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_c

    .line 1294
    .end local v7    # "line":Ljava/lang/String;
    .restart local v10    # "line":Ljava/lang/String;
    :try_start_e
    new-instance v0, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;

    invoke-direct {v0}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;-><init>()V

    new-instance v15, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_b

    const/4 v9, 0x0

    move-wide/from16 v16, v5

    .end local v5    # "bufferdbId":J
    .restart local v16    # "bufferdbId":J
    move-object v5, v15

    move v6, v11

    move-wide/from16 v7, v16

    :try_start_f
    invoke-direct/range {v5 .. v10}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;-><init>(IJZLjava/lang/String;)V

    .line 1295
    invoke-virtual {v0, v15}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;->setBufferDBChangeParam(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;

    move-result-object v0

    move-object v12, v0

    .line 1297
    iget-object v0, v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    invoke-virtual {v12}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;->build()Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;

    move-result-object v5

    invoke-virtual {v0, v5, v13}, Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;->onCloudUpdateFlagSuccess(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;Z)V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_a

    move-object v7, v10

    move-wide/from16 v5, v16

    goto :goto_4

    .line 1288
    :catchall_a
    move-exception v0

    move-object v5, v0

    goto :goto_5

    .end local v16    # "bufferdbId":J
    .restart local v5    # "bufferdbId":J
    :catchall_b
    move-exception v0

    move-wide/from16 v16, v5

    move-object v5, v0

    .end local v5    # "bufferdbId":J
    .restart local v16    # "bufferdbId":J
    goto :goto_5

    .end local v10    # "line":Ljava/lang/String;
    .end local v16    # "bufferdbId":J
    .restart local v5    # "bufferdbId":J
    .restart local v7    # "line":Ljava/lang/String;
    :catchall_c
    move-exception v0

    move-wide/from16 v16, v5

    move-object v5, v0

    move-object v10, v7

    .end local v5    # "bufferdbId":J
    .restart local v16    # "bufferdbId":J
    goto :goto_5

    .line 1299
    .end local v16    # "bufferdbId":J
    .restart local v5    # "bufferdbId":J
    :cond_7
    :try_start_10
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    invoke-static {v0, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_d

    .line 1301
    :goto_4
    if-eqz v14, :cond_8

    const/4 v0, 0x0

    invoke-static {v0, v14}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1302
    .end local v14    # "cs":Landroid/database/Cursor;
    :cond_8
    goto/16 :goto_b

    .line 1288
    .restart local v14    # "cs":Landroid/database/Cursor;
    :catchall_d
    move-exception v0

    move-wide/from16 v16, v5

    move-object v10, v7

    move-object v5, v0

    .end local v4    # "status":I
    .end local v5    # "bufferdbId":J
    .end local v7    # "line":Ljava/lang/String;
    .end local v11    # "type":I
    .end local v12    # "para":Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;
    .end local v14    # "cs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .end local p1    # "summaryCs":Landroid/database/Cursor;
    .end local p2    # "resurl":Ljava/lang/String;
    :goto_5
    :try_start_11
    throw v5
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_e

    .line 1301
    .restart local v4    # "status":I
    .restart local v10    # "line":Ljava/lang/String;
    .restart local v11    # "type":I
    .restart local v12    # "para":Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;
    .restart local v14    # "cs":Landroid/database/Cursor;
    .restart local v16    # "bufferdbId":J
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .restart local p1    # "summaryCs":Landroid/database/Cursor;
    .restart local p2    # "resurl":Ljava/lang/String;
    :catchall_e
    move-exception v0

    move-object v6, v0

    if-eqz v14, :cond_9

    invoke-static {v5, v14}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_9
    throw v6

    .line 1272
    .end local v10    # "line":Ljava/lang/String;
    .end local v14    # "cs":Landroid/database/Cursor;
    .end local v16    # "bufferdbId":J
    .restart local v5    # "bufferdbId":J
    .restart local v7    # "line":Ljava/lang/String;
    :cond_a
    iget-object v0, v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->querySMSBufferDBwithResUrl(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v14

    .line 1273
    .restart local v14    # "cs":Landroid/database/Cursor;
    if-eqz v14, :cond_b

    :try_start_12
    invoke-interface {v14}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 1274
    nop

    .line 1275
    invoke-interface {v14, v9}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 1274
    invoke-interface {v14, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_12

    int-to-long v5, v0

    .line 1276
    nop

    .line 1277
    :try_start_13
    invoke-interface {v14, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 1276
    invoke-interface {v14, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_11

    .line 1278
    .end local v7    # "line":Ljava/lang/String;
    .restart local v10    # "line":Ljava/lang/String;
    :try_start_14
    new-instance v0, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;

    invoke-direct {v0}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;-><init>()V

    new-instance v15, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_10

    const/4 v9, 0x0

    move-wide/from16 v16, v5

    .end local v5    # "bufferdbId":J
    .restart local v16    # "bufferdbId":J
    move-object v5, v15

    move v6, v11

    move-wide/from16 v7, v16

    :try_start_15
    invoke-direct/range {v5 .. v10}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;-><init>(IJZLjava/lang/String;)V

    .line 1279
    invoke-virtual {v0, v15}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;->setBufferDBChangeParam(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;

    move-result-object v0

    move-object v12, v0

    .line 1281
    iget-object v0, v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    invoke-virtual {v12}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;->build()Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;

    move-result-object v5

    invoke-virtual {v0, v5, v13}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->onCloudUpdateFlagSuccess(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;Z)V
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_f

    move-object v7, v10

    move-wide/from16 v5, v16

    goto :goto_6

    .line 1272
    :catchall_f
    move-exception v0

    move-object v5, v0

    goto :goto_7

    .end local v16    # "bufferdbId":J
    .restart local v5    # "bufferdbId":J
    :catchall_10
    move-exception v0

    move-wide/from16 v16, v5

    move-object v5, v0

    .end local v5    # "bufferdbId":J
    .restart local v16    # "bufferdbId":J
    goto :goto_7

    .end local v10    # "line":Ljava/lang/String;
    .end local v16    # "bufferdbId":J
    .restart local v5    # "bufferdbId":J
    .restart local v7    # "line":Ljava/lang/String;
    :catchall_11
    move-exception v0

    move-wide/from16 v16, v5

    move-object v5, v0

    move-object v10, v7

    .end local v5    # "bufferdbId":J
    .restart local v16    # "bufferdbId":J
    goto :goto_7

    .line 1283
    .end local v16    # "bufferdbId":J
    .restart local v5    # "bufferdbId":J
    :cond_b
    :try_start_16
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    invoke-static {v0, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_12

    .line 1285
    :goto_6
    if-eqz v14, :cond_c

    const/4 v0, 0x0

    invoke-static {v0, v14}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1286
    .end local v14    # "cs":Landroid/database/Cursor;
    :cond_c
    goto/16 :goto_b

    .line 1272
    .restart local v14    # "cs":Landroid/database/Cursor;
    :catchall_12
    move-exception v0

    move-wide/from16 v16, v5

    move-object v10, v7

    move-object v5, v0

    .end local v4    # "status":I
    .end local v5    # "bufferdbId":J
    .end local v7    # "line":Ljava/lang/String;
    .end local v11    # "type":I
    .end local v12    # "para":Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;
    .end local v14    # "cs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .end local p1    # "summaryCs":Landroid/database/Cursor;
    .end local p2    # "resurl":Ljava/lang/String;
    :goto_7
    :try_start_17
    throw v5
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_13

    .line 1285
    .restart local v4    # "status":I
    .restart local v10    # "line":Ljava/lang/String;
    .restart local v11    # "type":I
    .restart local v12    # "para":Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;
    .restart local v14    # "cs":Landroid/database/Cursor;
    .restart local v16    # "bufferdbId":J
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .restart local p1    # "summaryCs":Landroid/database/Cursor;
    .restart local p2    # "resurl":Ljava/lang/String;
    :catchall_13
    move-exception v0

    move-object v6, v0

    if-eqz v14, :cond_d

    invoke-static {v5, v14}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_d
    throw v6

    .line 1320
    .end local v10    # "line":Ljava/lang/String;
    .end local v14    # "cs":Landroid/database/Cursor;
    .end local v16    # "bufferdbId":J
    .restart local v5    # "bufferdbId":J
    .restart local v7    # "line":Ljava/lang/String;
    :cond_e
    iget-object v0, v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mFaxScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/FaxScheduler;

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/FaxScheduler;->queryFaxMessageBufferDBwithResUrl(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v14

    .line 1321
    .restart local v14    # "cs":Landroid/database/Cursor;
    if-eqz v14, :cond_f

    :try_start_18
    invoke-interface {v14}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 1322
    nop

    .line 1323
    invoke-interface {v14, v9}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 1322
    invoke-interface {v14, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_17

    int-to-long v5, v0

    .line 1324
    nop

    .line 1325
    :try_start_19
    invoke-interface {v14, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 1324
    invoke-interface {v14, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_16

    .line 1326
    .end local v7    # "line":Ljava/lang/String;
    .restart local v10    # "line":Ljava/lang/String;
    :try_start_1a
    new-instance v0, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;

    invoke-direct {v0}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;-><init>()V

    new-instance v15, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_15

    const/4 v9, 0x0

    move-wide/from16 v16, v5

    .end local v5    # "bufferdbId":J
    .restart local v16    # "bufferdbId":J
    move-object v5, v15

    move v6, v11

    move-wide/from16 v7, v16

    :try_start_1b
    invoke-direct/range {v5 .. v10}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;-><init>(IJZLjava/lang/String;)V

    .line 1327
    invoke-virtual {v0, v15}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;->setBufferDBChangeParam(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;

    move-result-object v0

    move-object v12, v0

    .line 1329
    iget-object v0, v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mFaxScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/FaxScheduler;

    invoke-virtual {v12}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;->build()Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;

    move-result-object v5

    invoke-virtual {v0, v5, v13}, Lcom/sec/internal/ims/cmstore/syncschedulers/FaxScheduler;->onCloudUpdateFlagSuccess(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;Z)V
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_14

    move-object v7, v10

    move-wide/from16 v5, v16

    goto :goto_8

    .line 1320
    :catchall_14
    move-exception v0

    move-object v5, v0

    goto :goto_9

    .end local v16    # "bufferdbId":J
    .restart local v5    # "bufferdbId":J
    :catchall_15
    move-exception v0

    move-wide/from16 v16, v5

    move-object v5, v0

    .end local v5    # "bufferdbId":J
    .restart local v16    # "bufferdbId":J
    goto :goto_9

    .end local v10    # "line":Ljava/lang/String;
    .end local v16    # "bufferdbId":J
    .restart local v5    # "bufferdbId":J
    .restart local v7    # "line":Ljava/lang/String;
    :catchall_16
    move-exception v0

    move-wide/from16 v16, v5

    move-object v5, v0

    move-object v10, v7

    .end local v5    # "bufferdbId":J
    .restart local v16    # "bufferdbId":J
    goto :goto_9

    .line 1331
    .end local v16    # "bufferdbId":J
    .restart local v5    # "bufferdbId":J
    :cond_f
    :try_start_1c
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    invoke-static {v0, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_17

    .line 1333
    :goto_8
    if-eqz v14, :cond_10

    const/4 v0, 0x0

    invoke-static {v0, v14}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1334
    .end local v14    # "cs":Landroid/database/Cursor;
    :cond_10
    goto/16 :goto_b

    .line 1320
    .restart local v14    # "cs":Landroid/database/Cursor;
    :catchall_17
    move-exception v0

    move-wide/from16 v16, v5

    move-object v10, v7

    move-object v5, v0

    .end local v4    # "status":I
    .end local v5    # "bufferdbId":J
    .end local v7    # "line":Ljava/lang/String;
    .end local v11    # "type":I
    .end local v12    # "para":Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;
    .end local v14    # "cs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .end local p1    # "summaryCs":Landroid/database/Cursor;
    .end local p2    # "resurl":Ljava/lang/String;
    :goto_9
    :try_start_1d
    throw v5
    :try_end_1d
    .catchall {:try_start_1d .. :try_end_1d} :catchall_18

    .line 1333
    .restart local v4    # "status":I
    .restart local v10    # "line":Ljava/lang/String;
    .restart local v11    # "type":I
    .restart local v12    # "para":Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;
    .restart local v14    # "cs":Landroid/database/Cursor;
    .restart local v16    # "bufferdbId":J
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .restart local p1    # "summaryCs":Landroid/database/Cursor;
    .restart local p2    # "resurl":Ljava/lang/String;
    :catchall_18
    move-exception v0

    move-object v6, v0

    if-eqz v14, :cond_11

    invoke-static {v5, v14}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_11
    throw v6

    .line 1304
    .end local v10    # "line":Ljava/lang/String;
    .end local v14    # "cs":Landroid/database/Cursor;
    .end local v16    # "bufferdbId":J
    .restart local v5    # "bufferdbId":J
    .restart local v7    # "line":Ljava/lang/String;
    :cond_12
    iget-object v0, v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRcsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->queryRCSBufferDBwithResUrl(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v14

    .line 1305
    .restart local v14    # "cs":Landroid/database/Cursor;
    if-eqz v14, :cond_13

    :try_start_1e
    invoke-interface {v14}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 1306
    nop

    .line 1307
    invoke-interface {v14, v9}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 1306
    invoke-interface {v14, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_1c

    int-to-long v5, v0

    .line 1308
    nop

    .line 1309
    :try_start_1f
    invoke-interface {v14, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 1308
    invoke-interface {v14, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10
    :try_end_1f
    .catchall {:try_start_1f .. :try_end_1f} :catchall_1b

    .line 1310
    .end local v7    # "line":Ljava/lang/String;
    .restart local v10    # "line":Ljava/lang/String;
    :try_start_20
    new-instance v0, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;

    invoke-direct {v0}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;-><init>()V

    new-instance v15, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :try_end_20
    .catchall {:try_start_20 .. :try_end_20} :catchall_1a

    const/4 v9, 0x0

    move-wide/from16 v16, v5

    .end local v5    # "bufferdbId":J
    .restart local v16    # "bufferdbId":J
    move-object v5, v15

    move v6, v11

    move-wide/from16 v7, v16

    :try_start_21
    invoke-direct/range {v5 .. v10}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;-><init>(IJZLjava/lang/String;)V

    .line 1311
    invoke-virtual {v0, v15}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;->setBufferDBChangeParam(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;

    move-result-object v0

    move-object v12, v0

    .line 1313
    iget-object v0, v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRcsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

    invoke-virtual {v12}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;->build()Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;

    move-result-object v5

    invoke-virtual {v0, v5, v13}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->onCloudUpdateFlagSuccess(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;Z)V
    :try_end_21
    .catchall {:try_start_21 .. :try_end_21} :catchall_19

    move-object v7, v10

    move-wide/from16 v5, v16

    goto :goto_a

    .line 1304
    :catchall_19
    move-exception v0

    move-object v5, v0

    goto :goto_c

    .end local v16    # "bufferdbId":J
    .restart local v5    # "bufferdbId":J
    :catchall_1a
    move-exception v0

    move-wide/from16 v16, v5

    move-object v5, v0

    .end local v5    # "bufferdbId":J
    .restart local v16    # "bufferdbId":J
    goto :goto_c

    .end local v10    # "line":Ljava/lang/String;
    .end local v16    # "bufferdbId":J
    .restart local v5    # "bufferdbId":J
    .restart local v7    # "line":Ljava/lang/String;
    :catchall_1b
    move-exception v0

    move-wide/from16 v16, v5

    move-object v5, v0

    move-object v10, v7

    .end local v5    # "bufferdbId":J
    .restart local v16    # "bufferdbId":J
    goto :goto_c

    .line 1315
    .end local v16    # "bufferdbId":J
    .restart local v5    # "bufferdbId":J
    :cond_13
    :try_start_22
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    invoke-static {v0, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_22
    .catchall {:try_start_22 .. :try_end_22} :catchall_1c

    .line 1317
    :goto_a
    if-eqz v14, :cond_14

    const/4 v0, 0x0

    invoke-static {v0, v14}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1318
    .end local v14    # "cs":Landroid/database/Cursor;
    :cond_14
    nop

    .line 1374
    :goto_b
    return-void

    .line 1304
    .restart local v14    # "cs":Landroid/database/Cursor;
    :catchall_1c
    move-exception v0

    move-wide/from16 v16, v5

    move-object v10, v7

    move-object v5, v0

    .end local v4    # "status":I
    .end local v5    # "bufferdbId":J
    .end local v7    # "line":Ljava/lang/String;
    .end local v11    # "type":I
    .end local v12    # "para":Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;
    .end local v14    # "cs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .end local p1    # "summaryCs":Landroid/database/Cursor;
    .end local p2    # "resurl":Ljava/lang/String;
    :goto_c
    :try_start_23
    throw v5
    :try_end_23
    .catchall {:try_start_23 .. :try_end_23} :catchall_1d

    .line 1317
    .restart local v4    # "status":I
    .restart local v10    # "line":Ljava/lang/String;
    .restart local v11    # "type":I
    .restart local v12    # "para":Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;
    .restart local v14    # "cs":Landroid/database/Cursor;
    .restart local v16    # "bufferdbId":J
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .restart local p1    # "summaryCs":Landroid/database/Cursor;
    .restart local p2    # "resurl":Ljava/lang/String;
    :catchall_1d
    move-exception v0

    move-object v6, v0

    if-eqz v14, :cond_15

    invoke-static {v5, v14}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_15
    throw v6

    :pswitch_data_0
    .packed-switch 0x10
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private onUpdateFromCloud(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;)V
    .locals 3
    .param p1, "para"    # Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;

    .line 1075
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onUpdateFromCloud: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1076
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getActionType()Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$ActionType;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 1080
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler$1;->$SwitchMap$com$sec$internal$ims$cmstore$params$ParamOMAresponseforBufDB$ActionType:[I

    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getActionType()Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$ActionType;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$ActionType;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    .line 1160
    :pswitch_0
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->onBulkCreationComplete(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;)V

    .line 1161
    goto/16 :goto_0

    .line 1157
    :pswitch_1
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->onBulkFlagUpdateComplete(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;)V

    .line 1158
    goto/16 :goto_0

    .line 1154
    :pswitch_2
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mVVMScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;->handleVvmProfileDownloaded(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;)V

    .line 1155
    goto/16 :goto_0

    .line 1151
    :pswitch_3
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "read flag update fail: "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1152
    goto/16 :goto_0

    .line 1148
    :pswitch_4
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->onCloudDeleteObjectFailed(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;)V

    .line 1149
    goto/16 :goto_0

    .line 1145
    :pswitch_5
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->onUpLoadFailureHandling(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;)V

    .line 1146
    goto/16 :goto_0

    .line 1142
    :pswitch_6
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->onDownloadFailure(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;)V

    .line 1143
    goto/16 :goto_0

    .line 1139
    :pswitch_7
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->onCloudNotificationReceivedUnknownType(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;)V

    .line 1140
    goto :goto_0

    .line 1136
    :pswitch_8
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->onCloudUpdateFlagSuccess(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;)V

    .line 1137
    goto :goto_0

    .line 1133
    :pswitch_9
    goto :goto_0

    .line 1130
    :pswitch_a
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->onMailBoxReset()V

    .line 1131
    goto :goto_0

    .line 1128
    :pswitch_b
    goto :goto_0

    .line 1124
    :pswitch_c
    invoke-direct {p0, p1, v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->handleDownloadedAllPayloads(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;Z)V

    .line 1125
    goto :goto_0

    .line 1121
    :pswitch_d
    invoke-direct {p0, p1, v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->handleDownloadedPayload(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;Z)V

    .line 1122
    goto :goto_0

    .line 1118
    :pswitch_e
    invoke-direct {p0, p1, v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->onCloudNormalSyncObjectDownload(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;Z)V

    .line 1119
    goto :goto_0

    .line 1115
    :pswitch_f
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mBufferDBChangeNetAPI:Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;

    iget-object v0, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 1116
    goto :goto_0

    .line 1111
    :pswitch_10
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->onCloudUploadSuccess(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;)V

    .line 1112
    goto :goto_0

    .line 1108
    :pswitch_11
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getLine()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getSyncMsgType()Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    move-result-object v1

    invoke-direct {p0, v0, v1, v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->notifyNetAPIUploadMessages(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;Z)V

    .line 1109
    goto :goto_0

    .line 1105
    :pswitch_12
    invoke-direct {p0, p1, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->handleDownloadedAllPayloads(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;Z)V

    .line 1106
    goto :goto_0

    .line 1102
    :pswitch_13
    invoke-direct {p0, p1, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->handleDownloadedPayload(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;Z)V

    .line 1103
    goto :goto_0

    .line 1094
    :pswitch_14
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v1, "ONE_MESSAGE_DOWNLOAD: we dont use it now for initial sync"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1100
    goto :goto_0

    .line 1091
    :pswitch_15
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getLine()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getSyncMsgType()Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    move-result-object v1

    invoke-direct {p0, v2, v0, v1, p1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->onInitialSyncComplete(ZLjava/lang/String;Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;)V

    .line 1092
    goto :goto_0

    .line 1089
    :pswitch_16
    goto :goto_0

    .line 1086
    :pswitch_17
    invoke-direct {p0, p1, v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->handleSearchObject(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;Z)V

    .line 1087
    goto :goto_0

    .line 1082
    :pswitch_18
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getLine()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getSyncMsgType()Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    move-result-object v2

    invoke-direct {p0, v1, v0, v2, p1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->onInitialSyncComplete(ZLjava/lang/String;Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;)V

    .line 1083
    nop

    .line 1165
    :goto_0
    return-void

    .line 1077
    :cond_1
    :goto_1
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v1, "null pointer, ignore such response"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1078
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_18
        :pswitch_17
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_8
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

.method private onUpdateFromDeviceLegacy()V
    .locals 2

    .line 730
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "onUpdateFromDeviceLegacy (Deprecated function): "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 740
    return-void
.end method

.method private onUpdateFromDeviceMsgAppFetch(Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;)V
    .locals 2
    .param p1, "para"    # Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;

    .line 743
    iget v0, p1, Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;->mTableindex:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/16 v1, 0xe

    if-eq v0, v1, :cond_2

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    const/16 v1, 0xb

    if-eq v0, v1, :cond_2

    const/16 v1, 0xc

    if-eq v0, v1, :cond_2

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 757
    :pswitch_0
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mFaxScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/FaxScheduler;

    iget-boolean v1, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mIsGoforwardSync:Z

    invoke-virtual {v0, p1, v1}, Lcom/sec/internal/ims/cmstore/syncschedulers/FaxScheduler;->onUpdateFromDeviceMsgAppFetch(Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;Z)V

    .line 758
    goto :goto_0

    .line 763
    :pswitch_1
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mVVMScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;

    iget-boolean v1, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mIsGoforwardSync:Z

    invoke-virtual {v0, p1, v1}, Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;->onUpdateFromDeviceMsgAppFetch(Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;Z)V

    .line 764
    goto :goto_0

    .line 766
    :pswitch_2
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mCallLogScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;

    iget-boolean v1, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mIsGoforwardSync:Z

    invoke-virtual {v0, p1, v1}, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->onUpdateFromDeviceMsgAppFetch(Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;Z)V

    .line 767
    goto :goto_0

    .line 748
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    iget-boolean v1, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mIsGoforwardSync:Z

    invoke-virtual {v0, p1, v1}, Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;->onUpdateFromDeviceMsgAppFetch(Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;Z)V

    .line 749
    goto :goto_0

    .line 745
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    iget-boolean v1, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mIsGoforwardSync:Z

    invoke-virtual {v0, p1, v1}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->onUpdateFromDeviceMsgAppFetch(Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;Z)V

    .line 746
    goto :goto_0

    .line 754
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRcsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

    iget-boolean v1, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mIsGoforwardSync:Z

    invoke-virtual {v0, p1, v1}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->onUpdateFromDeviceMsgAppFetch(Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;Z)V

    .line 755
    nop

    .line 771
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x10
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private onUpdateFromDeviceMsgAppFetchFailed(Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;)V
    .locals 3
    .param p1, "para"    # Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;

    .line 774
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onUpdateFromDeviceMsgAppFetchFailed "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 775
    iget v0, p1, Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;->mTableindex:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/16 v1, 0xe

    if-eq v0, v1, :cond_2

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    const/16 v1, 0xb

    if-eq v0, v1, :cond_2

    const/16 v1, 0xc

    if-eq v0, v1, :cond_2

    goto :goto_0

    .line 780
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;->onUpdateFromDeviceMsgAppFetchFailed(Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;)V

    .line 781
    goto :goto_0

    .line 777
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->onUpdateFromDeviceMsgAppFetchFailed(Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;)V

    .line 778
    goto :goto_0

    .line 786
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRcsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->onUpdateFromDeviceMsgAppFetchFailed(Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;)V

    .line 787
    nop

    .line 791
    :goto_0
    return-void
.end method

.method private onWorkingStatusChanged(Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;)V
    .locals 3
    .param p1, "status"    # Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;

    .line 454
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onWorkingStatusChanged: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 455
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler$1;->$SwitchMap$com$sec$internal$ims$cmstore$interfaces$IWorkingStatusProvisionListener$WorkingStatus:[I

    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 476
    :pswitch_0
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->onMailBoxReset()V

    .line 477
    goto :goto_0

    .line 473
    :pswitch_1
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->cleanAllBufferDB()V

    .line 474
    goto :goto_0

    .line 470
    :pswitch_2
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->restartService()V

    .line 471
    goto :goto_0

    .line 467
    :pswitch_3
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->handleDftMsgAppChangedToNative()V

    .line 468
    goto :goto_0

    .line 465
    :pswitch_4
    goto :goto_0

    .line 462
    :pswitch_5
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->onSendCloudUnSyncedUpdate()V

    .line 463
    goto :goto_0

    .line 460
    :pswitch_6
    goto :goto_0

    .line 457
    :pswitch_7
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->handleProvisionSuccess()V

    .line 458
    nop

    .line 481
    :goto_0
    return-void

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

.method private processParamAppJsonList(Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;)V
    .locals 6
    .param p1, "list"    # Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;

    .line 2342
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "processParamAppJsonList: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 2343
    if-eqz p1, :cond_6

    iget-object v0, p1, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;->mOperationList:Ljava/util/ArrayList;

    if-eqz v0, :cond_6

    iget-object v0, p1, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;->mOperationList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    goto :goto_2

    .line 2346
    :cond_0
    new-instance v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;

    invoke-direct {v0}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;-><init>()V

    .line 2347
    .local v0, "changelist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    iget-object v2, p1, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;->mOperationList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;

    .line 2348
    .local v3, "param":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;
    iget v4, v3, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;->mDataContractType:I

    if-eq v4, v1, :cond_3

    const/4 v5, 0x3

    if-eq v4, v5, :cond_2

    const/4 v5, 0x4

    if-eq v4, v5, :cond_1

    packed-switch v4, :pswitch_data_0

    goto :goto_1

    .line 2362
    :pswitch_0
    iget-object v4, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mFaxScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/FaxScheduler;

    invoke-virtual {v4, v3, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/FaxScheduler;->onAppOperationReceived(Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    .line 2363
    goto :goto_1

    .line 2368
    :pswitch_1
    iget-object v4, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mVVMScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;

    invoke-virtual {v4, v3, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;->onAppOperationReceived(Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    .line 2369
    goto :goto_1

    .line 2359
    :pswitch_2
    iget-object v4, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mCallLogScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;

    invoke-virtual {v4, v3, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->onAppOperationReceived(Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    .line 2360
    goto :goto_1

    .line 2350
    :cond_1
    iget-object v4, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    invoke-virtual {v4, v3, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;->onAppOperationReceived(Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    .line 2351
    goto :goto_1

    .line 2353
    :cond_2
    iget-object v4, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    invoke-virtual {v4, v3, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->onAppOperationReceived(Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    .line 2354
    goto :goto_1

    .line 2356
    :cond_3
    iget-object v4, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRcsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

    invoke-virtual {v4, v3, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->onAppOperationReceived(Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    .line 2357
    nop

    .line 2373
    .end local v3    # "param":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;
    :goto_1
    goto :goto_0

    .line 2374
    :cond_4
    iget-object v1, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_5

    .line 2375
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mDeviceDataChangeListener:Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;

    invoke-interface {v1, v0}, Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;->sendDeviceUpdate(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    .line 2377
    :cond_5
    return-void

    .line 2344
    .end local v0    # "changelist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    :cond_6
    :goto_2
    return-void

    :pswitch_data_0
    .packed-switch 0x10
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private processWipeOutList(Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;)V
    .locals 7
    .param p1, "list"    # Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;

    .line 2314
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "processWipeOutList: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 2315
    if-eqz p1, :cond_5

    iget-object v0, p1, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;->mOperationList:Ljava/util/ArrayList;

    if-eqz v0, :cond_5

    iget-object v0, p1, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;->mOperationList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    goto/16 :goto_2

    .line 2318
    :cond_0
    iget-object v0, p1, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;->mOperationList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;

    .line 2319
    .local v2, "item":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;
    iget-object v3, v2, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;->mLine:Ljava/lang/String;

    .line 2320
    .local v3, "line":Ljava/lang/String;
    iget-object v4, p1, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;->mOperationList:Ljava/util/ArrayList;

    .line 2321
    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;

    iget-object v4, v4, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;->mDataType:Ljava/lang/String;

    const-string v6, "MSG_ALL"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 2322
    iget-object v4, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    const/4 v5, 0x3

    invoke-virtual {v4, v5, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->wipeOutData(ILjava/lang/String;)V

    .line 2323
    iget-object v4, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    const/4 v5, 0x4

    invoke-virtual {v4, v5, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;->wipeOutData(ILjava/lang/String;)V

    .line 2324
    iget-object v4, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRcsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

    invoke-virtual {v4, v1, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->wipeOutData(ILjava/lang/String;)V

    .line 2325
    iget-object v4, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mFaxScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/FaxScheduler;

    const/16 v5, 0x15

    invoke-virtual {v4, v5, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/FaxScheduler;->wipeOutData(ILjava/lang/String;)V

    goto :goto_1

    .line 2326
    :cond_1
    iget-object v4, p1, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;->mOperationList:Ljava/util/ArrayList;

    .line 2327
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;

    iget-object v4, v4, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;->mDataType:Ljava/lang/String;

    const-string v6, "CALLLOGDATA"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 2328
    iget-object v4, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mCallLogScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;

    const/16 v5, 0x10

    invoke-virtual {v4, v5, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->wipeOutData(ILjava/lang/String;)V

    goto :goto_1

    .line 2329
    :cond_2
    iget-object v4, p1, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;->mOperationList:Ljava/util/ArrayList;

    .line 2330
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;

    iget-object v4, v4, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;->mDataType:Ljava/lang/String;

    const-string v5, "VVMDATA"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 2331
    iget-object v4, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mVVMScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;

    const/16 v5, 0x11

    invoke-virtual {v4, v5, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;->wipeOutData(ILjava/lang/String;)V

    .line 2332
    iget-object v4, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mVVMScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;

    const/16 v5, 0x12

    invoke-virtual {v4, v5, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;->wipeOutData(ILjava/lang/String;)V

    .line 2333
    iget-object v4, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mVVMScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;

    const/16 v5, 0x13

    invoke-virtual {v4, v5, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;->wipeOutData(ILjava/lang/String;)V

    .line 2334
    iget-object v4, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mVVMScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;

    const/16 v5, 0x14

    invoke-virtual {v4, v5, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/VVMScheduler;->wipeOutData(ILjava/lang/String;)V

    goto :goto_1

    .line 2336
    :cond_3
    sget-object v4, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string/jumbo v5, "unknown data type"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2338
    .end local v2    # "item":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;
    .end local v3    # "line":Ljava/lang/String;
    :goto_1
    goto/16 :goto_0

    .line 2339
    :cond_4
    return-void

    .line 2316
    :cond_5
    :goto_2
    return-void
.end method

.method private registerRegistrants()V
    .locals 3

    .line 158
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "registerRegistrants()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 159
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mDeviceDataChangeListener:Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;

    const/4 v1, 0x0

    const/4 v2, 0x3

    invoke-interface {v0, p0, v2, v1}, Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;->registerForUpdateFromCloud(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 160
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mDeviceDataChangeListener:Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;

    const/4 v2, 0x4

    invoke-interface {v0, p0, v2, v1}, Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;->registerForUpdateOfWorkingStatus(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 162
    return-void
.end method

.method private restartService()V
    .locals 2

    .line 2392
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "restartService()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2393
    const/16 v0, 0xe

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->sendMessage(Landroid/os/Message;)Z

    .line 2394
    return-void
.end method

.method private setBufferDBLoaded(Z)V
    .locals 2
    .param p1, "isLoaded"    # Z

    .line 2681
    iput-boolean p1, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mBufferDBloaded:Z

    .line 2682
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    iget-boolean v1, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mBufferDBloaded:Z

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->saveBufferDbLoaded(Z)V

    .line 2683
    return-void
.end method

.method private startGoForwardSyncDbCopyTask()V
    .locals 6

    .line 2028
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "startGoForwardSyncDbCopyTask"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2029
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 2030
    .local v0, "cvFlags":Landroid/content/ContentValues;
    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->None:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string/jumbo v2, "syncdirection"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 2031
    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->Done:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string/jumbo v2, "syncaction"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 2032
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->queryDeltaSMSfromTelephony()Landroid/database/Cursor;

    move-result-object v1

    .line 2033
    .local v1, "smsCursor":Landroid/database/Cursor;
    const/4 v2, 0x1

    if-eqz v1, :cond_0

    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 2034
    sget-object v3, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v4, "SMS DB loading"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2036
    iget-object v3, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    invoke-virtual {v3, v1, v0, v2}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->insertToSMSBufferDB(Landroid/database/Cursor;Landroid/content/ContentValues;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 2032
    :catchall_0
    move-exception v2

    .end local v0    # "cvFlags":Landroid/content/ContentValues;
    .end local v1    # "smsCursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 2038
    .restart local v0    # "cvFlags":Landroid/content/ContentValues;
    .restart local v1    # "smsCursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    :catchall_1
    move-exception v3

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_0
    :goto_0
    const/4 v3, 0x0

    if-eqz v1, :cond_1

    invoke-static {v3, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 2039
    .end local v1    # "smsCursor":Landroid/database/Cursor;
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;->queryDeltaMMSPduFromTelephonyDb()Landroid/database/Cursor;

    move-result-object v1

    .line 2040
    .local v1, "pduCursor":Landroid/database/Cursor;
    if-eqz v1, :cond_2

    :try_start_2
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 2041
    sget-object v4, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v5, "MMS DB loading"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2042
    iget-object v4, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    invoke-virtual {v4, v1, v0, v2}, Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;->insertToMMSPDUBufferDB(Landroid/database/Cursor;Landroid/content/ContentValues;Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    .line 2039
    :catchall_2
    move-exception v2

    .end local v0    # "cvFlags":Landroid/content/ContentValues;
    .end local v1    # "pduCursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    :try_start_3
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 2044
    .restart local v0    # "cvFlags":Landroid/content/ContentValues;
    .restart local v1    # "pduCursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    :catchall_3
    move-exception v3

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_2
    :goto_1
    if-eqz v1, :cond_3

    invoke-static {v3, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 2045
    .end local v1    # "pduCursor":Landroid/database/Cursor;
    :cond_3
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->syncReadSmsFromTelephony()V

    .line 2046
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;->syncReadMmsFromTelephony()V

    .line 2047
    invoke-direct {p0, v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->setBufferDBLoaded(Z)V

    .line 2048
    return-void
.end method

.method private startInitialDBCopy()V
    .locals 3

    .line 2380
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getBufferDbLoaded()Z

    move-result v0

    iput-boolean v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mBufferDBloaded:Z

    .line 2381
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "startInitialDBCopy(), mProvisionSuccess: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mProvisionSuccess:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", mRCSDbReady: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRCSDbReady:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", mBufferDBloaded: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mBufferDBloaded:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2383
    iget-boolean v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRCSDbReady:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mBufferDBloaded:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mProvisionSuccess:Z

    if-eqz v0, :cond_0

    .line 2384
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getUserTelCtn()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->onLineActivated(Ljava/lang/String;)V

    .line 2385
    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_0

    .line 2387
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "startInitialDBCopy: Do nothing"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2389
    :goto_0
    return-void
.end method

.method private startInitialSyncDBCopyTask()V
    .locals 7

    .line 2058
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "startInitialSyncDBCopyTask"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2059
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->cleanAllBufferDB()V

    .line 2060
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 2061
    .local v0, "cvFlags":Landroid/content/ContentValues;
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getUserTelCtn()Ljava/lang/String;

    move-result-object v1

    .line 2062
    .local v1, "linenum":Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMultiLnScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MultiLineScheduler;

    sget-object v3, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->DEFAULT:Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    invoke-virtual {v2, v1, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/MultiLineScheduler;->insertNewLine(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;)V

    .line 2063
    sget-object v2, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Insert:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string/jumbo v3, "syncdirection"

    invoke-virtual {v0, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 2064
    sget-object v2, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->ToSendCloud:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string/jumbo v3, "syncaction"

    invoke-virtual {v0, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 2065
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->queryAllSMSfromTelephony()Landroid/database/Cursor;

    move-result-object v2

    .line 2066
    .local v2, "smsCursor":Landroid/database/Cursor;
    const/4 v3, 0x0

    if-eqz v2, :cond_0

    :try_start_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 2067
    sget-object v4, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v5, "SMS DB loading"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2069
    iget-object v4, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    invoke-virtual {v4, v2, v0, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->insertToSMSBufferDB(Landroid/database/Cursor;Landroid/content/ContentValues;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 2065
    :catchall_0
    move-exception v3

    .end local v0    # "cvFlags":Landroid/content/ContentValues;
    .end local v1    # "linenum":Ljava/lang/String;
    .end local v2    # "smsCursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    :try_start_1
    throw v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 2071
    .restart local v0    # "cvFlags":Landroid/content/ContentValues;
    .restart local v1    # "linenum":Ljava/lang/String;
    .restart local v2    # "smsCursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    :catchall_1
    move-exception v4

    invoke-static {v3, v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v4

    :cond_0
    :goto_0
    const/4 v4, 0x0

    if-eqz v2, :cond_1

    invoke-static {v4, v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 2073
    .end local v2    # "smsCursor":Landroid/database/Cursor;
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;->queryAllMMSPduFromTelephonyDb()Landroid/database/Cursor;

    move-result-object v2

    .line 2074
    .local v2, "pduCursor":Landroid/database/Cursor;
    if-eqz v2, :cond_2

    :try_start_2
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v5

    if-eqz v5, :cond_2

    .line 2075
    sget-object v5, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v6, "MMS DB loading"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2076
    iget-object v5, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    invoke-virtual {v5, v2, v0, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;->insertToMMSPDUBufferDB(Landroid/database/Cursor;Landroid/content/ContentValues;Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    .line 2073
    :catchall_2
    move-exception v3

    .end local v0    # "cvFlags":Landroid/content/ContentValues;
    .end local v1    # "linenum":Ljava/lang/String;
    .end local v2    # "pduCursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    :try_start_3
    throw v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 2078
    .restart local v0    # "cvFlags":Landroid/content/ContentValues;
    .restart local v1    # "linenum":Ljava/lang/String;
    .restart local v2    # "pduCursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    :catchall_3
    move-exception v4

    invoke-static {v3, v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v4

    :cond_2
    :goto_1
    if-eqz v2, :cond_3

    invoke-static {v4, v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 2079
    .end local v2    # "pduCursor":Landroid/database/Cursor;
    :cond_3
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRcsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->queryAllSession()Landroid/database/Cursor;

    move-result-object v2

    .line 2080
    .local v2, "rcsCursor":Landroid/database/Cursor;
    if-eqz v2, :cond_4

    :try_start_4
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 2081
    sget-object v3, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v5, "RCS DB loading"

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2082
    iget-object v3, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRcsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

    invoke-virtual {v3, v2}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->insertAllSessionToRCSSessionBufferDB(Landroid/database/Cursor;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_2

    .line 2079
    :catchall_4
    move-exception v3

    .end local v0    # "cvFlags":Landroid/content/ContentValues;
    .end local v1    # "linenum":Ljava/lang/String;
    .end local v2    # "rcsCursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    :try_start_5
    throw v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    .line 2084
    .restart local v0    # "cvFlags":Landroid/content/ContentValues;
    .restart local v1    # "linenum":Ljava/lang/String;
    .restart local v2    # "rcsCursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    :catchall_5
    move-exception v4

    invoke-static {v3, v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v4

    :cond_4
    :goto_2
    if-eqz v2, :cond_5

    invoke-static {v4, v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 2085
    .end local v2    # "rcsCursor":Landroid/database/Cursor;
    :cond_5
    const/4 v2, 0x1

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->setBufferDBLoaded(Z)V

    .line 2086
    return-void
.end method


# virtual methods
.method public activateLine(Ljava/lang/String;)V
    .locals 3
    .param p1, "msisdn"    # Ljava/lang/String;

    .line 2510
    invoke-static {p1}, Lcom/sec/internal/ims/cmstore/utils/Util;->getNormalizedTelUri(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    .line 2511
    .local v0, "uri":Lcom/sec/ims/util/ImsUri;
    if-eqz v0, :cond_0

    .line 2512
    const/16 v1, 0xc

    invoke-virtual {v0}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->sendMessage(Landroid/os/Message;)Z

    .line 2514
    :cond_0
    return-void
.end method

.method public appFetchingFailedMsg(Ljava/lang/String;)V
    .locals 5
    .param p1, "syncDirection"    # Ljava/lang/String;

    .line 2531
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "appFetchingFailedMsg: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2532
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    const/4 v1, 0x3

    invoke-virtual {v0, v1, p1}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->querySMSMessagesBySycnDirection(ILjava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 2534
    .local v0, "cs":Landroid/database/Cursor;
    if-eqz v0, :cond_0

    :try_start_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 2535
    sget-object v2, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v3, "appFetchingFailedMsg: SMS"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2536
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    invoke-virtual {v2, v0, v1}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->notifyMsgAppFetchBuffer(Landroid/database/Cursor;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 2532
    :catchall_0
    move-exception v1

    .end local v0    # "cs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .end local p1    # "syncDirection":Ljava/lang/String;
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 2539
    .restart local v0    # "cs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .restart local p1    # "syncDirection":Ljava/lang/String;
    :catchall_1
    move-exception v2

    invoke-static {v1, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v2

    :cond_0
    :goto_0
    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-static {v1, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 2540
    .end local v0    # "cs":Landroid/database/Cursor;
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    const/4 v2, 0x4

    invoke-virtual {v0, v2, p1}, Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;->queryMMSMessagesBySycnDirection(ILjava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 2542
    .restart local v0    # "cs":Landroid/database/Cursor;
    if-eqz v0, :cond_2

    :try_start_2
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 2543
    sget-object v3, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v4, "appFetchingFailedMsg: MMS"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2544
    iget-object v3, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    invoke-virtual {v3, v0, v2}, Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;->notifyMsgAppFetchBuffer(Landroid/database/Cursor;I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    .line 2540
    :catchall_2
    move-exception v1

    .end local v0    # "cs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .end local p1    # "syncDirection":Ljava/lang/String;
    :try_start_3
    throw v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 2547
    .restart local v0    # "cs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .restart local p1    # "syncDirection":Ljava/lang/String;
    :catchall_3
    move-exception v2

    invoke-static {v1, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v2

    :cond_2
    :goto_1
    if-eqz v0, :cond_3

    invoke-static {v1, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 2548
    .end local v0    # "cs":Landroid/database/Cursor;
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRcsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

    const/4 v2, 0x1

    invoke-virtual {v0, v2, p1}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->queryRCSMessagesBySycnDirection(ILjava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 2550
    .restart local v0    # "cs":Landroid/database/Cursor;
    if-eqz v0, :cond_4

    :try_start_4
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 2551
    sget-object v3, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v4, "appFetchingFailedMsg: RCS"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2552
    iget-object v3, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRcsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

    invoke-virtual {v3, v0, v2}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->notifyMsgAppFetchBuffer(Landroid/database/Cursor;I)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_2

    .line 2548
    :catchall_4
    move-exception v1

    .end local v0    # "cs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .end local p1    # "syncDirection":Ljava/lang/String;
    :try_start_5
    throw v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    .line 2555
    .restart local v0    # "cs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;
    .restart local p1    # "syncDirection":Ljava/lang/String;
    :catchall_5
    move-exception v2

    invoke-static {v1, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v2

    :cond_4
    :goto_2
    if-eqz v0, :cond_5

    invoke-static {v1, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 2556
    .end local v0    # "cs":Landroid/database/Cursor;
    :cond_5
    return-void
.end method

.method public bufferDbReadBatchMessageJson(Ljava/lang/String;)V
    .locals 1
    .param p1, "json"    # Ljava/lang/String;

    .line 2655
    const/16 v0, 0x19

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->sendMessage(Landroid/os/Message;)Z

    .line 2656
    return-void
.end method

.method public createParticipant(Ljava/lang/String;)V
    .locals 3
    .param p1, "chatId"    # Ljava/lang/String;

    .line 2486
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "createParticipant "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2487
    new-instance v0, Lcom/sec/internal/ims/cmstore/params/DeviceSessionPartcptsUpdateParam;

    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Insert:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    const/4 v2, 0x2

    invoke-direct {v0, v2, v1, p1}, Lcom/sec/internal/ims/cmstore/params/DeviceSessionPartcptsUpdateParam;-><init>(ILcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;Ljava/lang/String;)V

    .line 2490
    .local v0, "para":Lcom/sec/internal/ims/cmstore/params/DeviceSessionPartcptsUpdateParam;
    const/4 v1, 0x7

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->sendMessage(Landroid/os/Message;)Z

    .line 2491
    return-void
.end method

.method public createSession(Ljava/lang/String;)V
    .locals 3
    .param p1, "chatId"    # Ljava/lang/String;

    .line 2478
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "createSession "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2479
    new-instance v0, Lcom/sec/internal/ims/cmstore/params/DeviceSessionPartcptsUpdateParam;

    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Insert:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    const/16 v2, 0xa

    invoke-direct {v0, v2, v1, p1}, Lcom/sec/internal/ims/cmstore/params/DeviceSessionPartcptsUpdateParam;-><init>(ILcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;Ljava/lang/String;)V

    .line 2482
    .local v0, "para":Lcom/sec/internal/ims/cmstore/params/DeviceSessionPartcptsUpdateParam;
    const/4 v1, 0x7

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->sendMessage(Landroid/os/Message;)Z

    .line 2483
    return-void
.end method

.method public deActivateLine(Ljava/lang/String;)V
    .locals 3
    .param p1, "msisdn"    # Ljava/lang/String;

    .line 2517
    invoke-static {p1}, Lcom/sec/internal/ims/cmstore/utils/Util;->getNormalizedTelUri(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    .line 2518
    .local v0, "uri":Lcom/sec/ims/util/ImsUri;
    if-eqz v0, :cond_0

    .line 2519
    const/16 v1, 0xd

    invoke-virtual {v0}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->sendMessage(Landroid/os/Message;)Z

    .line 2521
    :cond_0
    return-void
.end method

.method public deleteMessageJson(Ljava/lang/String;)V
    .locals 1
    .param p1, "json"    # Ljava/lang/String;

    .line 2638
    const/16 v0, 0x13

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->sendMessage(Landroid/os/Message;)Z

    .line 2639
    return-void
.end method

.method public deleteParticipant(Ljava/lang/String;)V
    .locals 3
    .param p1, "chatId"    # Ljava/lang/String;

    .line 2502
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "deleteParticipant "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2503
    new-instance v0, Lcom/sec/internal/ims/cmstore/params/DeviceSessionPartcptsUpdateParam;

    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Delete:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    const/4 v2, 0x2

    invoke-direct {v0, v2, v1, p1}, Lcom/sec/internal/ims/cmstore/params/DeviceSessionPartcptsUpdateParam;-><init>(ILcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;Ljava/lang/String;)V

    .line 2506
    .local v0, "para":Lcom/sec/internal/ims/cmstore/params/DeviceSessionPartcptsUpdateParam;
    const/4 v1, 0x7

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->sendMessage(Landroid/os/Message;)Z

    .line 2507
    return-void
.end method

.method public deleteSession(Ljava/lang/String;)V
    .locals 3
    .param p1, "chatId"    # Ljava/lang/String;

    .line 2494
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "deleteSession "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2495
    new-instance v0, Lcom/sec/internal/ims/cmstore/params/DeviceSessionPartcptsUpdateParam;

    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Delete:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    const/16 v2, 0xa

    invoke-direct {v0, v2, v1, p1}, Lcom/sec/internal/ims/cmstore/params/DeviceSessionPartcptsUpdateParam;-><init>(ILcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;Ljava/lang/String;)V

    .line 2498
    .local v0, "para":Lcom/sec/internal/ims/cmstore/params/DeviceSessionPartcptsUpdateParam;
    const/4 v1, 0x7

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->sendMessage(Landroid/os/Message;)Z

    .line 2499
    return-void
.end method

.method public downloadMessageJson(Ljava/lang/String;)V
    .locals 1
    .param p1, "json"    # Ljava/lang/String;

    .line 2646
    const/16 v0, 0x15

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->sendMessage(Landroid/os/Message;)Z

    .line 2647
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 166
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 167
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "message: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 169
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_0

    .line 267
    :pswitch_1
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->fetchingPendingMsg()V

    .line 268
    goto/16 :goto_0

    .line 205
    :pswitch_2
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->FetchingFail:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    .line 206
    .local v0, "syncDirection":Ljava/lang/String;
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->appFetchingFailedMsg(Ljava/lang/String;)V

    .line 207
    goto/16 :goto_0

    .line 202
    .end local v0    # "syncDirection":Ljava/lang/String;
    :pswitch_3
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->onUpdateFromDeviceMsgAppFetchFailed(Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;)V

    .line 203
    goto/16 :goto_0

    .line 264
    :pswitch_4
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->handleStopSync(Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;)V

    .line 265
    goto/16 :goto_0

    .line 261
    :pswitch_5
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->handleStartFullSync(Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;)V

    .line 262
    goto/16 :goto_0

    .line 258
    :pswitch_6
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/omanetapi/nms/data/GCMPushNotification;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->handleReceivedGcm(Lcom/sec/internal/omanetapi/nms/data/GCMPushNotification;)V

    .line 259
    goto/16 :goto_0

    .line 252
    :pswitch_7
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->onBufferDBReadBatch(Ljava/lang/String;)V

    .line 253
    goto/16 :goto_0

    .line 246
    :pswitch_8
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->handleBufferDbReadMessageJson(Ljava/lang/String;)V

    .line 247
    goto/16 :goto_0

    .line 255
    :pswitch_9
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "unprocessed"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 256
    goto/16 :goto_0

    .line 249
    :pswitch_a
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->handleWipeOutMessageJson(Ljava/lang/String;)V

    .line 250
    goto/16 :goto_0

    .line 243
    :pswitch_b
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->handleDownloadMessageJson(Ljava/lang/String;)V

    .line 244
    goto/16 :goto_0

    .line 240
    :pswitch_c
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->handleUploadMessageJson(Ljava/lang/String;)V

    .line 241
    goto/16 :goto_0

    .line 237
    :pswitch_d
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->handleDeleteMessageJson(Ljava/lang/String;)V

    .line 238
    goto/16 :goto_0

    .line 234
    :pswitch_e
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->handleUnReadMessageJson(Ljava/lang/String;)V

    .line 235
    goto/16 :goto_0

    .line 231
    :pswitch_f
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->handleReadMessageJson(Ljava/lang/String;)V

    .line 232
    goto/16 :goto_0

    .line 228
    :pswitch_10
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->handleSentMessageJson(Ljava/lang/String;)V

    .line 229
    goto/16 :goto_0

    .line 225
    :pswitch_11
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->handleReceivedMessageJson(Ljava/lang/String;)V

    .line 226
    goto/16 :goto_0

    .line 222
    :pswitch_12
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->onServiceRestarted()V

    .line 223
    goto :goto_0

    .line 219
    :pswitch_13
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->onLineDeactivated(Ljava/lang/String;)V

    .line 220
    goto :goto_0

    .line 216
    :pswitch_14
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->onLineActivated(Ljava/lang/String;)V

    .line 217
    goto :goto_0

    .line 213
    :pswitch_15
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->handleRCSDbReady()V

    .line 214
    goto :goto_0

    .line 211
    :pswitch_16
    goto :goto_0

    .line 199
    :pswitch_17
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->onUpdateFromDeviceMsgAppFetch(Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;)V

    .line 200
    goto :goto_0

    .line 191
    :pswitch_18
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/cmstore/params/DeviceSessionPartcptsUpdateParam;

    .line 192
    .local v0, "updateParam":Lcom/sec/internal/ims/cmstore/params/DeviceSessionPartcptsUpdateParam;
    iget v1, v0, Lcom/sec/internal/ims/cmstore/params/DeviceSessionPartcptsUpdateParam;->mTableindex:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    .line 193
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRcsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->onUpdateFromDeviceSessionPartcpts(Lcom/sec/internal/ims/cmstore/params/DeviceSessionPartcptsUpdateParam;)V

    goto :goto_0

    .line 194
    :cond_0
    iget v1, v0, Lcom/sec/internal/ims/cmstore/params/DeviceSessionPartcptsUpdateParam;->mTableindex:I

    const/16 v2, 0xa

    if-ne v1, v2, :cond_1

    .line 195
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mRcsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->onUpdateFromDeviceSession(Lcom/sec/internal/ims/cmstore/params/DeviceSessionPartcptsUpdateParam;)V

    goto :goto_0

    .line 188
    .end local v0    # "updateParam":Lcom/sec/internal/ims/cmstore/params/DeviceSessionPartcptsUpdateParam;
    :pswitch_19
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->onUpdateFromDeviceLegacy()V

    .line 189
    goto :goto_0

    .line 183
    :pswitch_1a
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v1, "Deprecated function (EVENT_UPDATE_FROM_DEVICE_IMFT)"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 186
    goto :goto_0

    .line 175
    :pswitch_1b
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    .line 176
    .local v0, "ar_wksts":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v1, v0, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->onWorkingStatusChanged(Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;)V

    .line 178
    goto :goto_0

    .line 171
    .end local v0    # "ar_wksts":Lcom/sec/internal/ims/util/AsyncResult;
    :pswitch_1c
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    .line 172
    .local v0, "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v1, v0, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->onUpdateFromCloud(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;)V

    .line 173
    goto :goto_0

    .line 209
    .end local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    :pswitch_1d
    goto :goto_0

    .line 180
    :pswitch_1e
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->startInitialSyncDBCopyTask()V

    .line 181
    nop

    .line 272
    :cond_1
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_0
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public onBufferDBReadResult(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)V
    .locals 18
    .param p1, "type"    # Ljava/lang/String;
    .param p2, "bufferRowIDs"    # Ljava/lang/String;
    .param p3, "telephonyRowId"    # Ljava/lang/String;
    .param p4, "syncAction"    # I
    .param p5, "isSuccess"    # Z

    .line 2407
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p5

    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onBufferDBReadResult "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v6, p2

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v7, p3

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2409
    const/4 v4, 0x0

    .line 2410
    .local v4, "dbIndex":I
    invoke-static/range {p4 .. p4}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-result-object v5

    .line 2411
    .local v5, "msgResponse":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    if-nez v5, :cond_0

    .line 2412
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "illegal syncAction: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v15, p4

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 2411
    :cond_0
    move/from16 v15, p4

    .line 2414
    :goto_0
    if-nez v3, :cond_1

    .line 2415
    const-string v0, "0"

    move-object/from16 v16, v0

    .end local p3    # "telephonyRowId":Ljava/lang/String;
    .local v0, "telephonyRowId":Ljava/lang/String;
    goto :goto_1

    .line 2414
    .end local v0    # "telephonyRowId":Ljava/lang/String;
    .restart local p3    # "telephonyRowId":Ljava/lang/String;
    :cond_1
    move-object/from16 v16, v7

    .line 2418
    .end local p3    # "telephonyRowId":Ljava/lang/String;
    .local v16, "telephonyRowId":Ljava/lang/String;
    :goto_1
    const/4 v0, 0x0

    .line 2419
    .local v0, "para":Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;
    :try_start_0
    const-string v7, "MMS"

    invoke-virtual {v7, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 2420
    const/4 v4, 0x4

    .line 2421
    new-instance v17, Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;

    .line 2422
    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    int-to-long v10, v7

    .line 2423
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    int-to-long v12, v7

    const/4 v14, 0x0

    move-object/from16 v7, v17

    move v8, v4

    move-object v9, v5

    invoke-direct/range {v7 .. v14}, Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;-><init>(ILcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;JJZ)V

    move-object/from16 v0, v17

    goto/16 :goto_2

    .line 2424
    :cond_2
    const-string v7, "SMS"

    invoke-virtual {v7, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 2425
    const/4 v4, 0x3

    .line 2426
    new-instance v17, Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;

    .line 2427
    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    int-to-long v10, v7

    .line 2428
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    int-to-long v12, v7

    const/4 v14, 0x0

    move-object/from16 v7, v17

    move v8, v4

    move-object v9, v5

    invoke-direct/range {v7 .. v14}, Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;-><init>(ILcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;JJZ)V

    move-object/from16 v0, v17

    goto/16 :goto_2

    .line 2429
    :cond_3
    const-string v7, "FT"

    invoke-virtual {v7, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_4

    .line 2430
    const/4 v4, 0x1

    .line 2431
    new-instance v17, Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;

    .line 2432
    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    int-to-long v10, v7

    .line 2433
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    int-to-long v12, v7

    const/4 v14, 0x1

    move-object/from16 v7, v17

    move v8, v4

    move-object v9, v5

    invoke-direct/range {v7 .. v14}, Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;-><init>(ILcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;JJZ)V

    move-object/from16 v0, v17

    goto/16 :goto_2

    .line 2434
    :cond_4
    const-string v7, "CHAT"

    invoke-virtual {v7, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_5

    .line 2435
    const/4 v4, 0x1

    .line 2436
    new-instance v17, Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;

    .line 2437
    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    int-to-long v10, v7

    .line 2438
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    int-to-long v12, v7

    const/4 v14, 0x0

    move-object/from16 v7, v17

    move v8, v4

    move-object v9, v5

    invoke-direct/range {v7 .. v14}, Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;-><init>(ILcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;JJZ)V

    move-object/from16 v0, v17

    goto/16 :goto_2

    .line 2439
    :cond_5
    const-string v7, "FAX"

    invoke-virtual {v7, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_6

    .line 2440
    const/16 v4, 0x15

    .line 2441
    new-instance v17, Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;

    .line 2442
    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    int-to-long v10, v7

    .line 2443
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    int-to-long v12, v7

    const/4 v14, 0x0

    move-object/from16 v7, v17

    move v8, v4

    move-object v9, v5

    invoke-direct/range {v7 .. v14}, Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;-><init>(ILcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;JJZ)V

    move-object/from16 v0, v17

    goto/16 :goto_2

    .line 2444
    :cond_6
    const-string v7, "CALLLOGDATA"

    invoke-virtual {v7, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_7

    .line 2445
    const/16 v4, 0x10

    .line 2446
    new-instance v17, Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;

    .line 2447
    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    int-to-long v10, v7

    .line 2448
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    int-to-long v12, v7

    const/4 v14, 0x0

    move-object/from16 v7, v17

    move v8, v4

    move-object v9, v5

    invoke-direct/range {v7 .. v14}, Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;-><init>(ILcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;JJZ)V

    move-object/from16 v0, v17

    goto :goto_2

    .line 2449
    :cond_7
    const-string v7, "VVMDATA"

    invoke-virtual {v7, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_8

    .line 2450
    const/16 v4, 0x11

    .line 2451
    new-instance v17, Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;

    .line 2452
    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    int-to-long v10, v7

    .line 2453
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    int-to-long v12, v7

    const/4 v14, 0x0

    move-object/from16 v7, v17

    move v8, v4

    move-object v9, v5

    invoke-direct/range {v7 .. v14}, Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;-><init>(ILcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;JJZ)V

    move-object/from16 v0, v17

    goto :goto_2

    .line 2454
    :cond_8
    const-string v7, "GREETING"

    invoke-virtual {v7, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_a

    .line 2455
    const/16 v4, 0x12

    .line 2456
    new-instance v17, Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;

    .line 2457
    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    int-to-long v10, v7

    .line 2458
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    int-to-long v12, v7

    const/4 v14, 0x0

    move-object/from16 v7, v17

    move v8, v4

    move-object v9, v5

    invoke-direct/range {v7 .. v14}, Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;-><init>(ILcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;JJZ)V

    move-object/from16 v0, v17

    .line 2463
    :goto_2
    if-eqz v3, :cond_9

    .line 2464
    const/16 v7, 0x8

    invoke-virtual {v1, v7, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v7

    invoke-virtual {v1, v7}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_3

    .line 2466
    :cond_9
    const/16 v7, 0x1d

    invoke-virtual {v1, v7, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v7

    invoke-virtual {v1, v7}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_3

    .line 2460
    :cond_a
    sget-object v7, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "onBufferDBReadResult wrong input type: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2461
    return-void

    .line 2471
    .end local v0    # "para":Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;
    :catch_0
    move-exception v0

    .line 2472
    .local v0, "e1":Ljava/lang/NullPointerException;
    sget-object v7, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "NullPointerException: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/NullPointerException;->getMessage()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2473
    invoke-virtual {v0}, Ljava/lang/NullPointerException;->printStackTrace()V

    goto :goto_4

    .line 2468
    .end local v0    # "e1":Ljava/lang/NullPointerException;
    :catch_1
    move-exception v0

    .line 2469
    .local v0, "e0":Ljava/lang/NumberFormatException;
    sget-object v7, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "NumberFormatException: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/NumberFormatException;->getMessage()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2470
    invoke-virtual {v0}, Ljava/lang/NumberFormatException;->printStackTrace()V

    .line 2474
    .end local v0    # "e0":Ljava/lang/NumberFormatException;
    :goto_3
    nop

    .line 2475
    :goto_4
    return-void
.end method

.method public onGcmReceived(Lcom/sec/internal/omanetapi/nms/data/GCMPushNotification;)V
    .locals 3
    .param p1, "pushnotification"    # Lcom/sec/internal/omanetapi/nms/data/GCMPushNotification;

    .line 2593
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mDeviceDataChangeListener:Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;

    invoke-interface {v0}, Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;->isNativeMsgAppDefault()Z

    move-result v0

    if-nez v0, :cond_0

    .line 2594
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->isMsgPushNotification(Lcom/sec/internal/omanetapi/nms/data/GCMPushNotification;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2595
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v1, "onGcmReceived: msg app not default application - Ignore msg push notification"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2597
    return-void

    .line 2599
    :cond_0
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->isDelayProcessGcm(Lcom/sec/internal/omanetapi/nms/data/GCMPushNotification;)Z

    move-result v0

    const/16 v1, 0x1a

    if-eqz v0, :cond_1

    .line 2600
    nop

    .line 2601
    invoke-virtual {p0, v1, p1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    sget-wide v1, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoMessageSyncPeriod;->PUSH_SYNC_DELAY:J

    .line 2600
    invoke-virtual {p0, v0, v1, v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_0

    .line 2604
    :cond_1
    invoke-virtual {p0, v1, p1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->sendMessage(Landroid/os/Message;)Z

    .line 2606
    :goto_0
    return-void
.end method

.method public onNativeChannelReceived(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;)V
    .locals 2
    .param p1, "para"    # Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;

    .line 2609
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->mDeviceDataChangeListener:Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;

    invoke-interface {v0}, Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;->isNativeMsgAppDefault()Z

    move-result v0

    if-nez v0, :cond_0

    .line 2610
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v1, "onNativeChannelReceived: msg app not default application - Ignore native channel notification"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2611
    return-void

    .line 2613
    :cond_0
    new-instance v0, Lcom/sec/internal/ims/util/AsyncResult;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p1, v1}, Lcom/sec/internal/ims/util/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 2614
    .local v0, "ar":Lcom/sec/internal/ims/util/AsyncResult;
    const/4 v1, 0x3

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->sendMessage(Landroid/os/Message;)Z

    .line 2615
    return-void
.end method

.method public onRCSDbReady()V
    .locals 2

    .line 2397
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v1, "onRCSDbReady()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2398
    const/16 v0, 0xb

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->sendMessage(Landroid/os/Message;)Z

    .line 2399
    return-void
.end method

.method public onReturnAppFetchingFailedMsg(Ljava/lang/String;)V
    .locals 3
    .param p1, "syncDirection"    # Ljava/lang/String;

    .line 2524
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onReturnAppFetchingFailedMsg: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2525
    const-string v0, "MessageApp"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2526
    const/16 v0, 0x1e

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->sendMessage(Landroid/os/Message;)Z

    .line 2528
    :cond_0
    return-void
.end method

.method public readMessageJson(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "appType"    # Ljava/lang/String;
    .param p2, "json"    # Ljava/lang/String;

    .line 2626
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->shouldEnableNetAPIPutFlag(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2627
    const/16 v0, 0x11

    invoke-virtual {p0, v0, p2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_0

    .line 2629
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "readMessageJson: disable PUT flag for Read"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2631
    :goto_0
    return-void
.end method

.method public receivedMessageJson(Ljava/lang/String;)V
    .locals 1
    .param p1, "json"    # Ljava/lang/String;

    .line 2618
    const/16 v0, 0xf

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->sendMessage(Landroid/os/Message;)Z

    .line 2619
    return-void
.end method

.method public resyncPendingMsg()V
    .locals 2

    .line 2717
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v1, "appFetchingPendingMsg"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2718
    const/16 v0, 0x1f

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->sendEmptyMessage(I)Z

    .line 2719
    return-void
.end method

.method public sentMessageJson(Ljava/lang/String;)V
    .locals 1
    .param p1, "json"    # Ljava/lang/String;

    .line 2622
    const/16 v0, 0x10

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->sendMessage(Landroid/os/Message;)Z

    .line 2623
    return-void
.end method

.method public startFullSync(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "appType"    # Ljava/lang/String;
    .param p2, "json"    # Ljava/lang/String;

    .line 2659
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->isAppTriggerMessageSearch()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2660
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->StartFullSync:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    invoke-direct {p0, p1, p2, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->decodeJson(Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;)Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;

    move-result-object v0

    .line 2661
    .local v0, "list":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;
    if-nez v0, :cond_0

    .line 2662
    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v2, "error parsing startfullsync json value"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2663
    return-void

    .line 2665
    :cond_0
    const/16 v1, 0x1b

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->sendMessage(Landroid/os/Message;)Z

    .line 2667
    .end local v0    # "list":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;
    :cond_1
    return-void
.end method

.method public stopSync(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "appType"    # Ljava/lang/String;
    .param p2, "json"    # Ljava/lang/String;

    .line 2670
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->isAppTriggerMessageSearch()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2671
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->StopSync:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    invoke-direct {p0, p1, p2, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->decodeJson(Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;)Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;

    move-result-object v0

    .line 2672
    .local v0, "list":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;
    if-nez v0, :cond_0

    .line 2673
    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->TAG:Ljava/lang/String;

    const-string v2, "error parsing startfullsync json value"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2674
    return-void

    .line 2676
    :cond_0
    const/16 v1, 0x1c

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->sendMessage(Landroid/os/Message;)Z

    .line 2678
    .end local v0    # "list":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValueList;
    :cond_1
    return-void
.end method

.method public unReadMessageJson(Ljava/lang/String;)V
    .locals 1
    .param p1, "json"    # Ljava/lang/String;

    .line 2634
    const/16 v0, 0x12

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->sendMessage(Landroid/os/Message;)Z

    .line 2635
    return-void
.end method

.method public uploadMessageJson(Ljava/lang/String;)V
    .locals 1
    .param p1, "json"    # Ljava/lang/String;

    .line 2642
    const/16 v0, 0x14

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->sendMessage(Landroid/os/Message;)Z

    .line 2643
    return-void
.end method

.method public wipeOutMessageJson(Ljava/lang/String;)V
    .locals 1
    .param p1, "json"    # Ljava/lang/String;

    .line 2650
    const/16 v0, 0x16

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferSchedulingHandler;->sendMessage(Landroid/os/Message;)Z

    .line 2651
    return-void
.end method
