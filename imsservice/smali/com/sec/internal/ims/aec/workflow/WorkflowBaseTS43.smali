.class public Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;
.super Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;
.source "WorkflowBaseTS43.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$Finish;,
        Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$Stop;,
        Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$StoreConfiguration;,
        Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$ParseConfiguration;,
        Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$ParseEapChallenge;,
        Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$ParseResponse;,
        Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$WaitingEapChallengeResp;,
        Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$CalcEapChallenge;,
        Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$FetchToKen;,
        Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$FetchEapChallengeResp;,
        Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$FetchEapId;,
        Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$Initialize;
    }
.end annotation


# instance fields
.field private final LOG_TAG:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;Landroid/os/Handler;I)V
    .locals 7
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "moduleHandler"    # Landroid/os/Handler;
    .param p4, "phoneId"    # I

    .line 25
    const-class v0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;-><init>(Landroid/os/Looper;Landroid/content/Context;Landroid/os/Handler;ILjava/lang/String;)V

    .line 22
    const-class v0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->LOG_TAG:Ljava/lang/String;

    .line 26
    return-void
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    .line 21
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method doWorkflow()V
    .locals 9

    .line 30
    new-instance v0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$Initialize;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$Initialize;-><init>(Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$1;)V

    .line 31
    .local v0, "next":Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$Workflow;
    :goto_0
    if-eqz v0, :cond_2

    iget v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->mTryCnt:I

    if-ltz v2, :cond_2

    .line 33
    :try_start_0
    iget v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->mTryCnt:I

    if-nez v2, :cond_0

    .line 34
    new-instance v2, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$Finish;

    invoke-direct {v2, p0, v1}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$Finish;-><init>(Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$1;)V

    move-object v0, v2

    .line 36
    :cond_0
    invoke-interface {v0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$Workflow;->run()Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$Workflow;

    move-result-object v2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v2

    goto :goto_1

    .line 48
    :catch_0
    move-exception v2

    .line 49
    .local v2, "e":Ljava/lang/Exception;
    iget-object v3, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "doWorkflow finish: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget v6, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->mPhoneId:I

    invoke-static {v3, v4, v6}, Lcom/sec/internal/ims/aec/util/AECLog;->e(Ljava/lang/String;Ljava/lang/String;I)V

    .line 50
    iget-object v3, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/util/SimpleEventLog;->add(Ljava/lang/String;)V

    .line 51
    new-instance v3, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$Stop;

    invoke-direct {v3, p0, v1}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$Stop;-><init>(Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$1;)V

    move-object v0, v3

    .line 52
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_1
    goto :goto_0

    .line 37
    :catch_1
    move-exception v2

    .line 38
    .local v2, "e":Ljava/io/IOException;
    iget v3, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->mTryCnt:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_1

    .line 39
    iget-object v3, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "doWorkflow stop: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget v6, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->mPhoneId:I

    invoke-static {v3, v4, v6}, Lcom/sec/internal/ims/aec/util/AECLog;->e(Ljava/lang/String;Ljava/lang/String;I)V

    .line 40
    iget-object v3, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/util/SimpleEventLog;->add(Ljava/lang/String;)V

    .line 41
    new-instance v3, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$Stop;

    invoke-direct {v3, p0, v1}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$Stop;-><init>(Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$1;)V

    move-object v0, v3

    goto :goto_1

    .line 43
    :cond_1
    iget-object v3, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "doWorkflow try again: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iget v7, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->mPhoneId:I

    invoke-static {v3, v5, v7}, Lcom/sec/internal/ims/aec/util/AECLog;->e(Ljava/lang/String;Ljava/lang/String;I)V

    .line 44
    iget-object v3, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/sec/internal/ims/util/SimpleEventLog;->add(Ljava/lang/String;)V

    .line 45
    iget-object v3, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->mPowerController:Lcom/sec/internal/ims/aec/util/PowerController;

    const-wide/16 v5, 0x7d0

    iget v7, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->mTryCnt:I

    sub-int/2addr v7, v4

    iput v7, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->mTryCnt:I

    rsub-int/lit8 v4, v7, 0x3

    int-to-long v7, v4

    mul-long/2addr v7, v5

    invoke-virtual {v3, v7, v8}, Lcom/sec/internal/ims/aec/util/PowerController;->sleep(J)V

    .line 46
    new-instance v3, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$Initialize;

    invoke-direct {v3, p0, v1}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$Initialize;-><init>(Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$1;)V

    move-object v0, v3

    goto/16 :goto_1

    .line 54
    .end local v2    # "e":Ljava/io/IOException;
    :cond_2
    return-void
.end method
