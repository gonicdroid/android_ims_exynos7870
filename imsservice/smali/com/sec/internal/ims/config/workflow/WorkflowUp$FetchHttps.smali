.class Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;
.super Ljava/lang/Object;
.source "WorkflowUp.java"

# interfaces
.implements Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/config/workflow/WorkflowUp;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FetchHttps"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowUp;)V
    .locals 0

    .line 714
    iput-object p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowUp;Lcom/sec/internal/ims/config/workflow/WorkflowUp$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowUp;
    .param p2, "x1"    # Lcom/sec/internal/ims/config/workflow/WorkflowUp$1;

    .line 714
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowUp;)V

    return-void
.end method

.method private cutModelInfoFromBuildVersion(Ljava/lang/String;)Ljava/lang/String;
    .locals 7
    .param p1, "swVersion"    # Ljava/lang/String;

    .line 868
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getModelName()Ljava/lang/String;

    move-result-object v0

    .line 869
    .local v0, "terminalModel":Ljava/lang/String;
    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    .line 870
    const-string v2, "-"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 871
    .local v2, "elements":[Ljava/lang/String;
    array-length v3, v2

    const/4 v4, 0x2

    if-ne v3, v4, :cond_0

    aget-object v3, v2, v1

    if-eqz v3, :cond_0

    aget-object v3, v2, v1

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    .line 872
    aget-object v3, v2, v1

    .line 873
    .local v3, "model":Ljava/lang/String;
    invoke-virtual {p1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    if-le v4, v5, :cond_0

    .line 874
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {p1, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 878
    .end local v2    # "elements":[Ljava/lang/String;
    .end local v3    # "model":Ljava/lang/String;
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x8

    if-le v2, v3, :cond_1

    .line 879
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    .line 880
    .local v2, "len":I
    add-int/lit8 v3, v2, -0x8

    invoke-virtual {p1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 883
    .end local v2    # "len":I
    :cond_1
    invoke-static {}, Lcom/samsung/android/feature/SemCscFeature;->getInstance()Lcom/samsung/android/feature/SemCscFeature;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget v3, v3, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mPhoneId:I

    .line 884
    const-string v4, "CscFeature_GMS_SetClientIDBaseMs"

    invoke-virtual {v2, v3, v4}, Lcom/samsung/android/feature/SemCscFeature;->getString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "samsung"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    xor-int/2addr v1, v2

    .line 885
    .local v1, "SupportCarrierVersion":Z
    const-string/jumbo v2, "ril.official_cscver"

    const-string v3, ""

    invoke-static {v2, v3}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 886
    .local v2, "cscVer":Ljava/lang/String;
    sget-object v3, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "cscVer : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 887
    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v3, v3, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mModuleHandler:Landroid/os/Handler;

    check-cast v3, Lcom/sec/internal/ims/config/ConfigModule;

    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget v4, v4, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mPhoneId:I

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/config/ConfigModule;->getRcsConfigMark(I)Ljava/lang/String;

    move-result-object v3

    .line 889
    .local v3, "rcsConfigMark":Ljava/lang/String;
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 890
    if-nez v1, :cond_2

    .line 891
    sget-object v4, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    const-string v5, "adds om to terminal version for Open Market"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 892
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "om"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 894
    :cond_2
    sget-object v4, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "adds ("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ") to terminal version for Operators("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ")"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 895
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 899
    :cond_3
    :goto_0
    return-object p1
.end method


# virtual methods
.method public run()Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 717
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/sec/internal/ims/util/Mno;->fromSim(Landroid/content/Context;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 719
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mLastErrorCode:I

    invoke-static {v1, v0}, Lcom/sec/internal/ims/config/util/WorkflowHelper;->shallUsePreviousCookie(ILcom/sec/internal/ims/util/Mno;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 720
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/SharedInfo;->setHttpsWithPreviousCookies()V

    goto :goto_0

    .line 722
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/SharedInfo;->setHttpsDefault()V

    .line 725
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget v2, v1, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mPhoneId:I

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->isConfigProxy(I)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 726
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/SharedInfo;->changeConfigProxyUriForHttp()V

    .line 727
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/SharedInfo;->setHttpProxyDefault()V

    .line 730
    :cond_1
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getConfigModule()Lcom/sec/internal/ims/config/ConfigModule;

    move-result-object v1

    .line 731
    .local v1, "cm":Lcom/sec/internal/ims/config/ConfigModule;
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mPhoneId:I

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsConfig(I)Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->isTriggeredByNrcr()Z

    move-result v2

    const-string v3, ""

    if-eqz v2, :cond_2

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->SWISSCOM:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v2, :cond_2

    .line 733
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    invoke-virtual {v4}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getVersion()I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/sec/internal/ims/config/SharedInfo;->setRcsState(Ljava/lang/String;)V

    .line 734
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->setRcsDisabledState(Ljava/lang/String;)V

    .line 737
    :cond_2
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v4, v2, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v4}, Lcom/sec/internal/ims/config/SharedInfo;->getHttpResponse()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->handleCookie(Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;)V

    .line 739
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    invoke-virtual {v4}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getVersion()I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    const-string/jumbo v5, "vers"

    invoke-virtual {v2, v5, v4}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 740
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mPhoneId:I

    invoke-static {v2}, Lcom/sec/internal/ims/config/ImsUtil;->getSubId(I)I

    move-result v2

    .line 742
    .local v2, "subId":I
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v4, v4, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v6, v6, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    invoke-interface {v6, v2}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getSubscriberId(I)Ljava/lang/String;

    move-result-object v6

    const-string v7, "IMSI"

    invoke-virtual {v4, v7, v6}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 743
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v4, v4, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v6, v6, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    iget-object v7, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget v7, v7, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mPhoneId:I

    invoke-interface {v6, v7}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getDeviceId(I)Ljava/lang/String;

    move-result-object v6

    const-string v7, "IMEI"

    invoke-virtual {v4, v7, v6}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 745
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v4, v4, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    sget-object v6, Lcom/sec/internal/ims/config/ConfigContract$PVALUE;->TERMINAL_VENDOR:Ljava/lang/String;

    const-string/jumbo v7, "terminal_vendor"

    invoke-virtual {v4, v7, v6}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 746
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v4, v4, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v6, v6, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mRcsProfile:Ljava/lang/String;

    invoke-static {v6}, Lcom/sec/internal/ims/config/ConfigContract$BUILD;->getTerminalModel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string/jumbo v8, "terminal_model"

    invoke-virtual {v4, v8, v6}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 747
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v4, v4, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v6, v6, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mRcsProfile:Ljava/lang/String;

    .line 748
    invoke-static {v6}, Lcom/sec/internal/ims/config/ConfigContract$BUILD;->getTerminalSwVersion(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 747
    const-string/jumbo v8, "terminal_sw_version"

    invoke-virtual {v4, v8, v6}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 749
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v4, v4, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    .line 750
    iget-object v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    invoke-virtual {v6}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->isSmsAppDefault()Z

    move-result v6

    if-eqz v6, :cond_3

    const-string v6, "1"

    goto :goto_1

    .line 751
    :cond_3
    const-string v6, "2"

    .line 749
    :goto_1
    const-string v9, "default_sms_app"

    invoke-virtual {v4, v9, v6}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 753
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-boolean v4, v4, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mMobileNetwork:Z

    const-string v6, "msisdn"

    const/4 v9, 0x1

    if-eqz v4, :cond_4

    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-boolean v4, v4, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mIsheaderEnrichment:Z

    if-eq v4, v9, :cond_4

    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v4, v4, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    .line 754
    invoke-virtual {v4}, Lcom/sec/internal/ims/config/SharedInfo;->getHttpResponse()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->getStatusCode()I

    move-result v4

    const/16 v10, 0x1ff

    if-ne v4, v10, :cond_6

    .line 755
    :cond_4
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v4, v4, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    invoke-interface {v4, v2}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getMsisdn(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    .line 756
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v4, v4, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v10, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v11, v10, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    .line 757
    invoke-interface {v11, v2}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getMsisdn(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->encodeRFC3986(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 756
    invoke-virtual {v4, v6, v10}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 759
    :cond_5
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v4, v4, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v10, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v10, v10, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mContext:Landroid/content/Context;

    iget-object v11, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget v11, v11, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mPhoneId:I

    iget-object v12, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v12, v12, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    .line 763
    invoke-interface {v12}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getSmsDestPort()Ljava/lang/String;

    move-result-object v12

    .line 762
    const-string/jumbo v13, "sms_dest_port"

    invoke-static {v10, v11, v13, v12}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 759
    const-string v11, "SMS_port"

    invoke-virtual {v4, v11, v10}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 764
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v4, v4, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v10, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    invoke-virtual {v10}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getToken()Ljava/lang/String;

    move-result-object v10

    const-string/jumbo v11, "token"

    invoke-virtual {v4, v11, v10}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 766
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v4, v4, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v4}, Lcom/sec/internal/ims/config/SharedInfo;->getUserMsisdn()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6

    .line 767
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v4, v4, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v10, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v11, v10, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    .line 768
    invoke-virtual {v11}, Lcom/sec/internal/ims/config/SharedInfo;->getUserMsisdn()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->encodeRFC3986(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 767
    invoke-virtual {v4, v6, v10}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 772
    :cond_6
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v4, v4, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    const-string v10, "SEC"

    invoke-virtual {v4, v7, v10}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 773
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v4, v4, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    sget-object v7, Lcom/sec/internal/ims/config/ConfigContract$PVALUE;->TERMINAL_SW_VERSION:Ljava/lang/String;

    .line 774
    invoke-direct {p0, v7}, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->cutModelInfoFromBuildVersion(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 773
    invoke-virtual {v4, v8, v7}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 777
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v4, v4, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mContext:Landroid/content/Context;

    iget-object v7, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget v7, v7, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mPhoneId:I

    iget-object v8, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget v8, v8, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mPhoneId:I

    .line 778
    invoke-static {v8}, Lcom/sec/internal/ims/config/ImsUtil;->getRcsProfile(I)Ljava/lang/String;

    move-result-object v8

    const-string/jumbo v10, "rcs_up_profile"

    invoke-static {v4, v7, v10, v8}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 779
    .local v4, "rcsProfile":Ljava/lang/String;
    sget-object v7, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v10, "rcsProfile read and used : "

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 781
    iget-object v7, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v7, v7, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    const-string/jumbo v8, "rcs_profile"

    invoke-virtual {v7, v8, v4}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 782
    iget-object v7, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v7, v7, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v8, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v8, v8, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mRcsVersion:Ljava/lang/String;

    const-string/jumbo v10, "rcs_version"

    invoke-virtual {v7, v10, v8}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 783
    iget-object v7, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v7, v7, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v8, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v8, v8, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mRcsProvisioningVersion:Ljava/lang/String;

    const-string/jumbo v10, "provisioning_version"

    invoke-virtual {v7, v10, v8}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 784
    iget-object v7, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v7, v7, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mRcsProvisioningVersion:Ljava/lang/String;

    invoke-static {v4, v7}, Lcom/sec/internal/ims/config/util/WorkflowHelper;->doesUpRcsProfileMatchProvisioningVersion(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_7

    .line 785
    sget-object v7, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Provisioning version <-> RCS profile mismatch. Rcs profile is: "

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " Provisioning version is: "

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v10, v10, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mRcsProvisioningVersion:Ljava/lang/String;

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 788
    :cond_7
    invoke-static {v4}, Lcom/sec/ims/settings/ImsProfile;->isRcsUp2Profile(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_8

    iget-object v7, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v7, v7, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mRcsAppList:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_8

    .line 789
    iget-object v7, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v7, v7, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v8, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v8, v8, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mRcsAppList:Ljava/util/List;

    const-string/jumbo v10, "||"

    invoke-static {v10, v8}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v8

    const-string v10, "app"

    invoke-virtual {v7, v10, v8}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 791
    :cond_8
    iget-object v7, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v7, v7, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v8, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    invoke-virtual {v8}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getRcsStateWithDisabledStateAndVers()I

    move-result v8

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/config/SharedInfo;->setRcsState(Ljava/lang/String;)V

    .line 792
    iget-object v7, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v7, v7, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v8, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v8, v8, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v8}, Lcom/sec/internal/ims/config/SharedInfo;->getRcsState()Ljava/lang/String;

    move-result-object v8

    const-string/jumbo v10, "rcs_state"

    invoke-virtual {v7, v10, v8}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 794
    iget-object v7, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-boolean v7, v7, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mStartForce:Z

    if-ne v7, v9, :cond_9

    sget-object v7, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_RCS_BY_USER:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    .line 795
    invoke-virtual {v7}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v7

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    iget-object v8, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v8, v8, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    .line 796
    invoke-virtual {v8}, Lcom/sec/internal/ims/config/SharedInfo;->getRcsState()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_9

    .line 797
    sget-object v7, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    const-string v8, "mStartForce: true, vers: 0"

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 798
    iget-object v7, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v7, v7, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    const-string v8, "0"

    invoke-virtual {v7, v5, v8}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 800
    :cond_9
    iget-object v7, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    invoke-virtual {v7}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getOpMode()Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    move-result-object v7

    sget-object v8, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DORMANT:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    if-ne v7, v8, :cond_a

    .line 801
    sget-object v7, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v10, "use backup version in case of dormant, vers: "

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    invoke-virtual {v10}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getVersionBackup()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 802
    iget-object v7, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v7, v7, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v8, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    invoke-virtual {v8}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getVersionBackup()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v5, v8}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 805
    :cond_a
    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v5, v5, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v7, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    invoke-virtual {v7}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getHttpResponse()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v7

    invoke-virtual {v5, v7}, Lcom/sec/internal/ims/config/SharedInfo;->setHttpResponse(Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;)V

    .line 806
    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v5, v5, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v5}, Lcom/sec/internal/ims/config/SharedInfo;->getHttpResponse()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->getStatusCode()I

    move-result v5

    const/16 v7, 0xc8

    const/4 v8, 0x0

    if-ne v5, v7, :cond_b

    .line 807
    sget-object v3, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    const-string v5, "200 OK is received, try to parse"

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 808
    new-instance v3, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Parse;

    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    invoke-direct {v3, v5, v8}, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Parse;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowUp;Lcom/sec/internal/ims/config/workflow/WorkflowUp$1;)V

    return-object v3

    .line 809
    :cond_b
    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v5, v5, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v5}, Lcom/sec/internal/ims/config/SharedInfo;->getHttpResponse()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->getStatusCode()I

    move-result v5

    const/16 v7, 0x193

    if-ne v5, v7, :cond_13

    .line 810
    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-boolean v5, v5, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mMobileNetwork:Z

    if-ne v5, v9, :cond_c

    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-boolean v5, v5, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mIsheaderEnrichment:Z

    if-nez v5, :cond_c

    .line 811
    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    sget-object v5, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_TEMPORARY:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v3, v5, v8}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->setOpMode(Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;Ljava/util/Map;)V

    .line 812
    sget-object v3, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    const-string v5, "403 is received, set version to zero"

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 813
    new-instance v3, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Finish;

    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    invoke-direct {v3, v5, v8}, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Finish;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowUp;Lcom/sec/internal/ims/config/workflow/WorkflowUp$1;)V

    return-object v3

    .line 815
    :cond_c
    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v5, v5, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v5}, Lcom/sec/internal/ims/config/SharedInfo;->getHttpParams()Ljava/util/Map;

    move-result-object v5

    invoke-interface {v5, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_12

    .line 816
    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-boolean v5, v5, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mMobileNetwork:Z

    if-nez v5, :cond_d

    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    invoke-virtual {v5}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getMsisdnSkipCount()I

    move-result v5

    const/4 v6, 0x3

    if-ne v5, v6, :cond_d

    .line 817
    sget-object v3, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    const-string v5, "Retry counter for msisdn reached. Abort."

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 818
    new-instance v3, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Finish;

    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    invoke-direct {v3, v5, v8}, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Finish;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowUp;Lcom/sec/internal/ims/config/workflow/WorkflowUp$1;)V

    return-object v3

    .line 821
    :cond_d
    sget-object v5, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    const-string v6, "no msisdn, try to get user"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 822
    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    invoke-virtual {v5}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getMsisdnSkipCount()I

    move-result v5

    const/4 v6, -0x1

    if-ne v5, v6, :cond_e

    .line 823
    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->setMsisdnSkipCount(I)V

    .line 826
    :cond_e
    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v5, v5, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mPowerController:Lcom/sec/internal/ims/config/PowerController;

    invoke-virtual {v5}, Lcom/sec/internal/ims/config/PowerController;->release()V

    .line 827
    const/4 v5, 0x0

    .line 828
    .local v5, "msisdn":Ljava/lang/String;
    iget-object v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    invoke-virtual {v6}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getLastMsisdnValue()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_f

    .line 829
    iget-object v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v6, v6, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mDialog:Lcom/sec/internal/ims/config/interfaces/IDialogAdapter;

    iget-object v7, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v7, v7, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    invoke-interface {v7}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getSimCountryCode()Ljava/lang/String;

    move-result-object v7

    iget-object v10, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    .line 830
    invoke-virtual {v10}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getLastMsisdnValue()Ljava/lang/String;

    move-result-object v10

    .line 829
    invoke-interface {v6, v7, v10}, Lcom/sec/internal/ims/config/interfaces/IDialogAdapter;->getMsisdn(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    goto :goto_2

    .line 832
    :cond_f
    iget-object v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v6, v6, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mDialog:Lcom/sec/internal/ims/config/interfaces/IDialogAdapter;

    iget-object v7, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v7, v7, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    invoke-interface {v7}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getSimCountryCode()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v7}, Lcom/sec/internal/ims/config/interfaces/IDialogAdapter;->getMsisdn(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 834
    :goto_2
    iget-object v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v6, v6, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mPowerController:Lcom/sec/internal/ims/config/PowerController;

    invoke-virtual {v6}, Lcom/sec/internal/ims/config/PowerController;->lock()V

    .line 835
    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_10

    .line 836
    sget-object v3, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v6, "user didn\'t enter msisdn finish process"

    invoke-static {v3, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 837
    new-instance v3, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Finish;

    iget-object v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    invoke-direct {v3, v6, v8}, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Finish;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowUp;Lcom/sec/internal/ims/config/workflow/WorkflowUp$1;)V

    return-object v3

    .line 838
    :cond_10
    const-string/jumbo v3, "skip"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_11

    .line 839
    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    invoke-virtual {v3}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getMsisdnSkipCount()I

    move-result v6

    add-int/2addr v6, v9

    invoke-virtual {v3, v6}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->setMsisdnSkipCount(I)V

    .line 840
    sget-object v3, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v6, "user enter skip msisdn."

    invoke-static {v3, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 842
    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    const-string/jumbo v6, "true"

    invoke-virtual {v3, v6}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->setMsisdnMsguiDisplay(Ljava/lang/String;)V

    .line 844
    new-instance v3, Landroid/content/Intent;

    invoke-direct {v3}, Landroid/content/Intent;-><init>()V

    .line 845
    .local v3, "sendIntent":Landroid/content/Intent;
    const-string v6, "com.sec.rcs.config.action.SET_SHOW_MSISDN_DIALOG"

    invoke-virtual {v3, v6}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 846
    iget-object v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    invoke-virtual {v6}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getIsNeeded()Z

    move-result v6

    const-string v7, "isNeeded"

    invoke-virtual {v3, v7, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 847
    iget-object v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v6, v6, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mContext:Landroid/content/Context;

    sget-object v7, Lcom/sec/ims/extensions/ContextExt;->ALL:Landroid/os/UserHandle;

    invoke-static {v6, v3, v7}, Lcom/sec/ims/extensions/ContextExt;->sendBroadcastAsUser(Landroid/content/Context;Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 849
    new-instance v6, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Finish;

    iget-object v7, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    invoke-direct {v6, v7, v8}, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Finish;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowUp;Lcom/sec/internal/ims/config/workflow/WorkflowUp$1;)V

    return-object v6

    .line 851
    .end local v3    # "sendIntent":Landroid/content/Intent;
    :cond_11
    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v3, v3, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v3, v5}, Lcom/sec/internal/ims/config/SharedInfo;->setUserMsisdn(Ljava/lang/String;)V

    .line 853
    new-instance v3, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Initialize;

    iget-object v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    invoke-direct {v3, v6, v8}, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Initialize;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowUp;Lcom/sec/internal/ims/config/workflow/WorkflowUp$1;)V

    return-object v3

    .line 855
    .end local v5    # "msisdn":Ljava/lang/String;
    :cond_12
    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v5, v5, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v5}, Lcom/sec/internal/ims/config/SharedInfo;->getUserMsisdn()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_13

    .line 856
    sget-object v3, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    const-string v5, "msisdn is wrong from user, try it again after 300 sec"

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 859
    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    const/16 v5, 0x12c

    invoke-virtual {v3, v5}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->setValidityTimer(I)V

    .line 860
    new-instance v3, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Finish;

    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    invoke-direct {v3, v5, v8}, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Finish;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowUp;Lcom/sec/internal/ims/config/workflow/WorkflowUp$1;)V

    return-object v3

    .line 864
    :cond_13
    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    new-instance v5, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Initialize;

    invoke-direct {v5, v3, v8}, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Initialize;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowUp;Lcom/sec/internal/ims/config/workflow/WorkflowUp$1;)V

    new-instance v6, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;

    iget-object v7, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    invoke-direct {v6, v7}, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowUp;)V

    new-instance v7, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Finish;

    iget-object v9, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    invoke-direct {v7, v9, v8}, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Finish;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowUp;Lcom/sec/internal/ims/config/workflow/WorkflowUp$1;)V

    invoke-virtual {v3, v5, v6, v7}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->handleResponseForUp(Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v3

    return-object v3
.end method
