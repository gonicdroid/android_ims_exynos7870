.class public Lcom/sec/internal/ims/im/FtHttpXmlParser;
.super Ljava/lang/Object;
.source "FtHttpXmlParser.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;

.field private static final ns:Ljava/lang/String;


# instance fields
.field private mFtHttpFileInfo:Lcom/sec/internal/ims/im/FtHttpFileInfo;

.field private mFtHttpResumeInfo:Lcom/sec/internal/ims/im/FtHttpResumeInfo;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 25
    const-class v0, Lcom/sec/internal/ims/im/FtHttpXmlParser;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/im/FtHttpXmlParser;->LOG_TAG:Ljava/lang/String;

    .line 26
    const/4 v0, 0x0

    sput-object v0, Lcom/sec/internal/ims/im/FtHttpXmlParser;->ns:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static parse(Ljava/lang/String;)Lcom/sec/internal/ims/im/FtHttpFileInfo;
    .locals 2
    .param p0, "input"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 31
    new-instance v0, Lcom/sec/internal/ims/im/FtHttpXmlParser;

    invoke-direct {v0}, Lcom/sec/internal/ims/im/FtHttpXmlParser;-><init>()V

    .line 32
    .local v0, "parser":Lcom/sec/internal/ims/im/FtHttpXmlParser;
    invoke-direct {v0, p0}, Lcom/sec/internal/ims/im/FtHttpXmlParser;->parseFromString(Ljava/lang/String;)Lcom/sec/internal/ims/im/FtHttpFileInfo;

    move-result-object v1

    return-object v1
.end method

.method private parseFromString(Ljava/lang/String;)Lcom/sec/internal/ims/im/FtHttpFileInfo;
    .locals 4
    .param p1, "input"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 44
    :try_start_0
    new-instance v0, Lcom/sec/internal/ims/im/FtHttpFileInfo;

    invoke-direct {v0}, Lcom/sec/internal/ims/im/FtHttpFileInfo;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/im/FtHttpXmlParser;->mFtHttpFileInfo:Lcom/sec/internal/ims/im/FtHttpFileInfo;

    .line 45
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v0

    .line 46
    .local v0, "parser":Lorg/xmlpull/v1/XmlPullParser;
    const-string v1, "http://xmlpull.org/v1/doc/features.html#process-namespaces"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Lorg/xmlpull/v1/XmlPullParser;->setFeature(Ljava/lang/String;Z)V

    .line 47
    new-instance v1, Ljava/io/StringReader;

    invoke-direct {v1, p1}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/Reader;)V

    .line 48
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextTag()I

    .line 49
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/FtHttpXmlParser;->readFile(Lorg/xmlpull/v1/XmlPullParser;)V

    .line 51
    sget-object v1, Lcom/sec/internal/ims/im/FtHttpXmlParser;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Parsing result: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/im/FtHttpXmlParser;->mFtHttpFileInfo:Lcom/sec/internal/ims/im/FtHttpFileInfo;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    .line 55
    nop

    .end local v0    # "parser":Lorg/xmlpull/v1/XmlPullParser;
    goto :goto_0

    .line 52
    :catch_0
    move-exception v0

    .line 53
    .local v0, "e":Ljava/lang/NullPointerException;
    invoke-virtual {v0}, Ljava/lang/NullPointerException;->printStackTrace()V

    .line 54
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/sec/internal/ims/im/FtHttpXmlParser;->mFtHttpFileInfo:Lcom/sec/internal/ims/im/FtHttpFileInfo;

    .line 56
    .end local v0    # "e":Ljava/lang/NullPointerException;
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpXmlParser;->mFtHttpFileInfo:Lcom/sec/internal/ims/im/FtHttpFileInfo;

    return-object v0
.end method

