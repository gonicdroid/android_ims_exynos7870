.class public Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSResponseHandler;
.super Landroid/os/Handler;
.source "NSDSResponseHandler.java"


# static fields
.field private static final KEY_CALLBACK:Ljava/lang/String; = "callback"

.field private static final KEY_MESSAGE_ID_METHOD_BUNDLE:Ljava/lang/String; = "messageIdMethodBundle"

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final METHOD_ID_GET_MSISDN:I = 0x3

.field private static final METHOD_ID_MANAGE_CONNECTIVITY:I = 0x2

.field private static final METHOD_ID_MANAGE_LOC_AND_TC:I = 0x5

.field private static final METHOD_ID_MANAGE_PUSH_TOKEN:I = 0x4

.field private static final METHOD_ID_MANAGE_SERVICE:I = 0x6

.field private static final METHOD_ID_MANAGE_STEERING:I = 0xa

.field private static final METHOD_ID_REGISTERED_DEVICES:I = 0x8

.field private static final METHOD_ID_REGISTERED_MSISDN:I = 0x7

.field private static final METHOD_ID_REQ_3GPP_AUTH:I = 0x1

.field private static final METHOD_ID_SERVICE_ENTITLEMENT_STATUS:I = 0x9

.field private static final PARSE_REPSONSE:I

.field private static final sMapNSDSMethods:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mContext:Landroid/content/Context;

.field private mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 42
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSResponseHandler;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSResponseHandler;->LOG_TAG:Ljava/lang/String;

    .line 65
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSResponseHandler;->sMapNSDSMethods:Ljava/util/Map;

    .line 68
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSResponseHandler;->sMapNSDSMethods:Ljava/util/Map;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "3gppAuthentication"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSResponseHandler;->sMapNSDSMethods:Ljava/util/Map;

    const/4 v1, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "manageConnectivity"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSResponseHandler;->sMapNSDSMethods:Ljava/util/Map;

    const/4 v1, 0x3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "getMSISDN"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 71
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSResponseHandler;->sMapNSDSMethods:Ljava/util/Map;

    const/4 v1, 0x4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "managePushToken"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSResponseHandler;->sMapNSDSMethods:Ljava/util/Map;

    const/4 v1, 0x5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "manageLocationAndTC"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 73
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSResponseHandler;->sMapNSDSMethods:Ljava/util/Map;

    const/4 v1, 0x6

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "manageService"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 74
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSResponseHandler;->sMapNSDSMethods:Ljava/util/Map;

    const/4 v1, 0x7

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string/jumbo v2, "registeredMSISDN"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSResponseHandler;->sMapNSDSMethods:Ljava/util/Map;

    const/16 v1, 0x8

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string/jumbo v2, "registeredDevices"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 76
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSResponseHandler;->sMapNSDSMethods:Ljava/util/Map;

    const/16 v1, 0x9

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string/jumbo v2, "serviceEntitlementStatus"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 77
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSResponseHandler;->sMapNSDSMethods:Ljava/util/Map;

    const/16 v1, 0xa

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "manageSteering"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 78
    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;)V
    .locals 4
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;

    .line 83
    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 44
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSResponseHandler;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    .line 84
    iput-object p2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSResponseHandler;->mContext:Landroid/content/Context;

    .line 85
    new-instance v0, Lcom/sec/internal/ims/util/SimpleEventLog;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSResponseHandler;->mContext:Landroid/content/Context;

    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSResponseHandler;->LOG_TAG:Ljava/lang/String;

    const/16 v3, 0x14

    invoke-direct {v0, v1, v2, v3}, Lcom/sec/internal/ims/util/SimpleEventLog;-><init>(Landroid/content/Context;Ljava/lang/String;I)V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSResponseHandler;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    .line 86
    return-void
.end method

.method private handleAuthorizationFailed()V
    .locals 3

    .line 124
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSResponseHandler;->mContext:Landroid/content/Context;

    const-class v2, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 125
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.nsds.action.ACTION_SIM_DEVICE_DEACTIVATION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 127
    const-string v1, "force_due_to_auth_failure"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 128
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSResponseHandler;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 129
    return-void
.end method

.method private parseHttpErrorResponse(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)Landroid/os/Bundle;
    .locals 3
    .param p1, "result"    # Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    .line 132
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSResponseHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "parseHttpErrorResponse: status code "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getStatusCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 133
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getStatusCode()I

    move-result v0

    const/16 v1, 0x191

    if-ne v0, v1, :cond_0

    .line 134
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSResponseHandler;->handleAuthorizationFailed()V

    .line 136
    :cond_0
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 137
    .local v0, "httpErrorResponse":Landroid/os/Bundle;
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getStatusCode()I

    move-result v1

    const-string v2, "http_resp_code"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 138
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getStatusReason()Ljava/lang/String;

    move-result-object v1

    const-string v2, "http_resp_reason"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 139
    return-object v0
