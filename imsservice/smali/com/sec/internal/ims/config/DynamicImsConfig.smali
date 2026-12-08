.class public Lcom/sec/internal/ims/config/DynamicImsConfig;
.super Ljava/lang/Object;
.source "DynamicImsConfig.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "DynamicImsConfig"


# instance fields
.field private mCachedConfig:Lcom/google/gson/JsonObject;

.field private mContext:Landroid/content/Context;

.field private final mDownloadConfigFile:Ljava/io/File;

.field private mHasNewConfig:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput-object p1, p0, Lcom/sec/internal/ims/config/DynamicImsConfig;->mContext:Landroid/content/Context;

    .line 24
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/sec/internal/ims/config/DynamicImsConfig;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "imsdownloadconfig.json"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/sec/internal/ims/config/DynamicImsConfig;->mDownloadConfigFile:Ljava/io/File;

    .line 25
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/config/DynamicImsConfig;->mHasNewConfig:Z

    .line 26
    return-void
.end method


# virtual methods
.method public clearDownloadConfig()V
    .locals 3

    .line 65
    const-string v0, "DynamicImsConfig"

    const-string v1, "clearDownloadConfig"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 66
    iget-object v1, p0, Lcom/sec/internal/ims/config/DynamicImsConfig;->mCachedConfig:Lcom/google/gson/JsonObject;

    if-eqz v1, :cond_1

    .line 68
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/config/DynamicImsConfig;->mDownloadConfigFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 69
    iget-object v1, p0, Lcom/sec/internal/ims/config/DynamicImsConfig;->mDownloadConfigFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 70
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/DynamicImsConfig;->disableUpdateConfig()V

    .line 71
    const-string v1, "Clear DownloadConfig Successfully"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 75
    :cond_0
    goto :goto_0

    .line 73
    :catch_0
    move-exception v1

    .line 74
    .local v1, "e":Ljava/lang/Exception;
    const-string v2, "has problem for delete downloaded config"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 76
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/config/DynamicImsConfig;->mCachedConfig:Lcom/google/gson/JsonObject;

    .line 78
    :cond_1
    return-void
.end method

.method public disableUpdateConfig()V
    .locals 1

    .line 81
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/config/DynamicImsConfig;->mHasNewConfig:Z

    .line 82
    return-void
.end method

.method public getDownloadConfig()Lcom/google/gson/JsonObject;
    .locals 1

    .line 61
    iget-object v0, p0, Lcom/sec/internal/ims/config/DynamicImsConfig;->mCachedConfig:Lcom/google/gson/JsonObject;

    return-object v0
.end method

.method public hasNewConfig()Z
    .locals 1

    .line 85
    iget-boolean v0, p0, Lcom/sec/internal/ims/config/DynamicImsConfig;->mHasNewConfig:Z

    return v0
.end method

.method public load()V
    .locals 3

    .line 30
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/config/DynamicImsConfig;->mDownloadConfigFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 31
    iget-object v0, p0, Lcom/sec/internal/ims/config/DynamicImsConfig;->mDownloadConfigFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-static {v0}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v0

    .line 32
    .local v0, "downloadConfig":[B
    new-instance v1, Lcom/google/gson/JsonParser;

    invoke-direct {v1}, Lcom/google/gson/JsonParser;-><init>()V

    .line 33
    .local v1, "parser":Lcom/google/gson/JsonParser;
    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v0}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v1, v2}, Lcom/google/gson/JsonParser;->parse(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v2

    invoke-virtual {v2}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v2

    iput-object v2, p0, Lcom/sec/internal/ims/config/DynamicImsConfig;->mCachedConfig:Lcom/google/gson/JsonObject;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    .line 38
    .end local v0    # "downloadConfig":[B
    .end local v1    # "parser":Lcom/google/gson/JsonParser;
    :cond_0
    goto :goto_0

    .line 36
    :catch_0
    move-exception v0

    .line 37
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 39
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method public saveDownloadConfig(Lcom/google/gson/JsonObject;)V
    .locals 4
    .param p1, "config"    # Lcom/google/gson/JsonObject;

    .line 42
    const-string v0, "DynamicImsConfig"

    const-string/jumbo v1, "saveDownloadConfig"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 44
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/config/DynamicImsConfig;->mDownloadConfigFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 45
    iget-object v1, p0, Lcom/sec/internal/ims/config/DynamicImsConfig;->mDownloadConfigFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 48
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/config/DynamicImsConfig;->mDownloadConfigFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->createNewFile()Z

    .line 49
    iget-object v1, p0, Lcom/sec/internal/ims/config/DynamicImsConfig;->mDownloadConfigFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v1

    invoke-virtual {p1}, Lcom/google/gson/JsonObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/nio/file/OpenOption;

    invoke-static {v1, v2, v3}, Ljava/nio/file/Files;->write(Ljava/nio/file/Path;[B[Ljava/nio/file/OpenOption;)Ljava/nio/file/Path;

    .line 50
    const-string/jumbo v1, "storeDownloadedConfig complete"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 51
    iput-object p1, p0, Lcom/sec/internal/ims/config/DynamicImsConfig;->mCachedConfig:Lcom/google/gson/JsonObject;

    .line 52
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/config/DynamicImsConfig;->mHasNewConfig:Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 55
    goto :goto_0

    .line 53
    :catch_0
    move-exception v0

    .line 54
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 58
    .end local v0    # "e":Ljava/io/IOException;
    :goto_0
    return-void
.end method
