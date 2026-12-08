.class public Lcom/sec/internal/ims/sms/SmsServiceModule;
.super Lcom/sec/internal/ims/ServiceModuleBase;
.source "SmsServiceModule.java"

# interfaces
.implements Lcom/sec/internal/ims/sms/IMessagingAppInfoListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/sms/SmsServiceModule$AlternativeServiceXmlParser;,
        Lcom/sec/internal/ims/sms/SmsServiceModule$AlternativeService;
    }
.end annotation


# static fields
.field private static final ACTION_EMERGENCY_CALLBACK_MODE_INTERNAL:Ljava/lang/String; = "com.samsung.intent.action.EMERGENCY_CALLBACK_MODE_CHANGED_INTERNAL"

.field private static final ALTERNATIVE_SERVICE:Ljava/lang/String; = "application/3gpp-ims+xml"

.field private static final ASVC_INITIAL_REGISTRATION:Ljava/lang/String; = "initial-registration"

.field private static final ASVC_RESTORATION:Ljava/lang/String; = "restoration"

.field private static final EMERGENCY_REGISTER_DONE_EVENT:I = 0x5

.field private static final EMERGENCY_REGISTER_FAIL_EVENT:I = 0x6

.field private static final EMERGENCY_REGISTER_START_EVENT:I = 0x4

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final MAX_RETRANS_COUNT_ON_RP_ERR:I = 0x1

.field private static final MSG_ID_BASE:I = 0x3e8

.field public static final NAME:Ljava/lang/String;

.field private static final NOTI_503_OUTAGE:I = 0x309

.field private static final NOTI_DEREGISTERED:I = 0x3e7

.field private static final NOTI_INTERNAL_ADDR_ERR:I = 0x2711

.field private static final NOTI_INTERNAL_BASE:I = 0x2710

.field private static final NOTI_INTERNAL_EMERGENCY_REGI_FAIL:I = 0x2712

.field private static final NOTI_SUBMIT_REPORT_TIMEOUT:I = 0x321

.field private static final RETRANS_ON_RP_ERROR_TIMEOUT:I = 0x3

.field private static final RRC_CONNECTION_EVENT:I = 0x2

.field private static final SCBM_TIMEOUT_EVENT:I = 0x7

.field private static final SEND_SMS_EVENT:I = 0x3

.field private static final SIP_R_CAUSE_200_OK:I = 0xc8

.field private static final SIP_R_CAUSE_LIMITED:I = 0x194

.field private static final SIP_R_CAUSE_TEMP_ERROR:I = 0x1e0

.field private static final SMS_EVENT:I = 0x1

.field private static final STATE_TIMEOUT:I = 0x1

.field private static final SUBMIT_REPORT_TIMEOUT:I = 0x2

.field private static final TIMER_EMERGENCY_REGISTER_FAIL:I = 0x2710

.field private static final TIMER_STATE:I = 0x2bf20

.field private static TIMER_SUBMIT_REPORT:I = 0x0

.field private static final TIMER_SUBMIT_REPORT_SPR:I = 0x2710

.field private static final TIMER_VZW_SCBM:I = 0x493e0

.field private static mlegacyImsSms:Z


# instance fields
.field private MAX_RETRANS_COUNT:I

.field private MAX_RETRANS_COUNT_SPR:I

.field private PREFIX_NUMBER_PLUS:Ljava/lang/String;

.field private m3GPP2SendingMsgId:I

.field private final mBroadcastReceiver:Landroid/content/BroadcastReceiver;

.field private mCallState:[Ljava/lang/String;

.field mContext:Landroid/content/Context;

.field private mEmergencyPendingQueue:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/util/LinkedList<",
            "Lcom/sec/internal/ims/sms/SmsEvent;",
            ">;>;"
        }
    .end annotation
.end field