.end method

.method private parseResponse(Landroid/os/Bundle;Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)Landroid/os/Bundle;
    .locals 17
    .param p1, "messageIdMethodMap"    # Landroid/os/Bundle;
    .param p2, "result"    # Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    .line 144
    move-object/from16 v1, p0

    move-object/from16 v2, p2

    const/4 v3, 0x0

    if-nez v2, :cond_0

    .line 145
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSResponseHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v4, "parseJsonData: Check for http failure. most likely connection reset by peer"

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 147
    return-object v3

    .line 151
    :cond_0
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getStatusCode()I

    move-result v0

    const/16 v4, 0xc8

    if-eq v0, v4, :cond_1

    .line 152
    invoke-direct {v1, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSResponseHandler;->parseHttpErrorResponse(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)Landroid/os/Bundle;

    move-result-object v0

    return-object v0

    .line 155
    :cond_1
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getDataString()Ljava/lang/String;

    move-result-object v4

    .line 156
    .local v4, "jsonData":Ljava/lang/String;
    if-nez v4, :cond_2

    .line 157
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSResponseHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v5, "parseResponse: null json data"

    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 158
    return-object v3

    .line 162
    :cond_2
    new-instance v0, Lcom/google/gson/JsonParser;

    invoke-direct {v0}, Lcom/google/gson/JsonParser;-><init>()V

    move-object v5, v0

    .line 163
    .local v5, "parser":Lcom/google/gson/JsonParser;
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    move-object v6, v0

    .line 164
    .local v6, "gson":Lcom/google/gson/Gson;
    const/4 v7, 0x0

    .line 166
    .local v7, "array":Lcom/google/gson/JsonArray;
    :try_start_0
    invoke-virtual {v5, v4}, Lcom/google/gson/JsonParser;->parse(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsJsonArray()Lcom/google/gson/JsonArray;

    move-result-object v0
    :try_end_0
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_0 .. :try_end_0} :catch_2

    move-object v7, v0

    .line 171
    nop

    .line 173
    if-eqz v7, :cond_7

    invoke-virtual {v7}, Lcom/google/gson/JsonArray;->size()I

    move-result v0

    if-nez v0, :cond_3

    move-object/from16 v13, p1

    move-object v1, v3

    goto/16 :goto_3

    .line 179
    :cond_3
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    move-object v8, v0

    .line 180
    .local v8, "responseBundle":Landroid/os/Bundle;
    invoke-virtual {v7}, Lcom/google/gson/JsonArray;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/google/gson/JsonElement;

    .line 181
    .local v9, "element":Lcom/google/gson/JsonElement;
    const/4 v10, 0x0

    .line 185
    .local v10, "rsp":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;
    :try_start_1
    const-class v11, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;

    invoke-virtual {v6, v9, v11}, Lcom/google/gson/Gson;->fromJson(Lcom/google/gson/JsonElement;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;
    :try_end_1
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_1 .. :try_end_1} :catch_1

    move-object v10, v11

    .line 190
    nop

    .line 191
    iget v11, v10, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;->messageId:I

    .line 192
    .local v11, "messageId":I
    invoke-static {v11}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v12

    move-object/from16 v13, p1

    invoke-virtual {v13, v12}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 193
    .local v12, "methodName":Ljava/lang/String;
    if-nez v12, :cond_4

    .line 194
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSResponseHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Cannot find method for message id: "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v0, v14}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 195
    return-object v3

    .line 198
    :cond_4
    const/4 v14, 0x0

    .line 199
    .local v14, "nsdsResponseForMethod":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;
    iget-object v15, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSResponseHandler;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v16, v0

    const-string/jumbo v0, "parseResponse: method: "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " ("

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, v10, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;->responseCode:I

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v15, v0}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 201
    const/high16 v0, 0x140a0000

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, ","

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v15, v10, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;->responseCode:I

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 203
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSResponseHandler;->sMapNSDSMethods:Ljava/util/Map;

    invoke-interface {v0, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 205
    .local v3, "methodId":I
    packed-switch v3, :pswitch_data_0

    .line 252
    :try_start_2
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSResponseHandler;->LOG_TAG:Ljava/lang/String;

    goto/16 :goto_1

    .line 245
    :pswitch_0
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageSteering;

    invoke-virtual {v6, v9, v0}, Lcom/google/gson/Gson;->fromJson(Lcom/google/gson/JsonElement;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;

    move-object v14, v0

    .line 247
    move-object v0, v14

    check-cast v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageSteering;

    invoke-virtual {v9}, Lcom/google/gson/JsonElement;->toString()Ljava/lang/String;

    move-result-object v15

    iput-object v15, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageSteering;->rawData:Ljava/lang/String;

    .line 248
    goto/16 :goto_2

    .line 241
    :pswitch_1
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseServiceEntitlementStatus;

    invoke-virtual {v6, v9, v0}, Lcom/google/gson/Gson;->fromJson(Lcom/google/gson/JsonElement;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;

    move-object v14, v0

    .line 243
    goto/16 :goto_2

    .line 236
    :pswitch_2
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;

    invoke-virtual {v6, v9, v0}, Lcom/google/gson/Gson;->fromJson(Lcom/google/gson/JsonElement;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;

    move-object v14, v0

    .line 238
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSResponseHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ResponseRegisteredDevices:"

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 239
    goto/16 :goto_2

    .line 231
    :pswitch_3
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredMSISDN;

    invoke-virtual {v6, v9, v0}, Lcom/google/gson/Gson;->fromJson(Lcom/google/gson/JsonElement;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;

    move-object v14, v0

    .line 233
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSResponseHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "ResponseRegisteredMSISDN:"

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 234
    goto :goto_2

    .line 227
    :pswitch_4
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;

    invoke-virtual {v6, v9, v0}, Lcom/google/gson/Gson;->fromJson(Lcom/google/gson/JsonElement;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;

    move-object v14, v0

    .line 229
    goto :goto_2

    .line 223
    :pswitch_5
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageLocationAndTC;

    invoke-virtual {v6, v9, v0}, Lcom/google/gson/Gson;->fromJson(Lcom/google/gson/JsonElement;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;

    move-object v14, v0

    .line 225
    goto :goto_2

    .line 219
    :pswitch_6
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManagePushToken;

    invoke-virtual {v6, v9, v0}, Lcom/google/gson/Gson;->fromJson(Lcom/google/gson/JsonElement;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;

    move-object v14, v0

    .line 221
    goto :goto_2

    .line 215
    :pswitch_7
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetMSISDN;

    invoke-virtual {v6, v9, v0}, Lcom/google/gson/Gson;->fromJson(Lcom/google/gson/JsonElement;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;

    move-object v14, v0

    .line 217
    goto :goto_2

    .line 211
    :pswitch_8
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;

    invoke-virtual {v6, v9, v0}, Lcom/google/gson/Gson;->fromJson(Lcom/google/gson/JsonElement;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;

    move-object v14, v0

    .line 213
    goto :goto_2

    .line 207
    :pswitch_9
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication;

    invoke-virtual {v6, v9, v0}, Lcom/google/gson/Gson;->fromJson(Lcom/google/gson/JsonElement;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;

    move-object v14, v0

    .line 209
    goto :goto_2

    .line 252
    :goto_1
    const-string v1, "Add parsing for other response objects"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_2 .. :try_end_2} :catch_0

    .line 261
    :goto_2
    nop

    .line 262
    if-eqz v14, :cond_5

    .line 263
    iput-object v12, v14, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;->method:Ljava/lang/String;

    .line 264
    invoke-virtual {v8, v12, v14}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 266
    .end local v3    # "methodId":I
    .end local v9    # "element":Lcom/google/gson/JsonElement;
    .end local v10    # "rsp":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;
    .end local v11    # "messageId":I
    .end local v12    # "methodName":Ljava/lang/String;
    .end local v14    # "nsdsResponseForMethod":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;
    :cond_5
    const/4 v3, 0x0

    move-object/from16 v1, p0

    move-object/from16 v0, v16

    goto/16 :goto_0

    .line 255
    .restart local v3    # "methodId":I
    .restart local v9    # "element":Lcom/google/gson/JsonElement;
    .restart local v10    # "rsp":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;
    .restart local v11    # "messageId":I
    .restart local v12    # "methodName":Ljava/lang/String;
    .restart local v14    # "nsdsResponseForMethod":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;
    :catch_0
    move-exception v0

    .line 256
    .local v0, "e":Lcom/google/gson/JsonSyntaxException;
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSResponseHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Syntax error while parsing individual response: "

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 259
    invoke-virtual {v0}, Lcom/google/gson/JsonSyntaxException;->printStackTrace()V

    .line 260
    const/4 v1, 0x0

    return-object v1

    .line 186
    .end local v0    # "e":Lcom/google/gson/JsonSyntaxException;
    .end local v3    # "methodId":I
    .end local v11    # "messageId":I
    .end local v12    # "methodName":Ljava/lang/String;
    .end local v14    # "nsdsResponseForMethod":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;
    :catch_1
    move-exception v0

    move-object/from16 v13, p1

    .line 187
    .restart local v0    # "e":Lcom/google/gson/JsonSyntaxException;
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSResponseHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Syntax error while parsing generic response"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 188
    invoke-virtual {v0}, Lcom/google/gson/JsonSyntaxException;->printStackTrace()V

    .line 189
    const/4 v1, 0x0

    return-object v1

    .line 267
    .end local v0    # "e":Lcom/google/gson/JsonSyntaxException;
    .end local v9    # "element":Lcom/google/gson/JsonElement;
    .end local v10    # "rsp":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;
    :cond_6
    move-object/from16 v13, p1

    return-object v8

    .line 173
    .end local v8    # "responseBundle":Landroid/os/Bundle;
    :cond_7
    move-object/from16 v13, p1

    move-object v1, v3

    .line 174
    :goto_3
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSResponseHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "empty result"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 175
    return-object v1

    .line 167
    :catch_2
    move-exception v0

    move-object/from16 v13, p1

    .line 168
    .restart local v0    # "e":Lcom/google/gson/JsonSyntaxException;
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSResponseHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "cannot parse result"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 169
    invoke-virtual {v0}, Lcom/google/gson/JsonSyntaxException;->printStackTrace()V

    .line 170
    const/4 v1, 0x0

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x1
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


# virtual methods
.method public dump()V
    .locals 3

    .line 271
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSResponseHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Dump of "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V

    .line 272
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSResponseHandler;->LOG_TAG:Ljava/lang/String;

    invoke-static {v0}, Lcom/sec/internal/ims/util/IMSLog;->increaseIndent(Ljava/lang/String;)V

    .line 273
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSResponseHandler;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/SimpleEventLog;->dump()V

    .line 274
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSResponseHandler;->LOG_TAG:Ljava/lang/String;

    invoke-static {v0}, Lcom/sec/internal/ims/util/IMSLog;->decreaseIndent(Ljava/lang/String;)V

    .line 275
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 6
    .param p1, "msg"    # Landroid/os/Message;

    .line 99
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    .line 100
    .local v0, "data":Landroid/os/Bundle;
    const/4 v1, 0x0

    .line 101
    .local v1, "callback":Landroid/os/Message;
    const/4 v2, 0x0

    .line 102
    .local v2, "messageIdMethodMap":Landroid/os/Bundle;
    if-eqz v0, :cond_0

    .line 103
    const-string v3, "callback"

    invoke-virtual {v0, v3}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v3

    move-object v1, v3

    check-cast v1, Landroid/os/Message;

    .line 104
    const-string v3, "messageIdMethodBundle"

    invoke-virtual {v0, v3}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v2

    .line 106
    :cond_0
    if-nez v1, :cond_1

    .line 107
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSResponseHandler;->LOG_TAG:Ljava/lang/String;

    const-string v4, "handleMessage(): callback is null. return..."

    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 108
    return-void

    .line 110
    :cond_1
    iget v3, p1, Landroid/os/Message;->what:I

    if-eqz v3, :cond_2

    .line 119
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSResponseHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Response for Unknown EricssonNSDSRequest: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p1, Landroid/os/Message;->what:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 112
    :cond_2
    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    invoke-direct {p0, v2, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSResponseHandler;->parseResponse(Landroid/os/Bundle;Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)Landroid/os/Bundle;

    move-result-object v3

    .line 113
    .local v3, "responseBundle":Landroid/os/Bundle;
    if-eqz v3, :cond_3

    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v4

    if-eqz v4, :cond_3

    .line 114
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    .line 116
    :cond_3
    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    .line 117
    nop

    .line 121
    .end local v3    # "responseBundle":Landroid/os/Bundle;
    :goto_0
    return-void
.end method

.method public obtainParseResponseMessage(Landroid/os/Message;Landroid/os/Bundle;)Landroid/os/Message;
    .locals 3
    .param p1, "callback"    # Landroid/os/Message;
    .param p2, "messageIdMethodNameBundle"    # Landroid/os/Bundle;

    .line 89
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSResponseHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 90
    .local v0, "message":Landroid/os/Message;
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 91
    .local v1, "data":Landroid/os/Bundle;
    const-string v2, "callback"

    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 92
    const-string v2, "messageIdMethodBundle"

    invoke-virtual {v1, v2, p2}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 93
    invoke-virtual {v0, v1}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 94
    return-object v0
.end method
