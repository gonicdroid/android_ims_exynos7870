.class Lcom/sec/internal/ims/config/workflow/WorkflowTce$Parse;
.super Lcom/sec/internal/ims/config/workflow/WorkflowBase$Parse;
.source "WorkflowTce.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/config/workflow/WorkflowTce;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Parse"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowTce;)V
    .locals 0

    .line 840
    iput-object p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Parse;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$Parse;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowBase;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowTce;Lcom/sec/internal/ims/config/workflow/WorkflowTce$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowTce;
    .param p2, "x1"    # Lcom/sec/internal/ims/config/workflow/WorkflowTce$1;

    .line 840
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Parse;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowTce;)V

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

    .line 843
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Parse;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/SharedInfo;->getHttpResponse()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->getBody()[B

    move-result-object v0

    .line 844
    .local v0, "body":[B
    if-nez v0, :cond_0

    .line 845
    new-instance v1, Ljava/lang/String;

    const-string v2, ""

    invoke-direct {v1, v2}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    .line 848
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Parse;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mXmlParser:Lcom/sec/internal/ims/config/interfaces/IXmlParserAdapter;

    new-instance v2, Ljava/lang/String;

    const-string/jumbo v3, "utf-8"

    invoke-direct {v2, v0, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/config/interfaces/IXmlParserAdapter;->parse(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    .line 850
    .local v1, "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    if-eqz v1, :cond_4

    .line 854
    const-string/jumbo v2, "root/vers/version"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    .line 855
    const-string/jumbo v2, "root/vers/validity"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_1

    goto :goto_0

    .line 863
    :cond_1
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Parse;->parseParam(Ljava/util/Map;)V

    .line 864
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Parse;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/config/SharedInfo;->setParsedXml(Ljava/util/Map;)V

    .line 865
    new-instance v2, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Store;

    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Parse;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    invoke-direct {v2, v4, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Store;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowTce;Lcom/sec/internal/ims/config/workflow/WorkflowTce$1;)V

    return-object v2

    .line 856
    :cond_2
    :goto_0
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v4, "parsedXml need to contain version, validity items"

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 857
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Parse;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v4, v2, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v4}, Lcom/sec/internal/ims/config/SharedInfo;->getHttpResponse()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->isCookie(Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 858
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Parse;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    const-string/jumbo v4, "root/policy/sms_port"

    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    iput-object v4, v2, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mSmsPort:Ljava/lang/String;

    .line 859
    new-instance v2, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Authorize;

    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Parse;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    invoke-direct {v2, v4, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Authorize;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowTce;Lcom/sec/internal/ims/config/workflow/WorkflowTce$1;)V

    return-object v2

    .line 861
    :cond_3
    new-instance v2, Lcom/sec/internal/ims/config/exception/UnknownStatusException;

    const-string v3, "body and cookie are null"

    invoke-direct {v2, v3}, Lcom/sec/internal/ims/config/exception/UnknownStatusException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 851
    :cond_4
    new-instance v2, Lcom/sec/internal/ims/config/exception/InvalidXmlException;

    const-string/jumbo v3, "parsedXml is null"

    invoke-direct {v2, v3}, Lcom/sec/internal/ims/config/exception/InvalidXmlException;-><init>(Ljava/lang/String;)V

    throw v2
.end method
