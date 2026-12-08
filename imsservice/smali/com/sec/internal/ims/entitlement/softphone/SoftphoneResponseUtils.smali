.class public Lcom/sec/internal/ims/entitlement/softphone/SoftphoneResponseUtils;
.super Ljava/lang/Object;
.source "SoftphoneResponseUtils.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;

.field public static final PARSER_CREATOR:Lcom/stanfy/gsonxml/XmlParserCreator;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 26
    const-class v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneResponseUtils;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneResponseUtils;->LOG_TAG:Ljava/lang/String;

    .line 34
    new-instance v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneResponseUtils$1;

    invoke-direct {v0}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneResponseUtils$1;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneResponseUtils;->PARSER_CREATOR:Lcom/stanfy/gsonxml/XmlParserCreator;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    return-void
.end method

.method static createGsonXml(Z)Lcom/stanfy/gsonxml/GsonXml;
    .locals 2
    .param p0, "namespaces"    # Z

    .line 73
    new-instance v0, Lcom/stanfy/gsonxml/GsonXmlBuilder;

    invoke-direct {v0}, Lcom/stanfy/gsonxml/GsonXmlBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneResponseUtils;->PARSER_CREATOR:Lcom/stanfy/gsonxml/XmlParserCreator;

    invoke-virtual {v0, v1}, Lcom/stanfy/gsonxml/GsonXmlBuilder;->setXmlParserCreator(Lcom/stanfy/gsonxml/XmlParserCreator;)Lcom/stanfy/gsonxml/GsonXmlBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/stanfy/gsonxml/GsonXmlBuilder;->setTreatNamespaces(Z)Lcom/stanfy/gsonxml/GsonXmlBuilder;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/stanfy/gsonxml/GsonXmlBuilder;->setSameNameLists(Z)Lcom/stanfy/gsonxml/GsonXmlBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/stanfy/gsonxml/GsonXmlBuilder;->create()Lcom/stanfy/gsonxml/GsonXml;

    move-result-object v0

    return-object v0
.end method

