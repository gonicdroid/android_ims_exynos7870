.class Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$ParseResponse;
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
    name = "ParseResponse"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;)V
    .locals 0

    .line 196
    iput-object p1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$ParseResponse;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;
    .param p2, "x1"    # Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$1;

    .line 196
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$ParseResponse;-><init>(Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;)V

    return-void
.end method


# virtual methods
.method public run()Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$Workflow;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 199
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$ParseResponse;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    invoke-static {v0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->access$300(Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$ParseResponse;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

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

    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$ParseResponse;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    iget v2, v2, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->mPhoneId:I

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 201
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$ParseResponse;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    iget-object v0, v0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->mSharedInfo:Lcom/sec/internal/ims/aec/AECSharedInfo;

    invoke-virtual {v0}, Lcom/sec/internal/ims/aec/AECSharedInfo;->getHttpResponse()Lcom/sec/internal/ims/aec/AECHttpController$Response;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/aec/AECHttpController$Response;->getHeader()Ljava/util/Map;

    move-result-object v0

    const-string v1, "Content-Type"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 202
    .local v0, "type":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$ParseResponse;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    iget-object v2, v2, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->mSharedInfo:Lcom/sec/internal/ims/aec/AECSharedInfo;

    invoke-virtual {v2}, Lcom/sec/internal/ims/aec/AECSharedInfo;->getHttpResponse()Lcom/sec/internal/ims/aec/AECHttpController$Response;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/aec/AECHttpController$Response;->getBody()[B

    move-result-object v2

    const-string/jumbo v3, "utf-8"

    invoke-direct {v1, v2, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 204
    .local v1, "body":Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$ParseResponse;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    iget-object v2, v2, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->mParserAdapter:Lcom/sec/internal/ims/aec/AECParser;

    invoke-virtual {v2, v0}, Lcom/sec/internal/ims/aec/AECParser;->isJSONValid(Ljava/util/List;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_1

    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$ParseResponse;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    iget-object v2, v2, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->mParserAdapter:Lcom/sec/internal/ims/aec/AECParser;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/aec/AECParser;->isJSONValid(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 207
    :cond_0
    new-instance v2, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$ParseConfiguration;

    iget-object v4, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$ParseResponse;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    invoke-direct {v2, v4, v3}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$ParseConfiguration;-><init>(Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$1;)V

    return-object v2

    .line 205
    :cond_1
    :goto_0
    new-instance v2, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$ParseEapChallenge;

    iget-object v4, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$ParseResponse;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    invoke-direct {v2, v4, v3}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$ParseEapChallenge;-><init>(Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$1;)V

    return-object v2
.end method
