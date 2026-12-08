.class Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;
.super Lcom/sec/internal/ims/config/workflow/WorkflowBase$FetchHttps;
.source "WorkflowJibe.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowJibe;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    .line 609
    iput-object p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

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

    .line 612
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->LOG_TAG:Ljava/lang/String;

    const-string v1, "FetchHttps:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 613
    invoke-super {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$FetchHttps;->run()Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v0

    return-object v0
.end method

.method protected setHttps()V
    .locals 10

    .line 618
    const/4 v0, 0x0

    .line 619
    .local v0, "isSecurityEnhanced":Z
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->SPRINT:Lcom/sec/internal/ims/util/Mno;

    const/16 v3, 0x1ff

    if-ne v1, v2, :cond_0

    .line 620
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/SharedInfo;->setHttpsSPR()V

    goto :goto_1

    .line 622
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/SharedInfo;->setHttpsDefault()V

    .line 623
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/SharedInfo;->getHttpResponse()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v1

    .line 624
    .local v1, "response":Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/Mno;->isOrange()Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget v4, v4, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mPhoneId:I

    invoke-static {v2, v4}, Lcom/sec/internal/ims/config/ImsUtil;->isRcsPreConsent(Landroid/content/Context;I)Z

    move-result v2

    if-nez v2, :cond_1

    if-eqz v1, :cond_1

    .line 625
    invoke-virtual {v1}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->getStatusCode()I

    move-result v2

    if-ne v2, v3, :cond_1

    .line 626
    invoke-virtual {v1}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->getHeader()Ljava/util/Map;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->getHeader()Ljava/util/Map;

    move-result-object v2

    const-string v4, "Set-Cookie"

    invoke-interface {v2, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    move v0, v2

    .line 627
    if-eqz v0, :cond_2

    .line 628
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->handleCookie(Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;)V

    .line 631
    .end local v1    # "response":Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;
    :cond_2
    :goto_1
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget v2, v1, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mPhoneId:I

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->isConfigProxy(I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 632
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/SharedInfo;->changeConfigProxyUriForHttp()V

    .line 633
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/SharedInfo;->setHttpProxyDefault()V

    .line 636
    :cond_3
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mPhoneId:I

    invoke-static {v1}, Lcom/sec/internal/ims/config/ImsUtil;->getSubId(I)I

    move-result v1

    .line 638
    .local v1, "subId":I
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget-object v4, v4, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    invoke-interface {v4, v1}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getSubscriberId(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "IMSI"

    invoke-virtual {v2, v5, v4}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 639
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget-object v4, v4, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget v5, v5, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mPhoneId:I

    invoke-interface {v4, v5}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getDeviceId(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "IMEI"

    invoke-virtual {v2, v5, v4}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 641
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    .line 642
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    invoke-virtual {v4}, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->isSmsAppDefault()Z

    move-result v4

    if-eqz v4, :cond_4

    const-string v4, "1"

    goto :goto_2

    .line 643
    :cond_4
    const-string v4, "2"

    .line 641
    :goto_2
    const-string v5, "default_sms_app"

    invoke-virtual {v2, v5, v4}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 645
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget-boolean v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mMobileNetwork:Z

    if-nez v2, :cond_5

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget-boolean v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mIsMobileConfigNeeded:Z

    if-eqz v2, :cond_6

    :cond_5
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mHttpResponse:I

    if-ne v2, v3, :cond_9

    .line 646
    :cond_6
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    invoke-interface {v2}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getMsisdn()Ljava/lang/String;

    move-result-object v2

    .line 647
    .local v2, "msisdn":Ljava/lang/String;
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    const-string v4, "msisdn"

    if-nez v3, :cond_7

    .line 648
    sget-object v3, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v5, "use msisdn from telephony"

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 649
    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget-object v3, v3, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    .line 650
    invoke-virtual {v5, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->encodeRFC3986(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 649
    invoke-virtual {v3, v4, v5}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 652
    :cond_7
    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget-object v3, v3, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v3}, Lcom/sec/internal/ims/config/SharedInfo;->getUserMsisdn()Ljava/lang/String;

    move-result-object v3

    .line 653
    .local v3, "usermsisdn":Ljava/lang/String;
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_8

    .line 654
    sget-object v5, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v6, "use msisdn from sharedInfo"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 655
    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget-object v5, v5, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    .line 656
    invoke-virtual {v6, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->encodeRFC3986(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 655
    invoke-virtual {v5, v4, v6}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 659
    :cond_8
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget-object v4, v4, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget-object v5, v5, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mContext:Landroid/content/Context;

    iget-object v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget v6, v6, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mPhoneId:I

    .line 660
    const-string v7, ""

    const-string/jumbo v8, "rcs_otp_sms_port"

    invoke-static {v5, v6, v8, v7}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 659
    const-string v6, "SMS_port"

    invoke-virtual {v4, v6, v5}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 662
    const v4, 0x13020301

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget v6, v6, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mPhoneId:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ",OSP:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget-object v6, v6, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mContext:Landroid/content/Context;

    iget-object v9, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget v9, v9, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mPhoneId:I

    .line 663
    invoke-static {v6, v9, v8, v7}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 662
    invoke-static {v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 665
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget-object v4, v4, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    invoke-virtual {v5}, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->getToken()Ljava/lang/String;

    move-result-object v5

    const-string/jumbo v6, "token"

    invoke-virtual {v4, v6, v5}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 668
    .end local v2    # "msisdn":Ljava/lang/String;
    .end local v3    # "usermsisdn":Ljava/lang/String;
    :cond_9
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    const-string v3, "SEC"

    const-string/jumbo v4, "terminal_vendor"

    invoke-virtual {v2, v4, v3}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 670
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    sget-object v4, Lcom/sec/internal/ims/config/ConfigContract$PVALUE;->TERMINAL_MODEL:Ljava/lang/String;

    const-string/jumbo v5, "terminal_model"

    invoke-virtual {v2, v5, v4}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 672
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    sget-object v5, Lcom/sec/internal/ims/config/ConfigContract$PVALUE;->TERMINAL_SW_VERSION:Ljava/lang/String;

    .line 673
    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->cutModelInfoFromBuildVersion(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 672
    const-string/jumbo v5, "terminal_sw_version"

    invoke-virtual {v2, v5, v4}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 676
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    const-string v4, "client_vendor"

    invoke-virtual {v2, v4, v3}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 678
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "RCSAndr-"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget-object v4, v4, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mClientVersion:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "client_version"

    invoke-virtual {v2, v4, v3}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 681
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget-object v3, v3, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mRcsVersion:Ljava/lang/String;

    const-string/jumbo v4, "rcs_version"

    invoke-virtual {v2, v4, v3}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 682
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "set rcs_profile to UP_T-b1 for A2P"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 683
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    const-string/jumbo v3, "rcs_profile"

    const-string v4, "UP_T-b1"

    invoke-virtual {v2, v3, v4}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 685
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget-object v3, v3, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mRcsProvisioningVersion:Ljava/lang/String;

    const-string/jumbo v4, "provisioning_version"

    invoke-virtual {v2, v4, v3}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 687
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    .line 688
    invoke-virtual {v3}, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->getRcsStateWithDisabledStateAndVers()I

    move-result v3

    .line 687
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/config/SharedInfo;->setRcsState(Ljava/lang/String;)V

    .line 689
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget-object v3, v3, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    .line 690
    invoke-virtual {v3}, Lcom/sec/internal/ims/config/SharedInfo;->getRcsState()Ljava/lang/String;

    move-result-object v3

    .line 689
    const-string/jumbo v4, "rcs_state"

    invoke-virtual {v2, v4, v3}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 691
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    invoke-virtual {v3}, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->getVersion()I

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    const-string/jumbo v4, "vers"

    invoke-virtual {v2, v4, v3}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 692
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget-boolean v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mStartForce:Z

    if-eqz v2, :cond_a

    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_RCS_BY_USER:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    .line 693
    invoke-virtual {v2}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v2

    .line 692
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget-object v3, v3, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    .line 694
    invoke-virtual {v3}, Lcom/sec/internal/ims/config/SharedInfo;->getRcsState()Ljava/lang/String;

    move-result-object v3

    .line 693
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_a

    .line 695
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->LOG_TAG:Ljava/lang/String;

    const-string v3, "mStartForce: true, vers: 0"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 697
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    const-string v3, "0"

    invoke-virtual {v2, v4, v3}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 701
    :cond_a
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->getOpMode()Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    move-result-object v2

    sget-object v3, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DORMANT:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    if-ne v2, v3, :cond_b

    .line 702
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "use backup version in case of dormant, vers: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    .line 703
    invoke-virtual {v5}, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->getVersionBackup()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 702
    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 704
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$4;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    invoke-virtual {v3}, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->getVersionBackup()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v4, v3}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 706
    :cond_b
    return-void
.end method
