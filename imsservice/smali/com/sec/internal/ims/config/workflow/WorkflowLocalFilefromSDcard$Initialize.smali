.class Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard$Initialize;
.super Ljava/lang/Object;
.source "WorkflowLocalFilefromSDcard.java"

# interfaces
.implements Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Initialize"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;)V
    .locals 0

    .line 101
    iput-object p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;
    .param p2, "x1"    # Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard$1;

    .line 101
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard$Initialize;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;)V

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

    .line 104
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;->access$100()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Workflow run() from  WorkflowLocalFilefromSDcard."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    const/4 v0, 0x0

    .line 106
    .local v0, "is":Ljava/io/InputStream;
    const/4 v1, 0x0

    .line 107
    .local v1, "xml":Ljava/lang/String;
    const/4 v2, 0x0

    .line 110
    .local v2, "fileName":Ljava/lang/String;
    :try_start_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "/localconfig/config-local.xml"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object v2, v3

    .line 111
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;->access$100()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "local filename = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 112
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, v2}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    move-object v0, v3

    .line 113
    invoke-virtual {v0}, Ljava/io/InputStream;->available()I

    move-result v3

    .line 114
    .local v3, "size":I
    new-array v4, v3, [B

    .line 115
    .local v4, "buffer":[B
    invoke-virtual {v0, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    .line 116
    .local v5, "len":I
    if-gez v5, :cond_0

    .line 117
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;->access$100()Ljava/lang/String;

    move-result-object v6

    const-string v7, "Exception : fail to read buffer "

    invoke-static {v6, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 119
    :cond_0
    new-instance v6, Ljava/lang/String;

    const-string/jumbo v7, "utf-8"

    invoke-direct {v6, v4, v7}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v1, v6

    .line 125
    .end local v3    # "size":I
    .end local v4    # "buffer":[B
    .end local v5    # "len":I
    nop

    .line 127
    :try_start_1
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 131
    :goto_0
    goto :goto_1

    .line 128
    :catch_0
    move-exception v3

    .line 130
    .local v3, "e":Ljava/io/IOException;
    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V

    .end local v3    # "e":Ljava/io/IOException;
    goto :goto_0

    .line 125
    :catchall_0
    move-exception v3

    goto :goto_2

    .line 120
    :catch_1
    move-exception v3

    .line 122
    .local v3, "e1":Ljava/io/IOException;
    :try_start_2
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;->access$100()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "failed to read "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 123
    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 125
    .end local v3    # "e1":Ljava/io/IOException;
    if-eqz v0, :cond_1

    .line 127
    :try_start_3
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_0

    .line 134
    :cond_1
    :goto_1
    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;

    iget-object v3, v3, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v3, v1}, Lcom/sec/internal/ims/config/SharedInfo;->setXml(Ljava/lang/String;)V

    .line 135
    new-instance v3, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard$Parse;

    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;

    const/4 v5, 0x0

    invoke-direct {v3, v4, v5}, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard$Parse;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard$1;)V

    return-object v3

    .line 125
    :goto_2
    if-eqz v0, :cond_2

    .line 127
    :try_start_4
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2

    .line 131
    goto :goto_3

    .line 128
    :catch_2
    move-exception v4

    .line 130
    .local v4, "e":Ljava/io/IOException;
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V

    .line 131
    .end local v4    # "e":Ljava/io/IOException;
    :cond_2
    :goto_3
    throw v3
.end method
