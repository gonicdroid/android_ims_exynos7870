.class public Lcom/sec/internal/ims/presence/PresenceUploader;
.super Ljava/lang/Object;
.source "PresenceUploader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/presence/PresenceUploader$ResourceListGenerator;
    }
.end annotation


# static fields
.field private static final CONTENT_TYPE:Ljava/lang/String; = "application/resource-lists+xml; charset=utf-8"

.field private static final LOG_TAG:Ljava/lang/String; = "PresenceUploader"


# instance fields
.field private mContext:Landroid/content/Context;

.field private mRootUrl:Ljava/lang/String;

.field private mUserName:Ljava/lang/String;

.field private mUserPwd:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "rootUrl"    # Ljava/lang/String;
    .param p3, "userName"    # Ljava/lang/String;
    .param p4, "userPwd"    # Ljava/lang/String;

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/presence/PresenceUploader;->mContext:Landroid/content/Context;

    .line 25
    iput-object v0, p0, Lcom/sec/internal/ims/presence/PresenceUploader;->mUserName:Ljava/lang/String;

    .line 26
    iput-object v0, p0, Lcom/sec/internal/ims/presence/PresenceUploader;->mUserPwd:Ljava/lang/String;

    .line 27
    iput-object v0, p0, Lcom/sec/internal/ims/presence/PresenceUploader;->mRootUrl:Ljava/lang/String;

    .line 30
    iput-object p1, p0, Lcom/sec/internal/ims/presence/PresenceUploader;->mContext:Landroid/content/Context;

    .line 31
    iput-object p2, p0, Lcom/sec/internal/ims/presence/PresenceUploader;->mRootUrl:Ljava/lang/String;

    .line 32
    iput-object p3, p0, Lcom/sec/internal/ims/presence/PresenceUploader;->mUserName:Ljava/lang/String;

    .line 33
    iput-object p4, p0, Lcom/sec/internal/ims/presence/PresenceUploader;->mUserPwd:Ljava/lang/String;

    .line 34
    return-void
.end method

