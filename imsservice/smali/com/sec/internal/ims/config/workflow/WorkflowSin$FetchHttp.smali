.class Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttp;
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
    name = "FetchHttp"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowSin;)V
    .locals 0

    .line 123
    iput-object p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttp;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowSin;Lcom/sec/internal/ims/config/workflow/WorkflowSin$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowSin;
    .param p2, "x1"    # Lcom/sec/internal/ims/config/workflow/WorkflowSin$1;

    .line 123
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttp;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowSin;)V

    return-void
.end method


# virtual methods
.method public run()Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 126
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttp;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/SharedInfo;->setHttpDefault()V

    .line 127
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttp;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttp;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->getHttpResponse()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/config/SharedInfo;->setHttpResponse(Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;)V

    .line 128
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttp;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/SharedInfo;->getHttpResponse()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->getStatusCode()I

    move-result v0

    const/4 v1, 0x0

    const/16 v2, 0xc8

    if-eq v0, v2, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttp;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    .line 129
    invoke-virtual {v0}, Lcom/sec/internal/ims/config/SharedInfo;->getHttpResponse()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->getStatusCode()I

    move-result v0

    const/16 v2, 0x1ff

    if-ne v0, v2, :cond_0

    goto :goto_0

    .line 132
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttp;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    new-instance v2, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Initialize;

    invoke-direct {v2, v0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Initialize;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowSin;Lcom/sec/internal/ims/config/workflow/WorkflowSin$1;)V

    new-instance v3, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;

    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttp;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    invoke-direct {v3, v4, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowSin;Lcom/sec/internal/ims/config/workflow/WorkflowSin$1;)V

    new-instance v4, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Finish;

    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttp;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    invoke-direct {v4, v5, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Finish;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowSin;Lcom/sec/internal/ims/config/workflow/WorkflowSin$1;)V

    invoke-virtual {v0, v2, v3, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->handleResponse2(Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v0

    return-object v0

    .line 130
    :cond_1
    :goto_0
    new-instance v0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttp;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowSin;Lcom/sec/internal/ims/config/workflow/WorkflowSin$1;)V

    return-object v0
.end method
