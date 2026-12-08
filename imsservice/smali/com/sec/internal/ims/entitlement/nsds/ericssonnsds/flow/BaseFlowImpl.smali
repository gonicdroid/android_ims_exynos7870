.class public Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;
.super Landroid/os/Handler;
.source "BaseFlowImpl.java"


# static fields
.field public static final ACTIVATE_SIM_DEVICE:I = 0x20

.field public static final ACTIVATE_VOWIFI:I = 0x22

.field public static final AKA_TOKEN_PRESENT:I = 0x1

.field private static final AKA_TOKEN_RECEIVED:I = 0x5

.field private static final CHALLENGE_CALCULATED:I = 0x2

.field public static final CHANGE_ACTIVATION:I = 0x25

.field public static final CHECK_LOC_AND_TC:I = 0x21

.field public static final DEACTIVATE_DEVICE:I = 0x28

.field public static final DEACTIVATE_SERVICE:I = 0x24

.field public static final ENTITLMENT_CHECK:I = 0x1e

.field private static final EVENT_SIM_AUTH_RESPONSE:I = 0x4

.field public static final GET_SIT:I = 0x23

.field private static final INITIAL_3GPP_AUTH_RESPONSE:I = 0x1

.field private static final KEY_AKA_TOKEN:Ljava/lang/String; = "AKA_TOKEN"

.field private static final KEY_IMSI_EAP:Ljava/lang/String; = "IMSI_EAP"

.field public static final KEY_REQUEST_MESSAGE:Ljava/lang/String; = "REQUEST_MESSAGE"

.field private static final LOG_TAG:Ljava/lang/String;

.field public static final MANAGE_STEERING:I = 0x2e

.field public static final REFRESH_DEVICE_INFO:I = 0x27

.field public static final REGISTER_PUSH_TOKEN:I = 0x29

.field public static final REMOVE_PUSH_TOKEN:I = 0x2a

.field private static final RESPONSE_RECEIVED:I = 0x3

.field public static final RETRIEVE_AKA_TOKEN:I = 0x2f

.field public static final RETRIEVE_AVAILABLE_MSISDN:I = 0x2d

.field public static final RETRIEVE_DEVICE_CONFIG:I = 0x1f

.field public static final UPDATE_DEVICE_CONFIG:I = 0x26

.field public static final UPDATE_DEVICE_NAME:I = 0x2c

.field public static final UPDATE_LINE_NAME:I = 0x2b


# instance fields
.field private mAkaToken:Ljava/lang/String;

.field private mContext:Landroid/content/Context;

.field private mDeferredMessages:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/os/Message;",
            ">;"
        }
    .end annotation
.end field

.field private mDeviceId:Ljava/lang/String;

.field private mNSDSClient:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSClient;

.field private mSimAuthType:Ljava/lang/String;

