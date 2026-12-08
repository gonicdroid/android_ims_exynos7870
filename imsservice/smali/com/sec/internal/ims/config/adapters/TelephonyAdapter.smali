.class public Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;
.super Ljava/lang/Object;
.source "TelephonyAdapter.java"

# interfaces
.implements Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$SimEventListener;,
        Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$ReadyState;,
        Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$IdleState;,
        Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;
    }
.end annotation


# static fields
.field public static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private final mContext:Landroid/content/Context;

.field private mSimEventListener:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$SimEventListener;

.field private mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

.field private mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;

.field private mTelephony:Landroid/telephony/TelephonyManager;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 31
    const-class v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mTelephony:Landroid/telephony/TelephonyManager;

    .line 35
    new-instance v1, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$SimEventListener;

    invoke-direct {v1, p0, v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$SimEventListener;-><init>(Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$1;)V

    iput-object v1, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mSimEventListener:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$SimEventListener;

    .line 36
    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;

    .line 37
    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    .line 40
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mContext:Landroid/content/Context;

    .line 42
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    .line 43
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mSimEventListener:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$SimEventListener;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/SimManager;->registerSimCardEventListener(Lcom/sec/internal/ims/imsservice/ISimEventListener;)V

    .line 45
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mContext:Landroid/content/Context;

    const-string/jumbo v1, "phone"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mTelephony:Landroid/telephony/TelephonyManager;

    .line 46
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->isSimLoaded()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 47
    new-instance v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$ReadyState;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$ReadyState;-><init>(Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;)V

    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;

    goto :goto_0

    .line 49
    :cond_0
    new-instance v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$IdleState;

    invoke-direct {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$IdleState;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;

    .line 51
    :goto_0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "phoneId"    # I

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mTelephony:Landroid/telephony/TelephonyManager;

    .line 35
    new-instance v1, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$SimEventListener;

    invoke-direct {v1, p0, v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$SimEventListener;-><init>(Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$1;)V

    iput-object v1, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mSimEventListener:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$SimEventListener;

    .line 36
    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;

    .line 37
    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    .line 54
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mContext:Landroid/content/Context;

    .line 55
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Init TelephonyAdapter phoneId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 57
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mContext:Landroid/content/Context;

    const-string/jumbo v1, "phone"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mTelephony:Landroid/telephony/TelephonyManager;

    .line 58
    invoke-static {p2}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    .line 59
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    if-eqz v0, :cond_1

    .line 60
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mSimEventListener:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$SimEventListener;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/SimManager;->registerSimCardEventListener(Lcom/sec/internal/ims/imsservice/ISimEventListener;)V

    .line 62
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->isSimLoaded()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 63
    new-instance v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$ReadyState;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$ReadyState;-><init>(Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;)V

    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;

    goto :goto_0

    .line 65
    :cond_0
    new-instance v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$IdleState;

    invoke-direct {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$IdleState;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;

    goto :goto_0

    .line 68
    :cond_1
    new-instance v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$IdleState;

    invoke-direct {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$IdleState;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;

    .line 70
    :goto_0
    return-void
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;)Lcom/sec/internal/ims/imsservice/SimManager;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;

    .line 30
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    return-object v0
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;)Landroid/telephony/TelephonyManager;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;

    .line 30
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mTelephony:Landroid/telephony/TelephonyManager;

    return-object v0
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;)Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;

    .line 30
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;

    return-object v0
.end method

.method static synthetic access$302(Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;)Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;
    .param p1, "x1"    # Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;

    .line 30
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;

    return-object p1
.end method


# virtual methods
.method public cleanup()V
    .locals 2

    .line 599
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mSimEventListener:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$SimEventListener;

    if-eqz v1, :cond_0

    .line 600
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/SimManager;->deRegisterSimCardEventListener(Lcom/sec/internal/ims/imsservice/ISimEventListener;)V

    .line 601
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mSimEventListener:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$SimEventListener;

    .line 603
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;->cleanup()V

    .line 604
    return-void
.end method

.method public getDeviceId(I)Ljava/lang/String;
    .locals 1
    .param p1, "slotId"    # I

    .line 662
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mTelephony:Landroid/telephony/TelephonyManager;

    invoke-virtual {v0, p1}, Landroid/telephony/TelephonyManager;->getDeviceId(I)Ljava/lang/String;

    move-result-object v0

    .line 663
    .local v0, "deviceId":Ljava/lang/String;
    return-object v0
.end method

.method public getExistingOtp()Ljava/lang/String;
    .locals 1

    .line 134
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;->getExistingOtp()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getExistingPortOtp()Ljava/lang/String;
    .locals 1

    .line 139
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;->getExistingPortOtp()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getIdentityByPhoneId(I)Ljava/lang/String;
    .locals 8
    .param p1, "phoneId"    # I

    .line 612
    const-string v0, ""

    .line 614
    .local v0, "identity":Ljava/lang/String;
    invoke-static {p1}, Lcom/sec/internal/ims/config/ImsUtil;->getSubId(I)I

    move-result v1

    .line 615
    .local v1, "subId":I
    sget-object v2, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getIdentityByPhoneId : phoneId: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " subId:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 617
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->getSubscriberId(I)Ljava/lang/String;

    move-result-object v2

    .line 618
    .local v2, "imsi":Ljava/lang/String;
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->getMsisdn(I)Ljava/lang/String;

    move-result-object v3

    .line 619
    .local v3, "msisdn":Ljava/lang/String;
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->getDeviceId(I)Ljava/lang/String;

    move-result-object v4

    .line 621
    .local v4, "imei":Ljava/lang/String;
    const-string v5, ""

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_0

    .line 622
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "IMSI_"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 623
    :cond_0
    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    .line 624
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "MSISDN_"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 625
    :cond_1
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2

    .line 626
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "IMEI_"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 628
    :cond_2
    sget-object v6, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v7, "identity error"

    invoke-static {v6, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 631
    :goto_0
    const-string v6, "[\\W]"

    invoke-virtual {v0, v6, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    return-object v5
.end method

.method public getImei()Ljava/lang/String;
    .locals 1

    .line 99
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;->getImei()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getImsi()Ljava/lang/String;
    .locals 1

    .line 94
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;->getImsi()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getMcc()Ljava/lang/String;
    .locals 1

    .line 84
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;->getMcc()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getMnc()Ljava/lang/String;
    .locals 1

    .line 89
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;->getMnc()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getMsisdn()Ljava/lang/String;
    .locals 1

    .line 104
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;->getMsisdn()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getMsisdn(I)Ljava/lang/String;
    .locals 4
    .param p1, "subscriptionId"    # I

    .line 650
    :try_start_0
    const-class v0, Landroid/telephony/TelephonyManager;

    const-string v1, "getMsisdn"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 651
    .local v0, "method":Ljava/lang/reflect/Method;
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mTelephony:Landroid/telephony/TelephonyManager;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcom/sec/ims/extensions/ReflectionUtils;->invoke2(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    .line 652
    .end local v0    # "method":Ljava/lang/reflect/Method;
    :catch_0
    move-exception v0

    .line 653
    .local v0, "e":Ljava/lang/NoSuchMethodException;
    invoke-virtual {v0}, Ljava/lang/NoSuchMethodException;->printStackTrace()V

    .line 656
    .end local v0    # "e":Ljava/lang/NoSuchMethodException;
    const/4 v0, 0x0

    return-object v0
.end method

.method public getMsisdnNumber()Ljava/lang/String;
    .locals 1

    .line 154
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;->getMsisdnNumber()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getNetType()Ljava/lang/String;
    .locals 1

    .line 119
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;->getNetType()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getOtp()Ljava/lang/String;
    .locals 1

    .line 144
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;->getOtp()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPortOtp()Ljava/lang/String;
    .locals 1

    .line 149
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;->getPortOtp()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPrimaryIdentity()Ljava/lang/String;
    .locals 1

    .line 79
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;->getPrimaryIdentity()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSimCountryCode()Ljava/lang/String;
    .locals 1

    .line 109
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;->getSimCountryCode()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSipUri()Ljava/lang/String;
    .locals 1

    .line 114
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;->getSipUri()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSmsDestPort()Ljava/lang/String;
    .locals 1

    .line 124
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;->getSmsDestPort()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSmsOrigPort()Ljava/lang/String;
    .locals 1

    .line 129
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;->getSmsOrigPort()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSubscriberId(I)Ljava/lang/String;
    .locals 7
    .param p1, "subscriptionId"    # I

    .line 636
    const-string v0, ""

    .line 638
    .local v0, "imsi":Ljava/lang/String;
    :try_start_0
    const-class v1, Landroid/telephony/TelephonyManager;

    const-string v2, "getSubscriberId"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 639
    .local v1, "method":Ljava/lang/reflect/Method;
    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mTelephony:Landroid/telephony/TelephonyManager;

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v6

    invoke-static {v1, v2, v3}, Lcom/sec/ims/extensions/ReflectionUtils;->invoke2(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v2

    .line 642
    .end local v1    # "method":Ljava/lang/reflect/Method;
    goto :goto_0

    .line 640
    :catch_0
    move-exception v1

    .line 641
    .local v1, "e":Ljava/lang/NoSuchMethodException;
    invoke-virtual {v1}, Ljava/lang/NoSuchMethodException;->printStackTrace()V

    .line 644
    .end local v1    # "e":Ljava/lang/NoSuchMethodException;
    :goto_0
    return-object v0
.end method

.method public isReady()Z
    .locals 1

    .line 74
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;->isReady()Z

    move-result v0

    return v0
.end method

.method public notifyAutoConfigurationListener(IZ)V
    .locals 1
    .param p1, "type"    # I
    .param p2, "result"    # Z

    .line 182
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;

    invoke-interface {v0, p1, p2}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;->notifyAutoConfigurationListener(IZ)V

    .line 183
    return-void
.end method

.method public registerAutoConfigurationListener(Lcom/sec/ims/IAutoConfigurationListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/sec/ims/IAutoConfigurationListener;

    .line 170
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;->registerAutoConfigurationListener(Lcom/sec/ims/IAutoConfigurationListener;)V

    .line 171
    return-void
.end method

.method public registerSmsReceiver()V
    .locals 1

    .line 159
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;->registerSmsReceiver()V

    .line 160
    return-void
.end method

.method public registerUneregisterForOTP(Z)V
    .locals 0
    .param p1, "val"    # Z

    .line 608
    return-void
.end method

.method public sendMsisdnNumber(Ljava/lang/String;)V
    .locals 1
    .param p1, "value"    # Ljava/lang/String;

    .line 192
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;->sendMsisdnNumber(Ljava/lang/String;)V

    .line 193
    return-void
.end method

.method public sendVerificationCode(Ljava/lang/String;)V
    .locals 1
    .param p1, "value"    # Ljava/lang/String;

    .line 187
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;->sendVerificationCode(Ljava/lang/String;)V

    .line 188
    return-void
.end method

.method public unregisterAutoConfigurationListener(Lcom/sec/ims/IAutoConfigurationListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/sec/ims/IAutoConfigurationListener;

    .line 176
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;->unregisterAutoConfigurationListener(Lcom/sec/ims/IAutoConfigurationListener;)V

    .line 177
    return-void
.end method

.method public unregisterSmsReceiver()V
    .locals 1

    .line 164
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->mState:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;->unregisterSmsReceiver()V

    .line 165
    return-void
.end method