.field private mEmergencyRegiProcessiong:[Z

.field private final mImsService:Lcom/sec/internal/ims/sms/ISmsServiceInterface;

.field private mIncommingMagId:I

.field private mIntForHandler:[Ljava/lang/Integer;

.field private mIsInScbm:[Z

.field private mIsRetryIfNoSubmitReport:Z

.field private mIsSamsungMsgApp:Z

.field private mLastMOContentType:Ljava/lang/String;

.field mListeners:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Integer;",
            "Landroid/os/RemoteCallbackList<",
            "Lcom/sec/ims/sms/ISmsServiceEventListener;",
            ">;>;"
        }
    .end annotation
.end field

.field private mMaxPhoneCount:I

.field private mMessagingAppInfoReceiver:Lcom/sec/internal/ims/sms/MessagingAppInfoReceiver;

.field private mNewMsgId:I

.field private mPendingQueue:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Integer;",
            "Lcom/sec/internal/ims/sms/SmsEvent;",
            ">;"
        }
    .end annotation
.end field

.field private mRPMsgRef:I

.field private mRetransCount:I

.field private mSamsungMsgAppVersion:Ljava/lang/String;

.field private mSmsLogger:Lcom/sec/internal/ims/sms/SmsLogger;

.field private mStorageAvailable:Z

.field private final mTelephonyManager:Landroid/telephony/TelephonyManager;

.field private mTimeoutHandler:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 110
    const-class v0, Lcom/sec/internal/ims/sms/SmsServiceModule;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->NAME:Ljava/lang/String;

    .line 111
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->NAME:Ljava/lang/String;

    sput-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    .line 127
    const v0, 0x9c40

    sput v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->TIMER_SUBMIT_REPORT:I

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;)V
    .locals 4
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;

    .line 302
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/ServiceModuleBase;-><init>(Landroid/os/Looper;)V

    .line 112
    invoke-static {}, Lcom/sec/internal/ims/sms/SmsLogger;->getInstance()Lcom/sec/internal/ims/sms/SmsLogger;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mSmsLogger:Lcom/sec/internal/ims/sms/SmsLogger;

    .line 131
    const/4 v0, 0x3

    iput v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->MAX_RETRANS_COUNT:I

    .line 132
    const/4 v0, 0x2

    iput v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->MAX_RETRANS_COUNT_SPR:I

    .line 139
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    .line 142
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mIsSamsungMsgApp:Z

    .line 143
    const-string v1, ""

    iput-object v1, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mSamsungMsgAppVersion:Ljava/lang/String;

    .line 144
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mMessagingAppInfoReceiver:Lcom/sec/internal/ims/sms/MessagingAppInfoReceiver;

    .line 146
    const-string v2, "011"

    iput-object v2, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->PREFIX_NUMBER_PLUS:Ljava/lang/String;

    .line 158
    const/16 v2, 0x3e8

    iput v2, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mIncommingMagId:I

    .line 159
    const/4 v2, 0x0

    iput v2, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mRPMsgRef:I

    .line 160
    iput-boolean v2, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mIsRetryIfNoSubmitReport:Z

    .line 161
    new-instance v3, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v3}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v3, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mPendingQueue:Ljava/util/concurrent/ConcurrentHashMap;

    .line 163
    iput-object v1, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mTimeoutHandler:Landroid/os/Handler;

    .line 165
    const/4 v3, -0x1

    iput v3, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->m3GPP2SendingMsgId:I

    .line 166
    iput-object v1, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mLastMOContentType:Ljava/lang/String;

    .line 167
    iput v2, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mRetransCount:I

    .line 169
    iput-boolean v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mStorageAvailable:Z

    .line 172
    iput v2, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mNewMsgId:I

    .line 173
    new-instance v1, Lcom/sec/internal/ims/sms/SmsServiceModule$1;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/sms/SmsServiceModule$1;-><init>(Lcom/sec/internal/ims/sms/SmsServiceModule;)V

    iput-object v1, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 240
    iput v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mMaxPhoneCount:I

    .line 303
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getPhoneCount()I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mMaxPhoneCount:I

    .line 304
    iget v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mMaxPhoneCount:I

    new-array v1, v0, [Ljava/lang/Integer;

    iput-object v1, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mIntForHandler:[Ljava/lang/Integer;

    .line 305
    new-array v1, v0, [Z

    iput-object v1, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mEmergencyRegiProcessiong:[Z

    .line 306
    new-array v0, v0, [Z

    iput-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mIsInScbm:[Z

    .line 307
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mEmergencyPendingQueue:Ljava/util/ArrayList;

    .line 308
    iget v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mMaxPhoneCount:I

    new-array v0, v0, [Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mCallState:[Ljava/lang/String;

    .line 309
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget v1, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mMaxPhoneCount:I

    if-ge v0, v1, :cond_0

    .line 311
    iget-object v1, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mIntForHandler:[Ljava/lang/Integer;

    new-instance v3, Ljava/lang/Integer;

    invoke-direct {v3, v0}, Ljava/lang/Integer;-><init>(I)V

    aput-object v3, v1, v0

    .line 312
    iget-object v1, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mEmergencyRegiProcessiong:[Z

    aput-boolean v2, v1, v0

    .line 313
    iget-object v1, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mIsInScbm:[Z

    aput-boolean v2, v1, v0

    .line 314
    iget-object v1, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mEmergencyPendingQueue:Ljava/util/ArrayList;

    new-instance v3, Ljava/util/LinkedList;

    invoke-direct {v3}, Ljava/util/LinkedList;-><init>()V

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 315
    iget-object v1, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mCallState:[Ljava/lang/String;

    sget-object v3, Lcom/android/internal/telephony/PhoneConstants$State;->IDLE:Lcom/android/internal/telephony/PhoneConstants$State;

    invoke-virtual {v3}, Lcom/android/internal/telephony/PhoneConstants$State;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v0

    .line 309
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 317
    .end local v0    # "i":I
    :cond_0
    iput-object p2, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mContext:Landroid/content/Context;

    .line 318
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getInstance()Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getSmsHandler()Lcom/sec/internal/ims/imsservice/handler/SmsHandler;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mImsService:Lcom/sec/internal/ims/sms/ISmsServiceInterface;

    .line 319
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mContext:Landroid/content/Context;

    .line 320
    const-string/jumbo v1, "phone"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    iput-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 321
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 322
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v1, "android.intent.action.DEVICE_STORAGE_FULL"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 323
    const-string v1, "android.intent.action.DEVICE_STORAGE_NOT_FULL"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 324
    const-string v1, "android.intent.action.EMERGENCY_CALLBACK_MODE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 325
    const-string v1, "com.samsung.intent.action.EMERGENCY_CALLBACK_MODE_CHANGED_INTERNAL"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 326
    const-string v1, "android.intent.action.PHONE_STATE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 327
    iget-object v1, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 328
    return-void
.end method

.method static synthetic access$002(Lcom/sec/internal/ims/sms/SmsServiceModule;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/sms/SmsServiceModule;
    .param p1, "x1"    # Z

    .line 108
    iput-boolean p1, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mStorageAvailable:Z

    return p1
.end method

.method static synthetic access$100()Ljava/lang/String;
    .locals 1

    .line 108
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1000(Lcom/sec/internal/ims/sms/SmsServiceModule;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/sms/SmsServiceModule;

    .line 108
    iget v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mRetransCount:I

    return v0
.end method

.method static synthetic access$1008(Lcom/sec/internal/ims/sms/SmsServiceModule;)I
    .locals 2
    .param p0, "x0"    # Lcom/sec/internal/ims/sms/SmsServiceModule;

    .line 108
    iget v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mRetransCount:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mRetransCount:I

    return v0
.end method

.method static synthetic access$1100(Lcom/sec/internal/ims/sms/SmsServiceModule;Ljava/lang/String;ILjava/lang/String;ZI)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/sms/SmsServiceModule;
    .param p1, "x1"    # Ljava/lang/String;
    .param p2, "x2"    # I
    .param p3, "x3"    # Ljava/lang/String;
    .param p4, "x4"    # Z
    .param p5, "x5"    # I

    .line 108
    invoke-direct/range {p0 .. p5}, Lcom/sec/internal/ims/sms/SmsServiceModule;->sendISMOInfoToHQM(Ljava/lang/String;ILjava/lang/String;ZI)V

    return-void
.end method

.method static synthetic access$1200(Lcom/sec/internal/ims/sms/SmsServiceModule;IIILjava/lang/String;[BI)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/sms/SmsServiceModule;
    .param p1, "x1"    # I
    .param p2, "x2"    # I
    .param p3, "x3"    # I
    .param p4, "x4"    # Ljava/lang/String;
    .param p5, "x5"    # [B
    .param p6, "x6"    # I

    .line 108
    invoke-direct/range {p0 .. p6}, Lcom/sec/internal/ims/sms/SmsServiceModule;->onReceiveSMSAckInternal(IIILjava/lang/String;[BI)V

    return-void
.end method

.method static synthetic access$1300(Lcom/sec/internal/ims/sms/SmsServiceModule;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/sms/SmsServiceModule;

    .line 108
    iget v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->MAX_RETRANS_COUNT_SPR:I

    return v0
.end method

.method static synthetic access$1400(Lcom/sec/internal/ims/sms/SmsServiceModule;I)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/sms/SmsServiceModule;
    .param p1, "x1"    # I

    .line 108
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/sms/SmsServiceModule;->isRegistered(I)Z

    move-result v0

    return v0
.end method

.method static synthetic access$1500(Lcom/sec/internal/ims/sms/SmsServiceModule;Lcom/sec/internal/ims/sms/SmsEvent;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/sms/SmsServiceModule;
    .param p1, "x1"    # Lcom/sec/internal/ims/sms/SmsEvent;

    .line 108
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/sms/SmsServiceModule;->onReceiveSmsMessage(Lcom/sec/internal/ims/sms/SmsEvent;)V

    return-void
.end method

.method static synthetic access$1600(Lcom/sec/internal/ims/sms/SmsServiceModule;)Lcom/sec/internal/ims/sms/ISmsServiceInterface;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/sms/SmsServiceModule;

    .line 108
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mImsService:Lcom/sec/internal/ims/sms/ISmsServiceInterface;

    return-object v0
.end method

.method static synthetic access$1700(Lcom/sec/internal/ims/sms/SmsServiceModule;)Landroid/os/Handler;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/sms/SmsServiceModule;

    .line 108
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mTimeoutHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$1800(Lcom/sec/internal/ims/sms/SmsServiceModule;)Lcom/sec/internal/ims/sms/MessagingAppInfoReceiver;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/sms/SmsServiceModule;

    .line 108
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mMessagingAppInfoReceiver:Lcom/sec/internal/ims/sms/MessagingAppInfoReceiver;

    return-object v0
.end method

.method static synthetic access$1900(Lcom/sec/internal/ims/sms/SmsServiceModule;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/sms/SmsServiceModule;

    .line 108
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mSamsungMsgAppVersion:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1902(Lcom/sec/internal/ims/sms/SmsServiceModule;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/sms/SmsServiceModule;
    .param p1, "x1"    # Ljava/lang/String;

    .line 108
    iput-object p1, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mSamsungMsgAppVersion:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/sms/SmsServiceModule;)Lcom/sec/internal/ims/sms/SmsLogger;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/sms/SmsServiceModule;

    .line 108
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mSmsLogger:Lcom/sec/internal/ims/sms/SmsLogger;

    return-object v0
.end method

.method static synthetic access$2000(Lcom/sec/internal/ims/sms/SmsServiceModule;)Landroid/telephony/TelephonyManager;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/sms/SmsServiceModule;

    .line 108
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    return-object v0
.end method

.method static synthetic access$2100(Lcom/sec/internal/ims/sms/SmsServiceModule;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/sms/SmsServiceModule;

    .line 108
    iget-boolean v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mIsSamsungMsgApp:Z

    return v0
.end method

.method static synthetic access$2102(Lcom/sec/internal/ims/sms/SmsServiceModule;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/sms/SmsServiceModule;
    .param p1, "x1"    # Z

    .line 108
    iput-boolean p1, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mIsSamsungMsgApp:Z

    return p1
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/sms/SmsServiceModule;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/sms/SmsServiceModule;

    .line 108
    iget v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mMaxPhoneCount:I

    return v0
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/sms/SmsServiceModule;)[Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/sms/SmsServiceModule;

    .line 108
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mIsInScbm:[Z

    return-object v0
.end method

.method static synthetic access$500(Lcom/sec/internal/ims/sms/SmsServiceModule;)[Ljava/lang/Integer;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/sms/SmsServiceModule;

    .line 108
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mIntForHandler:[Ljava/lang/Integer;

    return-object v0
.end method

.method static synthetic access$600(Lcom/sec/internal/ims/sms/SmsServiceModule;ZI)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/sms/SmsServiceModule;
    .param p1, "x1"    # Z
    .param p2, "x2"    # I

    .line 108
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/sms/SmsServiceModule;->broadcastSCBMState(ZI)V

    return-void
.end method

.method static synthetic access$700(Lcom/sec/internal/ims/sms/SmsServiceModule;)[Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/sms/SmsServiceModule;

    .line 108
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mCallState:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$800(Lcom/sec/internal/ims/sms/SmsServiceModule;)Ljava/util/concurrent/ConcurrentHashMap;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/sms/SmsServiceModule;

    .line 108
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mPendingQueue:Ljava/util/concurrent/ConcurrentHashMap;

    return-object v0
.end method

.method static synthetic access$900(Lcom/sec/internal/ims/sms/SmsServiceModule;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/sms/SmsServiceModule;

    .line 108
    iget v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->MAX_RETRANS_COUNT:I

    return v0
.end method

.method static synthetic access$902(Lcom/sec/internal/ims/sms/SmsServiceModule;I)I
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/sms/SmsServiceModule;
    .param p1, "x1"    # I

    .line 108
    iput p1, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->MAX_RETRANS_COUNT:I

    return p1
.end method

.method private broadcastDcnNumber()V
    .locals 5

    .line 2078
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mContext:Landroid/content/Context;

    iget v1, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mDefaultPhoneId:I

    const-string v2, "omadm/./3GPP_IMS/DCN_NUMBER"

    const-string v3, ""

    invoke-static {v0, v2, v3, v1}, Lcom/sec/internal/ims/config/DmConfigHelper;->read(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 2080
    .local v0, "dcn":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 2081
    const-string v1, "DCN_NUMBER"

    .line 2082
    .local v1, "item":Ljava/lang/String;
    sget-object v2, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "broadcastDcnNumber : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", value : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2084
    new-instance v2, Landroid/content/Intent;

    const-string v3, "com.samsung.ims.dm.DM_CHANGED"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2085
    .local v2, "intent":Landroid/content/Intent;
    const-string v3, "item"

    invoke-virtual {v2, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 2086
    const-string/jumbo v3, "value"

    invoke-virtual {v2, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 2087
    iget v3, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mDefaultPhoneId:I

    const-string/jumbo v4, "phoneId"

    invoke-virtual {v2, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 2088
    iget-object v3, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mContext:Landroid/content/Context;

    invoke-virtual {v3, v2}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 2090
    .end local v1    # "item":Ljava/lang/String;
    .end local v2    # "intent":Landroid/content/Intent;
    :cond_0
    return-void
.end method

.method private broadcastSCBMState(ZI)V
    .locals 3
    .param p1, "phoneInSCBMState"    # Z
    .param p2, "phoneId"    # I

    .line 2093
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "broadcastSCBMState : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", phoneId : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2094
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.samsung.intent.action.SMS_CALLBACK_MODE_CHANGED_INTERNAL"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2095
    .local v0, "intent":Landroid/content/Intent;
    const/high16 v1, 0x1000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 2096
    const-string/jumbo v1, "phoneInSCBMState"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 2097
    const-string/jumbo v1, "phoneId"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 2098
    iget-object v1, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 2099
    return-void
.end method

.method private failPendingEmergencySms(I)V
    .locals 9
    .param p1, "phoneId"    # I

    .line 1419
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "failPendingEmergencySms"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1420
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mEmergencyPendingQueue:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/LinkedList;

    .line 1421
    .local v0, "tempQueue":Ljava/util/LinkedList;, "Ljava/util/LinkedList<Lcom/sec/internal/ims/sms/SmsEvent;>;"
    iget-object v1, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mEmergencyPendingQueue:Ljava/util/ArrayList;

    new-instance v2, Ljava/util/LinkedList;

    invoke-direct {v2}, Ljava/util/LinkedList;-><init>()V

    invoke-virtual {v1, p1, v2}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 1422
    :goto_0
    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 1423
    invoke-virtual {v0}, Ljava/util/LinkedList;->remove()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/sms/SmsEvent;

    .line 1424
    .local v1, "sms":Lcom/sec/internal/ims/sms/SmsEvent;
    invoke-virtual {v1}, Lcom/sec/internal/ims/sms/SmsEvent;->getMessageID()I

    move-result v4

    const/16 v5, 0x2712

    .line 1425
    invoke-virtual {v1}, Lcom/sec/internal/ims/sms/SmsEvent;->getContentType()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    const/4 v8, -0x1

    .line 1424
    move-object v2, p0

    move v3, p1

    invoke-direct/range {v2 .. v8}, Lcom/sec/internal/ims/sms/SmsServiceModule;->onReceiveSMSAckInternal(IIILjava/lang/String;[BI)V

    .line 1426
    .end local v1    # "sms":Lcom/sec/internal/ims/sms/SmsEvent;
    goto :goto_0

    .line 1427
    :cond_0
    return-void
.end method

.method private getIncreasedRPRef()I
    .locals 2

    .line 1992
    iget v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mRPMsgRef:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mRPMsgRef:I

    .line 1993
    iget v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mRPMsgRef:I

    const/16 v1, 0xfe

    if-lt v0, v1, :cond_0

    .line 1994
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mRPMsgRef:I

    .line 1996
    :cond_0
    iget v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mRPMsgRef:I

    return v0
.end method

.method private getLocalUri(Lcom/sec/ims/ImsRegistration;)Ljava/lang/String;
    .locals 8
    .param p1, "regInfo"    # Lcom/sec/ims/ImsRegistration;

    .line 2059
    const-string v0, ""

    if-nez p1, :cond_0

    .line 2060
    return-object v0

    .line 2063
    :cond_0
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPreferredImpu()Lcom/sec/ims/util/NameAddr;

    move-result-object v1

    .line 2064
    .local v1, "pImpu":Lcom/sec/ims/util/NameAddr;
    if-nez v1, :cond_1

    const/4 v2, 0x0

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, Lcom/sec/ims/util/NameAddr;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    .line 2066
    .local v2, "impu":Lcom/sec/ims/util/ImsUri;
    :goto_0
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v3

    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v3

    .line 2067
    .local v3, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v4, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    if-ne v3, v4, :cond_3

    .line 2068
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getImpuList()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/ims/util/NameAddr;

    .line 2069
    .local v5, "addr":Lcom/sec/ims/util/NameAddr;
    invoke-virtual {v5}, Lcom/sec/ims/util/NameAddr;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v6

    const-string/jumbo v7, "tel:"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 2070
    invoke-virtual {v5}, Lcom/sec/ims/util/NameAddr;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    .line 2072
    .end local v5    # "addr":Lcom/sec/ims/util/NameAddr;
    :cond_2
    goto :goto_1

    .line 2074
    :cond_3
    if-nez v2, :cond_4

    goto :goto_2

    :cond_4
    invoke-virtual {v2}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_2
    return-object v0
.end method

.method private getMessageIdByCallId(Ljava/lang/String;)I
    .locals 4
    .param p1, "callId"    # Ljava/lang/String;

    .line 2021
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mPendingQueue:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 2022
    .local v0, "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/Integer;>;"
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 2023
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 2024
    .local v1, "key":I
    iget-object v2, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mPendingQueue:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/sms/SmsEvent;

    invoke-virtual {v2}, Lcom/sec/internal/ims/sms/SmsEvent;->getCallID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 2025
    return v1

    .line 2027
    .end local v1    # "key":I
    :cond_0
    goto :goto_0

    .line 2028
    :cond_1
    const/4 v1, -0x1

    return v1
.end method

.method private getMessageIdByPdu([B)I
    .locals 6
    .param p1, "data"    # [B

    .line 2032
    const/4 v0, -0x1

    .line 2033
    .local v0, "rpRef":I
    const/4 v1, -0x1

    if-eqz p1, :cond_3

    array-length v2, p1

    const/4 v3, 0x1

    if-gt v2, v3, :cond_0

    goto :goto_1

    .line 2036
    :cond_0
    aget-byte v2, p1, v3

    and-int/lit16 v0, v2, 0xff

    .line 2038
    iget-object v2, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mPendingQueue:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 2039
    .local v2, "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/Integer;>;"
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 2040
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 2041
    .local v3, "key":I
    iget-object v4, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mPendingQueue:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/sms/SmsEvent;

    invoke-virtual {v4}, Lcom/sec/internal/ims/sms/SmsEvent;->getRpRef()I

    move-result v4

    if-ne v0, v4, :cond_1

    .line 2042
    return v3

    .line 2044
    .end local v3    # "key":I
    :cond_1
    goto :goto_0

    .line 2045
    :cond_2
    return v1

    .line 2034
    .end local v2    # "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/Integer;>;"
    :cond_3
    :goto_1
    return v1
.end method

.method private getNetworkPreferredUri(Lcom/sec/ims/ImsRegistration;Ljava/lang/String;Z)Ljava/lang/String;
    .locals 7
    .param p1, "regInfo"    # Lcom/sec/ims/ImsRegistration;
    .param p2, "number"    # Ljava/lang/String;
    .param p3, "isTel"    # Z

    .line 1569
    const/4 v0, 0x0

    .line 1570
    .local v0, "scaUri":Lcom/sec/ims/util/ImsUri;
    const-string/jumbo v1, "sip:"

    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_8

    const-string/jumbo v1, "tel:"

    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_3

    .line 1572
    :cond_0
    const/4 v2, 0x0

    if-nez p1, :cond_1

    .line 1573
    return-object v2

    .line 1575
    :cond_1
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPreferredImpu()Lcom/sec/ims/util/NameAddr;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/util/NameAddr;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    .line 1576
    .local v3, "impu":Lcom/sec/ims/util/ImsUri;
    invoke-static {}, Lcom/sec/internal/ims/util/UriGeneratorFactory;->getInstance()Lcom/sec/internal/ims/util/UriGeneratorFactory;

    move-result-object v4

    sget-object v5, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->VOLTE_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    invoke-virtual {v4, v3, v5}, Lcom/sec/internal/ims/util/UriGeneratorFactory;->get(Lcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;)Lcom/sec/internal/ims/util/UriGenerator;

    move-result-object v4

    .line 1577
    .local v4, "uriGenerator":Lcom/sec/internal/ims/util/UriGenerator;
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v5

    invoke-static {v5}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v5

    .line 1578
    .local v5, "mno":Lcom/sec/internal/ims/util/Mno;
    if-eqz p3, :cond_5

    .line 1580
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v5, v2, :cond_4

    .line 1581
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getDomain()Ljava/lang/String;

    move-result-object v2

    .line 1582
    .local v2, "domain":Ljava/lang/String;
    const-string v6, "+"

    invoke-virtual {p2, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_3

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_2

    goto :goto_0

    .line 1587
    :cond_2
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ";phone-context="

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    goto :goto_1

    .line 1584
    :cond_3
    :goto_0
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    .line 1589
    .end local v2    # "domain":Ljava/lang/String;
    :goto_1
    goto :goto_4

    .line 1591
    :cond_4
    invoke-virtual {v4, p2}, Lcom/sec/internal/ims/util/UriGenerator;->getNormalizedUri(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    goto :goto_4

    .line 1594
    :cond_5
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-eq v5, v1, :cond_7

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->MTN_SOUTHAFRICA:Lcom/sec/internal/ims/util/Mno;

    if-ne v5, v1, :cond_6

    goto :goto_2

    .line 1597
    :cond_6
    move-object v1, v2

    check-cast v1, Lcom/sec/ims/util/ImsUri$UriType;

    invoke-virtual {v4, v1, p2, v2}, Lcom/sec/internal/ims/util/UriGenerator;->getNetworkPreferredUri(Lcom/sec/ims/util/ImsUri$UriType;Ljava/lang/String;Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    goto :goto_4

    .line 1595
    :cond_7
    :goto_2
    invoke-virtual {v4, p2}, Lcom/sec/internal/ims/util/UriGenerator;->getNetworkPreferredUri(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    goto :goto_4

    .line 1571
    .end local v3    # "impu":Lcom/sec/ims/util/ImsUri;
    .end local v4    # "uriGenerator":Lcom/sec/internal/ims/util/UriGenerator;
    .end local v5    # "mno":Lcom/sec/internal/ims/util/Mno;
    :cond_8
    :goto_3
    invoke-static {p2}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    .line 1601
    :goto_4
    invoke-virtual {v0}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private getSmsOverIpDmConfig(I)Z
    .locals 8
    .param p1, "phoneId"    # I

    .line 2272
    const/4 v0, 0x0

    .line 2275
    .local v0, "cursor":Landroid/database/Cursor;
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v1, "content://com.samsung.rcs.dmconfigurationprovider/omadm/./3GPP_IMS/sms_over_ip_network_indication"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 2276
    invoke-virtual {v1}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "simslot"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 2277
    invoke-virtual {v1, v3}, Landroid/net/Uri$Builder;->fragment(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    .line 2275
    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    move-object v0, v1

    .line 2278
    if-eqz v0, :cond_0

    .line 2279
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2280
    const/4 v1, 0x0

    .line 2281
    .local v1, "smsOverIms":Z
    const-string v2, "1"

    const/4 v3, 0x1

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    move v1, v2

    .line 2282
    sget-object v2, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "smsOverIms: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2283
    nop

    .line 2287
    nop

    .line 2288
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 2283
    return v1

    .line 2287
    .end local v1    # "smsOverIms":Z
    :cond_0
    if-eqz v0, :cond_1

    .line 2288
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 2292
    :cond_1
    const/4 v1, 0x0

    return v1

    .line 2287
    :catchall_0
    move-exception v1

    if-eqz v0, :cond_2

    .line 2288
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    :cond_2
    throw v1
.end method

.method private handleEmergencyRegisterDone(Lcom/sec/internal/ims/sms/SmsEvent;)V
    .locals 4
    .param p1, "sms"    # Lcom/sec/internal/ims/sms/SmsEvent;

    .line 1430
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleEmergencyRegisterDone"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1431
    invoke-virtual {p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getEventType()I

    move-result v0

    .line 1432
    .local v0, "phoneId":I
    iget-object v1, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mEmergencyRegiProcessiong:[Z

    aget-boolean v1, v1, v0

    if-eqz v1, :cond_1

    .line 1433
    const/4 v1, 0x6

    invoke-virtual {p0, v1, p1}, Lcom/sec/internal/ims/sms/SmsServiceModule;->removeMessages(ILjava/lang/Object;)V

    .line 1434
    const/4 v2, 0x1

    invoke-virtual {p0, v0, v2}, Lcom/sec/internal/ims/sms/SmsServiceModule;->getImsRegistration(IZ)Lcom/sec/ims/ImsRegistration;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 1435
    iget-object v1, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mEmergencyRegiProcessiong:[Z

    const/4 v2, 0x0

    aput-boolean v2, v1, v0

    .line 1436
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/sms/SmsServiceModule;->sendPendingEmergencySms(I)V

    goto :goto_0

    .line 1438
    :cond_0
    sget-object v2, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v3, "handleEmergencyRegisterDone: Emergency Regi failed."

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1439
    invoke-virtual {p0, v1, p1}, Lcom/sec/internal/ims/sms/SmsServiceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/sms/SmsServiceModule;->sendMessage(Landroid/os/Message;)Z

    .line 1442
    :cond_1
    :goto_0
    return-void
.end method

.method private handleEmergencyRegisterFail(Lcom/sec/internal/ims/sms/SmsEvent;)V
    .locals 3
    .param p1, "sms"    # Lcom/sec/internal/ims/sms/SmsEvent;

    .line 1445
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleEmergencyRegisterFail"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1446
    invoke-virtual {p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getEventType()I

    move-result v0

    .line 1447
    .local v0, "phoneId":I
    iget-object v1, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mEmergencyRegiProcessiong:[Z

    aget-boolean v2, v1, v0

    if-eqz v2, :cond_0

    .line 1448
    const/4 v2, 0x0

    aput-boolean v2, v1, v0

    .line 1449
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/sms/SmsServiceModule;->failPendingEmergencySms(I)V

    .line 1451
    :cond_0
    return-void
.end method

.method private handleSmsEvent(Lcom/sec/internal/ims/sms/SmsEvent;)V
    .locals 3
    .param p1, "event"    # Lcom/sec/internal/ims/sms/SmsEvent;

    .line 663
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleSmsEvent coming "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/sms/SmsEvent;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 664
    invoke-virtual {p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getEventType()I

    move-result v0

    const/16 v1, 0xb

    if-eq v0, v1, :cond_1

    const/16 v1, 0xc

    if-eq v0, v1, :cond_0

    .line 672
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/sms/SmsServiceModule;->onReceiveSmsMessage(Lcom/sec/internal/ims/sms/SmsEvent;)V

    goto :goto_0

    .line 666
    :cond_0
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/sms/SmsServiceModule;->onReceiveNotiInfo(Lcom/sec/internal/ims/sms/SmsEvent;)V

    .line 667
    goto :goto_0

    .line 669
    :cond_1
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/sms/SmsServiceModule;->onReceiveOtherInfo(Lcom/sec/internal/ims/sms/SmsEvent;)V

    .line 670
    nop

    .line 675
    :goto_0
    return-void
.end method

.method private isProhibited(Lcom/sec/ims/ImsRegistration;)Z
    .locals 5
    .param p1, "regInfo"    # Lcom/sec/ims/ImsRegistration;

    .line 2004
    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 2005
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v1

    .line 2006
    .local v1, "rm":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getRegistrationList()Ljava/util/Map;

    move-result-object v2

    .line 2007
    .local v2, "mRegistrationList":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Lcom/sec/ims/ImsRegistration;>;"
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    .line 2008
    .local v3, "profile":Lcom/sec/ims/settings/ImsProfile;
    if-nez v3, :cond_0

    .line 2009
    return v0

    .line 2011
    :cond_0
    invoke-virtual {v3}, Lcom/sec/ims/settings/ImsProfile;->getId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/ims/ImsRegistration;

    .line 2012
    .local v4, "reg":Lcom/sec/ims/ImsRegistration;
    if-eqz v4, :cond_1

    .line 2013
    invoke-virtual {v4}, Lcom/sec/ims/ImsRegistration;->isProhibited()Z

    move-result v0

    invoke-virtual {p1, v0}, Lcom/sec/ims/ImsRegistration;->setProhibited(Z)V

    .line 2014
    invoke-virtual {v4}, Lcom/sec/ims/ImsRegistration;->isProhibited()Z

    move-result v0

    return v0

    .line 2017
    .end local v1    # "rm":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    .end local v2    # "mRegistrationList":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Lcom/sec/ims/ImsRegistration;>;"
    .end local v3    # "profile":Lcom/sec/ims/settings/ImsProfile;
    .end local v4    # "reg":Lcom/sec/ims/ImsRegistration;
    :cond_1
    return v0
.end method

.method private isRegistered(I)Z
    .locals 1
    .param p1, "phoneId"    # I

    .line 2000
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/sms/SmsServiceModule;->getImsRegistration(I)Lcom/sec/ims/ImsRegistration;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private onReceive3GPP2IncomingSms(Lcom/sec/internal/ims/sms/SmsEvent;)V
    .locals 9
    .param p1, "event"    # Lcom/sec/internal/ims/sms/SmsEvent;

    .line 905
    invoke-virtual {p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v0

    .line 906
    .local v0, "reg":Lcom/sec/ims/ImsRegistration;
    const/4 v1, 0x0

    .line 907
    .local v1, "phoneId":I
    if-eqz v0, :cond_0

    .line 908
    invoke-virtual {v0}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v1

    .line 911
    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getData()[B

    move-result-object v2

    const-string v3, "1"

    const/4 v4, 0x1

    if-nez v2, :cond_1

    .line 912
    sget-object v2, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v5, "incoming sms wrong format"

    invoke-static {v2, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 913
    const-string v2, "SSM_onReceive3GPP2IncomingSms_WrongFormat"

    invoke-direct {p0, v3, v2, v4, v1}, Lcom/sec/internal/ims/sms/SmsServiceModule;->sendSMOTInfoToHQM(Ljava/lang/String;Ljava/lang/String;ZI)V

    .line 914
    return-void

    .line 917
    :cond_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getData()[B

    move-result-object v2

    invoke-static {v2}, Lcom/sec/internal/ims/sms/CdmaSmsUtil;->isValid3GPP2PDU([B)Z

    move-result v2

    if-nez v2, :cond_2

    .line 918
    sget-object v2, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v5, "PDU is not valid"

    invoke-static {v2, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 921
    const-string v2, "SSM_onReceive3GPP2IncomingSms_InvalidPdu"

    invoke-direct {p0, v3, v2, v4, v1}, Lcom/sec/internal/ims/sms/SmsServiceModule;->sendSMOTInfoToHQM(Ljava/lang/String;Ljava/lang/String;ZI)V

    .line 922
    return-void

    .line 929
    :cond_2
    :try_start_0
    iget-object v2, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mSmsLogger:Lcom/sec/internal/ims/sms/SmsLogger;

    sget-object v3, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onReceive3GPP2IncomingSms: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v3, v5}, Lcom/sec/internal/ims/sms/SmsLogger;->logAndAdd(Ljava/lang/String;Ljava/lang/String;)V

    .line 930
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v3, 0x2f

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "onReceive3GPP2IncomingSms"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 931
    const v2, 0x50000004

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ","

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/sms/SmsEvent;->toKeyDump()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 933
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 934
    .local v2, "cv":Landroid/content/ContentValues;
    const-string v3, "SMTI"

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v2, v3, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 935
    const-string/jumbo v3, "send_mode"

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v2, v3, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 936
    const-string/jumbo v3, "overwrite_mode"

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 937
    iget-object v3, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mContext:Landroid/content/Context;

    const-string v4, "DRCS"

    invoke-static {v1, v3, v4, v2}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->storeLogToAgent(ILandroid/content/Context;Ljava/lang/String;Landroid/content/ContentValues;)V

    .line 938
    sget-object v3, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v4, "[SMS BigData] send dailyreport SMS MT IMS(SMTI)"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 939
    iget-object v3, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 940
    iget-object v3, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/RemoteCallbackList;

    .line 941
    .local v3, "listeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Lcom/sec/ims/sms/ISmsServiceEventListener;>;"
    invoke-virtual {v3}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v4

    .line 942
    .local v4, "i":I
    :goto_0
    if-lez v4, :cond_3

    .line 943
    add-int/lit8 v4, v4, -0x1

    .line 944
    sget-object v5, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "notify to listeners "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v7

    check-cast v7, Lcom/sec/ims/sms/ISmsServiceEventListener;

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 945
    invoke-virtual {v3, v4}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v5

    check-cast v5, Lcom/sec/ims/sms/ISmsServiceEventListener;

    invoke-virtual {p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getMessageID()I

    move-result v6

    .line 946
    invoke-virtual {p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getContentType()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getData()[B

    move-result-object v8

    .line 945
    invoke-interface {v5, v6, v7, v8}, Lcom/sec/ims/sms/ISmsServiceEventListener;->onReceiveIncomingSMS(ILjava/lang/String;[B)V

    goto :goto_0

    .line 948
    :cond_3
    invoke-virtual {v3}, Landroid/os/RemoteCallbackList;->finishBroadcast()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 952
    .end local v2    # "cv":Landroid/content/ContentValues;
    .end local v3    # "listeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Lcom/sec/ims/sms/ISmsServiceEventListener;>;"
    .end local v4    # "i":I
    :cond_4
    goto :goto_1

    .line 950
    :catch_0
    move-exception v2

    .line 951
    .local v2, "e":Landroid/os/RemoteException;
    invoke-virtual {v2}, Landroid/os/RemoteException;->printStackTrace()V

    .line 953
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_1
    return-void
.end method

.method private onReceive3GPP2SmsAck(Lcom/sec/internal/ims/sms/SmsEvent;)Z
    .locals 12
    .param p1, "event"    # Lcom/sec/internal/ims/sms/SmsEvent;

    .line 1289
    invoke-virtual {p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getReasonCode()I

    move-result v6

    .line 1291
    .local v6, "reasonCode":I
    const/4 v7, 0x1

    const/16 v0, 0x64

    if-ne v6, v0, :cond_0

    .line 1292
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onReceive3GPP2SmsAck skip 100 Trying SIP message."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1293
    return v7

    .line 1296
    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v8

    .line 1297
    .local v8, "reg":Lcom/sec/ims/ImsRegistration;
    const/4 v0, 0x0

    .line 1298
    .local v0, "phoneId":I
    if-eqz v8, :cond_1

    .line 1299
    invoke-virtual {v8}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v0

    move v9, v0

    goto :goto_0

    .line 1298
    :cond_1
    move v9, v0

    .line 1302
    .end local v0    # "phoneId":I
    .local v9, "phoneId":I
    :goto_0
    const/4 v3, 0x0

    const/4 v4, 0x1

    const-string v1, "1"

    move-object v0, p0

    move v2, v6

    move v5, v9

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/sms/SmsServiceModule;->sendISMOInfoToHQM(Ljava/lang/String;ILjava/lang/String;ZI)V

    .line 1305
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x2f

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onReceive3GPP2SmsAck"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1306
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1307
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/RemoteCallbackList;

    move-object v10, v0

    .line 1308
    .local v10, "listeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Lcom/sec/ims/sms/ISmsServiceEventListener;>;"
    invoke-virtual {v10}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 1309
    .local v0, "i":I
    :goto_1
    if-lez v0, :cond_2

    .line 1310
    add-int/lit8 v11, v0, -0x1

    .line 1311
    .end local v0    # "i":I
    .local v11, "i":I
    invoke-virtual {v10, v11}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Lcom/sec/ims/sms/ISmsServiceEventListener;

    iget v1, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->m3GPP2SendingMsgId:I

    .line 1312
    invoke-virtual {p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getContentType()Ljava/lang/String;

    move-result-object v3

    .line 1313
    invoke-virtual {p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getData()[B

    move-result-object v4

    invoke-virtual {p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getRetryAfter()I

    move-result v5

    .line 1311
    move v2, v6

    invoke-interface/range {v0 .. v5}, Lcom/sec/ims/sms/ISmsServiceEventListener;->onReceiveSMSAck(IILjava/lang/String;[BI)V

    move v0, v11

    goto :goto_1

    .line 1315
    .end local v11    # "i":I
    .restart local v0    # "i":I
    :cond_2
    invoke-virtual {v10}, Landroid/os/RemoteCallbackList;->finishBroadcast()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1319
    .end local v0    # "i":I
    .end local v10    # "listeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Lcom/sec/ims/sms/ISmsServiceEventListener;>;"
    :cond_3
    goto :goto_2

    .line 1317
    :catch_0
    move-exception v0

    .line 1318
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 1320
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_2
    return v7
.end method

.method private onReceive3GPPIncomingSms(Lcom/sec/internal/ims/sms/SmsEvent;)V
    .locals 16
    .param p1, "event"    # Lcom/sec/internal/ims/sms/SmsEvent;

    .line 797
    move-object/from16 v1, p0

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v2

    .line 798
    .local v2, "reg":Lcom/sec/ims/ImsRegistration;
    const/4 v0, 0x0

    .line 799
    .local v0, "phoneId":I
    if-eqz v2, :cond_0

    .line 800
    invoke-virtual {v2}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v0

    move v3, v0

    goto :goto_0

    .line 799
    :cond_0
    move v3, v0

    .line 803
    .end local v0    # "phoneId":I
    .local v3, "phoneId":I
    :goto_0
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getData()[B

    move-result-object v0

    const-string v4, "1"

    const/4 v5, 0x1

    if-eqz v0, :cond_c

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getCallID()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_c

    .line 804
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getSmscAddr()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    goto/16 :goto_4

    .line 810
    :cond_1
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getData()[B

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/sms/GsmSmsUtil;->get3gppTpduFromPdu([B)[B

    move-result-object v6

    .line 811
    .local v6, "tPdu":[B
    const/4 v0, 0x0

    if-nez v6, :cond_4

    .line 812
    sget-object v7, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "incoming tpdu is null. send RP Error report"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getCallID()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "] SmscAddr ["

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 813
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getSmscAddr()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "]"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 812
    invoke-static {v7, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 815
    const-string v7, "SSM_onReceive3GPPIncomingSms_tPduNull"

    invoke-direct {v1, v4, v7, v5, v3}, Lcom/sec/internal/ims/sms/SmsServiceModule;->sendSMOTInfoToHQM(Ljava/lang/String;Ljava/lang/String;ZI)V

    .line 816
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getSmscAddr()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/sec/internal/ims/sms/GsmSmsUtil;->trimSipAddr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 817
    .local v4, "trimSmscAddr":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getData()[B

    move-result-object v5

    invoke-static {v5}, Lcom/sec/internal/ims/sms/GsmSmsUtil;->makeRPErrorPdu([B)[B

    move-result-object v5

    .line 818
    .local v5, "deliverPdu":[B
    if-nez v5, :cond_2

    .line 819
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v7, "failed to make RP Error report"

    invoke-static {v0, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 820
    return-void

    .line 822
    :cond_2
    const-string v7, "application/vnd.3gpp.sms"

    iput-object v7, v1, Lcom/sec/internal/ims/sms/SmsServiceModule;->mLastMOContentType:Ljava/lang/String;

    .line 823
    iget-object v7, v1, Lcom/sec/internal/ims/sms/SmsServiceModule;->mImsService:Lcom/sec/internal/ims/sms/ISmsServiceInterface;

    invoke-direct {v1, v2}, Lcom/sec/internal/ims/sms/SmsServiceModule;->getLocalUri(Lcom/sec/ims/ImsRegistration;)Ljava/lang/String;

    move-result-object v9

    const/4 v12, 0x1

    .line 824
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getCallID()Ljava/lang/String;

    move-result-object v13

    const/4 v14, 0x0

    .line 825
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v8

    if-eqz v8, :cond_3

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v0

    :cond_3
    move v15, v0

    .line 823
    const-string v10, "application/vnd.3gpp.sms"

    move-object v8, v4

    move-object v11, v5

    invoke-interface/range {v7 .. v15}, Lcom/sec/internal/ims/sms/ISmsServiceInterface;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[BZLjava/lang/String;II)V

    .line 826
    return-void

    .line 829
    .end local v4    # "trimSmscAddr":Ljava/lang/String;
    .end local v5    # "deliverPdu":[B
    :cond_4
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getData()[B

    move-result-object v7

    array-length v7, v7

    if-gt v7, v5, :cond_5

    .line 830
    const-string v0, "SSM_onReceive3GPPIncomingSms_DataError"

    invoke-direct {v1, v4, v0, v5, v3}, Lcom/sec/internal/ims/sms/SmsServiceModule;->sendSMOTInfoToHQM(Ljava/lang/String;Ljava/lang/String;ZI)V

    .line 831
    return-void

    .line 834
    :cond_5
    new-instance v4, Lcom/sec/internal/ims/sms/SmsEvent;

    invoke-direct {v4}, Lcom/sec/internal/ims/sms/SmsEvent;-><init>()V

    .line 835
    .local v4, "incomingMessage":Lcom/sec/internal/ims/sms/SmsEvent;
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getContentType()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Lcom/sec/internal/ims/sms/SmsEvent;->setContentType(Ljava/lang/String;)V

    .line 836
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getData()[B

    move-result-object v7

    aget-byte v7, v7, v5

    and-int/lit16 v7, v7, 0xff

    invoke-virtual {v4, v7}, Lcom/sec/internal/ims/sms/SmsEvent;->setRpRef(I)V

    .line 837
    nop

    .line 838
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getSmscAddr()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/sec/internal/ims/sms/GsmSmsUtil;->removeDisplayName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 837
    invoke-static {v7}, Lcom/sec/internal/ims/sms/GsmSmsUtil;->trimSipAddr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Lcom/sec/internal/ims/sms/SmsEvent;->setSmscAddr(Ljava/lang/String;)V

    .line 839
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getMessageID()I

    move-result v7

    and-int/lit16 v7, v7, 0xff

    invoke-virtual {v4, v7}, Lcom/sec/internal/ims/sms/SmsEvent;->setMessageID(I)V

    .line 840
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getCallID()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Lcom/sec/internal/ims/sms/SmsEvent;->setCallID(Ljava/lang/String;)V

    .line 841
    invoke-virtual {v4, v6}, Lcom/sec/internal/ims/sms/SmsEvent;->setData([B)V

    .line 843
    invoke-virtual {v4}, Lcom/sec/internal/ims/sms/SmsEvent;->getRpRef()I

    move-result v7

    const/4 v8, -0x1

    if-eq v7, v8, :cond_9

    invoke-virtual {v4}, Lcom/sec/internal/ims/sms/SmsEvent;->getSmscAddr()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_9

    .line 844
    invoke-static {v6}, Lcom/sec/internal/ims/sms/GsmSmsUtil;->isStatusReport([B)Z

    move-result v7

    const-wide/32 v8, 0x2bf20

    if-ne v7, v5, :cond_6

    .line 846
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/sms/SmsServiceModule;->getNewMsgId()I

    move-result v0

    and-int/lit16 v0, v0, 0xff

    invoke-virtual {v4, v0}, Lcom/sec/internal/ims/sms/SmsEvent;->setMessageID(I)V

    .line 847
    const/16 v0, 0x68

    invoke-virtual {v4, v0}, Lcom/sec/internal/ims/sms/SmsEvent;->setState(I)V

    .line 849
    iget-object v0, v1, Lcom/sec/internal/ims/sms/SmsServiceModule;->mTimeoutHandler:Landroid/os/Handler;

    if-eqz v0, :cond_8

    .line 850
    nop

    .line 851
    invoke-virtual {v0, v5, v4}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v7

    .line 850
    invoke-virtual {v0, v7, v8, v9}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_1

    .line 856
    :cond_6
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/sms/SmsServiceModule;->getNewMsgId()I

    move-result v7

    and-int/lit16 v7, v7, 0xff

    invoke-virtual {v4, v7}, Lcom/sec/internal/ims/sms/SmsEvent;->setMessageID(I)V

    .line 857
    const/16 v7, 0x67

    invoke-virtual {v4, v7}, Lcom/sec/internal/ims/sms/SmsEvent;->setState(I)V

    .line 858
    sget-object v7, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Incoming SMS new setMessageID : "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Lcom/sec/internal/ims/sms/SmsEvent;->getMessageID()I

    move-result v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v7, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 860
    invoke-static {v6}, Lcom/sec/internal/ims/sms/GsmSmsUtil;->getTPPidDcsFromPdu([B)[B

    move-result-object v7

    .line 861
    .local v7, "tpPidDcs":[B
    if-eqz v7, :cond_7

    .line 862
    aget-byte v0, v7, v0

    invoke-virtual {v4, v0}, Lcom/sec/internal/ims/sms/SmsEvent;->setTpPid(I)V

    .line 863
    aget-byte v0, v7, v5

    invoke-virtual {v4, v0}, Lcom/sec/internal/ims/sms/SmsEvent;->setTpDcs(I)V

    .line 864
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Incoming SMS TpPid : "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Lcom/sec/internal/ims/sms/SmsEvent;->getTpPid()I

    move-result v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v0, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 865
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Incoming SMS TpDcs : "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Lcom/sec/internal/ims/sms/SmsEvent;->getTpDcs()I

    move-result v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v0, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 868
    :cond_7
    iget-object v0, v1, Lcom/sec/internal/ims/sms/SmsServiceModule;->mTimeoutHandler:Landroid/os/Handler;

    if-eqz v0, :cond_8

    .line 869
    nop

    .line 870
    invoke-virtual {v0, v5, v4}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v10

    .line 869
    invoke-virtual {v0, v10, v8, v9}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 874
    .end local v7    # "tpPidDcs":[B
    :cond_8
    :goto_1
    iget-object v0, v1, Lcom/sec/internal/ims/sms/SmsServiceModule;->mPendingQueue:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v4}, Lcom/sec/internal/ims/sms/SmsEvent;->getMessageID()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v0, v7, v4}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 878
    :cond_9
    :try_start_0
    iget-object v0, v1, Lcom/sec/internal/ims/sms/SmsServiceModule;->mSmsLogger:Lcom/sec/internal/ims/sms/SmsLogger;

    sget-object v7, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "onReceive3GPPIncomingSms: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v7, v8}, Lcom/sec/internal/ims/sms/SmsLogger;->logAndAdd(Ljava/lang/String;Ljava/lang/String;)V

    .line 879
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v7, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v7, 0x2f

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v7, "onReceive3GPPIncomingSms"

    invoke-static {v0, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 880
    const v0, 0x50000003

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ","

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Lcom/sec/internal/ims/sms/SmsEvent;->toKeyDump()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 882
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 883
    .local v0, "cv":Landroid/content/ContentValues;
    const-string v7, "SMTI"

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v0, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 884
    const-string/jumbo v7, "send_mode"

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v0, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 885
    const-string/jumbo v7, "overwrite_mode"

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v0, v7, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 886
    iget-object v5, v1, Lcom/sec/internal/ims/sms/SmsServiceModule;->mContext:Landroid/content/Context;

    const-string v7, "DRCS"

    invoke-static {v3, v5, v7, v0}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->storeLogToAgent(ILandroid/content/Context;Ljava/lang/String;Landroid/content/ContentValues;)V

    .line 887
    sget-object v5, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v7, "[SMS BigData] send dailyreport SMS MT IMS(SMTI)"

    invoke-static {v5, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 888
    iget-object v5, v1, Lcom/sec/internal/ims/sms/SmsServiceModule;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_b

    .line 889
    iget-object v5, v1, Lcom/sec/internal/ims/sms/SmsServiceModule;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/RemoteCallbackList;

    .line 890
    .local v5, "listeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Lcom/sec/ims/sms/ISmsServiceEventListener;>;"
    invoke-virtual {v5}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v7

    .line 891
    .local v7, "i":I
    :goto_2
    if-lez v7, :cond_a

    .line 892
    add-int/lit8 v7, v7, -0x1

    .line 893
    sget-object v8, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "notify to listeners "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v10

    check-cast v10, Lcom/sec/ims/sms/ISmsServiceEventListener;

    invoke-virtual {v10}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 894
    invoke-virtual {v5, v7}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v8

    check-cast v8, Lcom/sec/ims/sms/ISmsServiceEventListener;

    invoke-virtual {v4}, Lcom/sec/internal/ims/sms/SmsEvent;->getMessageID()I

    move-result v9

    .line 895
    invoke-virtual {v4}, Lcom/sec/internal/ims/sms/SmsEvent;->getContentType()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v4}, Lcom/sec/internal/ims/sms/SmsEvent;->getData()[B

    move-result-object v11

    .line 894
    invoke-interface {v8, v9, v10, v11}, Lcom/sec/ims/sms/ISmsServiceEventListener;->onReceiveIncomingSMS(ILjava/lang/String;[B)V

    goto :goto_2

    .line 897
    :cond_a
    invoke-virtual {v5}, Landroid/os/RemoteCallbackList;->finishBroadcast()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 901
    .end local v0    # "cv":Landroid/content/ContentValues;
    .end local v5    # "listeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Lcom/sec/ims/sms/ISmsServiceEventListener;>;"
    .end local v7    # "i":I
    :cond_b
    goto :goto_3

    .line 899
    :catch_0
    move-exception v0

    .line 900
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 902
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_3
    return-void

    .line 805
    .end local v4    # "incomingMessage":Lcom/sec/internal/ims/sms/SmsEvent;
    .end local v6    # "tPdu":[B
    :cond_c
    :goto_4
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v6, "incoming sms wrong format"

    invoke-static {v0, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 806
    const-string v0, "SSM_onReceive3GPPIncomingSms_WrongFormat"

    invoke-direct {v1, v4, v0, v5, v3}, Lcom/sec/internal/ims/sms/SmsServiceModule;->sendSMOTInfoToHQM(Ljava/lang/String;Ljava/lang/String;ZI)V

    .line 807
    return-void
.end method

.method private onReceive3GPPSmsAck(Lcom/sec/internal/ims/sms/SmsEvent;)Z
    .locals 22
    .param p1, "event"    # Lcom/sec/internal/ims/sms/SmsEvent;

    .line 1204
    move-object/from16 v7, p0

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v8

    .line 1205
    .local v8, "reg":Lcom/sec/ims/ImsRegistration;
    const/4 v0, 0x0

    .line 1206
    .local v0, "phoneId":I
    if-eqz v8, :cond_0

    .line 1207
    invoke-virtual {v8}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v0

    move v9, v0

    goto :goto_0

    .line 1206
    :cond_0
    move v9, v0

    .line 1210
    .end local v0    # "phoneId":I
    .local v9, "phoneId":I
    :goto_0
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getData()[B

    move-result-object v0

    const/4 v10, 0x0

    if-eqz v0, :cond_b

    .line 1211
    const/4 v0, 0x0

    .line 1212
    .local v0, "pendingMessage":Lcom/sec/internal/ims/sms/SmsEvent;
    const/4 v1, -0x1

    .line 1213
    .local v1, "pending":I
    const/4 v2, -0x1

    .line 1215
    .local v2, "pendingState":I
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getData()[B

    move-result-object v3

    array-length v3, v3

    if-lez v3, :cond_1

    .line 1216
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getData()[B

    move-result-object v3

    invoke-direct {v7, v3}, Lcom/sec/internal/ims/sms/SmsServiceModule;->getMessageIdByPdu([B)I

    move-result v1

    .line 1217
    iget-object v3, v7, Lcom/sec/internal/ims/sms/SmsServiceModule;->mPendingQueue:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object v0, v3

    check-cast v0, Lcom/sec/internal/ims/sms/SmsEvent;

    move-object v11, v0

    move v12, v1

    goto :goto_1

    .line 1215
    :cond_1
    move-object v11, v0

    move v12, v1

    .line 1220
    .end local v0    # "pendingMessage":Lcom/sec/internal/ims/sms/SmsEvent;
    .end local v1    # "pending":I
    .local v11, "pendingMessage":Lcom/sec/internal/ims/sms/SmsEvent;
    .local v12, "pending":I
    :goto_1
    if-nez v11, :cond_2

    .line 1221
    iget-object v0, v7, Lcom/sec/internal/ims/sms/SmsServiceModule;->mSmsLogger:Lcom/sec/internal/ims/sms/SmsLogger;

    sget-object v1, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "unexpected SUBMIT report - pendingMessage is null"

    invoke-virtual {v0, v1, v3}, Lcom/sec/internal/ims/sms/SmsLogger;->logAndAdd(Ljava/lang/String;Ljava/lang/String;)V

    .line 1222
    return v10

    .line 1225
    :cond_2
    invoke-virtual {v11}, Lcom/sec/internal/ims/sms/SmsEvent;->getState()I

    move-result v13

    .line 1226
    .end local v2    # "pendingState":I
    .local v13, "pendingState":I
    const/16 v0, 0x64

    if-lt v13, v0, :cond_a

    const/16 v0, 0x66

    if-le v13, v0, :cond_3

    move-object/from16 v1, p1

    goto/16 :goto_7

    .line 1233
    :cond_3
    iget-object v0, v7, Lcom/sec/internal/ims/sms/SmsServiceModule;->mTimeoutHandler:Landroid/os/Handler;

    const/4 v14, 0x1

    if-eqz v0, :cond_4

    .line 1234
    invoke-virtual {v0, v14, v11}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    .line 1235
    iget-boolean v0, v7, Lcom/sec/internal/ims/sms/SmsServiceModule;->mIsRetryIfNoSubmitReport:Z

    if-eqz v0, :cond_4

    .line 1236
    iget-object v0, v7, Lcom/sec/internal/ims/sms/SmsServiceModule;->mTimeoutHandler:Landroid/os/Handler;

    const/4 v1, 0x2

    invoke-virtual {v0, v1, v11}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    .line 1240
    :cond_4
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getData()[B

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/sms/GsmSmsUtil;->get3gppTpduFromPdu([B)[B

    move-result-object v0

    invoke-virtual {v11, v0}, Lcom/sec/internal/ims/sms/SmsEvent;->setData([B)V

    .line 1241
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getContentType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Lcom/sec/internal/ims/sms/SmsEvent;->setContentType(Ljava/lang/String;)V

    .line 1242
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getRetryAfter()I

    move-result v0

    invoke-virtual {v11, v0}, Lcom/sec/internal/ims/sms/SmsEvent;->setRetryAfter(I)V

    .line 1244
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getContentType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getData()[B

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/sms/GsmSmsUtil;->get3gppRPError(Ljava/lang/String;[B)I

    move-result v15

    .line 1245
    .local v15, "errCode":I
    if-lez v15, :cond_5

    .line 1246
    const/4 v3, 0x0

    new-array v0, v14, [Ljava/lang/Object;

    int-to-byte v1, v15

    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    aput-object v1, v0, v10

    const-string v1, "%02X"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    const-string v2, "2"

    move-object/from16 v1, p0

    move v6, v9

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/sms/SmsServiceModule;->sendISMOInfoToHQM(Ljava/lang/String;ILjava/lang/String;ZI)V

    .line 1247
    invoke-static {v15}, Lcom/sec/internal/ims/sms/GsmSmsUtil;->getRilRPErrCode(I)I

    move-result v0

    invoke-virtual {v11, v0}, Lcom/sec/internal/ims/sms/SmsEvent;->setReasonCode(I)V

    goto :goto_2

    .line 1249
    :cond_5
    const/4 v3, 0x0

    const/4 v5, 0x1

    const-string v2, "0"

    const-string v4, "00"

    move-object/from16 v1, p0

    move v6, v9

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/sms/SmsServiceModule;->sendISMOInfoToHQM(Ljava/lang/String;ILjava/lang/String;ZI)V

    .line 1250
    invoke-virtual {v11, v10}, Lcom/sec/internal/ims/sms/SmsEvent;->setReasonCode(I)V

    .line 1253
    :goto_2
    iget-object v0, v7, Lcom/sec/internal/ims/sms/SmsServiceModule;->mSmsLogger:Lcom/sec/internal/ims/sms/SmsLogger;

    sget-object v1, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onReceive3GPPSmsAck: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/sms/SmsLogger;->logAndAdd(Ljava/lang/String;Ljava/lang/String;)V

    .line 1254
    const v0, 0x50000005

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Lcom/sec/internal/ims/sms/SmsEvent;->toKeyDump()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 1255
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getContentType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getData()[B

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/sms/GsmSmsUtil;->isAck(Ljava/lang/String;[B)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 1256
    iget-object v1, v7, Lcom/sec/internal/ims/sms/SmsServiceModule;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    monitor-enter v1

    .line 1258
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x2f

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "onReceive3GPPSmsAck"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1259
    iget-object v0, v7, Lcom/sec/internal/ims/sms/SmsServiceModule;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 1260
    iget-object v0, v7, Lcom/sec/internal/ims/sms/SmsServiceModule;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/RemoteCallbackList;

    .line 1262
    .local v0, "listeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Lcom/sec/ims/sms/ISmsServiceEventListener;>;"
    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v2

    .line 1263
    .local v2, "i":I
    :goto_3
    if-lez v2, :cond_6

    .line 1264
    add-int/lit8 v2, v2, -0x1

    .line 1265
    invoke-virtual {v0, v2}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v3

    move-object/from16 v16, v3

    check-cast v16, Lcom/sec/ims/sms/ISmsServiceEventListener;

    .line 1266
    invoke-virtual {v11}, Lcom/sec/internal/ims/sms/SmsEvent;->getTpMr()I

    move-result v17

    invoke-virtual {v11}, Lcom/sec/internal/ims/sms/SmsEvent;->getReasonCode()I

    move-result v18

    .line 1267
    invoke-virtual {v11}, Lcom/sec/internal/ims/sms/SmsEvent;->getContentType()Ljava/lang/String;

    move-result-object v19

    invoke-virtual {v11}, Lcom/sec/internal/ims/sms/SmsEvent;->getData()[B

    move-result-object v20

    .line 1268
    invoke-virtual {v11}, Lcom/sec/internal/ims/sms/SmsEvent;->getRetryAfter()I

    move-result v21

    .line 1265
    invoke-interface/range {v16 .. v21}, Lcom/sec/ims/sms/ISmsServiceEventListener;->onReceiveSMSAck(IILjava/lang/String;[BI)V

    goto :goto_3

    .line 1270
    :cond_6
    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->finishBroadcast()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_4

    .line 1277
    .end local v0    # "listeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Lcom/sec/ims/sms/ISmsServiceEventListener;>;"
    .end local v2    # "i":I
    :catchall_0
    move-exception v0

    goto :goto_6

    .line 1274
    :catch_0
    move-exception v0

    .line 1275
    .local v0, "e":Ljava/lang/IllegalStateException;
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->printStackTrace()V

    goto :goto_5

    .line 1272
    .end local v0    # "e":Ljava/lang/IllegalStateException;
    :catch_1
    move-exception v0

    .line 1273
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 1276
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_7
    :goto_4
    nop

    .line 1277
    :goto_5
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1278
    const/4 v0, -0x1

    iput v0, v7, Lcom/sec/internal/ims/sms/SmsServiceModule;->m3GPP2SendingMsgId:I

    .line 1279
    return v14

    .line 1277
    :goto_6
    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0

    .line 1281
    :cond_8
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getTpMr()I

    move-result v0

    if-nez v0, :cond_9

    .line 1282
    invoke-virtual {v11}, Lcom/sec/internal/ims/sms/SmsEvent;->getTpMr()I

    move-result v0

    move-object/from16 v1, p1

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/sms/SmsEvent;->setTpMr(I)V

    goto :goto_8

    .line 1281
    :cond_9
    move-object/from16 v1, p1

    goto :goto_8

    .line 1226
    .end local v15    # "errCode":I
    :cond_a
    move-object/from16 v1, p1

    .line 1228
    :goto_7
    iget-object v0, v7, Lcom/sec/internal/ims/sms/SmsServiceModule;->mSmsLogger:Lcom/sec/internal/ims/sms/SmsLogger;

    sget-object v2, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "unexpected SUBMIT report - pendingState is "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/sec/internal/ims/sms/SmsLogger;->logAndAdd(Ljava/lang/String;Ljava/lang/String;)V

    .line 1229
    iget-object v0, v7, Lcom/sec/internal/ims/sms/SmsServiceModule;->mPendingQueue:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2, v11}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1230
    return v10

    .line 1210
    .end local v11    # "pendingMessage":Lcom/sec/internal/ims/sms/SmsEvent;
    .end local v12    # "pending":I
    .end local v13    # "pendingState":I
    :cond_b
    move-object/from16 v1, p1

    .line 1285
    :goto_8
    return v10
.end method

.method private onReceive3GPPSmsRpError(Lcom/sec/internal/ims/sms/SmsEvent;)Z
    .locals 9
    .param p1, "event"    # Lcom/sec/internal/ims/sms/SmsEvent;

    .line 1160
    invoke-virtual {p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v0

    .line 1161
    .local v0, "reg":Lcom/sec/ims/ImsRegistration;
    const/4 v1, 0x0

    .line 1162
    .local v1, "phoneId":I
    if-eqz v0, :cond_0

    .line 1163
    invoke-virtual {v0}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v1

    .line 1166
    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getData()[B

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_5

    .line 1167
    const/4 v2, 0x0

    .line 1168
    .local v2, "pendingMessage":Lcom/sec/internal/ims/sms/SmsEvent;
    const/4 v4, -0x1

    .line 1170
    .local v4, "pending":I
    invoke-virtual {p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getData()[B

    move-result-object v5

    array-length v5, v5

    if-lez v5, :cond_1

    .line 1171
    invoke-virtual {p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getData()[B

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/sec/internal/ims/sms/SmsServiceModule;->getMessageIdByPdu([B)I

    move-result v4

    .line 1172
    iget-object v5, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mPendingQueue:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    move-object v2, v5

    check-cast v2, Lcom/sec/internal/ims/sms/SmsEvent;

    .line 1175
    :cond_1
    if-nez v2, :cond_2

    .line 1176
    sget-object v5, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v6, "unexpected RP-ERROR"

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1177
    return v3

    .line 1180
    :cond_2
    iget-object v5, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mSmsLogger:Lcom/sec/internal/ims/sms/SmsLogger;

    sget-object v6, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "onReceive3GPPSmsRpError: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lcom/sec/internal/ims/sms/SmsLogger;->logAndAdd(Ljava/lang/String;Ljava/lang/String;)V

    .line 1181
    const v5, 0x50000006

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ","

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/internal/ims/sms/SmsEvent;->toKeyDump()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 1182
    iget-object v5, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mTimeoutHandler:Landroid/os/Handler;

    const/4 v6, 0x1

    if-eqz v5, :cond_3

    .line 1183
    invoke-virtual {v5, v6, v2}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    .line 1184
    iget-boolean v5, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mIsRetryIfNoSubmitReport:Z

    if-eqz v5, :cond_3

    .line 1185
    iget-object v5, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mTimeoutHandler:Landroid/os/Handler;

    const/4 v7, 0x2

    invoke-virtual {v5, v7, v2}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    .line 1189
    :cond_3
    iget v5, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mRetransCount:I

    if-ge v5, v6, :cond_5

    .line 1190
    sget-object v3, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v5, "retry to send message on RP-ERROR"

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1191
    iget-object v3, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mTimeoutHandler:Landroid/os/Handler;

    if-eqz v3, :cond_4

    .line 1192
    const/4 v5, 0x3

    .line 1193
    invoke-virtual {v3, v5, v2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v5

    .line 1192
    invoke-virtual {v3, v5}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 1196
    :cond_4
    iget-object v3, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mPendingQueue:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2}, Lcom/sec/internal/ims/sms/SmsEvent;->getMessageID()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v5, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1197
    return v6

    .line 1200
    .end local v2    # "pendingMessage":Lcom/sec/internal/ims/sms/SmsEvent;
    .end local v4    # "pending":I
    :cond_5
    return v3
.end method

.method private onReceiveNotiInfo(Lcom/sec/internal/ims/sms/SmsEvent;)V
    .locals 4
    .param p1, "event"    # Lcom/sec/internal/ims/sms/SmsEvent;

    .line 1324
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onReceiveNotiInfo"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1325
    invoke-virtual {p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getMessageID()I

    move-result v0

    .line 1327
    .local v0, "messageId":I
    if-gez v0, :cond_0

    .line 1328
    sget-object v1, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "wrong notification"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1329
    return-void

    .line 1332
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mPendingQueue:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/sms/SmsEvent;

    .line 1333
    .local v1, "pendingEvent":Lcom/sec/internal/ims/sms/SmsEvent;
    if-eqz v1, :cond_3

    .line 1334
    invoke-virtual {v1}, Lcom/sec/internal/ims/sms/SmsEvent;->getState()I

    move-result v2

    const/16 v3, 0x64

    if-eq v2, v3, :cond_2

    const/16 v3, 0x69

    if-eq v2, v3, :cond_1

    goto :goto_0

    .line 1342
    :cond_1
    const/16 v2, 0x6a

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/sms/SmsEvent;->setState(I)V

    .line 1343
    invoke-virtual {p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getCallID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/sms/SmsEvent;->setCallID(Ljava/lang/String;)V

    .line 1344
    iget-object v2, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mPendingQueue:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1345
    goto :goto_0

    .line 1336
    :cond_2
    const/16 v2, 0x65

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/sms/SmsEvent;->setState(I)V

    .line 1337
    invoke-virtual {p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getCallID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/sms/SmsEvent;->setCallID(Ljava/lang/String;)V

    .line 1338
    iget-object v2, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mPendingQueue:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1339
    nop

    .line 1350
    :goto_0
    return-void

    .line 1352
    :cond_3
    sget-object v2, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v3, "no pending message"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1353
    return-void
.end method

.method private onReceiveOtherInfo(Lcom/sec/internal/ims/sms/SmsEvent;)V
    .locals 12
    .param p1, "event"    # Lcom/sec/internal/ims/sms/SmsEvent;

    .line 1356
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v7, "onReceiveOtherInfo"

    invoke-static {v0, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1357
    invoke-virtual {p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getMessageID()I

    move-result v8

    .line 1358
    .local v8, "messageId":I
    invoke-virtual {p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getContentType()Ljava/lang/String;

    move-result-object v9

    .line 1360
    .local v9, "contentType":Ljava/lang/String;
    if-gez v8, :cond_0

    .line 1361
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "wrong info message"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1362
    return-void

    .line 1365
    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getReasonCode()I

    move-result v0

    const/16 v1, 0x3e7

    if-eq v0, v1, :cond_1

    goto/16 :goto_2

    .line 1367
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "cannot send message as NOTI_DEREGISTERED"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1369
    invoke-virtual {p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v10

    .line 1370
    .local v10, "reg":Lcom/sec/ims/ImsRegistration;
    const/4 v0, 0x0

    .line 1371
    .local v0, "phoneId":I
    if-eqz v10, :cond_2

    .line 1372
    invoke-virtual {v10}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v0

    move v11, v0

    goto :goto_0

    .line 1371
    :cond_2
    move v11, v0

    .line 1375
    .end local v0    # "phoneId":I
    .local v11, "phoneId":I
    :goto_0
    const-string v0, "application/vnd.3gpp.sms"

    invoke-virtual {v9, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1376
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mPendingQueue:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/sms/SmsEvent;

    .line 1377
    .local v0, "sendMessage":Lcom/sec/internal/ims/sms/SmsEvent;
    if-nez v0, :cond_3

    .line 1378
    sget-object v1, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "no pending message"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1379
    return-void

    .line 1381
    :cond_3
    sget-object v2, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "remove pending message"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1382
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/sms/SmsEvent;->setReasonCode(I)V

    .line 1383
    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/sms/SmsEvent;->setRetryAfter(I)V

    .line 1384
    iput v8, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->m3GPP2SendingMsgId:I

    .line 1387
    .end local v0    # "sendMessage":Lcom/sec/internal/ims/sms/SmsEvent;
    :cond_4
    const/16 v3, 0x3e7

    const/4 v4, 0x0

    const/4 v5, 0x0

    const-string v2, "1"

    move-object v1, p0

    move v6, v11

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/sms/SmsServiceModule;->sendISMOInfoToHQM(Ljava/lang/String;ILjava/lang/String;ZI)V

    .line 1389
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x2f

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1390
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 1391
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/RemoteCallbackList;

    .line 1392
    .local v0, "listeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Lcom/sec/ims/sms/ISmsServiceEventListener;>;"
    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v1

    .line 1393
    .local v1, "i":I
    :goto_1
    if-lez v1, :cond_5

    .line 1394
    add-int/lit8 v7, v1, -0x1

    .line 1395
    .end local v1    # "i":I
    .local v7, "i":I
    invoke-virtual {v0, v7}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v1

    check-cast v1, Lcom/sec/ims/sms/ISmsServiceEventListener;

    const/16 v3, 0x3e7

    const/4 v5, 0x0

    const/4 v6, -0x1

    move v2, v8

    move-object v4, v9

    invoke-interface/range {v1 .. v6}, Lcom/sec/ims/sms/ISmsServiceEventListener;->onReceiveSMSAck(IILjava/lang/String;[BI)V

    move v1, v7

    goto :goto_1

    .line 1398
    .end local v7    # "i":I
    .restart local v1    # "i":I
    :cond_5
    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->finishBroadcast()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1402
    .end local v0    # "listeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Lcom/sec/ims/sms/ISmsServiceEventListener;>;"
    .end local v1    # "i":I
    :cond_6
    goto :goto_2

    .line 1400
    :catch_0
    move-exception v0

    .line 1401
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 1403
    .end local v0    # "e":Landroid/os/RemoteException;
    nop

    .line 1407
    .end local v10    # "reg":Lcom/sec/ims/ImsRegistration;
    .end local v11    # "phoneId":I
    :goto_2
    return-void
.end method

.method private onReceiveSMSAckInternal(IIILjava/lang/String;[BI)V
    .locals 9
    .param p1, "phoneId"    # I
    .param p2, "messageID"    # I
    .param p3, "reasonCode"    # I
    .param p4, "contentType"    # Ljava/lang/String;
    .param p5, "data"    # [B
    .param p6, "retryAfter"    # I

    .line 2132
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x2f

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onReceiveSMSAckInternal: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2134
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2135
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/RemoteCallbackList;

    .line 2136
    .local v0, "listeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Lcom/sec/ims/sms/ISmsServiceEventListener;>;"
    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v1

    .line 2137
    .local v1, "i":I
    :goto_0
    if-lez v1, :cond_0

    .line 2138
    add-int/lit8 v1, v1, -0x1

    .line 2139
    invoke-virtual {v0, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/sec/ims/sms/ISmsServiceEventListener;

    move v4, p2

    move v5, p3

    move-object v6, p4

    move-object v7, p5

    move v8, p6

    invoke-interface/range {v3 .. v8}, Lcom/sec/ims/sms/ISmsServiceEventListener;->onReceiveSMSAck(IILjava/lang/String;[BI)V

    goto :goto_0

    .line 2142
    :cond_0
    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->finishBroadcast()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2146
    .end local v0    # "listeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Lcom/sec/ims/sms/ISmsServiceEventListener;>;"
    .end local v1    # "i":I
    :cond_1
    goto :goto_1

    .line 2144
    :catch_0
    move-exception v0

    .line 2145
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 2147
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_1
    return-void
.end method

.method private onReceiveSipResponse(Lcom/sec/internal/ims/sms/SmsEvent;)Z
    .locals 27
    .param p1, "event"    # Lcom/sec/internal/ims/sms/SmsEvent;

    .line 956
    move-object/from16 v7, p0

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getCallID()Ljava/lang/String;

    move-result-object v8

    .line 957
    .local v8, "callId":Ljava/lang/String;
    const/4 v0, -0x1

    .line 958
    .local v0, "pending":I
    const/4 v9, 0x0

    .line 959
    .local v9, "result":Z
    const/4 v10, 0x0

    .line 961
    .local v10, "pendingMessage":Lcom/sec/internal/ims/sms/SmsEvent;
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v11

    .line 962
    .local v11, "regInfo":Lcom/sec/ims/ImsRegistration;
    const/4 v1, 0x0

    .line 963
    .local v1, "phoneId":I
    if-eqz v11, :cond_0

    .line 964
    invoke-virtual {v11}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v1

    move v12, v1

    goto :goto_0

    .line 963
    :cond_0
    move v12, v1

    .line 967
    .end local v1    # "phoneId":I
    .local v12, "phoneId":I
    :goto_0
    invoke-static {v12}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v13

    .line 968
    .local v13, "mno":Lcom/sec/internal/ims/util/Mno;
    iget-object v1, v7, Lcom/sec/internal/ims/sms/SmsServiceModule;->mSmsLogger:Lcom/sec/internal/ims/sms/SmsLogger;

    sget-object v2, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onReceiveSipResponse: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v14, p1

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/sms/SmsLogger;->logAndAdd(Ljava/lang/String;Ljava/lang/String;)V

    .line 969
    const v1, 0x50000007    # 8.589942E9f

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ","

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->toKeyDump()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 970
    if-eqz v8, :cond_1

    .line 971
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getCallID()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v7, v1}, Lcom/sec/internal/ims/sms/SmsServiceModule;->getMessageIdByCallId(Ljava/lang/String;)I

    move-result v0

    move v15, v0

    goto :goto_1

    .line 970
    :cond_1
    move v15, v0

    .line 974
    .end local v0    # "pending":I
    .local v15, "pending":I
    :goto_1
    const-string v0, "onReceiveSipResponse skip 100 Trying SIP message."

    const-string v6, "onReceiveSipResponse"

    const-string/jumbo v4, "smsip"

    const/16 v1, 0x12c

    if-ltz v15, :cond_15

    .line 975
    iget-object v2, v7, Lcom/sec/internal/ims/sms/SmsServiceModule;->mPendingQueue:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v10, v2

    check-cast v10, Lcom/sec/internal/ims/sms/SmsEvent;

    .line 977
    invoke-virtual {v10}, Lcom/sec/internal/ims/sms/SmsEvent;->getState()I

    move-result v2

    const/16 v3, 0x65

    const/4 v5, 0x1

    if-eq v2, v3, :cond_8

    const/16 v0, 0x6a

    if-eq v2, v0, :cond_2

    move-object/from16 v18, v8

    move/from16 v19, v9

    goto/16 :goto_a

    .line 1050
    :cond_2
    iget-object v0, v7, Lcom/sec/internal/ims/sms/SmsServiceModule;->mTimeoutHandler:Landroid/os/Handler;

    if-eqz v0, :cond_3

    .line 1051
    invoke-virtual {v0, v5, v10}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    .line 1053
    :cond_3
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getReasonCode()I

    move-result v0

    if-lt v0, v1, :cond_5

    if-eqz v11, :cond_5

    .line 1054
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getRetryAfter()I

    move-result v0

    if-lez v0, :cond_4

    .line 1055
    iget-object v0, v7, Lcom/sec/internal/ims/sms/SmsServiceModule;->mPendingQueue:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v10}, Lcom/sec/internal/ims/sms/SmsEvent;->getMessageID()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, v10}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1056
    iget-object v0, v7, Lcom/sec/internal/ims/sms/SmsServiceModule;->mTimeoutHandler:Landroid/os/Handler;

    if-eqz v0, :cond_4

    .line 1057
    nop

    .line 1058
    invoke-virtual {v0, v5, v10}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    const-wide/32 v2, 0x2bf20

    .line 1057
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 1062
    :cond_4
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    .line 1063
    .local v0, "rm":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    nop

    .line 1064
    invoke-virtual {v11}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v1

    .line 1063
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getRegistrationGovernor(I)Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    move-result-object v1

    .line 1065
    .local v1, "governor":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
    if-eqz v1, :cond_5

    .line 1066
    sget-object v2, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v3, "complain to governor"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1067
    new-instance v2, Lcom/sec/ims/util/SipError;

    .line 1068
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getReasonCode()I

    move-result v3

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getReason()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v2, v3, v5}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    .line 1067
    invoke-virtual {v1, v4, v2}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->onSipError(Ljava/lang/String;Lcom/sec/ims/util/SipError;)Lcom/sec/ims/util/SipError;

    .line 1073
    .end local v0    # "rm":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    .end local v1    # "governor":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
    :cond_5
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v5, 0x2f

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1074
    iget-object v0, v7, Lcom/sec/internal/ims/sms/SmsServiceModule;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 1075
    iget-object v0, v7, Lcom/sec/internal/ims/sms/SmsServiceModule;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/RemoteCallbackList;

    .line 1076
    .local v0, "listeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Lcom/sec/ims/sms/ISmsServiceEventListener;>;"
    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v1

    .line 1077
    .local v1, "i":I
    :goto_2
    if-lez v1, :cond_6

    .line 1078
    add-int/lit8 v1, v1, -0x1

    .line 1079
    invoke-virtual {v0, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/sms/ISmsServiceEventListener;

    .line 1080
    invoke-virtual {v10}, Lcom/sec/internal/ims/sms/SmsEvent;->getMessageID()I

    move-result v3

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getReasonCode()I

    move-result v4

    .line 1081
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getRetryAfter()I

    move-result v5

    .line 1079
    invoke-interface {v2, v3, v4, v5}, Lcom/sec/ims/sms/ISmsServiceEventListener;->onReceiveSMSDeliveryReportAck(III)V

    goto :goto_2

    .line 1083
    :cond_6
    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->finishBroadcast()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1087
    .end local v0    # "listeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Lcom/sec/ims/sms/ISmsServiceEventListener;>;"
    .end local v1    # "i":I
    :cond_7
    goto :goto_3

    .line 1085
    :catch_0
    move-exception v0

    .line 1086
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 1088
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_3
    const/4 v3, -0x1

    iput v3, v7, Lcom/sec/internal/ims/sms/SmsServiceModule;->m3GPP2SendingMsgId:I

    .line 1089
    const/4 v2, 0x1

    return v2

    .line 979
    :cond_8
    move v2, v5

    const/16 v5, 0x2f

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getReasonCode()I

    move-result v3

    const/16 v5, 0x64

    if-ne v3, v5, :cond_9

    .line 980
    sget-object v1, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 981
    return v2

    .line 983
    :cond_9
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getReasonCode()I

    move-result v0

    const/16 v2, 0xc8

    if-lt v0, v2, :cond_c

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getReasonCode()I

    move-result v0

    if-ge v0, v1, :cond_c

    .line 984
    const/16 v0, 0x66

    invoke-virtual {v10, v0}, Lcom/sec/internal/ims/sms/SmsEvent;->setState(I)V

    .line 985
    iget-object v0, v7, Lcom/sec/internal/ims/sms/SmsServiceModule;->mTimeoutHandler:Landroid/os/Handler;

    if-eqz v0, :cond_b

    iget-boolean v1, v7, Lcom/sec/internal/ims/sms/SmsServiceModule;->mIsRetryIfNoSubmitReport:Z

    if-eqz v1, :cond_b

    .line 986
    const/4 v1, 0x2

    .line 987
    invoke-virtual {v0, v1, v10}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 989
    invoke-virtual {v13}, Lcom/sec/internal/ims/util/Mno;->isSprint()Z

    move-result v2

    if-eqz v2, :cond_a

    const-wide/16 v2, 0x2710

    goto :goto_4

    :cond_a
    sget v2, Lcom/sec/internal/ims/sms/SmsServiceModule;->TIMER_SUBMIT_REPORT:I

    int-to-long v2, v2

    .line 986
    :goto_4
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 991
    :cond_b
    iget-object v0, v7, Lcom/sec/internal/ims/sms/SmsServiceModule;->mPendingQueue:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v10}, Lcom/sec/internal/ims/sms/SmsEvent;->getMessageID()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, v10}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 992
    const/4 v5, 0x1

    return v5

    .line 983
    :cond_c
    const/4 v5, 0x1

    .line 994
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getReasonCode()I

    move-result v0

    if-lt v0, v1, :cond_14

    if-eqz v11, :cond_14

    .line 995
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getReasonCode()I

    move-result v3

    const/4 v0, 0x0

    const/16 v16, 0x1

    const-string v2, "1"

    move-object/from16 v1, p0

    move-object/from16 v18, v8

    move-object v8, v4

    .end local v8    # "callId":Ljava/lang/String;
    .local v18, "callId":Ljava/lang/String;
    move-object v4, v0

    move/from16 v17, v5

    move/from16 v5, v16

    move/from16 v19, v9

    move-object v9, v6

    .end local v9    # "result":Z
    .local v19, "result":Z
    move v6, v12

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/sms/SmsServiceModule;->sendISMOInfoToHQM(Ljava/lang/String;ILjava/lang/String;ZI)V

    .line 996
    const/4 v1, 0x0

    .line 997
    .local v1, "doInitialRegi":Z
    sget-object v0, Lcom/sec/internal/ims/util/Mno;->KT:Lcom/sec/internal/ims/util/Mno;

    if-ne v13, v0, :cond_f

    .line 998
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getReasonCode()I

    move-result v0

    const/16 v2, 0x1f8

    if-ne v0, v2, :cond_e

    .line 999
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getContentType()Ljava/lang/String;

    move-result-object v0

    const-string v2, "application/3gpp-ims+xml"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 1001
    nop

    .line 1002
    :try_start_1
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getContent()Ljava/lang/String;

    move-result-object v0

    .line 1001
    invoke-static {v0}, Lcom/sec/internal/ims/sms/SmsServiceModule$AlternativeServiceXmlParser;->parseXml(Ljava/lang/String;)Lcom/sec/internal/ims/sms/SmsServiceModule$AlternativeService;

    move-result-object v0

    .line 1003
    .local v0, "svc":Lcom/sec/internal/ims/sms/SmsServiceModule$AlternativeService;
    const-string/jumbo v2, "restoration"

    iget-object v3, v0, Lcom/sec/internal/ims/sms/SmsServiceModule$AlternativeService;->mType:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d

    const-string v2, "initial-registration"

    iget-object v3, v0, Lcom/sec/internal/ims/sms/SmsServiceModule$AlternativeService;->mAction:Ljava/lang/String;

    .line 1004
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_1
    .catch Ljavax/xml/xpath/XPathExpressionException; {:try_start_1 .. :try_end_1} :catch_1

    if-eqz v2, :cond_d

    .line 1005
    const/4 v1, 0x1

    .line 1010
    .end local v0    # "svc":Lcom/sec/internal/ims/sms/SmsServiceModule$AlternativeService;
    :cond_d
    :goto_5
    goto :goto_6

    .line 1007
    :catch_1
    move-exception v0

    .line 1008
    .local v0, "e":Ljavax/xml/xpath/XPathExpressionException;
    sget-object v2, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v3, "onReceiveSipResponse: error parsing AlternativeService xml"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .end local v0    # "e":Ljavax/xml/xpath/XPathExpressionException;
    goto :goto_5

    .line 1011
    :cond_e
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getReasonCode()I

    move-result v0

    const/16 v2, 0x198

    if-ne v0, v2, :cond_f

    .line 1012
    const/4 v1, 0x1

    .line 1016
    :cond_f
    :goto_6
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v2

    .line 1017
    .local v2, "rm":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    nop

    .line 1018
    invoke-virtual {v11}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v0

    .line 1017
    invoke-virtual {v2, v0}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getRegistrationGovernor(I)Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    move-result-object v3

    .line 1019
    .local v3, "governor":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
    if-eqz v3, :cond_11

    .line 1020
    if-eqz v1, :cond_10

    .line 1021
    new-instance v0, Lcom/sec/ims/util/SipError;

    .line 1022
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getReasonCode()I

    move-result v4

    const-string v5, "initial_registration"

    invoke-direct {v0, v4, v5}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    .line 1021
    invoke-virtual {v3, v8, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->onSipError(Ljava/lang/String;Lcom/sec/ims/util/SipError;)Lcom/sec/ims/util/SipError;

    goto :goto_7

    .line 1024
    :cond_10
    new-instance v0, Lcom/sec/ims/util/SipError;

    .line 1025
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getReasonCode()I

    move-result v4

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getReason()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v4, v5}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    .line 1024
    invoke-virtual {v3, v8, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->onSipError(Ljava/lang/String;Lcom/sec/ims/util/SipError;)Lcom/sec/ims/util/SipError;

    .line 1029
    :cond_11
    :goto_7
    :try_start_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v4, 0x2f

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1030
    iget-object v0, v7, Lcom/sec/internal/ims/sms/SmsServiceModule;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 1031
    iget-object v0, v7, Lcom/sec/internal/ims/sms/SmsServiceModule;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/RemoteCallbackList;

    .line 1032
    .local v0, "listeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Lcom/sec/ims/sms/ISmsServiceEventListener;>;"
    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v4

    .line 1033
    .local v4, "i":I
    :goto_8
    if-lez v4, :cond_12

    .line 1034
    add-int/lit8 v4, v4, -0x1

    .line 1035
    invoke-virtual {v0, v4}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v5

    move-object/from16 v20, v5

    check-cast v20, Lcom/sec/ims/sms/ISmsServiceEventListener;

    invoke-virtual {v10}, Lcom/sec/internal/ims/sms/SmsEvent;->getTpMr()I

    move-result v21

    .line 1036
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getReasonCode()I

    move-result v22

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getContentType()Ljava/lang/String;

    move-result-object v23

    .line 1037
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getData()[B

    move-result-object v24

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getRetryAfter()I

    move-result v25

    .line 1035
    invoke-interface/range {v20 .. v25}, Lcom/sec/ims/sms/ISmsServiceEventListener;->onReceiveSMSAck(IILjava/lang/String;[BI)V

    goto :goto_8

    .line 1040
    :cond_12
    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->finishBroadcast()V
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_2

    .line 1044
    .end local v0    # "listeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Lcom/sec/ims/sms/ISmsServiceEventListener;>;"
    .end local v4    # "i":I
    :cond_13
    goto :goto_9

    .line 1042
    :catch_2
    move-exception v0

    .line 1043
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 1045
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_9
    return v17

    .line 994
    .end local v1    # "doInitialRegi":Z
    .end local v2    # "rm":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    .end local v3    # "governor":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
    .end local v18    # "callId":Ljava/lang/String;
    .end local v19    # "result":Z
    .restart local v8    # "callId":Ljava/lang/String;
    .restart local v9    # "result":Z
    :cond_14
    move-object/from16 v18, v8

    move/from16 v19, v9

    .line 1094
    .end local v8    # "callId":Ljava/lang/String;
    .end local v9    # "result":Z
    .restart local v18    # "callId":Ljava/lang/String;
    .restart local v19    # "result":Z
    :goto_a
    const/4 v0, 0x0

    return v0

    .line 1097
    .end local v18    # "callId":Ljava/lang/String;
    .end local v19    # "result":Z
    .restart local v8    # "callId":Ljava/lang/String;
    .restart local v9    # "result":Z
    :cond_15
    move-object/from16 v18, v8

    move/from16 v19, v9

    const/4 v3, -0x1

    move-object v8, v4

    move-object v9, v6

    const/16 v4, 0x2f

    .end local v8    # "callId":Ljava/lang/String;
    .end local v9    # "result":Z
    .restart local v18    # "callId":Ljava/lang/String;
    .restart local v19    # "result":Z
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getData()[B

    move-result-object v2

    if-nez v2, :cond_1f

    .line 1099
    if-eqz v10, :cond_19

    .line 1100
    invoke-virtual {v10}, Lcom/sec/internal/ims/sms/SmsEvent;->getContentType()Ljava/lang/String;

    move-result-object v2

    const-string v5, "application/vnd.3gpp.sms"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_18

    .line 1101
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getReasonCode()I

    move-result v9

    .line 1103
    .local v9, "reasonCode":I
    const/16 v2, 0xc8

    if-lt v9, v2, :cond_16

    if-ge v9, v1, :cond_16

    .line 1104
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "onReceiveSipResponse skip success SIP message of 3GPP."

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1105
    const/4 v0, 0x1

    move-object/from16 v16, v10

    move v10, v1

    .end local v19    # "result":Z
    .local v0, "result":Z
    goto :goto_b

    .line 1106
    .end local v0    # "result":Z
    .restart local v19    # "result":Z
    :cond_16
    const/16 v2, 0x64

    if-ne v2, v9, :cond_17

    .line 1107
    sget-object v2, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1108
    const/4 v0, 0x1

    move-object/from16 v16, v10

    move v10, v1

    .end local v19    # "result":Z
    .restart local v0    # "result":Z
    goto :goto_b

    .line 1110
    .end local v0    # "result":Z
    .restart local v19    # "result":Z
    :cond_17
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "unexpected SIP response for 3GPP sms"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1111
    const/4 v4, 0x0

    const/4 v5, 0x1

    const-string v2, "1"

    move v6, v1

    move-object/from16 v1, p0

    move v3, v9

    move-object/from16 v16, v10

    move v10, v6

    .end local v10    # "pendingMessage":Lcom/sec/internal/ims/sms/SmsEvent;
    .local v16, "pendingMessage":Lcom/sec/internal/ims/sms/SmsEvent;
    move v6, v12

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/sms/SmsServiceModule;->sendISMOInfoToHQM(Ljava/lang/String;ILjava/lang/String;ZI)V

    .line 1112
    const/4 v0, 0x0

    .line 1114
    .end local v9    # "reasonCode":I
    .end local v19    # "result":Z
    .restart local v0    # "result":Z
    :goto_b
    move v9, v0

    goto/16 :goto_f

    .line 1100
    .end local v0    # "result":Z
    .end local v16    # "pendingMessage":Lcom/sec/internal/ims/sms/SmsEvent;
    .restart local v10    # "pendingMessage":Lcom/sec/internal/ims/sms/SmsEvent;
    .restart local v19    # "result":Z
    :cond_18
    move-object/from16 v16, v10

    move v10, v1

    .end local v10    # "pendingMessage":Lcom/sec/internal/ims/sms/SmsEvent;
    .restart local v16    # "pendingMessage":Lcom/sec/internal/ims/sms/SmsEvent;
    goto :goto_c

    .line 1099
    .end local v16    # "pendingMessage":Lcom/sec/internal/ims/sms/SmsEvent;
    .restart local v10    # "pendingMessage":Lcom/sec/internal/ims/sms/SmsEvent;
    :cond_19
    move-object/from16 v16, v10

    move v10, v1

    .line 1116
    .end local v10    # "pendingMessage":Lcom/sec/internal/ims/sms/SmsEvent;
    .restart local v16    # "pendingMessage":Lcom/sec/internal/ims/sms/SmsEvent;
    :goto_c
    :try_start_3
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "report all reasonCode in case of 3GPP2"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1117
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1118
    iget-object v0, v7, Lcom/sec/internal/ims/sms/SmsServiceModule;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 1119
    iget-object v0, v7, Lcom/sec/internal/ims/sms/SmsServiceModule;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/RemoteCallbackList;

    .line 1120
    .local v0, "listeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Lcom/sec/ims/sms/ISmsServiceEventListener;>;"
    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v1

    move v9, v1

    .line 1121
    .local v9, "i":I
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getReasonCode()I

    move-result v1

    move v6, v1

    .line 1122
    .local v6, "code":I
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getReason()Ljava/lang/String;

    move-result-object v1

    move-object v5, v1

    .line 1123
    .local v5, "resaon":Ljava/lang/String;
    const-string v2, "1"

    const/4 v4, 0x0

    const/16 v17, 0x1

    move-object/from16 v1, p0

    move v10, v3

    move v3, v6

    move-object/from16 v21, v5

    .end local v5    # "resaon":Ljava/lang/String;
    .local v21, "resaon":Ljava/lang/String;
    move/from16 v5, v17

    move v10, v6

    .end local v6    # "code":I
    .local v10, "code":I
    move v6, v12

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/sms/SmsServiceModule;->sendISMOInfoToHQM(Ljava/lang/String;ILjava/lang/String;ZI)V

    .line 1125
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v13, v1, :cond_1a

    const/16 v1, 0x1f7

    if-ne v10, v1, :cond_1a

    invoke-static/range {v21 .. v21}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1a

    const-string v1, "Outage"

    .line 1126
    move-object/from16 v2, v21

    .end local v21    # "resaon":Ljava/lang/String;
    .local v2, "resaon":Ljava/lang/String;
    invoke-virtual {v2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1b

    .line 1128
    const/16 v6, 0x309

    .end local v10    # "code":I
    .restart local v6    # "code":I
    goto :goto_d

    .line 1125
    .end local v2    # "resaon":Ljava/lang/String;
    .end local v6    # "code":I
    .restart local v10    # "code":I
    .restart local v21    # "resaon":Ljava/lang/String;
    :cond_1a
    move-object/from16 v2, v21

    .line 1130
    .end local v21    # "resaon":Ljava/lang/String;
    .restart local v2    # "resaon":Ljava/lang/String;
    :cond_1b
    move v6, v10

    .end local v10    # "code":I
    .restart local v6    # "code":I
    :goto_d
    if-lez v9, :cond_1c

    .line 1131
    add-int/lit8 v9, v9, -0x1

    .line 1132
    invoke-virtual {v0, v9}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v1

    move-object/from16 v21, v1

    check-cast v21, Lcom/sec/ims/sms/ISmsServiceEventListener;

    iget v1, v7, Lcom/sec/internal/ims/sms/SmsServiceModule;->m3GPP2SendingMsgId:I

    const-string v24, "application/vnd.3gpp2.sms"

    const/16 v25, 0x0

    const/16 v26, -0x1

    move/from16 v22, v1

    move/from16 v23, v6

    invoke-interface/range {v21 .. v26}, Lcom/sec/ims/sms/ISmsServiceEventListener;->onReceiveSMSAck(IILjava/lang/String;[BI)V

    goto :goto_d

    .line 1135
    :cond_1c
    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->finishBroadcast()V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_3} :catch_3

    .line 1139
    .end local v0    # "listeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Lcom/sec/ims/sms/ISmsServiceEventListener;>;"
    .end local v2    # "resaon":Ljava/lang/String;
    .end local v6    # "code":I
    .end local v9    # "i":I
    :cond_1d
    goto :goto_e

    .line 1137
    :catch_3
    move-exception v0

    .line 1138
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 1140
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_e
    const/4 v1, -0x1

    iput v1, v7, Lcom/sec/internal/ims/sms/SmsServiceModule;->m3GPP2SendingMsgId:I

    .line 1141
    const/4 v0, 0x1

    move v9, v0

    .line 1144
    .end local v19    # "result":Z
    .local v9, "result":Z
    :goto_f
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getReasonCode()I

    move-result v0

    const/16 v1, 0x12c

    if-lt v0, v1, :cond_1e

    if-eqz v11, :cond_1e

    .line 1145
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    .line 1146
    .local v0, "rm":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    invoke-virtual {v11}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getRegistrationGovernor(I)Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    move-result-object v1

    .line 1147
    .local v1, "governor":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
    if-eqz v1, :cond_1e

    .line 1148
    new-instance v2, Lcom/sec/ims/util/SipError;

    .line 1150
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getReasonCode()I

    move-result v3

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getReason()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    .line 1148
    invoke-virtual {v1, v8, v2}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->onSipError(Ljava/lang/String;Lcom/sec/ims/util/SipError;)Lcom/sec/ims/util/SipError;

    .line 1156
    .end local v0    # "rm":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    .end local v1    # "governor":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
    :cond_1e
    move/from16 v19, v9

    goto :goto_10

    .line 1154
    .end local v9    # "result":Z
    .end local v16    # "pendingMessage":Lcom/sec/internal/ims/sms/SmsEvent;
    .local v10, "pendingMessage":Lcom/sec/internal/ims/sms/SmsEvent;
    .restart local v19    # "result":Z
    :cond_1f
    move-object/from16 v16, v10

    .end local v10    # "pendingMessage":Lcom/sec/internal/ims/sms/SmsEvent;
    .restart local v16    # "pendingMessage":Lcom/sec/internal/ims/sms/SmsEvent;
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "unexpected SIP response"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1156
    :goto_10
    return v19
.end method

.method private onReceiveSmsMessage(Lcom/sec/internal/ims/sms/SmsEvent;)V
    .locals 23
    .param p1, "event"    # Lcom/sec/internal/ims/sms/SmsEvent;

    .line 678
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getContentType()Ljava/lang/String;

    move-result-object v9

    .line 679
    .local v9, "contentType":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getContentType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getData()[B

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/sms/GsmSmsUtil;->get3gppRPError(Ljava/lang/String;[B)I

    move-result v10

    .line 680
    .local v10, "errorCode":I
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v11

    .line 681
    .local v11, "regInfo":Lcom/sec/ims/ImsRegistration;
    const/4 v0, 0x0

    .line 682
    .local v0, "phoneId":I
    const/4 v1, -0x1

    .line 683
    .local v1, "subId":I
    if-eqz v11, :cond_0

    .line 684
    invoke-virtual {v11}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v0

    .line 685
    invoke-virtual {v11}, Lcom/sec/ims/ImsRegistration;->getSubscriptionId()I

    move-result v1

    move v12, v0

    move v13, v1

    goto :goto_0

    .line 683
    :cond_0
    move v12, v0

    move v13, v1

    .line 688
    .end local v0    # "phoneId":I
    .end local v1    # "subId":I
    .local v12, "phoneId":I
    .local v13, "subId":I
    :goto_0
    invoke-static {v12}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v14

    .line 689
    .local v14, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onReceiveSmsMessage: errorCode="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 690
    const-string v0, "application/vnd.3gpp2.sms"

    const-string v1, "application/vnd.3gpp.sms"

    if-gtz v10, :cond_9

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getData()[B

    move-result-object v3

    invoke-static {v9, v3}, Lcom/sec/internal/ims/sms/GsmSmsUtil;->isAck(Ljava/lang/String;[B)Z

    move-result v3

    if-nez v3, :cond_9

    .line 691
    iget-object v3, v7, Lcom/sec/internal/ims/sms/SmsServiceModule;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-static {v3, v13}, Lcom/sec/ims/extensions/TelephonyManagerExt;->getSubscriberId(Landroid/telephony/TelephonyManager;I)Ljava/lang/String;

    move-result-object v3

    .line 692
    .local v3, "imsi":Ljava/lang/String;
    const/4 v4, 0x0

    .line 693
    .local v4, "isLimitedRegi":Z
    sget-object v5, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v14, v5, :cond_3

    if-eqz v11, :cond_3

    .line 694
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_1

    invoke-virtual {v11, v3}, Lcom/sec/ims/ImsRegistration;->isImsiBased(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 695
    sget-object v5, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v6, "onReceiveSmsMessage: isLimitedRegi = true"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 696
    const/4 v4, 0x1

    .line 698
    :cond_1
    invoke-virtual {v11}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v5

    if-eqz v5, :cond_2

    iget-object v5, v7, Lcom/sec/internal/ims/sms/SmsServiceModule;->mIsInScbm:[Z

    aget-boolean v5, v5, v12

    if-eqz v5, :cond_2

    .line 699
    iget-object v5, v7, Lcom/sec/internal/ims/sms/SmsServiceModule;->mIntForHandler:[Ljava/lang/Integer;

    aget-object v5, v5, v12

    const/4 v6, 0x7

    invoke-virtual {v7, v6, v5}, Lcom/sec/internal/ims/sms/SmsServiceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v5

    .line 700
    .local v5, "msg":Landroid/os/Message;
    iget-object v15, v7, Lcom/sec/internal/ims/sms/SmsServiceModule;->mIntForHandler:[Ljava/lang/Integer;

    aget-object v15, v15, v12

    invoke-virtual {v7, v6, v15}, Lcom/sec/internal/ims/sms/SmsServiceModule;->removeMessages(ILjava/lang/Object;)V

    .line 701
    move-object v15, v3

    .end local v3    # "imsi":Ljava/lang/String;
    .local v15, "imsi":Ljava/lang/String;
    const-wide/32 v2, 0x493e0

    invoke-virtual {v7, v5, v2, v3}, Lcom/sec/internal/ims/sms/SmsServiceModule;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 702
    sget-object v2, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v3, "SCBM timer was retained by MT E911 SMS"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 698
    .end local v5    # "msg":Landroid/os/Message;
    .end local v15    # "imsi":Ljava/lang/String;
    .restart local v3    # "imsi":Ljava/lang/String;
    :cond_2
    move-object v15, v3

    .end local v3    # "imsi":Ljava/lang/String;
    .restart local v15    # "imsi":Ljava/lang/String;
    goto :goto_1

    .line 693
    .end local v15    # "imsi":Ljava/lang/String;
    .restart local v3    # "imsi":Ljava/lang/String;
    :cond_3
    move-object v15, v3

    .line 706
    .end local v3    # "imsi":Ljava/lang/String;
    .restart local v15    # "imsi":Ljava/lang/String;
    :goto_1
    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/16 v2, 0x194

    if-eqz v1, :cond_5

    .line 707
    if-eqz v4, :cond_4

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getData()[B

    move-result-object v0

    if-eqz v0, :cond_4

    .line 708
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getData()[B

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/sms/GsmSmsUtil;->get3gppTpduFromPdu([B)[B

    move-result-object v0

    .line 709
    .local v0, "tPdu":[B
    invoke-static {v0}, Lcom/sec/internal/ims/sms/GsmSmsUtil;->isAdminMsg([B)Z

    move-result v1

    if-nez v1, :cond_4

    .line 710
    iget-object v1, v7, Lcom/sec/internal/ims/sms/SmsServiceModule;->mImsService:Lcom/sec/internal/ims/sms/ISmsServiceInterface;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getCallID()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v12, v3, v2}, Lcom/sec/internal/ims/sms/ISmsServiceInterface;->sendSMSResponse(ILjava/lang/String;I)V

    .line 711
    return-void

    .line 714
    .end local v0    # "tPdu":[B
    :cond_4
    invoke-direct/range {p0 .. p1}, Lcom/sec/internal/ims/sms/SmsServiceModule;->onReceive3GPPIncomingSms(Lcom/sec/internal/ims/sms/SmsEvent;)V

    goto :goto_2

    .line 715
    :cond_5
    invoke-virtual {v9, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 716
    const/4 v0, 0x1

    if-ne v4, v0, :cond_6

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getData()[B

    move-result-object v0

    if-eqz v0, :cond_6

    .line 717
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getData()[B

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/sms/CdmaSmsUtil;->isAdminMsg([B)Z

    move-result v0

    if-nez v0, :cond_6

    .line 718
    iget-object v0, v7, Lcom/sec/internal/ims/sms/SmsServiceModule;->mImsService:Lcom/sec/internal/ims/sms/ISmsServiceInterface;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getCallID()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v12, v1, v2}, Lcom/sec/internal/ims/sms/ISmsServiceInterface;->sendSMSResponse(ILjava/lang/String;I)V

    .line 719
    return-void

    .line 722
    :cond_6
    iget-boolean v0, v7, Lcom/sec/internal/ims/sms/SmsServiceModule;->mStorageAvailable:Z

    if-nez v0, :cond_7

    .line 723
    iget-object v0, v7, Lcom/sec/internal/ims/sms/SmsServiceModule;->mSmsLogger:Lcom/sec/internal/ims/sms/SmsLogger;

    sget-object v1, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "incoming sms but mStorageAvailable = false"

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/sms/SmsLogger;->logAndAdd(Ljava/lang/String;Ljava/lang/String;)V

    .line 724
    iget-object v0, v7, Lcom/sec/internal/ims/sms/SmsServiceModule;->mImsService:Lcom/sec/internal/ims/sms/ISmsServiceInterface;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getCallID()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x1e0

    invoke-interface {v0, v12, v1, v2}, Lcom/sec/internal/ims/sms/ISmsServiceInterface;->sendSMSResponse(ILjava/lang/String;I)V

    .line 725
    invoke-direct/range {p0 .. p1}, Lcom/sec/internal/ims/sms/SmsServiceModule;->onReceive3GPP2IncomingSms(Lcom/sec/internal/ims/sms/SmsEvent;)V

    .line 726
    return-void

    .line 728
    :cond_7
    invoke-direct/range {p0 .. p1}, Lcom/sec/internal/ims/sms/SmsServiceModule;->onReceive3GPP2IncomingSms(Lcom/sec/internal/ims/sms/SmsEvent;)V

    goto :goto_2

    .line 730
    :cond_8
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "incoming sms with no contentType"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 731
    const-string v0, "1"

    const-string v1, "SSM_onReceiveSmsMessage_noContentType"

    const/4 v2, 0x1

    invoke-direct {v7, v0, v1, v2, v12}, Lcom/sec/internal/ims/sms/SmsServiceModule;->sendSMOTInfoToHQM(Ljava/lang/String;Ljava/lang/String;ZI)V

    .line 733
    :goto_2
    iget-object v0, v7, Lcom/sec/internal/ims/sms/SmsServiceModule;->mImsService:Lcom/sec/internal/ims/sms/ISmsServiceInterface;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getCallID()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xc8

    invoke-interface {v0, v12, v1, v2}, Lcom/sec/internal/ims/sms/ISmsServiceInterface;->sendSMSResponse(ILjava/lang/String;I)V

    .line 734
    .end local v4    # "isLimitedRegi":Z
    .end local v15    # "imsi":Ljava/lang/String;
    goto/16 :goto_6

    .line 735
    :cond_9
    const/4 v15, -0x1

    if-nez v11, :cond_a

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getReasonCode()I

    move-result v2

    const/16 v3, 0x198

    if-ne v2, v3, :cond_a

    .line 736
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "408 Not found"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 737
    iput v15, v7, Lcom/sec/internal/ims/sms/SmsServiceModule;->m3GPP2SendingMsgId:I

    .line 738
    const/16 v3, 0x198

    const/4 v4, 0x0

    const/4 v5, 0x0

    const-string v2, "3"

    move-object/from16 v1, p0

    move v6, v12

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/sms/SmsServiceModule;->sendISMOInfoToHQM(Ljava/lang/String;ILjava/lang/String;ZI)V

    .line 739
    return-void

    .line 746
    :cond_a
    const/16 v16, 0x0

    .line 748
    .local v16, "result":Z
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getData()[B

    move-result-object v2

    if-nez v2, :cond_b

    .line 750
    invoke-direct/range {p0 .. p1}, Lcom/sec/internal/ims/sms/SmsServiceModule;->onReceiveSipResponse(Lcom/sec/internal/ims/sms/SmsEvent;)Z

    move-result v16

    goto :goto_3

    .line 751
    :cond_b
    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 752
    sget-object v0, Lcom/sec/internal/ims/util/Mno;->KT:Lcom/sec/internal/ims/util/Mno;

    if-ne v14, v0, :cond_c

    invoke-static {v10}, Lcom/sec/internal/ims/sms/GsmSmsUtil;->isRPErrorForRetransmission(I)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 753
    const/4 v3, 0x0

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    int-to-byte v2, v10

    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    aput-object v2, v0, v1

    const-string v1, "%02X"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    const-string v2, "2"

    move-object/from16 v1, p0

    move v6, v12

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/sms/SmsServiceModule;->sendISMOInfoToHQM(Ljava/lang/String;ILjava/lang/String;ZI)V

    .line 754
    invoke-direct/range {p0 .. p1}, Lcom/sec/internal/ims/sms/SmsServiceModule;->onReceive3GPPSmsRpError(Lcom/sec/internal/ims/sms/SmsEvent;)Z

    move-result v16

    goto :goto_3

    .line 757
    :cond_c
    invoke-direct/range {p0 .. p1}, Lcom/sec/internal/ims/sms/SmsServiceModule;->onReceive3GPPSmsAck(Lcom/sec/internal/ims/sms/SmsEvent;)Z

    move-result v16

    goto :goto_3

    .line 759
    :cond_d
    invoke-virtual {v9, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 760
    invoke-direct/range {p0 .. p1}, Lcom/sec/internal/ims/sms/SmsServiceModule;->onReceive3GPP2SmsAck(Lcom/sec/internal/ims/sms/SmsEvent;)Z

    move-result v16

    .line 763
    :cond_e
    :goto_3
    if-nez v16, :cond_12

    .line 764
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "ACK did not handle. just forward to APP"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 765
    if-lez v10, :cond_f

    .line 766
    invoke-static {v10}, Lcom/sec/internal/ims/sms/GsmSmsUtil;->getRilRPErrCode(I)I

    move-result v0

    invoke-virtual {v8, v0}, Lcom/sec/internal/ims/sms/SmsEvent;->setReasonCode(I)V

    .line 767
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getData()[B

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/sms/GsmSmsUtil;->get3gppTpduFromPdu([B)[B

    move-result-object v0

    invoke-virtual {v8, v0}, Lcom/sec/internal/ims/sms/SmsEvent;->setData([B)V

    .line 768
    invoke-static {}, Lcom/sec/internal/ims/util/os/ImsGateConfig;->isGateEnabled()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 770
    const-string v0, "GATE"

    const-string v1, "<GATE-M>SMS_GENERIC_FAILURE</GATE-M>"

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->g(Ljava/lang/String;Ljava/lang/String;)V

    .line 776
    :cond_f
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x2f

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onReceiveSmsMessage"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 777
    iget-object v0, v7, Lcom/sec/internal/ims/sms/SmsServiceModule;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 778
    iget-object v0, v7, Lcom/sec/internal/ims/sms/SmsServiceModule;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/RemoteCallbackList;

    .line 779
    .local v0, "listeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Lcom/sec/ims/sms/ISmsServiceEventListener;>;"
    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v1

    .line 780
    .local v1, "i":I
    :goto_4
    if-lez v1, :cond_10

    .line 781
    add-int/lit8 v1, v1, -0x1

    .line 782
    invoke-virtual {v0, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    move-object/from16 v17, v2

    check-cast v17, Lcom/sec/ims/sms/ISmsServiceEventListener;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getTpMr()I

    move-result v18

    .line 783
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getReasonCode()I

    move-result v19

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getContentType()Ljava/lang/String;

    move-result-object v20

    .line 784
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getData()[B

    move-result-object v21

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/sms/SmsEvent;->getRetryAfter()I

    move-result v22

    .line 782
    invoke-interface/range {v17 .. v22}, Lcom/sec/ims/sms/ISmsServiceEventListener;->onReceiveSMSAck(IILjava/lang/String;[BI)V

    goto :goto_4

    .line 786
    :cond_10
    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->finishBroadcast()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 790
    .end local v0    # "listeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Lcom/sec/ims/sms/ISmsServiceEventListener;>;"
    .end local v1    # "i":I
    :cond_11
    goto :goto_5

    .line 788
    :catch_0
    move-exception v0

    .line 789
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 791
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_5
    iput v15, v7, Lcom/sec/internal/ims/sms/SmsServiceModule;->m3GPP2SendingMsgId:I

    .line 794
    .end local v16    # "result":Z
    :cond_12
    :goto_6
    return-void
.end method

.method private sendISMOInfoToHQM(Ljava/lang/String;ILjava/lang/String;ZI)V
    .locals 4
    .param p1, "result"    # Ljava/lang/String;
    .param p2, "SIP"    # I
    .param p3, "RPAck"    # Ljava/lang/String;
    .param p4, "Regi"    # Z
    .param p5, "phoneId"    # I

    .line 2157
    const/16 v0, 0x198

    if-ne p2, v0, :cond_0

    .line 2158
    const-string p1, "3"

    goto :goto_0

    .line 2159
    :cond_0
    const/16 v0, 0xc8

    if-lt p2, v0, :cond_1

    const/16 v0, 0x12c

    if-ge p2, v0, :cond_1

    .line 2160
    const-string p1, "0"

    .line 2163
    :cond_1
    :goto_0
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 2164
    .local v0, "cv":Landroid/content/ContentValues;
    const-string v1, "0"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    .line 2165
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v3, "SOIS"

    invoke-virtual {v0, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 2166
    sget-object v1, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v3, "[SMS BigData] send dailyreport SMS MO IMS Success(SOIS)"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 2168
    :cond_2
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v3, "SOIF"

    invoke-virtual {v0, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 2169
    sget-object v1, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v3, "[SMS BigData] send dailyreport SMS MO IMS Fail(SOIF)"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2171
    :goto_1
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string/jumbo v3, "send_mode"

    invoke-virtual {v0, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 2172
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string/jumbo v2, "overwrite_mode"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 2173
    iget-object v1, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mContext:Landroid/content/Context;

    const-string v2, "DRCS"

    invoke-static {p5, v1, v2, v0}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->storeLogToAgent(ILandroid/content/Context;Ljava/lang/String;Landroid/content/ContentValues;)V

    .line 2175
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 2176
    .local v1, "sb":Ljava/lang/StringBuilder;
    const-string v2, "\"ORST\":\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2177
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2178
    if-eqz p2, :cond_3

    .line 2179
    const-string v2, "\",\"OSIP\":\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2180
    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 2181
    :cond_3
    if-eqz p3, :cond_4

    .line 2182
    const-string v2, "\",\"ORPC\":\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2183
    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2186
    :cond_4
    :goto_2
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ISMO"

    invoke-direct {p0, v3, v2, p4, p5}, Lcom/sec/internal/ims/sms/SmsServiceModule;->sendSMSInfoToHQM(Ljava/lang/String;Ljava/lang/String;ZI)V

    .line 2187
    return-void
.end method

.method private sendPendingEmergencySms(I)V
    .locals 3
    .param p1, "phoneId"    # I

    .line 1410
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "sendPendingEmergencySms"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1411
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mEmergencyPendingQueue:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/LinkedList;

    .line 1412
    .local v0, "tempQueue":Ljava/util/LinkedList;, "Ljava/util/LinkedList<Lcom/sec/internal/ims/sms/SmsEvent;>;"
    iget-object v1, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mEmergencyPendingQueue:Ljava/util/ArrayList;

    new-instance v2, Ljava/util/LinkedList;

    invoke-direct {v2}, Ljava/util/LinkedList;-><init>()V

    invoke-virtual {v1, p1, v2}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 1413
    :goto_0
    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 1414
    const/4 v1, 0x3

    invoke-virtual {v0}, Ljava/util/LinkedList;->remove()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lcom/sec/internal/ims/sms/SmsServiceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/sms/SmsServiceModule;->sendMessage(Landroid/os/Message;)Z

    goto :goto_0

    .line 1416
    :cond_0
    return-void
.end method

.method private sendSMOTInfoToHQM(Ljava/lang/String;Ljava/lang/String;ZI)V
    .locals 3
    .param p1, "MOMT"    # Ljava/lang/String;
    .param p2, "ITER"    # Ljava/lang/String;
    .param p3, "Regi"    # Z
    .param p4, "phoneId"    # I

    .line 2195
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 2196
    .local v0, "sb":Ljava/lang/StringBuilder;
    const-string v1, "\"MOMT\":\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2197
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2198
    const-string v1, "\",\"ITER\":\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2199
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2201
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "SMOT"

    invoke-direct {p0, v2, v1, p3, p4}, Lcom/sec/internal/ims/sms/SmsServiceModule;->sendSMSInfoToHQM(Ljava/lang/String;Ljava/lang/String;ZI)V

    .line 2202
    return-void
.end method

.method private sendSMSInfoToHQM(Ljava/lang/String;Ljava/lang/String;ZI)V
    .locals 21
    .param p1, "feature"    # Ljava/lang/String;
    .param p2, "customdataset"    # Ljava/lang/String;
    .param p3, "Regi"    # Z
    .param p4, "phoneId"    # I

    .line 2210
    move-object/from16 v11, p0

    move/from16 v0, p4

    const-string v1, "gsm.operator.numeric"

    const-string v2, "00101#"

    invoke-static {v1, v2}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v12

    .line 2211
    .local v12, "numericList":[Ljava/lang/String;
    const-string v1, "00101#"

    .line 2212
    .local v1, "numeric":Ljava/lang/String;
    const/4 v2, 0x0

    const-string v3, "gsm.operator.isroaming"

    invoke-static {v3, v2}, Landroid/os/SemSystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v13

    .line 2213
    .local v13, "isRoaming":Z
    if-gez v0, :cond_0

    .line 2214
    sget-object v3, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[SMS BigData] sendSMSInfoToHQM() phoneId is invaild "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2215
    const/4 v0, 0x0

    move v14, v0

    .end local p4    # "phoneId":I
    .local v0, "phoneId":I
    goto :goto_0

    .line 2213
    .end local v0    # "phoneId":I
    .restart local p4    # "phoneId":I
    :cond_0
    move v14, v0

    .line 2218
    .end local p4    # "phoneId":I
    .local v14, "phoneId":I
    :goto_0
    array-length v0, v12

    if-le v0, v14, :cond_3

    .line 2219
    aget-object v0, v12, v14

    .line 2220
    .end local v1    # "numeric":Ljava/lang/String;
    .local v0, "numeric":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v3, 0x6

    if-le v1, v3, :cond_1

    .line 2221
    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    move-object v15, v1

    .end local v0    # "numeric":Ljava/lang/String;
    .restart local v1    # "numeric":Ljava/lang/String;
    goto :goto_2

    .line 2220
    .end local v1    # "numeric":Ljava/lang/String;
    .restart local v0    # "numeric":Ljava/lang/String;
    :cond_1
    move-object v1, v0

    .line 2223
    .end local v0    # "numeric":Ljava/lang/String;
    .restart local v1    # "numeric":Ljava/lang/String;
    :goto_1
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    if-ge v0, v3, :cond_2

    .line 2224
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "#"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    .line 2223
    :cond_2
    move-object v15, v1

    goto :goto_2

    .line 2218
    :cond_3
    move-object v15, v1

    .line 2229
    .end local v1    # "numeric":Ljava/lang/String;
    .local v15, "numeric":Ljava/lang/String;
    :goto_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object v10, v0

    .line 2230
    .local v10, "sb":Ljava/lang/StringBuilder;
    const-string v0, "\"PLMN\":\""

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2231
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2232
    const-string v0, "\"RgSt\":\""

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2233
    const/4 v0, 0x1

    if-ne v13, v0, :cond_4

    .line 2234
    const-string v0, "6\","

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v9, p3

    goto :goto_3

    .line 2235
    :cond_4
    move/from16 v9, p3

    if-ne v9, v0, :cond_5

    .line 2236
    const-string v0, "2\","

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    .line 2238
    :cond_5
    const-string v0, "1\","

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2240
    :goto_3
    move-object/from16 v8, p2

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2241
    iget-object v0, v11, Lcom/sec/internal/ims/sms/SmsServiceModule;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/provider/Telephony$Sms;->getDefaultSmsPackage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    .line 2242
    .local v7, "CSDA":Ljava/lang/String;
    if-eqz v7, :cond_6

    .line 2243
    const-string v0, "\",\"CSDA\":\""

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2244
    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2246
    :cond_6
    const-string v0, "\""

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2247
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 2249
    .local v6, "basic_customDataSet":Ljava/lang/String;
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[SMS BigData] sendSMSInfoToHQM : feature- "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v5, p1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", data- "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2251
    const/4 v2, 0x0

    :try_start_0
    const-string v3, "Telephony"

    const-string/jumbo v0, "sm"

    const-string v16, "0.0"

    const-string/jumbo v17, "sec"

    const-string v18, ""

    const-string v19, ""
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    move-object/from16 v1, p0

    move-object/from16 v4, p1

    move-object v5, v0

    move-object/from16 v20, v6

    .end local v6    # "basic_customDataSet":Ljava/lang/String;
    .local v20, "basic_customDataSet":Ljava/lang/String;
    move-object/from16 v6, v16

    move-object/from16 v16, v7

    .end local v7    # "CSDA":Ljava/lang/String;
    .local v16, "CSDA":Ljava/lang/String;
    move-object/from16 v7, v17

    move-object/from16 v8, v18

    move-object/from16 v9, v20

    move-object/from16 v17, v10

    .end local v10    # "sb":Ljava/lang/StringBuilder;
    .local v17, "sb":Ljava/lang/StringBuilder;
    move-object/from16 v10, v19

    :try_start_1
    invoke-virtual/range {v1 .. v10}, Lcom/sec/internal/ims/sms/SmsServiceModule;->sendHWParamToHQM(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 2255
    goto :goto_5

    .line 2253
    :catch_0
    move-exception v0

    goto :goto_4

    .end local v16    # "CSDA":Ljava/lang/String;
    .end local v17    # "sb":Ljava/lang/StringBuilder;
    .end local v20    # "basic_customDataSet":Ljava/lang/String;
    .restart local v6    # "basic_customDataSet":Ljava/lang/String;
    .restart local v7    # "CSDA":Ljava/lang/String;
    .restart local v10    # "sb":Ljava/lang/StringBuilder;
    :catch_1
    move-exception v0

    move-object/from16 v20, v6

    move-object/from16 v16, v7

    move-object/from16 v17, v10

    .line 2254
    .end local v6    # "basic_customDataSet":Ljava/lang/String;
    .end local v7    # "CSDA":Ljava/lang/String;
    .end local v10    # "sb":Ljava/lang/StringBuilder;
    .local v0, "e":Ljava/lang/Exception;
    .restart local v16    # "CSDA":Ljava/lang/String;
    .restart local v17    # "sb":Ljava/lang/StringBuilder;
    .restart local v20    # "basic_customDataSet":Ljava/lang/String;
    :goto_4
    iget-object v1, v11, Lcom/sec/internal/ims/sms/SmsServiceModule;->mSmsLogger:Lcom/sec/internal/ims/sms/SmsLogger;

    sget-object v2, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "sendSMSInfoToHQM: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/sms/SmsLogger;->logAndAdd(Ljava/lang/String;Ljava/lang/String;)V

    .line 2256
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_5
    return-void
.end method


# virtual methods
.method public deRegisterForSMSStateChange(ILcom/sec/ims/sms/ISmsServiceEventListener;)V
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "listener"    # Lcom/sec/ims/sms/ISmsServiceEventListener;

    .line 1466
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "deRegisterForSMSStateChange["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1467
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1468
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/RemoteCallbackList;

    .line 1469
    .local v0, "list":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Lcom/sec/ims/sms/ISmsServiceEventListener;>;"
    if-eqz v0, :cond_0

    .line 1470
    invoke-virtual {v0, p2}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    .line 1473
    .end local v0    # "list":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Lcom/sec/ims/sms/ISmsServiceEventListener;>;"
    :cond_0
    return-void
.end method

.method public disallowReregistration(I)Z
    .locals 3
    .param p1, "phoneId"    # I

    .line 2334
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 2335
    .local v0, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    if-nez v0, :cond_0

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->DEFAULT:Lcom/sec/internal/ims/util/Mno;

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    .line 2336
    .local v1, "mno":Lcom/sec/internal/ims/util/Mno;
    :goto_0
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->BOG:Lcom/sec/internal/ims/util/Mno;

    if-eq v1, v2, :cond_2

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->ORANGE:Lcom/sec/internal/ims/util/Mno;

    if-eq v1, v2, :cond_2

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->ORANGE_POLAND:Lcom/sec/internal/ims/util/Mno;

    if-eq v1, v2, :cond_2

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->DIGI:Lcom/sec/internal/ims/util/Mno;

    if-eq v1, v2, :cond_2

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->TELEFONICA_UK:Lcom/sec/internal/ims/util/Mno;

    if-eq v1, v2, :cond_2

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->TELECOM_ITALY:Lcom/sec/internal/ims/util/Mno;

    if-eq v1, v2, :cond_2

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->VODAFONE:Lcom/sec/internal/ims/util/Mno;

    if-eq v1, v2, :cond_2

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->TELEKOM_ALBANIA:Lcom/sec/internal/ims/util/Mno;

    if-eq v1, v2, :cond_2

    .line 2344
    invoke-virtual {v1}, Lcom/sec/internal/ims/util/Mno;->isTmobile()Z

    move-result v2

    if-nez v2, :cond_2

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->VODAFONE_NEWZEALAND:Lcom/sec/internal/ims/util/Mno;

    if-eq v1, v2, :cond_2

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->WINDTRE:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v2, :cond_1

    goto :goto_1

    .line 2349
    :cond_1
    const/4 v2, 0x0

    return v2

    .line 2347
    :cond_2
    :goto_1
    const/4 v2, 0x1

    return v2
.end method

.method public dump()V
    .locals 5

    .line 2415
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Dump of "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V

    .line 2416
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    invoke-static {v0}, Lcom/sec/internal/ims/util/IMSLog;->increaseIndent(Ljava/lang/String;)V

    .line 2418
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mIncommingMagId : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mIncommingMagId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V

    .line 2419
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mRPMsgRef : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mRPMsgRef:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V

    .line 2420
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "m3GPP2SendingMsgId : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->m3GPP2SendingMsgId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V

    .line 2421
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mLastMOContentType : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mLastMOContentType:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V

    .line 2422
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mRetransCount : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mRetransCount:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V

    .line 2423
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mStorageAvailable : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mStorageAvailable:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V

    .line 2425
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "mPendingQueue :"

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V

    .line 2426
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    invoke-static {v0}, Lcom/sec/internal/ims/util/IMSLog;->increaseIndent(Ljava/lang/String;)V

    .line 2427
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mPendingQueue:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 2428
    .local v1, "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Integer;Lcom/sec/internal/ims/sms/SmsEvent;>;"
    sget-object v2, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "key : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ", value : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V

    .line 2429
    .end local v1    # "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Integer;Lcom/sec/internal/ims/sms/SmsEvent;>;"
    goto :goto_0

    .line 2431
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mSmsLogger:Lcom/sec/internal/ims/sms/SmsLogger;

    invoke-virtual {v0}, Lcom/sec/internal/ims/sms/SmsLogger;->dump()V

    .line 2433
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    invoke-static {v0}, Lcom/sec/internal/ims/util/IMSLog;->decreaseIndent(Ljava/lang/String;)V

    .line 2434
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    invoke-static {v0}, Lcom/sec/internal/ims/util/IMSLog;->decreaseIndent(Ljava/lang/String;)V

    .line 2435
    return-void
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 332
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getNewMsgId()I
    .locals 2

    .line 2050
    iget v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mIncommingMagId:I

    const v1, 0xffff

    if-ne v0, v1, :cond_0

    .line 2051
    const/16 v0, 0x3e8

    iput v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mIncommingMagId:I

    goto :goto_0

    .line 2053
    :cond_0
    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mIncommingMagId:I

    .line 2055
    :goto_0
    iget v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mIncommingMagId:I

    return v0
.end method

.method public getServicesRequiring()[Ljava/lang/String;
    .locals 1

    .line 337
    const-string/jumbo v0, "smsip"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSmsFallback(I)Z
    .locals 4
    .param p1, "phoneId"    # I

    .line 1985
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mContext:Landroid/content/Context;

    .line 1986
    const-string v1, "enable_default_sms_fallback"

    const/4 v2, 0x0

    invoke-static {v0, p1, v1, v2}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getBoolean(Landroid/content/Context;ILjava/lang/String;Z)Z

    move-result v0

    .line 1987
    .local v0, "smsFallback":Z
    sget-object v1, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getSmsFallback: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, p1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1988
    return v0
.end method

.method public handleEventDefaultAppChanged()V
    .locals 4

    .line 1476
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleEventDefaultAppChanged"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1477
    const/4 v0, 0x0

    .local v0, "phoneId":I
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getPhoneCount()I

    move-result v1

    if-ge v0, v1, :cond_3

    .line 1478
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/sms/SmsServiceModule;->isRegistered(I)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1479
    iget-object v1, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mContext:Landroid/content/Context;

    const-string v2, "defaultmsgappinuse"

    invoke-static {v1, v2, v0}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    goto :goto_1

    :cond_0
    const/4 v2, 0x0

    :goto_1
    iput-boolean v2, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mIsSamsungMsgApp:Z

    .line 1480
    sget-object v1, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onChange["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "] : MessageApplication is changed. mIsSamsungMsgApp = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mIsSamsungMsgApp:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " mSamsungMsgAppVersion = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mSamsungMsgAppVersion:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1483
    iget-boolean v1, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mIsSamsungMsgApp:Z

    if-eqz v1, :cond_1

    .line 1484
    iget-object v1, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mImsService:Lcom/sec/internal/ims/sms/ISmsServiceInterface;

    iget-object v2, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mSamsungMsgAppVersion:Ljava/lang/String;

    invoke-interface {v1, v0, v2}, Lcom/sec/internal/ims/sms/ISmsServiceInterface;->setMsgAppInfoToSipUa(ILjava/lang/String;)V

    goto :goto_2

    .line 1486
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mImsService:Lcom/sec/internal/ims/sms/ISmsServiceInterface;

    const-string v2, ""

    invoke-interface {v1, v0, v2}, Lcom/sec/internal/ims/sms/ISmsServiceInterface;->setMsgAppInfoToSipUa(ILjava/lang/String;)V

    .line 1477
    :cond_2
    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1490
    .end local v0    # "phoneId":I
    :cond_3
    return-void
.end method

.method public handleIntent(Landroid/content/Intent;)V
    .locals 0
    .param p1, "intent"    # Landroid/content/Intent;

    .line 518
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 19
    .param p1, "msg"    # Landroid/os/Message;

    .line 522
    move-object/from16 v8, p0

    move-object/from16 v9, p1

    invoke-super/range {p0 .. p1}, Lcom/sec/internal/ims/ServiceModuleBase;->handleMessage(Landroid/os/Message;)V

    .line 525
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleMessage() - what : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v9, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 526
    iget v0, v9, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    .line 657
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "wrong event"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_6

    .line 647
    :pswitch_0
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "SCBM timer timeout"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 648
    iget-object v0, v9, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 649
    .local v0, "phoneId":I
    iget-object v1, v8, Lcom/sec/internal/ims/sms/SmsServiceModule;->mIsInScbm:[Z

    const/4 v2, 0x0

    aput-boolean v2, v1, v0

    .line 650
    const/4 v1, 0x7

    iget-object v3, v8, Lcom/sec/internal/ims/sms/SmsServiceModule;->mIntForHandler:[Ljava/lang/Integer;

    aget-object v3, v3, v0

    invoke-virtual {v8, v1, v3}, Lcom/sec/internal/ims/sms/SmsServiceModule;->removeMessages(ILjava/lang/Object;)V

    .line 651
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v1

    .line 652
    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->stopEmergencyRegistration(I)V

    .line 653
    invoke-direct {v8, v2, v0}, Lcom/sec/internal/ims/sms/SmsServiceModule;->broadcastSCBMState(ZI)V

    .line 654
    goto/16 :goto_6

    .line 643
    .end local v0    # "phoneId":I
    :pswitch_1
    iget-object v0, v9, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/sms/SmsEvent;

    invoke-direct {v8, v0}, Lcom/sec/internal/ims/sms/SmsServiceModule;->handleEmergencyRegisterFail(Lcom/sec/internal/ims/sms/SmsEvent;)V

    .line 644
    goto/16 :goto_6

    .line 639
    :pswitch_2
    iget-object v0, v9, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/sms/SmsEvent;

    invoke-direct {v8, v0}, Lcom/sec/internal/ims/sms/SmsServiceModule;->handleEmergencyRegisterDone(Lcom/sec/internal/ims/sms/SmsEvent;)V

    .line 640
    goto/16 :goto_6

    .line 632
    :pswitch_3
    iget-object v0, v9, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/sms/SmsEvent;

    .line 633
    .local v0, "sms":Lcom/sec/internal/ims/sms/SmsEvent;
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v1

    .line 634
    invoke-virtual {v0}, Lcom/sec/internal/ims/sms/SmsEvent;->getEventType()I

    move-result v2

    const/4 v3, 0x5

    .line 635
    invoke-virtual {v8, v3, v0}, Lcom/sec/internal/ims/sms/SmsServiceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v3

    .line 634
    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->startEmergencyRegistration(ILandroid/os/Message;)I

    .line 636
    goto/16 :goto_6

    .line 626
    .end local v0    # "sms":Lcom/sec/internal/ims/sms/SmsEvent;
    :pswitch_4
    iget-object v0, v9, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/sms/SmsEvent;

    .line 627
    .restart local v0    # "sms":Lcom/sec/internal/ims/sms/SmsEvent;
    invoke-virtual {v0}, Lcom/sec/internal/ims/sms/SmsEvent;->getEventType()I

    move-result v2

    invoke-virtual {v0}, Lcom/sec/internal/ims/sms/SmsEvent;->getData()[B

    move-result-object v3

    invoke-virtual {v0}, Lcom/sec/internal/ims/sms/SmsEvent;->getSmscAddr()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Lcom/sec/internal/ims/sms/SmsEvent;->getContentType()Ljava/lang/String;

    move-result-object v5

    .line 628
    invoke-virtual {v0}, Lcom/sec/internal/ims/sms/SmsEvent;->getMessageID()I

    move-result v6

    const/4 v7, 0x0

    .line 627
    move-object/from16 v1, p0

    invoke-virtual/range {v1 .. v7}, Lcom/sec/internal/ims/sms/SmsServiceModule;->sendSMSOverIMS(I[BLjava/lang/String;Ljava/lang/String;IZ)V

    .line 629
    goto/16 :goto_6

    .line 532
    .end local v0    # "sms":Lcom/sec/internal/ims/sms/SmsEvent;
    :pswitch_5
    iget-object v0, v9, Landroid/os/Message;->obj:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    .line 533
    .local v1, "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v0, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent;

    .line 534
    .local v2, "rrcEvent":Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent;
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "rrcEvent.getEvent() : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent;->getEvent()Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent$RrcEvent;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 535
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v3

    .line 537
    .local v3, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v0, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-eq v3, v0, :cond_0

    .line 538
    return-void

    .line 541
    :cond_0
    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent;->getEvent()Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent$RrcEvent;

    move-result-object v0

    sget-object v4, Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent$RrcEvent;->REJECTED:Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent$RrcEvent;

    if-eq v0, v4, :cond_1

    .line 542
    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent;->getEvent()Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent$RrcEvent;

    move-result-object v0

    sget-object v4, Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent$RrcEvent;->TIMER_EXPIRED:Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent$RrcEvent;

    if-ne v0, v4, :cond_f

    .line 543
    :cond_1
    iget-object v0, v8, Lcom/sec/internal/ims/sms/SmsServiceModule;->mLastMOContentType:Ljava/lang/String;

    if-nez v0, :cond_2

    .line 544
    return-void

    .line 547
    :cond_2
    const-string v4, "application/vnd.3gpp.sms"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 548
    iget-object v0, v8, Lcom/sec/internal/ims/sms/SmsServiceModule;->mPendingQueue:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    .line 549
    .local v4, "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/Integer;>;"
    const/4 v0, -0x1

    .line 550
    .local v0, "pending":I
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_a

    .line 551
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 552
    .end local v0    # "pending":I
    .local v5, "pending":I
    if-ltz v5, :cond_9

    .line 553
    iget-object v0, v8, Lcom/sec/internal/ims/sms/SmsServiceModule;->mPendingQueue:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lcom/sec/internal/ims/sms/SmsEvent;

    .line 554
    .local v6, "pendingMessage":Lcom/sec/internal/ims/sms/SmsEvent;
    if-nez v6, :cond_3

    .line 555
    return-void

    .line 558
    :cond_3
    const/16 v0, 0x320

    invoke-virtual {v6, v0}, Lcom/sec/internal/ims/sms/SmsEvent;->setReasonCode(I)V

    .line 559
    invoke-virtual {v6}, Lcom/sec/internal/ims/sms/SmsEvent;->getData()[B

    move-result-object v0

    if-eqz v0, :cond_9

    .line 560
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v7, "Fallback 3gpp message to CS as barring state"

    invoke-static {v0, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 562
    iget-object v0, v8, Lcom/sec/internal/ims/sms/SmsServiceModule;->mTimeoutHandler:Landroid/os/Handler;

    if-eqz v0, :cond_4

    .line 563
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/4 v10, 0x1

    invoke-virtual {v0, v10, v7}, Landroid/os/Handler;->hasMessages(ILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 564
    iget-object v0, v8, Lcom/sec/internal/ims/sms/SmsServiceModule;->mTimeoutHandler:Landroid/os/Handler;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v0, v10, v7}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    .line 567
    :cond_4
    iget-object v0, v8, Lcom/sec/internal/ims/sms/SmsServiceModule;->mTimeoutHandler:Landroid/os/Handler;

    if-eqz v0, :cond_5

    iget-boolean v7, v8, Lcom/sec/internal/ims/sms/SmsServiceModule;->mIsRetryIfNoSubmitReport:Z

    if-eqz v7, :cond_5

    .line 569
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/4 v10, 0x2

    invoke-virtual {v0, v10, v7}, Landroid/os/Handler;->hasMessages(ILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 570
    iget-object v0, v8, Lcom/sec/internal/ims/sms/SmsServiceModule;->mTimeoutHandler:Landroid/os/Handler;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v0, v10, v7}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    .line 574
    :cond_5
    :try_start_0
    invoke-virtual {v6}, Lcom/sec/internal/ims/sms/SmsEvent;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v0

    .line 575
    .local v0, "reg":Lcom/sec/ims/ImsRegistration;
    const/4 v7, 0x0

    .line 576
    .local v7, "phoneId":I
    if-eqz v0, :cond_6

    .line 577
    invoke-virtual {v0}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v10

    move v7, v10

    .line 579
    :cond_6
    iget-object v10, v8, Lcom/sec/internal/ims/sms/SmsServiceModule;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_8

    .line 580
    iget-object v10, v8, Lcom/sec/internal/ims/sms/SmsServiceModule;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/os/RemoteCallbackList;

    .line 581
    .local v10, "listeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Lcom/sec/ims/sms/ISmsServiceEventListener;>;"
    invoke-virtual {v10}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v11

    .line 582
    .local v11, "i":I
    :goto_1
    if-lez v11, :cond_7

    .line 583
    add-int/lit8 v11, v11, -0x1

    .line 584
    invoke-virtual {v10, v11}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v12

    move-object v13, v12

    check-cast v13, Lcom/sec/ims/sms/ISmsServiceEventListener;

    .line 585
    invoke-virtual {v6}, Lcom/sec/internal/ims/sms/SmsEvent;->getMessageID()I

    move-result v14

    .line 586
    invoke-virtual {v6}, Lcom/sec/internal/ims/sms/SmsEvent;->getReasonCode()I

    move-result v15

    .line 587
    invoke-virtual {v6}, Lcom/sec/internal/ims/sms/SmsEvent;->getContentType()Ljava/lang/String;

    move-result-object v16

    .line 588
    invoke-virtual {v6}, Lcom/sec/internal/ims/sms/SmsEvent;->getData()[B

    move-result-object v12

    invoke-static {v12}, Lcom/sec/internal/ims/sms/GsmSmsUtil;->get3gppTpduFromPdu([B)[B

    move-result-object v17

    .line 589
    invoke-virtual {v6}, Lcom/sec/internal/ims/sms/SmsEvent;->getRetryAfter()I

    move-result v18

    .line 584
    invoke-interface/range {v13 .. v18}, Lcom/sec/ims/sms/ISmsServiceEventListener;->onReceiveSMSAck(IILjava/lang/String;[BI)V

    goto :goto_1

    .line 591
    :cond_7
    invoke-virtual {v10}, Landroid/os/RemoteCallbackList;->finishBroadcast()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 595
    .end local v0    # "reg":Lcom/sec/ims/ImsRegistration;
    .end local v7    # "phoneId":I
    .end local v10    # "listeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Lcom/sec/ims/sms/ISmsServiceEventListener;>;"
    .end local v11    # "i":I
    :cond_8
    goto :goto_2

    .line 593
    :catch_0
    move-exception v0

    .line 594
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 550
    .end local v0    # "e":Landroid/os/RemoteException;
    .end local v6    # "pendingMessage":Lcom/sec/internal/ims/sms/SmsEvent;
    :cond_9
    :goto_2
    move v0, v5

    goto/16 :goto_0

    .end local v4    # "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/Integer;>;"
    .end local v5    # "pending":I
    :cond_a
    goto :goto_5

    .line 599
    :cond_b
    iget-object v0, v8, Lcom/sec/internal/ims/sms/SmsServiceModule;->mLastMOContentType:Ljava/lang/String;

    const-string v4, "application/vnd.3gpp2.sms"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 600
    iget v0, v8, Lcom/sec/internal/ims/sms/SmsServiceModule;->m3GPP2SendingMsgId:I

    const/4 v4, -0x1

    if-eq v0, v4, :cond_f

    .line 601
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v5, "Fallback 3gpp2 message to CS as barring state"

    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 604
    const/4 v0, 0x0

    .line 605
    .local v0, "phoneId":I
    :try_start_1
    iget-object v5, v8, Lcom/sec/internal/ims/sms/SmsServiceModule;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_d

    .line 606
    iget-object v5, v8, Lcom/sec/internal/ims/sms/SmsServiceModule;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/RemoteCallbackList;

    .line 607
    .local v5, "listeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Lcom/sec/ims/sms/ISmsServiceEventListener;>;"
    invoke-virtual {v5}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v6

    .line 608
    .local v6, "i":I
    :goto_3
    if-lez v6, :cond_c

    .line 609
    add-int/lit8 v6, v6, -0x1

    .line 610
    invoke-virtual {v5, v6}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v7

    move-object v10, v7

    check-cast v10, Lcom/sec/ims/sms/ISmsServiceEventListener;

    iget v11, v8, Lcom/sec/internal/ims/sms/SmsServiceModule;->m3GPP2SendingMsgId:I

    const/16 v12, 0x320

    const-string v13, "application/vnd.3gpp2.sms"

    const/4 v14, 0x0

    const/4 v15, -0x1

    invoke-interface/range {v10 .. v15}, Lcom/sec/ims/sms/ISmsServiceEventListener;->onReceiveSMSAck(IILjava/lang/String;[BI)V

    goto :goto_3

    .line 614
    :cond_c
    invoke-virtual {v5}, Landroid/os/RemoteCallbackList;->finishBroadcast()V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_1

    .line 618
    .end local v0    # "phoneId":I
    .end local v5    # "listeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Lcom/sec/ims/sms/ISmsServiceEventListener;>;"
    .end local v6    # "i":I
    :cond_d
    goto :goto_4

    .line 616
    :catch_1
    move-exception v0

    .line 617
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 619
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_4
    iput v4, v8, Lcom/sec/internal/ims/sms/SmsServiceModule;->m3GPP2SendingMsgId:I

    goto :goto_6

    .line 599
    :cond_e
    :goto_5
    goto :goto_6

    .line 528
    .end local v1    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    .end local v2    # "rrcEvent":Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent;
    .end local v3    # "mno":Lcom/sec/internal/ims/util/Mno;
    :pswitch_6
    iget-object v0, v9, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    .line 529
    .local v0, "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v1, v0, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/sms/SmsEvent;

    invoke-direct {v8, v1}, Lcom/sec/internal/ims/sms/SmsServiceModule;->handleSmsEvent(Lcom/sec/internal/ims/sms/SmsEvent;)V

    .line 530
    nop

    .line 660
    .end local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    :cond_f
    :goto_6
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public init()V
    .locals 4

    .line 344
    invoke-super {p0}, Lcom/sec/internal/ims/ServiceModuleBase;->init()V

    .line 345
    invoke-super {p0}, Lcom/sec/internal/ims/ServiceModuleBase;->start()V

    .line 346
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mImsService:Lcom/sec/internal/ims/sms/ISmsServiceInterface;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-interface {v0, p0, v2, v1}, Lcom/sec/internal/ims/sms/ISmsServiceInterface;->registerForSMSEvent(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 347
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mImsService:Lcom/sec/internal/ims/sms/ISmsServiceInterface;

    const/4 v3, 0x2

    invoke-interface {v0, p0, v3, v1}, Lcom/sec/internal/ims/sms/ISmsServiceInterface;->registerForRrcConnectionEvent(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 348
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mMessagingAppInfoReceiver:Lcom/sec/internal/ims/sms/MessagingAppInfoReceiver;

    if-nez v0, :cond_0

    .line 349
    new-instance v0, Lcom/sec/internal/ims/sms/MessagingAppInfoReceiver;

    iget-object v1, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1, p0}, Lcom/sec/internal/ims/sms/MessagingAppInfoReceiver;-><init>(Landroid/content/Context;Lcom/sec/internal/ims/sms/IMessagingAppInfoListener;)V

    iput-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mMessagingAppInfoReceiver:Lcom/sec/internal/ims/sms/MessagingAppInfoReceiver;

    .line 350
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mMessagingAppInfoReceiver:Lcom/sec/internal/ims/sms/MessagingAppInfoReceiver;

    invoke-virtual {v0}, Lcom/sec/internal/ims/sms/MessagingAppInfoReceiver;->registerReceiver()V

    .line 352
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mContext:Landroid/content/Context;

    const/4 v1, 0x0

    const-string v3, "defaultmsgappinuse"

    invoke-static {v0, v3, v1}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v2, :cond_1

    move v0, v2

    goto :goto_0

    :cond_1
    move v0, v1

    :goto_0
    iput-boolean v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mIsSamsungMsgApp:Z

    .line 353
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mMessagingAppInfoReceiver:Lcom/sec/internal/ims/sms/MessagingAppInfoReceiver;

    invoke-virtual {v0}, Lcom/sec/internal/ims/sms/MessagingAppInfoReceiver;->getMessagingAppVersion()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mSamsungMsgAppVersion:Ljava/lang/String;

    .line 355
    const-string/jumbo v0, "persist.radio.ims.legacysmsip.enabled"

    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-ne v2, v0, :cond_2

    move v1, v2

    :cond_2
    sput-boolean v1, Lcom/sec/internal/ims/sms/SmsServiceModule;->mlegacyImsSms:Z

    .line 356
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mlegacyImsSms = "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v3, Lcom/sec/internal/ims/sms/SmsServiceModule;->mlegacyImsSms:Z

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 357
    sget-boolean v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mlegacyImsSms:Z

    if-eqz v0, :cond_3

    .line 358
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "legacyIms is enabled and use Listener"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 359
    sput-boolean v2, Lcom/sec/internal/ims/sms/SmsServiceModule;->mlegacyImsSms:Z

    .line 362
    :cond_3
    new-instance v0, Lcom/sec/internal/ims/sms/SmsServiceModule$2;

    invoke-virtual {p0}, Lcom/sec/internal/ims/sms/SmsServiceModule;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/sec/internal/ims/sms/SmsServiceModule$2;-><init>(Lcom/sec/internal/ims/sms/SmsServiceModule;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mTimeoutHandler:Landroid/os/Handler;

    .line 472
    return-void
.end method

.method public isKORMnoName(I)Z
    .locals 3
    .param p1, "phoneId"    # I

    .line 2296
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 2297
    .local v0, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    if-nez v0, :cond_0

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->DEFAULT:Lcom/sec/internal/ims/util/Mno;

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    .line 2298
    .local v1, "mno":Lcom/sec/internal/ims/util/Mno;
    :goto_0
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->SKT:Lcom/sec/internal/ims/util/Mno;

    if-eq v1, v2, :cond_2

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->KT:Lcom/sec/internal/ims/util/Mno;

    if-eq v1, v2, :cond_2

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->LGU:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v2, :cond_1

    goto :goto_1

    .line 2301
    :cond_1
    const/4 v2, 0x0

    return v2

    .line 2299
    :cond_2
    :goto_1
    const/4 v2, 0x1

    return v2
.end method

.method public isServiceAvailable(I)Z
    .locals 8
    .param p1, "phoneId"    # I

    .line 2305
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 2306
    .local v0, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    if-nez v0, :cond_0

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->DEFAULT:Lcom/sec/internal/ims/util/Mno;

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    .line 2307
    .local v1, "mno":Lcom/sec/internal/ims/util/Mno;
    :goto_0
    iget-object v2, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-static {p1}, Lcom/sec/internal/ims/config/ImsUtil;->getSubId(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/telephony/TelephonyManager;->getDataNetworkType(I)I

    move-result v2

    .line 2308
    .local v2, "networkType":I
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    const/4 v4, 0x0

    const/16 v5, 0xd

    const/4 v6, 0x1

    if-eq v1, v3, :cond_4

    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/sms/SmsServiceModule;->disallowReregistration(I)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_1

    .line 2321
    :cond_1
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/sms/SmsServiceModule;->isKORMnoName(I)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2322
    if-eq v2, v5, :cond_2

    .line 2323
    return v4

    .line 2325
    :cond_2
    return v6

    .line 2329
    :cond_3
    return v6

    .line 2310
    :cond_4
    :goto_1
    invoke-static {}, Lcom/samsung/android/feature/SemCscFeature;->getInstance()Lcom/samsung/android/feature/SemCscFeature;

    move-result-object v3

    const-string v7, "CscFeature_IMS_ConfigMdmnType"

    invoke-virtual {v3, v7}, Lcom/samsung/android/feature/SemCscFeature;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v7, "Softphone"

    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 2312
    return v6

    .line 2315
    :cond_5
    if-eq v2, v5, :cond_6

    const/16 v3, 0x12

    if-eq v2, v3, :cond_6

    .line 2317
    return v4

    .line 2319
    :cond_6
    return v6
.end method

.method public isSmsOverIpEnabled(I)Z
    .locals 7
    .param p1, "phoneId"    # I

    .line 2353
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/sms/SmsServiceModule;->getImsRegistration(I)Lcom/sec/ims/ImsRegistration;

    move-result-object v0

    .line 2355
    .local v0, "regInfo":Lcom/sec/ims/ImsRegistration;
    sget-object v1, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "regInfo: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2357
    const/4 v1, 0x0

    .line 2359
    .local v1, "isSmsOverImsRegistered":Z
    const/4 v2, 0x0

    if-eqz v0, :cond_5

    invoke-virtual {p0}, Lcom/sec/internal/ims/sms/SmsServiceModule;->isRunning()Z

    move-result v3

    if-eqz v3, :cond_5

    sget-boolean v3, Lcom/sec/internal/ims/sms/SmsServiceModule;->mlegacyImsSms:Z

    if-eqz v3, :cond_0

    goto :goto_1

    .line 2364
    :cond_0
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v3

    .line 2365
    .local v3, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    if-nez v3, :cond_1

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->DEFAULT:Lcom/sec/internal/ims/util/Mno;

    goto :goto_0

    :cond_1
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v4

    .line 2366
    .local v4, "mno":Lcom/sec/internal/ims/util/Mno;
    :goto_0
    const-string/jumbo v5, "smsip"

    invoke-virtual {v0, v5}, Lcom/sec/ims/ImsRegistration;->hasService(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 2367
    sget-object v5, Lcom/sec/internal/ims/util/Mno;->ORANGE:Lcom/sec/internal/ims/util/Mno;

    const/4 v6, 0x1

    if-ne v4, v5, :cond_2

    .line 2368
    return v6

    .line 2369
    :cond_2
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/sms/SmsServiceModule;->disallowReregistration(I)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 2370
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/sms/SmsServiceModule;->isServiceAvailable(I)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 2371
    return v6

    .line 2374
    :cond_3
    return v6

    .line 2378
    .end local v3    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    .end local v4    # "mno":Lcom/sec/internal/ims/util/Mno;
    :cond_4
    return v2

    .line 2360
    :cond_5
    :goto_1
    sget-object v3, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v4, "disallow sms Service"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2361
    return v2
.end method

.method public onConfigured(I)V
    .locals 3
    .param p1, "phoneId"    # I

    .line 476
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onConfigured:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 477
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mEnabledFeatures:[J

    const-wide/16 v1, 0x0

    aput-wide v1, v0, p1

    .line 479
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 480
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isOrange()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 481
    const/16 v1, 0x4e20

    sput v1, Lcom/sec/internal/ims/sms/SmsServiceModule;->TIMER_SUBMIT_REPORT:I

    .line 483
    :cond_0
    return-void
.end method

.method public onDeregistered(Lcom/sec/ims/ImsRegistration;I)V
    .locals 3
    .param p1, "regiInfo"    # Lcom/sec/ims/ImsRegistration;
    .param p2, "errorCode"    # I

    .line 504
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Deregistered from SMS service. reason "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 505
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/sms/SmsServiceModule;->updateCapabilities(I)V

    .line 508
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v0

    .line 509
    .local v0, "phoneId":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    .line 510
    .local v1, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->BSNL:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v2, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mLastMOContentType:Ljava/lang/String;

    if-eqz v2, :cond_0

    .line 511
    invoke-virtual {p0}, Lcom/sec/internal/ims/sms/SmsServiceModule;->onSmsFallbackForBSNL()V

    .line 513
    :cond_0
    invoke-super {p0, p1, p2}, Lcom/sec/internal/ims/ServiceModuleBase;->onDeregistered(Lcom/sec/ims/ImsRegistration;I)V

    .line 514
    return-void
.end method

.method public onMessagingAppPackageReplaced()V
    .locals 1

    .line 2108
    new-instance v0, Lcom/sec/internal/ims/sms/SmsServiceModule$3;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/sms/SmsServiceModule$3;-><init>(Lcom/sec/internal/ims/sms/SmsServiceModule;)V

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/sms/SmsServiceModule;->post(Ljava/lang/Runnable;)Z

    .line 2128
    return-void
.end method

.method public onRegistered(Lcom/sec/ims/ImsRegistration;)V
    .locals 3
    .param p1, "regiInfo"    # Lcom/sec/ims/ImsRegistration;

    .line 492
    invoke-super {p0, p1}, Lcom/sec/internal/ims/ServiceModuleBase;->onRegistered(Lcom/sec/ims/ImsRegistration;)V

    .line 493
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Registered to SMS service. "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 494
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/sms/SmsServiceModule;->updateCapabilities(I)V

    .line 495
    iget-boolean v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mIsSamsungMsgApp:Z

    if-eqz v0, :cond_0

    .line 496
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mImsService:Lcom/sec/internal/ims/sms/ISmsServiceInterface;

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v1

    iget-object v2, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mSamsungMsgAppVersion:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/sms/ISmsServiceInterface;->setMsgAppInfoToSipUa(ILjava/lang/String;)V

    goto :goto_0

    .line 498
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mImsService:Lcom/sec/internal/ims/sms/ISmsServiceInterface;

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v1

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/sms/ISmsServiceInterface;->setMsgAppInfoToSipUa(ILjava/lang/String;)V

    .line 500
    :goto_0
    return-void
.end method

.method public onSimReady(I)V
    .locals 0
    .param p1, "phoneId"    # I

    .line 487
    invoke-direct {p0}, Lcom/sec/internal/ims/sms/SmsServiceModule;->broadcastDcnNumber()V

    .line 488
    return-void
.end method

.method onSmsFallbackForBSNL()V
    .locals 14

    .line 1493
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mLastMOContentType:Ljava/lang/String;

    const-string v1, "application/vnd.3gpp.sms"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 1494
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mPendingQueue:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 1495
    .local v0, "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/Integer;>;"
    const/4 v1, -0x1

    .line 1496
    .local v1, "pending":I
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    .line 1497
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 1498
    if-ltz v1, :cond_0

    .line 1499
    iget-object v2, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mPendingQueue:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/sms/SmsEvent;

    .line 1500
    .local v2, "pendingMessage":Lcom/sec/internal/ims/sms/SmsEvent;
    if-nez v2, :cond_1

    .line 1501
    return-void

    .line 1503
    :cond_1
    const/16 v3, 0x3e7

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/sms/SmsEvent;->setReasonCode(I)V

    .line 1504
    invoke-virtual {v2}, Lcom/sec/internal/ims/sms/SmsEvent;->getData()[B

    move-result-object v3

    if-eqz v3, :cond_5

    .line 1505
    iget-object v3, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mTimeoutHandler:Landroid/os/Handler;

    if-eqz v3, :cond_2

    .line 1506
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x1

    invoke-virtual {v3, v5, v4}, Landroid/os/Handler;->hasMessages(ILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 1507
    iget-object v3, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mTimeoutHandler:Landroid/os/Handler;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v5, v4}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    .line 1509
    :cond_2
    iget-object v3, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mTimeoutHandler:Landroid/os/Handler;

    if-eqz v3, :cond_3

    iget-boolean v4, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mIsRetryIfNoSubmitReport:Z

    if-eqz v4, :cond_3

    .line 1511
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x2

    invoke-virtual {v3, v5, v4}, Landroid/os/Handler;->hasMessages(ILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 1512
    iget-object v3, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mTimeoutHandler:Landroid/os/Handler;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v5, v4}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    .line 1514
    :cond_3
    invoke-virtual {v2}, Lcom/sec/internal/ims/sms/SmsEvent;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v3

    .line 1515
    .local v3, "reg":Lcom/sec/ims/ImsRegistration;
    const/4 v4, 0x0

    .line 1516
    .local v4, "phoneId":I
    if-eqz v3, :cond_4

    .line 1517
    invoke-virtual {v3}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v4

    .line 1519
    :cond_4
    iget-object v5, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 1520
    iget-object v5, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/RemoteCallbackList;

    .line 1521
    .local v5, "listeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Lcom/sec/ims/sms/ISmsServiceEventListener;>;"
    invoke-virtual {v5}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v6

    .line 1522
    .local v6, "i":I
    sget-object v7, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "CONTENT_TYPE_3GPP : Call broadcast onReceiveSMSAck(), index number = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1523
    :goto_1
    if-lez v6, :cond_5

    .line 1524
    sget-object v7, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "CONTENT_TYPE_3GPP : Call broadcast onReceiveSMSAck(), count = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1525
    add-int/lit8 v6, v6, -0x1

    .line 1527
    :try_start_0
    invoke-virtual {v5, v6}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Lcom/sec/ims/sms/ISmsServiceEventListener;

    .line 1528
    invoke-virtual {v2}, Lcom/sec/internal/ims/sms/SmsEvent;->getTpMr()I

    move-result v9

    .line 1529
    invoke-virtual {v2}, Lcom/sec/internal/ims/sms/SmsEvent;->getReasonCode()I

    move-result v10

    .line 1530
    invoke-virtual {v2}, Lcom/sec/internal/ims/sms/SmsEvent;->getContentType()Ljava/lang/String;

    move-result-object v11

    .line 1531
    invoke-virtual {v2}, Lcom/sec/internal/ims/sms/SmsEvent;->getData()[B

    move-result-object v7

    invoke-static {v7}, Lcom/sec/internal/ims/sms/GsmSmsUtil;->get3gppTpduFromPdu([B)[B

    move-result-object v12

    .line 1532
    invoke-virtual {v2}, Lcom/sec/internal/ims/sms/SmsEvent;->getRetryAfter()I

    move-result v13

    .line 1527
    invoke-interface/range {v8 .. v13}, Lcom/sec/ims/sms/ISmsServiceEventListener;->onReceiveSMSAck(IILjava/lang/String;[BI)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1535
    goto :goto_2

    .line 1533
    :catch_0
    move-exception v7

    .line 1534
    .local v7, "e":Landroid/os/RemoteException;
    invoke-virtual {v7}, Landroid/os/RemoteException;->printStackTrace()V

    .line 1536
    .end local v7    # "e":Landroid/os/RemoteException;
    :goto_2
    invoke-virtual {v5}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    goto :goto_1

    .line 1540
    .end local v2    # "pendingMessage":Lcom/sec/internal/ims/sms/SmsEvent;
    .end local v3    # "reg":Lcom/sec/ims/ImsRegistration;
    .end local v4    # "phoneId":I
    .end local v5    # "listeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Lcom/sec/ims/sms/ISmsServiceEventListener;>;"
    .end local v6    # "i":I
    :cond_5
    goto/16 :goto_0

    .line 1496
    .end local v0    # "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/Integer;>;"
    .end local v1    # "pending":I
    :cond_6
    goto/16 :goto_5

    .line 1542
    :cond_7
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mLastMOContentType:Ljava/lang/String;

    const-string v1, "application/vnd.3gpp2.sms"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 1543
    iget v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->m3GPP2SendingMsgId:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_a

    .line 1545
    const/4 v0, 0x0

    .line 1546
    .local v0, "phoneId":I
    iget-object v2, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 1547
    iget-object v2, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/RemoteCallbackList;

    .line 1548
    .local v2, "listeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Lcom/sec/ims/sms/ISmsServiceEventListener;>;"
    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v3

    .line 1549
    .local v3, "i":I
    sget-object v4, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "CONTENT_TYPE_3GPP2 : Call broadcast onReceiveSMSAck(), index number = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1550
    :goto_3
    if-lez v3, :cond_8

    .line 1551
    sget-object v4, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "CONTENT_TYPE_3GPP2 : Call broadcast onReceiveSMSAck(), count = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1552
    add-int/lit8 v3, v3, -0x1

    .line 1554
    :try_start_1
    invoke-virtual {v2, v3}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Lcom/sec/ims/sms/ISmsServiceEventListener;

    iget v6, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->m3GPP2SendingMsgId:I

    const/16 v7, 0x3e7

    const-string v8, "application/vnd.3gpp2.sms"

    const/4 v9, 0x0

    const/4 v10, -0x1

    invoke-interface/range {v5 .. v10}, Lcom/sec/ims/sms/ISmsServiceEventListener;->onReceiveSMSAck(IILjava/lang/String;[BI)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_1

    .line 1559
    goto :goto_4

    .line 1557
    :catch_1
    move-exception v4

    .line 1558
    .local v4, "e":Landroid/os/RemoteException;
    invoke-virtual {v4}, Landroid/os/RemoteException;->printStackTrace()V

    .line 1560
    .end local v4    # "e":Landroid/os/RemoteException;
    :goto_4
    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    goto :goto_3

    .line 1563
    .end local v2    # "listeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Lcom/sec/ims/sms/ISmsServiceEventListener;>;"
    .end local v3    # "i":I
    :cond_8
    iput v1, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->m3GPP2SendingMsgId:I

    goto :goto_6

    .line 1542
    .end local v0    # "phoneId":I
    :cond_9
    :goto_5
    nop

    .line 1566
    :cond_a
    :goto_6
    return-void
.end method

.method public queryCapabilityStatus(I)Landroid/telephony/ims/feature/ImsFeature$Capabilities;
    .locals 4
    .param p1, "phoneId"    # I

    .line 2396
    new-instance v0, Landroid/telephony/ims/feature/ImsFeature$Capabilities;

    invoke-direct {v0}, Landroid/telephony/ims/feature/ImsFeature$Capabilities;-><init>()V

    .line 2397
    .local v0, "capabilities":Landroid/telephony/ims/feature/ImsFeature$Capabilities;
    sget-object v1, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Sms Service queryCapabilityStatus ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2398
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/sms/SmsServiceModule;->isSmsOverIpEnabled(I)Z

    move-result v1

    const/16 v2, 0x8

    if-eqz v1, :cond_0

    .line 2399
    sget-object v1, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "queryCapabilityStatus : addCapabilities CAPABILITY_TYPE_SMS"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2400
    invoke-virtual {v0, v2}, Landroid/telephony/ims/feature/ImsFeature$Capabilities;->addCapabilities(I)V

    goto :goto_0

    .line 2402
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "queryCapabilityStatus : removeCapabilities CAPABILITY_TYPE_SMS"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2403
    invoke-virtual {v0, v2}, Landroid/telephony/ims/feature/ImsFeature$Capabilities;->removeCapabilities(I)V

    .line 2406
    :goto_0
    return-object v0
.end method

.method public registerForSMSStateChange(ILcom/sec/ims/sms/ISmsServiceEventListener;)V
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "listener"    # Lcom/sec/ims/sms/ISmsServiceEventListener;

    .line 1454
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "registerForSMSStateChange["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1455
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1456
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Landroid/os/RemoteCallbackList;

    invoke-direct {v2}, Landroid/os/RemoteCallbackList;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1458
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/RemoteCallbackList;

    .line 1459
    .local v0, "list":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Lcom/sec/ims/sms/ISmsServiceEventListener;>;"
    if-eqz v0, :cond_1

    .line 1460
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "registerForSMSStateChange register"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1461
    invoke-virtual {v0, p2}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    .line 1463
    :cond_1
    return-void
.end method

.method public sendDeliverReport(I[B)V
    .locals 18
    .param p1, "phoneId"    # I
    .param p2, "data"    # [B

    .line 1901
    move-object/from16 v1, p0

    move/from16 v2, p1

    move-object/from16 v3, p2

    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "sendDeliverReport : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1902
    if-eqz v3, :cond_b

    array-length v0, v3

    const/4 v4, 0x4

    if-ge v0, v4, :cond_0

    goto/16 :goto_5

    .line 1907
    :cond_0
    const/4 v0, 0x2

    aget-byte v4, v3, v0

    and-int/lit16 v4, v4, 0xff

    .line 1908
    .local v4, "msgId":I
    sget-object v5, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "sendDeliverReport : msgId = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1909
    iget-object v5, v1, Lcom/sec/internal/ims/sms/SmsServiceModule;->mPendingQueue:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    move-object v14, v5

    check-cast v14, Lcom/sec/internal/ims/sms/SmsEvent;

    .line 1910
    .local v14, "pendingMessage":Lcom/sec/internal/ims/sms/SmsEvent;
    if-eqz v14, :cond_a

    .line 1911
    iget-object v5, v1, Lcom/sec/internal/ims/sms/SmsServiceModule;->mTimeoutHandler:Landroid/os/Handler;

    const/4 v6, 0x1

    if-eqz v5, :cond_1

    .line 1912
    invoke-virtual {v5, v6, v14}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    .line 1919
    :cond_1
    invoke-virtual/range {p0 .. p1}, Lcom/sec/internal/ims/sms/SmsServiceModule;->getImsRegistration(I)Lcom/sec/ims/ImsRegistration;

    move-result-object v15

    .line 1920
    .local v15, "regInfo":Lcom/sec/ims/ImsRegistration;
    const/4 v5, -0x1

    if-eqz v15, :cond_7

    invoke-virtual {v15}, Lcom/sec/ims/ImsRegistration;->getPreferredImpu()Lcom/sec/ims/util/NameAddr;

    move-result-object v7

    if-nez v7, :cond_2

    goto/16 :goto_2

    .line 1941
    :cond_2
    invoke-virtual {v14}, Lcom/sec/internal/ims/sms/SmsEvent;->getRpRef()I

    move-result v7

    if-eq v7, v5, :cond_6

    invoke-virtual {v14}, Lcom/sec/internal/ims/sms/SmsEvent;->getCallID()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_6

    .line 1942
    invoke-virtual {v14}, Lcom/sec/internal/ims/sms/SmsEvent;->getSmscAddr()Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_3

    goto/16 :goto_1

    .line 1947
    :cond_3
    invoke-virtual {v14}, Lcom/sec/internal/ims/sms/SmsEvent;->getTpPid()I

    move-result v5

    .line 1948
    .local v5, "tpPid":I
    invoke-virtual {v14}, Lcom/sec/internal/ims/sms/SmsEvent;->getTpDcs()I

    move-result v7

    .line 1951
    .local v7, "tpDcs":I
    and-int/lit8 v8, v5, 0x3f

    const/16 v9, 0x3f

    if-ne v8, v9, :cond_4

    and-int/lit8 v8, v7, 0x2

    if-ne v8, v0, :cond_4

    .line 1955
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v8, "sendDeliverReport() set TP-PID and TP-DCS"

    invoke-static {v0, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move v0, v5

    move v13, v7

    goto :goto_0

    .line 1957
    :cond_4
    const/4 v5, 0x0

    .line 1958
    const/4 v7, 0x0

    .line 1959
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v8, "sendDeliverReport() do not set TP-PID and TP-DCS"

    invoke-static {v0, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move v0, v5

    move v13, v7

    .line 1962
    .end local v5    # "tpPid":I
    .end local v7    # "tpDcs":I
    .local v0, "tpPid":I
    .local v13, "tpDcs":I
    :goto_0
    nop

    .line 1963
    invoke-virtual {v14}, Lcom/sec/internal/ims/sms/SmsEvent;->getRpRef()I

    move-result v5

    invoke-static {v2, v5, v3, v0, v13}, Lcom/sec/internal/ims/sms/GsmSmsUtil;->getDeliverReportFromPdu(II[BII)[B

    move-result-object v5

    .line 1962
    invoke-virtual {v14, v5}, Lcom/sec/internal/ims/sms/SmsEvent;->setData([B)V

    .line 1964
    const/16 v5, 0x69

    invoke-virtual {v14, v5}, Lcom/sec/internal/ims/sms/SmsEvent;->setState(I)V

    .line 1965
    invoke-virtual {v14, v15}, Lcom/sec/internal/ims/sms/SmsEvent;->setImsRegistration(Lcom/sec/ims/ImsRegistration;)V

    .line 1966
    invoke-direct {v1, v15}, Lcom/sec/internal/ims/sms/SmsServiceModule;->getLocalUri(Lcom/sec/ims/ImsRegistration;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v14, v5}, Lcom/sec/internal/ims/sms/SmsEvent;->setLocalUri(Ljava/lang/String;)V

    .line 1968
    iget-object v5, v1, Lcom/sec/internal/ims/sms/SmsServiceModule;->mTimeoutHandler:Landroid/os/Handler;

    if-eqz v5, :cond_5

    .line 1969
    nop

    .line 1970
    invoke-virtual {v5, v6, v14}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v6

    const-wide/32 v7, 0x2bf20

    .line 1969
    invoke-virtual {v5, v6, v7, v8}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 1972
    :cond_5
    iget-object v5, v1, Lcom/sec/internal/ims/sms/SmsServiceModule;->mPendingQueue:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6, v14}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1974
    iget-object v5, v1, Lcom/sec/internal/ims/sms/SmsServiceModule;->mSmsLogger:Lcom/sec/internal/ims/sms/SmsLogger;

    sget-object v6, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "sendDeliverReport: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lcom/sec/internal/ims/sms/SmsLogger;->logAndAdd(Ljava/lang/String;Ljava/lang/String;)V

    .line 1975
    const v5, 0x50000002    # 8.589937E9f

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ","

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Lcom/sec/internal/ims/sms/SmsEvent;->toKeyDump()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 1976
    iget-object v5, v1, Lcom/sec/internal/ims/sms/SmsServiceModule;->mImsService:Lcom/sec/internal/ims/sms/ISmsServiceInterface;

    invoke-virtual {v14}, Lcom/sec/internal/ims/sms/SmsEvent;->getSmscAddr()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v14}, Lcom/sec/internal/ims/sms/SmsEvent;->getLocalUri()Ljava/lang/String;

    move-result-object v7

    .line 1977
    invoke-virtual {v14}, Lcom/sec/internal/ims/sms/SmsEvent;->getContentType()Ljava/lang/String;

    move-result-object v8

    .line 1978
    invoke-virtual {v14}, Lcom/sec/internal/ims/sms/SmsEvent;->getData()[B

    move-result-object v9

    const/4 v10, 0x0

    invoke-virtual {v14}, Lcom/sec/internal/ims/sms/SmsEvent;->getCallID()Ljava/lang/String;

    move-result-object v11

    .line 1980
    invoke-virtual {v14}, Lcom/sec/internal/ims/sms/SmsEvent;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v12

    invoke-virtual {v12}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v16

    .line 1976
    move v12, v4

    move/from16 v17, v13

    .end local v13    # "tpDcs":I
    .local v17, "tpDcs":I
    move/from16 v13, v16

    invoke-interface/range {v5 .. v13}, Lcom/sec/internal/ims/sms/ISmsServiceInterface;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[BZLjava/lang/String;II)V

    .line 1981
    invoke-virtual {v14}, Lcom/sec/internal/ims/sms/SmsEvent;->getContentType()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v1, Lcom/sec/internal/ims/sms/SmsServiceModule;->mLastMOContentType:Ljava/lang/String;

    .line 1982
    return-void

    .line 1943
    .end local v0    # "tpPid":I
    .end local v17    # "tpDcs":I
    :cond_6
    :goto_1
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v5, "sendDeliverReport wrong format"

    invoke-static {v0, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1944
    return-void

    .line 1921
    :cond_7
    :goto_2
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v6, "sendDeliverReport() called. but not registered IMS"

    invoke-static {v0, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1924
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v6, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v6, 0x2f

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v6, "sendDeliverReport"

    invoke-static {v0, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1925
    iget-object v0, v1, Lcom/sec/internal/ims/sms/SmsServiceModule;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 1926
    iget-object v0, v1, Lcom/sec/internal/ims/sms/SmsServiceModule;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/RemoteCallbackList;

    .line 1927
    .local v0, "listeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Lcom/sec/ims/sms/ISmsServiceEventListener;>;"
    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v6

    .line 1928
    .local v6, "i":I
    :goto_3
    if-lez v6, :cond_8

    .line 1929
    add-int/lit8 v6, v6, -0x1

    .line 1930
    invoke-virtual {v0, v6}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v7

    check-cast v7, Lcom/sec/ims/sms/ISmsServiceEventListener;

    const/16 v8, 0x3e7

    invoke-interface {v7, v4, v8, v5}, Lcom/sec/ims/sms/ISmsServiceEventListener;->onReceiveSMSDeliveryReportAck(III)V

    goto :goto_3

    .line 1933
    :cond_8
    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->finishBroadcast()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1937
    .end local v0    # "listeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Lcom/sec/ims/sms/ISmsServiceEventListener;>;"
    .end local v6    # "i":I
    :cond_9
    goto :goto_4

    .line 1935
    :catch_0
    move-exception v0

    .line 1936
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 1938
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_4
    return-void

    .line 1915
    .end local v15    # "regInfo":Lcom/sec/ims/ImsRegistration;
    :cond_a
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v5, "sendDeliverReport no incoming Message to send DeliverReport!"

    invoke-static {v0, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1916
    return-void

    .line 1903
    .end local v4    # "msgId":I
    .end local v14    # "pendingMessage":Lcom/sec/internal/ims/sms/SmsEvent;
    :cond_b
    :goto_5
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v4, "sendDeliverReport data is null or data is incorrect"

    invoke-static {v0, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1904
    return-void
.end method

.method public sendHWParamToHQM(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 12
    .param p1, "type"    # I
    .param p2, "id"    # Ljava/lang/String;
    .param p3, "feature"    # Ljava/lang/String;
    .param p4, "hitType"    # Ljava/lang/String;
    .param p5, "ver"    # Ljava/lang/String;
    .param p6, "manufacture"    # Ljava/lang/String;
    .param p7, "dev_custom_dataset"    # Ljava/lang/String;
    .param p8, "custom_dataset"    # Ljava/lang/String;
    .param p9, "pri_custom_dataset"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 2262
    move-object v0, p0

    iget-object v1, v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->mContext:Landroid/content/Context;

    const-string v2, "HqmManagerService"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/SemHqmManager;

    .line 2263
    .local v1, "hqm":Landroid/os/SemHqmManager;
    if-nez v1, :cond_0

    .line 2264
    const/4 v2, 0x0

    return v2

    .line 2266
    :cond_0
    move-object v2, v1

    move v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    move-object/from16 v10, p8

    move-object/from16 v11, p9

    invoke-virtual/range {v2 .. v11}, Landroid/os/SemHqmManager;->sendHWParamToHQM(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    return v2
.end method

.method public sendSMSOverIMS(I[BLjava/lang/String;Ljava/lang/String;IZ)V
    .locals 34
    .param p1, "phoneId"    # I
    .param p2, "pdu"    # [B
    .param p3, "destAddr"    # Ljava/lang/String;
    .param p4, "contentType"    # Ljava/lang/String;
    .param p5, "msgId"    # I
    .param p6, "isSMMA"    # Z

    .line 1606
    move-object/from16 v8, p0

    move/from16 v9, p1

    move-object/from16 v10, p2

    move-object/from16 v7, p3

    move-object/from16 v11, p4

    move/from16 v12, p5

    invoke-virtual/range {p0 .. p1}, Lcom/sec/internal/ims/sms/SmsServiceModule;->getImsRegistration(I)Lcom/sec/ims/ImsRegistration;

    move-result-object v0

    .line 1607
    .local v0, "regInfo":Lcom/sec/ims/ImsRegistration;
    const/4 v1, 0x1

    invoke-virtual {v8, v9, v1}, Lcom/sec/internal/ims/sms/SmsServiceModule;->getImsRegistration(IZ)Lcom/sec/ims/ImsRegistration;

    move-result-object v13

    .line 1608
    .local v13, "eRegInfo":Lcom/sec/ims/ImsRegistration;
    invoke-static/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v14

    .line 1609
    .local v14, "mno":Lcom/sec/internal/ims/util/Mno;
    const/4 v2, 0x0

    .line 1611
    .local v2, "isVzwE911":Z
    sget-object v3, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "sendSMSOverIMS: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1613
    new-instance v3, Lcom/sec/internal/ims/sms/SmsEvent;

    invoke-direct {v3}, Lcom/sec/internal/ims/sms/SmsEvent;-><init>()V

    move-object v15, v3

    .line 1614
    .local v15, "sendMessage":Lcom/sec/internal/ims/sms/SmsEvent;
    invoke-virtual {v15, v11}, Lcom/sec/internal/ims/sms/SmsEvent;->setContentType(Ljava/lang/String;)V

    .line 1616
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    const/4 v6, 0x0

    if-ne v14, v3, :cond_2

    const-string v3, "911"

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 1617
    const-string/jumbo v3, "ro.product.first_api_level"

    invoke-static {v3, v6}, Landroid/os/SemSystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v3

    const/16 v6, 0x1d

    if-lt v3, v6, :cond_2

    .line 1618
    const/4 v2, 0x1

    .line 1619
    sget-object v3, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "sendSMSOverIMS: isVzwE911 = true, mEmergencyRegiProcessiong = "

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v8, Lcom/sec/internal/ims/sms/SmsServiceModule;->mEmergencyRegiProcessiong:[Z

    aget-boolean v4, v4, v9

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1622
    if-eqz v13, :cond_0

    .line 1623
    sget-object v3, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v4, "sendSMSOverIMS: regInfo = eRegInfo"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1624
    move-object v0, v13

    move-object v6, v0

    move/from16 v18, v2

    goto :goto_0

    .line 1626
    :cond_0
    invoke-virtual {v15, v9}, Lcom/sec/internal/ims/sms/SmsEvent;->setEventType(I)V

    .line 1627
    invoke-virtual {v15, v12}, Lcom/sec/internal/ims/sms/SmsEvent;->setMessageID(I)V

    .line 1628
    invoke-virtual {v15, v10}, Lcom/sec/internal/ims/sms/SmsEvent;->setData([B)V

    .line 1629
    invoke-virtual {v15, v7}, Lcom/sec/internal/ims/sms/SmsEvent;->setSmscAddr(Ljava/lang/String;)V

    .line 1630
    iget-object v3, v8, Lcom/sec/internal/ims/sms/SmsServiceModule;->mEmergencyPendingQueue:Ljava/util/ArrayList;

    invoke-virtual {v3, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/LinkedList;

    invoke-virtual {v3, v15}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 1631
    iget-object v3, v8, Lcom/sec/internal/ims/sms/SmsServiceModule;->mEmergencyRegiProcessiong:[Z

    aget-boolean v4, v3, v9

    if-nez v4, :cond_1

    .line 1632
    aput-boolean v1, v3, v9

    .line 1633
    const/4 v1, 0x4

    invoke-virtual {v8, v1, v15}, Lcom/sec/internal/ims/sms/SmsServiceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v8, v1}, Lcom/sec/internal/ims/sms/SmsServiceModule;->sendMessage(Landroid/os/Message;)Z

    .line 1634
    const/4 v1, 0x6

    invoke-virtual {v8, v1, v15}, Lcom/sec/internal/ims/sms/SmsServiceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    const-wide/16 v3, 0x2710

    invoke-virtual {v8, v1, v3, v4}, Lcom/sec/internal/ims/sms/SmsServiceModule;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 1637
    :cond_1
    return-void

    .line 1644
    :cond_2
    move-object v6, v0

    move/from16 v18, v2

    .end local v0    # "regInfo":Lcom/sec/ims/ImsRegistration;
    .end local v2    # "isVzwE911":Z
    .local v6, "regInfo":Lcom/sec/ims/ImsRegistration;
    .local v18, "isVzwE911":Z
    :goto_0
    invoke-direct {v8, v6}, Lcom/sec/internal/ims/sms/SmsServiceModule;->isProhibited(Lcom/sec/ims/ImsRegistration;)Z

    move-result v0

    const-string/jumbo v4, "sendSMSOverIMS"

    const-string v2, "SSM_sendSMSOverIMS_notRegi"

    move-object/from16 v19, v5

    const-string v5, "0"

    if-nez v0, :cond_2e

    if-nez v6, :cond_3

    move-object v0, v2

    move-object v2, v6

    move-object/from16 v23, v13

    const/4 v10, 0x0

    move-object v6, v5

    const/16 v5, 0x2f

    goto/16 :goto_18

    .line 1674
    :cond_3
    invoke-virtual {v15, v6}, Lcom/sec/internal/ims/sms/SmsEvent;->setImsRegistration(Lcom/sec/ims/ImsRegistration;)V

    .line 1675
    invoke-static {}, Lcom/sec/internal/ims/util/os/Debug;->isProductShip()I

    move-result v0

    const-string/jumbo v3, "sendSMSOverIMS: destAddr="

    const/4 v1, 0x3

    if-eqz v0, :cond_4

    if-eqz v7, :cond_4

    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->length()I

    move-result v0

    if-le v0, v1, :cond_4

    .line 1676
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v21, v2

    move-object/from16 v22, v4

    const/4 v2, 0x0

    const/4 v3, 0x3

    invoke-virtual {v7, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 1675
    :cond_4
    move-object/from16 v21, v2

    move-object/from16 v22, v4

    .line 1678
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1681
    :goto_1
    sget-object v0, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v14, v0, :cond_5

    .line 1684
    if-eqz v7, :cond_5

    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0xe

    if-ne v0, v1, :cond_5

    .line 1685
    const-string v0, "0111"

    invoke-virtual {v7, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    const/4 v0, 0x4

    invoke-virtual {v7, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/sms/GsmSmsUtil;->isNanp(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 1686
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "6.5.2b is applied"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1687
    const/4 v0, 0x3

    invoke-virtual {v7, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    move-object v7, v0

    .line 1690
    .end local p3    # "destAddr":Ljava/lang/String;
    .local v7, "destAddr":Ljava/lang/String;
    :cond_5
    const-string v0, "application/vnd.3gpp.sms"

    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, ""

    if-eqz v0, :cond_24

    .line 1691
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/sms/SmsServiceModule;->getIncreasedRPRef()I

    move-result v0

    invoke-virtual {v15, v0}, Lcom/sec/internal/ims/sms/SmsEvent;->setRpRef(I)V

    .line 1695
    if-nez p6, :cond_6

    .line 1696
    invoke-static/range {p2 .. p2}, Lcom/sec/internal/ims/sms/GsmSmsUtil;->getSCAFromPdu([B)Ljava/lang/String;

    move-result-object v0

    .local v0, "sca":Ljava/lang/String;
    goto :goto_2

    .line 1698
    .end local v0    # "sca":Ljava/lang/String;
    :cond_6
    move-object v0, v7

    .line 1700
    .restart local v0    # "sca":Ljava/lang/String;
    :goto_2
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 1701
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->RJIL:Lcom/sec/internal/ims/util/Mno;

    if-eq v14, v2, :cond_8

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->CTC:Lcom/sec/internal/ims/util/Mno;

    if-eq v14, v2, :cond_8

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->CTCMO:Lcom/sec/internal/ims/util/Mno;

    if-ne v14, v2, :cond_7

    move-object/from16 v20, v6

    move-object/from16 v23, v13

    move-object v13, v7

    goto :goto_3

    .line 1705
    :cond_7
    sget-object v1, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "pdu is malformed. no SCA"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1706
    const-string v1, "SSM_sendSMSOverIMS_emptySCA"

    const/4 v2, 0x1

    invoke-direct {v8, v5, v1, v2, v9}, Lcom/sec/internal/ims/sms/SmsServiceModule;->sendSMOTInfoToHQM(Ljava/lang/String;Ljava/lang/String;ZI)V

    .line 1707
    const/16 v4, 0x2711

    const/16 v16, 0x0

    const/16 v17, -0x1

    move-object/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, p5

    move-object/from16 v5, p4

    move-object/from16 v20, v6

    .end local v6    # "regInfo":Lcom/sec/ims/ImsRegistration;
    .local v20, "regInfo":Lcom/sec/ims/ImsRegistration;
    move-object/from16 v6, v16

    move-object/from16 v23, v13

    move-object v13, v7

    .end local v7    # "destAddr":Ljava/lang/String;
    .local v13, "destAddr":Ljava/lang/String;
    .local v23, "eRegInfo":Lcom/sec/ims/ImsRegistration;
    move/from16 v7, v17

    invoke-direct/range {v1 .. v7}, Lcom/sec/internal/ims/sms/SmsServiceModule;->onReceiveSMSAckInternal(IIILjava/lang/String;[BI)V

    .line 1708
    return-void

    .line 1701
    .end local v20    # "regInfo":Lcom/sec/ims/ImsRegistration;
    .end local v23    # "eRegInfo":Lcom/sec/ims/ImsRegistration;
    .restart local v6    # "regInfo":Lcom/sec/ims/ImsRegistration;
    .restart local v7    # "destAddr":Ljava/lang/String;
    .local v13, "eRegInfo":Lcom/sec/ims/ImsRegistration;
    :cond_8
    move-object/from16 v20, v6

    move-object/from16 v23, v13

    move-object v13, v7

    .line 1702
    .end local v6    # "regInfo":Lcom/sec/ims/ImsRegistration;
    .end local v7    # "destAddr":Ljava/lang/String;
    .local v13, "destAddr":Ljava/lang/String;
    .restart local v20    # "regInfo":Lcom/sec/ims/ImsRegistration;
    .restart local v23    # "eRegInfo":Lcom/sec/ims/ImsRegistration;
    :goto_3
    sget-object v2, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v3, "Destination Address 7"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1703
    const-string v0, "7"

    goto :goto_4

    .line 1700
    .end local v20    # "regInfo":Lcom/sec/ims/ImsRegistration;
    .end local v23    # "eRegInfo":Lcom/sec/ims/ImsRegistration;
    .restart local v6    # "regInfo":Lcom/sec/ims/ImsRegistration;
    .restart local v7    # "destAddr":Ljava/lang/String;
    .local v13, "eRegInfo":Lcom/sec/ims/ImsRegistration;
    :cond_9
    move-object/from16 v20, v6

    move-object/from16 v23, v13

    move-object v13, v7

    .line 1712
    .end local v6    # "regInfo":Lcom/sec/ims/ImsRegistration;
    .end local v7    # "destAddr":Ljava/lang/String;
    .local v13, "destAddr":Ljava/lang/String;
    .restart local v20    # "regInfo":Lcom/sec/ims/ImsRegistration;
    .restart local v23    # "eRegInfo":Lcom/sec/ims/ImsRegistration;
    :goto_4
    sget-object v2, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "sendSMSOverIMS: SmscAddr FromPdu="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1713
    move-object v2, v0

    .line 1714
    .local v2, "scaForRpDa":Ljava/lang/String;
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v14, v3, :cond_b

    .line 1717
    if-eqz v13, :cond_a

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v3

    iget-object v4, v8, Lcom/sec/internal/ims/sms/SmsServiceModule;->PREFIX_NUMBER_PLUS:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-le v3, v4, :cond_a

    iget-object v3, v8, Lcom/sec/internal/ims/sms/SmsServiceModule;->PREFIX_NUMBER_PLUS:Ljava/lang/String;

    .line 1718
    invoke-virtual {v13, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_a

    .line 1719
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "+"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v8, Lcom/sec/internal/ims/sms/SmsServiceModule;->PREFIX_NUMBER_PLUS:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v13, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_5

    .line 1720
    :cond_a
    if-eqz v13, :cond_d

    .line 1723
    move-object v0, v13

    goto :goto_5

    .line 1725
    :cond_b
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getGcfPref()Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_d

    .line 1726
    nop

    .line 1727
    invoke-virtual/range {v20 .. v20}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/settings/ImsProfile;->getSmscSet()Ljava/lang/String;

    move-result-object v0

    .line 1729
    if-nez v0, :cond_c

    .line 1730
    const-string v0, "4444"

    .line 1732
    :cond_c
    sget-object v3, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "SMSC SET for GCF :"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1735
    :cond_d
    :goto_5
    if-nez p6, :cond_f

    .line 1736
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v14, v3, :cond_e

    move-object v3, v2

    goto :goto_6

    :cond_e
    move-object v3, v0

    :goto_6
    move-object v2, v3

    .line 1737
    nop

    .line 1738
    invoke-virtual {v15}, Lcom/sec/internal/ims/sms/SmsEvent;->getRpRef()I

    move-result v3

    invoke-static {v2}, Lcom/sec/internal/ims/sms/GsmSmsUtil;->removeSipPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1737
    invoke-static {v10, v3, v4, v1}, Lcom/sec/internal/ims/sms/GsmSmsUtil;->get3gppPduFromTpdu([BILjava/lang/String;Ljava/lang/String;)[B

    move-result-object v3

    invoke-virtual {v15, v3}, Lcom/sec/internal/ims/sms/SmsEvent;->setData([B)V

    goto :goto_7

    .line 1740
    :cond_f
    invoke-virtual {v15}, Lcom/sec/internal/ims/sms/SmsEvent;->getRpRef()I

    move-result v3

    invoke-static {v3}, Lcom/sec/internal/ims/sms/GsmSmsUtil;->getRpSMMAPdu(I)[B

    move-result-object v3

    invoke-virtual {v15, v3}, Lcom/sec/internal/ims/sms/SmsEvent;->setData([B)V

    .line 1744
    :goto_7
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    const-string v4, "PSISMSC: "

    if-eq v14, v3, :cond_17

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-eq v14, v3, :cond_17

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->KDDI:Lcom/sec/internal/ims/util/Mno;

    if-eq v14, v3, :cond_17

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->SPRINT:Lcom/sec/internal/ims/util/Mno;

    if-ne v14, v3, :cond_10

    move-object/from16 p3, v2

    goto/16 :goto_a

    .line 1759
    :cond_10
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->LGU:Lcom/sec/internal/ims/util/Mno;

    if-ne v14, v3, :cond_13

    .line 1761
    iget-object v3, v8, Lcom/sec/internal/ims/sms/SmsServiceModule;->mContext:Landroid/content/Context;

    .line 1762
    invoke-virtual/range {v20 .. v20}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v4

    .line 1761
    invoke-static {v3, v4, v9}, Lcom/sec/internal/ims/settings/DmProfileLoader;->getProfile(Landroid/content/Context;Lcom/sec/ims/settings/ImsProfile;I)Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    .line 1762
    invoke-virtual {v3}, Lcom/sec/ims/settings/ImsProfile;->getSmsPsi()Ljava/lang/String;

    move-result-object v3

    .line 1763
    .local v3, "psi":Ljava/lang/String;
    if-eqz v3, :cond_12

    invoke-virtual {v1, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_11

    goto :goto_8

    .line 1768
    :cond_11
    move-object v0, v3

    .line 1769
    .end local v3    # "psi":Ljava/lang/String;
    move-object/from16 p3, v2

    goto/16 :goto_d

    .line 1764
    .restart local v3    # "psi":Ljava/lang/String;
    :cond_12
    :goto_8
    sget-object v1, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v4, "there is no SMS_PSI"

    invoke-static {v1, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1765
    const-string v1, "SSM_sendSMSOverIMS_LguNoPSI"

    const/4 v4, 0x1

    invoke-direct {v8, v5, v1, v4, v9}, Lcom/sec/internal/ims/sms/SmsServiceModule;->sendSMOTInfoToHQM(Ljava/lang/String;Ljava/lang/String;ZI)V

    .line 1766
    return-void

    .line 1769
    .end local v3    # "psi":Ljava/lang/String;
    :cond_13
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->KT:Lcom/sec/internal/ims/util/Mno;

    if-ne v14, v3, :cond_16

    .line 1772
    iget-object v3, v8, Lcom/sec/internal/ims/sms/SmsServiceModule;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-static {v3, v9}, Lcom/sec/ims/extensions/TelephonyManagerExt;->getPsismsc(Landroid/telephony/TelephonyManager;I)[B

    move-result-object v3

    .line 1773
    .local v3, "psismsc":[B
    if-nez v3, :cond_14

    .line 1774
    sget-object v4, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v6, "there is no PSISMSC"

    invoke-static {v4, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move-object/from16 p3, v2

    goto/16 :goto_d

    .line 1776
    :cond_14
    new-instance v6, Ljava/lang/String;

    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    move-result-object v7

    invoke-direct {v6, v3, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 1777
    .local v6, "t_sca":Ljava/lang/String;
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_15

    const-string v7, ";"

    invoke-virtual {v6, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v7

    if-lez v7, :cond_15

    .line 1778
    const-string v7, ";"

    invoke-virtual {v6, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v7

    move-object/from16 p3, v2

    const/4 v2, 0x0

    .end local v2    # "scaForRpDa":Ljava/lang/String;
    .local p3, "scaForRpDa":Ljava/lang/String;
    invoke-virtual {v6, v2, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    goto :goto_9

    .line 1777
    .end local p3    # "scaForRpDa":Ljava/lang/String;
    .restart local v2    # "scaForRpDa":Ljava/lang/String;
    :cond_15
    move-object/from16 p3, v2

    .line 1780
    .end local v2    # "scaForRpDa":Ljava/lang/String;
    .restart local p3    # "scaForRpDa":Ljava/lang/String;
    :goto_9
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_1c

    .line 1781
    move-object v0, v6

    .line 1782
    sget-object v2, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_d

    .line 1769
    .end local v3    # "psismsc":[B
    .end local v6    # "t_sca":Ljava/lang/String;
    .end local p3    # "scaForRpDa":Ljava/lang/String;
    .restart local v2    # "scaForRpDa":Ljava/lang/String;
    :cond_16
    move-object/from16 p3, v2

    .end local v2    # "scaForRpDa":Ljava/lang/String;
    .restart local p3    # "scaForRpDa":Ljava/lang/String;
    goto :goto_d

    .line 1744
    .end local p3    # "scaForRpDa":Ljava/lang/String;
    .restart local v2    # "scaForRpDa":Ljava/lang/String;
    :cond_17
    move-object/from16 p3, v2

    .line 1746
    .end local v2    # "scaForRpDa":Ljava/lang/String;
    .restart local p3    # "scaForRpDa":Ljava/lang/String;
    :goto_a
    iget-object v2, v8, Lcom/sec/internal/ims/sms/SmsServiceModule;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-static {v2, v9}, Lcom/sec/ims/extensions/TelephonyManagerExt;->getPsismsc(Landroid/telephony/TelephonyManager;I)[B

    move-result-object v2

    .line 1747
    .local v2, "psismsc":[B
    if-eqz v2, :cond_18

    .line 1748
    new-instance v3, Ljava/lang/String;

    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    move-result-object v6

    invoke-direct {v3, v2, v6}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    move-object v0, v3

    .line 1749
    sget-object v3, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_c

    .line 1750
    :cond_18
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->SPRINT:Lcom/sec/internal/ims/util/Mno;

    if-ne v14, v3, :cond_1b

    .line 1751
    iget-object v3, v8, Lcom/sec/internal/ims/sms/SmsServiceModule;->mContext:Landroid/content/Context;

    .line 1752
    invoke-virtual/range {v20 .. v20}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v4

    .line 1751
    invoke-static {v3, v4, v9}, Lcom/sec/internal/ims/settings/DmProfileLoader;->getProfile(Landroid/content/Context;Lcom/sec/ims/settings/ImsProfile;I)Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    .line 1752
    invoke-virtual {v3}, Lcom/sec/ims/settings/ImsProfile;->getSmsPsi()Ljava/lang/String;

    move-result-object v3

    .line 1753
    .local v3, "psi":Ljava/lang/String;
    if-eqz v3, :cond_1a

    invoke-virtual {v1, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_19

    goto :goto_b

    .line 1756
    :cond_19
    move-object v0, v3

    goto :goto_c

    .line 1754
    :cond_1a
    :goto_b
    sget-object v4, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v6, "there is no SMS_PSI"

    invoke-static {v4, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1759
    .end local v2    # "psismsc":[B
    .end local v3    # "psi":Ljava/lang/String;
    :cond_1b
    :goto_c
    nop

    .line 1787
    :cond_1c
    :goto_d
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->DOCOMO:Lcom/sec/internal/ims/util/Mno;

    if-eq v14, v2, :cond_1d

    invoke-virtual {v14}, Lcom/sec/internal/ims/util/Mno;->isOrange()Z

    move-result v2

    if-nez v2, :cond_1d

    invoke-virtual {v14}, Lcom/sec/internal/ims/util/Mno;->isSprint()Z

    move-result v2

    if-eqz v2, :cond_1e

    .line 1789
    :cond_1d
    const/4 v2, 0x1

    iput-boolean v2, v8, Lcom/sec/internal/ims/sms/SmsServiceModule;->mIsRetryIfNoSubmitReport:Z

    .line 1792
    :cond_1e
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    if-eq v14, v2, :cond_20

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-eq v14, v2, :cond_20

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->CU:Lcom/sec/internal/ims/util/Mno;

    if-ne v14, v2, :cond_1f

    goto :goto_e

    :cond_1f
    const/4 v2, 0x0

    goto :goto_f

    :cond_20
    :goto_e
    const/4 v2, 0x1

    .line 1793
    :goto_f
    move-object/from16 v7, v20

    .end local v20    # "regInfo":Lcom/sec/ims/ImsRegistration;
    .local v7, "regInfo":Lcom/sec/ims/ImsRegistration;
    invoke-direct {v8, v7, v0, v2}, Lcom/sec/internal/ims/sms/SmsServiceModule;->getNetworkPreferredUri(Lcom/sec/ims/ImsRegistration;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v2

    .line 1792
    invoke-virtual {v15, v2}, Lcom/sec/internal/ims/sms/SmsEvent;->setSmscAddr(Ljava/lang/String;)V

    .line 1794
    if-nez p6, :cond_21

    .line 1795
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/sms/SmsServiceModule;->getNewMsgId()I

    move-result v2

    and-int/lit16 v2, v2, 0xff

    invoke-virtual {v15, v2}, Lcom/sec/internal/ims/sms/SmsEvent;->setMessageID(I)V

    .line 1796
    invoke-static/range {p2 .. p2}, Lcom/sec/internal/ims/sms/GsmSmsUtil;->getTPMRFromPdu([B)I

    move-result v2

    invoke-virtual {v15, v2}, Lcom/sec/internal/ims/sms/SmsEvent;->setTpMr(I)V

    goto :goto_10

    .line 1798
    :cond_21
    invoke-virtual {v15, v12}, Lcom/sec/internal/ims/sms/SmsEvent;->setMessageID(I)V

    .line 1799
    invoke-virtual {v15, v12}, Lcom/sec/internal/ims/sms/SmsEvent;->setTpMr(I)V

    .line 1802
    :goto_10
    iget-object v2, v8, Lcom/sec/internal/ims/sms/SmsServiceModule;->mPendingQueue:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v15}, Lcom/sec/internal/ims/sms/SmsEvent;->getMessageID()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 1803
    sget-object v2, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "send message already pending"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move-object v3, v1

    goto :goto_12

    .line 1805
    :cond_22
    const/16 v2, 0x64

    invoke-virtual {v15, v2}, Lcom/sec/internal/ims/sms/SmsEvent;->setState(I)V

    .line 1807
    iget-object v2, v8, Lcom/sec/internal/ims/sms/SmsServiceModule;->mTimeoutHandler:Landroid/os/Handler;

    if-eqz v2, :cond_23

    .line 1808
    nop

    .line 1809
    const/4 v3, 0x1

    invoke-virtual {v2, v3, v15}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v4

    move-object v6, v0

    move-object v3, v1

    .end local v0    # "sca":Ljava/lang/String;
    .local v6, "sca":Ljava/lang/String;
    const-wide/32 v0, 0x2bf20

    .line 1808
    invoke-virtual {v2, v4, v0, v1}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_11

    .line 1807
    .end local v6    # "sca":Ljava/lang/String;
    .restart local v0    # "sca":Ljava/lang/String;
    :cond_23
    move-object v6, v0

    move-object v3, v1

    .line 1812
    .end local v0    # "sca":Ljava/lang/String;
    .restart local v6    # "sca":Ljava/lang/String;
    :goto_11
    iget-object v0, v8, Lcom/sec/internal/ims/sms/SmsServiceModule;->mPendingQueue:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v15}, Lcom/sec/internal/ims/sms/SmsEvent;->getMessageID()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, v15}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1814
    .end local v6    # "sca":Ljava/lang/String;
    .end local p3    # "scaForRpDa":Ljava/lang/String;
    :goto_12
    move-object/from16 v20, v7

    const/4 v6, 0x0

    goto/16 :goto_14

    .end local v23    # "eRegInfo":Lcom/sec/ims/ImsRegistration;
    .local v6, "regInfo":Lcom/sec/ims/ImsRegistration;
    .local v7, "destAddr":Ljava/lang/String;
    .local v13, "eRegInfo":Lcom/sec/ims/ImsRegistration;
    :cond_24
    move-object v3, v1

    move-object/from16 v23, v13

    move-object v13, v7

    move-object v7, v6

    .end local v6    # "regInfo":Lcom/sec/ims/ImsRegistration;
    .local v7, "regInfo":Lcom/sec/ims/ImsRegistration;
    .local v13, "destAddr":Ljava/lang/String;
    .restart local v23    # "eRegInfo":Lcom/sec/ims/ImsRegistration;
    const-string v0, "application/vnd.3gpp2.sms"

    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_27

    .line 1817
    :try_start_0
    sget-object v0, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v14, v0, :cond_25

    const/4 v0, 0x1

    goto :goto_13

    :cond_25
    const/4 v0, 0x0

    :goto_13
    invoke-direct {v8, v7, v13, v0}, Lcom/sec/internal/ims/sms/SmsServiceModule;->getNetworkPreferredUri(Lcom/sec/ims/ImsRegistration;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v15, v0}, Lcom/sec/internal/ims/sms/SmsEvent;->setSmscAddr(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1823
    nop

    .line 1825
    const/4 v0, 0x0

    .line 1830
    .local v0, "sendPdu":[B
    move-object/from16 v0, p2

    .line 1831
    invoke-virtual {v15, v0}, Lcom/sec/internal/ims/sms/SmsEvent;->setData([B)V

    .line 1832
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v14, v1, :cond_26

    invoke-virtual {v15}, Lcom/sec/internal/ims/sms/SmsEvent;->getData()[B

    move-result-object v1

    array-length v1, v1

    const/16 v2, 0x100

    if-le v1, v2, :cond_26

    .line 1833
    sget-object v1, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "The maximum SMS message size that can be supported is 256 bytes"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1834
    const-string v1, "SSM_sendSMSOverIMS_overSize"

    const/4 v2, 0x1

    invoke-direct {v8, v5, v1, v2, v9}, Lcom/sec/internal/ims/sms/SmsServiceModule;->sendSMOTInfoToHQM(Ljava/lang/String;Ljava/lang/String;ZI)V

    .line 1835
    return-void

    .line 1838
    :cond_26
    invoke-virtual {v15, v12}, Lcom/sec/internal/ims/sms/SmsEvent;->setMessageID(I)V

    .line 1839
    iput v12, v8, Lcom/sec/internal/ims/sms/SmsServiceModule;->m3GPP2SendingMsgId:I

    move-object/from16 v20, v7

    const/4 v6, 0x0

    goto :goto_14

    .line 1818
    .end local v0    # "sendPdu":[B
    :catch_0
    move-exception v0

    .line 1819
    .local v0, "e":Ljava/lang/NullPointerException;
    invoke-virtual {v0}, Ljava/lang/NullPointerException;->printStackTrace()V

    .line 1820
    const-string v1, "SSM_sendSMSOverIMS_AddrErr"

    const/4 v6, 0x0

    invoke-direct {v8, v5, v1, v6, v9}, Lcom/sec/internal/ims/sms/SmsServiceModule;->sendSMOTInfoToHQM(Ljava/lang/String;Ljava/lang/String;ZI)V

    .line 1821
    const/16 v4, 0x2711

    const/4 v6, 0x0

    const/16 v16, -0x1

    move-object/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, p5

    move-object/from16 v5, p4

    move-object/from16 v20, v7

    .end local v7    # "regInfo":Lcom/sec/ims/ImsRegistration;
    .restart local v20    # "regInfo":Lcom/sec/ims/ImsRegistration;
    move/from16 v7, v16

    invoke-direct/range {v1 .. v7}, Lcom/sec/internal/ims/sms/SmsServiceModule;->onReceiveSMSAckInternal(IIILjava/lang/String;[BI)V

    .line 1822
    return-void

    .line 1814
    .end local v0    # "e":Ljava/lang/NullPointerException;
    .end local v20    # "regInfo":Lcom/sec/ims/ImsRegistration;
    .restart local v7    # "regInfo":Lcom/sec/ims/ImsRegistration;
    :cond_27
    move-object/from16 v20, v7

    const/4 v6, 0x0

    .line 1842
    .end local v7    # "regInfo":Lcom/sec/ims/ImsRegistration;
    .restart local v20    # "regInfo":Lcom/sec/ims/ImsRegistration;
    :goto_14
    invoke-virtual/range {v20 .. v20}, Lcom/sec/ims/ImsRegistration;->getPreferredImpu()Lcom/sec/ims/util/NameAddr;

    move-result-object v0

    if-nez v0, :cond_2a

    .line 1844
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "sendSMSOverIMS() called. but not registered IMS"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1846
    const/16 v3, 0x3e7

    const/4 v4, 0x0

    const/4 v0, 0x0

    const-string v2, "1"

    move-object/from16 v1, p0

    move-object/from16 v7, v21

    move-object/from16 v25, v22

    move-object/from16 v26, v5

    move v5, v0

    move v10, v6

    move/from16 v6, p1

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/sms/SmsServiceModule;->sendISMOInfoToHQM(Ljava/lang/String;ILjava/lang/String;ZI)V

    .line 1847
    move-object/from16 v6, v26

    invoke-direct {v8, v6, v7, v10, v9}, Lcom/sec/internal/ims/sms/SmsServiceModule;->sendSMOTInfoToHQM(Ljava/lang/String;Ljava/lang/String;ZI)V

    .line 1848
    iput v12, v8, Lcom/sec/internal/ims/sms/SmsServiceModule;->m3GPP2SendingMsgId:I

    .line 1850
    :try_start_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v5, 0x2f

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v4, v25

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1851
    iget-object v0, v8, Lcom/sec/internal/ims/sms/SmsServiceModule;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_29

    .line 1852
    iget-object v0, v8, Lcom/sec/internal/ims/sms/SmsServiceModule;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/RemoteCallbackList;

    .line 1854
    .local v0, "listeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Lcom/sec/ims/sms/ISmsServiceEventListener;>;"
    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v1

    .line 1855
    .local v1, "i":I
    :goto_15
    if-lez v1, :cond_28

    .line 1856
    add-int/lit8 v7, v1, -0x1

    .line 1857
    .end local v1    # "i":I
    .local v7, "i":I
    invoke-virtual {v0, v7}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v1

    check-cast v1, Lcom/sec/ims/sms/ISmsServiceEventListener;

    const/16 v3, 0x3e7

    const/4 v5, 0x0

    const/4 v6, -0x1

    move/from16 v2, p5

    move-object/from16 v4, p4

    invoke-interface/range {v1 .. v6}, Lcom/sec/ims/sms/ISmsServiceEventListener;->onReceiveSMSAck(IILjava/lang/String;[BI)V

    move v1, v7

    goto :goto_15

    .line 1860
    .end local v7    # "i":I
    .restart local v1    # "i":I
    :cond_28
    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->finishBroadcast()V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_1

    .line 1864
    .end local v0    # "listeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Lcom/sec/ims/sms/ISmsServiceEventListener;>;"
    .end local v1    # "i":I
    :cond_29
    goto :goto_16

    .line 1862
    :catch_1
    move-exception v0

    .line 1863
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 1865
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_16
    return-void

    .line 1867
    :cond_2a
    move v10, v6

    move-object/from16 v2, v20

    .end local v20    # "regInfo":Lcom/sec/ims/ImsRegistration;
    .local v2, "regInfo":Lcom/sec/ims/ImsRegistration;
    invoke-direct {v8, v2}, Lcom/sec/internal/ims/sms/SmsServiceModule;->getLocalUri(Lcom/sec/ims/ImsRegistration;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v15, v0}, Lcom/sec/internal/ims/sms/SmsEvent;->setLocalUri(Ljava/lang/String;)V

    .line 1870
    iput v10, v8, Lcom/sec/internal/ims/sms/SmsServiceModule;->mRetransCount:I

    .line 1871
    invoke-virtual {v15}, Lcom/sec/internal/ims/sms/SmsEvent;->getContentType()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v8, Lcom/sec/internal/ims/sms/SmsServiceModule;->mLastMOContentType:Ljava/lang/String;

    .line 1872
    iget-object v0, v8, Lcom/sec/internal/ims/sms/SmsServiceModule;->mSmsLogger:Lcom/sec/internal/ims/sms/SmsLogger;

    sget-object v1, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v5, v19

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v1, v4}, Lcom/sec/internal/ims/sms/SmsLogger;->logAndAdd(Ljava/lang/String;Ljava/lang/String;)V

    .line 1874
    const-string v0, "(?<=.{2}).(?=.{2})"

    invoke-virtual {v13, v0, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1875
    .local v0, "da":Ljava/lang/String;
    const v1, 0x50000001

    if-eqz v0, :cond_2b

    .line 1876
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ","

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Lcom/sec/internal/ims/sms/SmsEvent;->toKeyDump()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    goto :goto_17

    .line 1878
    :cond_2b
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ",none,"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Lcom/sec/internal/ims/sms/SmsEvent;->toKeyDump()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 1880
    :goto_17
    iget-object v1, v8, Lcom/sec/internal/ims/sms/SmsServiceModule;->mImsService:Lcom/sec/internal/ims/sms/ISmsServiceInterface;

    invoke-virtual {v15}, Lcom/sec/internal/ims/sms/SmsEvent;->getSmscAddr()Ljava/lang/String;

    move-result-object v25

    invoke-virtual {v15}, Lcom/sec/internal/ims/sms/SmsEvent;->getLocalUri()Ljava/lang/String;

    move-result-object v26

    .line 1881
    invoke-virtual {v15}, Lcom/sec/internal/ims/sms/SmsEvent;->getContentType()Ljava/lang/String;

    move-result-object v27

    .line 1882
    invoke-virtual {v15}, Lcom/sec/internal/ims/sms/SmsEvent;->getData()[B

    move-result-object v28

    const/16 v29, 0x0

    const/16 v30, 0x0

    invoke-virtual {v15}, Lcom/sec/internal/ims/sms/SmsEvent;->getMessageID()I

    move-result v31

    invoke-virtual {v2}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v32

    .line 1880
    move-object/from16 v24, v1

    invoke-interface/range {v24 .. v32}, Lcom/sec/internal/ims/sms/ISmsServiceInterface;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[BZLjava/lang/String;II)V

    .line 1884
    if-eqz v18, :cond_2d

    .line 1885
    iget-object v1, v8, Lcom/sec/internal/ims/sms/SmsServiceModule;->mIntForHandler:[Ljava/lang/Integer;

    aget-object v1, v1, v9

    const/4 v3, 0x7

    invoke-virtual {v8, v3, v1}, Lcom/sec/internal/ims/sms/SmsServiceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 1886
    .local v1, "msg":Landroid/os/Message;
    iget-object v4, v8, Lcom/sec/internal/ims/sms/SmsServiceModule;->mIntForHandler:[Ljava/lang/Integer;

    aget-object v4, v4, v9

    invoke-virtual {v8, v3, v4}, Lcom/sec/internal/ims/sms/SmsServiceModule;->removeMessages(ILjava/lang/Object;)V

    .line 1887
    const-wide/32 v3, 0x493e0

    invoke-virtual {v8, v1, v3, v4}, Lcom/sec/internal/ims/sms/SmsServiceModule;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 1888
    iget-object v3, v8, Lcom/sec/internal/ims/sms/SmsServiceModule;->mIsInScbm:[Z

    aget-boolean v4, v3, v9

    if-nez v4, :cond_2c

    .line 1889
    const/4 v4, 0x1

    aput-boolean v4, v3, v9

    .line 1890
    invoke-direct {v8, v4, v9}, Lcom/sec/internal/ims/sms/SmsServiceModule;->broadcastSCBMState(ZI)V

    .line 1892
    :cond_2c
    sget-object v3, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v4, "SCBM timer was retained by MO E911 SMS"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1894
    .end local v1    # "msg":Landroid/os/Message;
    :cond_2d
    return-void

    .line 1644
    .end local v0    # "da":Ljava/lang/String;
    .end local v2    # "regInfo":Lcom/sec/ims/ImsRegistration;
    .end local v23    # "eRegInfo":Lcom/sec/ims/ImsRegistration;
    .restart local v6    # "regInfo":Lcom/sec/ims/ImsRegistration;
    .local v13, "eRegInfo":Lcom/sec/ims/ImsRegistration;
    .local p3, "destAddr":Ljava/lang/String;
    :cond_2e
    move-object v0, v2

    move-object v2, v6

    move-object/from16 v23, v13

    const/4 v10, 0x0

    move-object v6, v5

    const/16 v5, 0x2f

    .line 1646
    .end local v6    # "regInfo":Lcom/sec/ims/ImsRegistration;
    .end local v13    # "eRegInfo":Lcom/sec/ims/ImsRegistration;
    .restart local v2    # "regInfo":Lcom/sec/ims/ImsRegistration;
    .restart local v23    # "eRegInfo":Lcom/sec/ims/ImsRegistration;
    :goto_18
    const/16 v1, 0x3e7

    .line 1647
    .local v1, "mError":I
    if-eqz v2, :cond_2f

    invoke-virtual {v2}, Lcom/sec/ims/ImsRegistration;->isProhibited()Z

    move-result v3

    if-eqz v3, :cond_2f

    .line 1648
    const/16 v1, 0x309

    move v13, v1

    goto :goto_19

    .line 1650
    :cond_2f
    move v13, v1

    .end local v1    # "mError":I
    .local v13, "mError":I
    :goto_19
    iput v12, v8, Lcom/sec/internal/ims/sms/SmsServiceModule;->m3GPP2SendingMsgId:I

    .line 1651
    sget-object v1, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "sendSMSOverIMS() called. but not registered IMS : "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1652
    const/16 v3, 0x3e7

    const/4 v5, 0x0

    const/16 v16, 0x0

    const-string v17, "1"

    move-object/from16 v1, p0

    move-object/from16 v19, v2

    .end local v2    # "regInfo":Lcom/sec/ims/ImsRegistration;
    .local v19, "regInfo":Lcom/sec/ims/ImsRegistration;
    move-object/from16 v2, v17

    move-object/from16 v33, v4

    move-object v4, v5

    move/from16 v5, v16

    move-object v10, v6

    move/from16 v6, p1

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/sms/SmsServiceModule;->sendISMOInfoToHQM(Ljava/lang/String;ILjava/lang/String;ZI)V

    .line 1653
    const/4 v1, 0x0

    invoke-direct {v8, v10, v0, v1, v9}, Lcom/sec/internal/ims/sms/SmsServiceModule;->sendSMOTInfoToHQM(Ljava/lang/String;Ljava/lang/String;ZI)V

    .line 1656
    :try_start_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x2f

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v1, v33

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1657
    iget-object v0, v8, Lcom/sec/internal/ims/sms/SmsServiceModule;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    .line 1658
    iget-object v0, v8, Lcom/sec/internal/ims/sms/SmsServiceModule;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/RemoteCallbackList;

    .line 1660
    .local v0, "listeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Lcom/sec/ims/sms/ISmsServiceEventListener;>;"
    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v1

    .line 1661
    .local v1, "i":I
    :goto_1a
    if-lez v1, :cond_30

    .line 1662
    add-int/lit8 v10, v1, -0x1

    .line 1663
    .end local v1    # "i":I
    .local v10, "i":I
    invoke-virtual {v0, v10}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v1

    check-cast v1, Lcom/sec/ims/sms/ISmsServiceEventListener;

    const/4 v5, 0x0

    const/4 v6, -0x1

    move/from16 v2, p5

    move v3, v13

    move-object/from16 v4, p4

    invoke-interface/range {v1 .. v6}, Lcom/sec/ims/sms/ISmsServiceEventListener;->onReceiveSMSAck(IILjava/lang/String;[BI)V

    move v1, v10

    goto :goto_1a

    .line 1666
    .end local v10    # "i":I
    .restart local v1    # "i":I
    :cond_30
    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->finishBroadcast()V
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_2

    .line 1670
    .end local v0    # "listeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Lcom/sec/ims/sms/ISmsServiceEventListener;>;"
    .end local v1    # "i":I
    :cond_31
    goto :goto_1b

    .line 1668
    :catch_2
    move-exception v0

    .line 1669
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 1671
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_1b
    return-void
.end method

.method public sendSMSResponse(ZI)V
    .locals 2
    .param p1, "isSuccess"    # Z
    .param p2, "responseCode"    # I

    .line 1897
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "not support sendSMSResponse"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1898
    return-void
.end method

.method public updateCapabilities(I)V
    .locals 4
    .param p1, "phoneId"    # I

    .line 2383
    sget-object v0, Lcom/sec/internal/ims/sms/SmsServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Sms Service updateCapabilities ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2384
    const/4 v0, 0x1

    new-array v0, v0, [I

    const/4 v1, 0x0

    const/16 v2, 0x8

    aput v2, v0, v1

    .line 2385
    .local v0, "capabilities":[I
    array-length v2, v0

    new-array v2, v2, [Z

    .line 2387
    .local v2, "capables":[Z
    invoke-static {v2, v1}, Ljava/util/Arrays;->fill([ZZ)V

    .line 2389
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/sms/SmsServiceModule;->isSmsOverIpEnabled(I)Z

    move-result v3

    aput-boolean v3, v2, v1

    .line 2391
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getGoogleImsAdaptor()Lcom/google/ims/GoogleImsService;

    move-result-object v1

    invoke-virtual {v1, p1, v0, v2}, Lcom/google/ims/GoogleImsService;->updateCapabilities(I[I[Z)V

    .line 2392
    return-void
.end method
