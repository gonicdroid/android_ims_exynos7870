.class public final Lcom/google/ims/ImsSmsImpl;
.super Ljava/lang/Object;
.source "ImsSmsImpl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/ims/ImsSmsImpl$LastSentMessage;,
        Lcom/google/ims/ImsSmsImpl$SmsEventListener;
    }
.end annotation


# static fields
.field private static final CDMA_NETWORK_TYPE:I = 0x1

.field public static final DELIVER_STATUS_ERROR_GENERIC:I = 0x2

.field public static final DELIVER_STATUS_ERROR_NO_MEMORY:I = 0x3

.field public static final DELIVER_STATUS_ERROR_REQUEST_NOT_SUPPORTED:I = 0x4

.field public static final DELIVER_STATUS_OK:I = 0x1

.field private static final EVENT_SMS_DELIVER_REPORT_RETRY:I = 0x2

.field private static final EVENT_SMS_RETRY:I = 0x1

.field private static final GSM_NETWORK_TYPE:I = 0x2

.field private static final IMS_CALL_PERMISSION:Ljava/lang/String; = "android.permission.ACCESS_IMS_CALL_SERVICE"

.field private static MAX_SEND_RETRIES:I = 0x0

.field public static final MO_SENDING_STATE:I = 0x1

.field public static final MO_SEND_COMPLETE:I = 0x2

.field private static final MSG_ID_BASE:I = 0x3e8

.field private static final RETRANS_ON_RP_ERROR_TIMEOUT:I = 0x3

.field public static final RP_CAUSE_CONGESTION:I = 0x2a

.field public static final RP_CAUSE_DESTINATION_OUT_OF_ORDER:I = 0x1b

.field public static final RP_CAUSE_MEMORY_CAP_EXCEEDED:I = 0x16

.field public static final RP_CAUSE_NONE_ERROR:I = 0x0

.field public static final RP_CAUSE_NOT_COMPATIBLE_PROTOCOL:I = 0x62

.field public static final RP_CAUSE_PROTOCOL_ERROR:I = 0x6f

.field public static final RP_CAUSE_RESOURCES_UNAVAILABLE:I = 0x2f

.field public static final RP_CAUSE_SMS_TRANSFER_REJECTED:I = 0x15

.field public static final RP_CAUSE_TEMPORARY_FAILURE:I = 0x29

.field public static final RP_CAUSE_UNIDENTIFIED_SUBSCRIBER:I = 0x1c

.field public static final RP_CAUSE_UNKNOWN_SUBSCRIBER:I = 0x1e

.field private static final SEND_RETRY_DELAY:I = 0x7530

.field public static final SEND_STATUS_ERROR:I = 0x2

.field public static final SEND_STATUS_ERROR_FALLBACK:I = 0x4

.field public static final SEND_STATUS_ERROR_RETRY:I = 0x3

.field public static final SEND_STATUS_OK:I = 0x1

.field private static final STATE_TIMEOUT:I = 0x1

.field public static final STATUS_REPORT_STATUS_ERROR:I = 0x2

.field public static final STATUS_REPORT_STATUS_OK:I = 0x1

.field private static final SUBMIT_REPORT_TIMEOUT:I = 0x2

.field private static final TIMER_STATE:I = 0x2bf20

.field private static final TIMER_SUBMIT_REPORT:I = 0x9c40

.field public static final TP_CAUSE_INVALID_SME_ADDRESS:I = 0xc3

.field public static final TP_CAUSE_SM_REJECTED_OR_DUPLICATE:I = 0xc5

.field private static mCurrentNetworkType:I

.field public static mRetryCount:I

.field private static mlegacyImsSms:Z


# instance fields
.field private LOG_TAG:Ljava/lang/String;

.field private final LOG_TAG_HEAD:Ljava/lang/String;

.field private mContext:Landroid/content/Context;

.field private final mHandler:Landroid/os/Handler;

.field private mIncommingMagId:I

.field private mLastRetryCount:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Integer;",
            "Lcom/google/ims/ImsSmsImpl$LastSentMessage;",
            ">;"
        }
    .end annotation
.end field

.field private final mLooper:Landroid/os/Looper;

.field private mMessageReference:B

.field private mPendingQueue:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Integer;",
            "Lcom/google/ims/ImsSmsImpl$LastSentMessage;",
            ">;"
        }
    .end annotation
.end field

.field private mPhoneId:I

.field private mSentMessage:Lcom/google/ims/ImsSmsImpl$LastSentMessage;

.field private mSmsEventListener:Lcom/google/ims/ImsSmsImpl$SmsEventListener;

.field private mSmsFallback:Z

.field private mSmsListener:Landroid/telephony/ims/aidl/IImsSmsListener;

.field private mSmsServiceModule:Lcom/sec/internal/ims/sms/SmsServiceModule;

