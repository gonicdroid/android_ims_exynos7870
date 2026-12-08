.class public Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;
.super Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;
.source "WSGRemoveHuntGroup.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;

.field private static final REMOVE_HUNT_GROUP:I = 0x5

.field private static final REMOVE_HUNT_GROUP_RESPONSE:I = 0x6


# instance fields
.field private mAuthenticateWithSMSCode:Z

.field private mCallback:Landroid/os/Message;

.field private mHeaders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mMsisdn:Ljava/lang/String;

.field private mNativeMsisdn:Ljava/lang/String;

.field private mRequestUrl:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 20
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;Landroid/os/Message;)V
    .locals 2
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "baseFlowImpl"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;
    .param p4, "nsdsDatabaseHelper"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .param p5, "callback"    # Landroid/os/Message;

    .line 31
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;)V

    .line 28
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;->mHeaders:Ljava/util/Map;

    .line 32
    iput-object p5, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;->mCallback:Landroid/os/Message;

    .line 33
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;->LOG_TAG:Ljava/lang/String;

    const-string v1, "created."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 34
    return-void
.end method

.method private buildRequest()Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;
    .locals 3

    .line 113
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;->LOG_TAG:Ljava/lang/String;

    const-string v1, "buildRequest()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 114
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupRequest;

    invoke-direct {v0}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupRequest;-><init>()V

    .line 115
    .local v0, "removeHuntGroupRequest":Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupRequest;
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;->mMsisdn:Ljava/lang/String;

    iput-object v1, v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupRequest;->msisdn:Ljava/lang/String;

    .line 116
    iget-wide v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;->mLineId:J

    iput-wide v1, v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupRequest;->mLineId:J

    .line 117
    const-string/jumbo v1, "removeFromHuntGroup"

    iput-object v1, v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupRequest;->method:Ljava/lang/String;

    .line 118
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;->mNativeMsisdn:Ljava/lang/String;

    iput-object v1, v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupRequest;->mNativeMsisdn:Ljava/lang/String;

    .line 119
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;->mRequestUrl:Ljava/lang/String;

    iput-object v1, v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupRequest;->mRequestUrl:Ljava/lang/String;

    .line 120
    return-object v0
.end method

.method private executeRemoveHuntGroupRequest()V
    .locals 4

    .line 98
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;->buildRequest()Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;

    move-result-object v0

    .line 99
    .local v0, "removeHuntGroupReqest":Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;
    iget-boolean v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;->mAuthenticateWithSMSCode:Z

    if-eqz v1, :cond_0

    .line 100
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "show user input dialog to enter SMS code received!!!"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 102
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;->LOG_TAG:Ljava/lang/String;

    const-string v2, "executeRemoveHuntGroupRequest :"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 103
    const/4 v1, 0x6

    .line 104
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;->mHeaders:Ljava/util/Map;

    .line 103
    const-string v3, ""

    invoke-virtual {p0, v0, v3, v1, v2}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;->executeRequest(Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;Ljava/lang/String;Landroid/os/Message;Ljava/util/Map;)V

    .line 107
    :goto_0
    return-void
.end method

.method private reportResult(Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupResponse;)V
    .locals 1
    .param p1, "huntGroupResponse"    # Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupResponse;

    .line 72
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;->mCallback:Landroid/os/Message;

    if-eqz v0, :cond_0

    .line 73
    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 74
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 76
    :cond_0
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 5
    .param p1, "msg"    # Landroid/os/Message;

    .line 38
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleMessage: evt "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 40
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x5

    if-eq v0, v1, :cond_3

    const/4 v2, 0x6

    if-eq v0, v2, :cond_0

    .line 66
    invoke-super {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->handleMessage(Landroid/os/Message;)V

    goto :goto_1

    .line 51
    :cond_0
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupResponse;

    .line 52
    .local v0, "huntGroupResponse":Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupResponse;
    if-eqz v0, :cond_1

    .line 53
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "hunt group Respnse "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupResponse;->responseCode:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 55
    :cond_1
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "removeHuntGroupResponse is NULL!!!"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 57
    :goto_0
    if-eqz v0, :cond_2

    iget v2, v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupResponse;->responseCode:I

    const/16 v3, 0x191

    if-ne v2, v3, :cond_2

    .line 59
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;->mPendingRequestMsg:Landroid/os/Message;

    .line 60
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;->mMsisdn:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;->retryForAuthorizationFailed(Ljava/lang/String;)V

    goto :goto_1

    .line 62
    :cond_2
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;->reportResult(Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupResponse;)V

    .line 64
    goto :goto_1

    .line 42
    .end local v0    # "huntGroupResponse":Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupResponse;
    :cond_3
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 43
    .local v0, "arg1":I
    const/16 v1, 0xa

    if-ne v1, v0, :cond_4

    .line 44
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Retrieve new SIT faieled. report back to caller"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 45
    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;->reportResult(Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupResponse;)V

    goto :goto_1

    .line 47
    :cond_4
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;->executeRemoveHuntGroupRequest()V

    .line 49
    nop

    .line 69
    .end local v0    # "arg1":I
    :goto_1
    return-void
.end method

.method public removeHuntGroup(JLjava/lang/String;Z)V
    .locals 1
    .param p1, "lineId"    # J
    .param p3, "msisdn"    # Ljava/lang/String;
    .param p4, "authenticateWithSMSCode"    # Z

    .line 79
    iput-wide p1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;->mLineId:J

    .line 80
    iput-object p3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;->mMsisdn:Ljava/lang/String;

    .line 81
    iput-boolean p4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;->mAuthenticateWithSMSCode:Z

    .line 82
    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;->sendMessage(Landroid/os/Message;)Z

    .line 83
    return-void
.end method

.method public removeHuntGroup(JLjava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/util/Map;)V
    .locals 1
    .param p1, "lineId"    # J
    .param p3, "msisdn"    # Ljava/lang/String;
    .param p4, "authenticateWithSMSCode"    # Z
    .param p5, "requestUrl"    # Ljava/lang/String;
    .param p6, "nativeMsisdn"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/lang/String;",
            "Z",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 87
    .local p7, "headers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    iput-wide p1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;->mLineId:J

    .line 88
    iput-object p3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;->mMsisdn:Ljava/lang/String;

    .line 89
    iput-boolean p4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;->mAuthenticateWithSMSCode:Z

    .line 90
    iput-object p5, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;->mRequestUrl:Ljava/lang/String;

    .line 91
    iput-object p7, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;->mHeaders:Ljava/util/Map;

    .line 92
    iput-object p6, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;->mNativeMsisdn:Ljava/lang/String;

    .line 93
    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;->sendMessage(Landroid/os/Message;)Z

    .line 94
    return-void
.end method
