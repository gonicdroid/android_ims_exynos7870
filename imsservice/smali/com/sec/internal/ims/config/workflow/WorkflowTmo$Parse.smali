.class Lcom/sec/internal/ims/config/workflow/WorkflowTmo$Parse;
.super Ljava/lang/Object;
.source "WorkflowTmo.java"

# interfaces
.implements Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/config/workflow/WorkflowTmo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Parse"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTmo;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowTmo;)V
    .locals 0

    .line 200
    iput-object p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$Parse;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTmo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowTmo;Lcom/sec/internal/ims/config/workflow/WorkflowTmo$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowTmo;
    .param p2, "x1"    # Lcom/sec/internal/ims/config/workflow/WorkflowTmo$1;

    .line 200
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$Parse;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowTmo;)V

    return-void
.end method


# virtual methods
.method public run()Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 203
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$Parse;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTmo;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->mXmlParser:Lcom/sec/internal/ims/config/interfaces/IXmlParserAdapter;

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$Parse;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTmo;

    invoke-static {v1}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->access$500(Lcom/sec/internal/ims/config/workflow/WorkflowTmo;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/config/interfaces/IXmlParserAdapter;->parse(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    .line 205
    .local v0, "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    if-eqz v0, :cond_2

    .line 207
    const-string/jumbo v1, "root/vers/version"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 208
    const-string/jumbo v1, "root/vers/validity"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 213
    const-string/jumbo v1, "root/application/1/im/ext/max_adhoc_open_group_size"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 214
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$Parse;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTmo;

    invoke-static {v1, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->access$600(Lcom/sec/internal/ims/config/workflow/WorkflowTmo;Ljava/util/Map;)V

    .line 218
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$Parse;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTmo;

    invoke-static {v1}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->access$500(Lcom/sec/internal/ims/config/workflow/WorkflowTmo;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "info/raw_config_xml_file"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 220
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$Parse;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTmo;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/config/SharedInfo;->setParsedXml(Ljava/util/Map;)V

    .line 221
    new-instance v1, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$Store;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$Parse;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTmo;

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$Store;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowTmo;Lcom/sec/internal/ims/config/workflow/WorkflowTmo$1;)V

    return-object v1

    .line 209
    :cond_1
    new-instance v1, Lcom/sec/internal/ims/config/exception/InvalidXmlException;

    const-string v2, "config xml must contain atleast 2 items(version & validity)."

    invoke-direct {v1, v2}, Lcom/sec/internal/ims/config/exception/InvalidXmlException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 205
    :cond_2
    new-instance v1, Lcom/sec/internal/ims/config/exception/InvalidXmlException;

    const-string v2, "no parsed xml data."

    invoke-direct {v1, v2}, Lcom/sec/internal/ims/config/exception/InvalidXmlException;-><init>(Ljava/lang/String;)V

    throw v1
.end method
