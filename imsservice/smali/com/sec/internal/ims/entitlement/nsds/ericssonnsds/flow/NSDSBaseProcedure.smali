.class public abstract Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;
.super Landroid/os/Handler;
.source "NSDSBaseProcedure.java"


# static fields
.field protected static final BASE_OP_MAX_RETRY:I = 0x4

.field public static final EXEC_ENTITLEMENT_OP_WITH_CHALLENGE:I = 0x2

.field private static final LOG_TAG:Ljava/lang/String;

.field public static final RESPONSE_ACTIVATE_SIM_DEVICE:I = 0x67

.field public static final RESPONSE_ACTIVATE_VOWIFI:I = 0x69

.field public static final RESPONSE_CHANGE_ACTIVATION:I = 0x6c

.field public static final RESPONSE_CHECK_LOC_AND_TC:I = 0x68

.field public static final RESPONSE_DEACTIVATE_DEVICE:I = 0x6f

.field public static final RESPONSE_DEACTIVATE_SERVICE:I = 0x6b

.field public static final RESPONSE_ENTITLMENT_CHECK:I = 0x65

.field public static final RESPONSE_GET_SIT:I = 0x6a

.field public static final RESPONSE_RECEIVED:I = 0x1

.field public static final RESPONSE_REFRESH_DEVICE_INFO:I = 0x6e

.field public static final RESPONSE_REGISTER_PUSH_TOKEN:I = 0x70

.field public static final RESPONSE_REMOVE_PUSH_TOKEN:I = 0x71

.field public static final RESPONSE_RETRIEVE_AKA_TOKEN:I = 0x76

.field public static final RESPONSE_RETRIEVE_AVAILABLE_MSISDN:I = 0x74

.field public static final RESPONSE_RETRIEVE_DEVICE_CONFIG:I = 0x66

.field public static final RESPONSE_UPDATE_ACCESS_STEERING:I = 0x75

.field public static final RESPONSE_UPDATE_DEVICE_CONFIG:I = 0x6d

.field public static final RESPONSE_UPDATE_DEVICE_NAME:I = 0x73

.field public static final RESPONSE_UPDATE_LINE_NAME:I = 0x72


# instance fields
.field protected mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

.field protected mContext:Landroid/content/Context;

.field protected mImeiForUA:Ljava/lang/String;

.field protected mIncludeAuthorizationHeader:Z

.field protected mMessenger:Landroid/os/Messenger;

.field protected mRetryCount:I

.field protected mRetryInterval:J

.field protected mUserAgent:Ljava/lang/String;

.field protected mVersion:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 35
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Landroid/os/Messenger;Ljava/lang/String;)V
    .locals 2
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "baseFlowImpl"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;
    .param p4, "messenger"    # Landroid/os/Messenger;
    .param p5, "version"    # Ljava/lang/String;

    .line 90
    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 69
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->mRetryCount:I

    .line 70
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->mRetryInterval:J

    .line 91
    iput-object p2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->mContext:Landroid/content/Context;

    .line 92
    iput-object p3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    .line 93
    iput-object p4, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->mMessenger:Landroid/os/Messenger;

    .line 94
    iput-object p5, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->mVersion:Ljava/lang/String;

    .line 95
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->mUserAgent:Ljava/lang/String;

    .line 96
    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->mImeiForUA:Ljava/lang/String;

    .line 97
    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Landroid/os/Messenger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "baseFlowImpl"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;
    .param p4, "messenger"    # Landroid/os/Messenger;
    .param p5, "version"    # Ljava/lang/String;
    .param p6, "userAgent"    # Ljava/lang/String;
    .param p7, "imei"    # Ljava/lang/String;

    .line 101
    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 69
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->mRetryCount:I

    .line 70
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->mRetryInterval:J

    .line 102
    iput-object p2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->mContext:Landroid/content/Context;

    .line 103
    iput-object p3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    .line 104
    iput-object p4, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->mMessenger:Landroid/os/Messenger;

    .line 105
    iput-object p5, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->mVersion:Ljava/lang/String;

    .line 106
    iput-object p6, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->mUserAgent:Ljava/lang/String;

    .line 107
    iput-object p7, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->mImeiForUA:Ljava/lang/String;

    .line 108
    return-void
.end method