.method private getPresence(Ljava/lang/String;)Z
    .locals 2
    .param p1, "url"    # Ljava/lang/String;

    .line 55
    const/4 v0, 0x0

    const-string v1, "GET"

    invoke-direct {p0, p1, v1, v0, v0}, Lcom/sec/internal/ims/presence/PresenceUploader;->request(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 56
    const/4 v0, 0x1

    return v0

    .line 57
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private putPresence(Ljava/lang/String;)Z
    .locals 4
    .param p1, "url"    # Ljava/lang/String;

    .line 61
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceUploader;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceUploader;->mRootUrl:Ljava/lang/String;

    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceUploader;->mUserName:Ljava/lang/String;

    iget-object v3, p0, Lcom/sec/internal/ims/presence/PresenceUploader;->mUserPwd:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3}, Lcom/sec/internal/ims/presence/PresenceUploader$ResourceListGenerator;->generate(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 62
    .local v0, "xml":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "putPresence: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PresenceUploader"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    if-eqz v0, :cond_0

    const/4 v1, 0x0

    const-string v2, "PUT"

    invoke-direct {p0, p1, v2, v1, v0}, Lcom/sec/internal/ims/presence/PresenceUploader;->request(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 64
    const/4 v1, 0x1

    return v1

    .line 65
    :cond_0
    const/4 v1, 0x0

    return v1
.end method

.method private request(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 7
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "method"    # Ljava/lang/String;
    .param p3, "authHeader"    # Ljava/lang/String;
    .param p4, "body"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 69
    const/4 v0, 0x0

    .line 71
    .local v0, "httpReq":Lcom/sec/internal/ims/util/HttpRequest;
    const-string v1, "PUT"

    const-string v2, "GET"

    const-string v3, "application/resource-lists+xml; charset=utf-8"

    if-eqz p3, :cond_2

    .line 72
    iget-object v4, p0, Lcom/sec/internal/ims/presence/PresenceUploader;->mUserName:Ljava/lang/String;

    iget-object v5, p0, Lcom/sec/internal/ims/presence/PresenceUploader;->mUserPwd:Ljava/lang/String;

    const-string v6, "/"

    invoke-static {p3, v6, p2, v4, v5}, Lcom/sec/internal/ims/util/HttpAuthGenerator;->generate(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 73
    .local v4, "response":Ljava/lang/String;
    invoke-virtual {p2, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 74
    invoke-static {p1}, Lcom/sec/internal/ims/util/HttpRequest;->get(Ljava/lang/CharSequence;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v1

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/util/HttpRequest;->contentType(Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v1

    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/util/HttpRequest;->authorization(Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v0

    goto :goto_0

    .line 75
    :cond_0
    invoke-virtual {p2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 76
    invoke-static {p1}, Lcom/sec/internal/ims/util/HttpRequest;->put(Ljava/lang/CharSequence;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v1

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/util/HttpRequest;->contentType(Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v1

    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/util/HttpRequest;->authorization(Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v1

    invoke-virtual {v1, p4}, Lcom/sec/internal/ims/util/HttpRequest;->send(Ljava/lang/CharSequence;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v0

    .line 77
    .end local v4    # "response":Ljava/lang/String;
    :cond_1
    :goto_0
    goto :goto_1

    .line 78
    :cond_2
    invoke-virtual {p2, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 79
    invoke-static {p1}, Lcom/sec/internal/ims/util/HttpRequest;->get(Ljava/lang/CharSequence;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v1

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/util/HttpRequest;->contentType(Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v0

    goto :goto_1

    .line 80
    :cond_3
    invoke-virtual {p2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 81
    invoke-static {p1}, Lcom/sec/internal/ims/util/HttpRequest;->put(Ljava/lang/CharSequence;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v1

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/util/HttpRequest;->contentType(Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v1

    invoke-virtual {v1, p4}, Lcom/sec/internal/ims/util/HttpRequest;->send(Ljava/lang/CharSequence;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v0

    .line 84
    :cond_4
    :goto_1
    const/4 v1, 0x0

    if-nez v0, :cond_5

    .line 85
    return v1

    .line 87
    :cond_5
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/HttpRequest;->code()I

    move-result v2

    .line 88
    .local v2, "code":I
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "request: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " Receive "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/HttpRequest;->message()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "PresenceUploader"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    const/16 v3, 0xc8

    if-eq v2, v3, :cond_8

    const/16 v3, 0xc9

    if-eq v2, v3, :cond_8

    const/16 v3, 0x191

    if-eq v2, v3, :cond_6

    .line 100
    return v1

    .line 95
    :cond_6
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/HttpRequest;->wwwAuthenticate()Ljava/lang/String;

    move-result-object p3

    .line 96
    if-nez p3, :cond_7

    .line 97
    return v1

    .line 98
    :cond_7
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/sec/internal/ims/presence/PresenceUploader;->request(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    return v1

    .line 93
    :cond_8
    const/4 v1, 0x1

    return v1
.end method


# virtual methods
.method public upload()Z
    .locals 4

    .line 37
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceUploader;->mRootUrl:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceUploader;->mUserName:Ljava/lang/String;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceUploader;->mUserPwd:Ljava/lang/String;

    if-nez v0, :cond_0

    goto :goto_2

    .line 40
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceUploader;->mRootUrl:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v2, "resource-lists/users/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceUploader;->mUserName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/index"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 41
    .local v0, "url":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "URL = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "PresenceUploader"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 45
    :try_start_0
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/presence/PresenceUploader;->getPresence(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/presence/PresenceUploader;->putPresence(Ljava/lang/String;)Z

    move-result v2
    :try_end_0
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v2, :cond_1

    goto :goto_0

    .line 49
    :cond_1
    goto :goto_1

    .line 46
    :cond_2
    :goto_0
    const/4 v1, 0x1

    return v1

    .line 47
    :catch_0
    move-exception v2

    .line 48
    .local v2, "e":Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
    invoke-virtual {v2}, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;->printStackTrace()V

    .line 51
    .end local v2    # "e":Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
    :goto_1
    return v1

    .line 38
    .end local v0    # "url":Ljava/lang/String;
    :cond_3
    :goto_2
    return v1
.end method
