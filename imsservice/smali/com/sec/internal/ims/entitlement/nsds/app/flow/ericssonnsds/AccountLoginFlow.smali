.class public Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;
.super Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase;
.source "AccountLoginFlow.java"


# static fields
.field private static final DEACTIVATE_FOR_MISMATCH_STATUS_COMPLETED:I = 0x2

.field private static final FLOW_COMPLETE:I = 0x3

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final OPEN_CREATE_ACCOUNT_PAGE:I = 0x1

.field private static final OPEN_LOGIN_PAGE:I


# instance fields
.field private mAccountId:J

.field private final mAccountLoginListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/AccountLoginListener;

.field private mIntentReceiver:Landroid/content/BroadcastReceiver;

.field private mIsMsisdnLogin:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 46
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;

    .line 47
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->LOG_TAG:Ljava/lang/String;

    .line 46
    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;)V
    .locals 2
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "baseFlowImpl"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;
    .param p4, "databaseHelper"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    .line 141
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;)V

    .line 56
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mIsMsisdnLogin:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 58
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    .line 60
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow$1;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow$1;-><init>(Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;)V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mAccountLoginListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/AccountLoginListener;

    .line 143
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->registerReceivers()V

    .line 144
    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 45
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;

    .line 45
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mIsMsisdnLogin:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object v0
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;Ljava/lang/String;Z)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;
    .param p1, "x1"    # Ljava/lang/String;
    .param p2, "x2"    # Z

    .line 45
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->createOrUpdateAccount(Ljava/lang/String;Z)V

    return-void
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;)J
    .locals 2
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;

    .line 45
    iget-wide v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mAccountId:J

    return-wide v0
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;

    .line 45
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->performChangeActivation()V

    return-void
.end method

