.class Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession$1;
.super Ljava/lang/Object;
.source "ReqSession.java"

# interfaces
.implements Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;-><init>(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;

.field final synthetic val$callFlowListener:Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;

.field final synthetic val$httpInterface:Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;

    .line 51
    iput-object p1, p0, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession$1;->this$0:Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;

    iput-object p2, p0, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession$1;->val$callFlowListener:Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;

    iput-object p3, p0, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession$1;->val$httpInterface:Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)V
    .locals 10
    .param p1, "result"    # Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    .line 56
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getStatusCode()I

    move-result v0

    const-string v1, "default_error_type"

    const/16 v2, 0x12e

    if-ne v0, v2, :cond_d

    .line 58
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getHeaders()Ljava/util/Map;

    move-result-object v0

    const-string v2, "location"

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 59
    .local v0, "locationInHead":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v2, 0x0

    .line 60
    .local v2, "location":Ljava/lang/String;
    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_0

    .line 61
    invoke-static {}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;->access$000()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 62
    const/4 v3, 0x0

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    move-object v2, v3

    check-cast v2, Ljava/lang/String;

    .line 65
    :cond_0
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 66
    invoke-static {}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;->access$000()Ljava/lang/String;

    move-result-object v3

    const-string v4, "empty location"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 67
    iget-object v3, p0, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession$1;->this$0:Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;

    invoke-static {v3, v1}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;->access$100(Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;Ljava/lang/String;)V

    .line 69
    return-void

    .line 72
    :cond_1
    const/4 v3, -0x1

    .line 73
    .local v3, "indexOfTargeUrl":I
    const/4 v4, -0x1

    .line 74
    .local v4, "errorStrIndex":I
    if-eqz v2, :cond_2

    .line 75
    invoke-static {}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;->access$000()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 76
    sget-object v5, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->ACMS_TARGET_URL:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    .line 77
    const-string v5, "errorCode"

    invoke-virtual {v2, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    .line 80
    :cond_2
    if-ltz v4, :cond_3

    .line 81
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "locationInHead with error:"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v5, "HttpConn"

    invoke-static {v5, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    const/16 v1, 0x26

    const-string v5, "errorCode="

    invoke-static {v2, v5, v1}, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/AmbsUtils;->findErrorCode(Ljava/lang/String;Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v1

    .line 83
    .local v1, "errorCode":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;->access$000()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "errorCode: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    iget-object v5, p0, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession$1;->this$0:Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;

    invoke-static {v5, v1}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;->access$200(Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;Ljava/lang/String;)V

    .line 85
    return-void

    .line 87
    .end local v1    # "errorCode":Ljava/lang/String;
    :cond_3
    if-ltz v3, :cond_c

    .line 89
    invoke-static {}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->getInstance()Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->getLastFailedRequest()Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;

    move-result-object v1

    .line 90
    .local v1, "lastFailedApi":Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    const-string v5, "HAP.STEADY.STATE.REQ.HUIMSTOKEN"

    if-nez v1, :cond_5

    .line 91
    invoke-static {}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;->access$000()Ljava/lang/String;

    move-result-object v6

    const-string v7, "last failed api is null"

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 92
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->ifSteadyState()Z

    move-result v6

    if-eqz v6, :cond_4

    .line 93
    iget-object v6, p0, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession$1;->this$0:Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;

    invoke-static {v6, v5}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;->access$300(Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;Ljava/lang/String;)V

    goto :goto_0

    .line 95
    :cond_4
    invoke-static {}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;->access$000()Ljava/lang/String;

    move-result-object v5

    const-string v6, "not steady state"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 96
    iget-object v5, p0, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession$1;->this$0:Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;

    invoke-static {v5}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;->access$400(Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;)V

    .line 98
    :goto_0
    return-void

    .line 100
    :cond_5
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v6

    .line 101
    .local v6, "lastFailedApiName":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;->access$000()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "lastFailedApiName: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 102
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->ifSteadyState()Z

    move-result v7

    const-string v8, "HAP.DELETE.ACCOUNT"

    if-eqz v7, :cond_a

    .line 103
    invoke-static {}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;->access$000()Ljava/lang/String;

    move-result-object v7

    const-string v9, "Steady State"

    invoke-static {v7, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    const-class v7, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestCreateAccount;

    .line 105
    invoke-virtual {v7}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v7

    .line 104
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6

    .line 106
    iget-object v5, p0, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession$1;->this$0:Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;

    const-string v7, "HAP.CREATE.ACCOUNT"

    invoke-static {v5, v7}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;->access$500(Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;Ljava/lang/String;)V

    goto :goto_1

    .line 107
    :cond_6
    const-class v7, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccount;

    .line 108
    invoke-virtual {v7}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v7

    .line 107
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_7

    .line 109
    iget-object v5, p0, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession$1;->this$0:Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;

    const-string v7, "HAP.GET.SVC.ACCOUNT"

    invoke-static {v5, v7}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;->access$600(Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;Ljava/lang/String;)V

    goto :goto_1

    .line 110
    :cond_7
    const-class v7, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestDeleteAccount;

    .line 111
    invoke-virtual {v7}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v7

    .line 110
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_8

    .line 112
    iget-object v5, p0, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession$1;->this$0:Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;

    invoke-static {v5, v8}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;->access$700(Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;Ljava/lang/String;)V

    goto :goto_1

    .line 113
    :cond_8
    const-class v7, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestTC;

    invoke-virtual {v7}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_9

    .line 114
    iget-object v5, p0, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession$1;->this$0:Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;

    const-string v7, "HAP.GET.TC"

    invoke-static {v5, v7}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;->access$800(Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;Ljava/lang/String;)V

    goto :goto_1

    .line 116
    :cond_9
    invoke-static {}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;->access$000()Ljava/lang/String;

    move-result-object v7

    const-string v8, "last failed api is NOT delete/create/get svc account"

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 117
    iget-object v7, p0, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession$1;->this$0:Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;

    invoke-static {v7, v5}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;->access$900(Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;Ljava/lang/String;)V

    goto :goto_1

    .line 120
    :cond_a
    invoke-static {}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;->access$000()Ljava/lang/String;

    move-result-object v5

    const-string v7, "Not Steady State. Proceed with provision flow"

    invoke-static {v5, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 121
    const-class v5, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestDeleteAccount;

    .line 122
    invoke-virtual {v5}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v5

    .line 121
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_b

    .line 123
    iget-object v5, p0, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession$1;->this$0:Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;

    invoke-static {v5, v8}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;->access$1000(Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;Ljava/lang/String;)V

    goto :goto_1

    .line 125
    :cond_b
    iget-object v5, p0, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession$1;->this$0:Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;

    invoke-static {v5}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;->access$1100(Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;)V

    .line 128
    :goto_1
    return-void

    .line 130
    .end local v0    # "locationInHead":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v1    # "lastFailedApi":Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    .end local v2    # "location":Ljava/lang/String;
    .end local v3    # "indexOfTargeUrl":I
    .end local v4    # "errorStrIndex":I
    .end local v6    # "lastFailedApiName":Ljava/lang/String;
    :cond_c
    goto :goto_2

    :cond_d
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getStatusCode()I

    move-result v0

    const/16 v2, 0x1f7

    if-eq v0, v2, :cond_e

    .line 131
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getStatusCode()I

    move-result v0

    const/16 v2, 0x1ad

    if-ne v0, v2, :cond_f

    .line 132
    :cond_e
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession$1;->this$0:Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;

    invoke-static {v0, p1}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;->access$1200(Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)I

    move-result v0

    .line 133
    .local v0, "retryAfter":I
    if-lez v0, :cond_f

    .line 134
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession$1;->val$callFlowListener:Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;

    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession$1;->val$httpInterface:Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;

    const-string v3, "RetryAfterRule"

    invoke-interface {v1, v2, v3, v0}, Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;->onOverRequest(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Ljava/lang/String;I)V

    .line 136
    return-void

    .line 139
    .end local v0    # "retryAfter":I
    :cond_f
    :goto_2
    invoke-static {}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v2, "all other responses"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 140
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession$1;->this$0:Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;->access$1300(Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;Ljava/lang/String;)V

    .line 141
    return-void
.end method

.method public onFail(Ljava/io/IOException;)V
    .locals 3
    .param p1, "arg1"    # Ljava/io/IOException;

    .line 146
    invoke-static {}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;->access$000()Ljava/lang/String;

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

    .line 147
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession$1;->this$0:Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;

    invoke-static {v0}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;->access$1400(Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;)V

    .line 148
    return-void
.end method
