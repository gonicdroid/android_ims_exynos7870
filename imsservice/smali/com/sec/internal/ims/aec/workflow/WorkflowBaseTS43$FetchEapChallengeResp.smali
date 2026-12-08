.class Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$FetchEapChallengeResp;
.super Ljava/lang/Object;
.source "WorkflowBaseTS43.java"

# interfaces
.implements Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$Workflow;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FetchEapChallengeResp"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;)V
    .locals 0

    .line 104
    iput-object p1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$FetchEapChallengeResp;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;
    .param p2, "x1"    # Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$1;

    .line 104
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$FetchEapChallengeResp;-><init>(Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;)V

    return-void
.end method


# virtual methods
.method public run()Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$Workflow;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 107
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$FetchEapChallengeResp;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    invoke-static {v0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->access$300(Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$FetchEapChallengeResp;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    iget v2, v2, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->mTryCnt:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "] move to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$FetchEapChallengeResp;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    iget v2, v2, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->mPhoneId:I

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 109
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$FetchEapChallengeResp;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    iget-object v0, v0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->mSharedInfo:Lcom/sec/internal/ims/aec/AECSharedInfo;

    invoke-virtual {v0}, Lcom/sec/internal/ims/aec/AECSharedInfo;->initHttpPostInfo()V

    .line 111
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$FetchEapChallengeResp;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    iget-object v0, v0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->mSharedInfo:Lcom/sec/internal/ims/aec/AECSharedInfo;

    invoke-virtual {v0}, Lcom/sec/internal/ims/aec/AECSharedInfo;->getHttpResponse()Lcom/sec/internal/ims/aec/AECHttpController$Response;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$FetchEapChallengeResp;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    iget-object v0, v0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->mSharedInfo:Lcom/sec/internal/ims/aec/AECSharedInfo;

    invoke-virtual {v0}, Lcom/sec/internal/ims/aec/AECSharedInfo;->getHttpResponse()Lcom/sec/internal/ims/aec/AECHttpController$Response;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/aec/AECHttpController$Response;->getHeader()Ljava/util/Map;

    move-result-object v0

    const-string v2, "Set-Cookie"

    invoke-interface {v0, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 112
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$FetchEapChallengeResp;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    iget-object v0, v0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->mSharedInfo:Lcom/sec/internal/ims/aec/AECSharedInfo;

    iget-object v3, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$FetchEapChallengeResp;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    iget-object v3, v3, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->mSharedInfo:Lcom/sec/internal/ims/aec/AECSharedInfo;

    invoke-virtual {v3}, Lcom/sec/internal/ims/aec/AECSharedInfo;->getHttpResponse()Lcom/sec/internal/ims/aec/AECHttpController$Response;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/aec/AECHttpController$Response;->getHeader()Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    const-string v3, "Cookie"

    invoke-virtual {v0, v3, v2}, Lcom/sec/internal/ims/aec/AECSharedInfo;->addHttpHeader(Ljava/lang/String;Ljava/util/List;)V

    .line 119
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$FetchEapChallengeResp;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    iget-object v0, v0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->mSharedInfo:Lcom/sec/internal/ims/aec/AECSharedInfo;

    const-string v2, "application/vnd.gsma.eap-relay.v1.0+json"

    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    const-string v3, "Content-Type"

    invoke-virtual {v0, v3, v2}, Lcom/sec/internal/ims/aec/AECSharedInfo;->addHttpHeader(Ljava/lang/String;Ljava/util/List;)V

    .line 120
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$FetchEapChallengeResp;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    iget-object v0, v0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->mSharedInfo:Lcom/sec/internal/ims/aec/AECSharedInfo;

    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$FetchEapChallengeResp;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    iget-object v2, v2, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->mSharedInfo:Lcom/sec/internal/ims/aec/AECSharedInfo;

    invoke-virtual {v2}, Lcom/sec/internal/ims/aec/AECSharedInfo;->getEapChallengeResp()Ljava/lang/String;

    move-result-object v2

    const-string v3, "eap-relay-packet"

    invoke-virtual {v0, v3, v2}, Lcom/sec/internal/ims/aec/AECSharedInfo;->addHttpPostData(Ljava/lang/String;Ljava/lang/String;)V

    .line 122
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$FetchEapChallengeResp;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    iget-object v0, v0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->mSharedInfo:Lcom/sec/internal/ims/aec/AECSharedInfo;

    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$FetchEapChallengeResp;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    iget-object v3, v2, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->mUrl:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->getHttpPostResponse(Ljava/lang/String;)Lcom/sec/internal/ims/aec/AECHttpController$Response;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/aec/AECSharedInfo;->setHttpResponse(Lcom/sec/internal/ims/aec/AECHttpController$Response;)V

    .line 123
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$FetchEapChallengeResp;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    iget-object v2, v0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->mSharedInfo:Lcom/sec/internal/ims/aec/AECSharedInfo;

    invoke-virtual {v2}, Lcom/sec/internal/ims/aec/AECSharedInfo;->getHttpResponse()Lcom/sec/internal/ims/aec/AECHttpController$Response;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/aec/AECHttpController$Response;->getStatusCode()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->setHttpResponse(I)V

    .line 124
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$FetchEapChallengeResp;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    iget-object v0, v0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->mSharedInfo:Lcom/sec/internal/ims/aec/AECSharedInfo;

    invoke-virtual {v0}, Lcom/sec/internal/ims/aec/AECSharedInfo;->getHttpResponse()Lcom/sec/internal/ims/aec/AECHttpController$Response;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/aec/AECHttpController$Response;->getStatusCode()I

    move-result v0

    if-eqz v0, :cond_1

    const/16 v2, 0xc8

    if-eq v0, v2, :cond_0

    const/16 v2, 0x190

    if-eq v0, v2, :cond_1

    const/16 v2, 0x193

    if-eq v0, v2, :cond_1

    const/16 v2, 0x1f4

    if-eq v0, v2, :cond_1

    .line 133
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$FetchEapChallengeResp;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    iget v2, v0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->mTryCnt:I

    add-int/lit8 v2, v2, -0x1

    iput v2, v0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->mTryCnt:I

    goto :goto_0

    .line 126
    :cond_0
    new-instance v0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$ParseResponse;

    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$FetchEapChallengeResp;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$ParseResponse;-><init>(Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$1;)V

    return-object v0

    .line 131
    :cond_1
    nop

    .line 137
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$FetchEapChallengeResp;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    new-instance v2, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$Initialize;

    invoke-direct {v2, v0, v1}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$Initialize;-><init>(Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$1;)V

    new-instance v3, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$FetchEapId;

    iget-object v4, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$FetchEapChallengeResp;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    invoke-direct {v3, v4, v1}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$FetchEapId;-><init>(Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$1;)V

    new-instance v4, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$Finish;

    iget-object v5, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$FetchEapChallengeResp;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    invoke-direct {v4, v5, v1}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$Finish;-><init>(Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$1;)V

    invoke-virtual {v0, v2, v3, v4}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->handleNotOkResponse(Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$Workflow;Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$Workflow;Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$Workflow;)Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$Workflow;

    move-result-object v0

    return-object v0

    .line 114
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$FetchEapChallengeResp;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    invoke-static {v0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->access$300(Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;)Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$FetchEapChallengeResp;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    iget v2, v2, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->mPhoneId:I

    const-string v3, "FetchEapChallengeResp: no cookie value in response"

    invoke-static {v0, v3, v2}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 115
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$FetchEapChallengeResp;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    iget-object v0, v0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/util/SimpleEventLog;->add(Ljava/lang/String;)V

    .line 116
    new-instance v0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$Stop;

    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$FetchEapChallengeResp;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$Stop;-><init>(Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$1;)V

    return-object v0
.end method
