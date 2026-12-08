.class Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;
.super Ljava/lang/Object;
.source "WorkflowTce.java"

# interfaces
.implements Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/config/workflow/WorkflowTce;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FetchHttps"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowTce;)V
    .locals 0

    .line 697
    iput-object p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowTce;Lcom/sec/internal/ims/config/workflow/WorkflowTce$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowTce;
    .param p2, "x1"    # Lcom/sec/internal/ims/config/workflow/WorkflowTce$1;

    .line 697
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowTce;)V

    return-void
.end method

.method private cutModelInfoFromBuildVersion(Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .param p1, "swVersion"    # Ljava/lang/String;

    .line 786
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->getModelName()Ljava/lang/String;

    move-result-object v0

    .line 787
    .local v0, "terminalModel":Ljava/lang/String;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 788
    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 789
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

    .line 790
    aget-object v2, v1, v2

    .line 791
    .local v2, "model":Ljava/lang/String;
    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-le v3, v4, :cond_0

    .line 792
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 796
    .end local v1    # "elements":[Ljava/lang/String;
    .end local v2    # "model":Ljava/lang/String;
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x8

    if-le v1, v2, :cond_1

    .line 797
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    .line 798
    .local v1, "len":I
    add-int/lit8 v2, v1, -0x8

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 800
    .end local v1    # "len":I
    :cond_1
    return-object p1
.end method


# virtual methods
.method public run()Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 700
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/SharedInfo;->setHttpsDefault()V

    .line 701
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->getVersion()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "vers"

    invoke-virtual {v0, v2, v1}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 702
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    invoke-interface {v1}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getImsi()Ljava/lang/String;

    move-result-object v1

    const-string v3, "IMSI"

    invoke-virtual {v0, v3, v1}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 703
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    invoke-interface {v1}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getImei()Ljava/lang/String;

    move-result-object v1

    const-string v3, "IMEI"

    invoke-virtual {v0, v3, v1}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 704
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    sget-object v1, Lcom/sec/internal/ims/config/ConfigContract$PVALUE;->TERMINAL_VENDOR:Ljava/lang/String;

    const-string/jumbo v3, "terminal_vendor"

    invoke-virtual {v0, v3, v1}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 705
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    sget-object v1, Lcom/sec/internal/ims/config/ConfigContract$BUILD;->TERMINAL_MODEL:Ljava/lang/String;

    const-string/jumbo v4, "terminal_model"

    invoke-virtual {v0, v4, v1}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 706
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    sget-object v1, Lcom/sec/internal/ims/config/ConfigContract$PVALUE;->TERMINAL_SW_VERSION:Ljava/lang/String;

    const-string/jumbo v4, "terminal_sw_version"

    invoke-virtual {v0, v4, v1}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 708
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    .line 709
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->isSmsAppDefault()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "1"

    goto :goto_0

    .line 710
    :cond_0
    const-string v1, "2"

    .line 708
    :goto_0
    const-string v5, "default_sms_app"

    invoke-virtual {v0, v5, v1}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 712
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-boolean v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mMobileNetwork:Z

    const-string v1, "0"

    const-string v5, "msisdn"

    const/4 v6, 0x1

    const-string v7, ""

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-boolean v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mIsheaderEnrichment:Z

    if-eq v0, v6, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    .line 713
    invoke-virtual {v0}, Lcom/sec/internal/ims/config/SharedInfo;->getHttpResponse()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->getStatusCode()I

    move-result v0

    const/16 v8, 0x1ff

    if-ne v0, v8, :cond_3

    .line 714
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getMsisdn()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 715
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v8, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v9, v8, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    .line 716
    invoke-interface {v9}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getMsisdn()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->encodeRFC3986(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 715
    invoke-virtual {v0, v5, v8}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 718
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->LOG_TAG:Ljava/lang/String;

    const-string v8, "SMS_port set 0"

    invoke-static {v0, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 719
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    const-string v8, "SMS_port"

    invoke-virtual {v0, v8, v1}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 720
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v8, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    invoke-virtual {v8}, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->getToken()Ljava/lang/String;

    move-result-object v8

    const-string/jumbo v9, "token"

    invoke-virtual {v0, v9, v8}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 722
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/SharedInfo;->getUserMsisdn()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 723
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v8, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v9, v8, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    .line 724
    invoke-virtual {v9}, Lcom/sec/internal/ims/config/SharedInfo;->getUserMsisdn()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->encodeRFC3986(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 723
    invoke-virtual {v0, v5, v8}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 728
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->LOG_TAG:Ljava/lang/String;

    const-string v8, "TERMINAL_VENDOR/CLIENT_VENDOR: SEC"

    invoke-static {v0, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 729
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    const-string v8, "SEC"

    const-string v9, "client_vendor"

    invoke-virtual {v0, v9, v8}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 730
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v0, v3, v8}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 732
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    sget-object v3, Lcom/sec/internal/ims/config/ConfigContract$PVALUE;->TERMINAL_SW_VERSION:Ljava/lang/String;

    .line 733
    invoke-direct {p0, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->cutModelInfoFromBuildVersion(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 732
    invoke-virtual {v0, v4, v3}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 734
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->LOG_TAG:Ljava/lang/String;

    const-string v3, "RCS_PROFILE: UP_1.0"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 735
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    const-string/jumbo v3, "rcs_profile"

    const-string v4, "UP_1.0"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 736
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    const-string/jumbo v3, "provisioning_version"

    const-string v4, "2.0"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 739
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    invoke-virtual {v3}, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->getRcsStateWithDisabledStateAndVers()I

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/config/SharedInfo;->setRcsState(Ljava/lang/String;)V

    .line 740
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v3, v3, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v3}, Lcom/sec/internal/ims/config/SharedInfo;->getRcsState()Ljava/lang/String;

    move-result-object v3

    const-string/jumbo v4, "rcs_state"

    invoke-virtual {v0, v4, v3}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 742
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-boolean v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mStartForce:Z

    if-ne v0, v6, :cond_4

    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_RCS_BY_USER:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    .line 743
    invoke-virtual {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v3, v3, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v3}, Lcom/sec/internal/ims/config/SharedInfo;->getRcsState()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 744
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->LOG_TAG:Ljava/lang/String;

    const-string v3, "mStartForce: true, vers: 0"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 745
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v0, v2, v1}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 747
    :cond_4
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->getOpMode()Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DORMANT:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    if-ne v0, v1, :cond_5

    .line 748
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "use backup version in case of dormant, vers: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    invoke-virtual {v3}, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->getVersionBackup()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 749
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->getVersionBackup()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 752
    :cond_5
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->getHttpResponse()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/config/SharedInfo;->setHttpResponse(Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;)V

    .line 753
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/SharedInfo;->getHttpResponse()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->getStatusCode()I

    move-result v0

    const/16 v1, 0xc8

    const/4 v2, 0x0

    if-ne v0, v1, :cond_6

    .line 754
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->LOG_TAG:Ljava/lang/String;

    const-string v1, "200 OK is received, try to parse"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 755
    new-instance v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Parse;

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    invoke-direct {v0, v1, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Parse;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowTce;Lcom/sec/internal/ims/config/workflow/WorkflowTce$1;)V

    return-object v0

    .line 756
    :cond_6
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/SharedInfo;->getHttpResponse()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->getStatusCode()I

    move-result v0

    const/16 v1, 0x193

    if-ne v0, v1, :cond_a

    .line 757
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-boolean v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mMobileNetwork:Z

    if-ne v0, v6, :cond_7

    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-boolean v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mIsheaderEnrichment:Z

    if-nez v0, :cond_7

    .line 758
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_TEMPORARY:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->setOpMode(Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;Ljava/util/Map;)V

    .line 759
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->LOG_TAG:Ljava/lang/String;

    const-string v1, "403 received. Set version to 0. Finish"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 760
    new-instance v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Finish;

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    invoke-direct {v0, v1, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Finish;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowTce;Lcom/sec/internal/ims/config/workflow/WorkflowTce$1;)V

    return-object v0

    .line 762
    :cond_7
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/SharedInfo;->getHttpParams()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 763
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->LOG_TAG:Ljava/lang/String;

    const-string v1, "msisdn is null, try to get it from user"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 764
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mPowerController:Lcom/sec/internal/ims/config/PowerController;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/PowerController;->release()V

    .line 765
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mDialog:Lcom/sec/internal/ims/config/interfaces/IDialogAdapter;

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    invoke-interface {v1}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getSimCountryCode()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/config/interfaces/IDialogAdapter;->getMsisdn(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 766
    .local v0, "msisdn":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mPowerController:Lcom/sec/internal/ims/config/PowerController;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/PowerController;->lock()V

    .line 767
    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 768
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->LOG_TAG:Ljava/lang/String;

    const-string v3, "msisdn is also null input the dialog"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 769
    new-instance v1, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Finish;

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    invoke-direct {v1, v3, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Finish;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowTce;Lcom/sec/internal/ims/config/workflow/WorkflowTce$1;)V

    return-object v1

    .line 771
    :cond_8
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/config/SharedInfo;->setUserMsisdn(Ljava/lang/String;)V

    .line 773
    new-instance v1, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Initialize;

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    invoke-direct {v1, v3, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Initialize;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowTce;Lcom/sec/internal/ims/config/workflow/WorkflowTce$1;)V

    return-object v1

    .line 774
    .end local v0    # "msisdn":Ljava/lang/String;
    :cond_9
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/SharedInfo;->getUserMsisdn()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    .line 775
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->LOG_TAG:Ljava/lang/String;

    const-string v1, "msisdn is wrong from user, try it again after 300 sec"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 778
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    const/16 v1, 0x12c

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->setValidityTimer(I)V

    .line 779
    new-instance v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Finish;

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    invoke-direct {v0, v1, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Finish;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowTce;Lcom/sec/internal/ims/config/workflow/WorkflowTce$1;)V

    return-object v0

    .line 782
    :cond_a
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    new-instance v1, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Initialize;

    invoke-direct {v1, v0, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Initialize;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowTce;Lcom/sec/internal/ims/config/workflow/WorkflowTce$1;)V

    new-instance v3, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;

    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    invoke-direct {v3, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowTce;)V

    new-instance v4, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Finish;

    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    invoke-direct {v4, v5, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Finish;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowTce;Lcom/sec/internal/ims/config/workflow/WorkflowTce$1;)V

    invoke-virtual {v0, v1, v3, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->handleResponseForUp(Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v0

    return-object v0
.end method
