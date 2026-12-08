.class public Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;
.super Landroid/os/Handler;
.source "OAuthAuthentication.java"


# static fields
.field private static final DATA_IS_PRESENT:I = 0x1

.field private static final KEY_AUTH_CODE:Ljava/lang/String; = "auth_code"

.field private static final KEY_DEVICE_ID:Ljava/lang/String; = "device_id"

.field private static final KEY_MSISDN_TID_BUNDLE:Ljava/lang/String; = "msisdnTidBundle"

.field private static final KEY_SESSION_COOKIE:Ljava/lang/String; = "SESSION_COOKIE"

.field private static final KEY_USER_AGENT:Ljava/lang/String; = "user_agent"

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final PERFORM_ACCESS_TOKEN_REQUEST:I = 0x0

.field private static final PERFORM_CANCEL_MSISDN_AUTH_REQUEST:I = 0xc

.field private static final PERFORM_GET_DUMMY_TMOID_REQUEST:I = 0x4

.field private static final PERFORM_GET_MSISDN_AUTH_STATUS_REQUEST:I = 0xa

.field private static final PERFORM_IAM_LOGOUT_REQUEST:I = 0x1

.field private static final PERFORM_REAL_TMO_ID_UPDATE_REQUEST:I = 0x8

.field private static final PERFORM_USE_MSISDN_AUTH_REQUEST:I = 0x6

.field private static final PROCESS_ACCESS_TOKEN_RESPONSE:I = 0x2

.field private static final PROCESS_CANCEL_MSISDN_AUTH_RESPONSE:I = 0xd

.field private static final PROCESS_GET_DUMMY_TMOID_RESPONSE:I = 0x5

.field private static final PROCESS_GET_MSISDN_AUTH_STATUS_RESPONSE:I = 0xb

.field private static final PROCESS_IAM_LOGOUT_RESPONSE:I = 0x3

.field private static final PROCESS_REAL_TMO_ID_UPDATE_RESPONSE:I = 0x9

.field private static final PROCESS_USE_MSISDN_AUTH_RESPONSE:I = 0x7


# instance fields
.field private mAccountLoginListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/AccountLoginListener;

.field private mAccountLogoutListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/AccountLogoutListener;

.field private mCancelMsisdnAuthListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/CancelMsisdnAuthListener;

.field private mContext:Landroid/content/Context;

.field private mDeviceUid:Ljava/lang/String;

.field private mGetPendingLineStatusListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/GetPendingLineStatusListener;

.field private mMsisdnAuthorizationListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/MSISDNAuthorizationListener;

.field private mOAuthClient:Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;

.field private mObtainDummyTmoAccountListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/ObtainDummyTmoAccountListener;

.field private mUpdateRealTmoIdListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/UpdateRealTmoIdListener;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 47
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;

    .line 48
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->LOG_TAG:Ljava/lang/String;

    .line 47
    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "deviceUid"    # Ljava/lang/String;
    .param p4, "imsi"    # Ljava/lang/String;

    .line 86
    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 87
    iput-object p2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mContext:Landroid/content/Context;

    .line 88
    iput-object p3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mDeviceUid:Ljava/lang/String;

    .line 89
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;

    invoke-direct {v0, p2, p3, p4}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mOAuthClient:Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;

    .line 90
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->LOG_TAG:Ljava/lang/String;

    const-string v1, "created."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 91
    return-void
.end method

