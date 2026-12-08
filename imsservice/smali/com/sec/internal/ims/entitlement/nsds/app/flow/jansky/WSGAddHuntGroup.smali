.class public Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGAddHuntGroup;
.super Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;
.source "WSGAddHuntGroup.java"


# static fields
.field public static final ACTION_ADD_HUNT_GROUP:Ljava/lang/String; = "addHuntGroup"

.field private static final ADD_HUNT_GROUP:I = 0x5

.field private static final ADD_HUNT_GROUP_RESPONSE:I = 0x6

.field public static final EXTRA_ACTON_NAME:Ljava/lang/String; = "action_name"

.field public static final EXTRA_MSISDN:Ljava/lang/String; = "msisdn"

.field public static final EXTRA_SMS_CODE:Ljava/lang/String; = "sms_code"

.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private mCallback:Landroid/os/Message;

.field private mMsisdn:Ljava/lang/String;

.field private mSIT:Ljava/lang/String;

.field private mSmsCode:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 20
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGAddHuntGroup;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGAddHuntGroup;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;Landroid/os/Message;)V
    .locals 2
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "baseFlowImpl"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;
    .param p4, "nsdsDatabaseHelper"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .param p5, "callback"    # Landroid/os/Message;

    .line 35
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;)V

    .line 36
    iput-object p5, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGAddHuntGroup;->mCallback:Landroid/os/Message;

    .line 37
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGAddHuntGroup;->LOG_TAG:Ljava/lang/String;

    const-string v1, "created."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 38
    return-void
.end method

.method private buildRequest()Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;
    .locals 3

    .line 135
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGAddHuntGroup;->LOG_TAG:Ljava/lang/String;

    const-string v1, "buildRequest()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 136
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupRequest;

    invoke-direct {v0}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupRequest;-><init>()V

    .line 137
    .local v0, "addHuntGroupRequest":Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupRequest;
    iget-wide v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGAddHuntGroup;->mLineId:J

    iput-wide v1, v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupRequest;->mLineId:J

    .line 138
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGAddHuntGroup;->mMsisdn:Ljava/lang/String;

    iput-object v1, v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupRequest;->msisdn:Ljava/lang/String;

    .line 139
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGAddHuntGroup;->mSIT:Ljava/lang/String;

    iput-object v1, v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupRequest;->mSIT:Ljava/lang/String;

    .line 140
    const-string v1, "addToHuntGroup"

    iput-object v1, v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupRequest;->method:Ljava/lang/String;

    .line 141
    return-object v0
.end method

.method private executeAddHuntGroupRequest()V
    .locals 5

    .line 106
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGAddHuntGroup;->buildRequest()Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;

    move-result-object v0

    .line 107
    .local v0, "addHuntGroupReqest":Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGAddHuntGroup;->mSmsCode:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 108
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGAddHuntGroup;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "show user input dialog to enter SMS code received!!!"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 109
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGAddHuntGroup;->launchSMSCodeDialog()V

    goto :goto_0

    .line 111
    :cond_0
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGAddHuntGroup;->buildJSONFromRequest(Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;)Ljava/lang/String;

    move-result-object v1

    .line 112
    .local v1, "postBody":Ljava/lang/String;
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGAddHuntGroup;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "addHuntGroup request:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 113
    const/4 v2, 0x6

    .line 114
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGAddHuntGroup;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    .line 113
    invoke-virtual {p0, v0, v1, v2}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGAddHuntGroup;->executeRequest(Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;Ljava/lang/String;Landroid/os/Message;)V

    .line 116
    .end local v1    # "postBody":Ljava/lang/String;
    :goto_0
    return-void
.end method

.method private launchSMSCodeDialog()V
    .locals 3

    .line 124
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 125
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.sec.jansky.show_sms_dialog"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 126
    const-string v1, "action_name"

    const-string v2, "addHuntGroup"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 127
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 128
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGAddHuntGroup;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 129
    return-void
.end method

.method private reportResult(Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupResponse;)V
    .locals 1
    .param p1, "huntGroupResponse"    # Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupResponse;

    .line 84
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGAddHuntGroup;->mCallback:Landroid/os/Message;

    if-eqz v0, :cond_0

    .line 85
    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 86
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 88
    :cond_0
    return-void