.method private reportResult(Landroid/os/Bundle;)V
    .locals 3
    .param p1, "bundleNSDSResponses"    # Landroid/os/Bundle;

    .line 167
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->mMessenger:Landroid/os/Messenger;

    if-eqz v0, :cond_0

    .line 168
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->getResponseMessage()Landroid/os/Message;

    move-result-object v0

    .line 169
    .local v0, "responseMessage":Landroid/os/Message;
    invoke-virtual {v0, p1}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 170
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->mMessenger:Landroid/os/Messenger;

    invoke-virtual {v1, v0}, Landroid/os/Messenger;->send(Landroid/os/Message;)V

    .line 171
    .end local v0    # "responseMessage":Landroid/os/Message;
    goto :goto_0

    .line 172
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->LOG_TAG:Ljava/lang/String;

    const-string v1, "mMessenger is null:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 176
    :goto_0
    goto :goto_1

    .line 174
    :catch_0
    move-exception v0

    .line 175
    .local v0, "re":Landroid/os/RemoteException;
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Could not send response to the caller"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 177
    .end local v0    # "re":Landroid/os/RemoteException;
    :goto_1
    return-void
.end method


# virtual methods
.method public abstract buildRequests(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSCommonParameters;)[Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSRequest;
.end method

.method protected abstract executeOperationWithChallenge()V
.end method

.method protected getImeiForUA()Ljava/lang/String;
    .locals 1

    .line 248
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->mImeiForUA:Ljava/lang/String;

    return-object v0
.end method

.method protected getMnoVSimStrategy()Lcom/sec/internal/ims/entitlement/nsds/strategy/IMnoNsdsStrategy;
    .locals 2

    .line 252
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v0

    .line 253
    .local v0, "slotId":I
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->mContext:Landroid/content/Context;

    .line 254
    invoke-static {v1, v0}, Lcom/sec/internal/ims/entitlement/nsds/strategy/MnoNsdsStrategyCreator;->getInstance(Landroid/content/Context;I)Lcom/sec/internal/ims/entitlement/nsds/strategy/MnoNsdsStrategyCreator;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/strategy/MnoNsdsStrategyCreator;->getMnoStrategy()Lcom/sec/internal/ims/entitlement/nsds/strategy/IMnoNsdsStrategy;

    move-result-object v1

    .line 255
    .local v1, "mnoStrategy":Lcom/sec/internal/ims/entitlement/nsds/strategy/IMnoNsdsStrategy;
    return-object v1
.end method

.method protected getResponse3gppAuthenticatoin(Landroid/os/Bundle;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication;
    .locals 2
    .param p1, "bundleNSDSResponses"    # Landroid/os/Bundle;

    .line 123
    const/4 v0, 0x0

    .line 124
    .local v0, "response3gppAuthentication":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication;
    if-eqz p1, :cond_0

    .line 125
    const-string v1, "3gppAuthentication"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    move-object v0, v1

    check-cast v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication;

    .line 127
    :cond_0
    return-object v0
.end method

.method protected abstract getResponseMessage()Landroid/os/Message;
.end method

.method protected getUserAgent()Ljava/lang/String;
    .locals 1

    .line 244
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->mUserAgent:Ljava/lang/String;

    return-object v0
.end method

.method protected getVersionInfo()Ljava/lang/String;
    .locals 1

    .line 240
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->mVersion:Ljava/lang/String;

    return-object v0
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 6
    .param p1, "msg"    # Landroid/os/Message;

    .line 132
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    .line 155
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown flow request: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 134
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->executeOperationWithChallenge()V

    .line 135
    goto :goto_2

    .line 137
    :cond_1
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->getResponse3gppAuthenticatoin(Landroid/os/Bundle;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->isResponseAkaChallenge(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 138
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    .line 139
    .local v0, "bundle":Landroid/os/Bundle;
    const-string v2, "REQUEST_MESSAGE"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Landroid/os/Message;

    .line 140
    .local v2, "requestMessage":Landroid/os/Message;
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->getResponse3gppAuthenticatoin(Landroid/os/Bundle;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication;

    move-result-object v3

    .line 141
    .local v3, "response3gppAuthentication":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication;
    if-eqz v2, :cond_2

    iget v4, v2, Landroid/os/Message;->arg1:I

    if-ne v4, v1, :cond_2

    move v4, v1

    goto :goto_0

    :cond_2
    const/4 v4, 0x0

    .line 142
    .local v4, "shouldIgnoreChallenge":Z
    :goto_0
    iget-object v5, v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication;->akaChallenge:Ljava/lang/String;

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    xor-int/2addr v1, v5

    .line 143
    .local v1, "hasAkaChallenge":Z
    if-eqz v2, :cond_3

    if-nez v4, :cond_3

    if-eqz v1, :cond_3

    .line 144
    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v5, v2, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->resubmitWithChallenge(Landroid/os/Message;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication;)V

    goto :goto_1

    .line 146
    :cond_3
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->reportResult(Landroid/os/Bundle;)V

    .line 148
    .end local v0    # "bundle":Landroid/os/Bundle;
    .end local v1    # "hasAkaChallenge":Z
    .end local v2    # "requestMessage":Landroid/os/Message;
    .end local v3    # "response3gppAuthentication":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication;
    .end local v4    # "shouldIgnoreChallenge":Z
    :goto_1
    goto :goto_2

    .line 149
    :cond_4
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->processResponse(Landroid/os/Bundle;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 150
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->reportResult(Landroid/os/Bundle;)V

    .line 157
    :cond_5
    :goto_2
    return-void
.end method

.method public isResponseAkaChallenge(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication;)Z
    .locals 2
    .param p1, "response3GppAuthentication"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication;

    .line 117
    if-eqz p1, :cond_0

    iget v0, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication;->responseCode:I

    const/16 v1, 0x3eb

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected isServerErrror(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;)Z
    .locals 2
    .param p1, "nsdsResponse"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;

    .line 236
    if-eqz p1, :cond_0

    iget v0, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;->responseCode:I

    const/16 v1, 0x457

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected abstract processResponse(Landroid/os/Bundle;)Z
.end method

.method protected retryForServerError(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;)Z
    .locals 4
    .param p1, "nsdsResponse"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;

    .line 186
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "retryForServerError:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->mRetryCount:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 187
    if-eqz p1, :cond_0

    iget v0, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;->responseCode:I

    const/16 v1, 0x457

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->mRetryCount:I

    const/4 v1, 0x4

    if-ge v0, v1, :cond_0

    .line 190
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Failed with server errror. Retrying count:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->mRetryCount:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 191
    iget v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->mRetryCount:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->mRetryCount:I

    .line 192
    const/4 v0, 0x2

    iget-wide v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->mRetryInterval:J

    invoke-virtual {p0, v0, v2, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->sendEmptyMessageDelayed(IJ)Z

    .line 193
    return v1

    .line 197
    :cond_0
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->mRetryCount:I

    .line 198
    return v0
.end method

.method protected retryForServerError([Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;)Z
    .locals 6
    .param p1, "nsdsResponses"    # [Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;

    .line 208
    const/4 v0, 0x0

    .line 209
    .local v0, "serverError":Z
    array-length v1, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, p1, v3

    .line 210
    .local v4, "nsdsResponse":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;
    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->isServerErrror(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 211
    const/4 v0, 0x1

    .line 212
    goto :goto_1

    .line 209
    .end local v4    # "nsdsResponse":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 215
    :cond_1
    :goto_1
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->getMnoVSimStrategy()Lcom/sec/internal/ims/entitlement/nsds/strategy/IMnoNsdsStrategy;

    move-result-object v1

    .line 216
    .local v1, "mnoStrategy":Lcom/sec/internal/ims/entitlement/nsds/strategy/IMnoNsdsStrategy;
    if-eqz v0, :cond_2

    if-eqz v1, :cond_2

    iget v3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->mRetryCount:I

    .line 217
    invoke-interface {v1}, Lcom/sec/internal/ims/entitlement/nsds/strategy/IMnoNsdsStrategy;->getBaseOperationMaxRetry()I

    move-result v4

    if-ge v3, v4, :cond_2

    .line 218
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Failed with server errror. Retrying count:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->mRetryCount:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 219
    iget v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->mRetryCount:I

    const/4 v3, 0x1

    add-int/2addr v2, v3

    iput v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->mRetryCount:I

    .line 220
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->executeOperationWithChallenge()V

    .line 221
    return v3

    .line 225
    :cond_2
    iput v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->mRetryCount:I

    .line 226
    return v2
.end method

.method public abstract shouldIncludeAuthHeader()Z
.end method
