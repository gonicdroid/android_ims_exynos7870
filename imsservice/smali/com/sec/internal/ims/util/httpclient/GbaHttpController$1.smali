.class Lcom/sec/internal/ims/util/httpclient/GbaHttpController$1;
.super Ljava/lang/Object;
.source "GbaHttpController.java"

# interfaces
.implements Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->execute(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/util/httpclient/GbaHttpController;

.field final synthetic val$requestParams:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/util/httpclient/GbaHttpController;Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/util/httpclient/GbaHttpController;

    .line 113
    iput-object p1, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$1;->this$0:Lcom/sec/internal/ims/util/httpclient/GbaHttpController;

    iput-object p2, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$1;->val$requestParams:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)V
    .locals 22
    .param p1, "result"    # Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    .line 116
    move-object/from16 v1, p0

    move-object/from16 v9, p1

    if-nez v9, :cond_0

    .line 117
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v2, "execute(): onComplete: response build failure"

    invoke-static {v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 118
    iget-object v0, v1, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$1;->val$requestParams:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getCallback()Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;

    move-result-object v0

    new-instance v2, Ljava/io/IOException;

    const-string v3, "okhttp response build failure"

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v2}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;->onFail(Ljava/io/IOException;)V

    .line 119
    return-void

    .line 121
    :cond_0
    iget-object v0, v1, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$1;->this$0:Lcom/sec/internal/ims/util/httpclient/GbaHttpController;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-static {v0, v2, v3}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->access$100(Lcom/sec/internal/ims/util/httpclient/GbaHttpController;Ljava/lang/String;I)V

    .line 123
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getStatusCode()I

    move-result v10

    .line 124
    .local v10, "statusCode":I
    const/16 v0, 0x191

    if-ne v10, v0, :cond_8

    iget-object v2, v1, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$1;->this$0:Lcom/sec/internal/ims/util/httpclient/GbaHttpController;

    iget-object v3, v1, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$1;->val$requestParams:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->access$200(Lcom/sec/internal/ims/util/httpclient/GbaHttpController;Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 125
    iget-object v2, v1, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$1;->val$requestParams:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getPhoneId()I

    move-result v2

    invoke-static {v0, v2}, Lcom/sec/internal/ims/ss/UtUtils;->isNeedCSFB(II)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 126
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v2, "Special case: TIM operator requires CSFB for 401."

    invoke-static {v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 127
    const/16 v0, 0x193

    invoke-virtual {v9, v0}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->setStatusCode(I)V

    .line 128
    iget-object v0, v1, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$1;->val$requestParams:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getCallback()Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;

    move-result-object v0

    invoke-interface {v0, v9}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;->onComplete(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)V

    .line 129
    return-void

    .line 132
    :cond_1
    new-instance v0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$LastAuthInfo;

    const/4 v2, 0x0

    invoke-direct {v0, v2}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$LastAuthInfo;-><init>(Lcom/sec/internal/ims/util/httpclient/GbaHttpController$1;)V

    move-object v11, v0

    .line 133
    .local v11, "newLastAuthInfo":Lcom/sec/internal/ims/util/httpclient/GbaHttpController$LastAuthInfo;
    new-instance v0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;-><init>()V

    move-object v12, v0

    .line 134
    .local v12, "digestAuth":Lcom/sec/internal/ims/util/httpclient/DigestAuth;
    iput-object v12, v11, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$LastAuthInfo;->digestAuth:Lcom/sec/internal/ims/util/httpclient/DigestAuth;

    .line 135
    iput-object v9, v11, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$LastAuthInfo;->lastNafResult:Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    .line 136
    iget-object v0, v1, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$1;->this$0:Lcom/sec/internal/ims/util/httpclient/GbaHttpController;

    invoke-static {v0}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->access$500(Lcom/sec/internal/ims/util/httpclient/GbaHttpController;)Ljava/util/HashMap;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, v1, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$1;->this$0:Lcom/sec/internal/ims/util/httpclient/GbaHttpController;

    iget-object v4, v1, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$1;->val$requestParams:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    invoke-virtual {v4}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getUrl()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->access$400(Lcom/sec/internal/ims/util/httpclient/GbaHttpController;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v1, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$1;->val$requestParams:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    invoke-virtual {v3}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getPhoneId()I

    move-result v3

    invoke-static {v3}, Lcom/sec/internal/ims/config/ImsUtil;->getSubId(I)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 140
    :try_start_0
    new-instance v0, Ljava/net/URL;

    iget-object v2, v1, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$1;->val$requestParams:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getUrl()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_0

    .line 144
    .local v0, "url":Ljava/net/URL;
    nop

    .line 146
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getHeaders()Ljava/util/Map;

    move-result-object v13

    .line 147
    .local v13, "responseHeader":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    const-string v2, "WWW-Authenticate"

    invoke-interface {v13, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 148
    .local v3, "wwwAuthHeaders":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-eqz v3, :cond_3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    if-nez v4, :cond_2

    goto :goto_0

    :cond_2
    move-object v14, v3

    goto :goto_1

    .line 149
    :cond_3
    :goto_0
    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v13, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Ljava/util/List;

    move-object v14, v3

    .line 151
    .end local v3    # "wwwAuthHeaders":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v14, "wwwAuthHeaders":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :goto_1
    if-eqz v14, :cond_7

    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_4

    goto/16 :goto_3

    .line 156
    :cond_4
    new-instance v2, Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;

    invoke-direct {v2}, Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;-><init>()V

    move-object v15, v2

    .line 157
    .local v15, "wwwAuthHeaderParser":Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;
    const/4 v2, 0x0

    invoke-interface {v14, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    move-object v8, v3

    check-cast v8, Ljava/lang/String;

    .line 158
    .local v8, "headerValue":Ljava/lang/String;
    invoke-virtual {v15, v8}, Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;->parseHeaderValue(Ljava/lang/String;)Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;

    move-result-object v16

    .line 159
    .local v16, "wwwAuthParsedHeader":Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;
    invoke-virtual/range {v16 .. v16}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->getRealm()Ljava/lang/String;

    move-result-object v7

    .line 161
    .local v7, "realm":Ljava/lang/String;
    const-string v3, "3GPP-bootstrapping"

    invoke-virtual {v7, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 162
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->access$000()Ljava/lang/String;

    move-result-object v3

    const-string v4, "GBA process start"

    invoke-static {v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 164
    iget-object v3, v1, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$1;->val$requestParams:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    invoke-virtual {v3}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getIpVersion()I

    move-result v3

    if-lez v3, :cond_5

    .line 165
    iget-object v3, v1, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$1;->val$requestParams:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    invoke-virtual {v3}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getDns()Lcom/squareup/okhttp/Dns;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/util/httpclient/DnsController;

    .line 166
    .local v3, "dns":Lcom/sec/internal/ims/util/httpclient/DnsController;
    invoke-virtual {v3, v2}, Lcom/sec/internal/ims/util/httpclient/DnsController;->setNaf(Z)V

    .line 167
    iget-object v2, v1, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$1;->val$requestParams:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->setDns(Lcom/squareup/okhttp/Dns;)V

    .line 169
    .end local v3    # "dns":Lcom/sec/internal/ims/util/httpclient/DnsController;
    :cond_5
    iget-object v2, v1, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$1;->this$0:Lcom/sec/internal/ims/util/httpclient/GbaHttpController;

    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getGbaService()Lcom/sec/internal/ims/gba/GbaServiceModule;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->access$602(Lcom/sec/internal/ims/util/httpclient/GbaHttpController;Lcom/sec/internal/ims/gba/GbaServiceModule;)Lcom/sec/internal/ims/gba/GbaServiceModule;

    .line 170
    iget-object v2, v1, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$1;->this$0:Lcom/sec/internal/ims/util/httpclient/GbaHttpController;

    invoke-static {v2}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->access$600(Lcom/sec/internal/ims/util/httpclient/GbaHttpController;)Lcom/sec/internal/ims/gba/GbaServiceModule;

    move-result-object v2

    iget-object v3, v1, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$1;->val$requestParams:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    new-instance v4, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$1$1;

    invoke-direct {v4, v1, v0, v9}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$1$1;-><init>(Lcom/sec/internal/ims/util/httpclient/GbaHttpController$1;Ljava/net/URL;Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)V

    invoke-virtual {v2, v3, v7, v9, v4}, Lcom/sec/internal/ims/gba/GbaServiceModule;->getBtidAndGbaKey(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;Ljava/lang/String;Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;Lcom/sec/internal/ims/gba/GbaServiceModule$GbaCallback;)V

    .line 187
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->access$000()Ljava/lang/String;

    move-result-object v2

    const-string v3, "GBA process end"

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 189
    :cond_6
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->access$000()Ljava/lang/String;

    move-result-object v2

    const-string v3, "HTTP digest without GBA"

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 190
    iget-object v2, v1, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$1;->val$requestParams:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getUserName()Ljava/lang/String;

    move-result-object v17

    .line 191
    .local v17, "username":Ljava/lang/String;
    iget-object v2, v1, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$1;->val$requestParams:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getPassword()Ljava/lang/String;

    move-result-object v18

    .line 192
    .local v18, "password":Ljava/lang/String;
    iget-object v2, v1, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$1;->this$0:Lcom/sec/internal/ims/util/httpclient/GbaHttpController;

    iget-object v4, v1, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$1;->val$requestParams:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    const/16 v19, 0x0

    move-object v3, v0

    move-object/from16 v5, p1

    move-object/from16 v6, v17

    move-object/from16 v20, v7

    .end local v7    # "realm":Ljava/lang/String;
    .local v20, "realm":Ljava/lang/String;
    move-object/from16 v7, v18

    move-object/from16 v21, v8

    .end local v8    # "headerValue":Ljava/lang/String;
    .local v21, "headerValue":Ljava/lang/String;
    move/from16 v8, v19

    invoke-static/range {v2 .. v8}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->access$700(Lcom/sec/internal/ims/util/httpclient/GbaHttpController;Ljava/net/URL;Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 194
    .end local v0    # "url":Ljava/net/URL;
    .end local v11    # "newLastAuthInfo":Lcom/sec/internal/ims/util/httpclient/GbaHttpController$LastAuthInfo;
    .end local v12    # "digestAuth":Lcom/sec/internal/ims/util/httpclient/DigestAuth;
    .end local v13    # "responseHeader":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    .end local v14    # "wwwAuthHeaders":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v15    # "wwwAuthHeaderParser":Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;
    .end local v16    # "wwwAuthParsedHeader":Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;
    .end local v17    # "username":Ljava/lang/String;
    .end local v18    # "password":Ljava/lang/String;
    .end local v20    # "realm":Ljava/lang/String;
    .end local v21    # "headerValue":Ljava/lang/String;
    :goto_2
    goto :goto_4

    .line 152
    .restart local v0    # "url":Ljava/net/URL;
    .restart local v11    # "newLastAuthInfo":Lcom/sec/internal/ims/util/httpclient/GbaHttpController$LastAuthInfo;
    .restart local v12    # "digestAuth":Lcom/sec/internal/ims/util/httpclient/DigestAuth;
    .restart local v13    # "responseHeader":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    .restart local v14    # "wwwAuthHeaders":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_7
    :goto_3
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->access$000()Ljava/lang/String;

    move-result-object v2

    const-string v3, "execute(): onComplete: missing header: WWW-Authenticate"

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 153
    iget-object v2, v1, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$1;->val$requestParams:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getCallback()Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;

    move-result-object v2

    invoke-interface {v2, v9}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;->onComplete(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)V

    .line 154
    return-void

    .line 141
    .end local v0    # "url":Ljava/net/URL;
    .end local v13    # "responseHeader":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    .end local v14    # "wwwAuthHeaders":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :catch_0
    move-exception v0

    .line 142
    .local v0, "e":Ljava/net/MalformedURLException;
    invoke-virtual {v0}, Ljava/net/MalformedURLException;->printStackTrace()V

    .line 143
    return-void

    .line 195
    .end local v0    # "e":Ljava/net/MalformedURLException;
    .end local v11    # "newLastAuthInfo":Lcom/sec/internal/ims/util/httpclient/GbaHttpController$LastAuthInfo;
    .end local v12    # "digestAuth":Lcom/sec/internal/ims/util/httpclient/DigestAuth;
    :cond_8
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v2, "NO GBA process"

    invoke-static {v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 196
    iget-object v0, v1, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$1;->val$requestParams:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getCallback()Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;

    move-result-object v0

    invoke-interface {v0, v9}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;->onComplete(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)V

    .line 198
    :goto_4
    return-void
.end method

.method public onFail(Ljava/io/IOException;)V
    .locals 1
    .param p1, "arg1"    # Ljava/io/IOException;

    .line 202
    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$1;->val$requestParams:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getCallback()Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;->onFail(Ljava/io/IOException;)V

    .line 203
    return-void
.end method
