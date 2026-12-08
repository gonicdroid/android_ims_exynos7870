.class public Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;
.super Ljava/lang/Object;
.source "TelephonyAdapterAdditionalDevice.java"

# interfaces
.implements Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$Receiver;,
        Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$ReadyState;,
        Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$IdleState;,
        Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;
    }
.end annotation


# static fields
.field private static final INTENT_EXTRA_NAME_MCC:Ljava/lang/String; = "MCC"

.field private static final INTENT_EXTRA_NAME_MNC:Ljava/lang/String; = "MNC"

.field private static final INTENT_EXTRA_NAME_MSISDN:Ljava/lang/String; = "MSISDN"

.field private static final INTENT_EXTRA_NAME_SIPURI:Ljava/lang/String; = "SIPURI"

.field public static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private mContext:Landroid/content/Context;

.field private mMcc:Ljava/lang/String;

.field private mMnc:Ljava/lang/String;

.field private mMsisdn:Ljava/lang/String;

.field private mReceiver:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$Receiver;

.field private mSipUri:Ljava/lang/String;

.field private mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 27
    const-class v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mContext:Landroid/content/Context;

    .line 34
    new-instance v1, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$Receiver;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$Receiver;-><init>(Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;)V

    iput-object v1, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mReceiver:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$Receiver;

    .line 35
    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;

    .line 37
    const-string v0, "0"

    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mMcc:Ljava/lang/String;

    .line 38
    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mMnc:Ljava/lang/String;

    .line 39
    const-string v0, ""

    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mMsisdn:Ljava/lang/String;

    .line 40
    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mSipUri:Ljava/lang/String;

    .line 43
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Init TelephonyAdapterAdditionalDevice"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 44
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mContext:Landroid/content/Context;

    .line 45
    new-instance v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$IdleState;

    invoke-direct {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$IdleState;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;

    .line 46
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mReceiver:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$Receiver;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$Receiver;->getIntentFilter()Landroid/content/IntentFilter;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 47
    return-void
.end method

.method static synthetic access$000(Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;

    .line 26
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mMcc:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$002(Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;
    .param p1, "x1"    # Ljava/lang/String;

    .line 26
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mMcc:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;

    .line 26
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mMnc:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$102(Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;
    .param p1, "x1"    # Ljava/lang/String;

    .line 26
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mMnc:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;

    .line 26
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mMsisdn:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$202(Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;
    .param p1, "x1"    # Ljava/lang/String;

    .line 26
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mMsisdn:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;

    .line 26
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mSipUri:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$302(Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;
    .param p1, "x1"    # Ljava/lang/String;

    .line 26
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mSipUri:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;)Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;

    .line 26
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;

    return-object v0
.end method

.method static synthetic access$402(Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;)Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;
    .param p1, "x1"    # Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;

    .line 26
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;

    return-object p1
.end method


# virtual methods
.method public cleanup()V
    .locals 2

    .line 555
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mReceiver:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$Receiver;

    if-eqz v0, :cond_0

    .line 556
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 557
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mReceiver:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$Receiver;

    .line 559
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;->cleanup()V

    .line 560
    return-void
.end method

.method public getDeviceId(I)Ljava/lang/String;
    .locals 1
    .param p1, "slotId"    # I

    .line 583
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;->getDeviceId(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getExistingOtp()Ljava/lang/String;
    .locals 1

    .line 111
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;->getExistingOtp()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getExistingPortOtp()Ljava/lang/String;
    .locals 1

    .line 116
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;->getExistingPortOtp()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getIdentityByPhoneId(I)Ljava/lang/String;
    .locals 1
    .param p1, "phoneId"    # I

    .line 568
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;->getIdentityByPhoneId(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getImei()Ljava/lang/String;
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;->getImei()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getImsi()Ljava/lang/String;
    .locals 1

    .line 71
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;->getImsi()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getMcc()Ljava/lang/String;
    .locals 1

    .line 61
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;->getMcc()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getMnc()Ljava/lang/String;
    .locals 1

    .line 66
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;->getMnc()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getMsisdn()Ljava/lang/String;
    .locals 1

    .line 81
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;->getMsisdn()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getMsisdn(I)Ljava/lang/String;
    .locals 1
    .param p1, "subscriptionId"    # I

    .line 578
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;->getMsisdn(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getMsisdnNumber()Ljava/lang/String;
    .locals 1

    .line 131
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;->getMsisdnNumber()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getNetType()Ljava/lang/String;
    .locals 1

    .line 96
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;->getNetType()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getOtp()Ljava/lang/String;
    .locals 1

    .line 121
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;->getOtp()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPortOtp()Ljava/lang/String;
    .locals 1

    .line 126
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;->getPortOtp()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPrimaryIdentity()Ljava/lang/String;
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;->getPrimaryIdentity()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSimCountryCode()Ljava/lang/String;
    .locals 1

    .line 86
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;->getSimCountryCode()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSipUri()Ljava/lang/String;
    .locals 1

    .line 91
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;->getSipUri()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSmsDestPort()Ljava/lang/String;
    .locals 1

    .line 101
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;->getSmsDestPort()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSmsOrigPort()Ljava/lang/String;
    .locals 1

    .line 106
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;->getSmsOrigPort()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSubscriberId(I)Ljava/lang/String;
    .locals 1
    .param p1, "subscriptionId"    # I

    .line 573
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;->getSubscriberId(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public isReady()Z
    .locals 1

    .line 51
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;->isReady()Z

    move-result v0

    return v0
.end method

.method public notifyAutoConfigurationListener(IZ)V
    .locals 1
    .param p1, "type"    # I
    .param p2, "result"    # Z

    .line 159
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;

    invoke-interface {v0, p1, p2}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;->notifyAutoConfigurationListener(IZ)V

    .line 160
    return-void
.end method

.method public registerAutoConfigurationListener(Lcom/sec/ims/IAutoConfigurationListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/sec/ims/IAutoConfigurationListener;

    .line 147
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;->registerAutoConfigurationListener(Lcom/sec/ims/IAutoConfigurationListener;)V

    .line 148
    return-void
.end method

.method public registerSmsReceiver()V
    .locals 1

    .line 136
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;->registerSmsReceiver()V

    .line 137
    return-void
.end method

.method public registerUneregisterForOTP(Z)V
    .locals 0
    .param p1, "val"    # Z

    .line 564
    return-void
.end method

.method public sendMsisdnNumber(Ljava/lang/String;)V
    .locals 1
    .param p1, "value"    # Ljava/lang/String;

    .line 169
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;->sendMsisdnNumber(Ljava/lang/String;)V

    .line 170
    return-void
.end method

.method public sendVerificationCode(Ljava/lang/String;)V
    .locals 1
    .param p1, "value"    # Ljava/lang/String;

    .line 164
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;->sendVerificationCode(Ljava/lang/String;)V

    .line 165
    return-void
.end method

.method public unregisterAutoConfigurationListener(Lcom/sec/ims/IAutoConfigurationListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/sec/ims/IAutoConfigurationListener;

    .line 153
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;->unregisterAutoConfigurationListener(Lcom/sec/ims/IAutoConfigurationListener;)V

    .line 154
    return-void
.end method

.method public unregisterSmsReceiver()V
    .locals 1

    .line 141
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;->unregisterSmsReceiver()V

    .line 142
    return-void
.end method
