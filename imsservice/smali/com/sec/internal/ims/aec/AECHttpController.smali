.class public Lcom/sec/internal/ims/aec/AECHttpController;
.super Ljava/lang/Object;
.source "AECHttpController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/aec/AECHttpController$Response;
    }
.end annotation


# static fields
.field private static final DO_NOT_VERIFY:Ljavax/net/ssl/HostnameVerifier;

.field private static final GET:Ljava/lang/String; = "GET"

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final MAX_CHUNK_SIZE:I = 0x7d000

.field private static final MAX_CONN_TIMEOUT:I = 0x7530

.field private static final MAX_READ_TIMEOUT:I = 0x7530

.field private static final MIN_CHUNK_SIZE:I = 0xf000

.field private static final POST:Ljava/lang/String; = "POST"

.field private static final SSL_PROTOCOL:Ljava/lang/String; = "TLS"


# instance fields
.field private mHeaders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private mHttpsURLConn:Ljavax/net/ssl/HttpsURLConnection;

.field private mNetwork:Landroid/net/Network;

.field private mParams:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mPhoneId:I

.field private mPostData:Lorg/json/JSONObject;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 31
    const-class v0, Lcom/sec/internal/ims/aec/AECHttpController;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/aec/AECHttpController;->LOG_TAG:Ljava/lang/String;

    .line 50
    sget-object v0, Lcom/sec/internal/ims/aec/-$$Lambda$AECHttpController$YiCBIfddgG_H9ZfUdWeK3T-0Sis;->INSTANCE:Lcom/sec/internal/ims/aec/-$$Lambda$AECHttpController$YiCBIfddgG_H9ZfUdWeK3T-0Sis;

    sput-object v0, Lcom/sec/internal/ims/aec/AECHttpController;->DO_NOT_VERIFY:Ljavax/net/ssl/HostnameVerifier;

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1
    .param p1, "phoneId"    # I

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mHttpsURLConn:Ljavax/net/ssl/HttpsURLConnection;

    .line 36
    iput-object v0, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mPostData:Lorg/json/JSONObject;

    .line 37
    iput-object v0, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mHeaders:Ljava/util/Map;

    .line 38
    iput-object v0, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mParams:Ljava/util/Map;

    .line 39
    iput-object v0, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mNetwork:Landroid/net/Network;

    .line 53
    iput p1, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mPhoneId:I

    .line 54
    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 30
    sget-object v0, Lcom/sec/internal/ims/aec/AECHttpController;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/aec/AECHttpController;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/aec/AECHttpController;

    .line 30
    iget v0, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mPhoneId:I

    return v0
.end method