.method public static parseResume(Ljava/lang/String;)Lcom/sec/internal/ims/im/FtHttpResumeInfo;
    .locals 2
    .param p0, "input"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 37
    new-instance v0, Lcom/sec/internal/ims/im/FtHttpXmlParser;

    invoke-direct {v0}, Lcom/sec/internal/ims/im/FtHttpXmlParser;-><init>()V

    .line 38
    .local v0, "parser":Lcom/sec/internal/ims/im/FtHttpXmlParser;
    invoke-direct {v0, p0}, Lcom/sec/internal/ims/im/FtHttpXmlParser;->parseResumeFromString(Ljava/lang/String;)Lcom/sec/internal/ims/im/FtHttpResumeInfo;

    move-result-object v1

    return-object v1
.end method

.method private parseResumeFromString(Ljava/lang/String;)Lcom/sec/internal/ims/im/FtHttpResumeInfo;
    .locals 4
    .param p1, "input"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    sget-object v0, Lcom/sec/internal/ims/im/FtHttpXmlParser;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Parse: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v0

    .line 64
    .local v0, "parser":Lorg/xmlpull/v1/XmlPullParser;
    const-string v1, "http://xmlpull.org/v1/doc/features.html#process-namespaces"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Lorg/xmlpull/v1/XmlPullParser;->setFeature(Ljava/lang/String;Z)V

    .line 65
    new-instance v1, Ljava/io/StringReader;

    invoke-direct {v1, p1}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/Reader;)V

    .line 66
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextTag()I

    .line 67
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/FtHttpXmlParser;->readFileResumeInfo(Lorg/xmlpull/v1/XmlPullParser;)Lcom/sec/internal/ims/im/FtHttpResumeInfo;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/im/FtHttpXmlParser;->mFtHttpResumeInfo:Lcom/sec/internal/ims/im/FtHttpResumeInfo;

    .line 69
    sget-object v1, Lcom/sec/internal/ims/im/FtHttpXmlParser;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Parsing result: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/im/FtHttpXmlParser;->mFtHttpResumeInfo:Lcom/sec/internal/ims/im/FtHttpResumeInfo;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 70
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpXmlParser;->mFtHttpResumeInfo:Lcom/sec/internal/ims/im/FtHttpResumeInfo;

    return-object v1
.end method

