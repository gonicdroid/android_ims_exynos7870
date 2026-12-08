.class public Lcom/sec/internal/ims/imsservice/NvStorage;
.super Ljava/lang/Object;
.source "NvStorage.java"


# static fields
.field private static final DEFAULT_NAME:Ljava/lang/String; = "DEFAULT"

.field public static final ID_OMADM:Ljava/lang/String; = "omadm"

.field private static final IMS_NV_STORAGE_XML:Ljava/lang/String; = "/efs/sec_efs/ims_nv_"

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final OMADM_PREFIX:Ljava/lang/String; = "omadm/./3GPP_IMS/"

.field private static final ROOT_ELEMENT:Ljava/lang/String; = "NV_STORAGE"

.field private static final SILENT_REDIAL_PATH:Ljava/lang/String; = "/efs/sec_efs/silent_redial"


# instance fields
.field private mContext:Landroid/content/Context;

.field private mDoc:Lorg/w3c/dom/Document;

.field private mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

.field private mIsCdmaLess:Z

.field private final mLock:Ljava/lang/Object;

.field private mName:Ljava/lang/String;

.field private mNvFile:Ljava/io/File;

.field private mPhoneId:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 63
    const-class v0, Lcom/sec/internal/ims/imsservice/NvStorage;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/imsservice/NvStorage;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;I)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "phoneId"    # I

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mLock:Ljava/lang/Object;

    .line 72
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mDoc:Lorg/w3c/dom/Document;

    .line 78
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mIsCdmaLess:Z

    .line 81
    new-instance v0, Lcom/sec/internal/ims/util/SimpleEventLog;

    sget-object v1, Lcom/sec/internal/ims/imsservice/NvStorage;->LOG_TAG:Ljava/lang/String;

    const/16 v2, 0x64

    invoke-direct {v0, p1, v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;-><init>(Landroid/content/Context;Ljava/lang/String;I)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    .line 82
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mContext:Landroid/content/Context;

    .line 83
    const-string v0, ""

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mName:Ljava/lang/String;

    .line 84
    iput p3, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mPhoneId:I

    .line 86
    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/imsservice/NvStorage;->setNvFile(Ljava/lang/String;)Z

    .line 88
    invoke-static {p3}, Lcom/sec/internal/ims/config/ImsUtil;->isCdmalessEnabled(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 89
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mIsCdmaLess:Z

    .line 91
    :cond_0
    return-void
.end method

.method private declared-synchronized create(Ljava/lang/String;)V
    .locals 8
    .param p1, "element"    # Ljava/lang/String;

    monitor-enter p0

    .line 202
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "create: table "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 203
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/NvStorage;->initDoc()V

    .line 204
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mDoc:Lorg/w3c/dom/Document;

    if-nez v0, :cond_0

    .line 205
    sget-object v0, Lcom/sec/internal/ims/imsservice/NvStorage;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mNvFile:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " open failed"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 206
    monitor-exit p0

    return-void

    .line 209
    .end local p0    # "this":Lcom/sec/internal/ims/imsservice/NvStorage;
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mDoc:Lorg/w3c/dom/Document;

    invoke-interface {v0, p1}, Lorg/w3c/dom/Document;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v0

    .line 210
    .local v0, "targetNode":Lorg/w3c/dom/NodeList;
    if-eqz v0, :cond_1

    invoke-interface {v0}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v1, :cond_1

    .line 212
    monitor-exit p0

    return-void

    .line 215
    :cond_1
    :try_start_2
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mDoc:Lorg/w3c/dom/Document;

    const-string v2, "NV_STORAGE"

    invoke-interface {v1, v2}, Lorg/w3c/dom/Document;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v1

    .line 216
    .local v1, "root":Lorg/w3c/dom/NodeList;
    if-eqz v1, :cond_3

    invoke-interface {v1}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v2

    if-nez v2, :cond_2

    goto :goto_1

    .line 220
    :cond_2
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mDoc:Lorg/w3c/dom/Document;

    invoke-interface {v2, p1}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v2

    .line 221
    .local v2, "newel":Lorg/w3c/dom/Node;
    const/4 v3, 0x0

    invoke-interface {v1, v3}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v3

    invoke-interface {v3, v2}, Lorg/w3c/dom/Node;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 224
    :try_start_3
    invoke-static {}, Ljavax/xml/transform/TransformerFactory;->newInstance()Ljavax/xml/transform/TransformerFactory;

    move-result-object v3

    .line 225
    .local v3, "transformerFactory":Ljavax/xml/transform/TransformerFactory;
    invoke-virtual {v3}, Ljavax/xml/transform/TransformerFactory;->newTransformer()Ljavax/xml/transform/Transformer;

    move-result-object v4

    .line 226
    .local v4, "transformer":Ljavax/xml/transform/Transformer;
    const-string v5, "indent"

    const-string/jumbo v6, "yes"

    invoke-virtual {v4, v5, v6}, Ljavax/xml/transform/Transformer;->setOutputProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 227
    new-instance v5, Ljavax/xml/transform/dom/DOMSource;

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mDoc:Lorg/w3c/dom/Document;

    invoke-direct {v5, v6}, Ljavax/xml/transform/dom/DOMSource;-><init>(Lorg/w3c/dom/Node;)V

    .line 228
    .local v5, "source":Ljavax/xml/transform/dom/DOMSource;
    new-instance v6, Ljavax/xml/transform/stream/StreamResult;

    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mNvFile:Ljava/io/File;

    invoke-direct {v6, v7}, Ljavax/xml/transform/stream/StreamResult;-><init>(Ljava/io/File;)V

    .line 230
    .local v6, "result":Ljavax/xml/transform/stream/StreamResult;
    invoke-virtual {v4, v5, v6}, Ljavax/xml/transform/Transformer;->transform(Ljavax/xml/transform/Source;Ljavax/xml/transform/Result;)V
    :try_end_3
    .catch Ljavax/xml/transform/TransformerException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 233
    .end local v3    # "transformerFactory":Ljavax/xml/transform/TransformerFactory;
    .end local v4    # "transformer":Ljavax/xml/transform/Transformer;
    .end local v5    # "source":Ljavax/xml/transform/dom/DOMSource;
    .end local v6    # "result":Ljavax/xml/transform/stream/StreamResult;
    goto :goto_0

    .line 231
    :catch_0
    move-exception v3

    .line 232
    .local v3, "e":Ljavax/xml/transform/TransformerException;
    :try_start_4
    sget-object v4, Lcom/sec/internal/ims/imsservice/NvStorage;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "create() TransformerException exception"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 234
    .end local v3    # "e":Ljavax/xml/transform/TransformerException;
    :goto_0
    monitor-exit p0

    return-void

    .line 217
    .end local v2    # "newel":Lorg/w3c/dom/Node;
    :cond_3
    :goto_1
    :try_start_5
    sget-object v2, Lcom/sec/internal/ims/imsservice/NvStorage;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "root is empty"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 218
    monitor-exit p0

    return-void

    .line 201
    .end local v0    # "targetNode":Lorg/w3c/dom/NodeList;
    .end local v1    # "root":Lorg/w3c/dom/NodeList;
    .end local p1    # "element":Ljava/lang/String;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private getName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p1, "name"    # Ljava/lang/String;

    .line 102
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 103
    const-string v0, "DEFAULT"

    return-object v0

    .line 105
    :cond_0
    const-string v0, ","

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v0, v0, v1

    return-object v0
.end method

.method private declared-synchronized initDoc()V
    .locals 5

    monitor-enter p0

    .line 148
    const/4 v0, 0x1

    :try_start_0
    invoke-static {}, Ljavax/xml/parsers/DocumentBuilderFactory;->newInstance()Ljavax/xml/parsers/DocumentBuilderFactory;

    move-result-object v1

    .line 149
    .local v1, "dbFactory":Ljavax/xml/parsers/DocumentBuilderFactory;
    invoke-virtual {v1}, Ljavax/xml/parsers/DocumentBuilderFactory;->newDocumentBuilder()Ljavax/xml/parsers/DocumentBuilder;

    move-result-object v2

    .line 150
    .local v2, "dBuilder":Ljavax/xml/parsers/DocumentBuilder;
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mDoc:Lorg/w3c/dom/Document;

    if-nez v3, :cond_0

    .line 151
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mNvFile:Ljava/io/File;

    invoke-virtual {v2, v3}, Ljavax/xml/parsers/DocumentBuilder;->parse(Ljava/io/File;)Lorg/w3c/dom/Document;

    move-result-object v3

    iput-object v3, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mDoc:Lorg/w3c/dom/Document;

    .line 152
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mDoc:Lorg/w3c/dom/Document;
    :try_end_0
    .catch Ljavax/xml/parsers/ParserConfigurationException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Lorg/xml/sax/SAXException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v3, :cond_0

    .line 153
    monitor-exit p0

    return-void

    .line 156
    .end local p0    # "this":Lcom/sec/internal/ims/imsservice/NvStorage;
    :cond_0
    :try_start_1
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mDoc:Lorg/w3c/dom/Document;

    invoke-interface {v3}, Lorg/w3c/dom/Document;->getDocumentElement()Lorg/w3c/dom/Element;

    move-result-object v3

    if-nez v3, :cond_1

    .line 157
    sget-object v3, Lcom/sec/internal/ims/imsservice/NvStorage;->LOG_TAG:Ljava/lang/String;

    const-string v4, "mDoc.getDocumentElement(): null"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 158
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/NvStorage;->initNvStorage(Z)V

    goto :goto_0

    .line 160
    :cond_1
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mDoc:Lorg/w3c/dom/Document;

    invoke-interface {v3}, Lorg/w3c/dom/Document;->getDocumentElement()Lorg/w3c/dom/Element;

    move-result-object v3

    invoke-interface {v3}, Lorg/w3c/dom/Element;->normalize()V
    :try_end_1
    .catch Ljavax/xml/parsers/ParserConfigurationException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Lorg/xml/sax/SAXException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 169
    .end local v1    # "dbFactory":Ljavax/xml/parsers/DocumentBuilderFactory;
    .end local v2    # "dBuilder":Ljavax/xml/parsers/DocumentBuilder;
    :goto_0
    goto :goto_1

    .line 147
    :catchall_0
    move-exception v0

    goto :goto_2

    .line 167
    :catch_0
    move-exception v0

    .line 168
    .local v0, "e":Ljava/io/IOException;
    :try_start_2
    sget-object v1, Lcom/sec/internal/ims/imsservice/NvStorage;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "dBuilder.parse IOException exception, "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 164
    .end local v0    # "e":Ljava/io/IOException;
    :catch_1
    move-exception v1

    .line 165
    .local v1, "e":Lorg/xml/sax/SAXException;
    sget-object v2, Lcom/sec/internal/ims/imsservice/NvStorage;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "dBuilder.parse SAXException exception, "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 166
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/NvStorage;->initNvStorage(Z)V

    .end local v1    # "e":Lorg/xml/sax/SAXException;
    goto :goto_0

    .line 162
    :catch_2
    move-exception v0

    .line 163
    .local v0, "e":Ljavax/xml/parsers/ParserConfigurationException;
    sget-object v1, Lcom/sec/internal/ims/imsservice/NvStorage;->LOG_TAG:Ljava/lang/String;

    const-string v2, "dbFactory exception"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 169
    nop

    .line 170
    .end local v0    # "e":Ljavax/xml/parsers/ParserConfigurationException;
    :goto_1
    monitor-exit p0

    return-void

    .line 147
    :goto_2
    monitor-exit p0

    throw v0
.end method

.method private declared-synchronized initElements()V
    .locals 1

    monitor-enter p0

    .line 143
    :try_start_0
    const-string v0, "omadm"

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/NvStorage;->create(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 144
    monitor-exit p0

    return-void

    .line 142
    .end local p0    # "this":Lcom/sec/internal/ims/imsservice/NvStorage;
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private declared-synchronized initNvStorage()V
    .locals 1

    monitor-enter p0

    .line 173
    const/4 v0, 0x0

    :try_start_0
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/NvStorage;->initNvStorage(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 174
    monitor-exit p0

    return-void

    .line 172
    .end local p0    # "this":Lcom/sec/internal/ims/imsservice/NvStorage;
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private declared-synchronized initNvStorage(Z)V
    .locals 9
    .param p1, "forced"    # Z

    monitor-enter p0

    .line 177
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "initNvStorage(): isForce: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 178
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mNvFile:Ljava/io/File;

    .line 179
    .local v0, "nvStorage":Ljava/io/File;
    if-nez p1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_1

    .line 181
    .end local p0    # "this":Lcom/sec/internal/ims/imsservice/NvStorage;
    :cond_0
    :try_start_1
    invoke-static {}, Ljavax/xml/parsers/DocumentBuilderFactory;->newInstance()Ljavax/xml/parsers/DocumentBuilderFactory;

    move-result-object v1

    .line 182
    .local v1, "docFactory":Ljavax/xml/parsers/DocumentBuilderFactory;
    invoke-virtual {v1}, Ljavax/xml/parsers/DocumentBuilderFactory;->newDocumentBuilder()Ljavax/xml/parsers/DocumentBuilder;

    move-result-object v2

    .line 183
    .local v2, "docBuilder":Ljavax/xml/parsers/DocumentBuilder;
    invoke-virtual {v2}, Ljavax/xml/parsers/DocumentBuilder;->newDocument()Lorg/w3c/dom/Document;

    move-result-object v3

    .line 184
    .local v3, "doc":Lorg/w3c/dom/Document;
    const-string v4, "NV_STORAGE"

    invoke-interface {v3, v4}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v4

    .line 186
    .local v4, "rootElement":Lorg/w3c/dom/Element;
    invoke-interface {v3, v4}, Lorg/w3c/dom/Document;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 187
    invoke-static {}, Ljavax/xml/transform/TransformerFactory;->newInstance()Ljavax/xml/transform/TransformerFactory;

    move-result-object v5

    .line 188
    .local v5, "transformerFactory":Ljavax/xml/transform/TransformerFactory;
    invoke-virtual {v5}, Ljavax/xml/transform/TransformerFactory;->newTransformer()Ljavax/xml/transform/Transformer;

    move-result-object v6

    .line 189
    .local v6, "transformer":Ljavax/xml/transform/Transformer;
    const-string v7, "indent"

    const-string/jumbo v8, "yes"

    invoke-virtual {v6, v7, v8}, Ljavax/xml/transform/Transformer;->setOutputProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 190
    new-instance v7, Ljavax/xml/transform/dom/DOMSource;

    invoke-direct {v7, v3}, Ljavax/xml/transform/dom/DOMSource;-><init>(Lorg/w3c/dom/Node;)V

    .line 191
    .local v7, "source":Ljavax/xml/transform/dom/DOMSource;
    new-instance v8, Ljavax/xml/transform/stream/StreamResult;

    invoke-direct {v8, v0}, Ljavax/xml/transform/stream/StreamResult;-><init>(Ljava/io/File;)V

    .line 192
    .local v8, "result":Ljavax/xml/transform/stream/StreamResult;
    invoke-virtual {v6, v7, v8}, Ljavax/xml/transform/Transformer;->transform(Ljavax/xml/transform/Source;Ljavax/xml/transform/Result;)V
    :try_end_1
    .catch Ljavax/xml/parsers/ParserConfigurationException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljavax/xml/transform/TransformerException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 197
    .end local v1    # "docFactory":Ljavax/xml/parsers/DocumentBuilderFactory;
    .end local v2    # "docBuilder":Ljavax/xml/parsers/DocumentBuilder;
    .end local v3    # "doc":Lorg/w3c/dom/Document;
    .end local v4    # "rootElement":Lorg/w3c/dom/Element;
    .end local v5    # "transformerFactory":Ljavax/xml/transform/TransformerFactory;
    .end local v6    # "transformer":Ljavax/xml/transform/Transformer;
    .end local v7    # "source":Ljavax/xml/transform/dom/DOMSource;
    .end local v8    # "result":Ljavax/xml/transform/stream/StreamResult;
    goto :goto_0

    .line 195
    :catch_0
    move-exception v1

    .line 196
    .local v1, "e":Ljavax/xml/transform/TransformerException;
    :try_start_2
    sget-object v2, Lcom/sec/internal/ims/imsservice/NvStorage;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "initNvStorage TransformerException exception"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 193
    .end local v1    # "e":Ljavax/xml/transform/TransformerException;
    :catch_1
    move-exception v1

    .line 194
    .local v1, "e":Ljavax/xml/parsers/ParserConfigurationException;
    sget-object v2, Lcom/sec/internal/ims/imsservice/NvStorage;->LOG_TAG:Ljava/lang/String;

    const-string v3, "initNvStorage exception"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 197
    nop

    .line 199
    .end local v1    # "e":Ljavax/xml/parsers/ParserConfigurationException;
    :cond_1
    :goto_0
    monitor-exit p0

    return-void

    .line 176
    .end local v0    # "nvStorage":Ljava/io/File;
    .end local p1    # "forced":Z
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private save(Ljava/lang/String;Landroid/content/ContentValues;)V
    .locals 11
    .param p1, "element"    # Ljava/lang/String;
    .param p2, "cv"    # Landroid/content/ContentValues;

    .line 355
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/NvStorage;->initDoc()V

    .line 356
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mDoc:Lorg/w3c/dom/Document;

    if-nez v0, :cond_0

    .line 357
    sget-object v0, Lcom/sec/internal/ims/imsservice/NvStorage;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mNvFile:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " open failed"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 358
    return-void

    .line 360
    :cond_0
    invoke-interface {v0, p1}, Lorg/w3c/dom/Document;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v0

    .line 361
    .local v0, "targetChild":Lorg/w3c/dom/NodeList;
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v1

    check-cast v1, Lorg/w3c/dom/Element;

    .line 362
    .local v1, "targetElement":Lorg/w3c/dom/Element;
    if-nez v1, :cond_1

    .line 363
    sget-object v2, Lcom/sec/internal/ims/imsservice/NvStorage;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "save("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "): targetElement is null"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 364
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/NvStorage;->initElements()V

    .line 365
    return-void

    .line 369
    :cond_1
    invoke-virtual {p2}, Landroid/content/ContentValues;->valueSet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const-string v4, ""

    const-string v5, "omadm/./3GPP_IMS/"

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 370
    .local v3, "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Object;>;"
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v6, v5, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    .line 371
    .local v4, "key":Ljava/lang/String;
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "save: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " ["

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "]"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 372
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v4, v5}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 373
    const-string/jumbo v5, "silent_redial"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 374
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/sec/internal/ims/imsservice/NvStorage;->writeSilentRedial(Ljava/lang/String;)V

    .line 376
    .end local v3    # "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Object;>;"
    :cond_2
    goto :goto_0

    .line 379
    .end local v4    # "key":Ljava/lang/String;
    :cond_3
    :try_start_0
    invoke-static {}, Ljavax/xml/transform/TransformerFactory;->newInstance()Ljavax/xml/transform/TransformerFactory;

    move-result-object v2

    .line 380
    .local v2, "transformerFactory":Ljavax/xml/transform/TransformerFactory;
    invoke-virtual {v2}, Ljavax/xml/transform/TransformerFactory;->newTransformer()Ljavax/xml/transform/Transformer;

    move-result-object v3

    .line 381
    .local v3, "transformer":Ljavax/xml/transform/Transformer;
    const-string v6, "indent"

    const-string/jumbo v7, "yes"

    invoke-virtual {v3, v6, v7}, Ljavax/xml/transform/Transformer;->setOutputProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 382
    new-instance v6, Ljavax/xml/transform/dom/DOMSource;

    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mDoc:Lorg/w3c/dom/Document;

    invoke-direct {v6, v7}, Ljavax/xml/transform/dom/DOMSource;-><init>(Lorg/w3c/dom/Node;)V

    .line 383
    .local v6, "source":Ljavax/xml/transform/dom/DOMSource;
    new-instance v7, Ljavax/xml/transform/stream/StreamResult;

    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mNvFile:Ljava/io/File;

    invoke-direct {v7, v8}, Ljavax/xml/transform/stream/StreamResult;-><init>(Ljava/io/File;)V

    .line 385
    .local v7, "result":Ljavax/xml/transform/stream/StreamResult;
    invoke-virtual {v3, v6, v7}, Ljavax/xml/transform/Transformer;->transform(Ljavax/xml/transform/Source;Ljavax/xml/transform/Result;)V
    :try_end_0
    .catch Ljavax/xml/transform/TransformerException; {:try_start_0 .. :try_end_0} :catch_0

    .line 388
    .end local v2    # "transformerFactory":Ljavax/xml/transform/TransformerFactory;
    .end local v3    # "transformer":Ljavax/xml/transform/Transformer;
    .end local v6    # "source":Ljavax/xml/transform/dom/DOMSource;
    .end local v7    # "result":Ljavax/xml/transform/stream/StreamResult;
    goto :goto_1

    .line 386
    :catch_0
    move-exception v2

    .line 387
    .local v2, "e":Ljavax/xml/transform/TransformerException;
    sget-object v3, Lcom/sec/internal/ims/imsservice/NvStorage;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "reset() TransformerException exception"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 390
    .end local v2    # "e":Ljavax/xml/transform/TransformerException;
    :goto_1
    const-string v2, "content://com.samsung.rcs.dmconfigurationprovider/omadm/./3GPP_IMS/"

    .line 391
    .local v2, "uri":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/content/ContentValues;->valueSet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    .line 392
    .local v6, "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Object;>;"
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v7, v5, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    .line 393
    .local v7, "key":Ljava/lang/String;
    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mContext:Landroid/content/Context;

    invoke-virtual {v8}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    iget v10, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mPhoneId:I

    .line 394
    invoke-static {v9, v10}, Lcom/sec/internal/ims/config/ImsUtil;->buildUri(Ljava/lang/String;I)Landroid/net/Uri;

    move-result-object v9

    const/4 v10, 0x0

    .line 393
    invoke-virtual {v8, v9, v10}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    .line 395
    .end local v6    # "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Object;>;"
    goto :goto_2

    .line 396
    .end local v7    # "key":Ljava/lang/String;
    :cond_4
    return-void
.end method

.method private setName(Ljava/lang/String;)V
    .locals 2
    .param p1, "name"    # Ljava/lang/String;

    .line 94
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 95
    const-string v0, "DEFAULT"

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mName:Ljava/lang/String;

    goto :goto_0

    .line 97
    :cond_0
    const-string v0, ","

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v0, v0, v1

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mName:Ljava/lang/String;

    .line 99
    :goto_0
    return-void
.end method

.method private declared-synchronized writeSilentRedial(Ljava/lang/String;)V
    .locals 2
    .param p1, "value"    # Ljava/lang/String;

    monitor-enter p0

    .line 401
    :try_start_0
    new-instance v0, Ljava/io/PrintWriter;

    const-string v1, "/efs/sec_efs/silent_redial"

    invoke-direct {v0, v1}, Ljava/io/PrintWriter;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 405
    .local v0, "writer":Ljava/io/PrintWriter;
    goto :goto_0

    .line 400
    .end local v0    # "writer":Ljava/io/PrintWriter;
    .end local p0    # "this":Lcom/sec/internal/ims/imsservice/NvStorage;
    .end local p1    # "value":Ljava/lang/String;
    :catchall_0
    move-exception p1

    goto :goto_1

    .line 402
    .restart local p1    # "value":Ljava/lang/String;
    :catch_0
    move-exception v0

    .line 403
    .local v0, "e":Ljava/io/FileNotFoundException;
    :try_start_1
    invoke-virtual {v0}, Ljava/io/FileNotFoundException;->printStackTrace()V

    .line 404
    const/4 v0, 0x0

    .line 407
    .local v0, "writer":Ljava/io/PrintWriter;
    :goto_0
    if-eqz v0, :cond_0

    .line 408
    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 409
    invoke-virtual {v0}, Ljava/io/PrintWriter;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 411
    :cond_0
    monitor-exit p0

    return-void

    .line 400
    .end local v0    # "writer":Ljava/io/PrintWriter;
    .end local p1    # "value":Ljava/lang/String;
    :goto_1
    monitor-exit p0

    throw p1
.end method


# virtual methods
.method public close()V
    .locals 4

    .line 135
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 136
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Close : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mNvFile:Ljava/io/File;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 137
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mNvFile:Ljava/io/File;

    .line 138
    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mDoc:Lorg/w3c/dom/Document;

    .line 139
    monitor-exit v0

    .line 140
    return-void

    .line 139
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public delete(Ljava/lang/String;)I
    .locals 10
    .param p1, "element"    # Ljava/lang/String;

    .line 312
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "delete: table "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->add(Ljava/lang/String;)V

    .line 314
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 315
    :try_start_0
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/NvStorage;->initDoc()V

    .line 316
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mDoc:Lorg/w3c/dom/Document;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 317
    sget-object v1, Lcom/sec/internal/ims/imsservice/NvStorage;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mNvFile:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " open failed"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 318
    monitor-exit v0

    return v2

    .line 320
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mDoc:Lorg/w3c/dom/Document;

    invoke-interface {v1, p1}, Lorg/w3c/dom/Document;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v1

    .line 321
    .local v1, "targetChild":Lorg/w3c/dom/NodeList;
    if-nez v1, :cond_1

    .line 322
    sget-object v3, Lcom/sec/internal/ims/imsservice/NvStorage;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "delete("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "): targetChild is null"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 323
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/NvStorage;->initElements()V

    .line 324
    monitor-exit v0

    return v2

    .line 327
    :cond_1
    const/4 v3, 0x0

    .line 328
    .local v3, "numDeleteAttributes":I
    invoke-interface {v1, v2}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v2

    check-cast v2, Lorg/w3c/dom/Element;

    .line 329
    .local v2, "targetElement":Lorg/w3c/dom/Element;
    invoke-interface {v2}, Lorg/w3c/dom/Element;->getAttributes()Lorg/w3c/dom/NamedNodeMap;

    move-result-object v4

    .line 330
    .local v4, "attributes":Lorg/w3c/dom/NamedNodeMap;
    invoke-interface {v4}, Lorg/w3c/dom/NamedNodeMap;->getLength()I

    move-result v5

    .local v5, "j":I
    :goto_0
    if-lez v5, :cond_2

    .line 331
    add-int/lit8 v5, v5, -0x1

    invoke-interface {v4, v5}, Lorg/w3c/dom/NamedNodeMap;->item(I)Lorg/w3c/dom/Node;

    move-result-object v6

    .line 332
    .local v6, "attr":Lorg/w3c/dom/Node;
    invoke-interface {v6}, Lorg/w3c/dom/Node;->getNodeName()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v2, v7}, Lorg/w3c/dom/Element;->removeAttribute(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 333
    nop

    .end local v6    # "attr":Lorg/w3c/dom/Node;
    add-int/lit8 v3, v3, 0x1

    .line 334
    goto :goto_0

    .line 337
    .end local v5    # "j":I
    :cond_2
    :try_start_1
    invoke-static {}, Ljavax/xml/transform/TransformerFactory;->newInstance()Ljavax/xml/transform/TransformerFactory;

    move-result-object v5

    .line 338
    .local v5, "transformerFactory":Ljavax/xml/transform/TransformerFactory;
    invoke-virtual {v5}, Ljavax/xml/transform/TransformerFactory;->newTransformer()Ljavax/xml/transform/Transformer;

    move-result-object v6

    .line 339
    .local v6, "transformer":Ljavax/xml/transform/Transformer;
    new-instance v7, Ljavax/xml/transform/dom/DOMSource;

    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mDoc:Lorg/w3c/dom/Document;

    invoke-direct {v7, v8}, Ljavax/xml/transform/dom/DOMSource;-><init>(Lorg/w3c/dom/Node;)V

    .line 340
    .local v7, "source":Ljavax/xml/transform/dom/DOMSource;
    new-instance v8, Ljavax/xml/transform/stream/StreamResult;

    iget-object v9, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mNvFile:Ljava/io/File;

    invoke-direct {v8, v9}, Ljavax/xml/transform/stream/StreamResult;-><init>(Ljava/io/File;)V

    .line 342
    .local v8, "result":Ljavax/xml/transform/stream/StreamResult;
    invoke-virtual {v6, v7, v8}, Ljavax/xml/transform/Transformer;->transform(Ljavax/xml/transform/Source;Ljavax/xml/transform/Result;)V
    :try_end_1
    .catch Ljavax/xml/transform/TransformerException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 345
    .end local v5    # "transformerFactory":Ljavax/xml/transform/TransformerFactory;
    .end local v6    # "transformer":Ljavax/xml/transform/Transformer;
    .end local v7    # "source":Ljavax/xml/transform/dom/DOMSource;
    .end local v8    # "result":Ljavax/xml/transform/stream/StreamResult;
    goto :goto_1

    .line 343
    :catch_0
    move-exception v5

    .line 344
    .local v5, "e":Ljavax/xml/transform/TransformerException;
    :try_start_2
    sget-object v6, Lcom/sec/internal/ims/imsservice/NvStorage;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "delete() TransformerException exception"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 347
    .end local v5    # "e":Ljavax/xml/transform/TransformerException;
    :goto_1
    monitor-exit v0

    return v3

    .line 348
    .end local v1    # "targetChild":Lorg/w3c/dom/NodeList;
    .end local v2    # "targetElement":Lorg/w3c/dom/Element;
    .end local v3    # "numDeleteAttributes":I
    .end local v4    # "attributes":Lorg/w3c/dom/NamedNodeMap;
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public dump(Lcom/sec/internal/ims/util/IndentingPrintWriter;)V
    .locals 1
    .param p1, "pw"    # Lcom/sec/internal/ims/util/IndentingPrintWriter;

    .line 414
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/SimpleEventLog;->dump(Lcom/sec/internal/ims/util/IndentingPrintWriter;)V

    .line 415
    return-void
.end method

.method public insert(Ljava/lang/String;Landroid/content/ContentValues;)V
    .locals 3
    .param p1, "element"    # Ljava/lang/String;
    .param p2, "values"    # Landroid/content/ContentValues;

    .line 237
    sget-object v0, Lcom/sec/internal/ims/imsservice/NvStorage;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "insert: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 239
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 240
    :try_start_0
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/imsservice/NvStorage;->save(Ljava/lang/String;Landroid/content/ContentValues;)V

    .line 241
    monitor-exit v0

    .line 242
    return-void

    .line 241
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;
    .locals 11
    .param p1, "element"    # Ljava/lang/String;
    .param p2, "projection"    # [Ljava/lang/String;
    .param p3, "selection"    # Ljava/lang/String;
    .param p4, "args"    # [Ljava/lang/String;

    .line 248
    sget-object v0, Lcom/sec/internal/ims/imsservice/NvStorage;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "query: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 250
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 251
    :try_start_0
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 252
    .local v1, "cv":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/NvStorage;->initDoc()V

    .line 253
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mDoc:Lorg/w3c/dom/Document;

    const/4 v3, 0x0

    if-nez v2, :cond_0

    .line 254
    sget-object v2, Lcom/sec/internal/ims/imsservice/NvStorage;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mNvFile:Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " open failed"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 255
    monitor-exit v0

    return-object v3

    .line 257
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mDoc:Lorg/w3c/dom/Document;

    invoke-interface {v2, p1}, Lorg/w3c/dom/Document;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v2

    .line 258
    .local v2, "nList":Lorg/w3c/dom/NodeList;
    const/4 v4, 0x0

    if-eqz v2, :cond_6

    .line 259
    invoke-interface {v2, v4}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v5

    .line 260
    .local v5, "nNode":Lorg/w3c/dom/Node;
    if-nez v5, :cond_1

    .line 261
    sget-object v4, Lcom/sec/internal/ims/imsservice/NvStorage;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "query("

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "): nNode is null"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 262
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/NvStorage;->initElements()V

    .line 263
    monitor-exit v0

    return-object v3

    .line 265
    :cond_1
    invoke-interface {v5}, Lorg/w3c/dom/Node;->getAttributes()Lorg/w3c/dom/NamedNodeMap;

    move-result-object v3

    .line 267
    .local v3, "attributes":Lorg/w3c/dom/NamedNodeMap;
    const/4 v6, 0x0

    .line 268
    .local v6, "values":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    if-eqz p2, :cond_3

    .line 269
    move v7, v4

    .local v7, "i":I
    :goto_0
    array-length v8, p2

    if-ge v7, v8, :cond_2

    .line 270
    aget-object v8, p2, v7

    const-string v9, "omadm/./3GPP_IMS/"

    const-string v10, ""

    invoke-virtual {v8, v9, v10}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v8

    aput-object v8, p2, v7

    .line 269
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 272
    .end local v7    # "i":I
    :cond_2
    new-instance v7, Ljava/util/HashSet;

    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    move-object v6, v7

    .line 274
    :cond_3
    move v7, v4

    .local v7, "j":I
    :goto_1
    invoke-interface {v3}, Lorg/w3c/dom/NamedNodeMap;->getLength()I

    move-result v8

    if-ge v7, v8, :cond_5

    .line 275
    invoke-interface {v3, v7}, Lorg/w3c/dom/NamedNodeMap;->item(I)Lorg/w3c/dom/Node;

    move-result-object v8

    .line 276
    .local v8, "attr":Lorg/w3c/dom/Node;
    if-eqz v6, :cond_4

    invoke-interface {v8}, Lorg/w3c/dom/Node;->getNodeName()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v6, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_4

    .line 277
    goto :goto_2

    .line 279
    :cond_4
    invoke-interface {v8}, Lorg/w3c/dom/Node;->getNodeName()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v8}, Lorg/w3c/dom/Node;->getNodeValue()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v1, v9, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 274
    .end local v8    # "attr":Lorg/w3c/dom/Node;
    :goto_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 282
    .end local v7    # "j":I
    :cond_5
    iget-boolean v7, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mIsCdmaLess:Z

    if-eqz v7, :cond_6

    const-string v7, "SMS_FORMAT"

    invoke-interface {v1, v7}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6

    .line 283
    const-string v7, "SMS_FORMAT"

    const-string v8, "3GPP"

    invoke-interface {v1, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 284
    sget-object v7, Lcom/sec/internal/ims/imsservice/NvStorage;->LOG_TAG:Ljava/lang/String;

    const-string v8, "VZW CDMA-less case! Return fake SMS_FORAMT(3GPP) by force"

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 288
    .end local v3    # "attributes":Lorg/w3c/dom/NamedNodeMap;
    .end local v5    # "nNode":Lorg/w3c/dom/Node;
    .end local v6    # "values":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_6
    const/4 v3, 0x0

    .line 289
    .local v3, "cursor":Landroid/database/MatrixCursor;
    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v5

    if-lez v5, :cond_7

    .line 290
    const-string v5, "PATH"

    const-string v6, "VALUE"

    filled-new-array {v5, v6}, [Ljava/lang/String;

    move-result-object v5

    .line 293
    .local v5, "columnNames":[Ljava/lang/String;
    array-length v6, v5

    new-array v6, v6, [Ljava/lang/String;

    .line 295
    .local v6, "columnValues":[Ljava/lang/String;
    new-instance v7, Landroid/database/MatrixCursor;

    invoke-direct {v7, v5}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    move-object v3, v7

    .line 297
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_3
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_7

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/Map$Entry;

    .line 298
    .local v8, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Object;>;"
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "omadm/./3GPP_IMS/"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    aput-object v9, v6, v4

    .line 299
    invoke-interface {v8}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    const/4 v10, 0x1

    aput-object v9, v6, v10

    .line 300
    invoke-virtual {v3, v6}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 301
    .end local v8    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Object;>;"
    goto :goto_3

    .line 304
    .end local v5    # "columnNames":[Ljava/lang/String;
    .end local v6    # "columnValues":[Ljava/lang/String;
    :cond_7
    monitor-exit v0

    return-object v3

    .line 305
    .end local v1    # "cv":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    .end local v2    # "nList":Lorg/w3c/dom/NodeList;
    .end local v3    # "cursor":Landroid/database/MatrixCursor;
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public declared-synchronized setNvFile(Ljava/lang/String;)Z
    .locals 4
    .param p1, "name"    # Ljava/lang/String;

    monitor-enter p0

    .line 110
    :try_start_0
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/NvStorage;->getName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object p1, v0

    .line 111
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mName:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 112
    sget-object v0, Lcom/sec/internal/ims/imsservice/NvStorage;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "same nv file. do nothing"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 113
    const/4 v0, 0x0

    monitor-exit p0

    return v0

    .line 115
    .end local p0    # "this":Lcom/sec/internal/ims/imsservice/NvStorage;
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "loading new nv file: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 116
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/NvStorage;->setName(Ljava/lang/String;)V

    .line 117
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mDoc:Lorg/w3c/dom/Document;

    .line 118
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/efs/sec_efs/ims_nv_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".xml"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mNvFile:Ljava/io/File;

    .line 119
    sget-object v0, Lcom/sec/internal/ims/imsservice/NvStorage;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mNvFile: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mNvFile:Ljava/io/File;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 121
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/NvStorage;->initNvStorage()V

    .line 122
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/NvStorage;->initDoc()V

    .line 123
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/NvStorage;->initElements()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 126
    :try_start_2
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/NvStorage;->mNvFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x1b0

    invoke-static {v0, v1}, Landroid/system/Os;->chmod(Ljava/lang/String;I)V

    .line 127
    const-string v0, "/efs/sec_efs/silent_redial"

    invoke-static {v0, v1}, Landroid/system/Os;->chmod(Ljava/lang/String;I)V
    :try_end_2
    .catch Landroid/system/ErrnoException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 130
    goto :goto_0

    .line 128
    :catch_0
    move-exception v0

    .line 129
    .local v0, "e":Landroid/system/ErrnoException;
    :try_start_3
    sget-object v1, Lcom/sec/internal/ims/imsservice/NvStorage;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "chmod error!! : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 131
    .end local v0    # "e":Landroid/system/ErrnoException;
    :goto_0
    const/4 v0, 0x1

    monitor-exit p0

    return v0

    .line 109
    .end local p1    # "name":Ljava/lang/String;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
