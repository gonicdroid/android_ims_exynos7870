.class Lcom/sec/internal/ims/util/httpclient/GbaHttpController$5;
.super Ljava/lang/Object;
.source "GbaHttpController.java"

# interfaces
.implements Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->sendBsfRequestWithAuthorization(Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;Ljava/lang/String;Ljava/lang/String;[B[BZLcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/util/httpclient/GbaHttpController;

.field final synthetic val$akakeys:Lcom/sec/internal/ims/gba/GbaServiceModule$GbaData;

.field final synthetic val$gbaType:[B

.field final synthetic val$isGbaSupported:Z

.field final synthetic val$nafId:[B

.field final synthetic val$requestParams:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

.field final synthetic val$wwwAuthParsedHeader:Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/util/httpclient/GbaHttpController;ZLcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;[B[BLcom/sec/internal/ims/gba/GbaServiceModule$GbaData;Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/util/httpclient/GbaHttpController;

    .line 612
    iput-object p1, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$5;->this$0:Lcom/sec/internal/ims/util/httpclient/GbaHttpController;

    iput-boolean p2, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$5;->val$isGbaSupported:Z

    iput-object p3, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$5;->val$wwwAuthParsedHeader:Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;

    iput-object p4, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$5;->val$gbaType:[B

    iput-object p5, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$5;->val$nafId:[B

    iput-object p6, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$5;->val$akakeys:Lcom/sec/internal/ims/gba/GbaServiceModule$GbaData;

    iput-object p7, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$5;->val$requestParams:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)V
    .locals 14
    .param p1, "result"    # Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    .line 615
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 616
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->access$000()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "sendBsfRequestWithAuthorization(): onComplete: response build failure"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 617
    iget-object v1, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$5;->this$0:Lcom/sec/internal/ims/util/httpclient/GbaHttpController;

    iget-boolean v2, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$5;->val$isGbaSupported:Z

    invoke-static {v1, v0, v0, v2, p1}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->access$800(Lcom/sec/internal/ims/util/httpclient/GbaHttpController;Ljava/lang/String;Ljava/lang/String;ZLcom/sec/internal/ims/util/httpclient/HttpResponseParams;)V

    .line 618
    return-void

    .line 620
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$5;->this$0:Lcom/sec/internal/ims/util/httpclient/GbaHttpController;

    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->access$100(Lcom/sec/internal/ims/util/httpclient/GbaHttpController;Ljava/lang/String;I)V

    .line 622
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getStatusCode()I

    move-result v1

    .line 623
    .local v1, "statusCode":I
    const/16 v2, 0xc8

    if-eq v1, v2, :cond_1

    .line 624
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->access$000()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "sendBsfRequestWithAuthorization(): onComplete: response code: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 625
    iget-object v2, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$5;->this$0:Lcom/sec/internal/ims/util/httpclient/GbaHttpController;

    iget-boolean v3, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$5;->val$isGbaSupported:Z

    invoke-static {v2, v0, v0, v3, p1}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->access$800(Lcom/sec/internal/ims/util/httpclient/GbaHttpController;Ljava/lang/String;Ljava/lang/String;ZLcom/sec/internal/ims/util/httpclient/HttpResponseParams;)V

    .line 626
    return-void

    .line 629
    :cond_1
    const-class v2, Lcom/sec/internal/ims/gba/BsfResponse;

    const/4 v3, 0x0

    invoke-static {p1, v2, v3}, Lcom/sec/internal/ims/util/httpclient/HttpResponseUtils;->parseXmlResponse(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;Ljava/lang/Class;Z)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/gba/BsfResponse;

    .line 630
    .local v2, "response":Lcom/sec/internal/ims/gba/BsfResponse;
    if-nez v2, :cond_2

    .line 631
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->access$000()Ljava/lang/String;

    move-result-object v3

    const-string/jumbo v4, "sendBsfRequestWithAuthorization(): onComplete: parseXmlResponse failure"

    invoke-static {v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 632
    iget-object v3, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$5;->this$0:Lcom/sec/internal/ims/util/httpclient/GbaHttpController;

    iget-boolean v4, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$5;->val$isGbaSupported:Z

    invoke-static {v3, v0, v0, v4, p1}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->access$800(Lcom/sec/internal/ims/util/httpclient/GbaHttpController;Ljava/lang/String;Ljava/lang/String;ZLcom/sec/internal/ims/util/httpclient/HttpResponseParams;)V

    .line 633
    return-void

    .line 635
    :cond_2
    invoke-virtual {v2}, Lcom/sec/internal/ims/gba/BsfResponse;->getBtid()Ljava/lang/String;

    move-result-object v0

    .line 636
    .local v0, "btid":Ljava/lang/String;
    invoke-virtual {v2}, Lcom/sec/internal/ims/gba/BsfResponse;->getLifetime()Ljava/lang/String;

    move-result-object v3

    .line 637
    .local v3, "lifetime":Ljava/lang/String;
    iget-object v4, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$5;->this$0:Lcom/sec/internal/ims/util/httpclient/GbaHttpController;

    invoke-static {v4}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->access$500(Lcom/sec/internal/ims/util/httpclient/GbaHttpController;)Ljava/util/HashMap;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$5;->this$0:Lcom/sec/internal/ims/util/httpclient/GbaHttpController;

    iget-object v7, v6, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->request:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    invoke-virtual {v7}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getUrl()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->access$400(Lcom/sec/internal/ims/util/httpclient/GbaHttpController;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$5;->this$0:Lcom/sec/internal/ims/util/httpclient/GbaHttpController;

    iget-object v6, v6, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->request:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    invoke-virtual {v6}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getPhoneId()I

    move-result v6

    invoke-static {v6}, Lcom/sec/internal/ims/config/ImsUtil;->getSubId(I)I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$LastAuthInfo;

    .line 638
    .local v4, "lastAuthInfo":Lcom/sec/internal/ims/util/httpclient/GbaHttpController$LastAuthInfo;
    if-eqz v4, :cond_3

    .line 639
    iput-object v3, v4, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$LastAuthInfo;->LifeTime:Ljava/lang/String;

    .line 641
    :cond_3
    iget-object v5, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$5;->this$0:Lcom/sec/internal/ims/util/httpclient/GbaHttpController;

    invoke-static {v5}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->access$600(Lcom/sec/internal/ims/util/httpclient/GbaHttpController;)Lcom/sec/internal/ims/gba/GbaServiceModule;

    move-result-object v5

    iget-object v6, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$5;->val$wwwAuthParsedHeader:Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;

    invoke-virtual {v6}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->getNonce()Ljava/lang/String;

    move-result-object v8

    iget-object v9, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$5;->val$gbaType:[B

    iget-object v10, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$5;->val$nafId:[B

    iget-object v11, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$5;->val$akakeys:Lcom/sec/internal/ims/gba/GbaServiceModule$GbaData;

    iget-object v6, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$5;->val$requestParams:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    invoke-virtual {v6}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getUseTls()Z

    move-result v12

    iget-object v6, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$5;->val$requestParams:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    invoke-virtual {v6}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getPhoneId()I

    move-result v13

    move-object v6, v0

    move-object v7, v3

    invoke-virtual/range {v5 .. v13}, Lcom/sec/internal/ims/gba/GbaServiceModule;->storeGbaDataAndGenerateKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[B[BLcom/sec/internal/ims/gba/GbaServiceModule$GbaData;ZI)Ljava/lang/String;

    move-result-object v5

    .line 642
    .local v5, "gbaKey":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->access$000()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "sendBsfRequestWithAuthorization(): btid: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ", gbaKey: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 643
    iget-object v6, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$5;->this$0:Lcom/sec/internal/ims/util/httpclient/GbaHttpController;

    iget-boolean v7, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$5;->val$isGbaSupported:Z

    invoke-static {v6, v0, v5, v7, p1}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->access$800(Lcom/sec/internal/ims/util/httpclient/GbaHttpController;Ljava/lang/String;Ljava/lang/String;ZLcom/sec/internal/ims/util/httpclient/HttpResponseParams;)V

    .line 644
    return-void
.end method

.method public onFail(Ljava/io/IOException;)V
    .locals 3
    .param p1, "arg1"    # Ljava/io/IOException;

    .line 648
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "GBA: The Second time Bsf request onFail: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 649
    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/GbaHttpController$5;->this$0:Lcom/sec/internal/ims/util/httpclient/GbaHttpController;

    invoke-static {v0, p1}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->access$1000(Lcom/sec/internal/ims/util/httpclient/GbaHttpController;Ljava/io/IOException;)V

    .line 650
    return-void
.end method