.method public static getErrorString(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)Ljava/lang/String;
    .locals 6
    .param p0, "httpResponse"    # Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    .line 218
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getStatusCode()I

    move-result v0

    .line 219
    .local v0, "status":I
    sget-object v1, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneResponseUtils;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "HTTP Response Code: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 220
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "error"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 221
    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 222
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 223
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 226
    .local v1, "result":Ljava/lang/StringBuilder;
    const/4 v3, -0x1

    if-ne v0, v3, :cond_0

    .line 227
    const-string v2, "Unable to get response"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 228
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 231
    :cond_0
    const/4 v3, 0x0

    .line 232
    .local v3, "exception":Lcom/sec/internal/ims/entitlement/softphone/responses/ExceptionResponse;
    const/16 v4, 0xc8

    if-eq v0, v4, :cond_6

    const/16 v4, 0x198

    if-eq v0, v4, :cond_5

    const/16 v4, 0x19b

    if-eq v0, v4, :cond_4

    const/16 v4, 0x19e

    if-eq v0, v4, :cond_3

    const/16 v4, 0x1f4

    if-eq v0, v4, :cond_2

    const/16 v4, 0x190

    if-eq v0, v4, :cond_6

    const/16 v4, 0x191

    if-eq v0, v4, :cond_1

    packed-switch v0, :pswitch_data_0

    packed-switch v0, :pswitch_data_1

    .line 281
    const-string v4, "Unexpected response status."

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_0

    .line 275
    :pswitch_0
    const-string v4, "The server, while acting as a gateway or proxy, did not receive a timely response from the upstream server specified by the URI or some other auxiliary server it needed to access in attempting to complete the request."

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 276
    goto/16 :goto_0

    .line 272
    :pswitch_1
    const-string v4, "The server is currently unable to receive requests; please retry."

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 273
    goto :goto_0

    .line 278
    :pswitch_2
    const-string v4, "The server, while acting as a gateway or proxy, received an invalid response from the upstream server it accessed in attempting to fulfill the request."

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 279
    goto :goto_0

    .line 257
    :pswitch_3
    const-string v4, "A request was made of a resource using a request method not supported by that resource."

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 258
    goto :goto_0

    .line 254
    :pswitch_4
    const-string v4, "The server has not found anything matching the Request-URI."

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 255
    goto :goto_0

    .line 251
    :pswitch_5
    const-string v4, "Access permission error."

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 252
    goto :goto_0

    .line 243
    :cond_1
    nop

    .line 244
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getDataString()Ljava/lang/String;

    move-result-object v4

    const-class v5, Lcom/sec/internal/ims/entitlement/softphone/responses/PolicyExceptionResponse;

    invoke-static {v4, v5}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneResponseUtils;->parseJsonResponse(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/entitlement/softphone/responses/PolicyExceptionResponse;

    .line 245
    .local v4, "response":Lcom/sec/internal/ims/entitlement/softphone/responses/PolicyExceptionResponse;
    if-eqz v4, :cond_7

    iget-object v5, v4, Lcom/sec/internal/ims/entitlement/softphone/responses/PolicyExceptionResponse;->mRequestError:Lcom/sec/internal/ims/entitlement/softphone/responses/PolicyExceptionResponse$RequestError;

    if-eqz v5, :cond_7

    .line 246
    iget-object v5, v4, Lcom/sec/internal/ims/entitlement/softphone/responses/PolicyExceptionResponse;->mRequestError:Lcom/sec/internal/ims/entitlement/softphone/responses/PolicyExceptionResponse$RequestError;

    iget-object v3, v5, Lcom/sec/internal/ims/entitlement/softphone/responses/PolicyExceptionResponse$RequestError;->mException:Lcom/sec/internal/ims/entitlement/softphone/responses/ExceptionResponse;

    goto :goto_0

    .line 269
    .end local v4    # "response":Lcom/sec/internal/ims/entitlement/softphone/responses/PolicyExceptionResponse;
    :cond_2
    const-string v4, "The server encountered an internal error or timed out; please retry."

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 270
    goto :goto_0

    .line 266
    :cond_3
    const-string v4, "The Request-URI is longer than the server is willing to interpret."

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 267
    goto :goto_0

    .line 263
    :cond_4
    const-string v4, "The Content-Length header was not specified."

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 264
    goto :goto_0

    .line 260
    :cond_5
    const-string v4, "The client did not produce a request within the time that the server was prepared to wait."

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 261
    goto :goto_0

    .line 235
    :cond_6
    nop

    .line 236
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getDataString()Ljava/lang/String;

    move-result-object v4

    const-class v5, Lcom/sec/internal/ims/entitlement/softphone/responses/ServiceExceptionResponse;

    invoke-static {v4, v5}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneResponseUtils;->parseJsonResponse(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/entitlement/softphone/responses/ServiceExceptionResponse;

    .line 237
    .local v4, "response":Lcom/sec/internal/ims/entitlement/softphone/responses/ServiceExceptionResponse;
    if-eqz v4, :cond_7

    iget-object v5, v4, Lcom/sec/internal/ims/entitlement/softphone/responses/ServiceExceptionResponse;->mRequestError:Lcom/sec/internal/ims/entitlement/softphone/responses/ServiceExceptionResponse$RequestError;

    if-eqz v5, :cond_7

    .line 238
    iget-object v5, v4, Lcom/sec/internal/ims/entitlement/softphone/responses/ServiceExceptionResponse;->mRequestError:Lcom/sec/internal/ims/entitlement/softphone/responses/ServiceExceptionResponse$RequestError;

    iget-object v3, v5, Lcom/sec/internal/ims/entitlement/softphone/responses/ServiceExceptionResponse$RequestError;->mException:Lcom/sec/internal/ims/entitlement/softphone/responses/ExceptionResponse;

    .line 285
    .end local v4    # "response":Lcom/sec/internal/ims/entitlement/softphone/responses/ServiceExceptionResponse;
    :cond_7
    :goto_0
    if-eqz v3, :cond_9

    .line 286
    iget-object v4, v3, Lcom/sec/internal/ims/entitlement/softphone/responses/ExceptionResponse;->mMessageId:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 287
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v3, Lcom/sec/internal/ims/entitlement/softphone/responses/ExceptionResponse;->mText:Ljava/lang/String;

    .line 288
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 290
    iget-object v2, v3, Lcom/sec/internal/ims/entitlement/softphone/responses/ExceptionResponse;->mVariables:Ljava/lang/String;

    if-eqz v2, :cond_8

    .line 291
    iget-object v2, v3, Lcom/sec/internal/ims/entitlement/softphone/responses/ExceptionResponse;->mVariables:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 293
    :cond_8
    iget-object v2, v3, Lcom/sec/internal/ims/entitlement/softphone/responses/ExceptionResponse;->mValues:Ljava/lang/String;

    if-eqz v2, :cond_a

    .line 294
    iget-object v2, v3, Lcom/sec/internal/ims/entitlement/softphone/responses/ExceptionResponse;->mValues:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 297
    :cond_9
    nop

    .line 298
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getDataString()Ljava/lang/String;

    move-result-object v2

    const-class v4, Lcom/sec/internal/ims/entitlement/softphone/responses/GeneralErrorResponse;

    invoke-static {v2, v4}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneResponseUtils;->parseJsonResponse(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/entitlement/softphone/responses/GeneralErrorResponse;

    .line 299
    .local v2, "response":Lcom/sec/internal/ims/entitlement/softphone/responses/GeneralErrorResponse;
    if-eqz v2, :cond_a

    iget-object v4, v2, Lcom/sec/internal/ims/entitlement/softphone/responses/GeneralErrorResponse;->mError:Ljava/lang/String;

    if-eqz v4, :cond_a

    .line 300
    iget-object v4, v2, Lcom/sec/internal/ims/entitlement/softphone/responses/GeneralErrorResponse;->mError:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 304
    .end local v2    # "response":Lcom/sec/internal/ims/entitlement/softphone/responses/GeneralErrorResponse;
    :cond_a
    :goto_1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2

    :pswitch_data_0
    .packed-switch 0x193
        :pswitch_5
        :pswitch_4
        :pswitch_3
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1f6
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static parseJsonResponse(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;Ljava/lang/Class;I)Ljava/lang/Object;
    .locals 7
    .param p0, "httpResponse"    # Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;
    .param p2, "successCode"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;",
            "Ljava/lang/Class<",
            "TT;>;I)TT;"
        }
    .end annotation

    .line 91
    .local p1, "genericType":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    const/4 v0, 0x0

    .line 92
    .local v0, "response":Ljava/lang/Object;, "TT;"
    const-string v1, "mStatusCode"

    const-string v2, "mReason"

    const/4 v3, 0x0

    const-string v4, "mSuccess"

    if-eqz p0, :cond_2

    .line 93
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getDataString()Ljava/lang/String;

    move-result-object v5

    .line 94
    .local v5, "json":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getStatusCode()I

    move-result v6

    if-ne v6, p2, :cond_1

    .line 95
    invoke-static {v5, p1}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneResponseUtils;->parseJsonResponse(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    .line 96
    sget-object v1, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneResponseUtils;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "parseJsonResponse(): parsed response: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 103
    if-nez v0, :cond_0

    .line 104
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v1

    move-object v0, v1

    goto :goto_0

    .line 112
    :catch_0
    move-exception v1

    goto :goto_1

    .line 110
    :catch_1
    move-exception v1

    goto :goto_2

    .line 108
    :catch_2
    move-exception v1

    goto :goto_3

    .line 106
    :cond_0
    :goto_0
    invoke-virtual {p1, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 107
    .local v1, "field":Ljava/lang/reflect/Field;
    const/4 v2, 0x1

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Field;->setBoolean(Ljava/lang/Object;Z)V
    :try_end_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_0

    .end local v1    # "field":Ljava/lang/reflect/Field;
    goto :goto_4

    .line 113
    .local v1, "e":Ljava/lang/InstantiationException;
    :goto_1
    invoke-virtual {v1}, Ljava/lang/InstantiationException;->printStackTrace()V

    .end local v1    # "e":Ljava/lang/InstantiationException;
    goto :goto_4

    .line 111
    .local v1, "e":Ljava/lang/NoSuchFieldException;
    :goto_2
    invoke-virtual {v1}, Ljava/lang/NoSuchFieldException;->printStackTrace()V

    .end local v1    # "e":Ljava/lang/NoSuchFieldException;
    goto :goto_4

    .line 109
    .local v1, "e":Ljava/lang/IllegalAccessException;
    :goto_3
    invoke-virtual {v1}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    .line 114
    .end local v1    # "e":Ljava/lang/IllegalAccessException;
    :goto_4
    goto :goto_6

    .line 117
    :cond_1
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v6

    move-object v0, v6

    .line 118
    invoke-virtual {p1, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    .line 119
    .local v4, "field":Ljava/lang/reflect/Field;
    invoke-virtual {v4, v0, v3}, Ljava/lang/reflect/Field;->setBoolean(Ljava/lang/Object;Z)V

    .line 120
    invoke-virtual {p1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 121
    .end local v4    # "field":Ljava/lang/reflect/Field;
    .local v2, "field":Ljava/lang/reflect/Field;
    invoke-static {p0}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneResponseUtils;->getErrorString(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 122
    invoke-virtual {p1, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 123
    .end local v2    # "field":Ljava/lang/reflect/Field;
    .local v1, "field":Ljava/lang/reflect/Field;
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getStatusCode()I

    move-result v2

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V
    :try_end_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_5
    .catch Ljava/lang/NoSuchFieldException; {:try_start_1 .. :try_end_1} :catch_4
    .catch Ljava/lang/InstantiationException; {:try_start_1 .. :try_end_1} :catch_3

    .end local v1    # "field":Ljava/lang/reflect/Field;
    goto :goto_5

    .line 128
    :catch_3
    move-exception v1

    .line 129
    .local v1, "e":Ljava/lang/InstantiationException;
    invoke-virtual {v1}, Ljava/lang/InstantiationException;->printStackTrace()V

    goto :goto_6

    .line 126
    .end local v1    # "e":Ljava/lang/InstantiationException;
    :catch_4
    move-exception v1

    .line 127
    .local v1, "e":Ljava/lang/NoSuchFieldException;
    invoke-virtual {v1}, Ljava/lang/NoSuchFieldException;->printStackTrace()V

    .end local v1    # "e":Ljava/lang/NoSuchFieldException;
    goto :goto_5

    .line 124
    :catch_5
    move-exception v1

    .line 125
    .local v1, "e":Ljava/lang/IllegalAccessException;
    invoke-virtual {v1}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    .line 130
    .end local v1    # "e":Ljava/lang/IllegalAccessException;
    :goto_5
    nop

    .line 132
    .end local v5    # "json":Ljava/lang/String;
    :goto_6
    goto :goto_8

    .line 134
    :cond_2
    :try_start_2
    invoke-virtual {p1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v5

    move-object v0, v5

    .line 135
    invoke-virtual {p1, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    .line 136
    .restart local v4    # "field":Ljava/lang/reflect/Field;
    invoke-virtual {v4, v0, v3}, Ljava/lang/reflect/Field;->setBoolean(Ljava/lang/Object;Z)V

    .line 137
    invoke-virtual {p1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 138
    .end local v4    # "field":Ljava/lang/reflect/Field;
    .restart local v2    # "field":Ljava/lang/reflect/Field;
    const-string v4, "Null response"

    invoke-virtual {v2, v0, v4}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 139
    invoke-virtual {p1, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 140
    .end local v2    # "field":Ljava/lang/reflect/Field;
    .local v1, "field":Ljava/lang/reflect/Field;
    invoke-virtual {v1, v0, v3}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V
    :try_end_2
    .catch Ljava/lang/IllegalAccessException; {:try_start_2 .. :try_end_2} :catch_8
    .catch Ljava/lang/NoSuchFieldException; {:try_start_2 .. :try_end_2} :catch_7
    .catch Ljava/lang/InstantiationException; {:try_start_2 .. :try_end_2} :catch_6

    .end local v1    # "field":Ljava/lang/reflect/Field;
    goto :goto_7

    .line 145
    :catch_6
    move-exception v1

    .line 146
    .local v1, "e":Ljava/lang/InstantiationException;
    invoke-virtual {v1}, Ljava/lang/InstantiationException;->printStackTrace()V

    goto :goto_8

    .line 143
    .end local v1    # "e":Ljava/lang/InstantiationException;
    :catch_7
    move-exception v1

    .line 144
    .local v1, "e":Ljava/lang/NoSuchFieldException;
    invoke-virtual {v1}, Ljava/lang/NoSuchFieldException;->printStackTrace()V

    .end local v1    # "e":Ljava/lang/NoSuchFieldException;
    goto :goto_7

    .line 141
    :catch_8
    move-exception v1

    .line 142
    .local v1, "e":Ljava/lang/IllegalAccessException;
    invoke-virtual {v1}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    .line 147
    .end local v1    # "e":Ljava/lang/IllegalAccessException;
    :goto_7
    nop

    .line 149
    :goto_8
    return-object v0
.end method

.method public static parseJsonResponse(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 6
    .param p0, "json"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 57
    .local p1, "genericType":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 58
    return-object v0

    .line 60
    :cond_0
    new-instance v1, Lcom/google/gson/JsonParser;

    invoke-direct {v1}, Lcom/google/gson/JsonParser;-><init>()V

    .line 61
    .local v1, "parser":Lcom/google/gson/JsonParser;
    new-instance v2, Lcom/google/gson/Gson;

    invoke-direct {v2}, Lcom/google/gson/Gson;-><init>()V

    .line 63
    .local v2, "gson":Lcom/google/gson/Gson;
    :try_start_0
    invoke-virtual {v1, p0}, Lcom/google/gson/JsonParser;->parse(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v3

    .line 64
    .local v3, "element":Lcom/google/gson/JsonElement;
    invoke-virtual {v2, v3, p1}, Lcom/google/gson/Gson;->fromJson(Lcom/google/gson/JsonElement;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 65
    .end local v3    # "element":Lcom/google/gson/JsonElement;
    :catch_0
    move-exception v3

    .line 66
    .local v3, "e":Lcom/google/gson/JsonSyntaxException;
    sget-object v4, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneResponseUtils;->LOG_TAG:Ljava/lang/String;

    const-string v5, "cannot parse result"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 67
    invoke-virtual {v3}, Lcom/google/gson/JsonSyntaxException;->printStackTrace()V

    .line 69
    .end local v3    # "e":Lcom/google/gson/JsonSyntaxException;
    return-object v0
.end method

.method public static parseXmlResponse(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;Ljava/lang/Class;IZ)Ljava/lang/Object;
    .locals 6
    .param p0, "httpResponse"    # Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;
    .param p2, "successCode"    # I
    .param p3, "namespaces"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;",
            "Ljava/lang/Class<",
            "TT;>;IZ)TT;"
        }
    .end annotation

    .line 153
    .local p1, "genericType":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    const/4 v0, 0x0

    .line 154
    .local v0, "response":Ljava/lang/Object;, "TT;"
    const-string v1, "mStatusCode"

    const-string v2, "mReason"

    const/4 v3, 0x0

    const-string v4, "mSuccess"

    if-eqz p0, :cond_2

    .line 155
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getStatusCode()I

    move-result v5

    if-ne v5, p2, :cond_1

    .line 156
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getDataString()Ljava/lang/String;

    move-result-object v1

    .line 160
    .local v1, "xml":Ljava/lang/String;
    invoke-static {v1, p1, p3}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneResponseUtils;->parseXmlResponse(Ljava/lang/String;Ljava/lang/Class;Z)Ljava/lang/Object;

    move-result-object v0

    .line 167
    if-nez v0, :cond_0

    .line 168
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v2

    move-object v0, v2

    goto :goto_0

    .line 176
    :catch_0
    move-exception v2

    goto :goto_1

    .line 174
    :catch_1
    move-exception v2

    goto :goto_2

    .line 172
    :catch_2
    move-exception v2

    goto :goto_3

    .line 170
    :cond_0
    :goto_0
    invoke-virtual {p1, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 171
    .local v2, "field":Ljava/lang/reflect/Field;
    const/4 v3, 0x1

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Field;->setBoolean(Ljava/lang/Object;Z)V
    :try_end_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_0

    .end local v2    # "field":Ljava/lang/reflect/Field;
    goto :goto_4

    .line 177
    .local v2, "e":Ljava/lang/InstantiationException;
    :goto_1
    invoke-virtual {v2}, Ljava/lang/InstantiationException;->printStackTrace()V

    goto :goto_5

    .line 175
    .local v2, "e":Ljava/lang/NoSuchFieldException;
    :goto_2
    invoke-virtual {v2}, Ljava/lang/NoSuchFieldException;->printStackTrace()V

    .end local v2    # "e":Ljava/lang/NoSuchFieldException;
    goto :goto_4

    .line 173
    .local v2, "e":Ljava/lang/IllegalAccessException;
    :goto_3
    invoke-virtual {v2}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    .line 178
    .end local v2    # "e":Ljava/lang/IllegalAccessException;
    :goto_4
    nop

    .line 179
    .end local v1    # "xml":Ljava/lang/String;
    :goto_5
    goto :goto_8

    .line 181
    :cond_1
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v5

    move-object v0, v5

    .line 182
    invoke-virtual {p1, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    .line 183
    .local v4, "field":Ljava/lang/reflect/Field;
    invoke-virtual {v4, v0, v3}, Ljava/lang/reflect/Field;->setBoolean(Ljava/lang/Object;Z)V

    .line 184
    invoke-virtual {p1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 185
    .end local v4    # "field":Ljava/lang/reflect/Field;
    .local v2, "field":Ljava/lang/reflect/Field;
    invoke-static {p0}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneResponseUtils;->getErrorString(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 186
    invoke-virtual {p1, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 187
    .end local v2    # "field":Ljava/lang/reflect/Field;
    .local v1, "field":Ljava/lang/reflect/Field;
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getStatusCode()I

    move-result v2

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V
    :try_end_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_5
    .catch Ljava/lang/NoSuchFieldException; {:try_start_1 .. :try_end_1} :catch_4
    .catch Ljava/lang/InstantiationException; {:try_start_1 .. :try_end_1} :catch_3

    .end local v1    # "field":Ljava/lang/reflect/Field;
    goto :goto_6

    .line 192
    :catch_3
    move-exception v1

    .line 193
    .local v1, "e":Ljava/lang/InstantiationException;
    invoke-virtual {v1}, Ljava/lang/InstantiationException;->printStackTrace()V

    .end local v1    # "e":Ljava/lang/InstantiationException;
    goto :goto_6

    .line 190
    :catch_4
    move-exception v1

    .line 191
    .local v1, "e":Ljava/lang/NoSuchFieldException;
    invoke-virtual {v1}, Ljava/lang/NoSuchFieldException;->printStackTrace()V

    .end local v1    # "e":Ljava/lang/NoSuchFieldException;
    goto :goto_6

    .line 188
    :catch_5
    move-exception v1

    .line 189
    .local v1, "e":Ljava/lang/IllegalAccessException;
    invoke-virtual {v1}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    .line 194
    .end local v1    # "e":Ljava/lang/IllegalAccessException;
    :goto_6
    goto :goto_8

    .line 198
    :cond_2
    :try_start_2
    invoke-virtual {p1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v5

    move-object v0, v5

    .line 199
    invoke-virtual {p1, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    .line 200
    .restart local v4    # "field":Ljava/lang/reflect/Field;
    invoke-virtual {v4, v0, v3}, Ljava/lang/reflect/Field;->setBoolean(Ljava/lang/Object;Z)V

    .line 201
    invoke-virtual {p1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 202
    .end local v4    # "field":Ljava/lang/reflect/Field;
    .restart local v2    # "field":Ljava/lang/reflect/Field;
    const-string v4, "Null response"

    invoke-virtual {v2, v0, v4}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 203
    invoke-virtual {p1, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 204
    .end local v2    # "field":Ljava/lang/reflect/Field;
    .local v1, "field":Ljava/lang/reflect/Field;
    invoke-virtual {v1, v0, v3}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V
    :try_end_2
    .catch Ljava/lang/IllegalAccessException; {:try_start_2 .. :try_end_2} :catch_8
    .catch Ljava/lang/NoSuchFieldException; {:try_start_2 .. :try_end_2} :catch_7
    .catch Ljava/lang/InstantiationException; {:try_start_2 .. :try_end_2} :catch_6

    .end local v1    # "field":Ljava/lang/reflect/Field;
    goto :goto_7

    .line 209
    :catch_6
    move-exception v1

    .line 210
    .local v1, "e":Ljava/lang/InstantiationException;
    invoke-virtual {v1}, Ljava/lang/InstantiationException;->printStackTrace()V

    goto :goto_8

    .line 207
    .end local v1    # "e":Ljava/lang/InstantiationException;
    :catch_7
    move-exception v1

    .line 208
    .local v1, "e":Ljava/lang/NoSuchFieldException;
    invoke-virtual {v1}, Ljava/lang/NoSuchFieldException;->printStackTrace()V

    .end local v1    # "e":Ljava/lang/NoSuchFieldException;
    goto :goto_7

    .line 205
    :catch_8
    move-exception v1

    .line 206
    .local v1, "e":Ljava/lang/IllegalAccessException;
    invoke-virtual {v1}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    .line 211
    .end local v1    # "e":Ljava/lang/IllegalAccessException;
    :goto_7
    nop

    .line 213
    :goto_8
    return-object v0
.end method

.method public static parseXmlResponse(Ljava/lang/String;Ljava/lang/Class;Z)Ljava/lang/Object;
    .locals 4
    .param p0, "xml"    # Ljava/lang/String;
    .param p2, "namespaces"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TT;>;Z)TT;"
        }
    .end annotation

    .line 77
    .local p1, "genericType":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 78
    return-object v0

    .line 81
    :cond_0
    :try_start_0
    invoke-static {p2}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneResponseUtils;->createGsonXml(Z)Lcom/stanfy/gsonxml/GsonXml;

    move-result-object v1

    .line 82
    .local v1, "gsonXml":Lcom/stanfy/gsonxml/GsonXml;
    invoke-virtual {v1, p0, p1}, Lcom/stanfy/gsonxml/GsonXml;->fromXml(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 83
    .end local v1    # "gsonXml":Lcom/stanfy/gsonxml/GsonXml;
    :catch_0
    move-exception v1

    .line 84
    .local v1, "e":Ljava/lang/Exception;
    sget-object v2, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneResponseUtils;->LOG_TAG:Ljava/lang/String;

    const-string v3, "cannot parse result"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 87
    .end local v1    # "e":Ljava/lang/Exception;
    return-object v0
.end method
