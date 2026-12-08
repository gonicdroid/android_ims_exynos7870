.class Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;
.super Ljava/lang/Object;
.source "WorkflowSin.java"

# interfaces
.implements Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/config/workflow/WorkflowSin;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FetchHttps"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowSin;)V
    .locals 0

    .line 136
    iput-object p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowSin;Lcom/sec/internal/ims/config/workflow/WorkflowSin$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowSin;
    .param p2, "x1"    # Lcom/sec/internal/ims/config/workflow/WorkflowSin$1;

    .line 136
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowSin;)V

    return-void
.end method

.method private cutModelInfoFromBuildVersion(Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .param p1, "swVersion"    # Ljava/lang/String;

    .line 216
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->getModelName()Ljava/lang/String;

    move-result-object v0

    .line 217
    .local v0, "terminalModel":Ljava/lang/String;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 218
    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 219
    .local v1, "elements":[Ljava/lang/String;
    array-length v2, v1

    const/4 v3, 0x2

    if-ne v2, v3, :cond_0

    const/4 v2, 0x1

    aget-object v3, v1, v2

    if-eqz v3, :cond_0

    aget-object v3, v1, v2

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    .line 220
    aget-object v2, v1, v2

    .line 221
    .local v2, "model":Ljava/lang/String;
    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-le v3, v4, :cond_0

    .line 222
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 227
    .end local v1    # "elements":[Ljava/lang/String;
    .end local v2    # "model":Ljava/lang/String;
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0xa

    if-le v1, v2, :cond_1

    .line 228
    const/4 v1, 0x0

    const/16 v2, 0x9

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 230
    :cond_1
    return-object p1
.end method


# virtual methods
.method public run()Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 139
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->getModelName()Ljava/lang/String;

    move-result-object v0

    .line 140
    .local v0, "modelName":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/SharedInfo;->setHttpsDefault()V

    .line 141
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->getVersion()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "vers"

    invoke-virtual {v1, v3, v2}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 142
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    invoke-interface {v2}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getImsi()Ljava/lang/String;

    move-result-object v2

    const-string v4, "IMSI"

    invoke-virtual {v1, v4, v2}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 143
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    invoke-interface {v2}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getImei()Ljava/lang/String;

    move-result-object v2

    const-string v4, "IMEI"

    invoke-virtual {v1, v4, v2}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 144
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    sget-object v2, Lcom/sec/internal/ims/config/ConfigContract$PVALUE;->TERMINAL_VENDOR:Ljava/lang/String;

    const-string/jumbo v4, "terminal_vendor"

    invoke-virtual {v1, v4, v2}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 145
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    const-string/jumbo v2, "terminal_model"

    invoke-virtual {v1, v2, v0}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 146
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    sget-object v2, Lcom/sec/internal/ims/config/ConfigContract$PVALUE;->TERMINAL_SW_VERSION:Ljava/lang/String;

    const-string/jumbo v5, "terminal_sw_version"

    invoke-virtual {v1, v5, v2}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 148
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    .line 149
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->isSmsAppDefault()Z

    move-result v2

    .line 148
    const-string v2, "1"

    const-string v6, "default_sms_app"

    invoke-virtual {v1, v6, v2}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 151
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mPhoneId:I

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    .line 152
    .local v1, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->SINGTEL:Lcom/sec/internal/ims/util/Mno;

    const-string/jumbo v6, "token"

    const-string v7, "SMS_port"

    const-string v8, "msisdn"

    const-string v9, ""

    if-ne v1, v2, :cond_0

    .line 153
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v10, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v10, v10, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    invoke-interface {v10}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getSmsDestPort()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v7, v10}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 154
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v7, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    invoke-virtual {v7}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->getToken()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v6, v7}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 155
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-boolean v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mMobileNetwork:Z

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/SharedInfo;->getHttpResponse()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->getStatusCode()I

    move-result v2

    const/16 v10, 0x1ff

    if-ne v2, v10, :cond_3

    .line 156
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    invoke-interface {v2}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getMsisdn()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v9, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 157
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v10, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v11, v10, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    invoke-interface {v11}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getMsisdn()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->encodeRFC3986(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v8, v10}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 159
    :cond_2
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v10, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v10, v10, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    invoke-interface {v10}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getSmsDestPort()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v7, v10}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 160
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v7, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    invoke-virtual {v7}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->getToken()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v6, v7}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 162
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/SharedInfo;->getUserMsisdn()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v9, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 163
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v7, v6, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    .line 164
    invoke-virtual {v7}, Lcom/sec/internal/ims/config/SharedInfo;->getUserMsisdn()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->encodeRFC3986(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 163
    invoke-virtual {v2, v8, v6}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 169
    :cond_3
    :goto_0
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->access$300()Ljava/lang/String;

    move-result-object v2

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "mTelephony.getMsisdn() : "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v10, v7, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    invoke-interface {v10}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getMsisdn()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->encodeRFC3986(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 170
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    const-string v6, "SEC"

    invoke-virtual {v2, v4, v6}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 171
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    sget-object v4, Lcom/sec/internal/ims/config/ConfigContract$PVALUE;->TERMINAL_SW_VERSION:Ljava/lang/String;

    .line 172
    invoke-direct {p0, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->cutModelInfoFromBuildVersion(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 171
    invoke-virtual {v2, v5, v4}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 174
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-boolean v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mStartForce:Z

    const/4 v4, 0x1

    if-ne v2, v4, :cond_4

    .line 175
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    const-string v4, "0"

    invoke-virtual {v2, v3, v4}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 178
    :cond_4
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->getOpMode()Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    move-result-object v2

    sget-object v4, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DORMANT:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    if-ne v2, v4, :cond_5

    .line 179
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->access$300()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "DORMANT mode. use backup version :"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    invoke-virtual {v5}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->getVersionBackup()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 180
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    invoke-virtual {v4}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->getVersionBackup()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 183
    :cond_5
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    invoke-virtual {v3}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->getHttpResponse()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/config/SharedInfo;->setHttpResponse(Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;)V

    .line 185
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/SharedInfo;->getHttpResponse()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->getStatusCode()I

    move-result v2

    const/16 v3, 0xc8

    const/4 v4, 0x0

    if-ne v2, v3, :cond_6

    .line 186
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->access$300()Ljava/lang/String;

    move-result-object v2

    const-string v3, "200 OK received. try parsing"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 187
    new-instance v2, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Parse;

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    invoke-direct {v2, v3, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Parse;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowSin;Lcom/sec/internal/ims/config/workflow/WorkflowSin$1;)V

    return-object v2

    .line 188
    :cond_6
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/SharedInfo;->getHttpResponse()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->getStatusCode()I

    move-result v2

    const/16 v3, 0x193

    if-ne v2, v3, :cond_9

    .line 189
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/SharedInfo;->getHttpParams()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2, v8}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8

    .line 190
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->access$300()Ljava/lang/String;

    move-result-object v2

    const-string v3, "no msisdn. try to get user"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 191
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mPowerController:Lcom/sec/internal/ims/config/PowerController;

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/PowerController;->release()V

    .line 192
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mDialog:Lcom/sec/internal/ims/config/interfaces/IDialogAdapter;

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v3, v3, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    invoke-interface {v3}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getSimCountryCode()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Lcom/sec/internal/ims/config/interfaces/IDialogAdapter;->getMsisdn(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 193
    .local v2, "msisdn":Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v3, v3, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mPowerController:Lcom/sec/internal/ims/config/PowerController;

    invoke-virtual {v3}, Lcom/sec/internal/ims/config/PowerController;->lock()V

    .line 194
    invoke-virtual {v9, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 195
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->access$300()Ljava/lang/String;

    move-result-object v3

    const-string/jumbo v5, "user didn\'t enter msisdn finish process"

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 196
    new-instance v3, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Finish;

    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    invoke-direct {v3, v5, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Finish;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowSin;Lcom/sec/internal/ims/config/workflow/WorkflowSin$1;)V

    return-object v3

    .line 198
    :cond_7
    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v3, v3, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v3, v2}, Lcom/sec/internal/ims/config/SharedInfo;->setUserMsisdn(Ljava/lang/String;)V

    .line 201
    new-instance v3, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Initialize;

    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    invoke-direct {v3, v5, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Initialize;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowSin;Lcom/sec/internal/ims/config/workflow/WorkflowSin$1;)V

    return-object v3

    .line 203
    .end local v2    # "msisdn":Ljava/lang/String;
    :cond_8
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/SharedInfo;->getUserMsisdn()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v9, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_9

    .line 204
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->access$300()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "wrong MSISDN from USER. try again after AUTO_CONFIG_RETRY_INTERVAL."

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 207
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    const/16 v3, 0x12c

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->setValidityTimer(I)V

    .line 208
    new-instance v2, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Finish;

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    invoke-direct {v2, v3, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Finish;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowSin;Lcom/sec/internal/ims/config/workflow/WorkflowSin$1;)V

    return-object v2

    .line 212
    :cond_9
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    new-instance v3, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Initialize;

    invoke-direct {v3, v2, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Initialize;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowSin;Lcom/sec/internal/ims/config/workflow/WorkflowSin$1;)V

    new-instance v5, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;

    iget-object v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    invoke-direct {v5, v6}, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowSin;)V

    new-instance v6, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Finish;

    iget-object v7, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    invoke-direct {v6, v7, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Finish;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowSin;Lcom/sec/internal/ims/config/workflow/WorkflowSin$1;)V

    invoke-virtual {v2, v3, v5, v6}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->handleResponse2(Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v2

    return-object v2
.end method
