.class public Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;
.super Ljava/lang/Object;
.source "IHttpAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Response"
.end annotation


# static fields
.field private static final CHARSET:Ljava/lang/String; = "utf-8"

.field public static final EXCEPTION_CONNECT:I = 0x322

.field public static final EXCEPTION_SOCKET:I = 0x323

.field public static final EXCEPTION_SOCKET_TIMEOUT:I = 0x324

.field public static final EXCEPTION_SSL:I = 0x321

.field public static final EXCEPTION_SSL_HANDSHAKE:I = 0x320

.field public static final EXCEPTION_UNKNOWN_HOST:I = 0x325


# instance fields
.field private mBody:[B

.field private mHeader:Ljava/util/Map;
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

.field private mStatusCode:I


# direct methods
.method public constructor <init>(Ljava/lang/String;ILjava/util/Map;[B)V
    .locals 2
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "statusCode"    # I
    .param p4, "body"    # [B
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;[B)V"
        }
    .end annotation

    .line 63
    .local p3, "header":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->mStatusCode:I

    .line 53
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->mHeader:Ljava/util/Map;

    .line 54
    iput-object v0, p0, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->mBody:[B

    .line 64
    const-class v0, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Init Response"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 66
    iput p2, p0, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->mStatusCode:I

    .line 67
    iput-object p3, p0, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->mHeader:Ljava/util/Map;

    .line 68
    iput-object p4, p0, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->mBody:[B

    .line 70
    invoke-direct {p0}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->debugPrint()V

    .line 71
    return-void
.end method

.method private debugPrint()V
    .locals 14

    .line 95
    const-class v0, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "HTTP(S) response : status code:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->mStatusCode:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 97
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HR:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->mStatusCode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x13030000

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 100
    iget-object v0, p0, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->mHeader:Ljava/util/Map;

    if-eqz v0, :cond_2

    .line 101
    const-class v0, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "+++ HTTP(S) response : header"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 102
    iget-object v0, p0, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->mHeader:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 103
    iget-object v0, p0, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->mHeader:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 104
    .local v1, "key":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    .line 106
    .local v2, "headerField":Ljava/lang/StringBuffer;
    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 107
    const-string v3, ":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 109
    iget-object v3, p0, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->mHeader:Ljava/util/Map;

    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 110
    .local v4, "value":Ljava/lang/String;
    const-string v5, "["

    invoke-virtual {v2, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 111
    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 112
    const-string v5, "]"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 113
    .end local v4    # "value":Ljava/lang/String;
    goto :goto_1

    .line 114
    :cond_0
    const-class v3, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 115
    .end local v1    # "key":Ljava/lang/String;
    .end local v2    # "headerField":Ljava/lang/StringBuffer;
    goto :goto_0

    .line 117
    :cond_1
    const-class v0, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "--- HTTP(S) response : header"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 121
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->mBody:[B

    const-string v1, "UnsupportedEncodingException"

    const-string/jumbo v2, "utf-8"

    if-eqz v0, :cond_4

    .line 122
    const-class v0, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v3, "+++ HTTP(S) response : body"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 124
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->mBody:[B

    array-length v0, v0

    const/16 v3, 0x100

    if-le v0, v3, :cond_3

    .line 125
    const-class v0, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/String;

    iget-object v4, p0, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->mBody:[B

    const/4 v5, 0x0

    const/16 v6, 0x80

    invoke-direct {v3, v4, v5, v6, v2}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 127
    const-class v0, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/String;

    iget-object v4, p0, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->mBody:[B

    iget-object v5, p0, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->mBody:[B

    array-length v5, v5

    sub-int/2addr v5, v6

    invoke-direct {v3, v4, v5, v6, v2}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 130
    :cond_3
    const-class v0, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/String;

    iget-object v4, p0, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->mBody:[B

    invoke-direct {v3, v4, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    .line 135
    :goto_2
    goto :goto_3

    .line 132
    :catch_0
    move-exception v0

    .line 133
    .local v0, "e":Ljava/io/UnsupportedEncodingException;
    const-class v3, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 134
    invoke-virtual {v0}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    .line 136
    .end local v0    # "e":Ljava/io/UnsupportedEncodingException;
    :goto_3
    const-class v0, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v3, "--- HTTP(S) response : body"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 139
    :cond_4
    sget-boolean v0, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;->IS_ENGG_BIN:Z

    if-eqz v0, :cond_9

    .line 140
    const/4 v0, 0x0

    .line 141
    .local v0, "httpContents":Ljava/lang/String;
    new-instance v3, Ljava/text/SimpleDateFormat;

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v5, "MM/dd/yyyy HH:mm:ss.SSS"

    invoke-direct {v3, v5, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 142
    .local v3, "sdf":Ljava/text/SimpleDateFormat;
    new-instance v4, Ljava/util/Date;

    invoke-direct {v4}, Ljava/util/Date;-><init>()V

    invoke-virtual {v3, v4}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v4

    .line 143
    .local v4, "timestamp":Ljava/lang/String;
    iget-object v5, p0, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->mHeader:Ljava/util/Map;

    const-string v6, "\n"

    if-eqz v5, :cond_7

    .line 144
    invoke-interface {v5}, Ljava/util/Map;->size()I

    move-result v5

    if-lez v5, :cond_7

    .line 145
    iget-object v5, p0, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->mHeader:Ljava/util/Map;

    invoke-interface {v5}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_4
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_7

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 146
    .local v7, "key":Ljava/lang/String;
    iget-object v8, p0, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->mHeader:Ljava/util/Map;

    invoke-interface {v8, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_5
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_6

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 147
    .local v9, "value":Ljava/lang/String;
    if-nez v0, :cond_5

    .line 148
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_6

    .line 150
    :cond_5
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, ": "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 152
    .end local v9    # "value":Ljava/lang/String;
    :goto_6
    goto :goto_5

    .line 153
    .end local v7    # "key":Ljava/lang/String;
    :cond_6
    goto :goto_4

    .line 157
    :cond_7
    iget-object v5, p0, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->mBody:[B

    if-eqz v5, :cond_8

    .line 158
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 160
    :try_start_1
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v6, Ljava/lang/String;

    iget-object v7, p0, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->mBody:[B

    invoke-direct {v6, v7, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_1 .. :try_end_1} :catch_1

    move-object v0, v1

    .line 164
    goto :goto_7

    .line 161
    :catch_1
    move-exception v2

    .line 162
    .local v2, "e":Ljava/io/UnsupportedEncodingException;
    const-class v5, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;

    invoke-virtual {v5}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 163
    invoke-virtual {v2}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    .line 167
    .end local v2    # "e":Ljava/io/UnsupportedEncodingException;
    :cond_8
    :goto_7
    if-eqz v0, :cond_9

    .line 168
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getImsDiagMonitor()Lcom/sec/internal/ims/imsservice/imslogger/ImsDiagnosticMonitorNotificationManager;

    move-result-object v5

    const/4 v6, 0x1

    const/16 v8, 0x64

    const/4 v9, 0x1

    const-string v11, ""

    const-string v12, ""

    const-string v13, ""

    move-object v7, v0

    move-object v10, v4

    invoke-virtual/range {v5 .. v13}, Lcom/sec/internal/ims/imsservice/imslogger/ImsDiagnosticMonitorNotificationManager;->onIndication(ILjava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 174
    .end local v0    # "httpContents":Ljava/lang/String;
    .end local v3    # "sdf":Ljava/text/SimpleDateFormat;
    .end local v4    # "timestamp":Ljava/lang/String;
    :cond_9
    return-void
.end method


# virtual methods
.method public getBody()[B
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->mBody:[B

    return-object v0
.end method

.method public getHeader()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 86
    iget-object v0, p0, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->mHeader:Ljava/util/Map;

    return-object v0
.end method

.method public getStatusCode()I
    .locals 1

    .line 78
    iget v0, p0, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->mStatusCode:I

    return v0
.end method

.method public setStatusCode(I)V
    .locals 0
    .param p1, "statusCode"    # I

    .line 82
    iput p1, p0, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->mStatusCode:I

    .line 83
    return-void
.end method