.method private readBrandedUrl(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;
    .locals 4
    .param p1, "parser"    # Lorg/xmlpull/v1/XmlPullParser;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 188
    sget-object v0, Lcom/sec/internal/ims/im/FtHttpXmlParser;->ns:Ljava/lang/String;

    const-string v1, "e:branded-url"

    const/4 v2, 0x2

    invoke-interface {p1, v2, v0, v1}, Lorg/xmlpull/v1/XmlPullParser;->require(ILjava/lang/String;Ljava/lang/String;)V

    .line 189
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/FtHttpXmlParser;->readText(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v0

    .line 190
    .local v0, "brandedUrl":Ljava/lang/String;
    sget-object v2, Lcom/sec/internal/ims/im/FtHttpXmlParser;->ns:Ljava/lang/String;

    const/4 v3, 0x3

    invoke-interface {p1, v3, v2, v1}, Lorg/xmlpull/v1/XmlPullParser;->require(ILjava/lang/String;Ljava/lang/String;)V

    .line 191
    return-object v0
.end method

.method private readContentType(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;
    .locals 4
    .param p1, "parser"    # Lorg/xmlpull/v1/XmlPullParser;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 162
    sget-object v0, Lcom/sec/internal/ims/im/FtHttpXmlParser;->ns:Ljava/lang/String;

    const-string v1, "content-type"

    const/4 v2, 0x2

    invoke-interface {p1, v2, v0, v1}, Lorg/xmlpull/v1/XmlPullParser;->require(ILjava/lang/String;Ljava/lang/String;)V

    .line 163
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/FtHttpXmlParser;->readText(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v0

    .line 164
    .local v0, "contentType":Ljava/lang/String;
    sget-object v2, Lcom/sec/internal/ims/im/FtHttpXmlParser;->ns:Ljava/lang/String;

    const/4 v3, 0x3

    invoke-interface {p1, v3, v2, v1}, Lorg/xmlpull/v1/XmlPullParser;->require(ILjava/lang/String;Ljava/lang/String;)V

    .line 165
    return-object v0
.end method

.method private readData(Lorg/xmlpull/v1/XmlPullParser;)Lcom/sec/internal/ims/im/FtHttpFileInfo$Data;
    .locals 6
    .param p1, "parser"    # Lorg/xmlpull/v1/XmlPullParser;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 170
    sget-object v0, Lcom/sec/internal/ims/im/FtHttpXmlParser;->ns:Ljava/lang/String;

    const-string v1, "data"

    const/4 v2, 0x2

    invoke-interface {p1, v2, v0, v1}, Lorg/xmlpull/v1/XmlPullParser;->require(ILjava/lang/String;Ljava/lang/String;)V

    .line 172
    const-string v0, ""

    .line 173
    .local v0, "url":Ljava/lang/String;
    const-string v2, ""

    .line 174
    .local v2, "until":Ljava/lang/String;
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v3

    .line 175
    .local v3, "tag":Ljava/lang/String;
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 176
    const/4 v4, 0x0

    const-string/jumbo v5, "url"

    invoke-interface {p1, v4, v5}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 177
    const-string/jumbo v5, "until"

    invoke-interface {p1, v4, v5}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 178
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->nextTag()I

    .line 181
    :cond_0
    const/4 v4, 0x3

    sget-object v5, Lcom/sec/internal/ims/im/FtHttpXmlParser;->ns:Ljava/lang/String;

    invoke-interface {p1, v4, v5, v1}, Lorg/xmlpull/v1/XmlPullParser;->require(ILjava/lang/String;Ljava/lang/String;)V

    .line 183
    new-instance v1, Lcom/sec/internal/ims/im/FtHttpFileInfo$Data;

    new-instance v4, Ljava/net/URL;

    invoke-direct {v4, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v4, v2}, Lcom/sec/internal/ims/im/FtHttpFileInfo$Data;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    return-object v1
.end method

.method private readFile(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 5
    .param p1, "parser"    # Lorg/xmlpull/v1/XmlPullParser;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 75
    sget-object v0, Lcom/sec/internal/ims/im/FtHttpXmlParser;->ns:Ljava/lang/String;

    const-string v1, "file"

    const/4 v2, 0x2

    invoke-interface {p1, v2, v0, v1}, Lorg/xmlpull/v1/XmlPullParser;->require(ILjava/lang/String;Ljava/lang/String;)V

    .line 77
    :goto_0
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v0

    const/4 v3, 0x3

    if-eq v0, v3, :cond_4

    .line 78
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    if-eq v0, v2, :cond_0

    .line 79
    goto :goto_0

    .line 81
    :cond_0
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v0

    .line 83
    .local v0, "name":Ljava/lang/String;
    const-string v3, "file-info"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 84
    sget-object v3, Lcom/sec/internal/ims/im/FtHttpXmlParser;->ns:Ljava/lang/String;

    const-string/jumbo v4, "type"

    invoke-interface {p1, v3, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 85
    .local v3, "type":Ljava/lang/String;
    const-string/jumbo v4, "thumbnail"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 86
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/FtHttpXmlParser;->readThumbnailInfo(Lorg/xmlpull/v1/XmlPullParser;)V

    goto :goto_1

    .line 87
    :cond_1
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 88
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/FtHttpXmlParser;->readFileInfo(Lorg/xmlpull/v1/XmlPullParser;)V

    .line 90
    .end local v3    # "type":Ljava/lang/String;
    :cond_2
    :goto_1
    goto :goto_2

    .line 91
    :cond_3
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/FtHttpXmlParser;->skip(Lorg/xmlpull/v1/XmlPullParser;)V

    .line 93
    .end local v0    # "name":Ljava/lang/String;
    :goto_2
    goto :goto_0

    .line 94
    :cond_4
    return-void
.end method

.method private readFileInfo(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 7
    .param p1, "parser"    # Lorg/xmlpull/v1/XmlPullParser;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 117
    sget-object v0, Lcom/sec/internal/ims/im/FtHttpXmlParser;->ns:Ljava/lang/String;

    const-string v1, "file-info"

    const/4 v2, 0x2

    invoke-interface {p1, v2, v0, v1}, Lorg/xmlpull/v1/XmlPullParser;->require(ILjava/lang/String;Ljava/lang/String;)V

    .line 119
    sget-object v0, Lcom/sec/internal/ims/im/FtHttpXmlParser;->ns:Ljava/lang/String;

    const-string v3, "file-disposition"

    invoke-interface {p1, v0, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 120
    .local v0, "disposition":Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtHttpXmlParser;->mFtHttpFileInfo:Lcom/sec/internal/ims/im/FtHttpFileInfo;

    invoke-virtual {v3, v0}, Lcom/sec/internal/ims/im/FtHttpFileInfo;->setFileDisposition(Ljava/lang/String;)V

    .line 122
    :goto_0
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v3

    const/4 v4, 0x3

    if-eq v3, v4, :cond_7

    .line 123
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v3

    if-eq v3, v2, :cond_0

    .line 124
    goto :goto_0

    .line 126
    :cond_0
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v3

    .line 127
    .local v3, "name":Ljava/lang/String;
    const-string v4, "file-size"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 128
    iget-object v4, p0, Lcom/sec/internal/ims/im/FtHttpXmlParser;->mFtHttpFileInfo:Lcom/sec/internal/ims/im/FtHttpFileInfo;

    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/FtHttpXmlParser;->readFileSize(Lorg/xmlpull/v1/XmlPullParser;)J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Lcom/sec/internal/ims/im/FtHttpFileInfo;->setFileSize(J)V

    goto :goto_1

    .line 129
    :cond_1
    const-string v4, "file-name"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 130
    iget-object v4, p0, Lcom/sec/internal/ims/im/FtHttpXmlParser;->mFtHttpFileInfo:Lcom/sec/internal/ims/im/FtHttpFileInfo;

    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/FtHttpXmlParser;->readFileName(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/im/FtHttpFileInfo;->setFileName(Ljava/lang/String;)V

    goto :goto_1

    .line 131
    :cond_2
    const-string v4, "content-type"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 132
    iget-object v4, p0, Lcom/sec/internal/ims/im/FtHttpXmlParser;->mFtHttpFileInfo:Lcom/sec/internal/ims/im/FtHttpFileInfo;

    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/FtHttpXmlParser;->readContentType(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/im/FtHttpFileInfo;->setContentType(Ljava/lang/String;)V

    goto :goto_1

    .line 133
    :cond_3
    const-string v4, "data"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 134
    iget-object v4, p0, Lcom/sec/internal/ims/im/FtHttpXmlParser;->mFtHttpFileInfo:Lcom/sec/internal/ims/im/FtHttpFileInfo;

    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/FtHttpXmlParser;->readData(Lorg/xmlpull/v1/XmlPullParser;)Lcom/sec/internal/ims/im/FtHttpFileInfo$Data;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/im/FtHttpFileInfo;->setData(Lcom/sec/internal/ims/im/FtHttpFileInfo$Data;)V

    goto :goto_1

    .line 135
    :cond_4
    const-string v4, "e:branded-url"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 136
    iget-object v4, p0, Lcom/sec/internal/ims/im/FtHttpXmlParser;->mFtHttpFileInfo:Lcom/sec/internal/ims/im/FtHttpFileInfo;

    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/FtHttpXmlParser;->readBrandedUrl(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/im/FtHttpFileInfo;->setBrandedUrl(Ljava/lang/String;)V

    goto :goto_1

    .line 137
    :cond_5
    const-string v4, "am:playing-length"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 138
    iget-object v4, p0, Lcom/sec/internal/ims/im/FtHttpXmlParser;->mFtHttpFileInfo:Lcom/sec/internal/ims/im/FtHttpFileInfo;

    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/FtHttpXmlParser;->readPlayingLength(Lorg/xmlpull/v1/XmlPullParser;)I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/im/FtHttpFileInfo;->setPlayingLength(I)V

    goto :goto_1

    .line 140
    :cond_6
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/FtHttpXmlParser;->skip(Lorg/xmlpull/v1/XmlPullParser;)V

    .line 142
    .end local v3    # "name":Ljava/lang/String;
    :goto_1
    goto/16 :goto_0

    .line 143
    :cond_7
    sget-object v2, Lcom/sec/internal/ims/im/FtHttpXmlParser;->ns:Ljava/lang/String;

    invoke-interface {p1, v4, v2, v1}, Lorg/xmlpull/v1/XmlPullParser;->require(ILjava/lang/String;Ljava/lang/String;)V

    .line 144
    return-void
.end method

.method private readFileName(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;
    .locals 4
    .param p1, "parser"    # Lorg/xmlpull/v1/XmlPullParser;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 154
    sget-object v0, Lcom/sec/internal/ims/im/FtHttpXmlParser;->ns:Ljava/lang/String;

    const-string v1, "file-name"

    const/4 v2, 0x2

    invoke-interface {p1, v2, v0, v1}, Lorg/xmlpull/v1/XmlPullParser;->require(ILjava/lang/String;Ljava/lang/String;)V

    .line 155
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/FtHttpXmlParser;->readText(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v0

    .line 156
    .local v0, "fileName":Ljava/lang/String;
    sget-object v2, Lcom/sec/internal/ims/im/FtHttpXmlParser;->ns:Ljava/lang/String;

    const/4 v3, 0x3

    invoke-interface {p1, v3, v2, v1}, Lorg/xmlpull/v1/XmlPullParser;->require(ILjava/lang/String;Ljava/lang/String;)V

    .line 157
    return-object v0
.end method

.method private readFileResumeInfo(Lorg/xmlpull/v1/XmlPullParser;)Lcom/sec/internal/ims/im/FtHttpResumeInfo;
    .locals 13
    .param p1, "parser"    # Lorg/xmlpull/v1/XmlPullParser;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 196
    sget-object v0, Lcom/sec/internal/ims/im/FtHttpXmlParser;->ns:Ljava/lang/String;

    const-string v1, "file-resume-info"

    const/4 v2, 0x2

    invoke-interface {p1, v2, v0, v1}, Lorg/xmlpull/v1/XmlPullParser;->require(ILjava/lang/String;Ljava/lang/String;)V

    .line 198
    const-wide/16 v3, 0x0

    .line 199
    .local v3, "start":J
    const-wide/16 v5, 0x0

    .line 200
    .local v5, "end":J
    const-string v0, ""

    .line 201
    .local v0, "url":Ljava/lang/String;
    :goto_0
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v7

    const/4 v8, 0x3

    if-eq v7, v8, :cond_6

    .line 202
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v7

    if-eq v7, v2, :cond_0

    .line 203
    goto :goto_0

    .line 205
    :cond_0
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v7

    .line 207
    .local v7, "name":Ljava/lang/String;
    const-string v8, "file-range"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_3

    .line 208
    sget-object v8, Lcom/sec/internal/ims/im/FtHttpXmlParser;->ns:Ljava/lang/String;

    const-string/jumbo v9, "start"

    invoke-interface {p1, v8, v9}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 209
    .local v8, "str":Ljava/lang/String;
    if-eqz v8, :cond_1

    .line 210
    invoke-static {v8}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    .line 213
    :cond_1
    sget-object v9, Lcom/sec/internal/ims/im/FtHttpXmlParser;->ns:Ljava/lang/String;

    const-string v10, "end"

    invoke-interface {p1, v9, v10}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 214
    if-eqz v8, :cond_2

    .line 215
    invoke-static {v8}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    .line 217
    :cond_2
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->nextTag()I

    .line 218
    .end local v8    # "str":Ljava/lang/String;
    goto :goto_1

    :cond_3
    const-string v8, "data"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_5

    .line 219
    sget-object v8, Lcom/sec/internal/ims/im/FtHttpXmlParser;->ns:Ljava/lang/String;

    const-string/jumbo v9, "url"

    invoke-interface {p1, v8, v9}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 220
    .restart local v8    # "str":Ljava/lang/String;
    if-eqz v8, :cond_4

    .line 221
    move-object v0, v8

    .line 223
    :cond_4
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->nextTag()I

    .line 224
    .end local v8    # "str":Ljava/lang/String;
    goto :goto_1

    .line 225
    :cond_5
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/FtHttpXmlParser;->skip(Lorg/xmlpull/v1/XmlPullParser;)V

    .line 227
    .end local v7    # "name":Ljava/lang/String;
    :goto_1
    goto :goto_0

    .line 229
    :cond_6
    sget-object v2, Lcom/sec/internal/ims/im/FtHttpXmlParser;->ns:Ljava/lang/String;

    invoke-interface {p1, v8, v2, v1}, Lorg/xmlpull/v1/XmlPullParser;->require(ILjava/lang/String;Ljava/lang/String;)V

    .line 231
    new-instance v1, Lcom/sec/internal/ims/im/FtHttpResumeInfo;

    new-instance v12, Ljava/net/URL;

    invoke-direct {v12, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    move-object v7, v1

    move-wide v8, v3

    move-wide v10, v5

    invoke-direct/range {v7 .. v12}, Lcom/sec/internal/ims/im/FtHttpResumeInfo;-><init>(JJLjava/net/URL;)V

    return-object v1
.end method

.method private readFileSize(Lorg/xmlpull/v1/XmlPullParser;)J
    .locals 5
    .param p1, "parser"    # Lorg/xmlpull/v1/XmlPullParser;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 147
    sget-object v0, Lcom/sec/internal/ims/im/FtHttpXmlParser;->ns:Ljava/lang/String;

    const-string v1, "file-size"

    const/4 v2, 0x2

    invoke-interface {p1, v2, v0, v1}, Lorg/xmlpull/v1/XmlPullParser;->require(ILjava/lang/String;Ljava/lang/String;)V

    .line 148
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/FtHttpXmlParser;->readText(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    .line 149
    .local v2, "fileSize":J
    sget-object v0, Lcom/sec/internal/ims/im/FtHttpXmlParser;->ns:Ljava/lang/String;

    const/4 v4, 0x3

    invoke-interface {p1, v4, v0, v1}, Lorg/xmlpull/v1/XmlPullParser;->require(ILjava/lang/String;Ljava/lang/String;)V

    .line 150
    return-wide v2
.end method

.method private readPlayingLength(Lorg/xmlpull/v1/XmlPullParser;)I
    .locals 4
    .param p1, "parser"    # Lorg/xmlpull/v1/XmlPullParser;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 245
    sget-object v0, Lcom/sec/internal/ims/im/FtHttpXmlParser;->ns:Ljava/lang/String;

    const-string v1, "am:playing-length"

    const/4 v2, 0x2

    invoke-interface {p1, v2, v0, v1}, Lorg/xmlpull/v1/XmlPullParser;->require(ILjava/lang/String;Ljava/lang/String;)V

    .line 246
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/FtHttpXmlParser;->readText(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 247
    .local v0, "playingLength":I
    sget-object v2, Lcom/sec/internal/ims/im/FtHttpXmlParser;->ns:Ljava/lang/String;

    const/4 v3, 0x3

    invoke-interface {p1, v3, v2, v1}, Lorg/xmlpull/v1/XmlPullParser;->require(ILjava/lang/String;Ljava/lang/String;)V

    .line 248
    return v0
.end method

.method private readText(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;
    .locals 3
    .param p1, "parser"    # Lorg/xmlpull/v1/XmlPullParser;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 235
    const-string v0, ""

    .line 236
    .local v0, "result":Ljava/lang/String;
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v1

    const/4 v2, 0x4

    if-ne v1, v2, :cond_0

    .line 237
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v0

    .line 238
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->nextTag()I

    .line 240
    :cond_0
    return-object v0
.end method

.method private readThumbnailInfo(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 5
    .param p1, "parser"    # Lorg/xmlpull/v1/XmlPullParser;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 98
    sget-object v0, Lcom/sec/internal/ims/im/FtHttpXmlParser;->ns:Ljava/lang/String;

    const/4 v1, 0x2

    const-string v2, "file-info"

    invoke-interface {p1, v1, v0, v2}, Lorg/xmlpull/v1/XmlPullParser;->require(ILjava/lang/String;Ljava/lang/String;)V

    .line 99
    :goto_0
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v0

    const/4 v2, 0x3

    if-eq v0, v2, :cond_4

    .line 100
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    if-eq v0, v1, :cond_0

    .line 101
    goto :goto_0

    .line 103
    :cond_0
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v0

    .line 104
    .local v0, "name":Ljava/lang/String;
    const-string v2, "file-size"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 105
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpXmlParser;->mFtHttpFileInfo:Lcom/sec/internal/ims/im/FtHttpFileInfo;

    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/FtHttpXmlParser;->readFileSize(Lorg/xmlpull/v1/XmlPullParser;)J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Lcom/sec/internal/ims/im/FtHttpFileInfo;->setThumbnailFileSize(J)V

    goto :goto_1

    .line 106
    :cond_1
    const-string v2, "content-type"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 107
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpXmlParser;->mFtHttpFileInfo:Lcom/sec/internal/ims/im/FtHttpFileInfo;

    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/FtHttpXmlParser;->readContentType(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/im/FtHttpFileInfo;->setThumbnailContentType(Ljava/lang/String;)V

    goto :goto_1

    .line 108
    :cond_2
    const-string v2, "data"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 109
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpXmlParser;->mFtHttpFileInfo:Lcom/sec/internal/ims/im/FtHttpFileInfo;

    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/FtHttpXmlParser;->readData(Lorg/xmlpull/v1/XmlPullParser;)Lcom/sec/internal/ims/im/FtHttpFileInfo$Data;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/im/FtHttpFileInfo;->setThumbnailData(Lcom/sec/internal/ims/im/FtHttpFileInfo$Data;)V

    goto :goto_1

    .line 111
    :cond_3
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/FtHttpXmlParser;->skip(Lorg/xmlpull/v1/XmlPullParser;)V

    .line 113
    .end local v0    # "name":Ljava/lang/String;
    :goto_1
    goto :goto_0

    .line 114
    :cond_4
    return-void
.end method

.method private skip(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 4
    .param p1, "parser"    # Lorg/xmlpull/v1/XmlPullParser;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 252
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_3

    .line 255
    const/4 v0, 0x1

    .line 256
    .local v0, "depth":I
    :goto_0
    if-eqz v0, :cond_2

    .line 257
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v2

    if-eq v2, v1, :cond_1

    const/4 v3, 0x3

    if-eq v2, v3, :cond_0

    goto :goto_1

    .line 259
    :cond_0
    add-int/lit8 v0, v0, -0x1

    .line 260
    goto :goto_1

    .line 262
    :cond_1
    add-int/lit8 v0, v0, 0x1

    .line 263
    :goto_1
    goto :goto_0

    .line 266
    :cond_2
    return-void

    .line 253
    .end local v0    # "depth":I
    :cond_3
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method
