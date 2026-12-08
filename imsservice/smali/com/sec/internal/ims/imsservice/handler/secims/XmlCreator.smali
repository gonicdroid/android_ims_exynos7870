.class public final Lcom/sec/internal/ims/imsservice/handler/secims/XmlCreator;
.super Ljava/lang/Object;
.source "XmlCreator.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 6
    const-class v0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlCreator;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlCreator;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    return-void
.end method

.method public static getElementDfs(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;Ljava/lang/String;)Ljava/lang/String;
    .locals 7
    .param p0, "element"    # Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    .param p1, "parentNs"    # Ljava/lang/String;

    .line 24
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 27
    .local v0, "xml":Ljava/lang/StringBuilder;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mNamespace:Ljava/lang/String;

    .line 28
    .local v1, "ns":Ljava/lang/String;
    if-nez v1, :cond_0

    .line 29
    move-object v1, p1

    .line 34
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mName:Ljava/lang/String;

    if-eqz v2, :cond_7

    .line 35
    const-string v2, ":"

    if-eqz v1, :cond_1

    .line 36
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .local v3, "tag":Ljava/lang/String;
    goto :goto_0

    .line 38
    .end local v3    # "tag":Ljava/lang/String;
    :cond_1
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mName:Ljava/lang/String;

    .line 40
    .restart local v3    # "tag":Ljava/lang/String;
    :goto_0
    const-string v4, "<"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 41
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 48
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mAttributes:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement$Attribute;

    .line 49
    .local v5, "attr":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement$Attribute;
    const-string v6, " "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 50
    iget-object v6, v5, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement$Attribute;->mNamespace:Ljava/lang/String;

    if-eqz v6, :cond_2

    .line 51
    iget-object v6, v5, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement$Attribute;->mNamespace:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 52
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 54
    :cond_2
    iget-object v6, v5, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement$Attribute;->mName:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 55
    const-string v6, "=\""

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 56
    iget-object v6, v5, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement$Attribute;->mValue:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 57
    const-string v6, "\""

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 58
    .end local v5    # "attr":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement$Attribute;
    goto :goto_1

    .line 59
    :cond_3
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mValue:Ljava/lang/String;

    if-nez v2, :cond_4

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mChildElements:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_4

    .line 60
    const-string v2, "/>"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 61
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 63
    :cond_4
    const-string v2, ">"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 67
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mValue:Ljava/lang/String;

    if-eqz v4, :cond_5

    .line 68
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mValue:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 72
    :cond_5
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mChildElements:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-eqz v4, :cond_6

    .line 73
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mChildElements:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 74
    .local v5, "childElement":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    invoke-static {v5, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlCreator;->getElementDfs(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 75
    .end local v5    # "childElement":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    goto :goto_2

    .line 78
    :cond_6
    const-string v4, "</"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 79
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 80
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 82
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 43
    .end local v3    # "tag":Ljava/lang/String;
    :cond_7
    sget-object v2, Lcom/sec/internal/ims/imsservice/handler/secims/XmlCreator;->LOG_TAG:Ljava/lang/String;

    const-string v3, "getElementDfs: element name is required "

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 44
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method public static toXcapXml(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Ljava/lang/String;
    .locals 3
    .param p0, "element"    # Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 18
    const-string v0, ""

    .line 19
    .local v0, "xml":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x0

    invoke-static {p0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlCreator;->getElementDfs(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 20
    return-object v0
.end method

.method public static toXml(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Ljava/lang/String;
    .locals 3
    .param p0, "element"    # Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 12
    const-string v0, "<?xml version=\"1.0\" encoding=\"UTF-8\"?>"

    .line 13
    .local v0, "xml":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x0

    invoke-static {p0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlCreator;->getElementDfs(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 14
    return-object v0
.end method