.method private addReqHeader(Ljava/net/HttpURLConnection;Ljava/util/Map;)V
    .locals 7
    .param p1, "conn"    # Ljava/net/HttpURLConnection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/net/HttpURLConnection;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;)V"
        }
    .end annotation

    .line 207
    .local p2, "headers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    sget-object v0, Lcom/sec/internal/ims/aec/AECHttpController;->LOG_TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mPhoneId:I

    const-string v2, "+++ HTTP Request Header"

    invoke-static {v0, v2, v1}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 208
    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 209
    .local v1, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 210
    .local v3, "value":Ljava/lang/String;
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {p1, v4, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 211
    sget-object v4, Lcom/sec/internal/ims/aec/AECHttpController;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iget v6, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mPhoneId:I

    invoke-static {v4, v5, v6}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 212
    .end local v3    # "value":Ljava/lang/String;
    goto :goto_1

    .line 213
    .end local v1    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    :cond_0
    goto :goto_0

    .line 214
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/aec/AECHttpController;->LOG_TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mPhoneId:I

    const-string v2, "--- HTTP Request Header"

    invoke-static {v0, v2, v1}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 215
    return-void
.end method

.method private createReqUrl(Ljava/lang/StringBuffer;Ljava/util/Map;)Ljava/lang/StringBuffer;
    .locals 9
    .param p1, "url"    # Ljava/lang/StringBuffer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/StringBuffer;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/StringBuffer;"
        }
    .end annotation

    .line 180
    .local p2, "params":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    if-eqz p1, :cond_4

    if-eqz p2, :cond_4

    invoke-interface {p2}, Ljava/util/Map;->size()I

    move-result v0

    if-lez v0, :cond_4

    .line 181
    invoke-virtual {p1}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->charAt(I)C

    move-result v0

    const/16 v1, 0x2f

    if-ne v0, v1, :cond_0

    .line 182
    invoke-virtual {p1}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->deleteCharAt(I)Ljava/lang/StringBuffer;

    .line 184
    :cond_0
    const-string v0, "?"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 185
    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 186
    .local v1, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const-string v3, ","

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    const-string v4, "&"

    const-string v5, "="

    if-eqz v2, :cond_2

    .line 187
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 188
    .local v2, "split":[Ljava/lang/String;
    array-length v3, v2

    const/4 v6, 0x0

    :goto_1
    if-ge v6, v3, :cond_1

    aget-object v7, v2, v6

    .line 189
    .local v7, "svc":Ljava/lang/String;
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {p1, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 190
    invoke-virtual {p1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 191
    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p1, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 192
    invoke-virtual {p1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 188
    .end local v7    # "svc":Ljava/lang/String;
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 194
    .end local v2    # "split":[Ljava/lang/String;
    :cond_1
    goto :goto_2

    .line 195
    :cond_2
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 196
    invoke-virtual {p1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 197
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 198
    invoke-virtual {p1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 200
    .end local v1    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    :goto_2
    goto :goto_0

    .line 201
    :cond_3
    invoke-virtual {p1}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->deleteCharAt(I)Ljava/lang/StringBuffer;

    .line 203
    :cond_4
    return-object p1
.end method

.method private getPostData()Ljava/lang/String;
    .locals 3

    .line 71
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mPostData:Lorg/json/JSONObject;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\\\\"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getResBody(Ljava/net/HttpURLConnection;)[B
    .locals 9
    .param p1, "conn"    # Ljava/net/HttpURLConnection;

    .line 232
    const-string v0, "failed to close input stream"

    const-string v1, ""

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    .line 233
    .local v1, "body":[B
    const v2, 0x7d000

    new-array v2, v2, [B

    .line 236
    .local v2, "bodyTemp":[B
    const/4 v3, 0x0

    .line 238
    .local v3, "bodyReadTotal":I
    const/4 v4, 0x0

    .line 240
    .local v4, "in":Ljava/io/InputStream;
    :try_start_0
    new-instance v5, Ljava/io/BufferedInputStream;

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    move-object v4, v5

    .line 242
    :cond_0
    const v5, 0xf000

    invoke-virtual {v4, v2, v3, v5}, Ljava/io/InputStream;->read([BII)I

    move-result v5

    .line 243
    .local v5, "bodyReadPartial":I
    if-lez v5, :cond_1

    .line 244
    add-int/2addr v3, v5

    .line 246
    :cond_1
    if-gez v5, :cond_0

    .line 248
    const/4 v6, -0x1

    if-ne v5, v6, :cond_2

    if-lez v3, :cond_2

    .line 249
    new-array v6, v3, [B

    move-object v1, v6

    .line 250
    const/4 v6, 0x0

    invoke-static {v2, v6, v1, v6, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_0

    .line 252
    :cond_2
    sget-object v6, Lcom/sec/internal/ims/aec/AECHttpController;->LOG_TAG:Ljava/lang/String;

    const-string v7, "empty body or read error"

    iget v8, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mPhoneId:I

    invoke-static {v6, v7, v8}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 258
    :goto_0
    nop

    .line 259
    :try_start_1
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 263
    goto :goto_2

    .line 261
    :catch_0
    move-exception v6

    .line 262
    .local v6, "e":Ljava/io/IOException;
    sget-object v7, Lcom/sec/internal/ims/aec/AECHttpController;->LOG_TAG:Ljava/lang/String;

    iget v8, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mPhoneId:I

    invoke-static {v7, v0, v8}, Lcom/sec/internal/ims/aec/util/AECLog;->e(Ljava/lang/String;Ljava/lang/String;I)V

    .line 264
    .end local v6    # "e":Ljava/io/IOException;
    goto :goto_2

    .line 257
    .end local v5    # "bodyReadPartial":I
    :catchall_0
    move-exception v5

    goto :goto_3

    .line 254
    :catch_1
    move-exception v5

    .line 255
    .local v5, "e":Ljava/io/IOException;
    :try_start_2
    sget-object v6, Lcom/sec/internal/ims/aec/AECHttpController;->LOG_TAG:Ljava/lang/String;

    const-string v7, "failed to read input stream"

    iget v8, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mPhoneId:I

    invoke-static {v6, v7, v8}, Lcom/sec/internal/ims/aec/util/AECLog;->e(Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 258
    .end local v5    # "e":Ljava/io/IOException;
    if-eqz v4, :cond_3

    .line 259
    :try_start_3
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_1

    .line 261
    :catch_2
    move-exception v5

    .line 262
    .restart local v5    # "e":Ljava/io/IOException;
    sget-object v6, Lcom/sec/internal/ims/aec/AECHttpController;->LOG_TAG:Ljava/lang/String;

    iget v7, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mPhoneId:I

    invoke-static {v6, v0, v7}, Lcom/sec/internal/ims/aec/util/AECLog;->e(Ljava/lang/String;Ljava/lang/String;I)V

    .line 264
    .end local v5    # "e":Ljava/io/IOException;
    goto :goto_2

    .line 263
    :cond_3
    :goto_1
    nop

    .line 266
    :goto_2
    return-object v1

    .line 258
    :goto_3
    if-eqz v4, :cond_4

    .line 259
    :try_start_4
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_3

    goto :goto_4

    .line 261
    :catch_3
    move-exception v6

    .line 262
    .restart local v6    # "e":Ljava/io/IOException;
    sget-object v7, Lcom/sec/internal/ims/aec/AECHttpController;->LOG_TAG:Ljava/lang/String;

    iget v8, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mPhoneId:I

    invoke-static {v7, v0, v8}, Lcom/sec/internal/ims/aec/util/AECLog;->e(Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_5

    .line 263
    .end local v6    # "e":Ljava/io/IOException;
    :cond_4
    :goto_4
    nop

    :goto_5
    throw v5
.end method

.method private getResHeader(Ljava/net/HttpURLConnection;)Ljava/util/Map;
    .locals 1
    .param p1, "conn"    # Ljava/net/HttpURLConnection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/net/HttpURLConnection;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 228
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method private getResStatusCode(Ljava/net/HttpURLConnection;)I
    .locals 5
    .param p1, "conn"    # Ljava/net/HttpURLConnection;

    .line 218
    const/4 v0, 0x0

    .line 220
    .local v0, "statusCode":I
    :try_start_0
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move v0, v1

    .line 223
    goto :goto_0

    .line 221
    :catch_0
    move-exception v1

    .line 222
    .local v1, "e":Ljava/io/IOException;
    sget-object v2, Lcom/sec/internal/ims/aec/AECHttpController;->LOG_TAG:Ljava/lang/String;

    iget v3, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mPhoneId:I

    const-string v4, "failed to read status code"

    invoke-static {v2, v4, v3}, Lcom/sec/internal/ims/aec/util/AECLog;->e(Ljava/lang/String;Ljava/lang/String;I)V

    .line 224
    .end local v1    # "e":Ljava/io/IOException;
    :goto_0
    return v0
.end method

.method static synthetic lambda$static$0(Ljava/lang/String;Ljavax/net/ssl/SSLSession;)Z
    .locals 1
    .param p0, "hostname"    # Ljava/lang/String;
    .param p1, "session"    # Ljavax/net/ssl/SSLSession;

    .line 50
    const/4 v0, 0x1

    return v0
.end method

.method private openURLConnection(Ljava/lang/StringBuffer;)Ljavax/net/ssl/HttpsURLConnection;
    .locals 5
    .param p1, "sbUrl"    # Ljava/lang/StringBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 81
    :try_start_0
    new-instance v0, Ljava/net/URL;

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 82
    .local v0, "url":Ljava/net/URL;
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mNetwork:Landroid/net/Network;

    if-eqz v1, :cond_0

    .line 83
    sget-object v1, Lcom/sec/internal/ims/aec/AECHttpController;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "openURLConnection when default data off"

    iget v3, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mPhoneId:I

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 84
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mNetwork:Landroid/net/Network;

    invoke-virtual {v1, v0}, Landroid/net/Network;->openConnection(Ljava/net/URL;)Ljava/net/URLConnection;

    move-result-object v1

    .local v1, "urlConnection":Ljava/net/URLConnection;
    goto :goto_0

    .line 86
    .end local v1    # "urlConnection":Ljava/net/URLConnection;
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/aec/AECHttpController;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "openURLConnection via default data"

    iget v3, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mPhoneId:I

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 87
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v1
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    .line 95
    .end local v0    # "url":Ljava/net/URL;
    .restart local v1    # "urlConnection":Ljava/net/URLConnection;
    :goto_0
    nop

    .line 97
    instance-of v0, v1, Ljavax/net/ssl/HttpsURLConnection;

    if-eqz v0, :cond_1

    .line 100
    :try_start_1
    const-string v0, "TLS"

    invoke-static {v0}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object v0

    .line 101
    .local v0, "sc":Ljavax/net/ssl/SSLContext;
    const/4 v2, 0x0

    invoke-virtual {v0, v2, v2, v2}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    .line 102
    invoke-virtual {v0}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v2
    :try_end_1
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/security/KeyManagementException; {:try_start_1 .. :try_end_1} :catch_0

    move-object v0, v2

    .line 107
    .local v0, "socketFactory":Ljavax/net/ssl/SSLSocketFactory;
    nop

    .line 109
    move-object v2, v1

    check-cast v2, Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v2, v0}, Ljavax/net/ssl/HttpsURLConnection;->setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    .line 110
    move-object v2, v1

    check-cast v2, Ljavax/net/ssl/HttpsURLConnection;

    sget-object v3, Lcom/sec/internal/ims/aec/AECHttpController;->DO_NOT_VERIFY:Ljavax/net/ssl/HostnameVerifier;

    invoke-virtual {v2, v3}, Ljavax/net/ssl/HttpsURLConnection;->setHostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)V

    goto :goto_1

    .line 105
    .end local v0    # "socketFactory":Ljavax/net/ssl/SSLSocketFactory;
    :catch_0
    move-exception v0

    .line 106
    .local v0, "e":Ljava/security/KeyManagementException;
    new-instance v2, Ljava/security/KeyManagementException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "KeyManagementException: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/security/KeyManagementException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/security/KeyManagementException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 103
    .end local v0    # "e":Ljava/security/KeyManagementException;
    :catch_1
    move-exception v0

    .line 104
    .local v0, "e":Ljava/security/NoSuchAlgorithmException;
    new-instance v2, Ljava/security/NoSuchAlgorithmException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "NoSuchAlgorithmException: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/security/NoSuchAlgorithmException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/security/NoSuchAlgorithmException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 113
    .end local v0    # "e":Ljava/security/NoSuchAlgorithmException;
    :cond_1
    :goto_1
    move-object v0, v1

    check-cast v0, Ljavax/net/ssl/HttpsURLConnection;

    return-object v0

    .line 93
    .end local v1    # "urlConnection":Ljava/net/URLConnection;
    :catch_2
    move-exception v0

    .line 94
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/Exception;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "openURLConnection Exception: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    .line 91
    .end local v0    # "e":Ljava/lang/Exception;
    :catch_3
    move-exception v0

    .line 92
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "openURLConnection IOException: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 89
    .end local v0    # "e":Ljava/io/IOException;
    :catch_4
    move-exception v0

    .line 90
    .local v0, "e":Ljava/net/MalformedURLException;
    new-instance v1, Ljava/net/MalformedURLException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "MalformedURLException: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/net/MalformedURLException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/net/MalformedURLException;-><init>(Ljava/lang/String;)V

    throw v1
.end method


# virtual methods
.method public close()V
    .locals 3

    .line 172
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mHttpsURLConn:Ljavax/net/ssl/HttpsURLConnection;

    if-eqz v0, :cond_0

    .line 173
    sget-object v0, Lcom/sec/internal/ims/aec/AECHttpController;->LOG_TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mPhoneId:I

    const-string v2, "close HttpsURLConn"

    invoke-static {v0, v2, v1}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 174
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mHttpsURLConn:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    .line 175
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mHttpsURLConn:Ljavax/net/ssl/HttpsURLConnection;

    .line 177
    :cond_0
    return-void
.end method

.method public getURLConnection(Ljava/lang/String;)Lcom/sec/internal/ims/aec/AECHttpController$Response;
    .locals 5
    .param p1, "url"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 119
    :try_start_0
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0, p1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mParams:Ljava/util/Map;

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/aec/AECHttpController;->createReqUrl(Ljava/lang/StringBuffer;Ljava/util/Map;)Ljava/lang/StringBuffer;

    move-result-object v0

    .line 120
    .local v0, "urlConn":Ljava/lang/StringBuffer;
    sget-object v1, Lcom/sec/internal/ims/aec/AECHttpController;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[HTTP GET] "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mPhoneId:I

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 121
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/aec/AECHttpController;->openURLConnection(Ljava/lang/StringBuffer;)Ljavax/net/ssl/HttpsURLConnection;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mHttpsURLConn:Ljavax/net/ssl/HttpsURLConnection;

    .line 122
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mHttpsURLConn:Ljavax/net/ssl/HttpsURLConnection;

    iget-object v2, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mHeaders:Ljava/util/Map;

    invoke-direct {p0, v1, v2}, Lcom/sec/internal/ims/aec/AECHttpController;->addReqHeader(Ljava/net/HttpURLConnection;Ljava/util/Map;)V

    .line 123
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mHttpsURLConn:Ljavax/net/ssl/HttpsURLConnection;

    const/16 v2, 0x7530

    invoke-virtual {v1, v2}, Ljavax/net/ssl/HttpsURLConnection;->setConnectTimeout(I)V

    .line 124
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mHttpsURLConn:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v1, v2}, Ljavax/net/ssl/HttpsURLConnection;->setReadTimeout(I)V

    .line 125
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mHttpsURLConn:Ljavax/net/ssl/HttpsURLConnection;

    const-string v2, "GET"

    invoke-virtual {v1, v2}, Ljavax/net/ssl/HttpsURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 126
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mHttpsURLConn:Ljavax/net/ssl/HttpsURLConnection;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljavax/net/ssl/HttpsURLConnection;->setChunkedStreamingMode(I)V

    .line 127
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mHttpsURLConn:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v1}, Ljavax/net/ssl/HttpsURLConnection;->connect()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 134
    nop

    .line 136
    new-instance v1, Lcom/sec/internal/ims/aec/AECHttpController$Response;

    iget-object v2, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mHttpsURLConn:Ljavax/net/ssl/HttpsURLConnection;

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/aec/AECHttpController;->getResStatusCode(Ljava/net/HttpURLConnection;)I

    move-result v2

    iget-object v3, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mHttpsURLConn:Ljavax/net/ssl/HttpsURLConnection;

    invoke-direct {p0, v3}, Lcom/sec/internal/ims/aec/AECHttpController;->getResHeader(Ljava/net/HttpURLConnection;)Ljava/util/Map;

    move-result-object v3

    iget-object v4, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mHttpsURLConn:Ljavax/net/ssl/HttpsURLConnection;

    invoke-direct {p0, v4}, Lcom/sec/internal/ims/aec/AECHttpController;->getResBody(Ljava/net/HttpURLConnection;)[B

    move-result-object v4

    invoke-direct {v1, p0, v2, v3, v4}, Lcom/sec/internal/ims/aec/AECHttpController$Response;-><init>(Lcom/sec/internal/ims/aec/AECHttpController;ILjava/util/Map;[B)V

    return-object v1

    .line 131
    .end local v0    # "urlConn":Ljava/lang/StringBuffer;
    :catch_0
    move-exception v0

    .line 132
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {p0}, Lcom/sec/internal/ims/aec/AECHttpController;->close()V

    .line 133
    new-instance v1, Ljava/lang/Exception;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getURLConnection Exception: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    .line 128
    .end local v0    # "e":Ljava/lang/Exception;
    :catch_1
    move-exception v0

    .line 129
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {p0}, Lcom/sec/internal/ims/aec/AECHttpController;->close()V

    .line 130
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getURLConnection IOException: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public postURLConnection(Ljava/lang/String;)Lcom/sec/internal/ims/aec/AECHttpController$Response;
    .locals 5
    .param p1, "url"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 142
    const/4 v0, 0x0

    :try_start_0
    invoke-static {v0}, Ljava/net/CookieHandler;->setDefault(Ljava/net/CookieHandler;)V

    .line 143
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0, p1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    .line 144
    .local v0, "urlConn":Ljava/lang/StringBuffer;
    sget-object v1, Lcom/sec/internal/ims/aec/AECHttpController;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[HTTP POST] "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mPhoneId:I

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 145
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/aec/AECHttpController;->openURLConnection(Ljava/lang/StringBuffer;)Ljavax/net/ssl/HttpsURLConnection;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mHttpsURLConn:Ljavax/net/ssl/HttpsURLConnection;

    .line 146
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mHttpsURLConn:Ljavax/net/ssl/HttpsURLConnection;

    iget-object v2, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mHeaders:Ljava/util/Map;

    invoke-direct {p0, v1, v2}, Lcom/sec/internal/ims/aec/AECHttpController;->addReqHeader(Ljava/net/HttpURLConnection;Ljava/util/Map;)V

    .line 147
    sget-object v1, Lcom/sec/internal/ims/aec/AECHttpController;->LOG_TAG:Ljava/lang/String;

    const-string v2, "+++ HTTP Request Body"

    iget v3, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mPhoneId:I

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 148
    sget-object v1, Lcom/sec/internal/ims/aec/AECHttpController;->LOG_TAG:Ljava/lang/String;

    invoke-direct {p0}, Lcom/sec/internal/ims/aec/AECHttpController;->getPostData()Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mPhoneId:I

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 149
    sget-object v1, Lcom/sec/internal/ims/aec/AECHttpController;->LOG_TAG:Ljava/lang/String;

    const-string v2, "--- HTTP Request Body"

    iget v3, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mPhoneId:I

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 150
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mHttpsURLConn:Ljavax/net/ssl/HttpsURLConnection;

    const/16 v2, 0x7530

    invoke-virtual {v1, v2}, Ljavax/net/ssl/HttpsURLConnection;->setConnectTimeout(I)V

    .line 151
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mHttpsURLConn:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v1, v2}, Ljavax/net/ssl/HttpsURLConnection;->setReadTimeout(I)V

    .line 152
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mHttpsURLConn:Ljavax/net/ssl/HttpsURLConnection;

    const-string v2, "POST"

    invoke-virtual {v1, v2}, Ljavax/net/ssl/HttpsURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 153
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mHttpsURLConn:Ljavax/net/ssl/HttpsURLConnection;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljavax/net/ssl/HttpsURLConnection;->setUseCaches(Z)V

    .line 154
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mHttpsURLConn:Ljavax/net/ssl/HttpsURLConnection;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljavax/net/ssl/HttpsURLConnection;->setDoOutput(Z)V

    .line 155
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mHttpsURLConn:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v1, v2}, Ljavax/net/ssl/HttpsURLConnection;->setDoInput(Z)V

    .line 156
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mHttpsURLConn:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v1}, Ljavax/net/ssl/HttpsURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    .line 157
    .local v1, "outputStream":Ljava/io/OutputStream;
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/AECHttpController;->getPostData()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/OutputStream;->write([B)V

    .line 158
    invoke-virtual {v1}, Ljava/io/OutputStream;->flush()V

    .line 159
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 166
    .end local v1    # "outputStream":Ljava/io/OutputStream;
    nop

    .line 168
    new-instance v1, Lcom/sec/internal/ims/aec/AECHttpController$Response;

    iget-object v2, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mHttpsURLConn:Ljavax/net/ssl/HttpsURLConnection;

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/aec/AECHttpController;->getResStatusCode(Ljava/net/HttpURLConnection;)I

    move-result v2

    iget-object v3, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mHttpsURLConn:Ljavax/net/ssl/HttpsURLConnection;

    invoke-direct {p0, v3}, Lcom/sec/internal/ims/aec/AECHttpController;->getResHeader(Ljava/net/HttpURLConnection;)Ljava/util/Map;

    move-result-object v3

    iget-object v4, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mHttpsURLConn:Ljavax/net/ssl/HttpsURLConnection;

    invoke-direct {p0, v4}, Lcom/sec/internal/ims/aec/AECHttpController;->getResBody(Ljava/net/HttpURLConnection;)[B

    move-result-object v4

    invoke-direct {v1, p0, v2, v3, v4}, Lcom/sec/internal/ims/aec/AECHttpController$Response;-><init>(Lcom/sec/internal/ims/aec/AECHttpController;ILjava/util/Map;[B)V

    return-object v1

    .line 163
    .end local v0    # "urlConn":Ljava/lang/StringBuffer;
    :catch_0
    move-exception v0

    .line 164
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {p0}, Lcom/sec/internal/ims/aec/AECHttpController;->close()V

    .line 165
    new-instance v1, Ljava/lang/Exception;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "postURLConnection Exception: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    .line 160
    .end local v0    # "e":Ljava/lang/Exception;
    :catch_1
    move-exception v0

    .line 161
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {p0}, Lcom/sec/internal/ims/aec/AECHttpController;->close()V

    .line 162
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "postURLConnection IOException: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public setHeaders(Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;)V"
        }
    .end annotation

    .line 57
    .local p1, "headers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mHeaders:Ljava/util/Map;

    .line 58
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mHeaders:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 59
    return-void
.end method

.method public setNetwork(Landroid/net/Network;)V
    .locals 0
    .param p1, "network"    # Landroid/net/Network;

    .line 75
    iput-object p1, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mNetwork:Landroid/net/Network;

    .line 76
    return-void
.end method

.method public setParams(Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 62
    .local p1, "params":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mParams:Ljava/util/Map;

    .line 63
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mParams:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 64
    return-void
.end method

.method public setPostData(Lorg/json/JSONObject;)V
    .locals 0
    .param p1, "postData"    # Lorg/json/JSONObject;

    .line 67
    iput-object p1, p0, Lcom/sec/internal/ims/aec/AECHttpController;->mPostData:Lorg/json/JSONObject;

    .line 68
    return-void
.end method