.end method


# virtual methods
.method public addHuntGroup(JLjava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "lineId"    # J
    .param p3, "msisdn"    # Ljava/lang/String;
    .param p4, "smsCode"    # Ljava/lang/String;

    .line 91
    iput-wide p1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGAddHuntGroup;->mLineId:J

    .line 92
    iput-object p3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGAddHuntGroup;->mMsisdn:Ljava/lang/String;

    .line 93
    iput-object p4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGAddHuntGroup;->mSmsCode:Ljava/lang/String;

    .line 94
    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGAddHuntGroup;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGAddHuntGroup;->sendMessage(Landroid/os/Message;)Z

    .line 95
    return-void
.end method

.method public addHuntGroup(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "lineId"    # J
    .param p3, "msisdn"    # Ljava/lang/String;
    .param p4, "smsCode"    # Ljava/lang/String;
    .param p5, "sit"    # Ljava/lang/String;

    .line 98
    iput-wide p1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGAddHuntGroup;->mLineId:J

    .line 99
    iput-object p3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGAddHuntGroup;->mMsisdn:Ljava/lang/String;

    .line 100
    iput-object p4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGAddHuntGroup;->mSmsCode:Ljava/lang/String;

    .line 101
    iput-object p5, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGAddHuntGroup;->mSIT:Ljava/lang/String;

    .line 102
    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGAddHuntGroup;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGAddHuntGroup;->sendMessage(Landroid/os/Message;)Z

    .line 103
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 5
    .param p1, "msg"    # Landroid/os/Message;

    .line 42
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGAddHuntGroup;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleMessage: evt "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 44
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x0

    const/4 v2, 0x5

    if-eq v0, v2, :cond_4

    const/4 v3, 0x6

    if-eq v0, v3, :cond_0

    .line 78
    invoke-super {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->handleMessage(Landroid/os/Message;)V

    goto/16 :goto_0

    .line 55
    :cond_0
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupResponse;

    .line 56
    .local v0, "huntGroupResponse":Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupResponse;
    if-eqz v0, :cond_3

    .line 57
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGAddHuntGroup;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "add hunt group resposne: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupResponse;->responseCode:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 58
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGAddHuntGroup;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Location Uri:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupResponse;->huntGroupUri:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 61
    iget v1, v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupResponse;->responseCode:I

    const/16 v3, 0x19c

    if-ne v1, v3, :cond_1

    .line 62
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGAddHuntGroup;->LOG_TAG:Ljava/lang/String;

    const-string v2, "add received SMS code in authorization header"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 65
    :cond_1
    iget v1, v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupResponse;->responseCode:I

    const/16 v3, 0x191

    if-ne v1, v3, :cond_2

    .line 66
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGAddHuntGroup;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGAddHuntGroup;->mPendingRequestMsg:Landroid/os/Message;

    .line 67
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGAddHuntGroup;->mMsisdn:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGAddHuntGroup;->retryForAuthorizationFailed(Ljava/lang/String;)V

    goto :goto_0

    .line 69
    :cond_2
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGAddHuntGroup;->reportResult(Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupResponse;)V

    goto :goto_0

    .line 72
    :cond_3
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGAddHuntGroup;->LOG_TAG:Ljava/lang/String;

    const-string v3, "AddHuntGroupResponse is NULL!!!"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 73
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGAddHuntGroup;->reportResult(Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupResponse;)V

    .line 76
    goto :goto_0

    .line 46
    .end local v0    # "huntGroupResponse":Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupResponse;
    :cond_4
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 47
    .local v0, "arg1":I
    const/16 v2, 0xa

    if-ne v2, v0, :cond_5

    .line 48
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGAddHuntGroup;->LOG_TAG:Ljava/lang/String;

    const-string v3, "Retrieve new SIT failed. report back to caller"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 49
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGAddHuntGroup;->reportResult(Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupResponse;)V

    goto :goto_0

    .line 51
    :cond_5
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGAddHuntGroup;->executeAddHuntGroupRequest()V

    .line 53
    nop

    .line 81
    .end local v0    # "arg1":I
    :goto_0
    return-void
.end method
