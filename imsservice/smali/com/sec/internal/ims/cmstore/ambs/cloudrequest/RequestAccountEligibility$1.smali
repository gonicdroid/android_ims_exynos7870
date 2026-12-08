.class Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccountEligibility$1;
.super Ljava/lang/Object;
.source "RequestAccountEligibility.java"

# interfaces
.implements Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccountEligibility;-><init>(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccountEligibility;

.field final synthetic val$callFlowListener:Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;

.field final synthetic val$httpInterface:Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccountEligibility;Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccountEligibility;

    .line 36
    iput-object p1, p0, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccountEligibility$1;->this$0:Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccountEligibility;

    iput-object p2, p0, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccountEligibility$1;->val$callFlowListener:Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;

    iput-object p3, p0, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccountEligibility$1;->val$httpInterface:Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)V
    .locals 8
    .param p1, "result"    # Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    .line 40
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getDataString()Ljava/lang/String;

    move-result-object v0

    .line 42
    .local v0, "strbody":Ljava/lang/String;
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getStatusCode()I

    move-result v1

    const/16 v2, 0x1f7

    if-eq v1, v2, :cond_2

    .line 43
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getStatusCode()I

    move-result v1

    const/16 v2, 0x1ad

    if-ne v1, v2, :cond_0

    goto :goto_1

    .line 52
    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getStatusCode()I

    move-result v1

    const/16 v2, 0xc8

    if-ne v1, v2, :cond_3

    .line 53
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 56
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 57
    .local v1, "jsonRoot":Lorg/json/JSONObject;
    const-string/jumbo v2, "serviceEligibilityList"

    .line 58
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 59
    .local v2, "jsonList":Lorg/json/JSONObject;
    const-string/jumbo v3, "serviceEligibility"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 60
    .local v3, "jsonArray":Lorg/json/JSONArray;
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 61
    .local v4, "jsonEligibility":Lorg/json/JSONObject;
    const-string v5, "isEligible"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v5

    .line 63
    .local v5, "isEligible":Z
    if-eqz v5, :cond_1

    .line 64
    iget-object v6, p0, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccountEligibility$1;->this$0:Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccountEligibility;

    invoke-static {v6}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccountEligibility;->access$200(Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccountEligibility;)V

    goto :goto_0

    .line 66
    :cond_1
    invoke-static {}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccountEligibility;->access$100()Ljava/lang/String;

    move-result-object v6

    const-string v7, "account not eligible"

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 67
    iget-object v6, p0, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccountEligibility$1;->this$0:Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccountEligibility;

    const-string v7, "not eligible"

    invoke-static {v6, v7}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccountEligibility;->access$300(Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccountEligibility;Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 69
    :goto_0
    return-void

    .line 70
    .end local v1    # "jsonRoot":Lorg/json/JSONObject;
    .end local v2    # "jsonList":Lorg/json/JSONObject;
    .end local v3    # "jsonArray":Lorg/json/JSONArray;
    .end local v4    # "jsonEligibility":Lorg/json/JSONObject;
    .end local v5    # "isEligible":Z
    :catch_0
    move-exception v1

    .line 71
    .local v1, "e":Lorg/json/JSONException;
    invoke-static {}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccountEligibility;->access$100()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 44
    .end local v1    # "e":Lorg/json/JSONException;
    :cond_2
    :goto_1
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccountEligibility$1;->this$0:Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccountEligibility;

    invoke-static {v1, p1}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccountEligibility;->access$000(Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccountEligibility;Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)I

    move-result v1

    .line 45
    .local v1, "retryAfter":I
    invoke-static {}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccountEligibility;->access$100()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "retryAfter result: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 46
    if-lez v1, :cond_3

    .line 47
    invoke-static {}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccountEligibility;->access$100()Ljava/lang/String;

    move-result-object v2

    const-string v3, "RetryAfter > 0 "

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 48
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccountEligibility$1;->val$callFlowListener:Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;

    iget-object v3, p0, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccountEligibility$1;->val$httpInterface:Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;

    const-string v4, "RetryAfterRule"

    invoke-interface {v2, v3, v4, v1}, Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;->onOverRequest(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Ljava/lang/String;I)V

    .line 50
    return-void

    .line 52
    .end local v1    # "retryAfter":I
    :cond_3
    nop

    .line 74
    :cond_4
    :goto_2
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccountEligibility$1;->this$0:Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccountEligibility;

    invoke-static {v1, v0}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccountEligibility;->access$400(Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccountEligibility;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 75
    invoke-static {}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccountEligibility;->access$100()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CPS-1015 error"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 76
    return-void

    .line 78
    :cond_5
    invoke-static {}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccountEligibility;->access$100()Ljava/lang/String;

    move-result-object v1

    const-string v2, "all other responses"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 79
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccountEligibility$1;->this$0:Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccountEligibility;

    const-string v2, "CpsDefaultError"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccountEligibility;->access$500(Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccountEligibility;Ljava/lang/String;)V

    .line 80
    return-void
.end method

.method public onFail(Ljava/io/IOException;)V
    .locals 3
    .param p1, "arg1"    # Ljava/io/IOException;

    .line 84
    invoke-static {}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccountEligibility;->access$100()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Http request onFail: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccountEligibility$1;->this$0:Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccountEligibility;

    const-string v1, "CpsDefaultError"

    invoke-static {v0, v1}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccountEligibility;->access$600(Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccountEligibility;Ljava/lang/String;)V

    .line 86
    return-void
.end method
