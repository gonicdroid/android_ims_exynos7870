.class Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;
.super Ljava/lang/Object;
.source "WorkflowVzw.java"

# interfaces
.implements Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/config/workflow/WorkflowVzw;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FetchHttpsForEapAka"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowVzw;)V
    .locals 0

    .line 1010
    iput-object p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowVzw;Lcom/sec/internal/ims/config/workflow/WorkflowVzw$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowVzw;
    .param p2, "x1"    # Lcom/sec/internal/ims/config/workflow/WorkflowVzw$1;

    .line 1010
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowVzw;)V

    return-void
.end method


# virtual methods
.method public run()Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1013
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->initUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/config/SharedInfo;->setUrl(Ljava/lang/String;)V

    .line 1014
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/SharedInfo;->setHttpClean()V

    .line 1015
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/SharedInfo;->setHttpsDefault()V

    .line 1017
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "FetchHttpsForEapAka: mAkaResponse: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    invoke-static {v2}, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->access$300(Lcom/sec/internal/ims/config/workflow/WorkflowVzw;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1018
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    invoke-static {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->access$300(Lcom/sec/internal/ims/config/workflow/WorkflowVzw;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    invoke-static {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->access$300(Lcom/sec/internal/ims/config/workflow/WorkflowVzw;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1071
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "set only eap_payld param"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1072
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/SharedInfo;->setHttpClean()V

    .line 1073
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    invoke-static {v2}, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->access$300(Lcom/sec/internal/ims/config/workflow/WorkflowVzw;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "EAP_PAYLD"

    invoke-virtual {v0, v3, v2}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 1074
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->access$500(Lcom/sec/internal/ims/config/workflow/WorkflowVzw;Ljava/lang/String;)V

    goto/16 :goto_6

    .line 1019
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->getVersion()I

    move-result v0

    .line 1020
    .local v0, "vers":I
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->getVersionBackup()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 1021
    .local v2, "versbackup":I
    sget-object v3, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "vers: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " versbackup: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1022
    sget-object v3, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_TEMPORARY:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v3}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v3

    const/16 v4, 0x3b

    if-le v0, v3, :cond_2

    if-ne v0, v4, :cond_4

    .line 1023
    :cond_2
    sget-object v3, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->ACTIVE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v3}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v3

    if-lt v2, v3, :cond_3

    if-eq v2, v4, :cond_3

    .line 1024
    move v3, v2

    goto :goto_1

    :cond_3
    sget-object v3, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_TEMPORARY:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v3}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v3

    :goto_1
    move v0, v3

    .line 1026
    :cond_4
    sget-object v3, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "set vers to "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1027
    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    iget-object v3, v3, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    const-string/jumbo v5, "vers"

    invoke-virtual {v3, v5, v4}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 1029
    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    invoke-virtual {v3}, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->getToken()Ljava/lang/String;

    move-result-object v3

    .line 1030
    .local v3, "token":Ljava/lang/String;
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    iget-object v4, v4, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    const-string/jumbo v6, "token"

    invoke-virtual {v4, v6, v3}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 1031
    sget-object v4, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "token: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1032
    if-eqz v3, :cond_6

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_5

    goto :goto_2

    .line 1035
    :cond_5
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    iget-object v4, v4, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    iget-object v6, v6, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    invoke-interface {v6}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getImsi()Ljava/lang/String;

    move-result-object v6

    const-string v7, "IMSI"

    invoke-virtual {v4, v7, v6}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    .line 1033
    :cond_6
    :goto_2
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    iget-object v4, v4, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    invoke-static {v6}, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->access$400(Lcom/sec/internal/ims/config/workflow/WorkflowVzw;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "IMSI_EAP"

    invoke-virtual {v4, v7, v6}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 1037
    :goto_3
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    iget-object v4, v4, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    iget-object v6, v6, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    invoke-interface {v6}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getImei()Ljava/lang/String;

    move-result-object v6

    const-string v7, "IMEI"

    invoke-virtual {v4, v7, v6}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 1039
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    iget-object v4, v4, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    const-string v6, "SEC"

    const-string/jumbo v7, "terminal_vendor"

    invoke-virtual {v4, v7, v6}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 1041
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    iget-object v4, v4, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    sget-object v7, Lcom/sec/internal/ims/config/ConfigContract$BUILD;->TERMINAL_MODEL:Ljava/lang/String;

    const-string/jumbo v8, "terminal_model"

    invoke-virtual {v4, v8, v7}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 1043
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    iget-object v4, v4, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v7, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    sget-object v8, Lcom/sec/internal/ims/config/ConfigContract$PVALUE;->TERMINAL_SW_VERSION:Ljava/lang/String;

    .line 1044
    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->cutModelInfoFromBuildVersion(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 1043
    const-string/jumbo v8, "terminal_sw_version"

    invoke-virtual {v4, v8, v7}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 1045
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    iget-object v4, v4, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    const-string v7, "client_vendor"

    invoke-virtual {v4, v7, v6}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 1047
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    iget-object v4, v4, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "RCSAndr-"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    iget-object v7, v7, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->mClientVersion:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "client_version"

    invoke-virtual {v4, v7, v6}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 1050
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    iget-object v4, v4, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    iget-object v6, v6, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->mRcsVersion:Ljava/lang/String;

    const-string/jumbo v7, "rcs_version"

    invoke-virtual {v4, v7, v6}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 1051
    sget-object v4, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v6, "set rcs_profile to UP_1.0"

    invoke-static {v4, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1052
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    iget-object v4, v4, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    const-string/jumbo v6, "rcs_profile"

    const-string v7, "UP_1.0"

    invoke-virtual {v4, v6, v7}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 1053
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    iget-object v4, v4, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    const-string/jumbo v6, "provisioning_version"

    const-string v7, "2.0"

    invoke-virtual {v4, v6, v7}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 1056
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    iget-object v4, v4, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    .line 1057
    iget-object v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    iget-boolean v6, v6, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->mIsSmsDefaultApp:Z

    if-eqz v6, :cond_7

    const-string v6, "1"

    goto :goto_4

    .line 1058
    :cond_7
    const-string v6, "2"

    .line 1056
    :goto_4
    const-string v7, "default_sms_app"

    invoke-virtual {v4, v7, v6}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 1059
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    iget-object v4, v4, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    iget-boolean v6, v6, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->mIsSmsDefaultApp:Z

    if-eqz v6, :cond_8

    iget-object v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    invoke-virtual {v6}, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->getRcsStateWithDisabledStateAndVers()I

    move-result v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    goto :goto_5

    .line 1060
    :cond_8
    sget-object v6, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_RCS_BY_USER:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v6}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    .line 1059
    :goto_5
    invoke-virtual {v4, v6}, Lcom/sec/internal/ims/config/SharedInfo;->setRcsState(Ljava/lang/String;)V

    .line 1061
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    iget-object v4, v4, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    iget-object v6, v6, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v6}, Lcom/sec/internal/ims/config/SharedInfo;->getRcsState()Ljava/lang/String;

    move-result-object v6

    const-string/jumbo v7, "rcs_state"

    invoke-virtual {v4, v7, v6}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 1063
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    iget-boolean v4, v4, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->mStartForce:Z

    if-eqz v4, :cond_9

    sget-object v4, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_RCS_BY_USER:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v4}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    iget-object v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    iget-object v6, v6, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    .line 1064
    invoke-virtual {v6}, Lcom/sec/internal/ims/config/SharedInfo;->getRcsState()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_9

    .line 1065
    sget-object v4, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->LOG_TAG:Ljava/lang/String;

    const-string v6, "mStartForce: true, set vers and rcsState to 0"

    invoke-static {v4, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1066
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    iget-object v4, v4, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    const-string v6, "0"

    invoke-virtual {v4, v5, v6}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 1067
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    iget-object v4, v4, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v4, v7, v6}, Lcom/sec/internal/ims/config/SharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 1068
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    iget-object v4, v4, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v4, v6}, Lcom/sec/internal/ims/config/SharedInfo;->setRcsState(Ljava/lang/String;)V

    .line 1070
    .end local v0    # "vers":I
    .end local v2    # "versbackup":I
    .end local v3    # "token":Ljava/lang/String;
    :cond_9
    nop

    .line 1077
    :goto_6
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->getHttpResponse()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/config/SharedInfo;->setHttpResponse(Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;)V

    .line 1078
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    iget-object v2, v0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/SharedInfo;->getHttpResponse()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->getStatusCode()I

    move-result v2

    iput v2, v0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->mHttpResponse:I

    .line 1079
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "FetchHttpsForEapAka: mHttpResponse: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    iget v3, v3, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->mHttpResponse:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1080
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    iget v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->mHttpResponse:I

    const/16 v2, 0xc8

    const/4 v3, 0x0

    if-ne v0, v2, :cond_b

    .line 1081
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/SharedInfo;->getHttpResponse()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->getBody()[B

    move-result-object v0

    if-eqz v0, :cond_a

    .line 1082
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "response\'s body exists"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1083
    new-instance v0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$ParseForEapAka;

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    invoke-direct {v0, v1, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$ParseForEapAka;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowVzw;Lcom/sec/internal/ims/config/workflow/WorkflowVzw$1;)V

    return-object v0

    .line 1085
    :cond_a
    new-instance v0, Lcom/sec/internal/ims/config/exception/UnknownStatusException;

    const-string v1, "no body, something wrong"

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/config/exception/UnknownStatusException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1086
    :cond_b
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    iget v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->mHttpResponse:I

    const/16 v2, 0x1ff

    const/4 v4, 0x1

    if-ne v0, v2, :cond_d

    .line 1087
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->LOG_TAG:Ljava/lang/String;

    const-string v2, "511 is received, reset EapAka response and config info"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1088
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->access$500(Lcom/sec/internal/ims/config/workflow/WorkflowVzw;Ljava/lang/String;)V

    .line 1089
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_TEMPORARY:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v0, v1, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->setOpMode(Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;Ljava/util/Map;)V

    .line 1090
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "m511BackOffRetryCount: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    iget v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->m511BackOffRetryCount:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1091
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    iget v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->m511BackOffRetryCount:I

    const/4 v1, 0x5

    if-ge v0, v1, :cond_c

    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->backOffRetryTime:[J

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    iget v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->m511BackOffRetryCount:I

    aget-wide v0, v0, v1

    const-wide/16 v5, 0x0

    cmp-long v0, v0, v5

    if-lez v0, :cond_c

    .line 1093
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "m511BackOffRetryTime: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->backOffRetryTime:[J

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    iget v3, v3, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->m511BackOffRetryCount:I

    aget-wide v2, v2, v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1094
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->backOffRetryTime:[J

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    iget v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->m511BackOffRetryCount:I

    aget-wide v1, v1, v2

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->sleep(J)V

    .line 1095
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    iget v1, v0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->m511BackOffRetryCount:I

    add-int/2addr v1, v4

    iput v1, v0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->m511BackOffRetryCount:I

    .line 1096
    new-instance v0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowVzw;)V

    return-object v0

    .line 1098
    :cond_c
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->LOG_TAG:Ljava/lang/String;

    const-string v1, "no need to retry for 511 error, go to finish"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1099
    new-instance v0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$Finish;

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    invoke-direct {v0, v1, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$Finish;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowVzw;Lcom/sec/internal/ims/config/workflow/WorkflowVzw$1;)V

    return-object v0

    .line 1100
    :cond_d
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    iget v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->mHttpResponse:I

    const/16 v1, 0x193

    if-ne v0, v1, :cond_e

    .line 1101
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->LOG_TAG:Ljava/lang/String;

    const-string v1, "403 is received, go to finish"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1102
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    iput-boolean v4, v0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->mIsReceived403Err:Z

    .line 1103
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_TEMPORARY:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v0, v1, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->setOpMode(Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;Ljava/util/Map;)V

    .line 1104
    new-instance v0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$Finish;

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    invoke-direct {v0, v1, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$Finish;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowVzw;Lcom/sec/internal/ims/config/workflow/WorkflowVzw$1;)V

    return-object v0

    .line 1105
    :cond_e
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    iget v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->mHttpResponse:I

    const/16 v1, 0x1f4

    if-ne v0, v1, :cond_f

    .line 1106
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->LOG_TAG:Ljava/lang/String;

    const-string v1, "500 is received, go to finish"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1107
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    iput-boolean v4, v0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->mIsReceived500Err:Z

    .line 1108
    new-instance v1, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$Finish;

    invoke-direct {v1, v0, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$Finish;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowVzw;Lcom/sec/internal/ims/config/workflow/WorkflowVzw$1;)V

    return-object v1

    .line 1110
    :cond_f
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    new-instance v1, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$Initialize;

    invoke-direct {v1, v0, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$Initialize;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowVzw;Lcom/sec/internal/ims/config/workflow/WorkflowVzw$1;)V

    new-instance v2, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;

    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    invoke-direct {v2, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowVzw;)V

    new-instance v4, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$Finish;

    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$FetchHttpsForEapAka;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    invoke-direct {v4, v5, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowVzw$Finish;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowVzw;Lcom/sec/internal/ims/config/workflow/WorkflowVzw$1;)V

    invoke-virtual {v0, v1, v2, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;->handleResponseForUp(Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v0

    return-object v0
.end method
