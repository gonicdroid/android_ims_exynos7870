.class public Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;
.super Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase;
.source "CNSMsisdnAuthorizationFlow.java"


# static fields
.field private static final CANCEL_MSISDN_AUTH_REQUEST:I = 0x5

.field private static final GET_PENDING_LINE_STATUS:I = 0x4

.field private static final LOGIN_WITH_REAL_TMOID:I = 0x3

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final MSISDN_AUTH_THRESHOLD:I = 0x1

.field private static final REQUEST_DUMMY_TMOID:I = 0x1

.field private static final REQUEST_MSISDN_AUTHORIZATION:I = 0x2


# instance fields
.field private mAccount:Ljava/lang/String;

.field private final mCancelMsisdnAuthListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/CancelMsisdnAuthListener;

.field private final mGetPendingLineStatusListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/GetPendingLineStatusListener;

.field private mIntentReceiver:Landroid/content/BroadcastReceiver;

.field private final mMsisdnAuthorizationListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/MSISDNAuthorizationListener;

.field private mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

.field private final mObtainDummyTmoAccountListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/ObtainDummyTmoAccountListener;

.field private final mUnrequestedLineAuthQueue:Ljava/util/concurrent/ArrayBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ArrayBlockingQueue<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mUpdateRealTmoIdListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/UpdateRealTmoIdListener;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 46
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;)V
    .locals 2
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "baseFlowImpl"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;
    .param p4, "databaseHelper"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    .line 199
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase;-><init>(Landroid/os/Looper;Landroid/content/Context;)V

    .line 59
    new-instance v0, Ljava/util/concurrent/ArrayBlockingQueue;

    const/4 v1, 0x1

    invoke-direct {v0, v1, v1}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(IZ)V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mUnrequestedLineAuthQueue:Ljava/util/concurrent/ArrayBlockingQueue;

    .line 62
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    .line 64
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow$1;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow$1;-><init>(Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;)V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mUpdateRealTmoIdListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/UpdateRealTmoIdListener;

    .line 83
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow$2;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow$2;-><init>(Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;)V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mCancelMsisdnAuthListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/CancelMsisdnAuthListener;

    .line 113
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow$3;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow$3;-><init>(Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;)V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mMsisdnAuthorizationListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/MSISDNAuthorizationListener;

    .line 145
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow$4;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow$4;-><init>(Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;)V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mObtainDummyTmoAccountListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/ObtainDummyTmoAccountListener;

    .line 170
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow$5;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow$5;-><init>(Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;)V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mGetPendingLineStatusListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/GetPendingLineStatusListener;

    .line 200
    iput-object p4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    .line 201
    iput-object p3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    .line 202
    invoke-virtual {p3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mDeviceId:Ljava/lang/String;

    .line 204
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->registerReceivers()V

    .line 206
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->LOG_TAG:Ljava/lang/String;

    const-string v1, "created."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 207
    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 45
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;

    .line 45
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    return-object v0
.end method

.method static synthetic access$1000(Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;
    .param p1, "x1"    # I

    .line 45
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->notifyDummyLoginFailure(I)V

    return-void
.end method

.method static synthetic access$1100(Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;)Ljava/util/concurrent/ArrayBlockingQueue;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;

    .line 45
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mUnrequestedLineAuthQueue:Ljava/util/concurrent/ArrayBlockingQueue;

    return-object v0
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;

    .line 45
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    return-object v0
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;

    .line 45
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mAccount:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;JLjava/lang/String;Z)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;
    .param p1, "x1"    # J
    .param p3, "x2"    # Ljava/lang/String;
    .param p4, "x3"    # Z

    .line 45
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->updateAccountNameAndType(JLjava/lang/String;Z)V

    return-void
.end method

.method static synthetic access$500(Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;

    .line 45
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    return-object v0
.end method

.method static synthetic access$600(Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;

    .line 45
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mDeviceId:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$700(Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;)Landroid/content/Context;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;

    .line 45
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$800(Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;)Landroid/content/Context;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;

    .line 45
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$900(Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;)Landroid/content/Context;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;

    .line 45
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method private notifyDummyLoginFailure(I)V
    .locals 4
    .param p1, "errorCode"    # I

    .line 387
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 388
    .local v0, "errorCodes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 391
    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.samsung.nsds.action.ACCOUNT_LOGIN_COMPLETED"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 392
    .local v1, "intent":Landroid/content/Intent;
    const-string/jumbo v2, "request_status"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 393
    const-string v2, "is_temp"

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 394
    if-lez p1, :cond_0

    .line 395
    const-string v2, "error_codes"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putIntegerArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 397
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mContext:Landroid/content/Context;

    sget-object v3, Lcom/sec/ims/extensions/ContextExt;->CURRENT_OR_SELF:Landroid/os/UserHandle;

    invoke-static {v2, v1, v3}, Lcom/sec/internal/ims/config/ImsUtil;->sendBroadcast(Landroid/content/Context;Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 398
    return-void
.end method

.method private registerReceivers()V
    .locals 3

    .line 210
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    if-nez v0, :cond_0

    .line 211
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow$6;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow$6;-><init>(Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;)V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    .line 231
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 232
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v1, "com.samsung.nsds.action.ACCOUNT_LOGIN_COMPLETED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 233
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 235
    .end local v0    # "filter":Landroid/content/IntentFilter;
    :cond_0
    return-void
.end method

.method private requestCancelMsisdnAuth(Ljava/lang/String;)V
    .locals 7
    .param p1, "msisdn"    # Ljava/lang/String;

    .line 362
    const/16 v0, 0x898

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, -0x1

    if-nez p1, :cond_0

    .line 363
    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v5, "requestCancelMsisdnAuth: MSISDN is null"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 364
    invoke-virtual {p0, v1, v2, v3, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->notifyNSDSFlowResponse(ZLjava/lang/String;II)V

    .line 365
    return-void

    .line 368
    :cond_0
    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    invoke-virtual {v4, p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getPendingLineDetail(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineDetail;

    move-result-object v4

    .line 369
    .local v4, "detail":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineDetail;
    if-eqz v4, :cond_2

    .line 370
    iget-object v0, v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineDetail;->status:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->REJECTED:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;

    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->ordinal()I

    move-result v1

    if-ne v0, v1, :cond_1

    .line 371
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "requestCancelMsisdnAuth: rejeceted line, no cancelation required"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 372
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-object v1, v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineDetail;->msisdn:Ljava/lang/String;

    iget-object v5, v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineDetail;->tid:Ljava/lang/String;

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->deletePendingLine(Ljava/lang/String;Ljava/lang/String;)V

    .line 373
    const/4 v0, 0x1

    invoke-virtual {p0, v0, v2, v3, v3}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->notifyNSDSFlowResponse(ZLjava/lang/String;II)V

    .line 374
    return-void

    .line 376
    :cond_1
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mLooper:Landroid/os/Looper;

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    .line 377
    invoke-virtual {v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v3

    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v5}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v1, v2, v3, v5}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;-><init>(Landroid/os/Looper;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 378
    .local v0, "oAuthAuthentication":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mCancelMsisdnAuthListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/CancelMsisdnAuthListener;

    invoke-virtual {v0, v1, v4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->performCancelMsisdnAuthRequest(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/CancelMsisdnAuthListener;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineDetail;)V

    .line 380
    .end local v0    # "oAuthAuthentication":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;
    goto :goto_0

    .line 381
    :cond_2
    sget-object v5, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v6, "requestCancelMsisdnAuth: no pending line found"

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 382
    invoke-virtual {p0, v1, v2, v3, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->notifyNSDSFlowResponse(ZLjava/lang/String;II)V

    .line 384
    :goto_0
    return-void
.end method

.method private requestCreateTmoId(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ConsumerProfile;)V
    .locals 8
    .param p1, "profile"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ConsumerProfile;

    .line 345
    iget-object v0, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ConsumerProfile;->msisdn:Ljava/lang/String;

    .line 346
    .local v0, "msisdn":Ljava/lang/String;
    iget-object v1, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ConsumerProfile;->tmoId:Ljava/lang/String;

    .line 347
    .local v1, "tmoId":Ljava/lang/String;
    iget-object v2, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ConsumerProfile;->tmoPw:Ljava/lang/String;

    .line 349
    .local v2, "tmoPw":Ljava/lang/String;
    if-eqz v0, :cond_1

    if-eqz v1, :cond_1

    if-nez v2, :cond_0

    goto :goto_0

    .line 355
    :cond_0
    iput-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mAccount:Ljava/lang/String;

    .line 356
    new-instance v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;

    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mLooper:Landroid/os/Looper;

    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mContext:Landroid/content/Context;

    iget-object v6, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    .line 357
    invoke-virtual {v6}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v7}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v3, v4, v5, v6, v7}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;-><init>(Landroid/os/Looper;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 358
    .local v3, "oAuthAuthentication":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;
    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mUpdateRealTmoIdListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/UpdateRealTmoIdListener;

    invoke-virtual {v3, v4, p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->performRealTmoIdUpdateRequest(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/UpdateRealTmoIdListener;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ConsumerProfile;)V

    .line 359
    return-void

    .line 350
    .end local v3    # "oAuthAuthentication":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;
    :cond_1
    :goto_0
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v4, "requestCreateTmoId: profile info should not be null"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 351
    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, -0x1

    const/16 v6, 0x89b

    invoke-virtual {p0, v3, v4, v5, v6}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->notifyNSDSFlowResponse(ZLjava/lang/String;II)V

    .line 352
    return-void
.end method

.method private requestDummyTmoAccount(Ljava/lang/String;)V
    .locals 5
    .param p1, "msisdn"    # Ljava/lang/String;

    .line 299
    const/16 v0, 0x89a

    if-nez p1, :cond_0

    .line 300
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "requestDummyTmoAccount: MSISDN is null"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 301
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->notifyDummyLoginFailure(I)V

    .line 302
    return-void

    .line 306
    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mUnrequestedLineAuthQueue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v1, p1}, Ljava/util/concurrent/ArrayBlockingQueue;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 311
    nop

    .line 312
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mLooper:Landroid/os/Looper;

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    .line 313
    invoke-virtual {v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;-><init>(Landroid/os/Looper;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 314
    .local v0, "oAuthAuthentication":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mObtainDummyTmoAccountListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/ObtainDummyTmoAccountListener;

    invoke-virtual {v0, v1, p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->performGetDummyTmoIdRequest(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/ObtainDummyTmoAccountListener;Ljava/lang/String;)V

    .line 315
    return-void

    .line 307
    .end local v0    # "oAuthAuthentication":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;
    :catch_0
    move-exception v1

    .line 308
    .local v1, "ie":Ljava/lang/IllegalStateException;
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "requestDummyTmoAccount: MSISDN auth request already exists"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 309
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->notifyDummyLoginFailure(I)V

    .line 310
    return-void
.end method

.method private requestMsisdnAuthorization(Ljava/lang/String;)V
    .locals 9
    .param p1, "msisdn"    # Ljava/lang/String;

    .line 318
    const/16 v0, 0x899

    const/4 v1, -0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-nez p1, :cond_0

    .line 319
    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v5, "requestMsisdnAuthFromDummyAccount: MSISDN is null"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 320
    invoke-virtual {p0, v3, v2, v1, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->notifyNSDSFlowResponse(ZLjava/lang/String;II)V

    .line 321
    return-void

    .line 324
    :cond_0
    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mDeviceId:Ljava/lang/String;

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getActiveAccountId(Ljava/lang/String;)J

    move-result-wide v4

    .line 325
    .local v4, "accountId":J
    iget-object v6, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-object v7, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mDeviceId:Ljava/lang/String;

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getAllActiveLineDetails(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v6

    .line 327
    .local v6, "msissdnLineDetailMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;>;"
    iget-object v7, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-object v8, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mDeviceId:Ljava/lang/String;

    invoke-virtual {v7, v4, v5, v8}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->isDummyAccount(JLjava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-interface {v6}, Ljava/util/Map;->size()I

    move-result v7

    const/4 v8, 0x1

    if-le v7, v8, :cond_1

    .line 328
    sget-object v7, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v8, "requestMsisdnAuthFromDummyAccount: dummy account cannot use more than 1 virtual line"

    invoke-static {v7, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 329
    invoke-virtual {p0, v3, v2, v1, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->notifyNSDSFlowResponse(ZLjava/lang/String;II)V

    .line 330
    return-void

    .line 333
    :cond_1
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mLooper:Landroid/os/Looper;

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    .line 334
    invoke-virtual {v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v3

    iget-object v7, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v7}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v0, v1, v2, v3, v7}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;-><init>(Landroid/os/Looper;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 335
    .local v0, "oAuthAuthentication":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mMsisdnAuthorizationListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/MSISDNAuthorizationListener;

    invoke-virtual {v0, v1, p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->performUseMsisdnAuthRequest(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/MSISDNAuthorizationListener;Ljava/lang/String;)V

    .line 336
    return-void
.end method

.method private requestPendingLineStatusRetrieval()V
    .locals 5

    .line 339
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mLooper:Landroid/os/Looper;

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    .line 340
    invoke-virtual {v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;-><init>(Landroid/os/Looper;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 341
    .local v0, "oAuthAuthentication":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mGetPendingLineStatusListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/GetPendingLineStatusListener;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->performGetMsisdnAuthStatusRequest(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/GetPendingLineStatusListener;)V

    .line 342
    return-void
.end method

.method private updateAccountNameAndType(JLjava/lang/String;Z)V
    .locals 3
    .param p1, "accountId"    # J
    .param p3, "account"    # Ljava/lang/String;
    .param p4, "isMsisdnLogin"    # Z

    .line 192
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updateAccountNameAndType: isMsisdnLogin "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 193
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updateAccountNameAndType: account "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 194
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->updateAccountNameAndType(JLjava/lang/String;I)V

    .line 195
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 402
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleMessage: evt "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 403
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_4

    const/4 v1, 0x2

    if-eq v0, v1, :cond_3

    const/4 v1, 0x3

    if-eq v0, v1, :cond_2

    const/4 v1, 0x4

    if-eq v0, v1, :cond_1

    const/4 v1, 0x5

    if-eq v0, v1, :cond_0

    .line 420
    invoke-super {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase;->handleMessage(Landroid/os/Message;)V

    goto :goto_0

    .line 417
    :cond_0
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->requestCancelMsisdnAuth(Ljava/lang/String;)V

    .line 418
    goto :goto_0

    .line 414
    :cond_1
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->requestPendingLineStatusRetrieval()V

    .line 415
    goto :goto_0

    .line 411
    :cond_2
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ConsumerProfile;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->requestCreateTmoId(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ConsumerProfile;)V

    .line 412
    goto :goto_0

    .line 408
    :cond_3
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->requestMsisdnAuthorization(Ljava/lang/String;)V

    .line 409
    goto :goto_0

    .line 405
    :cond_4
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->requestDummyTmoAccount(Ljava/lang/String;)V

    .line 406
    nop

    .line 423
    :goto_0
    return-void
.end method

.method protected notifyNSDSFlowResponse(ZLjava/lang/String;II)V
    .locals 4
    .param p1, "success"    # Z
    .param p2, "methodName"    # Ljava/lang/String;
    .param p3, "operation"    # I
    .param p4, "errorCode"    # I

    .line 427
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "notifyNSDSFlowResponse: success "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 429
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mUnrequestedLineAuthQueue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ArrayBlockingQueue;->clear()V

    .line 431
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 432
    .local v0, "msisdnAuthErrorCode":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    if-nez p1, :cond_0

    .line 433
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 436
    :cond_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.samsung.nsds.action.MSISDN_AUTH_REQUESTED"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 437
    .local v1, "intent":Landroid/content/Intent;
    const-string/jumbo v2, "request_status"

    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 438
    const-string v2, "error_codes"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putIntegerArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 439
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mContext:Landroid/content/Context;

    sget-object v3, Lcom/sec/ims/extensions/ContextExt;->CURRENT_OR_SELF:Landroid/os/UserHandle;

    invoke-static {v2, v1, v3}, Lcom/sec/internal/ims/config/ImsUtil;->sendBroadcast(Landroid/content/Context;Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 440
    return-void
.end method

.method public performCancelMsisdnAuth(Ljava/lang/String;)V
    .locals 3
    .param p1, "msisdn"    # Ljava/lang/String;

    .line 293
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "performCancelMsisdnAuth: msisdn "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 295
    const/4 v0, 0x5

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->sendMessage(Landroid/os/Message;)Z

    .line 296
    return-void
.end method

.method public performCreateTmoIdRequest(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ConsumerProfile;)V
    .locals 4
    .param p1, "profile"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ConsumerProfile;

    .line 275
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "performCreateTmoIdRequest: msisdn "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ConsumerProfile;->msisdn:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 277
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mDeviceId:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->isDeviceActivated(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 278
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "performCreateTmoIdRequest: not yet activated"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 279
    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, -0x1

    const/16 v3, 0x89b

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->notifyNSDSFlowResponse(ZLjava/lang/String;II)V

    .line 280
    return-void

    .line 283
    :cond_0
    const/4 v0, 0x3

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->sendMessage(Landroid/os/Message;)Z

    .line 284
    return-void
.end method

.method public performDummyAccountLogin(Ljava/lang/String;)V
    .locals 3
    .param p1, "msisdn"    # Ljava/lang/String;

    .line 245
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "performDummyAccountLogin: msisdn "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 247
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mDeviceId:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->isDeviceActivated(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    const/16 v1, 0x89a

    if-nez v0, :cond_0

    .line 248
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "performDummyAccountLogin: not yet activated"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 249
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->notifyDummyLoginFailure(I)V

    .line 250
    return-void

    .line 253
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mDeviceId:Ljava/lang/String;

    invoke-static {v0, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->isDeviceInOAuthMode(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 254
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "performDummyAccountLogin: already OAuth mode"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 255
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->notifyDummyLoginFailure(I)V

    .line 256
    return-void

    .line 259
    :cond_1
    const/4 v0, 0x1

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->sendMessage(Landroid/os/Message;)Z

    .line 260
    return-void
.end method

.method public performMsisdnAuthorization(Ljava/lang/String;)V
    .locals 4
    .param p1, "msisdn"    # Ljava/lang/String;

    .line 263
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "performMsisdnAuthorization: msisdn "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 265
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mDeviceId:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->isDeviceActivated(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 266
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "performMsisdnAuthorization: not yet activated"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 267
    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, -0x1

    const/16 v3, 0x899

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->notifyNSDSFlowResponse(ZLjava/lang/String;II)V

    .line 268
    return-void

    .line 271
    :cond_0
    const/4 v0, 0x2

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->sendMessage(Landroid/os/Message;)Z

    .line 272
    return-void
.end method

.method public performPendingLineStatusRetrieval()V
    .locals 2

    .line 287
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "performPendingLineStatusRetrieval:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 289
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->sendEmptyMessage(I)Z

    .line 290
    return-void
.end method

.method protected queueOperation(ILandroid/os/Bundle;)V
    .locals 0
    .param p1, "nextOperation"    # I
    .param p2, "dataMap"    # Landroid/os/Bundle;

    .line 444
    return-void
.end method

.method public unregisterReceivers()V
    .locals 2

    .line 238
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_0

    .line 239
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 240
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    .line 242
    :cond_0
    return-void
.end method
