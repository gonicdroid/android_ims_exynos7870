.class Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;
.super Lcom/sec/internal/ims/config/workflow/WorkflowBase$FetchHttps;
.source "WorkflowSec.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/config/workflow/WorkflowSec;->getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowSec;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    .line 495
    iput-object p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$FetchHttps;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowBase;)V

    return-void
.end method


# virtual methods
.method public run()Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 498
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    const-string v1, "FetchHttps:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 499
    invoke-super {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$FetchHttps;->run()Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v0

    return-object v0
.end method

.method protected setHttps()V
    .locals 10

    .line 504
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/SharedInfo;->setHttpsDefault()V

    .line 505
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    iget v1, v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mPhoneId:I

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->isConfigProxy(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 506
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/SharedInfo;->changeConfigProxyUriForHttp()V

    .line 507
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/SharedInfo;->setHttpProxyDefault()V

    .line 509
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "FetchHttps: NetType = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    invoke-interface {v2}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getNetType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", PrimaryIdentity = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    .line 510
    invoke-interface {v2}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getPrimaryIdentity()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", SipUri = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    .line 511
    invoke-interface {v2}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getSipUri()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 509
    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 513
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    .line 514
    invoke-virtual {v1}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->getVersion()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    .line 513
    const-string/jumbo v2, "vers"

    invoke-virtual {v0, v2, v1}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 515
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    invoke-interface {v1}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getImsi()Ljava/lang/String;

    move-result-object v1

    const-string v3, "IMSI"

    invoke-virtual {v0, v3, v1}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 516
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    invoke-interface {v1}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getImei()Ljava/lang/String;

    move-result-object v1

    const-string v3, "IMEI"

    invoke-virtual {v0, v3, v1}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 517
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    sget-object v1, Lcom/sec/internal/ims/config/ConfigContract$PVALUE;->TERMINAL_VENDOR:Ljava/lang/String;

    const-string/jumbo v3, "terminal_vendor"

    invoke-virtual {v0, v3, v1}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 519
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    sget-object v1, Lcom/sec/internal/ims/config/ConfigContract$BUILD;->TERMINAL_MODEL:Ljava/lang/String;

    const-string/jumbo v4, "terminal_model"

    invoke-virtual {v0, v4, v1}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 521
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    sget-object v1, Lcom/sec/internal/ims/config/ConfigContract$PVALUE;->TERMINAL_SW_VERSION:Ljava/lang/String;

    const-string/jumbo v4, "terminal_sw_version"

    invoke-virtual {v0, v4, v1}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 523
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    .line 524
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->isSmsAppDefault()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "1"

    goto :goto_0

    .line 525
    :cond_1
    const-string v1, "2"

    .line 523
    :goto_0
    const-string v5, "default_sms_app"

    invoke-virtual {v0, v5, v1}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 527
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    iget-boolean v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mMobileNetwork:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    iget v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mHttpResponse:I

    const/16 v1, 0x1ff

    if-ne v0, v1, :cond_6

    .line 528
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getMsisdn()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v5, "msisdn"

    if-nez v0, :cond_3

    .line 529
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    iget-object v7, v6, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    .line 530
    invoke-interface {v7}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getMsisdn()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->encodeRFC3986(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 529
    invoke-virtual {v0, v5, v6}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1

    .line 532
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    const-string v6, "FetchHttps: MSISDN is null, using the PAU"

    invoke-static {v0, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 533
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "IMSI_"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    iget v6, v6, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mPhoneId:I

    invoke-static {v6}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getImsiFromPhoneId(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 534
    .local v0, "imsi":Ljava/lang/String;
    iget-object v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    iget-object v6, v6, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mContext:Landroid/content/Context;

    const-string v7, "msisdn_from_pau"

    invoke-static {v6, v7, v0}, Lcom/sec/internal/ims/config/ImsUtil;->getSharedPref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 535
    .local v6, "pauFromSP":Ljava/lang/String;
    iget-object v7, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v9, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ": pauFromSP"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->addEventLog(Ljava/lang/String;)V

    .line 536
    sget-object v7, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v9, "pauFromSP: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 537
    const v7, 0x13020502

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    iget v9, v9, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mPhoneId:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, "PAU_FROM_SP"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 538
    if-eqz v6, :cond_4

    .line 539
    iget-object v7, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    iget-object v7, v7, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v8, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    .line 540
    invoke-virtual {v8, v6}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->encodeRFC3986(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 539
    invoke-virtual {v7, v5, v8}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 543
    .end local v0    # "imsi":Ljava/lang/String;
    .end local v6    # "pauFromSP":Ljava/lang/String;
    :cond_4
    :goto_1
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/SharedInfo;->getUserMsisdn()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 544
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    iget-object v6, v1, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    .line 545
    invoke-virtual {v6}, Lcom/sec/internal/ims/config/SharedInfo;->getUserMsisdn()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->encodeRFC3986(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 544
    invoke-virtual {v0, v5, v1}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 547
    :cond_5
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->getSmsPort()Ljava/lang/String;

    move-result-object v1

    const-string v5, "SMS_port"

    invoke-virtual {v0, v5, v1}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 548
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->getToken()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v5, "token"

    invoke-virtual {v0, v5, v1}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 551
    :cond_6
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    const-string v1, "SEC"

    invoke-virtual {v0, v3, v1}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 553
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    sget-object v3, Lcom/sec/internal/ims/config/ConfigContract$PVALUE;->TERMINAL_SW_VERSION:Ljava/lang/String;

    .line 554
    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->cutModelInfoFromBuildVersion(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 553
    invoke-virtual {v0, v4, v1}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 556
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mRcsVersion:Ljava/lang/String;

    const-string/jumbo v3, "rcs_version"

    invoke-virtual {v0, v3, v1}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 557
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    const-string/jumbo v1, "rcs_profile"

    const-string v3, "UP_1.0"

    invoke-virtual {v0, v1, v3}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 558
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    const-string/jumbo v1, "provisioning_version"

    const-string v3, "2.0"

    invoke-virtual {v0, v1, v3}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 560
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    .line 561
    invoke-virtual {v1}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->getRcsStateWithDisabledStateAndVers()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    .line 560
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/config/SharedInfo;->setRcsState(Ljava/lang/String;)V

    .line 562
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    .line 563
    invoke-virtual {v1}, Lcom/sec/internal/ims/config/SharedInfo;->getRcsState()Ljava/lang/String;

    move-result-object v1

    .line 562
    const-string/jumbo v3, "rcs_state"

    invoke-virtual {v0, v3, v1}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 565
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    iget-boolean v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mStartForce:Z

    if-eqz v0, :cond_7

    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_RCS_BY_USER:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    .line 566
    invoke-virtual {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v0

    .line 565
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    .line 567
    invoke-virtual {v1}, Lcom/sec/internal/ims/config/SharedInfo;->getRcsState()Ljava/lang/String;

    move-result-object v1

    .line 566
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 568
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    const-string v1, "mStartForce: true, vers: 0"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 569
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    const-string v1, "0"

    invoke-virtual {v0, v2, v1}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 572
    :cond_7
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->getOpMode()Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DORMANT:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    if-ne v0, v1, :cond_8

    .line 573
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "use backup version in case of dormant, vers: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    .line 574
    invoke-virtual {v3}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->getVersionBackup()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 573
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 575
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->getVersionBackup()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 577
    :cond_8
    return-void
.end method
