.class public Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/GetConsumerProfile;
.super Landroid/os/Handler;
.source "GetConsumerProfile.java"


# static fields
.field private static final GET_CONSUMER_PROFILE:I = 0x1

.field private static final GET_CONSUMER_PROFILE_RESPONSE:I = 0x2

.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private mGetConsumerProfileListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/GetConsumerProfileListener;

.field private mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

.field private mOAuthClient:Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 20
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/GetConsumerProfile;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/GetConsumerProfile;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "nsdsDatabaseHelper"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .param p4, "deviceUid"    # Ljava/lang/String;
    .param p5, "imsi"    # Ljava/lang/String;

    .line 30
    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 31
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;

    invoke-direct {v0, p2, p4, p5}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/GetConsumerProfile;->mOAuthClient:Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;

    .line 32
    iput-object p3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/GetConsumerProfile;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    .line 33
    return-void
.end method

.method private executeGetConsumerProfileRequest()V
    .locals 4

    .line 70
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthRequest;

    invoke-direct {v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthRequest;-><init>()V

    .line 71
    .local v0, "oAuthRequest":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthRequest;
    const-string v1, "getConsumerProfile"

    iput-object v1, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthRequest;->method:Ljava/lang/String;

    .line 72
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/GetConsumerProfile;->mOAuthClient:Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;

    const/4 v2, 0x2

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/GetConsumerProfile;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v2, v3, v3}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->executeOAuthRequest(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthRequest;Landroid/os/Message;Ljava/lang/String;Ljava/lang/String;)V

    .line 73
    return-void
.end method


# virtual methods
.method public getConsumerProfile(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/GetConsumerProfileListener;)V
    .locals 1
    .param p1, "getConsumerProfileListener"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/GetConsumerProfileListener;

    .line 64
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/GetConsumerProfile;->mGetConsumerProfileListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/GetConsumerProfileListener;

    .line 65
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/GetConsumerProfile;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/GetConsumerProfile;->sendMessage(Landroid/os/Message;)Z

    .line 66
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 5
    .param p1, "msg"    # Landroid/os/Message;

    .line 37
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/GetConsumerProfile;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleMessage: evt "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 39
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    .line 58
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    goto :goto_1

    .line 44
    :cond_0
    const/4 v0, 0x0

    .line 45
    .local v0, "success":Z
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetConsumerProfile;

    .line 46
    .local v1, "responseGetConsumerProfile":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetConsumerProfile;
    if-eqz v1, :cond_1

    iget-object v2, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetConsumerProfile;->tmoIdProfile:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetConsumerProfile$TmoIdProfile;

    if-eqz v2, :cond_1

    .line 47
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/GetConsumerProfile;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "GetConsumerProfile\'s email: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetConsumerProfile;->tmoIdProfile:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetConsumerProfile$TmoIdProfile;

    iget-object v4, v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetConsumerProfile$TmoIdProfile;->email:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 48
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/GetConsumerProfile;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-object v3, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetConsumerProfile;->tmoIdProfile:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetConsumerProfile$TmoIdProfile;

    iget-object v3, v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetConsumerProfile$TmoIdProfile;->email:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->updateAccountEmail(Ljava/lang/String;)V

    .line 49
    const/4 v0, 0x1

    goto :goto_0

    .line 51
    :cond_1
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/GetConsumerProfile;->LOG_TAG:Ljava/lang/String;

    const-string v3, "GetConsumerProfileResponse is NULL!!!"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 53
    :goto_0
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/GetConsumerProfile;->mGetConsumerProfileListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/GetConsumerProfileListener;

    if-eqz v2, :cond_3

    .line 54
    invoke-interface {v2, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/GetConsumerProfileListener;->onUserProfileUpdated(Z)V

    goto :goto_1

    .line 41
    .end local v0    # "success":Z
    .end local v1    # "responseGetConsumerProfile":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetConsumerProfile;
    :cond_2
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/GetConsumerProfile;->executeGetConsumerProfileRequest()V

    .line 42
    nop

    .line 61
    :cond_3
    :goto_1
    return-void
.end method
