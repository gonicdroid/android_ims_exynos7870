.class public abstract Lcom/sec/internal/ims/util/HttpRequest$Operation;
.super Ljava/lang/Object;
.source "HttpRequest.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/util/HttpRequest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x40c
    name = "Operation"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<V:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "TV;>;"
    }
.end annotation


# direct methods
.method protected constructor <init>()V
    .locals 0

    .line 520
    .local p0, "this":Lcom/sec/internal/ims/util/HttpRequest$Operation;, "Lcom/sec/internal/ims/util/HttpRequest$Operation<TV;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call()Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TV;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 536
    .local p0, "this":Lcom/sec/internal/ims/util/HttpRequest$Operation;, "Lcom/sec/internal/ims/util/HttpRequest$Operation<TV;>;"
    const/4 v0, 0x0

    .line 538
    .local v0, "thrown":Z
    :try_start_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/HttpRequest$Operation;->run()Ljava/lang/Object;

    move-result-object v1
    :try_end_0
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 547
    :try_start_1
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/HttpRequest$Operation;->done()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 552
    goto :goto_0

    .line 548
    :catch_0
    move-exception v2

    .line 549
    .local v2, "e":Ljava/io/IOException;
    if-eqz v0, :cond_0

    .line 538
    .end local v2    # "e":Ljava/io/IOException;
    :goto_0
    return-object v1

    .line 550
    .restart local v2    # "e":Ljava/io/IOException;
    :cond_0
    new-instance v1, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;

    invoke-direct {v1, v2}, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;-><init>(Ljava/io/IOException;)V

    throw v1

    .line 546
    .end local v2    # "e":Ljava/io/IOException;
    :catchall_0
    move-exception v1

    goto :goto_1

    .line 542
    :catch_1
    move-exception v1

    .line 543
    .local v1, "e":Ljava/io/IOException;
    const/4 v0, 0x1

    .line 544
    :try_start_2
    new-instance v2, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;

    invoke-direct {v2, v1}, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;-><init>(Ljava/io/IOException;)V

    .end local v0    # "thrown":Z
    .end local p0    # "this":Lcom/sec/internal/ims/util/HttpRequest$Operation;, "Lcom/sec/internal/ims/util/HttpRequest$Operation<TV;>;"
    throw v2

    .line 539
    .end local v1    # "e":Ljava/io/IOException;
    .restart local v0    # "thrown":Z
    .restart local p0    # "this":Lcom/sec/internal/ims/util/HttpRequest$Operation;, "Lcom/sec/internal/ims/util/HttpRequest$Operation<TV;>;"
    :catch_2
    move-exception v1

    .line 540
    .local v1, "e":Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
    const/4 v0, 0x1

    .line 541
    nop

    .end local v0    # "thrown":Z
    .end local p0    # "this":Lcom/sec/internal/ims/util/HttpRequest$Operation;, "Lcom/sec/internal/ims/util/HttpRequest$Operation<TV;>;"
    throw v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 547
    .end local v1    # "e":Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
    .restart local v0    # "thrown":Z
    .restart local p0    # "this":Lcom/sec/internal/ims/util/HttpRequest$Operation;, "Lcom/sec/internal/ims/util/HttpRequest$Operation<TV;>;"
    :goto_1
    :try_start_3
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/HttpRequest$Operation;->done()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_3

    .line 552
    goto :goto_2

    .line 548
    :catch_3
    move-exception v2

    .line 549
    .restart local v2    # "e":Ljava/io/IOException;
    if-nez v0, :cond_1

    .line 550
    new-instance v1, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;

    invoke-direct {v1, v2}, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;-><init>(Ljava/io/IOException;)V

    throw v1

    .line 552
    .end local v2    # "e":Ljava/io/IOException;
    :cond_1
    :goto_2
    throw v1
.end method

.method protected abstract done()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method protected abstract run()Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TV;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;,
            Ljava/io/IOException;
        }
    .end annotation
.end method
