.class public Lcom/sec/internal/ims/util/FileUtils;
.super Ljava/lang/Object;
.source "FileUtils.java"


# direct methods
.method private static synthetic $closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    .locals 1
    .param p0, "x0"    # Ljava/lang/Throwable;
    .param p1, "x1"    # Ljava/lang/AutoCloseable;

    .line 40
    if-eqz p0, :cond_0

    :try_start_0
    invoke-interface {p1}, Ljava/lang/AutoCloseable;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Ljava/lang/AutoCloseable;->close()V

    :goto_0
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static copyFile(Ljava/io/File;Ljava/io/File;)Z
    .locals 2
    .param p0, "sourceFile"    # Ljava/io/File;
    .param p1, "destFile"    # Ljava/io/File;

    .line 23
    :try_start_0
    invoke-static {p0, p1}, Lcom/sec/internal/ims/util/FileUtils;->copyFileOrThrow(Ljava/io/File;Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 24
    const/4 v0, 0x1

    return v0

    .line 25
    :catch_0
    move-exception v0

    .line 26
    .local v0, "e":Ljava/io/IOException;
    const/4 v1, 0x0

    return v1
.end method

.method public static copyFileOrThrow(Ljava/io/File;Ljava/io/File;)V
    .locals 8
    .param p0, "sourceFile"    # Ljava/io/File;
    .param p1, "destFile"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 31
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    .line 32
    invoke-virtual {p1}, Ljava/io/File;->createNewFile()Z

    .line 35
    :cond_0
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 36
    .local v0, "sourceStream":Ljava/io/FileInputStream;
    :try_start_0
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 35
    .local v1, "destinationStream":Ljava/io/FileOutputStream;
    nop

    .line 37
    :try_start_1
    invoke-virtual {v0}, Ljava/io/FileInputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v3

    .line 38
    .local v3, "source":Ljava/nio/channels/FileChannel;
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v2

    .line 39
    .local v2, "destination":Ljava/nio/channels/FileChannel;
    const-wide/16 v4, 0x0

    invoke-virtual {v3}, Ljava/nio/channels/FileChannel;->size()J

    move-result-wide v6

    invoke-virtual/range {v2 .. v7}, Ljava/nio/channels/FileChannel;->transferFrom(Ljava/nio/channels/ReadableByteChannel;JJ)J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 40
    nop

    .end local v2    # "destination":Ljava/nio/channels/FileChannel;
    .end local v3    # "source":Ljava/nio/channels/FileChannel;
    const/4 v2, 0x0

    :try_start_2
    invoke-static {v2, v1}, Lcom/sec/internal/ims/util/FileUtils;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .end local v1    # "destinationStream":Ljava/io/FileOutputStream;
    invoke-static {v2, v0}, Lcom/sec/internal/ims/util/FileUtils;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 41
    .end local v0    # "sourceStream":Ljava/io/FileInputStream;
    return-void

    .line 35
    .restart local v0    # "sourceStream":Ljava/io/FileInputStream;
    .restart local v1    # "destinationStream":Ljava/io/FileOutputStream;
    :catchall_0
    move-exception v2

    .end local v0    # "sourceStream":Ljava/io/FileInputStream;
    .end local v1    # "destinationStream":Ljava/io/FileOutputStream;
    .end local p0    # "sourceFile":Ljava/io/File;
    .end local p1    # "destFile":Ljava/io/File;
    :try_start_3
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 40
    .restart local v0    # "sourceStream":Ljava/io/FileInputStream;
    .restart local v1    # "destinationStream":Ljava/io/FileOutputStream;
    .restart local p0    # "sourceFile":Ljava/io/File;
    .restart local p1    # "destFile":Ljava/io/File;
    :catchall_1
    move-exception v3

    :try_start_4
    invoke-static {v2, v1}, Lcom/sec/internal/ims/util/FileUtils;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v0    # "sourceStream":Ljava/io/FileInputStream;
    .end local p0    # "sourceFile":Ljava/io/File;
    .end local p1    # "destFile":Ljava/io/File;
    throw v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 35
    .end local v1    # "destinationStream":Ljava/io/FileOutputStream;
    .restart local v0    # "sourceStream":Ljava/io/FileInputStream;
    .restart local p0    # "sourceFile":Ljava/io/File;
    .restart local p1    # "destFile":Ljava/io/File;
    :catchall_2
    move-exception v1

    .end local v0    # "sourceStream":Ljava/io/FileInputStream;
    .end local p0    # "sourceFile":Ljava/io/File;
    .end local p1    # "destFile":Ljava/io/File;
    :try_start_5
    throw v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 40
    .restart local v0    # "sourceStream":Ljava/io/FileInputStream;
    .restart local p0    # "sourceFile":Ljava/io/File;
    .restart local p1    # "destFile":Ljava/io/File;
    :catchall_3
    move-exception v2

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/FileUtils;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v2
.end method
