.class public Lcom/sec/internal/ims/im/FtHttpXmlComposer;
.super Ljava/lang/Object;
.source "FtHttpXmlComposer.java"

# interfaces
.implements Lcom/sec/internal/ims/im/IFtHttpXmlComposer;


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 19
    const-class v0, Lcom/sec/internal/ims/im/FtHttpXmlComposer;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/im/FtHttpXmlComposer;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private appendAudioMessagingNamespace(Ljava/lang/StringBuilder;)V
    .locals 1
    .param p1, "sb"    # Ljava/lang/StringBuilder;

    .line 71
    const-string v0, " xmlns:am=\"urn:gsma:params:xml:ns:rcs:rcs:rram\""

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 72
    return-void
.end method

.method private appendBrandedUrl(Ljava/lang/StringBuilder;Ljava/lang/String;)V
    .locals 2
    .param p1, "sb"    # Ljava/lang/StringBuilder;
    .param p2, "brandedUrl"    # Ljava/lang/String;

    .line 108
    const-string v0, "\t\t<e:branded-url>"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "&"

    const-string v1, "&amp;"

    invoke-virtual {p2, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 109
    const-string v0, "</e:branded-url>\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 110
    return-void
.end method

.method private appendContentType(Ljava/lang/StringBuilder;Ljava/lang/String;)V
    .locals 1
    .param p1, "sb"    # Ljava/lang/StringBuilder;
    .param p2, "contentType"    # Ljava/lang/String;

    .line 95
    const-string v0, "\t\t<content-type>"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "</content-type>\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 96
    return-void
.end method

.method private appendDataUrlAndUntil(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "sb"    # Ljava/lang/StringBuilder;
    .param p2, "url"    # Ljava/lang/String;
    .param p3, "until"    # Ljava/lang/String;

    .line 103
    const-string v0, "\t\t<data url=\""

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "&"

    const-string v1, "&amp;"

    invoke-virtual {p2, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 104
    const-string v0, "\" until=\""

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\"/>\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 105
    return-void
.end method

.method private appendFileName(Ljava/lang/StringBuilder;Ljava/lang/String;)V
    .locals 1
    .param p1, "sb"    # Ljava/lang/StringBuilder;
    .param p2, "fileName"    # Ljava/lang/String;

    .line 91
    const-string v0, "\t\t<file-name>"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "</file-name>\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 92
    return-void
.end method

.method private appendFileSize(Ljava/lang/StringBuilder;J)V
    .locals 1
    .param p1, "sb"    # Ljava/lang/StringBuilder;
    .param p2, "fileSize"    # J

    .line 87
    const-string v0, "\t\t<file-size>"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "</file-size>\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 88
    return-void
.end method

.method private appendFtHttpExtNamespace(Ljava/lang/StringBuilder;)V
    .locals 1
    .param p1, "sb"    # Ljava/lang/StringBuilder;

    .line 67
    const-string v0, " xmlns:e=\"urn:gsma:params:xml:ns:rcs:rcs:up:fthttpext\""

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 68
    return-void
.end method

.method private appendFtHttpNamespace(Ljava/lang/StringBuilder;)V
    .locals 1
    .param p1, "sb"    # Ljava/lang/StringBuilder;

    .line 63
    const-string v0, " xmlns=\"urn:gsma:params:xml:ns:rcs:rcs:fthttp\""

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 64
    return-void
.end method

.method private appendPlayingLength(Ljava/lang/StringBuilder;I)V
    .locals 1
    .param p1, "sb"    # Ljava/lang/StringBuilder;
    .param p2, "playingLength"    # I

    .line 99
    const-string v0, "\t\t<am:playing-length>"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "</am:playing-length>\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 100
    return-void
.end method

.method private appendThumbnail(Ljava/lang/StringBuilder;Lcom/sec/internal/ims/im/FtHttpFileInfo;)V
    .locals 3
    .param p1, "sb"    # Ljava/lang/StringBuilder;
    .param p2, "fileInfo"    # Lcom/sec/internal/ims/im/FtHttpFileInfo;

    .line 75
    const-string v0, "\t<file-info type=\"thumbnail\">\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 76
    const-string v0, "\t\t<file-size>"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 77
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/FtHttpFileInfo;->getThumbnailFileSize()J

    move-result-wide v0

    .line 76
    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 77
    const-string v0, "</file-size>\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 78
    const-string v0, "\t\t<content-type>"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 79
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/FtHttpFileInfo;->getThumbnailContentType()Ljava/lang/String;

    move-result-object v0

    .line 78
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 79
    const-string v0, "</content-type>\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 80
    const-string v0, "\t\t<data url=\""

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 81
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/FtHttpFileInfo;->getThumbnailDataUrl()Ljava/net/URL;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "&"

    const-string v2, "&amp;"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 80
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 82
    const-string v0, "\" until=\""

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lcom/sec/internal/ims/im/FtHttpFileInfo;->getThumbnailDataUntil()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\"/>\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 83
    const-string v0, "\t</file-info>\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 84
    return-void
.end method

.method private appendXmlVersionAndEncoding(Ljava/lang/StringBuilder;)V
    .locals 1
    .param p1, "sb"    # Ljava/lang/StringBuilder;

    .line 59
    const-string v0, "<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 60
    return-void
.end method


# virtual methods
.method public composeXmlForAudioMessage(Lcom/sec/internal/ims/im/FtHttpFileInfo;I)Ljava/lang/String;
    .locals 3
    .param p1, "fileInfo"    # Lcom/sec/internal/ims/im/FtHttpFileInfo;
    .param p2, "playingLength"    # I

    .line 23
    sget-object v0, Lcom/sec/internal/ims/im/FtHttpXmlComposer;->LOG_TAG:Ljava/lang/String;

    const-string v1, "buildXMLForAudioMessage"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 25
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 26
    .local v0, "sb":Ljava/lang/StringBuilder;
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/FtHttpXmlComposer;->appendXmlVersionAndEncoding(Ljava/lang/StringBuilder;)V

    .line 27
    const-string v1, "<file"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 28
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/FtHttpXmlComposer;->appendFtHttpNamespace(Ljava/lang/StringBuilder;)V

    .line 29
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/FtHttpXmlComposer;->appendAudioMessagingNamespace(Ljava/lang/StringBuilder;)V

    .line 31
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtHttpFileInfo;->getBrandedUrl()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 32
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/FtHttpXmlComposer;->appendFtHttpExtNamespace(Ljava/lang/StringBuilder;)V

    .line 35
    :cond_0
    const-string v1, ">\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 37
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtHttpFileInfo;->isThumbnailExist()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 38
    invoke-direct {p0, v0, p1}, Lcom/sec/internal/ims/im/FtHttpXmlComposer;->appendThumbnail(Ljava/lang/StringBuilder;Lcom/sec/internal/ims/im/FtHttpFileInfo;)V

    .line 41
    :cond_1
    const-string v1, "\t<file-info type=\"file\" file-disposition=\"render\">\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 42
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtHttpFileInfo;->getFileSize()J

    move-result-wide v1

    invoke-direct {p0, v0, v1, v2}, Lcom/sec/internal/ims/im/FtHttpXmlComposer;->appendFileSize(Ljava/lang/StringBuilder;J)V

    .line 43
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtHttpFileInfo;->getFileName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/im/FtHttpXmlComposer;->appendFileName(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 44
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtHttpFileInfo;->getContentType()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/im/FtHttpXmlComposer;->appendContentType(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 45
    invoke-direct {p0, v0, p2}, Lcom/sec/internal/ims/im/FtHttpXmlComposer;->appendPlayingLength(Ljava/lang/StringBuilder;I)V

    .line 46
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtHttpFileInfo;->getDataUrl()Ljava/net/URL;

    move-result-object v1

    invoke-virtual {v1}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtHttpFileInfo;->getDataUntil()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v0, v1, v2}, Lcom/sec/internal/ims/im/FtHttpXmlComposer;->appendDataUrlAndUntil(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 48
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtHttpFileInfo;->getBrandedUrl()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 49
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtHttpFileInfo;->getBrandedUrl()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/im/FtHttpXmlComposer;->appendBrandedUrl(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 52
    :cond_2
    const-string v1, "\t</file-info>\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 53
    const-string v1, "</file>\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 55
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method