.field private mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 34
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/imsservice/SimManager;)V
    .locals 2
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "simManager"    # Lcom/sec/internal/ims/imsservice/SimManager;

    .line 78
    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 67
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mAkaToken:Ljava/lang/String;

    .line 68
    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mDeviceId:Ljava/lang/String;

    .line 69
    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mSimAuthType:Ljava/lang/String;

    .line 74
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mDeferredMessages:Ljava/util/ArrayList;

    .line 79
    iput-object p2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mContext:Landroid/content/Context;

    .line 80
    iput-object p3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    .line 81
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSClient;

    invoke-direct {v0, p2, p3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSClient;-><init>(Landroid/content/Context;Lcom/sec/internal/ims/imsservice/SimManager;)V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mNSDSClient:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSClient;

    .line 82
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getAkaTokenFromSharedPreference()Ljava/lang/String;

    .line 83
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "created."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    return-void
.end method

.method private calculateChallenge(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication;)V
    .locals 2
    .param p1, "response3gppAuthentication"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication;

    .line 424
    iget-object v0, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication;->akaToken:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mAkaToken:Ljava/lang/String;

    .line 426
    iget-object v0, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication;->akaChallenge:Ljava/lang/String;

    invoke-static {v0}, Lcom/sec/internal/ims/entitlement/util/AKAEapAuthHelper;->decodeChallenge(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 429
    .local v0, "challenge":Ljava/lang/String;
    invoke-static {v0}, Lcom/sec/internal/ims/entitlement/util/AKAEapAuthHelper;->getNonce(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->requestIsimAuthentication(Ljava/lang/String;Ljava/lang/String;)V

    .line 446
    return-void
.end method

.method private clearAkaToken()V
    .locals 2

    .line 338
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "clearAkaToken()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 339
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mAkaToken:Ljava/lang/String;

    .line 341
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->removeAkaToken(Landroid/content/Context;Ljava/lang/String;)V

    .line 342
    return-void
.end method

.method private final deferMessage(Landroid/os/Message;)V
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 208
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "deferMessage msg:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/os/Message;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 210
    invoke-static {p1}, Landroid/os/Message;->obtain(Landroid/os/Message;)Landroid/os/Message;

    move-result-object v0

    .line 211
    .local v0, "newMsg":Landroid/os/Message;
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mDeferredMessages:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 212
    return-void
.end method

.method private final deferWithZeroIndexMessage(Landroid/os/Message;)V
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 198
    if-nez p1, :cond_0

    .line 199
    return-void

    .line 201
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "deferWithZeroIndexMessage msg:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/os/Message;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 203
    invoke-static {p1}, Landroid/os/Message;->obtain(Landroid/os/Message;)Landroid/os/Message;

    move-result-object v0

    .line 204
    .local v0, "newMsg":Landroid/os/Message;
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mDeferredMessages:Ljava/util/ArrayList;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 205
    return-void
.end method

.method private executeRequest(Landroid/os/Message;Ljava/lang/String;)V
    .locals 17
    .param p1, "msg"    # Landroid/os/Message;
    .param p2, "calculatedChallenge"    # Ljava/lang/String;

    .line 242
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getAkaTokenFromSharedPreference()Ljava/lang/String;

    move-result-object v2

    .line 243
    .local v2, "akaToken":Ljava/lang/String;
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;

    .line 244
    .local v3, "baseProcedure":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;
    new-instance v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSCommonParameters;

    iget-object v5, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mContext:Landroid/content/Context;

    iget-object v6, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    .line 246
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v6

    iget-object v7, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v7

    iget-object v8, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    .line 247
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimOperator()Ljava/lang/String;

    move-result-object v8

    .line 246
    invoke-static {v5, v6, v7, v8}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSHelper;->getImsiEap(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 248
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getEncodedDeviceId()Ljava/lang/String;

    move-result-object v6

    move-object/from16 v7, p2

    invoke-direct {v4, v7, v2, v5, v6}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSCommonParameters;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 244
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->buildRequests(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSCommonParameters;)[Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSRequest;

    move-result-object v4

    .line 250
    .local v4, "arrRequest":[Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSRequest;
    if-nez v4, :cond_0

    .line 251
    sget-object v5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->LOG_TAG:Ljava/lang/String;

    const-string v6, "executeRequest: NSDS Requests is null. reporting failure"

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 252
    const/4 v5, 0x0

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->reportResult(Landroid/os/Message;Landroid/os/Bundle;)V

    .line 253
    return-void

    .line 256
    :cond_0
    invoke-direct/range {p0 .. p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->obtainReponseReceivedMessage(Landroid/os/Message;)Landroid/os/Message;

    move-result-object v5

    .line 257
    .local v5, "responseReceivedMsg":Landroid/os/Message;
    iget-object v8, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mNSDSClient:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSClient;

    .line 258
    invoke-virtual {v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->shouldIncludeAuthHeader()Z

    move-result v11

    invoke-virtual {v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->getVersionInfo()Ljava/lang/String;

    move-result-object v12

    .line 259
    invoke-virtual {v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->getUserAgent()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->getImeiForUA()Ljava/lang/String;

    move-result-object v14

    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v15

    iget-object v6, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    .line 260
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v16

    .line 257
    move-object v9, v4

    move-object v10, v5

    invoke-virtual/range {v8 .. v16}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSClient;->executeRequestCollection([Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSRequest;Landroid/os/Message;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 261
    return-void
.end method

.method private executeRequestWithAkaToken(Landroid/os/Message;Ljava/lang/String;Ljava/lang/String;)V
    .locals 10
    .param p1, "msg"    # Landroid/os/Message;
    .param p2, "imsiEap"    # Ljava/lang/String;
    .param p3, "akaToken"    # Ljava/lang/String;

    .line 264
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;

    .line 265
    .local v0, "baseProcedure":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;
    new-instance v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSCommonParameters;

    .line 266
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getEncodedDeviceId()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-direct {v1, v3, p3, p2, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSCommonParameters;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 265
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->buildRequests(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSCommonParameters;)[Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSRequest;

    move-result-object v1

    .line 268
    .local v1, "arrRequest":[Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSRequest;
    if-nez v1, :cond_0

    .line 269
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->LOG_TAG:Ljava/lang/String;

    const-string v4, "executeRequest: NSDS Requests is null. reporting failure"

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 270
    invoke-virtual {p0, p1, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->reportResult(Landroid/os/Message;Landroid/os/Bundle;)V

    .line 271
    return-void

    .line 274
    :cond_0
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->obtainReponseReceivedMessage(Landroid/os/Message;)Landroid/os/Message;

    move-result-object v2

    .line 275
    .local v2, "responseReceivedMsg":Landroid/os/Message;
    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mNSDSClient:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSClient;

    invoke-virtual {v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->getVersionInfo()Ljava/lang/String;

    move-result-object v7

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    .line 276
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v8

    iget-object v9, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mDeviceId:Ljava/lang/String;

    .line 275
    move-object v5, v1

    move-object v6, v2

    invoke-virtual/range {v4 .. v9}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSClient;->executeRequestCollection([Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSRequest;Landroid/os/Message;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 277
    return-void
.end method

.method private getAkaTokenFromSharedPreference()Ljava/lang/String;
    .locals 3

    .line 189
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mContext:Landroid/content/Context;

    const-string v1, "ericsson.nsds"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->getSharedPref(Landroid/content/Context;Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 191
    .local v0, "pref":Landroid/content/SharedPreferences;
    if-eqz v0, :cond_0

    .line 192
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mAkaToken:Ljava/lang/String;

    .line 194
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mAkaToken:Ljava/lang/String;

    return-object v1
.end method

.method private isResponseAkaChallenge(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication;)Z
    .locals 2
    .param p1, "response3GppAuthentication"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication;

    .line 525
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

.method private moveDeferredMessageAtFrontOfQueue()V
    .locals 5

    .line 224
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mDeferredMessages:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 225
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mDeferredMessages:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Message;

    .line 226
    .local v1, "curMsg":Landroid/os/Message;
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "moveDeferredMessageAtFrontOfQueue; what="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v1, Landroid/os/Message;->what:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 227
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->sendMessageAtFrontOfQueue(Landroid/os/Message;)Z

    .line 224
    .end local v1    # "curMsg":Landroid/os/Message;
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 229
    .end local v0    # "i":I
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mDeferredMessages:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 230
    return-void
.end method

.method private obtainReponseReceivedMessage(Landroid/os/Message;)Landroid/os/Message;
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 281
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 282
    .local v0, "requestBundle":Landroid/os/Bundle;
    invoke-static {p1}, Landroid/os/Message;->obtain(Landroid/os/Message;)Landroid/os/Message;

    move-result-object v1

    const-string v2, "REQUEST_MESSAGE"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 283
    const/4 v1, 0x3

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    .line 284
    .local v1, "parsedResponseMessage":Landroid/os/Message;
    invoke-virtual {v1, v0}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 285
    return-object v1
.end method

.method private processBaseRequest(Landroid/os/Message;)V
    .locals 1
    .param p1, "msg"    # Landroid/os/Message;

    .line 148
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getAkaTokenFromSharedPreference()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    .line 149
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mDeferredMessages:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 150
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->deferWithZeroIndexMessage(Landroid/os/Message;)V

    .line 151
    invoke-static {p1}, Landroid/os/Message;->obtain(Landroid/os/Message;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->requestInitial3gppAuthentication(Landroid/os/Message;)V

    goto :goto_0

    .line 153
    :cond_0
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->deferMessage(Landroid/os/Message;)V

    goto :goto_0

    .line 156
    :cond_1
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->executeRequest(Landroid/os/Message;Ljava/lang/String;)V

    .line 158
    :goto_0
    return-void
.end method

.method private processSimAuthResponse(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5
    .param p1, "akaChallenge"    # Ljava/lang/String;
    .param p2, "isimResponse"    # Ljava/lang/String;

    .line 449
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "processSimAuthResponse..."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 450
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v1

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    .line 451
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimOperator()Ljava/lang/String;

    move-result-object v3

    .line 450
    invoke-static {v0, v1, v2, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSHelper;->getImsiEap(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 452
    .local v0, "imsiEap":Ljava/lang/String;
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 453
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "process3gppAuthResponse: failed to get SIM info"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 455
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->report3gppAuthError(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication;)V

    .line 456
    return-void

    .line 458
    :cond_0
    invoke-static {p1, p2, v0}, Lcom/sec/internal/ims/entitlement/util/AKAEapAuthHelper;->generateChallengeResponse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 459
    .local v2, "challengeResponse":Ljava/lang/String;
    if-nez v2, :cond_1

    .line 460
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v4, "process3gppAuthResponse: failed to generate challenge response"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 464
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->report3gppAuthError(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication;)V

    .line 465
    return-void

    .line 468
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "process3gppAuthResponse: challenge response "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 471
    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    .line 472
    .local v1, "messageProcessCalculatedChallenge":Landroid/os/Message;
    iput-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 473
    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    .line 474
    return-void
.end method

.method private report3gppAuthError(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication;)V
    .locals 2
    .param p1, "reponse3gppAuthentication"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication;

    .line 483
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 484
    .local v0, "bundleNSDSResponses":Landroid/os/Bundle;
    if-eqz p1, :cond_0

    .line 485
    const-string v1, "3gppAuthentication"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 488
    :cond_0
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->reportResultForDeferredMessages(Landroid/os/Bundle;)V

    .line 489
    return-void
.end method

.method private reportResultForDeferredMessages(Landroid/os/Bundle;)V
    .locals 2
    .param p1, "bundleNSDSResponses"    # Landroid/os/Bundle;

    .line 233
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "3gpp auth failed. reportResultForDeferredMessages: "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 234
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mDeferredMessages:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 235
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mDeferredMessages:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Message;

    .line 236
    .local v1, "curMsg":Landroid/os/Message;
    invoke-virtual {p0, v1, p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->reportResult(Landroid/os/Message;Landroid/os/Bundle;)V

    .line 234
    .end local v1    # "curMsg":Landroid/os/Message;
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 238
    .end local v0    # "i":I
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mDeferredMessages:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 239
    return-void
.end method

.method private requestIsimAuthentication(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4
    .param p1, "nonce"    # Ljava/lang/String;
    .param p2, "akaChallenge"    # Ljava/lang/String;

    .line 401
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "requestIsimAuthentication"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 402
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 403
    .local v0, "msg":Landroid/os/Message;
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 404
    .local v1, "dataMap":Landroid/os/Bundle;
    const-string v2, "AKA_CHALLENGE"

    invoke-virtual {v1, v2, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 405
    invoke-virtual {v0, v1}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 406
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mSimAuthType:Ljava/lang/String;

    if-eqz v2, :cond_0

    const-string/jumbo v3, "usim"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 407
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    const/4 v3, 0x2

    invoke-virtual {v2, p1, v3, v0}, Lcom/sec/internal/ims/imsservice/SimManager;->requestIsimAuthentication(Ljava/lang/String;ILandroid/os/Message;)V

    goto :goto_0

    .line 408
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mSimAuthType:Ljava/lang/String;

    if-eqz v2, :cond_1

    const-string v3, "isim"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 409
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    const/4 v3, 0x5

    invoke-virtual {v2, p1, v3, v0}, Lcom/sec/internal/ims/imsservice/SimManager;->requestIsimAuthentication(Ljava/lang/String;ILandroid/os/Message;)V

    goto :goto_0

    .line 411
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    invoke-virtual {v2, p1, v0}, Lcom/sec/internal/ims/imsservice/SimManager;->requestIsimAuthentication(Ljava/lang/String;Landroid/os/Message;)V

    .line 413
    :goto_0
    return-void
.end method


# virtual methods
.method public getDeviceId()Ljava/lang/String;
    .locals 2

    .line 384
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mDeviceId:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 385
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/entitlement/util/DeviceIdHelper;->getDeviceId(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mDeviceId:Ljava/lang/String;

    .line 387
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mDeviceId:Ljava/lang/String;

    return-object v0
.end method

.method public getEncodedDeviceId()Ljava/lang/String;
    .locals 1

    .line 391
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/entitlement/util/DeviceIdHelper;->getEncodedDeviceId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getNSDSClient()Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSClient;
    .locals 1

    .line 87
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mNSDSClient:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSClient;

    return-object v0
.end method

.method public getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;
    .locals 1

    .line 91
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    return-object v0
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 5
    .param p1, "msg"    # Landroid/os/Message;

    .line 100
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 101
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleMessage: evt "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 102
    iget v0, p1, Landroid/os/Message;->arg1:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    .line 103
    .local v0, "isAkaTokenPresent":Z
    :goto_0
    iget v3, p1, Landroid/os/Message;->what:I

    if-eq v3, v2, :cond_7

    const/4 v2, 0x2

    if-eq v3, v2, :cond_5

    const/4 v1, 0x3

    if-eq v3, v1, :cond_4

    const/4 v1, 0x4

    if-eq v3, v1, :cond_3

    const/4 v1, 0x5

    if-eq v3, v1, :cond_2

    .line 135
    if-nez v0, :cond_1

    .line 136
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->processBaseRequest(Landroid/os/Message;)V

    goto/16 :goto_1

    .line 138
    :cond_1
    nop

    .line 139
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "IMSI_EAP"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 140
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v2

    const-string v3, "AKA_TOKEN"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 138
    invoke-direct {p0, p1, v1, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->executeRequestWithAkaToken(Landroid/os/Message;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 129
    :cond_2
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->moveDeferredMessageAtFrontOfQueue()V

    .line 130
    goto :goto_1

    .line 115
    :cond_3
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    .line 116
    .local v1, "dataMap":Landroid/os/Bundle;
    const-string v2, "AKA_CHALLENGE"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 117
    .local v2, "akaChallenge":Ljava/lang/String;
    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    .line 118
    .local v3, "isimResponse":Ljava/lang/String;
    invoke-direct {p0, v2, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->processSimAuthResponse(Ljava/lang/String;Ljava/lang/String;)V

    .line 119
    goto :goto_1

    .line 132
    .end local v1    # "dataMap":Landroid/os/Bundle;
    .end local v2    # "akaChallenge":Ljava/lang/String;
    .end local v3    # "isimResponse":Ljava/lang/String;
    :cond_4
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->onResponseReceived(Landroid/os/Message;)V

    .line 133
    goto :goto_1

    .line 121
    :cond_5
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mDeferredMessages:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_6

    .line 122
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mDeferredMessages:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Message;

    .line 123
    .local v1, "challengedMessage":Landroid/os/Message;
    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-direct {p0, v1, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->executeRequest(Landroid/os/Message;Ljava/lang/String;)V

    .line 124
    .end local v1    # "challengedMessage":Landroid/os/Message;
    goto :goto_1

    .line 125
    :cond_6
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->LOG_TAG:Ljava/lang/String;

    const-string v2, "!!!!Deferred messages should not be empty here.!!!. It will recover with initial3gppAuth"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 127
    goto :goto_1

    .line 105
    :cond_7
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    .line 106
    .local v1, "bundle":Landroid/os/Bundle;
    const-string v2, "3gppAuthentication"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication;

    .line 107
    .local v2, "response3gppAuthentication":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication;
    invoke-direct {p0, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->isResponseAkaChallenge(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication;)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 108
    invoke-direct {p0, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->calculateChallenge(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication;)V

    goto :goto_1

    .line 110
    :cond_8
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v4, "responseCollection is null"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 111
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->reportResultForDeferredMessages(Landroid/os/Bundle;)V

    .line 113
    nop

    .line 145
    .end local v1    # "bundle":Landroid/os/Bundle;
    .end local v2    # "response3gppAuthentication":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication;
    :goto_1
    return-void
.end method

.method protected isAuthenticationSuccessful(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication;)Z
    .locals 2
    .param p1, "response3GppAuthentication"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication;

    .line 519
    if-eqz p1, :cond_0

    iget v0, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication;->responseCode:I

    const/16 v1, 0x3e8

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected onResponseReceived(Landroid/os/Message;)V
    .locals 7
    .param p1, "msg"    # Landroid/os/Message;

    .line 301
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    .line 302
    .local v0, "bundle":Landroid/os/Bundle;
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Response received : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/os/Bundle;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_0
    const-string v3, "null"

    :goto_0
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 303
    const/4 v1, 0x0

    .line 304
    .local v1, "response3gppAuthentication":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication;
    const/4 v2, 0x0

    .line 305
    .local v2, "requestMessage":Landroid/os/Message;
    if-eqz v0, :cond_1

    .line 306
    const-string v3, "3gppAuthentication"

    invoke-virtual {v0, v3}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v3

    move-object v1, v3

    check-cast v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication;

    .line 307
    const-string v3, "REQUEST_MESSAGE"

    invoke-virtual {v0, v3}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v3

    move-object v2, v3

    check-cast v2, Landroid/os/Message;

    .line 315
    :cond_1
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->isAuthenticationSuccessful(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication;)Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication;->akaToken:Ljava/lang/String;

    if-eqz v3, :cond_2

    .line 317
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onResponseReceived: akaToken:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication;->akaToken:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 318
    iget-object v3, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication;->akaToken:Ljava/lang/String;

    iput-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mAkaToken:Ljava/lang/String;

    .line 319
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mAkaToken:Ljava/lang/String;

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->updateAkaTokenInSharedPref(Ljava/lang/String;)V

    .line 321
    const/4 v3, 0x5

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->sendEmptyMessage(I)Z

    goto :goto_2

    .line 322
    :cond_2
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->isResponseAkaChallenge(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 323
    iget v3, v2, Landroid/os/Message;->arg1:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_3

    goto :goto_1

    :cond_3
    const/4 v4, 0x0

    :goto_1
    move v3, v4

    .line 324
    .local v3, "shouldIgnoreChallenge":Z
    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "response is akaChallenge. shouldIgnoreChallenge:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 325
    if-nez v3, :cond_4

    .line 326
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->clearAkaToken()V

    .line 334
    .end local v3    # "shouldIgnoreChallenge":Z
    :cond_4
    :goto_2
    invoke-virtual {p0, v2, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->reportResult(Landroid/os/Message;Landroid/os/Bundle;)V

    .line 335
    return-void
.end method

.method public performOperation(ILcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;Landroid/os/Messenger;)V
    .locals 1
    .param p1, "operation"    # I
    .param p2, "responseValidator"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;
    .param p3, "messenger"    # Landroid/os/Messenger;

    .line 173
    invoke-virtual {p0, p1, p2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 174
    .local v0, "message":Landroid/os/Message;
    iput-object p3, v0, Landroid/os/Message;->replyTo:Landroid/os/Messenger;

    .line 175
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->sendMessage(Landroid/os/Message;)Z

    .line 176
    return-void
.end method

.method public performOperationWithAkaToken(ILjava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;Landroid/os/Messenger;)V
    .locals 3
    .param p1, "operation"    # I
    .param p2, "imsiEap"    # Ljava/lang/String;
    .param p3, "akaToken"    # Ljava/lang/String;
    .param p4, "responseValidator"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;
    .param p5, "messenger"    # Landroid/os/Messenger;

    .line 162
    invoke-virtual {p0, p1, p4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 163
    .local v0, "message":Landroid/os/Message;
    const/4 v1, 0x1

    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 164
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 165
    .local v1, "bundle":Landroid/os/Bundle;
    const-string v2, "IMSI_EAP"

    invoke-virtual {v1, v2, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 166
    const-string v2, "AKA_TOKEN"

    invoke-virtual {v1, v2, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 167
    invoke-virtual {v0, v1}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 168
    iput-object p5, v0, Landroid/os/Message;->replyTo:Landroid/os/Messenger;

    .line 169
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->sendMessage(Landroid/os/Message;)Z

    .line 170
    return-void
.end method

.method protected reportResult(Landroid/os/Message;Landroid/os/Bundle;)V
    .locals 3
    .param p1, "requestMessage"    # Landroid/os/Message;
    .param p2, "bundleNSDSResponses"    # Landroid/os/Bundle;

    .line 347
    if-eqz p1, :cond_0

    :try_start_0
    iget-object v0, p1, Landroid/os/Message;->replyTo:Landroid/os/Messenger;

    if-eqz v0, :cond_0

    .line 348
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object v0

    .line 349
    .local v0, "responseMessage":Landroid/os/Message;
    invoke-virtual {v0, p2}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 350
    iget-object v1, p1, Landroid/os/Message;->replyTo:Landroid/os/Messenger;

    invoke-virtual {v1, v0}, Landroid/os/Messenger;->send(Landroid/os/Message;)V

    .line 351
    .end local v0    # "responseMessage":Landroid/os/Message;
    goto :goto_0

    .line 352
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "!!!requestMsg is null or requestMsg.replyTo is null!!!!"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 357
    :goto_0
    goto :goto_1

    .line 355
    :catch_0
    move-exception v0

    .line 356
    .local v0, "re":Landroid/os/RemoteException;
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Could not send the response"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 358
    .end local v0    # "re":Landroid/os/RemoteException;
    :goto_1
    return-void
.end method

.method protected requestInitial3gppAuthentication(Landroid/os/Message;)V
    .locals 10
    .param p1, "msg"    # Landroid/os/Message;

    .line 366
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "requestInitial3gppAuthentication()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 370
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    .line 371
    .local v0, "mMessageIdGenerator":Ljava/util/concurrent/atomic/AtomicInteger;
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;

    .line 372
    .local v1, "baseProcedure":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mNSDSClient:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSClient;

    .line 373
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v3

    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mContext:Landroid/content/Context;

    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    .line 375
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v5

    iget-object v6, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    .line 376
    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimOperator()Ljava/lang/String;

    move-result-object v7

    .line 375
    invoke-static {v4, v5, v6, v7}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSHelper;->getImsiEap(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 377
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getEncodedDeviceId()Ljava/lang/String;

    move-result-object v9

    .line 373
    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v9}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSClient;->buildAuthenticationRequest(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Request3gppAuthentication;

    move-result-object v2

    .line 378
    .local v2, "requestAuthentication":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSRequest;
    const/4 v3, 0x1

    new-array v5, v3, [Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSRequest;

    const/4 v4, 0x0

    aput-object v2, v5, v4

    .line 379
    .local v5, "arrRequest":[Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSRequest;
    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mNSDSClient:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSClient;

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->obtainMessage(I)Landroid/os/Message;

    move-result-object v6

    .line 380
    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;->getVersionInfo()Ljava/lang/String;

    move-result-object v7

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v8

    iget-object v9, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mDeviceId:Ljava/lang/String;

    .line 379
    invoke-virtual/range {v4 .. v9}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSClient;->executeRequestCollection([Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSRequest;Landroid/os/Message;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 381
    return-void
.end method

.method public resubmitWithChallenge(Landroid/os/Message;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication;)V
    .locals 3
    .param p1, "challengedMessage"    # Landroid/os/Message;
    .param p2, "response3gppAuthentication"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication;

    .line 179
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "resubmitWithChallenge:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 180
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mDeferredMessages:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 181
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->deferWithZeroIndexMessage(Landroid/os/Message;)V

    .line 182
    invoke-direct {p0, p2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->calculateChallenge(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication;)V

    goto :goto_0

    .line 184
    :cond_0
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->deferMessage(Landroid/os/Message;)V

    .line 186
    :goto_0
    return-void
.end method

.method public setSimAuthAppType(Ljava/lang/String;)V
    .locals 0
    .param p1, "simAuthAppType"    # Ljava/lang/String;

    .line 95
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mSimAuthType:Ljava/lang/String;

    .line 96
    return-void
.end method

.method protected updateAkaTokenInSharedPref(Ljava/lang/String;)V
    .locals 6
    .param p1, "akaToken"    # Ljava/lang/String;

    .line 498
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mContext:Landroid/content/Context;

    const-string v1, "ericsson.nsds"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->getSharedPref(Landroid/content/Context;Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 500
    .local v0, "pref":Landroid/content/SharedPreferences;
    if-nez v0, :cond_0

    .line 501
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "updateAkaTokenInSharedPref: failed"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 502
    return-void

    .line 504
    :cond_0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 505
    .local v1, "prefEditor":Landroid/content/SharedPreferences$Editor;
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 506
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v2

    .line 507
    .local v2, "isUpdated":Z
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "updateAkaTokenInSharedPref: isSuccess: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, " akaToken:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 509
    return-void
.end method
