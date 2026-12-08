.class Lcom/sec/internal/ims/config/workflow/WorkflowSin$Parse;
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
    name = "Parse"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowSin;)V
    .locals 0

    .line 264
    iput-object p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Parse;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowSin;Lcom/sec/internal/ims/config/workflow/WorkflowSin$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowSin;
    .param p2, "x1"    # Lcom/sec/internal/ims/config/workflow/WorkflowSin$1;

    .line 264
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Parse;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowSin;)V

    return-void
.end method


# virtual methods
.method public run()Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 267
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Parse;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/SharedInfo;->getHttpResponse()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->getBody()[B

    move-result-object v0

    .line 268
    .local v0, "body":[B
    if-nez v0, :cond_0

    .line 269
    new-instance v1, Ljava/lang/String;

    const-string v2, ""

    invoke-direct {v1, v2}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    .line 272
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Parse;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mXmlParser:Lcom/sec/internal/ims/config/interfaces/IXmlParserAdapter;

    new-instance v2, Ljava/lang/String;

    const-string/jumbo v3, "utf-8"

    invoke-direct {v2, v0, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/config/interfaces/IXmlParserAdapter;->parse(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    .line 274
    .local v1, "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    if-eqz v1, :cond_4

    .line 278
    const-string/jumbo v2, "root/vers/version"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    .line 279
    const-string/jumbo v2, "root/vers/validity"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_1

    goto :goto_0

    .line 287
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Parse;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/config/SharedInfo;->setParsedXml(Ljava/util/Map;)V

    .line 288
    new-instance v2, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Store;

    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Parse;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    invoke-direct {v2, v4, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Store;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowSin;Lcom/sec/internal/ims/config/workflow/WorkflowSin$1;)V

    return-object v2

    .line 280
    :cond_2
    :goto_0
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->access$300()Ljava/lang/String;

    move-result-object v2

    const-string v4, "config xml must contain atleast 2 items(version & validity)."

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 281
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Parse;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v4, v2, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v4}, Lcom/sec/internal/ims/config/SharedInfo;->getHttpResponse()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->isCookie(Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 282
    new-instance v2, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Authorize;

    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Parse;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    invoke-direct {v2, v4, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Authorize;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowSin;Lcom/sec/internal/ims/config/workflow/WorkflowSin$1;)V

    return-object v2

    .line 284
    :cond_3
    new-instance v2, Lcom/sec/internal/ims/config/exception/UnknownStatusException;

    const-string v3, "no body & no cookie. something wrong"

    invoke-direct {v2, v3}, Lcom/sec/internal/ims/config/exception/UnknownStatusException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 275
    :cond_4
    new-instance v2, Lcom/sec/internal/ims/config/exception/InvalidXmlException;

    const-string v3, "no parsed xml data."

    invoke-direct {v2, v3}, Lcom/sec/internal/ims/config/exception/InvalidXmlException;-><init>(Ljava/lang/String;)V

    throw v2
.end method