.field private mTpmr:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 85
    const/4 v0, 0x0

    sput-boolean v0, Lcom/google/ims/ImsSmsImpl;->mlegacyImsSms:Z

    .line 89
    const/4 v0, 0x1

    sput v0, Lcom/google/ims/ImsSmsImpl;->MAX_SEND_RETRIES:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;ILandroid/telephony/ims/aidl/IImsSmsListener;)V
    .locals 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "phoneId"    # I
    .param p3, "listener"    # Landroid/telephony/ims/aidl/IImsSmsListener;

    .line 195
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 76
    const-string v0, "ImsSmsImpl"

    iput-object v0, p0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG_HEAD:Ljava/lang/String;

    .line 77
    const-string v1, ""

    iput-object v1, p0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    .line 78
    const/4 v2, 0x0

    iput v2, p0, Lcom/google/ims/ImsSmsImpl;->mPhoneId:I

    .line 79
    const/4 v3, 0x0

    iput-object v3, p0, Lcom/google/ims/ImsSmsImpl;->mSmsListener:Landroid/telephony/ims/aidl/IImsSmsListener;

    .line 80
    iput-object v3, p0, Lcom/google/ims/ImsSmsImpl;->mSmsServiceModule:Lcom/sec/internal/ims/sms/SmsServiceModule;

    .line 81
    new-instance v4, Lcom/google/ims/ImsSmsImpl$SmsEventListener;

    invoke-direct {v4, p0, v3}, Lcom/google/ims/ImsSmsImpl$SmsEventListener;-><init>(Lcom/google/ims/ImsSmsImpl;Lcom/google/ims/ImsSmsImpl$1;)V

    iput-object v4, p0, Lcom/google/ims/ImsSmsImpl;->mSmsEventListener:Lcom/google/ims/ImsSmsImpl$SmsEventListener;

    .line 82
    iput-object v3, p0, Lcom/google/ims/ImsSmsImpl;->mContext:Landroid/content/Context;

    .line 102
    iput-boolean v2, p0, Lcom/google/ims/ImsSmsImpl;->mSmsFallback:Z

    .line 112
    const/16 v4, 0x3e8

    iput v4, p0, Lcom/google/ims/ImsSmsImpl;->mIncommingMagId:I

    .line 113
    iput-object v3, p0, Lcom/google/ims/ImsSmsImpl;->mSentMessage:Lcom/google/ims/ImsSmsImpl$LastSentMessage;

    .line 114
    new-instance v3, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v3}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v3, p0, Lcom/google/ims/ImsSmsImpl;->mPendingQueue:Ljava/util/concurrent/ConcurrentHashMap;

    .line 116
    new-instance v3, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v3}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v3, p0, Lcom/google/ims/ImsSmsImpl;->mLastRetryCount:Ljava/util/concurrent/ConcurrentHashMap;

    .line 196
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "2"

    :goto_0
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    .line 197
    iget-object v1, p0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    const-string v3, "Create"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 198
    iput p2, p0, Lcom/google/ims/ImsSmsImpl;->mPhoneId:I

    .line 199
    iput-object p3, p0, Lcom/google/ims/ImsSmsImpl;->mSmsListener:Landroid/telephony/ims/aidl/IImsSmsListener;

    .line 200
    iput-object p1, p0, Lcom/google/ims/ImsSmsImpl;->mContext:Landroid/content/Context;

    .line 201
    const/4 v1, -0x1

    iput v1, p0, Lcom/google/ims/ImsSmsImpl;->mTpmr:I

    .line 202
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    const-class v3, Lcom/sec/internal/ims/sms/SmsServiceModule;

    .line 203
    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/sms/SmsServiceModule;

    iput-object v1, p0, Lcom/google/ims/ImsSmsImpl;->mSmsServiceModule:Lcom/sec/internal/ims/sms/SmsServiceModule;

    .line 205
    new-instance v1, Landroid/os/HandlerThread;

    invoke-direct {v1, v0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    move-object v0, v1

    .line 206
    .local v0, "thread":Landroid/os/HandlerThread;
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 207
    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    iput-object v1, p0, Lcom/google/ims/ImsSmsImpl;->mLooper:Landroid/os/Looper;

    .line 208
    new-instance v1, Lcom/google/ims/ImsSmsImpl$1;

    iget-object v3, p0, Lcom/google/ims/ImsSmsImpl;->mLooper:Landroid/os/Looper;

    invoke-direct {v1, p0, v3}, Lcom/google/ims/ImsSmsImpl$1;-><init>(Lcom/google/ims/ImsSmsImpl;Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/google/ims/ImsSmsImpl;->mHandler:Landroid/os/Handler;

    .line 227
    const/4 v1, 0x1

    const-string/jumbo v3, "persist.radio.ims.legacysmsip.enabled"

    invoke-static {v3, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v3

    if-ne v1, v3, :cond_1

    move v2, v1

    :cond_1
    sput-boolean v2, Lcom/google/ims/ImsSmsImpl;->mlegacyImsSms:Z

    .line 228
    iget-object v2, p0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "mlegacyImsSms = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v4, Lcom/google/ims/ImsSmsImpl;->mlegacyImsSms:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 229
    sget-boolean v2, Lcom/google/ims/ImsSmsImpl;->mlegacyImsSms:Z

    if-eqz v2, :cond_2

    .line 230
    iget-object v2, p0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    const-string v3, "legacyIms is enabled and use Listener"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 231
    sput-boolean v1, Lcom/google/ims/ImsSmsImpl;->mlegacyImsSms:Z

    .line 234
    :cond_2
    iget-object v1, p0, Lcom/google/ims/ImsSmsImpl;->mSmsServiceModule:Lcom/sec/internal/ims/sms/SmsServiceModule;

    if-eqz v1, :cond_3

    sget-boolean v1, Lcom/google/ims/ImsSmsImpl;->mlegacyImsSms:Z

    if-nez v1, :cond_3

    .line 236
    :try_start_0
    invoke-direct {p0, p2}, Lcom/google/ims/ImsSmsImpl;->registerSmsEventListener(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 239
    :goto_1
    goto :goto_2

    .line 237
    :catch_0
    move-exception v1

    .line 238
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->printStackTrace()V

    .end local v1    # "e":Landroid/os/RemoteException;
    goto :goto_1

    .line 241
    :cond_3
    iget-object v1, p0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    const-string v2, "mSmsServiceModule is null"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 243
    :goto_2
    return-void
.end method

.method static synthetic access$100(Lcom/google/ims/ImsSmsImpl;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/google/ims/ImsSmsImpl;

    .line 75
    iget-object v0, p0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$200(Lcom/google/ims/ImsSmsImpl;IIILcom/sec/internal/ims/sms/SmsResponse;)V
    .locals 0
    .param p0, "x0"    # Lcom/google/ims/ImsSmsImpl;
    .param p1, "x1"    # I
    .param p2, "x2"    # I
    .param p3, "x3"    # I
    .param p4, "x4"    # Lcom/sec/internal/ims/sms/SmsResponse;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 75
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/google/ims/ImsSmsImpl;->handleResult(IIILcom/sec/internal/ims/sms/SmsResponse;)V

    return-void
.end method

.method static synthetic access$300(Lcom/google/ims/ImsSmsImpl;)Landroid/telephony/ims/aidl/IImsSmsListener;
    .locals 1
    .param p0, "x0"    # Lcom/google/ims/ImsSmsImpl;

    .line 75
    iget-object v0, p0, Lcom/google/ims/ImsSmsImpl;->mSmsListener:Landroid/telephony/ims/aidl/IImsSmsListener;

    return-object v0
.end method

.method static synthetic access$402(I)I
    .locals 0
    .param p0, "x0"    # I

    .line 75
    sput p0, Lcom/google/ims/ImsSmsImpl;->mCurrentNetworkType:I

    return p0
.end method

.method static synthetic access$500(Lcom/google/ims/ImsSmsImpl;I)I
    .locals 1
    .param p0, "x0"    # Lcom/google/ims/ImsSmsImpl;
    .param p1, "x1"    # I

    .line 75
    invoke-direct {p0, p1}, Lcom/google/ims/ImsSmsImpl;->getTokenByMessageId(I)I

    move-result v0

    return v0
.end method

.method static synthetic access$600(Lcom/google/ims/ImsSmsImpl;)Ljava/util/concurrent/ConcurrentHashMap;
    .locals 1
    .param p0, "x0"    # Lcom/google/ims/ImsSmsImpl;

    .line 75
    iget-object v0, p0, Lcom/google/ims/ImsSmsImpl;->mPendingQueue:Ljava/util/concurrent/ConcurrentHashMap;

    return-object v0
.end method

.method static synthetic access$700(Lcom/google/ims/ImsSmsImpl;)I
    .locals 1
    .param p0, "x0"    # Lcom/google/ims/ImsSmsImpl;

    .line 75
    iget v0, p0, Lcom/google/ims/ImsSmsImpl;->mPhoneId:I

    return v0
.end method

.method static synthetic access$800(Lcom/google/ims/ImsSmsImpl;IIIIILcom/sec/internal/ims/sms/SmsResponse;)V
    .locals 0
    .param p0, "x0"    # Lcom/google/ims/ImsSmsImpl;
    .param p1, "x1"    # I
    .param p2, "x2"    # I
    .param p3, "x3"    # I
    .param p4, "x4"    # I
    .param p5, "x5"    # I
    .param p6, "x6"    # Lcom/sec/internal/ims/sms/SmsResponse;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 75
    invoke-direct/range {p0 .. p6}, Lcom/google/ims/ImsSmsImpl;->onReceiveSMSSuccssAcknowledgment(IIIIILcom/sec/internal/ims/sms/SmsResponse;)V

    return-void
.end method

.method private canFallback(I)Z
    .locals 12
    .param p1, "smsFormat"    # I

    .line 1164
    iget-object v0, p0, Lcom/google/ims/ImsSmsImpl;->mContext:Landroid/content/Context;

    const-string/jumbo v1, "phone"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 1165
    .local v0, "tm":Landroid/telephony/TelephonyManager;
    invoke-virtual {p0}, Lcom/google/ims/ImsSmsImpl;->getMnoName()Ljava/lang/String;

    move-result-object v1

    .line 1166
    .local v1, "mnoName":Ljava/lang/String;
    iget v2, p0, Lcom/google/ims/ImsSmsImpl;->mPhoneId:I

    const-string v3, "gsm.sim.operator.numeric"

    const-string v4, "00000"

    invoke-static {v2, v3, v4}, Landroid/telephony/TelephonyManager;->getTelephonyProperty(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1167
    .local v2, "simOperator":Ljava/lang/String;
    iget v3, p0, Lcom/google/ims/ImsSmsImpl;->mPhoneId:I

    invoke-static {v3}, Lcom/android/internal/telephony/uicc/IccUtils;->getIccType(I)I

    move-result v3

    .line 1170
    .local v3, "iccType":I
    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v4

    const-string v5, "CHC"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-nez v4, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v4

    const-string v7, "CHM"

    invoke-virtual {v4, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 1171
    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v4

    const-string v7, "CBK"

    invoke-virtual {v4, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 1172
    :cond_0
    const-string v4, "46000"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "46002"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 1173
    const-string v4, "46007"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "46008"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    :cond_1
    if-ne v3, v5, :cond_2

    .line 1175
    return v6

    .line 1179
    :cond_2
    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v4

    const-string v7, "BMC"

    invoke-virtual {v4, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_b

    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v4

    const-string v7, "VMC"

    invoke-virtual {v4, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_b

    .line 1180
    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v4

    const-string v7, "SBM"

    invoke-virtual {v4, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_b

    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v4

    const-string v7, "SPR"

    invoke-virtual {v4, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_3

    goto/16 :goto_2

    .line 1184
    :cond_3
    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v4

    const-string v7, "VZW"

    invoke-virtual {v4, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    const/4 v7, 0x0

    const-string v8, "gsm.operator.isroaming"

    const/4 v9, 0x0

    if-eqz v4, :cond_6

    .line 1185
    iget v4, p0, Lcom/google/ims/ImsSmsImpl;->mPhoneId:I

    invoke-static {v4, v8, v7}, Landroid/telephony/TelephonyManager;->getTelephonyProperty(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v4

    .line 1187
    .local v4, "isRoaming":Z
    iget v10, p0, Lcom/google/ims/ImsSmsImpl;->mPhoneId:I

    invoke-static {v10}, Lcom/android/internal/telephony/TelephonyFeatures;->getVzwDeviceType(I)I

    move-result v10

    const/4 v11, 0x3

    if-eq v10, v11, :cond_5

    if-eqz v4, :cond_4

    .line 1188
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getNetworkType()I

    move-result v10

    const/16 v11, 0xd

    if-ne v10, v11, :cond_4

    goto :goto_0

    .line 1191
    :cond_4
    iget v10, p0, Lcom/google/ims/ImsSmsImpl;->mPhoneId:I

    invoke-static {v10}, Lcom/android/internal/telephony/TelephonyFeatures;->getVzwDeviceType(I)I

    move-result v10

    if-ne v10, v5, :cond_6

    if-ne p1, v6, :cond_6

    .line 1193
    invoke-static {}, Lcom/samsung/android/feature/SemCscFeature;->getInstance()Lcom/samsung/android/feature/SemCscFeature;

    move-result-object v5

    iget v10, p0, Lcom/google/ims/ImsSmsImpl;->mPhoneId:I

    const-string v11, "CscFeature_RIL_SupportVolte"

    invoke-virtual {v5, v10, v11}, Lcom/samsung/android/feature/SemCscFeature;->getBoolean(ILjava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 1194
    iget-object v5, p0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    const-string v6, "do not fallback"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1195
    return v9

    .line 1189
    :cond_5
    :goto_0
    iget-object v5, p0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    const-string v7, "fallback always over NAS (cdmaless / volte roaming)"

    invoke-static {v5, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1190
    return v6

    .line 1199
    .end local v4    # "isRoaming":Z
    :cond_6
    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v4

    const-string v5, "INS"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_9

    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v4

    const-string v5, "INU"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_7

    goto :goto_1

    .line 1209
    :cond_7
    iget-object v4, p0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v10, "serviceState.getState() = "

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v10

    invoke-virtual {v10}, Landroid/telephony/ServiceState;->getState()I

    move-result v10

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1210
    iget v4, p0, Lcom/google/ims/ImsSmsImpl;->mPhoneId:I

    invoke-static {v4, v8, v7}, Landroid/telephony/TelephonyManager;->getTelephonyProperty(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v4

    .line 1212
    .restart local v4    # "isRoaming":Z
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v5

    invoke-virtual {v5}, Landroid/telephony/ServiceState;->getState()I

    move-result v5

    if-nez v5, :cond_8

    if-nez v4, :cond_8

    .line 1213
    return v6

    .line 1215
    :cond_8
    return v9

    .line 1200
    .end local v4    # "isRoaming":Z
    :cond_9
    :goto_1
    iget v4, p0, Lcom/google/ims/ImsSmsImpl;->mPhoneId:I

    const-string v5, "gsm.sim.operator.alpha"

    const-string v7, ""

    invoke-static {v4, v5, v7}, Landroid/telephony/TelephonyManager;->getTelephonyProperty(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1201
    .local v4, "simName":Ljava/lang/String;
    const-string v5, "Vodafone IN"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_a

    .line 1202
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v5

    invoke-virtual {v5}, Landroid/telephony/ServiceState;->getState()I

    move-result v5

    if-nez v5, :cond_a

    .line 1203
    return v6

    .line 1205
    :cond_a
    return v9

    .line 1181
    .end local v4    # "simName":Ljava/lang/String;
    :cond_b
    :goto_2
    return v6
.end method

.method private getMessageReference()B
    .locals 1

    .line 674
    iget-byte v0, p0, Lcom/google/ims/ImsSmsImpl;->mMessageReference:B

    return v0
.end method

.method private getNewMsgId()I
    .locals 2

    .line 382
    iget v0, p0, Lcom/google/ims/ImsSmsImpl;->mIncommingMagId:I

    const v1, 0xffff

    if-ne v0, v1, :cond_0

    .line 383
    const/16 v0, 0x3e8

    iput v0, p0, Lcom/google/ims/ImsSmsImpl;->mIncommingMagId:I

    goto :goto_0

    .line 385
    :cond_0
    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/google/ims/ImsSmsImpl;->mIncommingMagId:I

    .line 387
    :goto_0
    iget v0, p0, Lcom/google/ims/ImsSmsImpl;->mIncommingMagId:I

    return v0
.end method

.method private getRetryCountByToken(I)I
    .locals 6
    .param p1, "token"    # I

    .line 369
    iget-object v0, p0, Lcom/google/ims/ImsSmsImpl;->mLastRetryCount:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 370
    .local v0, "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/Integer;>;"
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 371
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 372
    .local v1, "key":I
    iget-object v2, p0, Lcom/google/ims/ImsSmsImpl;->mLastRetryCount:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/ims/ImsSmsImpl$LastSentMessage;

    invoke-virtual {v2}, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->getToken()I

    move-result v2

    if-ne p1, v2, :cond_0

    .line 373
    iget-object v2, p0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "token = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " retryCount = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/google/ims/ImsSmsImpl;->mLastRetryCount:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/google/ims/ImsSmsImpl$LastSentMessage;

    invoke-virtual {v4}, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->getRetryCount()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 374
    iget-object v2, p0, Lcom/google/ims/ImsSmsImpl;->mLastRetryCount:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/ims/ImsSmsImpl$LastSentMessage;

    invoke-virtual {v2}, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->getRetryCount()I

    move-result v2

    return v2

    .line 376
    .end local v1    # "key":I
    :cond_0
    goto :goto_0

    .line 377
    :cond_1
    const/4 v1, -0x1

    return v1
.end method

.method private getTPMR([B)B
    .locals 4
    .param p1, "pdu"    # [B

    .line 765
    const/4 v0, 0x0

    if-eqz p1, :cond_3

    array-length v1, p1

    if-gtz v1, :cond_0

    goto :goto_1

    .line 769
    :cond_0
    aget-byte v1, p1, v0

    .line 773
    .local v1, "scaLen":I
    if-lez v1, :cond_2

    array-length v2, p1

    add-int/lit8 v3, v1, 0x2

    if-le v2, v3, :cond_2

    add-int/lit8 v2, v1, 0x1

    aget-byte v2, p1, v2

    const/4 v3, 0x1

    and-int/2addr v2, v3

    if-eq v2, v3, :cond_1

    goto :goto_0

    .line 777
    :cond_1
    add-int/lit8 v0, v1, 0x2

    aget-byte v0, p1, v0

    return v0

    .line 774
    :cond_2
    :goto_0
    return v0

    .line 766
    .end local v1    # "scaLen":I
    :cond_3
    :goto_1
    iget-object v1, p0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    const-string v2, "getTPMR() pdu is wrong"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 767
    return v0
.end method

.method private getTokenByMessageId(I)I
    .locals 4
    .param p1, "messageId"    # I

    .line 358
    iget-object v0, p0, Lcom/google/ims/ImsSmsImpl;->mPendingQueue:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 359
    .local v0, "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/Integer;>;"
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 360
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 361
    .local v1, "key":I
    iget-object v2, p0, Lcom/google/ims/ImsSmsImpl;->mPendingQueue:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/ims/ImsSmsImpl$LastSentMessage;

    invoke-virtual {v2}, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->getMessageId()I

    move-result v2

    if-ne p1, v2, :cond_0

    .line 362
    iget-object v2, p0, Lcom/google/ims/ImsSmsImpl;->mPendingQueue:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/ims/ImsSmsImpl$LastSentMessage;

    invoke-virtual {v2}, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->getToken()I

    move-result v2

    return v2

    .line 364
    .end local v1    # "key":I
    :cond_0
    goto :goto_0

    .line 365
    :cond_1
    const/4 v1, -0x1

    return v1
.end method

.method private handleResult(IIILcom/sec/internal/ims/sms/SmsResponse;)V
    .locals 16
    .param p1, "token"    # I
    .param p2, "messageId"    # I
    .param p3, "status"    # I
    .param p4, "response"    # Lcom/sec/internal/ims/sms/SmsResponse;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1084
    move-object/from16 v0, p0

    move/from16 v8, p1

    move/from16 v9, p2

    iget-object v1, v0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handleResult status= "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v10, p3

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1085
    invoke-virtual/range {p0 .. p0}, Lcom/google/ims/ImsSmsImpl;->getMnoName()Ljava/lang/String;

    move-result-object v11

    .line 1087
    .local v11, "mnoName":Ljava/lang/String;
    invoke-virtual/range {p4 .. p4}, Lcom/sec/internal/ims/sms/SmsResponse;->getContentType()I

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x3

    if-ne v1, v3, :cond_5

    .line 1088
    invoke-virtual/range {p4 .. p4}, Lcom/sec/internal/ims/sms/SmsResponse;->getErrorCause()I

    move-result v12

    .line 1089
    .local v12, "errorCause":I
    invoke-virtual/range {p4 .. p4}, Lcom/sec/internal/ims/sms/SmsResponse;->getErrorClass()I

    move-result v13

    .line 1090
    .local v13, "errorClass":I
    invoke-virtual/range {p4 .. p4}, Lcom/sec/internal/ims/sms/SmsResponse;->getReasonCode()I

    move-result v14

    .line 1092
    .local v14, "reason":I
    if-nez v13, :cond_0

    .line 1093
    iget-object v1, v0, Lcom/google/ims/ImsSmsImpl;->mSmsListener:Landroid/telephony/ims/aidl/IImsSmsListener;

    const/4 v4, 0x1

    const/4 v5, 0x0

    move/from16 v2, p1

    move/from16 v3, p2

    move v6, v12

    move v7, v13

    invoke-interface/range {v1 .. v7}, Landroid/telephony/ims/aidl/IImsSmsListener;->onSendSmsResponse(IIIIII)V

    goto/16 :goto_0

    .line 1094
    :cond_0
    if-ne v13, v2, :cond_1

    .line 1095
    iget-object v1, v0, Lcom/google/ims/ImsSmsImpl;->mSmsListener:Landroid/telephony/ims/aidl/IImsSmsListener;

    const/4 v4, 0x3

    move/from16 v2, p1

    move/from16 v3, p2

    move v5, v14

    move v6, v12

    move v7, v13

    invoke-interface/range {v1 .. v7}, Landroid/telephony/ims/aidl/IImsSmsListener;->onSendSmsResponse(IIIIII)V

    goto :goto_0

    .line 1096
    :cond_1
    if-ne v13, v4, :cond_2

    .line 1097
    iget-object v1, v0, Lcom/google/ims/ImsSmsImpl;->mSmsListener:Landroid/telephony/ims/aidl/IImsSmsListener;

    const/4 v4, 0x2

    move/from16 v2, p1

    move/from16 v3, p2

    move v5, v14

    move v6, v12

    move v7, v13

    invoke-interface/range {v1 .. v7}, Landroid/telephony/ims/aidl/IImsSmsListener;->onSendSmsResponse(IIIIII)V

    goto :goto_0

    .line 1098
    :cond_2
    const/16 v1, 0x9

    if-ne v13, v1, :cond_4

    .line 1099
    iget-object v1, v0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Ims failed. Retry to send over 1x"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1100
    invoke-direct {v0, v3}, Lcom/google/ims/ImsSmsImpl;->canFallback(I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 1101
    iget-object v1, v0, Lcom/google/ims/ImsSmsImpl;->mSmsListener:Landroid/telephony/ims/aidl/IImsSmsListener;

    const/4 v4, 0x4

    move/from16 v2, p1

    move/from16 v3, p2

    move v5, v14

    move v6, v12

    move v7, v13

    invoke-interface/range {v1 .. v7}, Landroid/telephony/ims/aidl/IImsSmsListener;->onSendSmsResponse(IIIIII)V

    goto :goto_0

    .line 1103
    :cond_3
    iget-object v1, v0, Lcom/google/ims/ImsSmsImpl;->mSmsListener:Landroid/telephony/ims/aidl/IImsSmsListener;

    const/4 v4, 0x2

    move/from16 v2, p1

    move/from16 v3, p2

    move v5, v14

    move v6, v12

    move v7, v13

    invoke-interface/range {v1 .. v7}, Landroid/telephony/ims/aidl/IImsSmsListener;->onSendSmsResponse(IIIIII)V

    goto :goto_0

    .line 1106
    :cond_4
    iget-object v1, v0, Lcom/google/ims/ImsSmsImpl;->mSmsListener:Landroid/telephony/ims/aidl/IImsSmsListener;

    const/4 v4, 0x2

    move/from16 v2, p1

    move/from16 v3, p2

    move v5, v14

    move v6, v12

    move v7, v13

    invoke-interface/range {v1 .. v7}, Landroid/telephony/ims/aidl/IImsSmsListener;->onSendSmsResponse(IIIIII)V

    .line 1108
    .end local v12    # "errorCause":I
    .end local v13    # "errorClass":I
    .end local v14    # "reason":I
    :goto_0
    move v2, v10

    goto/16 :goto_3

    .line 1109
    :cond_5
    invoke-virtual/range {p4 .. p4}, Lcom/sec/internal/ims/sms/SmsResponse;->getTpdu()[B

    move-result-object v1

    .line 1110
    .local v1, "pdu":[B
    const/4 v5, 0x0

    .line 1111
    .local v5, "tpCause":I
    array-length v6, v1

    if-le v6, v4, :cond_6

    .line 1112
    aget-byte v5, v1, v4

    .line 1114
    :cond_6
    invoke-virtual/range {p4 .. p4}, Lcom/sec/internal/ims/sms/SmsResponse;->getErrorCause()I

    move-result v6

    .line 1115
    .local v6, "rpCause":I
    invoke-virtual/range {p4 .. p4}, Lcom/sec/internal/ims/sms/SmsResponse;->getReasonCode()I

    move-result v7

    .line 1116
    .local v7, "reason":I
    invoke-virtual {v11}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v12

    const-string v13, "BMC"

    invoke-virtual {v12, v13}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    const/16 v13, 0x6f

    if-eqz v12, :cond_8

    const/16 v12, 0xc3

    if-eq v5, v12, :cond_7

    if-eq v6, v13, :cond_7

    const/16 v12, 0x1e

    if-eq v6, v12, :cond_7

    const/16 v12, 0x1c

    if-ne v6, v12, :cond_8

    .line 1121
    :cond_7
    const/4 v10, 0x2

    move v2, v10

    .end local p3    # "status":I
    .local v10, "status":I
    goto :goto_2

    .line 1122
    .end local v10    # "status":I
    .restart local p3    # "status":I
    :cond_8
    invoke-virtual {v11}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v12

    const-string v14, "KTT"

    invoke-virtual {v12, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    const/16 v14, 0x62

    const/16 v15, 0x2f

    const/16 v3, 0x2a

    const/16 v4, 0x29

    if-eqz v12, :cond_a

    if-eq v6, v4, :cond_9

    if-eq v6, v3, :cond_9

    if-eq v6, v15, :cond_9

    if-eq v6, v14, :cond_9

    if-ne v6, v13, :cond_a

    .line 1128
    :cond_9
    const/4 v3, 0x2

    move v2, v3

    .end local p3    # "status":I
    .local v3, "status":I
    goto :goto_2

    .line 1129
    .end local v3    # "status":I
    .restart local p3    # "status":I
    :cond_a
    invoke-static {}, Lcom/samsung/android/feature/SemCscFeature;->getInstance()Lcom/samsung/android/feature/SemCscFeature;

    move-result-object v12

    const-string v2, "CscFeature_RIL_SmsNttRequirement"

    invoke-virtual {v12, v2}, Lcom/samsung/android/feature/SemCscFeature;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_b

    const/16 v2, 0x15

    if-ne v6, v2, :cond_b

    const/16 v2, 0xc5

    if-ne v5, v2, :cond_b

    .line 1132
    iget-object v2, v0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    const-string v3, "Forced success for NTT"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1133
    const/4 v2, 0x1

    .end local p3    # "status":I
    .local v2, "status":I
    goto :goto_2

    .line 1134
    .end local v2    # "status":I
    .restart local p3    # "status":I
    :cond_b
    if-eq v6, v3, :cond_d

    if-eq v6, v13, :cond_d

    if-eq v6, v15, :cond_d

    const/16 v2, 0x1b

    if-eq v6, v2, :cond_d

    if-eq v6, v4, :cond_d

    if-ne v6, v14, :cond_c

    goto :goto_1

    :cond_c
    move v2, v10

    goto :goto_2

    .line 1140
    :cond_d
    :goto_1
    const/4 v2, 0x3

    .line 1143
    .end local p3    # "status":I
    .restart local v2    # "status":I
    :goto_2
    const/4 v3, 0x4

    if-ne v2, v3, :cond_f

    .line 1144
    iget-object v4, v0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    const-string v10, "SEND_STATUS_ERROR_FALLBACK"

    invoke-static {v4, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1145
    const/4 v4, 0x2

    invoke-direct {v0, v4}, Lcom/google/ims/ImsSmsImpl;->canFallback(I)Z

    move-result v10

    if-eqz v10, :cond_e

    .line 1146
    iget-object v4, v0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    const-string v10, "Ims failed. Retry SMS Over SGs/CS"

    invoke-static {v4, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1147
    iget-object v4, v0, Lcom/google/ims/ImsSmsImpl;->mSmsListener:Landroid/telephony/ims/aidl/IImsSmsListener;

    invoke-interface {v4, v8, v9, v3, v7}, Landroid/telephony/ims/aidl/IImsSmsListener;->onSendSmsResult(IIII)V

    goto :goto_3

    .line 1149
    :cond_e
    iget-object v3, v0, Lcom/google/ims/ImsSmsImpl;->mSmsListener:Landroid/telephony/ims/aidl/IImsSmsListener;

    const/4 v4, 0x2

    invoke-interface {v3, v8, v9, v4, v7}, Landroid/telephony/ims/aidl/IImsSmsListener;->onSendSmsResult(IIII)V

    goto :goto_3

    .line 1151
    :cond_f
    const/4 v3, 0x3

    if-ne v2, v3, :cond_10

    .line 1152
    iget-object v4, v0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    const-string v10, "SEND_STATUS_ERROR_RETRY"

    invoke-static {v4, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1153
    iget-object v4, v0, Lcom/google/ims/ImsSmsImpl;->mSmsListener:Landroid/telephony/ims/aidl/IImsSmsListener;

    invoke-interface {v4, v8, v9, v3, v7}, Landroid/telephony/ims/aidl/IImsSmsListener;->onSendSmsResult(IIII)V

    goto :goto_3

    .line 1154
    :cond_10
    invoke-virtual/range {p4 .. p4}, Lcom/sec/internal/ims/sms/SmsResponse;->getErrorCause()I

    move-result v3

    if-nez v3, :cond_11

    const/4 v3, 0x1

    if-ne v2, v3, :cond_11

    .line 1155
    iget-object v4, v0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    const-string v10, "SEND_STATUS_OK"

    invoke-static {v4, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1156
    iget-object v4, v0, Lcom/google/ims/ImsSmsImpl;->mSmsListener:Landroid/telephony/ims/aidl/IImsSmsListener;

    invoke-interface {v4, v8, v9, v3, v7}, Landroid/telephony/ims/aidl/IImsSmsListener;->onSendSmsResult(IIII)V

    goto :goto_3

    .line 1158
    :cond_11
    iget-object v3, v0, Lcom/google/ims/ImsSmsImpl;->mSmsListener:Landroid/telephony/ims/aidl/IImsSmsListener;

    invoke-interface {v3, v8, v9, v2, v7}, Landroid/telephony/ims/aidl/IImsSmsListener;->onSendSmsResult(IIII)V

    .line 1161
    .end local v1    # "pdu":[B
    .end local v5    # "tpCause":I
    .end local v6    # "rpCause":I
    .end local v7    # "reason":I
    :goto_3
    return-void
.end method

.method private isTPRDset([B)Z
    .locals 5
    .param p1, "pdu"    # [B

    .line 741
    const/4 v0, 0x0

    if-eqz p1, :cond_4

    array-length v1, p1

    if-gtz v1, :cond_0

    goto :goto_1

    .line 745
    :cond_0
    aget-byte v1, p1, v0

    .line 749
    .local v1, "scaLen":I
    if-lez v1, :cond_3

    array-length v2, p1

    add-int/lit8 v3, v1, 0x1

    if-le v2, v3, :cond_3

    add-int/lit8 v2, v1, 0x1

    aget-byte v2, p1, v2

    const/4 v3, 0x1

    and-int/2addr v2, v3

    if-eq v2, v3, :cond_1

    goto :goto_0

    .line 754
    :cond_1
    add-int/lit8 v2, v1, 0x1

    aget-byte v2, p1, v2

    const/4 v4, 0x4

    and-int/2addr v2, v4

    if-ne v2, v4, :cond_2

    .line 755
    iget-object v0, p0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    const-string v2, "isTPRDset() return true"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 756
    return v3

    .line 758
    :cond_2
    iget-object v2, p0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    const-string v3, "isTPRDset() return false"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 759
    return v0

    .line 750
    :cond_3
    :goto_0
    iget-object v2, p0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    const-string v3, "isTPRDset() sca is wrong: return false"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 751
    return v0

    .line 742
    .end local v1    # "scaLen":I
    :cond_4
    :goto_1
    iget-object v1, p0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    const-string v2, "isTPRDset() pdu is wrong: return false"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 743
    return v0
.end method

.method private onReceiveSMSDeliveryReportAck(II)V
    .locals 3
    .param p1, "reasonCode"    # I
    .param p2, "retryAfter"    # I

    .line 663
    iget-object v0, p0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onReceiveSMSDeliveryReportAck: Reason "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " retryAfter "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 664
    invoke-static {}, Lcom/samsung/android/feature/SemCscFeature;->getInstance()Lcom/samsung/android/feature/SemCscFeature;

    move-result-object v0

    iget v1, p0, Lcom/google/ims/ImsSmsImpl;->mPhoneId:I

    const-string v2, "CscFeature_RIL_SmsCml"

    invoke-virtual {v0, v1, v2}, Lcom/samsung/android/feature/SemCscFeature;->getBoolean(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    if-eq p2, v0, :cond_0

    .line 667
    const/4 v0, 0x4

    sput v0, Lcom/google/ims/ImsSmsImpl;->MAX_SEND_RETRIES:I

    .line 671
    :cond_0
    return-void
.end method

.method private onReceiveSMSSuccssAcknowledgment(IIIIILcom/sec/internal/ims/sms/SmsResponse;)V
    .locals 16
    .param p1, "phoneId"    # I
    .param p2, "token"    # I
    .param p3, "messageId"    # I
    .param p4, "nReasonCode"    # I
    .param p5, "nRetryAfter"    # I
    .param p6, "response"    # Lcom/sec/internal/ims/sms/SmsResponse;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 825
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move-object/from16 v6, p6

    iget-object v7, v0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "onReceiveSMSSuccssAcknowledgment: token = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " messageId = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 826
    invoke-virtual/range {p0 .. p0}, Lcom/google/ims/ImsSmsImpl;->getMnoName()Ljava/lang/String;

    move-result-object v7

    .line 827
    .local v7, "mnoName":Ljava/lang/String;
    invoke-virtual/range {p0 .. p0}, Lcom/google/ims/ImsSmsImpl;->getMnoName()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v8

    .line 830
    .local v8, "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/sms/SmsResponse;->getContentType()I

    move-result v10

    const/4 v11, 0x0

    const/4 v12, 0x1

    if-ne v10, v12, :cond_0

    move v10, v12

    goto :goto_0

    :cond_0
    move v10, v11

    .line 833
    .local v10, "isCdmaContentType":Z
    :goto_0
    iget-object v13, v0, Lcom/google/ims/ImsSmsImpl;->mPendingQueue:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/google/ims/ImsSmsImpl$LastSentMessage;

    .line 835
    .local v13, "sentMessage":Lcom/google/ims/ImsSmsImpl$LastSentMessage;
    if-eqz v13, :cond_1

    .line 836
    iget-object v14, v0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v12, "sentMessage : token = "

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->getToken()I

    move-result v12

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 837
    invoke-virtual {v13}, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->getMessageId()I

    move-result v9

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " statusReport = "

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 838
    invoke-virtual {v13}, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->getStatusReportRequested()Z

    move-result v9

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 836
    invoke-static {v14, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 839
    invoke-virtual {v13}, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->getStatusReportRequested()Z

    move-result v9

    if-eqz v9, :cond_2

    .line 840
    invoke-virtual {v13, v3}, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->setMessageId(I)V

    .line 841
    invoke-virtual {v13, v2}, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->setToken(I)V

    .line 842
    iget-object v9, v0, Lcom/google/ims/ImsSmsImpl;->mPendingQueue:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v9, v12, v13}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 845
    :cond_1
    iget-object v9, v0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v12, "sentMessage is null"

    invoke-static {v9, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 848
    :cond_2
    :goto_1
    invoke-virtual {v6, v3}, Lcom/sec/internal/ims/sms/SmsResponse;->setMessageRef(I)V

    .line 850
    const/16 v9, 0x2710

    const/16 v14, 0x9

    if-ge v9, v4, :cond_8

    const/16 v9, 0x2af8

    if-ge v4, v9, :cond_8

    .line 851
    iget-object v9, v0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "onReceiveSMSSuccssAcknowledgment nReasonCode = "

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v9, v12}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 852
    const/16 v9, 0x2711

    if-eq v4, v9, :cond_6

    const/16 v9, 0x2712

    if-eq v4, v9, :cond_4

    .line 873
    if-eqz v10, :cond_3

    .line 874
    const/4 v9, 0x3

    invoke-virtual {v6, v9}, Lcom/sec/internal/ims/sms/SmsResponse;->setErrorClass(I)V

    .line 875
    const/16 v9, 0x6b

    invoke-virtual {v6, v9}, Lcom/sec/internal/ims/sms/SmsResponse;->setErrorCause(I)V

    goto :goto_2

    .line 877
    :cond_3
    invoke-virtual {v6, v11}, Lcom/sec/internal/ims/sms/SmsResponse;->setErrorClass(I)V

    .line 878
    invoke-virtual {v6, v14}, Lcom/sec/internal/ims/sms/SmsResponse;->setErrorCause(I)V

    goto :goto_2

    .line 864
    :cond_4
    if-eqz v10, :cond_5

    .line 865
    invoke-virtual {v6, v14}, Lcom/sec/internal/ims/sms/SmsResponse;->setErrorClass(I)V

    goto :goto_2

    .line 867
    :cond_5
    invoke-virtual {v6, v11}, Lcom/sec/internal/ims/sms/SmsResponse;->setErrorClass(I)V

    .line 868
    const/16 v9, 0x13

    invoke-virtual {v6, v9}, Lcom/sec/internal/ims/sms/SmsResponse;->setErrorCause(I)V

    .line 870
    goto :goto_2

    .line 854
    :cond_6
    if-eqz v10, :cond_7

    .line 855
    const/4 v9, 0x3

    invoke-virtual {v6, v9}, Lcom/sec/internal/ims/sms/SmsResponse;->setErrorClass(I)V

    .line 856
    const/16 v9, 0x69

    invoke-virtual {v6, v9}, Lcom/sec/internal/ims/sms/SmsResponse;->setErrorCause(I)V

    goto :goto_2

    .line 858
    :cond_7
    invoke-virtual {v6, v11}, Lcom/sec/internal/ims/sms/SmsResponse;->setErrorClass(I)V

    .line 859
    const/4 v9, 0x4

    invoke-virtual {v6, v9}, Lcom/sec/internal/ims/sms/SmsResponse;->setErrorCause(I)V

    .line 861
    nop

    .line 881
    :goto_2
    const/4 v9, 0x2

    invoke-direct {v0, v2, v3, v9, v6}, Lcom/google/ims/ImsSmsImpl;->handleResult(IIILcom/sec/internal/ims/sms/SmsResponse;)V

    .line 882
    return-void

    .line 885
    :cond_8
    invoke-virtual {v7}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v9

    const-string v12, "VZW"

    invoke-virtual {v9, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    const-wide/16 v11, 0x7530

    const/16 v15, 0x190

    if-eqz v9, :cond_f

    .line 886
    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/sms/SmsResponse;->getReasonCode()I

    move-result v9

    if-lt v9, v15, :cond_b

    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/sms/SmsResponse;->getReasonCode()I

    move-result v9

    const/16 v15, 0x257

    if-gt v9, v15, :cond_b

    if-eqz v13, :cond_b

    .line 887
    iget-object v9, v0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v14, "sentMessage.mRetryCount =  "

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v14, v13, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->mRetryCount:I

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v14, ", MAX_SEND_RETRIES= "

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v14, Lcom/google/ims/ImsSmsImpl;->MAX_SEND_RETRIES:I

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v9, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 888
    iget v9, v13, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->mRetryCount:I

    sget v14, Lcom/google/ims/ImsSmsImpl;->MAX_SEND_RETRIES:I

    if-ge v9, v14, :cond_9

    .line 891
    iget-object v9, v0, Lcom/google/ims/ImsSmsImpl;->mHandler:Landroid/os/Handler;

    const/4 v14, 0x1

    invoke-virtual {v9, v14, v2, v3, v6}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v9

    .line 892
    .local v9, "msg":Landroid/os/Message;
    iget-object v15, v0, Lcom/google/ims/ImsSmsImpl;->mHandler:Landroid/os/Handler;

    invoke-virtual {v15, v9, v11, v12}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 893
    iget v11, v13, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->mRetryCount:I

    add-int/2addr v11, v14

    iput v11, v13, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->mRetryCount:I

    .line 894
    invoke-virtual {v13, v6}, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->storeSmsReponse(Lcom/sec/internal/ims/sms/SmsResponse;)V

    .line 896
    .end local v9    # "msg":Landroid/os/Message;
    goto/16 :goto_b

    .line 897
    :cond_9
    if-eqz v10, :cond_a

    .line 898
    const/16 v9, 0x9

    invoke-virtual {v6, v9}, Lcom/sec/internal/ims/sms/SmsResponse;->setErrorClass(I)V

    .line 899
    const/4 v9, 0x2

    invoke-direct {v0, v2, v3, v9, v6}, Lcom/google/ims/ImsSmsImpl;->handleResult(IIILcom/sec/internal/ims/sms/SmsResponse;)V

    goto/16 :goto_b

    .line 901
    :cond_a
    const/4 v9, 0x0

    invoke-virtual {v6, v9}, Lcom/sec/internal/ims/sms/SmsResponse;->setErrorClass(I)V

    .line 902
    const/16 v9, 0x13

    invoke-virtual {v6, v9}, Lcom/sec/internal/ims/sms/SmsResponse;->setErrorCause(I)V

    .line 903
    const/4 v9, 0x4

    invoke-direct {v0, v2, v3, v9, v6}, Lcom/google/ims/ImsSmsImpl;->handleResult(IIILcom/sec/internal/ims/sms/SmsResponse;)V

    goto/16 :goto_b

    .line 906
    :cond_b
    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/sms/SmsResponse;->getReasonCode()I

    move-result v9

    const/16 v11, 0x309

    if-eq v9, v11, :cond_d

    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/sms/SmsResponse;->getReasonCode()I

    move-result v9

    const/16 v11, 0x320

    if-ne v9, v11, :cond_c

    goto :goto_3

    .line 916
    :cond_c
    const/4 v9, 0x1

    invoke-direct {v0, v2, v3, v9, v6}, Lcom/google/ims/ImsSmsImpl;->handleResult(IIILcom/sec/internal/ims/sms/SmsResponse;)V

    goto/16 :goto_b

    .line 907
    :cond_d
    :goto_3
    if-eqz v10, :cond_e

    .line 908
    const/16 v9, 0x9

    invoke-virtual {v6, v9}, Lcom/sec/internal/ims/sms/SmsResponse;->setErrorClass(I)V

    .line 909
    const/4 v9, 0x2

    invoke-direct {v0, v2, v3, v9, v6}, Lcom/google/ims/ImsSmsImpl;->handleResult(IIILcom/sec/internal/ims/sms/SmsResponse;)V

    goto/16 :goto_b

    .line 911
    :cond_e
    const/4 v9, 0x0

    invoke-virtual {v6, v9}, Lcom/sec/internal/ims/sms/SmsResponse;->setErrorClass(I)V

    .line 912
    const/16 v9, 0x13

    invoke-virtual {v6, v9}, Lcom/sec/internal/ims/sms/SmsResponse;->setErrorCause(I)V

    .line 913
    const/4 v9, 0x4

    invoke-direct {v0, v2, v3, v9, v6}, Lcom/google/ims/ImsSmsImpl;->handleResult(IIILcom/sec/internal/ims/sms/SmsResponse;)V

    goto/16 :goto_b

    .line 918
    :cond_f
    invoke-static {}, Lcom/samsung/android/feature/SemCscFeature;->getInstance()Lcom/samsung/android/feature/SemCscFeature;

    move-result-object v14

    const-string v9, "CscFeature_RIL_SmsCml"

    invoke-virtual {v14, v1, v9}, Lcom/samsung/android/feature/SemCscFeature;->getBoolean(ILjava/lang/String;)Z

    move-result v9

    const/16 v14, 0x193

    const/4 v11, -0x1

    if-eqz v9, :cond_14

    .line 920
    const/4 v9, 0x4

    sput v9, Lcom/google/ims/ImsSmsImpl;->MAX_SEND_RETRIES:I

    .line 921
    iget-object v9, v0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "onReceiveSMSSuccssAcknowledgment nRetryAfter = "

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v9, v12}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 922
    iget-object v9, v0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "onReceiveSMSSuccssAcknowledgment getReasonCode = "

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/sms/SmsResponse;->getReasonCode()I

    move-result v15

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v9, v12}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 924
    if-ne v5, v11, :cond_11

    .line 925
    if-eqz v4, :cond_10

    .line 926
    const/16 v9, 0x9

    invoke-virtual {v6, v9}, Lcom/sec/internal/ims/sms/SmsResponse;->setErrorClass(I)V

    .line 928
    :cond_10
    const/4 v9, 0x2

    invoke-direct {v0, v2, v3, v9, v6}, Lcom/google/ims/ImsSmsImpl;->handleResult(IIILcom/sec/internal/ims/sms/SmsResponse;)V

    goto/16 :goto_b

    .line 929
    :cond_11
    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/sms/SmsResponse;->getReasonCode()I

    move-result v9

    if-eq v9, v14, :cond_13

    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/sms/SmsResponse;->getReasonCode()I

    move-result v9

    const/16 v11, 0x194

    if-eq v9, v11, :cond_13

    .line 930
    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/sms/SmsResponse;->getReasonCode()I

    move-result v9

    const/16 v11, 0x198

    if-eq v9, v11, :cond_13

    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/sms/SmsResponse;->getReasonCode()I

    move-result v9

    const/16 v11, 0x1f4

    if-eq v9, v11, :cond_13

    .line 931
    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/sms/SmsResponse;->getReasonCode()I

    move-result v9

    const/16 v11, 0x1f7

    if-eq v9, v11, :cond_13

    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/sms/SmsResponse;->getReasonCode()I

    move-result v9

    const/16 v11, 0x1f8

    if-eq v9, v11, :cond_13

    .line 932
    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/sms/SmsResponse;->getReasonCode()I

    move-result v9

    const/16 v11, 0x64

    if-lt v9, v11, :cond_13

    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/sms/SmsResponse;->getReasonCode()I

    move-result v9

    const/16 v11, 0x2bb

    if-gt v9, v11, :cond_13

    if-eqz v13, :cond_13

    .line 933
    iget v9, v13, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->mRetryCount:I

    sget v11, Lcom/google/ims/ImsSmsImpl;->MAX_SEND_RETRIES:I

    if-ge v9, v11, :cond_12

    .line 936
    iget-object v9, v0, Lcom/google/ims/ImsSmsImpl;->mHandler:Landroid/os/Handler;

    const/4 v11, 0x1

    invoke-virtual {v9, v11, v2, v3, v6}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v9

    .line 937
    .restart local v9    # "msg":Landroid/os/Message;
    iget-object v12, v0, Lcom/google/ims/ImsSmsImpl;->mHandler:Landroid/os/Handler;

    mul-int/lit16 v14, v5, 0x3e8

    int-to-long v14, v14

    invoke-virtual {v12, v9, v14, v15}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 938
    iget v12, v13, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->mRetryCount:I

    add-int/2addr v12, v11

    iput v12, v13, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->mRetryCount:I

    .line 940
    .end local v9    # "msg":Landroid/os/Message;
    goto/16 :goto_b

    .line 941
    :cond_12
    const/16 v9, 0x9

    invoke-virtual {v6, v9}, Lcom/sec/internal/ims/sms/SmsResponse;->setErrorClass(I)V

    .line 942
    const/4 v9, 0x2

    invoke-direct {v0, v2, v3, v9, v6}, Lcom/google/ims/ImsSmsImpl;->handleResult(IIILcom/sec/internal/ims/sms/SmsResponse;)V

    goto/16 :goto_b

    .line 945
    :cond_13
    const/4 v9, 0x1

    invoke-direct {v0, v2, v3, v9, v6}, Lcom/google/ims/ImsSmsImpl;->handleResult(IIILcom/sec/internal/ims/sms/SmsResponse;)V

    goto/16 :goto_b

    .line 947
    :cond_14
    invoke-static {}, Lcom/samsung/android/feature/SemCscFeature;->getInstance()Lcom/samsung/android/feature/SemCscFeature;

    move-result-object v9

    const-string v12, "CscFeature_RIL_SmsNttRequirement"

    invoke-virtual {v9, v1, v12}, Lcom/samsung/android/feature/SemCscFeature;->getBoolean(ILjava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_1a

    .line 948
    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/sms/SmsResponse;->getReasonCode()I

    move-result v9

    const/16 v12, 0x1f8

    if-ne v9, v12, :cond_15

    if-ne v5, v11, :cond_15

    .line 949
    const/4 v5, 0x5

    .end local p5    # "nRetryAfter":I
    .local v5, "nRetryAfter":I
    goto :goto_4

    .line 950
    .end local v5    # "nRetryAfter":I
    .restart local p5    # "nRetryAfter":I
    :cond_15
    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/sms/SmsResponse;->getReasonCode()I

    move-result v9

    const/16 v12, 0x3e7

    if-ne v9, v12, :cond_16

    .line 951
    iget-object v9, v0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    const-string v11, "Waiting SMS resend timer. 999 error ignore!"

    invoke-static {v9, v11}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 952
    return-void

    .line 955
    .end local p5    # "nRetryAfter":I
    .restart local v5    # "nRetryAfter":I
    :cond_16
    :goto_4
    iget-object v9, v0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "onReceiveSMSSuccssAcknowledgment nRetryAfter = "

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v9, v12}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 957
    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/sms/SmsResponse;->getReasonCode()I

    move-result v9

    const/16 v12, 0x198

    if-eq v9, v12, :cond_17

    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/sms/SmsResponse;->getReasonCode()I

    move-result v9

    const/16 v12, 0x1f8

    if-ne v9, v12, :cond_19

    :cond_17
    if-eq v5, v11, :cond_19

    if-eqz v13, :cond_19

    .line 959
    iget v9, v13, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->mRetryCount:I

    sget v11, Lcom/google/ims/ImsSmsImpl;->MAX_SEND_RETRIES:I

    if-ge v9, v11, :cond_18

    .line 962
    iget-object v9, v0, Lcom/google/ims/ImsSmsImpl;->mHandler:Landroid/os/Handler;

    const/4 v11, 0x1

    invoke-virtual {v9, v11, v2, v3, v6}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v9

    .line 963
    .restart local v9    # "msg":Landroid/os/Message;
    iget-object v12, v0, Lcom/google/ims/ImsSmsImpl;->mHandler:Landroid/os/Handler;

    mul-int/lit16 v14, v5, 0x3e8

    int-to-long v14, v14

    invoke-virtual {v12, v9, v14, v15}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 964
    iget v12, v13, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->mRetryCount:I

    add-int/2addr v12, v11

    iput v12, v13, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->mRetryCount:I

    .line 966
    .end local v9    # "msg":Landroid/os/Message;
    goto/16 :goto_b

    .line 967
    :cond_18
    const/16 v9, 0x9

    invoke-virtual {v6, v9}, Lcom/sec/internal/ims/sms/SmsResponse;->setErrorClass(I)V

    .line 968
    const/4 v9, 0x2

    invoke-direct {v0, v2, v3, v9, v6}, Lcom/google/ims/ImsSmsImpl;->handleResult(IIILcom/sec/internal/ims/sms/SmsResponse;)V

    goto/16 :goto_b

    .line 971
    :cond_19
    const/4 v9, 0x1

    invoke-direct {v0, v2, v3, v9, v6}, Lcom/google/ims/ImsSmsImpl;->handleResult(IIILcom/sec/internal/ims/sms/SmsResponse;)V

    goto/16 :goto_b

    .line 973
    .end local v5    # "nRetryAfter":I
    .restart local p5    # "nRetryAfter":I
    :cond_1a
    invoke-static {}, Lcom/samsung/android/feature/SemCscFeature;->getInstance()Lcom/samsung/android/feature/SemCscFeature;

    move-result-object v9

    const-string v11, "CscFeature_RIL_ConfigNetworkTypeCapability"

    invoke-virtual {v9, v1, v11}, Lcom/samsung/android/feature/SemCscFeature;->getString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v11, "SBM"

    invoke-virtual {v9, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_1d

    .line 974
    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/sms/SmsResponse;->getReasonCode()I

    move-result v9

    if-eqz v9, :cond_1c

    .line 975
    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/sms/SmsResponse;->getReasonCode()I

    move-result v9

    const/16 v11, 0x19f

    if-ne v9, v11, :cond_1b

    .line 976
    const/4 v9, 0x0

    invoke-virtual {v6, v9}, Lcom/sec/internal/ims/sms/SmsResponse;->setErrorClass(I)V

    .line 977
    const/16 v9, 0x13

    invoke-virtual {v6, v9}, Lcom/sec/internal/ims/sms/SmsResponse;->setErrorCause(I)V

    .line 978
    const/4 v9, 0x4

    invoke-direct {v0, v2, v3, v9, v6}, Lcom/google/ims/ImsSmsImpl;->handleResult(IIILcom/sec/internal/ims/sms/SmsResponse;)V

    goto/16 :goto_b

    .line 980
    :cond_1b
    const/16 v9, 0x9

    invoke-virtual {v6, v9}, Lcom/sec/internal/ims/sms/SmsResponse;->setErrorClass(I)V

    .line 981
    const/4 v9, 0x2

    invoke-direct {v0, v2, v3, v9, v6}, Lcom/google/ims/ImsSmsImpl;->handleResult(IIILcom/sec/internal/ims/sms/SmsResponse;)V

    goto/16 :goto_b

    .line 984
    :cond_1c
    const/4 v9, 0x1

    invoke-direct {v0, v2, v3, v9, v6}, Lcom/google/ims/ImsSmsImpl;->handleResult(IIILcom/sec/internal/ims/sms/SmsResponse;)V

    goto/16 :goto_b

    .line 986
    :cond_1d
    invoke-virtual {v7}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v11

    const-string v12, "SPRINT"

    invoke-virtual {v11, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_1f

    .line 987
    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/sms/SmsResponse;->getReasonCode()I

    move-result v11

    const/16 v12, 0x190

    if-lt v11, v12, :cond_1e

    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/sms/SmsResponse;->getReasonCode()I

    move-result v11

    const/16 v12, 0x2bb

    if-gt v11, v12, :cond_1e

    .line 988
    const/4 v9, 0x0

    invoke-virtual {v6, v9}, Lcom/sec/internal/ims/sms/SmsResponse;->setErrorClass(I)V

    .line 989
    const/16 v9, 0x13

    invoke-virtual {v6, v9}, Lcom/sec/internal/ims/sms/SmsResponse;->setErrorCause(I)V

    .line 990
    const/4 v9, 0x4

    invoke-direct {v0, v2, v3, v9, v6}, Lcom/google/ims/ImsSmsImpl;->handleResult(IIILcom/sec/internal/ims/sms/SmsResponse;)V

    goto/16 :goto_b

    .line 992
    :cond_1e
    const/4 v9, 0x1

    invoke-direct {v0, v2, v3, v9, v6}, Lcom/google/ims/ImsSmsImpl;->handleResult(IIILcom/sec/internal/ims/sms/SmsResponse;)V

    goto/16 :goto_b

    .line 994
    :cond_1f
    invoke-virtual {v7}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v11

    const-string v12, "BELL"

    invoke-virtual {v11, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_22

    .line 995
    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/sms/SmsResponse;->getReasonCode()I

    move-result v11

    const/16 v12, 0x1f4

    if-eq v11, v12, :cond_21

    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/sms/SmsResponse;->getReasonCode()I

    move-result v11

    const/16 v12, 0x1f7

    if-eq v11, v12, :cond_21

    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/sms/SmsResponse;->getReasonCode()I

    move-result v11

    const/16 v12, 0x1f8

    if-eq v11, v12, :cond_21

    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/sms/SmsResponse;->getReasonCode()I

    move-result v11

    const/16 v12, 0x198

    if-ne v11, v12, :cond_20

    goto :goto_5

    .line 1000
    :cond_20
    const/4 v9, 0x1

    invoke-direct {v0, v2, v3, v9, v6}, Lcom/google/ims/ImsSmsImpl;->handleResult(IIILcom/sec/internal/ims/sms/SmsResponse;)V

    goto/16 :goto_b

    .line 996
    :cond_21
    :goto_5
    const/4 v9, 0x0

    invoke-virtual {v6, v9}, Lcom/sec/internal/ims/sms/SmsResponse;->setErrorClass(I)V

    .line 997
    const/16 v9, 0x13

    invoke-virtual {v6, v9}, Lcom/sec/internal/ims/sms/SmsResponse;->setErrorCause(I)V

    .line 998
    const/4 v9, 0x4

    invoke-direct {v0, v2, v3, v9, v6}, Lcom/google/ims/ImsSmsImpl;->handleResult(IIILcom/sec/internal/ims/sms/SmsResponse;)V

    goto/16 :goto_b

    .line 1002
    :cond_22
    invoke-virtual {v7}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v11

    const-string v12, "ORANGE_FR"

    invoke-virtual {v11, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_33

    invoke-virtual {v7}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v11

    const-string v12, "ORANGE_PL"

    invoke-virtual {v11, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_33

    invoke-virtual {v7}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v11

    const-string v12, "ORANGE_ES"

    invoke-virtual {v11, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_33

    .line 1003
    invoke-virtual {v7}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v11

    const-string v12, "ORANGE_RO"

    invoke-virtual {v11, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_33

    invoke-virtual {v7}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v11

    const-string v12, "ORANGE_SK"

    invoke-virtual {v11, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_23

    goto/16 :goto_9

    .line 1012
    :cond_23
    invoke-virtual {v7}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v11

    const-string v12, "UPC_CH"

    invoke-virtual {v11, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_26

    .line 1013
    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/sms/SmsResponse;->getReasonCode()I

    move-result v11

    const/16 v12, 0x198

    if-eq v11, v12, :cond_25

    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/sms/SmsResponse;->getReasonCode()I

    move-result v11

    const/16 v12, 0x1e0

    if-eq v11, v12, :cond_25

    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/sms/SmsResponse;->getReasonCode()I

    move-result v11

    const/16 v12, 0x1f7

    if-ne v11, v12, :cond_24

    goto :goto_6

    .line 1018
    :cond_24
    const/4 v9, 0x1

    invoke-direct {v0, v2, v3, v9, v6}, Lcom/google/ims/ImsSmsImpl;->handleResult(IIILcom/sec/internal/ims/sms/SmsResponse;)V

    goto/16 :goto_b

    .line 1014
    :cond_25
    :goto_6
    const/4 v9, 0x0

    invoke-virtual {v6, v9}, Lcom/sec/internal/ims/sms/SmsResponse;->setErrorClass(I)V

    .line 1015
    const/16 v9, 0x13

    invoke-virtual {v6, v9}, Lcom/sec/internal/ims/sms/SmsResponse;->setErrorCause(I)V

    .line 1016
    const/4 v9, 0x4

    invoke-direct {v0, v2, v3, v9, v6}, Lcom/google/ims/ImsSmsImpl;->handleResult(IIILcom/sec/internal/ims/sms/SmsResponse;)V

    goto/16 :goto_b

    .line 1020
    :cond_26
    invoke-virtual {v7}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v11

    const-string v12, "CMCC"

    invoke-virtual {v11, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_31

    invoke-virtual {v7}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v11

    const-string v12, "CU"

    invoke-virtual {v11, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_31

    .line 1021
    invoke-virtual {v7}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v11

    const-string v12, "CMHK"

    invoke-virtual {v11, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_27

    goto/16 :goto_8

    .line 1029
    :cond_27
    invoke-virtual {v7}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v11

    const-string v12, "CTC"

    invoke-virtual {v11, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_29

    .line 1030
    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/sms/SmsResponse;->getReasonCode()I

    move-result v9

    const/16 v11, 0x1f7

    if-ne v9, v11, :cond_28

    if-eqz v13, :cond_28

    iget v9, v13, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->mRetryCount:I

    sget v11, Lcom/google/ims/ImsSmsImpl;->MAX_SEND_RETRIES:I

    if-ge v9, v11, :cond_28

    .line 1033
    iget-object v9, v0, Lcom/google/ims/ImsSmsImpl;->mHandler:Landroid/os/Handler;

    const/4 v11, 0x1

    invoke-virtual {v9, v11, v2, v3, v6}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v9

    .line 1034
    .restart local v9    # "msg":Landroid/os/Message;
    iget-object v12, v0, Lcom/google/ims/ImsSmsImpl;->mHandler:Landroid/os/Handler;

    const-wide/16 v14, 0x7530

    invoke-virtual {v12, v9, v14, v15}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 1035
    iget v12, v13, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->mRetryCount:I

    add-int/2addr v12, v11

    iput v12, v13, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->mRetryCount:I

    .line 1036
    invoke-virtual {v13, v6}, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->storeSmsReponse(Lcom/sec/internal/ims/sms/SmsResponse;)V

    .line 1038
    .end local v9    # "msg":Landroid/os/Message;
    goto/16 :goto_b

    .line 1039
    :cond_28
    const/4 v9, 0x1

    invoke-direct {v0, v2, v3, v9, v6}, Lcom/google/ims/ImsSmsImpl;->handleResult(IIILcom/sec/internal/ims/sms/SmsResponse;)V

    goto/16 :goto_b

    .line 1041
    :cond_29
    invoke-virtual {v7}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v11

    const-string v12, "SWISSCOM_CH"

    invoke-virtual {v11, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_2d

    .line 1042
    const/4 v11, 0x2

    sput v11, Lcom/google/ims/ImsSmsImpl;->MAX_SEND_RETRIES:I

    .line 1043
    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/sms/SmsResponse;->getReasonCode()I

    move-result v11

    const/16 v12, 0x190

    if-eq v11, v12, :cond_2a

    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/sms/SmsResponse;->getReasonCode()I

    move-result v11

    if-eq v11, v14, :cond_2a

    .line 1044
    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/sms/SmsResponse;->getReasonCode()I

    move-result v11

    const/16 v12, 0x194

    if-eq v11, v12, :cond_2a

    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/sms/SmsResponse;->getReasonCode()I

    move-result v11

    const/16 v12, 0x1e8

    if-eq v11, v12, :cond_2a

    .line 1045
    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/sms/SmsResponse;->getReasonCode()I

    move-result v11

    const/16 v12, 0x1f4

    if-lt v11, v12, :cond_2c

    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/sms/SmsResponse;->getReasonCode()I

    move-result v11

    const/16 v12, 0x258

    if-ge v11, v12, :cond_2c

    :cond_2a
    if-eqz v13, :cond_2c

    .line 1046
    iget v11, v13, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->mRetryCount:I

    sget v12, Lcom/google/ims/ImsSmsImpl;->MAX_SEND_RETRIES:I

    if-ge v11, v12, :cond_2b

    .line 1047
    iget-object v9, v0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "onReceiveSMSSuccssAcknowledgment retrying SMS for Swisscom_CH, getReasonCode = "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/sms/SmsResponse;->getReasonCode()I

    move-result v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v9, v11}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1050
    iget-object v9, v0, Lcom/google/ims/ImsSmsImpl;->mHandler:Landroid/os/Handler;

    const/4 v11, 0x1

    invoke-virtual {v9, v11, v2, v3, v6}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v9

    .line 1051
    .restart local v9    # "msg":Landroid/os/Message;
    iget-object v12, v0, Lcom/google/ims/ImsSmsImpl;->mHandler:Landroid/os/Handler;

    const-wide/16 v14, 0x7530

    invoke-virtual {v12, v9, v14, v15}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 1052
    iget v12, v13, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->mRetryCount:I

    add-int/2addr v12, v11

    iput v12, v13, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->mRetryCount:I

    .line 1053
    invoke-virtual {v13, v6}, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->storeSmsReponse(Lcom/sec/internal/ims/sms/SmsResponse;)V

    .line 1055
    .end local v9    # "msg":Landroid/os/Message;
    goto/16 :goto_b

    .line 1056
    :cond_2b
    const/4 v9, 0x0

    invoke-virtual {v6, v9}, Lcom/sec/internal/ims/sms/SmsResponse;->setErrorClass(I)V

    .line 1057
    const/16 v9, 0x13

    invoke-virtual {v6, v9}, Lcom/sec/internal/ims/sms/SmsResponse;->setErrorCause(I)V

    .line 1058
    const/4 v9, 0x4

    invoke-direct {v0, v2, v3, v9, v6}, Lcom/google/ims/ImsSmsImpl;->handleResult(IIILcom/sec/internal/ims/sms/SmsResponse;)V

    goto/16 :goto_b

    .line 1061
    :cond_2c
    const/4 v9, 0x1

    invoke-direct {v0, v2, v3, v9, v6}, Lcom/google/ims/ImsSmsImpl;->handleResult(IIILcom/sec/internal/ims/sms/SmsResponse;)V

    goto/16 :goto_b

    .line 1063
    :cond_2d
    iget-boolean v9, v0, Lcom/google/ims/ImsSmsImpl;->mSmsFallback:Z

    if-nez v9, :cond_2f

    invoke-virtual {v7}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v9

    const-string v11, "VIVO_BR"

    invoke-virtual {v9, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_2f

    .line 1064
    invoke-virtual {v7}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v9

    const-string v11, "ALIV_BS"

    invoke-virtual {v9, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_2f

    invoke-virtual {v7}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v9

    const-string v11, "ENTEL_BO"

    invoke-virtual {v9, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_2f

    .line 1065
    invoke-virtual {v7}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v9

    const-string v11, "CLARO_BR"

    invoke-virtual {v9, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_2f

    invoke-virtual {v7}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v9

    const-string v11, "ATT_IUS_MX"

    invoke-virtual {v9, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_2f

    .line 1066
    invoke-virtual {v7}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v9

    const-string v11, "ALTAN_MX"

    invoke-virtual {v9, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_2f

    invoke-virtual {v7}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v9

    const-string v11, "TELCEL_MX"

    invoke-virtual {v9, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_2f

    .line 1067
    invoke-virtual {v7}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v9

    const-string v11, "ENTEL_PE"

    invoke-virtual {v9, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_2f

    invoke-virtual {v7}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v9

    const-string v11, "TIGO_GT"

    invoke-virtual {v9, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_2e

    goto :goto_7

    .line 1077
    :cond_2e
    const/4 v9, 0x1

    invoke-direct {v0, v2, v3, v9, v6}, Lcom/google/ims/ImsSmsImpl;->handleResult(IIILcom/sec/internal/ims/sms/SmsResponse;)V

    .line 1078
    iget-object v9, v0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "MNO = "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, " ErrorCause() = "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/sms/SmsResponse;->getErrorCause()I

    move-result v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v9, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_b

    .line 1068
    :cond_2f
    :goto_7
    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/sms/SmsResponse;->getReasonCode()I

    move-result v9

    if-eqz v9, :cond_30

    .line 1069
    iget-object v9, v0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    const-string v11, "SmsFallback is requested "

    invoke-static {v9, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1070
    const/4 v9, 0x0

    invoke-virtual {v6, v9}, Lcom/sec/internal/ims/sms/SmsResponse;->setErrorClass(I)V

    .line 1071
    const/16 v9, 0x13

    invoke-virtual {v6, v9}, Lcom/sec/internal/ims/sms/SmsResponse;->setErrorCause(I)V

    .line 1072
    const/4 v9, 0x4

    invoke-direct {v0, v2, v3, v9, v6}, Lcom/google/ims/ImsSmsImpl;->handleResult(IIILcom/sec/internal/ims/sms/SmsResponse;)V

    goto :goto_b

    .line 1074
    :cond_30
    const/4 v9, 0x1

    invoke-direct {v0, v2, v3, v9, v6}, Lcom/google/ims/ImsSmsImpl;->handleResult(IIILcom/sec/internal/ims/sms/SmsResponse;)V

    goto :goto_b

    .line 1022
    :cond_31
    :goto_8
    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/sms/SmsResponse;->getReasonCode()I

    move-result v9

    if-lez v9, :cond_32

    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/sms/SmsResponse;->getReasonCode()I

    move-result v9

    const v11, 0x8000

    if-ge v9, v11, :cond_32

    .line 1023
    const/4 v9, 0x0

    invoke-virtual {v6, v9}, Lcom/sec/internal/ims/sms/SmsResponse;->setErrorClass(I)V

    .line 1024
    const/16 v9, 0x13

    invoke-virtual {v6, v9}, Lcom/sec/internal/ims/sms/SmsResponse;->setErrorCause(I)V

    .line 1025
    const/4 v9, 0x4

    invoke-direct {v0, v2, v3, v9, v6}, Lcom/google/ims/ImsSmsImpl;->handleResult(IIILcom/sec/internal/ims/sms/SmsResponse;)V

    goto :goto_b

    .line 1027
    :cond_32
    const/4 v9, 0x1

    invoke-direct {v0, v2, v3, v9, v6}, Lcom/google/ims/ImsSmsImpl;->handleResult(IIILcom/sec/internal/ims/sms/SmsResponse;)V

    goto :goto_b

    .line 1004
    :cond_33
    :goto_9
    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/sms/SmsResponse;->getReasonCode()I

    move-result v11

    if-eq v11, v14, :cond_35

    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/sms/SmsResponse;->getReasonCode()I

    move-result v11

    const/16 v12, 0x198

    if-eq v11, v12, :cond_35

    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/sms/SmsResponse;->getReasonCode()I

    move-result v11

    const/16 v12, 0x1f4

    if-lt v11, v12, :cond_34

    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/sms/SmsResponse;->getReasonCode()I

    move-result v11

    const/16 v12, 0x258

    if-ge v11, v12, :cond_34

    goto :goto_a

    .line 1010
    :cond_34
    const/4 v9, 0x1

    invoke-direct {v0, v2, v3, v9, v6}, Lcom/google/ims/ImsSmsImpl;->handleResult(IIILcom/sec/internal/ims/sms/SmsResponse;)V

    goto :goto_b

    .line 1005
    :cond_35
    :goto_a
    const/4 v9, 0x0

    invoke-virtual {v6, v9}, Lcom/sec/internal/ims/sms/SmsResponse;->setErrorClass(I)V

    .line 1006
    const/16 v9, 0x13

    invoke-virtual {v6, v9}, Lcom/sec/internal/ims/sms/SmsResponse;->setErrorCause(I)V

    .line 1007
    iget-object v9, v0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v11, "orange, set errorcause as fallbackIMS"

    invoke-static {v9, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1008
    const/4 v9, 0x4

    invoke-direct {v0, v2, v3, v9, v6}, Lcom/google/ims/ImsSmsImpl;->handleResult(IIILcom/sec/internal/ims/sms/SmsResponse;)V

    .line 1080
    .end local p5    # "nRetryAfter":I
    .restart local v5    # "nRetryAfter":I
    :goto_b
    return-void
.end method

.method private registerSmsEventListener(I)V
    .locals 3
    .param p1, "phoneId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 246
    iget-object v0, p0, Lcom/google/ims/ImsSmsImpl;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_IMS_CALL_SERVICE"

    const-string/jumbo v2, "registerSmsEventListener"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 247
    iget-object v0, p0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "registerSmsEventListener ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 249
    iget-object v0, p0, Lcom/google/ims/ImsSmsImpl;->mSmsServiceModule:Lcom/sec/internal/ims/sms/SmsServiceModule;

    if-eqz v0, :cond_0

    .line 250
    iget-object v1, p0, Lcom/google/ims/ImsSmsImpl;->mSmsEventListener:Lcom/google/ims/ImsSmsImpl$SmsEventListener;

    invoke-virtual {v0, p1, v1}, Lcom/sec/internal/ims/sms/SmsServiceModule;->registerForSMSStateChange(ILcom/sec/ims/sms/ISmsServiceEventListener;)V

    goto :goto_0

    .line 252
    :cond_0
    iget-object v0, p0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "mSmsServiceModule is null"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 254
    :goto_0
    return-void
.end method

.method private resultToCause(I)I
    .locals 2
    .param p1, "result"    # I

    .line 804
    const/4 v0, 0x0

    .line 805
    .local v0, "ErrorCause":I
    const/4 v1, 0x1

    if-eq p1, v1, :cond_2

    const/4 v1, 0x3

    if-eq p1, v1, :cond_1

    const/4 v1, 0x4

    if-eq p1, v1, :cond_0

    .line 817
    const/16 v0, 0x29

    goto :goto_0

    .line 813
    :cond_0
    const/16 v0, 0x6f

    .line 814
    goto :goto_0

    .line 810
    :cond_1
    const/16 v0, 0x16

    .line 811
    goto :goto_0

    .line 807
    :cond_2
    const/4 v0, 0x0

    .line 808
    nop

    .line 820
    :goto_0
    return v0
.end method

.method private setTPMRintoTPDU([BI)V
    .locals 5
    .param p1, "pdu"    # [B
    .param p2, "phoneId"    # I

    .line 678
    if-eqz p1, :cond_5

    array-length v0, p1

    if-gtz v0, :cond_0

    goto :goto_2

    .line 682
    :cond_0
    const/4 v0, 0x0

    aget-byte v1, p1, v0

    .line 686
    .local v1, "scaLen":I
    if-lez v1, :cond_4

    array-length v2, p1

    add-int/lit8 v3, v1, 0x2

    if-le v2, v3, :cond_4

    add-int/lit8 v2, v1, 0x1

    aget-byte v2, p1, v2

    const/4 v3, 0x1

    and-int/2addr v2, v3

    if-eq v2, v3, :cond_1

    goto :goto_1

    .line 691
    :cond_1
    iget v2, p0, Lcom/google/ims/ImsSmsImpl;->mTpmr:I

    const/4 v4, -0x1

    if-ne v2, v4, :cond_2

    .line 692
    iget-object v2, p0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    const-string v4, "mTpmr is -1. so set the initial value using systemProperties"

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 693
    invoke-virtual {p0, p2}, Lcom/google/ims/ImsSmsImpl;->updateTPMR(I)V

    .line 696
    :cond_2
    iget v2, p0, Lcom/google/ims/ImsSmsImpl;->mTpmr:I

    const/16 v4, 0xff

    if-lt v2, v4, :cond_3

    .line 697
    iput v0, p0, Lcom/google/ims/ImsSmsImpl;->mTpmr:I

    goto :goto_0

    .line 700
    :cond_3
    add-int/2addr v2, v3

    iput v2, p0, Lcom/google/ims/ImsSmsImpl;->mTpmr:I

    .line 703
    :goto_0
    iget-object v0, p0, Lcom/google/ims/ImsSmsImpl;->mContext:Landroid/content/Context;

    const-string/jumbo v2, "phone"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 704
    .local v0, "tm":Landroid/telephony/TelephonyManager;
    iget v2, p0, Lcom/google/ims/ImsSmsImpl;->mTpmr:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "persist.radio.tpmr_sms"

    invoke-static {p2, v3, v2}, Landroid/telephony/TelephonyManager;->setTelephonyProperty(ILjava/lang/String;Ljava/lang/String;)V

    .line 706
    add-int/lit8 v2, v1, 0x2

    iget v3, p0, Lcom/google/ims/ImsSmsImpl;->mTpmr:I

    int-to-byte v3, v3

    aput-byte v3, p1, v2

    .line 707
    iget-object v2, p0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "setTPMRintoTPDU mTpmr : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/google/ims/ImsSmsImpl;->mTpmr:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 709
    iget v2, p0, Lcom/google/ims/ImsSmsImpl;->mTpmr:I

    int-to-byte v2, v2

    iput-byte v2, p0, Lcom/google/ims/ImsSmsImpl;->mMessageReference:B

    .line 710
    return-void

    .line 687
    .end local v0    # "tm":Landroid/telephony/TelephonyManager;
    :cond_4
    :goto_1
    return-void

    .line 679
    .end local v1    # "scaLen":I
    :cond_5
    :goto_2
    iget-object v0, p0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "setTPMRintoTPDU pdu is wrong"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 680
    return-void
.end method

.method private setTPRDintoTPDU([B)V
    .locals 3
    .param p1, "pdu"    # [B

    .line 725
    if-eqz p1, :cond_3

    array-length v0, p1

    if-gtz v0, :cond_0

    goto :goto_1

    .line 729
    :cond_0
    const/4 v0, 0x0

    aget-byte v0, p1, v0

    .line 733
    .local v0, "scaLen":I
    if-lez v0, :cond_2

    array-length v1, p1

    add-int/lit8 v2, v0, 0x1

    if-le v1, v2, :cond_2

    add-int/lit8 v1, v0, 0x1

    aget-byte v1, p1, v1

    const/4 v2, 0x1

    and-int/2addr v1, v2

    if-eq v1, v2, :cond_1

    goto :goto_0

    .line 737
    :cond_1
    add-int/lit8 v1, v0, 0x1

    add-int/lit8 v2, v0, 0x1

    aget-byte v2, p1, v2

    or-int/lit8 v2, v2, 0x4

    int-to-byte v2, v2

    aput-byte v2, p1, v1

    .line 738
    return-void

    .line 734
    :cond_2
    :goto_0
    return-void

    .line 726
    .end local v0    # "scaLen":I
    :cond_3
    :goto_1
    iget-object v0, p0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "setTPRDintoTPDU pdu is wrong"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 727
    return-void
.end method


# virtual methods
.method public acknowledgeSms(IIII)V
    .locals 9
    .param p1, "phoneId"    # I
    .param p2, "token"    # I
    .param p3, "messageRef"    # I
    .param p4, "result"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 512
    iget-object v0, p0, Lcom/google/ims/ImsSmsImpl;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_IMS_CALL_SERVICE"

    const-string v2, "acknowledgeSms"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 513
    iget-object v0, p0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "acknowledgeSms: token "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " messageRef "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " result "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 515
    const/4 v0, 0x4

    new-array v0, v0, [B

    .line 516
    .local v0, "pdu":[B
    const/4 v1, 0x0

    .line 517
    .local v1, "errorCause":I
    const/4 v2, 0x0

    .line 518
    .local v2, "index":I
    sget v3, Lcom/google/ims/ImsSmsImpl;->mCurrentNetworkType:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_1

    .line 519
    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne p4, v4, :cond_0

    .line 520
    add-int/lit8 v4, v2, 0x1

    .end local v2    # "index":I
    .local v4, "index":I
    aput-byte v3, v0, v2

    .line 521
    add-int/lit8 v2, v4, 0x1

    .end local v4    # "index":I
    .restart local v2    # "index":I
    aput-byte v3, v0, v4

    .line 522
    add-int/lit8 v4, v2, 0x1

    .end local v2    # "index":I
    .restart local v4    # "index":I
    int-to-byte v5, p3

    aput-byte v5, v0, v2

    .line 523
    add-int/lit8 v2, v4, 0x1

    .end local v4    # "index":I
    .restart local v2    # "index":I
    aput-byte v3, v0, v4

    goto :goto_0

    .line 525
    :cond_0
    invoke-direct {p0, p4}, Lcom/google/ims/ImsSmsImpl;->resultToCause(I)I

    move-result v1

    .line 526
    shr-int/lit8 v4, v1, 0x8

    and-int/lit16 v4, v4, 0xff

    .line 527
    .local v4, "HighValue":I
    and-int/lit16 v5, v1, 0xff

    .line 528
    .local v5, "lowValue":I
    iget-object v6, p0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "pdu[0] = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " pdu[1] = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 529
    add-int/lit8 v6, v2, 0x1

    .end local v2    # "index":I
    .local v6, "index":I
    int-to-byte v7, v4

    aput-byte v7, v0, v2

    .line 530
    add-int/lit8 v2, v6, 0x1

    .end local v6    # "index":I
    .restart local v2    # "index":I
    int-to-byte v7, v5

    aput-byte v7, v0, v6

    .line 531
    add-int/lit8 v6, v2, 0x1

    .end local v2    # "index":I
    .restart local v6    # "index":I
    int-to-byte v7, p3

    aput-byte v7, v0, v2

    .line 532
    add-int/lit8 v2, v6, 0x1

    .end local v6    # "index":I
    .restart local v2    # "index":I
    aput-byte v3, v0, v6

    .line 534
    .end local v4    # "HighValue":I
    .end local v5    # "lowValue":I
    :goto_0
    iget-object v3, p0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "sendDeliverReport: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lcom/android/internal/telephony/uicc/IccUtils;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 535
    iget-object v3, p0, Lcom/google/ims/ImsSmsImpl;->mSmsServiceModule:Lcom/sec/internal/ims/sms/SmsServiceModule;

    invoke-virtual {v3, p1, v0}, Lcom/sec/internal/ims/sms/SmsServiceModule;->sendDeliverReport(I[B)V

    goto :goto_1

    .line 538
    :cond_1
    iget-object v3, p0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    const-string v4, "CDMA_NETWORK ACK  Nothing to do"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 540
    :goto_1
    return-void
.end method

.method public acknowledgeSmsReport(IIII)V
    .locals 9
    .param p1, "phoneId"    # I
    .param p2, "token"    # I
    .param p3, "messageRef"    # I
    .param p4, "result"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 585
    iget-object v0, p0, Lcom/google/ims/ImsSmsImpl;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_IMS_CALL_SERVICE"

    const-string v2, "acknowledgeSmsReport"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 586
    iget-object v0, p0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "acknowledgeSmsReport(status report ack): token "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " messageRef "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " result "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 587
    const/4 v0, 0x4

    new-array v0, v0, [B

    .line 588
    .local v0, "pdu":[B
    const/4 v1, 0x0

    .line 590
    .local v1, "index":I
    sget v2, Lcom/google/ims/ImsSmsImpl;->mCurrentNetworkType:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_1

    .line 591
    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne p4, v3, :cond_0

    .line 592
    add-int/lit8 v3, v1, 0x1

    .end local v1    # "index":I
    .local v3, "index":I
    aput-byte v2, v0, v1

    .line 593
    add-int/lit8 v1, v3, 0x1

    .end local v3    # "index":I
    .restart local v1    # "index":I
    aput-byte v2, v0, v3

    .line 594
    add-int/lit8 v3, v1, 0x1

    .end local v1    # "index":I
    .restart local v3    # "index":I
    int-to-byte v4, p3

    aput-byte v4, v0, v1

    .line 595
    add-int/lit8 v1, v3, 0x1

    .end local v3    # "index":I
    .restart local v1    # "index":I
    aput-byte v2, v0, v3

    goto :goto_0

    .line 597
    :cond_0
    invoke-direct {p0, p4}, Lcom/google/ims/ImsSmsImpl;->resultToCause(I)I

    move-result v3

    .line 598
    .local v3, "errorCause":I
    shr-int/lit8 v4, v3, 0x8

    and-int/lit16 v4, v4, 0xff

    .line 599
    .local v4, "HighValue":I
    and-int/lit16 v5, v3, 0xff

    .line 600
    .local v5, "lowValue":I
    iget-object v6, p0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "pdu[0] = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " pdu[1] = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 601
    add-int/lit8 v6, v1, 0x1

    .end local v1    # "index":I
    .local v6, "index":I
    int-to-byte v7, v4

    aput-byte v7, v0, v1

    .line 602
    add-int/lit8 v1, v6, 0x1

    .end local v6    # "index":I
    .restart local v1    # "index":I
    int-to-byte v7, v5

    aput-byte v7, v0, v6

    .line 603
    add-int/lit8 v6, v1, 0x1

    .end local v1    # "index":I
    .restart local v6    # "index":I
    int-to-byte v7, p3

    aput-byte v7, v0, v1

    .line 604
    add-int/lit8 v1, v6, 0x1

    .end local v6    # "index":I
    .restart local v1    # "index":I
    aput-byte v2, v0, v6

    .line 606
    .end local v3    # "errorCause":I
    .end local v4    # "HighValue":I
    .end local v5    # "lowValue":I
    :goto_0
    iget-object v2, p0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "sendDeliverReport: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lcom/android/internal/telephony/uicc/IccUtils;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 607
    iget-object v2, p0, Lcom/google/ims/ImsSmsImpl;->mSmsServiceModule:Lcom/sec/internal/ims/sms/SmsServiceModule;

    invoke-virtual {v2, p1, v0}, Lcom/sec/internal/ims/sms/SmsServiceModule;->sendDeliverReport(I[B)V

    goto :goto_1

    .line 610
    :cond_1
    iget-object v2, p0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    const-string v3, "CDMA_NETWORK ACK  Nothing to do"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 613
    :goto_1
    return-void
.end method

.method public acknowledgeSmsWithPdu(III[B)V
    .locals 8
    .param p1, "phoneId"    # I
    .param p2, "token"    # I
    .param p3, "messageRef"    # I
    .param p4, "data"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 549
    iget-object v0, p0, Lcom/google/ims/ImsSmsImpl;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_IMS_CALL_SERVICE"

    const-string v2, "acknowledgeSms"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 550
    iget-object v0, p0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "acknowledgeSmsWithPdu: messageRef = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " ackpdu = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p4}, Lcom/android/internal/telephony/uicc/IccUtils;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 553
    const/4 v0, 0x0

    .line 554
    .local v0, "errorCause":I
    const/4 v1, 0x0

    .line 556
    .local v1, "index":I
    array-length v2, p4

    add-int/lit8 v2, v2, 0x4

    new-array v2, v2, [B

    .line 558
    .local v2, "smsAckPdu":[B
    sget v3, Lcom/google/ims/ImsSmsImpl;->mCurrentNetworkType:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_0

    .line 559
    iget-object v3, p0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    const-string v4, "GSM_NETWORK ACK"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 560
    shr-int/lit8 v3, v0, 0x8

    and-int/lit16 v3, v3, 0xff

    .line 561
    .local v3, "HighValue":I
    and-int/lit16 v4, v0, 0xff

    .line 562
    .local v4, "lowValue":I
    add-int/lit8 v5, v1, 0x1

    .end local v1    # "index":I
    .local v5, "index":I
    int-to-byte v6, v3

    aput-byte v6, v2, v1

    .line 563
    add-int/lit8 v1, v5, 0x1

    .end local v5    # "index":I
    .restart local v1    # "index":I
    int-to-byte v6, v4

    aput-byte v6, v2, v5

    .line 564
    add-int/lit8 v5, v1, 0x1

    .end local v1    # "index":I
    .restart local v5    # "index":I
    int-to-byte v6, p3

    aput-byte v6, v2, v1

    .line 565
    add-int/lit8 v1, v5, 0x1

    .end local v5    # "index":I
    .restart local v1    # "index":I
    array-length v6, p4

    int-to-byte v6, v6

    aput-byte v6, v2, v5

    .line 566
    const/4 v5, 0x0

    array-length v6, p4

    invoke-static {p4, v5, v2, v1, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 567
    iget-object v5, p0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "smsAckPdu = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Lcom/android/internal/telephony/uicc/IccUtils;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 568
    iget-object v5, p0, Lcom/google/ims/ImsSmsImpl;->mSmsServiceModule:Lcom/sec/internal/ims/sms/SmsServiceModule;

    invoke-virtual {v5, p1, v2}, Lcom/sec/internal/ims/sms/SmsServiceModule;->sendDeliverReport(I[B)V

    .line 569
    .end local v3    # "HighValue":I
    .end local v4    # "lowValue":I
    goto :goto_0

    .line 570
    :cond_0
    iget-object v3, p0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    const-string v4, "CDMA_NETWORK ACK  Nothing to do"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 572
    :goto_0
    return-void
.end method

.method public getMnoName()Ljava/lang/String;
    .locals 2

    .line 782
    iget v0, p0, Lcom/google/ims/ImsSmsImpl;->mPhoneId:I

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 783
    .local v0, "simManager":Lcom/sec/internal/ims/imsservice/SimManager;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMnoName()Ljava/lang/String;

    move-result-object v1

    .line 784
    .local v1, "mnoName":Ljava/lang/String;
    return-object v1
.end method

.method public getSmsFallback()Z
    .locals 3

    .line 788
    const/4 v0, 0x0

    .line 789
    .local v0, "result":Z
    iget-object v1, p0, Lcom/google/ims/ImsSmsImpl;->mSmsServiceModule:Lcom/sec/internal/ims/sms/SmsServiceModule;

    if-nez v1, :cond_0

    .line 790
    iget-object v1, p0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    const-string v2, "getSmsFallback : mSmsServiceModule not connected."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 791
    const/4 v1, 0x0

    return v1

    .line 794
    :cond_0
    iget v2, p0, Lcom/google/ims/ImsSmsImpl;->mPhoneId:I

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/sms/SmsServiceModule;->getSmsFallback(I)Z

    move-result v0

    .line 795
    return v0
.end method

.method public getSmsFormat(I)Ljava/lang/String;
    .locals 9
    .param p1, "phoneId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 616
    const/4 v0, 0x0

    .line 617
    .local v0, "cursor":Landroid/database/Cursor;
    const-string v1, "3GPP"

    .line 619
    .local v1, "smsFormat":Ljava/lang/String;
    :try_start_0
    iget-object v2, p0, Lcom/google/ims/ImsSmsImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const-string v2, "content://com.samsung.rcs.dmconfigurationprovider/omadm/./3GPP_IMS/SMS_FORMAT"

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 620
    invoke-virtual {v2}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "simslot"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 621
    invoke-virtual {v2, v4}, Landroid/net/Uri$Builder;->fragment(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    .line 619
    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    move-object v0, v2

    .line 622
    if-eqz v0, :cond_0

    .line 623
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 624
    const/4 v2, 0x1

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v1, v2

    .line 628
    :cond_0
    if-eqz v0, :cond_1

    .line 629
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 633
    :cond_1
    const-string v2, "3GPP2"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 634
    const-string v2, "3gpp2"

    return-object v2

    .line 636
    :cond_2
    const-string v2, "3gpp"

    return-object v2

    .line 628
    :catchall_0
    move-exception v2

    if-eqz v0, :cond_3

    .line 629
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    :cond_3
    throw v2
.end method

.method public getSmsOverIp(I)Z
    .locals 8
    .param p1, "phoneId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 640
    const/4 v0, 0x0

    .line 643
    .local v0, "cursor":Landroid/database/Cursor;
    :try_start_0
    iget-object v1, p0, Lcom/google/ims/ImsSmsImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v1, "content://com.samsung.rcs.dmconfigurationprovider/omadm/./3GPP_IMS/sms_over_ip_network_indication"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 644
    invoke-virtual {v1}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "simslot"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 645
    invoke-virtual {v1, v3}, Landroid/net/Uri$Builder;->fragment(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    .line 643
    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    move-object v0, v1

    .line 646
    if-eqz v0, :cond_0

    .line 647
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 648
    const/4 v1, 0x0

    .line 649
    .local v1, "smsOverIms":Z
    const-string v2, "1"

    const/4 v3, 0x1

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    move v1, v2

    .line 650
    iget-object v2, p0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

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

    .line 651
    nop

    .line 655
    nop

    .line 656
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 651
    return v1

    .line 655
    .end local v1    # "smsOverIms":Z
    :cond_0
    if-eqz v0, :cond_1

    .line 656
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 660
    :cond_1
    const/4 v1, 0x0

    return v1

    .line 655
    :catchall_0
    move-exception v1

    if-eqz v0, :cond_2

    .line 656
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    :cond_2
    throw v1
.end method

.method public sendRpSmma(ILjava/lang/String;)V
    .locals 9
    .param p1, "phoneId"    # I
    .param p2, "smsc"    # Ljava/lang/String;

    .line 491
    iget-object v0, p0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "sendRpSmma : smsc  = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 493
    :try_start_0
    iget-object v2, p0, Lcom/google/ims/ImsSmsImpl;->mSmsServiceModule:Lcom/sec/internal/ims/sms/SmsServiceModule;

    const/4 v4, 0x0

    const-string v6, "application/vnd.3gpp.sms"

    const/16 v7, 0x101

    const/4 v8, 0x1

    move v3, p1

    move-object v5, p2

    invoke-virtual/range {v2 .. v8}, Lcom/sec/internal/ims/sms/SmsServiceModule;->sendSMSOverIMS(I[BLjava/lang/String;Ljava/lang/String;IZ)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 496
    goto :goto_0

    .line 494
    :catch_0
    move-exception v0

    .line 495
    .local v0, "e":Ljava/lang/RuntimeException;
    iget-object v1, p0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Can not send RP Smma: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 497
    .end local v0    # "e":Ljava/lang/RuntimeException;
    :goto_0
    return-void
.end method

.method public sendSms(IIILjava/lang/String;Ljava/lang/String;[B)V
    .locals 24
    .param p1, "phoneId"    # I
    .param p2, "token"    # I
    .param p3, "messageId"    # I
    .param p4, "format"    # Ljava/lang/String;
    .param p5, "serviceCenter"    # Ljava/lang/String;
    .param p6, "data"    # [B

    .line 412
    move-object/from16 v1, p0

    move/from16 v9, p1

    move/from16 v10, p2

    move-object/from16 v11, p4

    move-object/from16 v12, p6

    const/4 v2, 0x0

    .line 413
    .local v2, "msgId":I
    new-instance v0, Lcom/sec/internal/ims/sms/SmsMessage;

    invoke-direct {v0}, Lcom/sec/internal/ims/sms/SmsMessage;-><init>()V

    move-object v13, v0

    .line 414
    .local v13, "msg":Lcom/sec/internal/ims/sms/SmsMessage;
    const/4 v14, 0x0

    .line 416
    .local v14, "sentMessage":Lcom/google/ims/ImsSmsImpl$LastSentMessage;
    sget-boolean v0, Lcom/android/internal/telephony/TelephonyFeatures;->SHIP_BUILD:Z

    if-nez v0, :cond_0

    .line 417
    iget-object v0, v1, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "sendSms["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "]  format = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " smsc  = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v15, p5

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " pdu = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {p6 .. p6}, Lcom/android/internal/telephony/uicc/IccUtils;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 416
    :cond_0
    move-object/from16 v15, p5

    .line 421
    :goto_0
    :try_start_0
    const-string v0, "3gpp"

    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_6

    const-string v8, " messageId = "

    const-string v7, " token = "

    if-eqz v0, :cond_3

    .line 422
    const/4 v0, 0x2

    :try_start_1
    sput v0, Lcom/google/ims/ImsSmsImpl;->mCurrentNetworkType:I

    .line 423
    invoke-static/range {p5 .. p5}, Lcom/android/internal/telephony/uicc/IccUtils;->hexStringToBytes(Ljava/lang/String;)[B

    move-result-object v0

    .line 424
    .local v0, "smsc":[B
    array-length v4, v0

    array-length v5, v12

    add-int/2addr v4, v5

    new-array v4, v4, [B

    move-object v6, v4

    .line 426
    .local v6, "pdu":[B
    array-length v4, v0

    const/4 v5, 0x0

    invoke-static {v0, v5, v6, v5, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 427
    array-length v4, v0

    array-length v3, v12

    invoke-static {v12, v5, v6, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 429
    invoke-virtual {v13, v6, v11}, Lcom/sec/internal/ims/sms/SmsMessage;->parseSubmitPdu([BLjava/lang/String;)[B

    .line 430
    invoke-virtual {v13}, Lcom/sec/internal/ims/sms/SmsMessage;->getDestinationAddress()Ljava/lang/String;

    move-result-object v3

    move-object v5, v3

    .line 431
    .local v5, "destAddr":Ljava/lang/String;
    invoke-virtual {v13}, Lcom/sec/internal/ims/sms/SmsMessage;->getStatusReportRequested()Z

    move-result v3

    move v4, v3

    .line 433
    .local v4, "statusReportRequested":Z
    invoke-direct {v1, v6}, Lcom/google/ims/ImsSmsImpl;->isTPRDset([B)Z

    move-result v3

    move-object/from16 v17, v0

    const/4 v0, 0x1

    .end local v0    # "smsc":[B
    .local v17, "smsc":[B
    if-ne v3, v0, :cond_1

    .line 434
    invoke-direct {v1, v6}, Lcom/google/ims/ImsSmsImpl;->getTPMR([B)B

    move-result v0

    iput-byte v0, v1, Lcom/google/ims/ImsSmsImpl;->mMessageReference:B

    .line 435
    iget-object v0, v1, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    const-string v3, "TPRD is set, so TPMR set as same data with framework"

    invoke-static {v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 437
    :cond_1
    invoke-direct {v1, v6, v9}, Lcom/google/ims/ImsSmsImpl;->setTPMRintoTPDU([BI)V

    .line 439
    :goto_1
    invoke-direct/range {p0 .. p0}, Lcom/google/ims/ImsSmsImpl;->getMessageReference()B

    move-result v0
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1

    move/from16 v16, v0

    .line 441
    .end local v2    # "msgId":I
    .local v16, "msgId":I
    :try_start_2
    iget-object v2, v1, Lcom/google/ims/ImsSmsImpl;->mSmsServiceModule:Lcom/sec/internal/ims/sms/SmsServiceModule;

    const-string v0, "application/vnd.3gpp.sms"

    iget v3, v1, Lcom/google/ims/ImsSmsImpl;->mTpmr:I

    const/16 v18, 0x0

    move/from16 v19, v3

    move/from16 v3, p1

    move/from16 v20, v4

    .end local v4    # "statusReportRequested":Z
    .local v20, "statusReportRequested":Z
    move-object v4, v6

    move-object/from16 v21, v5

    .end local v5    # "destAddr":Ljava/lang/String;
    .local v21, "destAddr":Ljava/lang/String;
    move-object/from16 v22, v6

    .end local v6    # "pdu":[B
    .local v22, "pdu":[B
    move-object v6, v0

    move-object v0, v7

    move/from16 v7, v19

    move-object v9, v8

    move/from16 v8, v18

    invoke-virtual/range {v2 .. v8}, Lcom/sec/internal/ims/sms/SmsServiceModule;->sendSMSOverIMS(I[BLjava/lang/String;Ljava/lang/String;IZ)V

    .line 443
    new-instance v2, Lcom/google/ims/ImsSmsImpl$LastSentMessage;

    invoke-direct {v1, v10}, Lcom/google/ims/ImsSmsImpl;->getRetryCountByToken(I)I

    move-result v3

    invoke-direct {v2, v10, v3}, Lcom/google/ims/ImsSmsImpl$LastSentMessage;-><init>(II)V

    move-object v14, v2

    .line 444
    iget v2, v1, Lcom/google/ims/ImsSmsImpl;->mTpmr:I

    invoke-virtual {v14, v2}, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->setMessageId(I)V

    .line 445
    move-object/from16 v2, v22

    .end local v22    # "pdu":[B
    .local v2, "pdu":[B
    invoke-virtual {v14, v2}, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->setPdu([B)V

    .line 446
    move-object/from16 v3, v21

    .end local v21    # "destAddr":Ljava/lang/String;
    .local v3, "destAddr":Ljava/lang/String;
    invoke-virtual {v14, v3}, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->setDestAddr(Ljava/lang/String;)V

    .line 447
    const-string v4, "application/vnd.3gpp.sms"

    invoke-virtual {v14, v4}, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->setContentType(Ljava/lang/String;)V

    .line 448
    move/from16 v4, v20

    .end local v20    # "statusReportRequested":Z
    .restart local v4    # "statusReportRequested":Z
    invoke-virtual {v14, v4}, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->setStatusReportRequested(Z)V

    .line 450
    sget-boolean v5, Lcom/android/internal/telephony/TelephonyFeatures;->SHIP_BUILD:Z

    if-nez v5, :cond_2

    .line 451
    iget-object v5, v1, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Gsm sendsms : destAddr = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->getMessageId()I

    move-result v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " statusReportRequested = "

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 452
    invoke-virtual {v14}, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->getStatusReportRequested()Z

    move-result v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 451
    invoke-static {v5, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0

    .line 455
    .end local v2    # "pdu":[B
    .end local v3    # "destAddr":Ljava/lang/String;
    .end local v4    # "statusReportRequested":Z
    .end local v17    # "smsc":[B
    :cond_2
    move/from16 v2, v16

    move-object/from16 v16, v13

    goto/16 :goto_2

    .line 485
    :catch_0
    move-exception v0

    move/from16 v2, v16

    move-object/from16 v16, v13

    goto/16 :goto_4

    .end local v16    # "msgId":I
    .local v2, "msgId":I
    :catch_1
    move-exception v0

    move-object/from16 v16, v13

    goto/16 :goto_4

    .line 456
    :cond_3
    move-object v0, v7

    move-object v9, v8

    :try_start_3
    const-string v3, "3gpp2"

    invoke-virtual {v11, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 457
    const/4 v3, 0x1

    sput v3, Lcom/google/ims/ImsSmsImpl;->mCurrentNetworkType:I

    .line 458
    invoke-virtual {v13, v12, v11}, Lcom/sec/internal/ims/sms/SmsMessage;->parseSubmitPdu([BLjava/lang/String;)[B

    .line 459
    invoke-virtual {v13}, Lcom/sec/internal/ims/sms/SmsMessage;->getMsgID()I

    move-result v3
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_6

    move v8, v3

    .line 460
    .end local v2    # "msgId":I
    .local v8, "msgId":I
    :try_start_4
    invoke-virtual {v13}, Lcom/sec/internal/ims/sms/SmsMessage;->getTpdu()[B

    move-result-object v2

    move-object v7, v2

    .line 461
    .local v7, "pdu":[B
    invoke-virtual {v13}, Lcom/sec/internal/ims/sms/SmsMessage;->getDestinationAddress()Ljava/lang/String;

    move-result-object v2

    move-object v6, v2

    .line 462
    .local v6, "destAddr":Ljava/lang/String;
    invoke-virtual {v13}, Lcom/sec/internal/ims/sms/SmsMessage;->getStatusReportRequested()Z

    move-result v2

    move v5, v2

    .line 464
    .local v5, "statusReportRequested":Z
    iget-object v2, v1, Lcom/google/ims/ImsSmsImpl;->mSmsServiceModule:Lcom/sec/internal/ims/sms/SmsServiceModule;

    const-string v16, "application/vnd.3gpp2.sms"
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_4

    const/16 v17, 0x0

    move/from16 v3, p1

    move-object v4, v7

    move v11, v5

    .end local v5    # "statusReportRequested":Z
    .local v11, "statusReportRequested":Z
    move-object v5, v6

    move-object v12, v6

    .end local v6    # "destAddr":Ljava/lang/String;
    .local v12, "destAddr":Ljava/lang/String;
    move-object/from16 v6, v16

    move-object/from16 v16, v13

    move-object v13, v7

    .end local v7    # "pdu":[B
    .local v13, "pdu":[B
    .local v16, "msg":Lcom/sec/internal/ims/sms/SmsMessage;
    move v7, v8

    move-object/from16 v18, v14

    move v14, v8

    .end local v8    # "msgId":I
    .local v14, "msgId":I
    .local v18, "sentMessage":Lcom/google/ims/ImsSmsImpl$LastSentMessage;
    move/from16 v8, v17

    :try_start_5
    invoke-virtual/range {v2 .. v8}, Lcom/sec/internal/ims/sms/SmsServiceModule;->sendSMSOverIMS(I[BLjava/lang/String;Ljava/lang/String;IZ)V

    .line 466
    new-instance v2, Lcom/google/ims/ImsSmsImpl$LastSentMessage;

    invoke-direct {v1, v10}, Lcom/google/ims/ImsSmsImpl;->getRetryCountByToken(I)I

    move-result v3

    invoke-direct {v2, v10, v3}, Lcom/google/ims/ImsSmsImpl$LastSentMessage;-><init>(II)V
    :try_end_5
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_5} :catch_3

    .line 467
    .end local v18    # "sentMessage":Lcom/google/ims/ImsSmsImpl$LastSentMessage;
    .local v2, "sentMessage":Lcom/google/ims/ImsSmsImpl$LastSentMessage;
    :try_start_6
    invoke-virtual {v2, v14}, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->setMessageId(I)V

    .line 468
    invoke-virtual {v2, v13}, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->setPdu([B)V

    .line 469
    invoke-virtual {v2, v12}, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->setDestAddr(Ljava/lang/String;)V

    .line 470
    const-string v3, "application/vnd.3gpp2.sms"

    invoke-virtual {v2, v3}, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->setContentType(Ljava/lang/String;)V

    .line 471
    invoke-virtual {v2, v11}, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->setStatusReportRequested(Z)V

    .line 473
    sget-boolean v3, Lcom/android/internal/telephony/TelephonyFeatures;->SHIP_BUILD:Z

    if-nez v3, :cond_4

    .line 474
    iget-object v3, v1, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Cdma sendsms : destAddr = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->getMessageId()I

    move-result v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_6} :catch_2

    .line 478
    .end local v11    # "statusReportRequested":Z
    .end local v12    # "destAddr":Ljava/lang/String;
    .end local v13    # "pdu":[B
    :cond_4
    move/from16 v23, v14

    move-object v14, v2

    move/from16 v2, v23

    goto :goto_2

    .line 485
    :catch_2
    move-exception v0

    move/from16 v23, v14

    move-object v14, v2

    move/from16 v2, v23

    goto :goto_4

    .end local v2    # "sentMessage":Lcom/google/ims/ImsSmsImpl$LastSentMessage;
    .restart local v18    # "sentMessage":Lcom/google/ims/ImsSmsImpl$LastSentMessage;
    :catch_3
    move-exception v0

    move v2, v14

    move-object/from16 v14, v18

    goto :goto_4

    .end local v16    # "msg":Lcom/sec/internal/ims/sms/SmsMessage;
    .end local v18    # "sentMessage":Lcom/google/ims/ImsSmsImpl$LastSentMessage;
    .restart local v8    # "msgId":I
    .local v13, "msg":Lcom/sec/internal/ims/sms/SmsMessage;
    .local v14, "sentMessage":Lcom/google/ims/ImsSmsImpl$LastSentMessage;
    :catch_4
    move-exception v0

    move-object/from16 v16, v13

    move-object/from16 v18, v14

    move v14, v8

    move v2, v14

    move-object/from16 v14, v18

    .end local v8    # "msgId":I
    .end local v13    # "msg":Lcom/sec/internal/ims/sms/SmsMessage;
    .local v14, "msgId":I
    .restart local v16    # "msg":Lcom/sec/internal/ims/sms/SmsMessage;
    .restart local v18    # "sentMessage":Lcom/google/ims/ImsSmsImpl$LastSentMessage;
    goto :goto_4

    .line 456
    .end local v16    # "msg":Lcom/sec/internal/ims/sms/SmsMessage;
    .end local v18    # "sentMessage":Lcom/google/ims/ImsSmsImpl$LastSentMessage;
    .local v2, "msgId":I
    .restart local v13    # "msg":Lcom/sec/internal/ims/sms/SmsMessage;
    .local v14, "sentMessage":Lcom/google/ims/ImsSmsImpl$LastSentMessage;
    :cond_5
    move-object/from16 v16, v13

    move-object/from16 v18, v14

    .line 478
    .end local v13    # "msg":Lcom/sec/internal/ims/sms/SmsMessage;
    .restart local v16    # "msg":Lcom/sec/internal/ims/sms/SmsMessage;
    :goto_2
    :try_start_7
    iget-object v0, v1, Lcom/google/ims/ImsSmsImpl;->mLastRetryCount:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 479
    iget-object v0, v1, Lcom/google/ims/ImsSmsImpl;->mPendingQueue:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 480
    iget-object v0, v1, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "sendsms : token = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Lcom/google/ims/ImsSmsImpl$LastSentMessage;->getToken()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " message is already pending"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 482
    :cond_6
    iget-object v0, v1, Lcom/google/ims/ImsSmsImpl;->mPendingQueue:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3, v14}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_7
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_7} :catch_5

    .line 487
    :goto_3
    goto :goto_5

    .line 485
    :catch_5
    move-exception v0

    goto :goto_4

    .end local v16    # "msg":Lcom/sec/internal/ims/sms/SmsMessage;
    .restart local v13    # "msg":Lcom/sec/internal/ims/sms/SmsMessage;
    :catch_6
    move-exception v0

    move-object/from16 v16, v13

    move-object/from16 v18, v14

    .line 486
    .end local v13    # "msg":Lcom/sec/internal/ims/sms/SmsMessage;
    .local v0, "e":Ljava/lang/RuntimeException;
    .restart local v16    # "msg":Lcom/sec/internal/ims/sms/SmsMessage;
    :goto_4
    iget-object v3, v1, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Can not send sms: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 488
    .end local v0    # "e":Ljava/lang/RuntimeException;
    :goto_5
    return-void
.end method

.method public setDefaultSmsFallback(Z)V
    .locals 3
    .param p1, "isFallback"    # Z

    .line 799
    iget-object v0, p0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setDefaultSmsFallback : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 800
    iput-boolean p1, p0, Lcom/google/ims/ImsSmsImpl;->mSmsFallback:Z

    .line 801
    return-void
.end method

.method public setRetryCount(III)V
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "token"    # I
    .param p3, "retryCount"    # I

    .line 391
    iget-object v0, p0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setRetryCount["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "] token = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " retryCount = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 392
    new-instance v0, Lcom/google/ims/ImsSmsImpl$LastSentMessage;

    invoke-direct {v0, p2, p3}, Lcom/google/ims/ImsSmsImpl$LastSentMessage;-><init>(II)V

    .line 393
    .local v0, "sentMessage":Lcom/google/ims/ImsSmsImpl$LastSentMessage;
    iget-object v1, p0, Lcom/google/ims/ImsSmsImpl;->mLastRetryCount:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 394
    return-void
.end method

.method public updateTPMR(I)V
    .locals 3
    .param p1, "phoneId"    # I

    .line 713
    iget-object v0, p0, Lcom/google/ims/ImsSmsImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "IMS registered. Update TPMR."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 714
    iget-object v0, p0, Lcom/google/ims/ImsSmsImpl;->mContext:Landroid/content/Context;

    const-string/jumbo v1, "phone"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 715
    .local v0, "tm":Landroid/telephony/TelephonyManager;
    const-string/jumbo v1, "persist.radio.tpmr_sms"

    const-string v2, "0"

    invoke-static {p1, v1, v2}, Landroid/telephony/TelephonyManager;->getTelephonyProperty(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 717
    .local v1, "tpmr":Ljava/lang/String;
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 720
    :cond_0
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lcom/google/ims/ImsSmsImpl;->mTpmr:I

    goto :goto_1

    .line 718
    :cond_1
    :goto_0
    const/4 v2, 0x0

    iput v2, p0, Lcom/google/ims/ImsSmsImpl;->mTpmr:I

    .line 722
    :goto_1
    return-void
.end method