.method static synthetic access$500(Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;
    .param p1, "x1"    # Ljava/lang/String;
    .param p2, "x2"    # Ljava/lang/String;
    .param p3, "x3"    # Ljava/lang/String;

    .line 45
    invoke-direct {p0, p1, p2, p3}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->requestAccessToken(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private createOrUpdateAccount(Ljava/lang/String;Z)V
    .locals 3
    .param p1, "tmobileId"    # Ljava/lang/String;
    .param p2, "isMsisdnLogin"    # Z

    .line 254
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->LOG_TAG:Ljava/lang/String;

    const-string v1, "createOrUpdateAccount()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 255
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "createOrUpdateAccount: tmobileId "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " isMsisdnLogin "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 256
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    .line 257
    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v1

    .line 256
    const/4 v2, 0x0

    invoke-virtual {v0, p1, v2, p2, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->insertOrUpdateAccount(Ljava/lang/String;IILjava/lang/String;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mAccountId:J

    .line 258
    return-void
.end method

.method private deactivateLinesIfActiveInSESButNotLocally(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;)V
    .locals 7
    .param p1, "responseRegisteredDevices"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;

    .line 195
    new-instance v6, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;

    .line 196
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->getLooper()Landroid/os/Looper;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    move-object v0, v6

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;)V

    .line 198
    .local v0, "deactivateLinesIfActiveInSESButNotLocallyFlow":Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;
    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->deactivateLinesIfNecessary(Landroid/os/Message;)V

    .line 199
    return-void
.end method

.method private getConsumerProfile()V
    .locals 7

    .line 210
    new-instance v6, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/GetConsumerProfile;

    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->getLooper()Landroid/os/Looper;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    .line 211
    invoke-virtual {v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v4

    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    .line 212
    invoke-virtual {v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v5

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/GetConsumerProfile;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;Ljava/lang/String;Ljava/lang/String;)V

    .line 213
    .local v0, "getConsumerProfile":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/GetConsumerProfile;
    new-instance v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow$3;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow$3;-><init>(Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/GetConsumerProfile;->getConsumerProfile(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/GetConsumerProfileListener;)V

    .line 220
    return-void
.end method

.method private handleResponseChangeActivation(Landroid/os/Bundle;)V
    .locals 10
    .param p1, "bundleNSDSResponses"    # Landroid/os/Bundle;

    .line 91
    if-nez p1, :cond_0

    .line 92
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleResponseChangeActivation. reponse is null"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 93
    return-void

    .line 95
    :cond_0
    const-string v0, "manageConnectivity"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;

    .line 96
    .local v1, "responseManageConnectivity":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;
    const-string/jumbo v2, "registeredMSISDN"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredMSISDN;

    .line 97
    .local v2, "responseRegisteredMsisdn":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredMSISDN;
    const-string/jumbo v3, "registeredDevices"

    invoke-virtual {p1, v3}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v3

    move-object v9, v3

    check-cast v9, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;

    .line 99
    .local v9, "responseRegisteredDevices":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;
    if-eqz v1, :cond_2

    iget v3, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->responseCode:I

    const/16 v4, 0x3e8

    if-ne v3, v4, :cond_2

    .line 101
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->LOG_TAG:Ljava/lang/String;

    const-string v3, "Activated OAuth mode with manageconnectivity content"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 102
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "messageId: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->messageId:I

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 103
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "responseCode: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->responseCode:I

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "account ID: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v5, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mAccountId:J

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 107
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-wide v5, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mAccountId:J

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v5, v6, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->enableAccount(JLjava/lang/String;)V

    .line 109
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v3

    const-string v5, "oauth_mode_activation"

    const-string v6, "oauth"

    invoke-static {v0, v3, v5, v6}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->save(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 113
    if-eqz v2, :cond_4

    if-eqz v9, :cond_4

    iget v0, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredMSISDN;->responseCode:I

    if-ne v0, v4, :cond_4

    iget v0, v9, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;->responseCode:I

    if-ne v0, v4, :cond_4

    .line 116
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->LOG_TAG:Ljava/lang/String;

    const-string v3, "enabled account- sync lines and devices in OAuth mode"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 118
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-wide v4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mAccountId:J

    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v6

    move-object v7, v2

    move-object v8, v9

    invoke-virtual/range {v3 .. v8}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->syncLines(JLjava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredMSISDN;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;)V

    .line 120
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-wide v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mAccountId:J

    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v5}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v3, v4, v5, v9}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->syncDevices(JLjava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;)V

    .line 123
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3, v9}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getTobeDeactivatedLines(Ljava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;)Ljava/util/ArrayList;

    move-result-object v0

    .line 124
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 125
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->LOG_TAG:Ljava/lang/String;

    const-string v3, "There are lines active in SES but not locally. Deactivate them"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 126
    invoke-direct {p0, v9}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->deactivateLinesIfActiveInSESButNotLocally(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;)V

    goto :goto_1

    .line 128
    :cond_1
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->getConsumerProfile()V

    goto :goto_1

    .line 132
    :cond_2
    if-eqz v1, :cond_3

    iget v3, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->responseCode:I

    goto :goto_0

    :cond_3
    const/4 v3, -0x1

    .line 134
    .local v3, "nsdsErrorCode":I
    :goto_0
    const/4 v4, 0x0

    const/4 v5, 0x4

    invoke-virtual {p0, v4, v0, v5, v3}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->notifyNSDSFlowResponse(ZLjava/lang/String;II)V

    .line 137
    .end local v3    # "nsdsErrorCode":I
    :cond_4
    :goto_1
    return-void
.end method

.method private openCreateAccountPage()V
    .locals 3

    .line 275
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "openCreateAccountPage()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 276
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->isDeviceInOAuthMode(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 277
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "openCreateAccountPage: still in OAuth mode"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 278
    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, -0x1

    invoke-virtual {p0, v0, v1, v2, v2}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->notifyNSDSFlowResponse(ZLjava/lang/String;II)V

    .line 279
    return-void

    .line 282
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->getMnoNsdsStrategy()Lcom/sec/internal/ims/entitlement/nsds/strategy/IMnoNsdsStrategy;

    move-result-object v0

    .line 283
    .local v0, "mnoStrategy":Lcom/sec/internal/ims/entitlement/nsds/strategy/IMnoNsdsStrategy;
    if-eqz v0, :cond_1

    .line 284
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/entitlement/nsds/strategy/IMnoNsdsStrategy;->openCreateAccountPage(Ljava/lang/String;)V

    .line 286
    :cond_1
    return-void
.end method

.method private openLoginPage()V
    .locals 3

    .line 261
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "openLoginPage()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 262
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->isDeviceInOAuthMode(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 263
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "openLoginPage: still in OAuth mode"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 264
    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, -0x1

    invoke-virtual {p0, v0, v1, v2, v2}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->notifyNSDSFlowResponse(ZLjava/lang/String;II)V

    .line 265
    return-void

    .line 268
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->getMnoNsdsStrategy()Lcom/sec/internal/ims/entitlement/nsds/strategy/IMnoNsdsStrategy;

    move-result-object v0

    .line 269
    .local v0, "mnoStrategy":Lcom/sec/internal/ims/entitlement/nsds/strategy/IMnoNsdsStrategy;
    if-eqz v0, :cond_1

    .line 270
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/entitlement/nsds/strategy/IMnoNsdsStrategy;->openLoginPage(Ljava/lang/String;)V

    .line 272
    :cond_1
    return-void
.end method

.method private performChangeActivation()V
    .locals 9

    .line 202
    new-instance v8, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ChangeActivation;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mLooper:Landroid/os/Looper;

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    new-instance v4, Landroid/os/Messenger;

    invoke-direct {v4, p0}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    iget-object v6, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mUserAgent:Ljava/lang/String;

    iget-object v7, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mImeiForUA:Ljava/lang/String;

    const-string v5, "1.0"

    move-object v0, v8

    invoke-direct/range {v0 .. v7}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ChangeActivation;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Landroid/os/Messenger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 204
    .local v0, "changeActivation":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ChangeActivation;
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v7

    .line 205
    .local v7, "imsi":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mContext:Landroid/content/Context;

    invoke-static {v1, v7}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSHelper;->getVIMSIforSIMDevice(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 206
    .local v8, "vimsiEap":Ljava/lang/String;
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v6, 0x0

    move-object v5, v8

    invoke-virtual/range {v0 .. v6}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ChangeActivation;->changeActivation(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 207
    return-void
.end method

.method private registerReceivers()V
    .locals 3

    .line 155
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    if-nez v0, :cond_0

    .line 156
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow$2;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow$2;-><init>(Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;)V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    .line 180
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 181
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v1, "com.sec.internal.vsim.action.OAUTH_RESULT"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 182
    const-string v1, "com.sec.internal.vsim.action.OAUTH_CANCEL"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 183
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 185
    .end local v0    # "filter":Landroid/content/IntentFilter;
    :cond_0
    return-void
.end method

.method private requestAccessToken(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 5
    .param p1, "authCode"    # Ljava/lang/String;
    .param p2, "userAgent"    # Ljava/lang/String;
    .param p3, "imeiForUA"    # Ljava/lang/String;

    .line 224
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mLooper:Landroid/os/Looper;

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    .line 225
    invoke-virtual {v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;-><init>(Landroid/os/Looper;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 226
    .local v0, "oAuthAuthentication":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mAccountLoginListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/AccountLoginListener;

    invoke-virtual {v0, v1, p1, p2, p3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->performAccessTokenRequest(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/AccountLoginListener;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 227
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 232
    iget v0, p1, Landroid/os/Message;->what:I

    if-eqz v0, :cond_4

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    const/4 v2, 0x2

    if-eq v0, v2, :cond_2

    const/4 v2, 0x3

    if-eq v0, v2, :cond_1

    const/16 v1, 0x6c

    if-eq v0, v1, :cond_0

    .line 249
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown flow request: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 246
    :cond_0
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->handleResponseChangeActivation(Landroid/os/Bundle;)V

    .line 247
    goto :goto_0

    .line 243
    :cond_1
    const/4 v0, 0x0

    const/4 v2, -0x1

    invoke-virtual {p0, v1, v0, v2, v2}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->notifyNSDSFlowResponse(ZLjava/lang/String;II)V

    .line 244
    goto :goto_0

    .line 240
    :cond_2
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->getConsumerProfile()V

    .line 241
    goto :goto_0

    .line 237
    :cond_3
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->openCreateAccountPage()V

    .line 238
    goto :goto_0

    .line 234
    :cond_4
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->openLoginPage()V

    .line 235
    nop

    .line 251
    :goto_0
    return-void
.end method

.method protected notifyNSDSFlowResponse(ZLjava/lang/String;II)V
    .locals 5
    .param p1, "success"    # Z
    .param p2, "nsdsMethodName"    # Ljava/lang/String;
    .param p3, "operation"    # I
    .param p4, "nsdsErrorCode"    # I

    .line 303
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "notifyNSDSFlowResponse: success "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 305
    if-nez p1, :cond_0

    .line 306
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->resetOAuthPreferences()V

    .line 308
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 309
    .local v0, "translatedErrorCodes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/4 v1, -0x1

    const/16 v2, 0x834

    if-nez p1, :cond_1

    if-eqz p2, :cond_1

    if-eq p4, v1, :cond_1

    if-eq p4, v2, :cond_1

    .line 310
    invoke-static {p2, p3, p4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSErrorTranslator;->translate(Ljava/lang/String;II)I

    move-result v3

    .line 311
    .local v3, "errorCode":I
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 313
    .end local v3    # "errorCode":I
    :cond_1
    if-ne p4, v1, :cond_2

    .line 314
    const/16 v1, 0x835

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 315
    :cond_2
    if-ne p4, v2, :cond_3

    .line 316
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 320
    :cond_3
    :goto_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.samsung.nsds.action.ACCOUNT_LOGIN_COMPLETED"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 321
    .local v1, "intent":Landroid/content/Intent;
    const-string/jumbo v2, "request_status"

    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 322
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mIsMsisdnLogin:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v2

    const-string v3, "is_temp"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 323
    const-string v2, "error_codes"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putIntegerArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 324
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mContext:Landroid/content/Context;

    sget-object v3, Lcom/sec/ims/extensions/ContextExt;->CURRENT_OR_SELF:Landroid/os/UserHandle;

    invoke-static {v2, v1, v3}, Lcom/sec/internal/ims/config/ImsUtil;->sendBroadcast(Landroid/content/Context;Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 325
    return-void
.end method

.method protected queueOperation(ILandroid/os/Bundle;)V
    .locals 0
    .param p1, "nextOperation"    # I
    .param p2, "dataMap"    # Landroid/os/Bundle;

    .line 329
    return-void
.end method

.method public requestOpenCreateAccountPage()V
    .locals 1

    .line 151
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->sendEmptyMessage(I)Z

    .line 152
    return-void
.end method

.method public requestOpenLoginPage()V
    .locals 1

    .line 147
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->sendEmptyMessage(I)Z

    .line 148
    return-void
.end method

.method public resetOAuthPreferences()V
    .locals 5

    .line 289
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "resetOAuthPreferences()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 290
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v0

    .line 291
    .local v0, "deviceUid":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v1

    .line 293
    .local v1, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v3

    const-string v4, "imsi_eap"

    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->removePrefForSlot(Landroid/content/Context;ILjava/lang/String;)V

    .line 294
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->removeAkaToken(Landroid/content/Context;Ljava/lang/String;)V

    .line 295
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mContext:Landroid/content/Context;

    invoke-static {v2, v0, v4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->remove(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 296
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mContext:Landroid/content/Context;

    const-string v3, "aka_token"

    invoke-static {v2, v0, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->remove(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 297
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mContext:Landroid/content/Context;

    const-string/jumbo v3, "push_token"

    invoke-static {v2, v0, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->remove(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 298
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mContext:Landroid/content/Context;

    const-string/jumbo v3, "sent_token_to_server"

    invoke-static {v2, v0, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->remove(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 299
    return-void
.end method

.method public unregisterReceivers()V
    .locals 2

    .line 188
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_0

    .line 189
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 190
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    .line 192
    :cond_0
    return-void
.end method