.method private logout(Ljava/lang/String;Ljava/lang/String;)V
    .locals 8
    .param p1, "requestUrl"    # Ljava/lang/String;
    .param p2, "sessionCookie"    # Ljava/lang/String;

    .line 323
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->LOG_TAG:Ljava/lang/String;

    const-string v1, "logout()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 326
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthRequest;

    invoke-direct {v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthRequest;-><init>()V

    .line 327
    .local v0, "oAuthRequest":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthRequest;
    const-string v1, "IAMLogout"

    iput-object v1, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthRequest;->method:Ljava/lang/String;

    .line 328
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mOAuthClient:Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;

    .line 329
    const/4 v2, 0x3

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->obtainMessage(I)Landroid/os/Message;

    move-result-object v3

    .line 328
    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, v0

    move-object v4, p1

    move-object v5, p2

    invoke-virtual/range {v1 .. v7}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->executeOAuthRequest(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthRequest;Landroid/os/Message;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 330
    return-void
.end method

.method private obtainMsisdnAuthResponseMessage(ILjava/lang/String;)Landroid/os/Message;
    .locals 3
    .param p1, "message"    # I
    .param p2, "msisdn"    # Ljava/lang/String;

    .line 398
    invoke-virtual {p0, p1, p2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 399
    .local v0, "msg":Landroid/os/Message;
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 400
    .local v1, "data":Landroid/os/Bundle;
    const-string v2, "msisdnTidBundle"

    invoke-virtual {v1, v2, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 401
    invoke-virtual {v0, v1}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 402
    return-object v0
.end method

.method private processAccessTokenResponse(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseAccessToken;)V
    .locals 7
    .param p1, "responseAccessToken"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseAccessToken;

    .line 221
    const/4 v0, 0x0

    .line 222
    .local v0, "isUpdated":Z
    const/4 v1, 0x0

    .line 224
    .local v1, "tmobileid":Ljava/lang/String;
    if-eqz p1, :cond_1

    .line 225
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "processAccessTokenResponse: accessToken "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseAccessToken;->accessToken:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 226
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "processAccessTokenResponse: accessTokenType "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseAccessToken;->tokenType:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 227
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "processAccessTokenResponse: refreshToken "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseAccessToken;->refreshToken:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 229
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mContext:Landroid/content/Context;

    const/4 v3, 0x0

    const-string v4, "ericsson.nsds"

    invoke-static {v2, v4, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->getSharedPref(Landroid/content/Context;Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 231
    .local v2, "pref":Landroid/content/SharedPreferences;
    if-eqz v2, :cond_0

    .line 232
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    .line 233
    .local v3, "prefEditor":Landroid/content/SharedPreferences$Editor;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mDeviceUid:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ":"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "access_token"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v6, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseAccessToken;->accessToken:Ljava/lang/String;

    invoke-interface {v3, v4, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 234
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mDeviceUid:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "access_token_type"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v6, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseAccessToken;->tokenType:Ljava/lang/String;

    invoke-interface {v3, v4, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 235
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mDeviceUid:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "access_token_expiry"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget v6, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseAccessToken;->expiresIn:I

    invoke-interface {v3, v4, v6}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 236
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mDeviceUid:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v5, "refresh_token"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseAccessToken;->refreshToken:Ljava/lang/String;

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 237
    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v0

    .line 240
    .end local v3    # "prefEditor":Landroid/content/SharedPreferences$Editor;
    :cond_0
    iget-object v1, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseAccessToken;->tmobileid:Ljava/lang/String;

    .line 243
    .end local v2    # "pref":Landroid/content/SharedPreferences;
    :cond_1
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "updateAccessTokenInSharedPref: isSuccess:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 245
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mAccountLoginListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/AccountLoginListener;

    if-eqz v2, :cond_2

    .line 246
    invoke-interface {v2, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/AccountLoginListener;->onAccountLoggedIn(Ljava/lang/String;)V

    .line 248
    :cond_2
    return-void
.end method

.method private processCancelMsisdnAuthResponse(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseCancelMsisdnAuth;Ljava/lang/String;)V
    .locals 3
    .param p1, "responseCancelMsisdnAuth"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseCancelMsisdnAuth;
    .param p2, "msisdn"    # Ljava/lang/String;

    .line 289
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mDeviceUid:Ljava/lang/String;

    const-string/jumbo v2, "timeStamp"

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->remove(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 291
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mCancelMsisdnAuthListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/CancelMsisdnAuthListener;

    if-eqz v0, :cond_0

    .line 292
    invoke-interface {v0, p1, p2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/CancelMsisdnAuthListener;->onMsisdnAuthCanceled(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseCancelMsisdnAuth;Ljava/lang/String;)V

    .line 294
    :cond_0
    return-void
.end method

.method private processGetDummyTmoIdResponse(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetDummyTmoId;)V
    .locals 3
    .param p1, "responseGetDummyTmoId"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetDummyTmoId;

    .line 251
    if-eqz p1, :cond_0

    .line 252
    iget-object v0, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetDummyTmoId;->tmoId:Ljava/lang/String;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mOAuthClient:Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;

    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/entitlement/util/BlowFishHelper;->decrypt(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetDummyTmoId;->tmoId:Ljava/lang/String;

    .line 253
    iget-object v0, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetDummyTmoId;->emailId:Ljava/lang/String;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mOAuthClient:Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;

    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/entitlement/util/BlowFishHelper;->decrypt(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetDummyTmoId;->emailId:Ljava/lang/String;

    .line 254
    iget-object v0, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetDummyTmoId;->atn1:Ljava/lang/String;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mOAuthClient:Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;

    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/entitlement/util/BlowFishHelper;->decrypt(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetDummyTmoId;->atn1:Ljava/lang/String;

    .line 257
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mDeviceUid:Ljava/lang/String;

    const-string/jumbo v2, "timeStamp"

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->remove(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 259
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mObtainDummyTmoAccountListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/ObtainDummyTmoAccountListener;

    if-eqz v0, :cond_1

    .line 260
    invoke-interface {v0, p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/ObtainDummyTmoAccountListener;->onDummyTmoAccountReceived(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetDummyTmoId;)V

    .line 262
    :cond_1
    return-void
.end method

.method private processGetMsisdnAuthStatusResponse(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetMsisdnAuthStatus;)V
    .locals 3
    .param p1, "responseGetMsisdnAuthStatus"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetMsisdnAuthStatus;

    .line 281
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mDeviceUid:Ljava/lang/String;

    const-string/jumbo v2, "timeStamp"

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->remove(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 283
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mGetPendingLineStatusListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/GetPendingLineStatusListener;

    if-eqz v0, :cond_0

    .line 284
    invoke-interface {v0, p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/GetPendingLineStatusListener;->onPendingLineStatusReceived(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetMsisdnAuthStatus;)V

    .line 286
    :cond_0
    return-void
.end method

.method private processLogoutResponse(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseIAMLogout;)V
    .locals 2
    .param p1, "responseIAMLogout"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseIAMLogout;

    .line 210
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mAccountLogoutListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/AccountLogoutListener;

    if-eqz v0, :cond_1

    .line 212
    if-eqz p1, :cond_0

    iget-object v0, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseIAMLogout;->isSignedOut:Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    .line 213
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mAccountLogoutListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/AccountLogoutListener;

    iget-object v1, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseIAMLogout;->isSignedOut:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/AccountLogoutListener;->onAccountLoggedOut(Z)V

    goto :goto_0

    .line 215
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mAccountLogoutListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/AccountLogoutListener;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/AccountLogoutListener;->onAccountLoggedOut(Z)V

    .line 218
    :cond_1
    :goto_0
    return-void
.end method

.method private processRealTmoIdUpdateResponse(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRealTmoIdUpdate;)V
    .locals 3
    .param p1, "responseRealTmoIdUpdate"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRealTmoIdUpdate;

    .line 273
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mDeviceUid:Ljava/lang/String;

    const-string/jumbo v2, "timeStamp"

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->remove(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 275
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mUpdateRealTmoIdListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/UpdateRealTmoIdListener;

    if-eqz v0, :cond_0

    .line 276
    invoke-interface {v0, p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/UpdateRealTmoIdListener;->onRealTmoIdUpdated(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRealTmoIdUpdate;)V

    .line 278
    :cond_0
    return-void
.end method

.method private processUseMsisdnAuthResponse(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseUseMsisdnAuth;Ljava/lang/String;)V
    .locals 3
    .param p1, "responseUseMsisdnAuth"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseUseMsisdnAuth;
    .param p2, "msisdn"    # Ljava/lang/String;

    .line 265
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mDeviceUid:Ljava/lang/String;

    const-string/jumbo v2, "timeStamp"

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->remove(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 267
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mMsisdnAuthorizationListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/MSISDNAuthorizationListener;

    if-eqz v0, :cond_0

    .line 268
    invoke-interface {v0, p1, p2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/MSISDNAuthorizationListener;->onMsisdnAuthRequested(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseUseMsisdnAuth;Ljava/lang/String;)V

    .line 270
    :cond_0
    return-void
.end method

.method private requestCancelMsisdnAuth(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineDetail;)V
    .locals 4
    .param p1, "pendingLineDetail"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineDetail;

    .line 391
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mOAuthClient:Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;

    iget-object v1, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineDetail;->msisdn:Ljava/lang/String;

    iget-object v2, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineDetail;->tid:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->buildRequestCancelMsisdnAuth(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestCancelMsisdnAuth;

    move-result-object v0

    .line 393
    .local v0, "request":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestCancelMsisdnAuth;
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mOAuthClient:Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;

    iget-object v2, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineDetail;->msisdn:Ljava/lang/String;

    const/16 v3, 0xd

    invoke-direct {p0, v3, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->obtainMsisdnAuthResponseMessage(ILjava/lang/String;)Landroid/os/Message;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v2, v3, v3}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->executeOAuthRequest(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthRequest;Landroid/os/Message;Ljava/lang/String;Ljava/lang/String;)V

    .line 395
    return-void
.end method

.method private requestGetDummyTmoId(Ljava/lang/String;)V
    .locals 4
    .param p1, "msisdn"    # Ljava/lang/String;

    .line 341
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mOAuthClient:Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->buildRequestGetDummyTmoId(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestGetDummyTmoId;

    move-result-object v0

    .line 342
    .local v0, "request":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestGetDummyTmoId;
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mOAuthClient:Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;

    .line 343
    const/4 v2, 0x5

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    .line 342
    const/4 v3, 0x0

    invoke-virtual {v1, v0, v2, v3, v3}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->executeOAuthRequest(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthRequest;Landroid/os/Message;Ljava/lang/String;Ljava/lang/String;)V

    .line 344
    return-void
.end method

.method private requestGetMsisdnAuthStatus()V
    .locals 4

    .line 380
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mOAuthClient:Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;

    invoke-virtual {v0}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->buildRequestGetMsisdnAuthStatus()Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestGetMsisdnAuthStatus;

    move-result-object v0

    .line 381
    .local v0, "request":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestGetMsisdnAuthStatus;
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mOAuthClient:Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;

    .line 382
    const/16 v2, 0xb

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    .line 381
    const/4 v3, 0x0

    invoke-virtual {v1, v0, v2, v3, v3}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->executeOAuthRequest(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthRequest;Landroid/os/Message;Ljava/lang/String;Ljava/lang/String;)V

    .line 383
    return-void
.end method

.method private requestRealTmoIdUpdate(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ConsumerProfile;)V
    .locals 4
    .param p1, "profile"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ConsumerProfile;

    .line 368
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mOAuthClient:Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;

    iget-object v1, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ConsumerProfile;->msisdn:Ljava/lang/String;

    iget-object v2, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ConsumerProfile;->tmoId:Ljava/lang/String;

    iget-object v3, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ConsumerProfile;->tmoPw:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->buildRequestRealTmoIdUpdate(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestRealTmoIdUpdate;

    move-result-object v0

    .line 370
    .local v0, "request":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestRealTmoIdUpdate;
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mOAuthClient:Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;

    .line 371
    const/16 v2, 0x9

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    .line 370
    const/4 v3, 0x0

    invoke-virtual {v1, v0, v2, v3, v3}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->executeOAuthRequest(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthRequest;Landroid/os/Message;Ljava/lang/String;Ljava/lang/String;)V

    .line 372
    return-void
.end method

.method private requestUseMsisdnAuth(Ljava/lang/String;)V
    .locals 4
    .param p1, "msisdn"    # Ljava/lang/String;

    .line 355
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mOAuthClient:Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->buildRequestUseMsisdnAuth(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestUseMsisdnAuth;

    move-result-object v0

    .line 357
    .local v0, "request":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestUseMsisdnAuth;
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mOAuthClient:Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;

    .line 358
    const/4 v2, 0x7

    invoke-direct {p0, v2, p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->obtainMsisdnAuthResponseMessage(ILjava/lang/String;)Landroid/os/Message;

    move-result-object v2

    .line 357
    const/4 v3, 0x0

    invoke-virtual {v1, v0, v2, v3, v3}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->executeOAuthRequest(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthRequest;Landroid/os/Message;Ljava/lang/String;Ljava/lang/String;)V

    .line 359
    return-void
.end method

.method private retrieveAcessToken(Landroid/os/Bundle;)V
    .locals 6
    .param p1, "accessTokenBundle"    # Landroid/os/Bundle;

    .line 305
    const/4 v0, 0x0

    const-string v1, "auth_code"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 306
    .local v1, "authCode":Ljava/lang/String;
    const-string/jumbo v2, "user_agent"

    invoke-virtual {p1, v2, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 307
    .local v2, "userAgent":Ljava/lang/String;
    const-string v3, "device_id"

    invoke-virtual {p1, v3, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 309
    .local v0, "deviceId":Ljava/lang/String;
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "retrieveAcessToken: authCode "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 311
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mOAuthClient:Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;

    invoke-virtual {v3, v1}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->buildAccessTokenRequest(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestAccessToken;

    move-result-object v3

    .line 312
    .local v3, "request":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestAccessToken;
    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mOAuthClient:Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;

    .line 313
    const/4 v5, 0x2

    invoke-virtual {p0, v5}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->obtainMessage(I)Landroid/os/Message;

    move-result-object v5

    .line 312
    invoke-virtual {v4, v3, v5, v2, v0}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->executeOAuthRequest(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthRequest;Landroid/os/Message;Ljava/lang/String;Ljava/lang/String;)V

    .line 314
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 6
    .param p1, "msg"    # Landroid/os/Message;

    .line 95
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 96
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleMessage: evt "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 98
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    .line 99
    .local v0, "data":Landroid/os/Bundle;
    const/4 v1, 0x0

    .line 100
    .local v1, "msisdn":Ljava/lang/String;
    if-eqz v0, :cond_0

    .line 101
    const-string v2, "msisdnTidBundle"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 104
    :cond_0
    iget v2, p1, Landroid/os/Message;->what:I

    packed-switch v2, :pswitch_data_0

    .line 153
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->LOG_TAG:Ljava/lang/String;

    const-string v3, "handleMessage: Undefined message."

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_1

    .line 150
    :pswitch_0
    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseCancelMsisdnAuth;

    invoke-direct {p0, v2, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->processCancelMsisdnAuthResponse(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseCancelMsisdnAuth;Ljava/lang/String;)V

    .line 151
    goto/16 :goto_1

    .line 147
    :pswitch_1
    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineDetail;

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->requestCancelMsisdnAuth(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineDetail;)V

    .line 148
    goto/16 :goto_1

    .line 144
    :pswitch_2
    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetMsisdnAuthStatus;

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->processGetMsisdnAuthStatusResponse(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetMsisdnAuthStatus;)V

    .line 145
    goto/16 :goto_1

    .line 141
    :pswitch_3
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->requestGetMsisdnAuthStatus()V

    .line 142
    goto/16 :goto_1

    .line 138
    :pswitch_4
    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRealTmoIdUpdate;

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->processRealTmoIdUpdateResponse(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRealTmoIdUpdate;)V

    .line 139
    goto :goto_1

    .line 135
    :pswitch_5
    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ConsumerProfile;

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->requestRealTmoIdUpdate(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ConsumerProfile;)V

    .line 136
    goto :goto_1

    .line 132
    :pswitch_6
    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseUseMsisdnAuth;

    invoke-direct {p0, v2, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->processUseMsisdnAuthResponse(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseUseMsisdnAuth;Ljava/lang/String;)V

    .line 133
    goto :goto_1

    .line 129
    :pswitch_7
    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->requestUseMsisdnAuth(Ljava/lang/String;)V

    .line 130
    goto :goto_1

    .line 126
    :pswitch_8
    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetDummyTmoId;

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->processGetDummyTmoIdResponse(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetDummyTmoId;)V

    .line 127
    goto :goto_1

    .line 123
    :pswitch_9
    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->requestGetDummyTmoId(Ljava/lang/String;)V

    .line 124
    goto :goto_1

    .line 120
    :pswitch_a
    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseIAMLogout;

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->processLogoutResponse(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseIAMLogout;)V

    .line 121
    goto :goto_1

    .line 109
    :pswitch_b
    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseAccessToken;

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->processAccessTokenResponse(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseAccessToken;)V

    .line 110
    goto :goto_1

    .line 112
    :pswitch_c
    iget v2, p1, Landroid/os/Message;->arg1:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    move v2, v3

    .line 113
    .local v2, "isDataPresent":Z
    const/4 v3, 0x0

    .line 114
    .local v3, "sessionCookie":Ljava/lang/String;
    if-eqz v2, :cond_2

    .line 115
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v4

    const-string v5, "SESSION_COOKIE"

    invoke-virtual {v4, v5}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 117
    :cond_2
    iget-object v4, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    invoke-direct {p0, v4, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->logout(Ljava/lang/String;Ljava/lang/String;)V

    .line 118
    goto :goto_1

    .line 106
    .end local v2    # "isDataPresent":Z
    .end local v3    # "sessionCookie":Ljava/lang/String;
    :pswitch_d
    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Landroid/os/Bundle;

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->retrieveAcessToken(Landroid/os/Bundle;)V

    .line 107
    nop

    .line 156
    :goto_1
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public performAccessTokenRequest(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/AccountLoginListener;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "accountLoginListener"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/AccountLoginListener;
    .param p2, "authCode"    # Ljava/lang/String;
    .param p3, "userAgent"    # Ljava/lang/String;
    .param p4, "deviceId"    # Ljava/lang/String;

    .line 160
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mAccountLoginListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/AccountLoginListener;

    .line 161
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 162
    .local v0, "accessTokenBundle":Landroid/os/Bundle;
    const-string v1, "auth_code"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 163
    const-string/jumbo v1, "user_agent"

    invoke-virtual {v0, v1, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 164
    const-string v1, "device_id"

    invoke-virtual {v0, v1, p4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 165
    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->sendMessage(Landroid/os/Message;)Z

    .line 166
    return-void
.end method

.method public performCancelMsisdnAuthRequest(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/CancelMsisdnAuthListener;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineDetail;)V
    .locals 1
    .param p1, "cancelMsisdnAuthListener"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/CancelMsisdnAuthListener;
    .param p2, "pendingLineDetail"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineDetail;

    .line 205
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mCancelMsisdnAuthListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/CancelMsisdnAuthListener;

    .line 206
    const/16 v0, 0xc

    invoke-virtual {p0, v0, p2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->sendMessage(Landroid/os/Message;)Z

    .line 207
    return-void
.end method

.method public performGetDummyTmoIdRequest(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/ObtainDummyTmoAccountListener;Ljava/lang/String;)V
    .locals 1
    .param p1, "obtainDummyTmoAccountListener"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/ObtainDummyTmoAccountListener;
    .param p2, "msisdn"    # Ljava/lang/String;

    .line 185
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mObtainDummyTmoAccountListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/ObtainDummyTmoAccountListener;

    .line 186
    const/4 v0, 0x4

    invoke-virtual {p0, v0, p2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->sendMessage(Landroid/os/Message;)Z

    .line 187
    return-void
.end method

.method public performGetMsisdnAuthStatusRequest(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/GetPendingLineStatusListener;)V
    .locals 1
    .param p1, "getPendingLineStatusListener"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/GetPendingLineStatusListener;

    .line 200
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mGetPendingLineStatusListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/GetPendingLineStatusListener;

    .line 201
    const/16 v0, 0xa

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->sendEmptyMessage(I)Z

    .line 202
    return-void
.end method

.method public performIAMLogout(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/AccountLogoutListener;)V
    .locals 1
    .param p1, "accountLogoutListener"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/AccountLogoutListener;

    .line 169
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mAccountLogoutListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/AccountLogoutListener;

    .line 170
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->sendMessage(Landroid/os/Message;)Z

    .line 171
    return-void
.end method

.method public performIAMLogout(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/AccountLogoutListener;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "accountLogoutListener"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/AccountLogoutListener;
    .param p2, "requestUrl"    # Ljava/lang/String;
    .param p3, "sessionCookie"    # Ljava/lang/String;

    .line 175
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mAccountLogoutListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/AccountLogoutListener;

    .line 176
    const/4 v0, 0x1

    invoke-virtual {p0, v0, p2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 177
    .local v1, "msg":Landroid/os/Message;
    iput v0, v1, Landroid/os/Message;->arg1:I

    .line 178
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 179
    .local v0, "bundle":Landroid/os/Bundle;
    const-string v2, "SESSION_COOKIE"

    invoke-virtual {v0, v2, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 180
    invoke-virtual {v1, v0}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 181
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->sendMessage(Landroid/os/Message;)Z

    .line 182
    return-void
.end method

.method public performRealTmoIdUpdateRequest(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/UpdateRealTmoIdListener;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ConsumerProfile;)V
    .locals 1
    .param p1, "updateRealTmoIdListener"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/UpdateRealTmoIdListener;
    .param p2, "profile"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ConsumerProfile;

    .line 195
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mUpdateRealTmoIdListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/UpdateRealTmoIdListener;

    .line 196
    const/16 v0, 0x8

    invoke-virtual {p0, v0, p2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->sendMessage(Landroid/os/Message;)Z

    .line 197
    return-void
.end method

.method public performUseMsisdnAuthRequest(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/MSISDNAuthorizationListener;Ljava/lang/String;)V
    .locals 1
    .param p1, "msisdnAuthorizationListener"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/MSISDNAuthorizationListener;
    .param p2, "msisdn"    # Ljava/lang/String;

    .line 190
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->mMsisdnAuthorizationListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/MSISDNAuthorizationListener;

    .line 191
    const/4 v0, 0x6

    invoke-virtual {p0, v0, p2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->sendMessage(Landroid/os/Message;)Z

    .line 192
    return-void
.end method
