.class Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile$Initialize;
.super Ljava/lang/Object;
.source "WorkflowLocalFile.java"

# interfaces
.implements Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Initialize"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile;)V
    .locals 0

    .line 103
    iput-object p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile;Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile;
    .param p2, "x1"    # Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile$1;

    .line 103
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile$Initialize;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile;)V

    return-void
.end method


# virtual methods
.method public run()Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 106
    const/4 v0, 0x0

    .line 107
    .local v0, "is":Ljava/io/InputStream;
    const/4 v1, 0x0

    .line 108
    .local v1, "xml":Ljava/lang/String;
    const-string v2, "localconfig"

    .line 109
    .local v2, "fileName":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile;->access$100()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "local filename = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 110
    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile;->access$100()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile;->addEventLog(Ljava/lang/String;)V

    .line 113
    :try_start_0
    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile;

    iget-object v3, v3, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile;

    invoke-static {v4, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile;->access$200(Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile;Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    move-result-object v3

    move-object v0, v3

    .line 114
    invoke-virtual {v0}, Ljava/io/InputStream;->available()I

    move-result v3

    .line 115
    .local v3, "size":I
    new-array v4, v3, [B

    .line 116
    .local v4, "buffer":[B
    invoke-virtual {v0, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    .line 117
    .local v5, "len":I
    if-gez v5, :cond_0

    .line 118
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile;->access$100()Ljava/lang/String;

    move-result-object v6

    const-string v7, "Exception : fail to read buffer "

    invoke-static {v6, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    :cond_0
    new-instance v6, Ljava/lang/String;

    const-string/jumbo v7, "utf-8"

    invoke-direct {v6, v4, v7}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v1, v6

    .line 126
    .end local v3    # "size":I
    .end local v4    # "buffer":[B
    .end local v5    # "len":I
    nop

    .line 128
    :try_start_1
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 132
    :goto_0
    goto :goto_1

    .line 129
    :catch_0
    move-exception v3

    .line 131
    .local v3, "e":Ljava/io/IOException;
    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V

    .end local v3    # "e":Ljava/io/IOException;
    goto :goto_0

    .line 126
    :catchall_0
    move-exception v3

    goto :goto_2

    .line 121
    :catch_1
    move-exception v3

    .line 123
    .local v3, "e1":Ljava/io/IOException;
    :try_start_2
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile;->access$100()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "failed to read "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 124
    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 126
    .end local v3    # "e1":Ljava/io/IOException;
    if-eqz v0, :cond_1

    .line 128
    :try_start_3
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_0

    .line 135
    :cond_1
    :goto_1
    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile;

    iget-object v3, v3, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v3, v1}, Lcom/sec/internal/ims/config/SharedInfo;->setXml(Ljava/lang/String;)V

    .line 136
    new-instance v3, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile$Parse;

    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile;

    const/4 v5, 0x0

    invoke-direct {v3, v4, v5}, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile$Parse;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile;Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile$1;)V

    return-object v3

    .line 126
    :goto_2
    if-eqz v0, :cond_2

    .line 128
    :try_start_4
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2

    .line 132
    goto :goto_3

    .line 129
    :catch_2
    move-exception v4

    .line 131
    .local v4, "e":Ljava/io/IOException;
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V

    .line 132
    .end local v4    # "e":Ljava/io/IOException;
    :cond_2
    :goto_3
    throw v3
.end method
