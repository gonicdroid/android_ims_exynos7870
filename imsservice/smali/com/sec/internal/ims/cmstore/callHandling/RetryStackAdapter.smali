.class public Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;
.super Ljava/lang/Object;
.source "RetryStackAdapter.java"


# static fields
.field public static final TAG:Ljava/lang/String;

.field private static final sInstance:Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;


# instance fields
.field private mStack:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 24
    new-instance v0, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;

    invoke-direct {v0}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->sInstance:Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;

    .line 28
    const-class v0, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->TAG:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 5

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->mStack:Ljava/util/Stack;

    .line 32
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getRetryStackData()Ljava/lang/String;

    move-result-object v0

    .line 34
    .local v0, "savedData":Ljava/lang/String;
    :try_start_0
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 35
    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v1

    .line 36
    .local v1, "b":[B
    new-instance v2, Ljava/io/ByteArrayInputStream;

    invoke-direct {v2, v1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 37
    .local v2, "bi":Ljava/io/ByteArrayInputStream;
    new-instance v3, Ljava/io/ObjectInputStream;

    invoke-direct {v3, v2}, Ljava/io/ObjectInputStream;-><init>(Ljava/io/InputStream;)V

    .line 38
    .local v3, "si":Ljava/io/ObjectInputStream;
    invoke-virtual {v3}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Stack;

    iput-object v4, p0, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->mStack:Ljava/util/Stack;
    :try_end_0
    .catch Ljava/io/OptionalDataException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 46
    .end local v1    # "b":[B
    .end local v2    # "bi":Ljava/io/ByteArrayInputStream;
    .end local v3    # "si":Ljava/io/ObjectInputStream;
    :catch_0
    move-exception v1

    .line 47
    .local v1, "e":Ljava/lang/IllegalArgumentException;
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 48
    new-instance v2, Ljava/util/Stack;

    invoke-direct {v2}, Ljava/util/Stack;-><init>()V

    iput-object v2, p0, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->mStack:Ljava/util/Stack;

    .line 49
    invoke-virtual {p0}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->clearRetryHistory()V

    goto :goto_1

    .line 44
    .end local v1    # "e":Ljava/lang/IllegalArgumentException;
    :catch_1
    move-exception v1

    .line 45
    .local v1, "e":Ljava/lang/ClassNotFoundException;
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/ClassNotFoundException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .end local v1    # "e":Ljava/lang/ClassNotFoundException;
    goto :goto_0

    .line 42
    :catch_2
    move-exception v1

    .line 43
    .local v1, "e":Ljava/io/IOException;
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .end local v1    # "e":Ljava/io/IOException;
    goto :goto_0

    .line 40
    :catch_3
    move-exception v1

    .line 41
    .local v1, "e":Ljava/io/OptionalDataException;
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Ljava/io/OptionalDataException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 50
    .end local v1    # "e":Ljava/io/OptionalDataException;
    :cond_0
    :goto_0
    nop

    .line 51
    :goto_1
    return-void
.end method

.method public static getInstance()Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;
    .locals 1

    .line 54
    sget-object v0, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->sInstance:Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;

    return-object v0
.end method

.method private push(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;)V
    .locals 2
    .param p1, "request"    # Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;

    .line 94
    if-nez p1, :cond_0

    .line 95
    sget-object v0, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->TAG:Ljava/lang/String;

    const-string v1, "cloud request not valid"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 96
    return-void

    .line 99
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->mStack:Ljava/util/Stack;

    invoke-virtual {v0, p1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->saveRetryStack()V

    .line 101
    return-void
.end method

.method private saveRetryStack()V
    .locals 4

    .line 139
    sget-object v0, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "save retryStack"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 141
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 142
    .local v0, "bo":Ljava/io/ByteArrayOutputStream;
    new-instance v1, Ljava/io/ObjectOutputStream;

    invoke-direct {v1, v0}, Ljava/io/ObjectOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 143
    .local v1, "so":Ljava/io/ObjectOutputStream;
    nop

    .line 144
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->mStack:Ljava/util/Stack;

    invoke-virtual {v1, v2}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    .line 145
    invoke-virtual {v1}, Ljava/io/ObjectOutputStream;->flush()V

    .line 146
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v2, v3}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v2

    .line 147
    .local v2, "res":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->saveRetryStackData(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 152
    .end local v0    # "bo":Ljava/io/ByteArrayOutputStream;
    .end local v1    # "so":Ljava/io/ObjectOutputStream;
    .end local v2    # "res":Ljava/lang/String;
    goto :goto_0

    .line 149
    :catch_0
    move-exception v0

    .line 150
    .local v0, "e":Ljava/io/IOException;
    sget-object v1, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->TAG:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 151
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 153
    .end local v0    # "e":Ljava/io/IOException;
    :goto_0
    return-void
.end method


# virtual methods
.method public declared-synchronized checkRequestRetried(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;)Z
    .locals 2
    .param p1, "request"    # Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;

    monitor-enter p0

    .line 59
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->mStack:Ljava/util/Stack;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->mStack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->empty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 63
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->mStack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    .line 60
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;
    :cond_1
    :goto_0
    const/4 v0, 0x0

    monitor-exit p0

    return v0

    .line 58
    .end local p1    # "request":Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized clearRetryHistory()V
    .locals 2

    monitor-enter p0

    .line 122
    :try_start_0
    sget-object v0, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->TAG:Ljava/lang/String;

    const-string v1, "clearRetryCounter: retry history cleared"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 124
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->mStack:Ljava/util/Stack;

    if-eqz v0, :cond_0

    .line 125
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->mStack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->clear()V

    .line 126
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->saveRetryStack()V

    .line 128
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    const-string/jumbo v1, "retry_total_counter"

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->removeKey(Ljava/lang/String;)V

    .line 130
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    const-string v1, "last retry time"

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->removeKey(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 132
    monitor-exit p0

    return-void

    .line 121
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized getLastFailedRequest()Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    .locals 1

    monitor-enter p0

    .line 68
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->mStack:Ljava/util/Stack;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->mStack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->empty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 72
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->mStack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 69
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;
    :cond_1
    :goto_0
    const/4 v0, 0x0

    monitor-exit p0

    return-object v0

    .line 67
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized isEmpty()Z
    .locals 1

    monitor-enter p0

    .line 135
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->mStack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->isEmpty()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public isRetryTimesFinished()Z
    .locals 4

    .line 156
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getTotalRetryCounter()I

    move-result v0

    .line 157
    .local v0, "totalCounter":I
    sget-object v1, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "totalCounter: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 160
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v1

    invoke-interface {v1}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->getMaxRetryCounter()I

    move-result v1

    if-gt v1, v0, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public declared-synchronized pop()Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    .locals 2

    monitor-enter p0

    .line 104
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->mStack:Ljava/util/Stack;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->mStack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->empty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 109
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->mStack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;

    .line 110
    .local v0, "rel":Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->saveRetryStack()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 111
    monitor-exit p0

    return-object v0

    .line 105
    .end local v0    # "rel":Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;
    :cond_1
    :goto_0
    :try_start_1
    sget-object v0, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->TAG:Ljava/lang/String;

    const-string v1, "cloud request not in flow"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 106
    const/4 v0, 0x0

    monitor-exit p0

    return-object v0

    .line 103
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public retryApi(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;)V
    .locals 3
    .param p1, "retry"    # Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    .param p2, "callback"    # Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;

    .line 164
    if-nez p2, :cond_0

    .line 165
    sget-object v0, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "retryApi: API is null"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 166
    return-void

    .line 168
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "retryApi: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 169
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/HttpController;->getInstance()Lcom/sec/internal/ims/util/httpclient/HttpController;

    move-result-object v0

    invoke-interface {p1, p2}, Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;->getRetryInstance(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;)Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/httpclient/HttpController;->execute(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V

    .line 170
    return-void
.end method

.method public declared-synchronized retryLastApi(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;)Z
    .locals 4
    .param p1, "callback"    # Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;

    monitor-enter p0

    .line 173
    :try_start_0
    sget-object v0, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "retryLastApi"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 174
    const/4 v0, 0x0

    .line 175
    .local v0, "lastretry":Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->mStack:Ljava/util/Stack;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->mStack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    if-eqz p1, :cond_1

    .line 176
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->mStack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;

    move-object v0, v1

    .line 181
    if-eqz v0, :cond_0

    .line 182
    sget-object v1, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "retryLastApi: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 183
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/HttpController;->getInstance()Lcom/sec/internal/ims/util/httpclient/HttpController;

    move-result-object v1

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;->getRetryInstance(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;)Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/httpclient/HttpController;->execute(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 184
    const/4 v1, 0x1

    monitor-exit p0

    return v1

    .line 186
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;
    :cond_0
    :try_start_1
    sget-object v1, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->TAG:Ljava/lang/String;

    const-string/jumbo v3, "retryLastApi :: retry stack is empty"

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 187
    monitor-exit p0

    return v2

    .line 178
    :cond_1
    monitor-exit p0

    return v2

    .line 172
    .end local v0    # "lastretry":Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    .end local p1    # "callback":Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized saveRetryLastFailedTime(J)V
    .locals 1
    .param p1, "time"    # J

    monitor-enter p0

    .line 117
    :try_start_0
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->saveLastRetryTime(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 118
    monitor-exit p0

    return-void

    .line 116
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;
    .end local p1    # "time":J
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized searchAndPush(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;)Z
    .locals 4
    .param p1, "request"    # Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;

    monitor-enter p0

    .line 76
    const/4 v0, 0x0

    if-eqz p1, :cond_2

    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->mStack:Ljava/util/Stack;

    if-eqz v1, :cond_2

    instance-of v1, p1, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/BaseProvisionAPIRequest;

    if-nez v1, :cond_0

    goto :goto_0

    .line 80
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "searchAndPush: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->checkRequestRetried(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 83
    sget-object v1, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->TAG:Ljava/lang/String;

    const-string v2, "equal to the top api. Ignore"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 84
    monitor-exit p0

    return v0

    .line 86
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;
    :cond_1
    :try_start_1
    sget-object v0, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "push into RetryStack"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 87
    sget-object v0, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "request = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 88
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->push(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 89
    const/4 v0, 0x1

    monitor-exit p0

    return v0

    .line 77
    :cond_2
    :goto_0
    :try_start_2
    sget-object v1, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->TAG:Ljava/lang/String;

    const-string/jumbo v2, "searchAndPush: only handles ProvisionRequest"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 78
    monitor-exit p0

    return v0

    .line 75
    .end local p1    # "request":Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
