.class Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;
.super Ljava/lang/Object;
.source "WorkflowCmcc.java"

# interfaces
.implements Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FetchHttps"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;)V
    .locals 0

    .line 168
    iput-object p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;
    .param p2, "x1"    # Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$1;

    .line 168
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;)V

    return-void
.end method


# virtual methods
.method public run()Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 171
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    iget v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->mPhoneId:I

    invoke-static {v0}, Lcom/sec/internal/ims/config/ImsUtil;->getSubId(I)I

    move-result v0

    .line 172
    .local v0, "subId":I
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->access$300()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "FetchHttps() mPhoneId: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    iget v3, v3, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->mPhoneId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " subId:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 174
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    iget v2, v1, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->mPhoneId:I

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->isConfigProxy(I)Z

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    .line 175
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->access$300()Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "FetchHttps() fake server, use http mPhoneId: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    iget v5, v5, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->mPhoneId:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 177
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/SharedInfo;->setHttpCMCC()V

    goto :goto_0

    .line 179
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->access$300()Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "FetchHttps() auto config server, use http mPhoneId: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    iget v5, v5, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->mPhoneId:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 181
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/SharedInfo;->setHttpsCMCC()V

    .line 184
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    iget-object v3, v1, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v3}, Lcom/sec/internal/ims/config/SharedInfo;->getHttpResponse()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->handleCookie(Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;)V

    .line 185
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    invoke-virtual {v3}, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->getVersion()I

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    const-string/jumbo v4, "vers"

    invoke-virtual {v1, v4, v3}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 186
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    iget-object v3, v3, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    invoke-interface {v3, v0}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getSubscriberId(I)Ljava/lang/String;

    move-result-object v3

    const-string v5, "IMSI"

    invoke-virtual {v1, v5, v3}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 187
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    iget-object v3, v3, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    iget v5, v5, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->mPhoneId:I

    invoke-interface {v3, v5}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getDeviceId(I)Ljava/lang/String;

    move-result-object v3

    const-string v5, "IMEI"

    invoke-virtual {v1, v5, v3}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 188
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    sget-object v3, Lcom/sec/internal/ims/config/ConfigContract$PVALUE;->TERMINAL_MODEL:Ljava/lang/String;

    const-string/jumbo v5, "terminal_model"

    invoke-virtual {v1, v5, v3}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 189
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    const-string v3, "default_sms_app"

    const-string v5, "1"

    invoke-virtual {v1, v3, v5}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 193
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    iget-boolean v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->mMobileNetwork:Z

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    iget v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->mHttpResult:I

    const/16 v3, 0x1ff

    if-ne v1, v3, :cond_3

    .line 194
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    invoke-interface {v1, v0}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getMsisdn(I)Ljava/lang/String;

    move-result-object v1

    const-string v3, ""

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v5, "msisdn"

    if-nez v1, :cond_2

    .line 195
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    iget-object v7, v6, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    .line 196
    invoke-interface {v7, v0}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getMsisdn(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->encodeRFC3986(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 195
    invoke-virtual {v1, v5, v6}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 198
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    iget-object v6, v6, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    invoke-interface {v6}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getSmsDestPort()Ljava/lang/String;

    move-result-object v6

    const-string v7, "SMS_port"

    invoke-virtual {v1, v7, v6}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 199
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    invoke-virtual {v6}, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->getToken()Ljava/lang/String;

    move-result-object v6

    const-string/jumbo v7, "token"

    invoke-virtual {v1, v7, v6}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 201
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/SharedInfo;->getUserMsisdn()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 202
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    iget-object v6, v3, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    .line 203
    invoke-virtual {v6}, Lcom/sec/internal/ims/config/SharedInfo;->getUserMsisdn()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->encodeRFC3986(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 202
    invoke-virtual {v1, v5, v3}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 207
    :cond_3
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    const-string/jumbo v3, "terminal_vendor"

    const-string v5, "SEC"

    invoke-virtual {v1, v3, v5}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 208
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    sget-object v5, Lcom/sec/internal/ims/config/ConfigContract$PVALUE;->TERMINAL_SW_VERSION:Ljava/lang/String;

    .line 209
    invoke-static {v3, v5}, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->access$500(Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 208
    const-string/jumbo v5, "terminal_sw_version"

    invoke-virtual {v1, v5, v3}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 211
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    iget-boolean v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->mStartForce:Z

    if-ne v1, v2, :cond_4

    .line 212
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    const-string v3, "0"

    invoke-virtual {v1, v4, v3}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 215
    :cond_4
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->getOpMode()Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    move-result-object v1

    sget-object v3, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DORMANT:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    if-ne v1, v3, :cond_5

    .line 216
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->access$300()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "DORMANT mode. use backup version :"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    invoke-virtual {v6}, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->getVersionBackup()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 217
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->access$300()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    invoke-virtual {v5}, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->getVersionBackup()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->addEventLog(Ljava/lang/String;)V

    .line 218
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    invoke-virtual {v3}, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->getVersionBackup()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v4, v3}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 221
    :cond_5
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    invoke-virtual {v3}, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->getHttpResponse()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/config/SharedInfo;->setHttpResponse(Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;)V

    .line 223
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/SharedInfo;->getHttpResponse()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->getStatusCode()I

    move-result v1

    const/16 v3, 0xc8

    const/4 v4, 0x0

    if-ne v1, v3, :cond_8

    .line 224
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->access$300()Ljava/lang/String;

    move-result-object v1

    const-string v3, "200 OK received. try parsing"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 225
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    invoke-static {v1}, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->access$600(Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 226
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->access$300()Ljava/lang/String;

    move-result-object v1

    const-string v3, "isWiFiAutoConfig is true"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 227
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->mContext:Landroid/content/Context;

    const-string/jumbo v3, "wifi"

    invoke-virtual {v1, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiManager;

    .line 228
    .local v1, "wm":Landroid/net/wifi/WifiManager;
    if-eqz v1, :cond_6

    .line 229
    invoke-virtual {v1, v2}, Landroid/net/wifi/WifiManager;->setWifiEnabled(Z)Z

    .line 230
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->access$300()Ljava/lang/String;

    move-result-object v2

    const-string v3, "WifiManager.setWifiEnabled: true"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 231
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->access$300()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->addEventLog(Ljava/lang/String;)V

    .line 237
    :cond_6
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->access$602(Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;Z)Z

    .line 239
    .end local v1    # "wm":Landroid/net/wifi/WifiManager;
    :cond_7
    new-instance v1, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$Parse;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    invoke-direct {v1, v2, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$Parse;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$1;)V

    return-object v1

    .line 240
    :cond_8
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/SharedInfo;->getHttpResponse()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->getStatusCode()I

    move-result v1

    const/16 v2, 0x193

    if-ne v1, v2, :cond_9

    .line 241
    new-instance v1, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$Finish;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    invoke-direct {v1, v2, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$Finish;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$1;)V

    return-object v1

    .line 282
    :cond_9
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    new-instance v2, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$Initialize;

    invoke-direct {v2, v1, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$Initialize;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$1;)V

    new-instance v3, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;

    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    invoke-direct {v3, v5}, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;)V

    new-instance v5, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$Finish;

    iget-object v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    invoke-direct {v5, v6, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$Finish;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$1;)V

    invoke-virtual {v1, v2, v3, v5}, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->handleResponse2(Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v1

    return-object v1
.end method
