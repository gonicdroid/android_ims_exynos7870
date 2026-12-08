.class public Lcom/sec/internal/ims/gba/GbaBootstrapping;
.super Ljava/lang/Object;
.source "GbaBootstrapping.java"


# static fields
.field protected static final CONNECTION_TIMEOUT:I = 0x2710

.field private static final EXPIRE_TIME_THRESHOLD:I = 0x1e

.field private static final GBA_ME:Ljava/lang/String; = "gba-me"

.field private static final GBA_UICC:Ljava/lang/String; = "gba-u"

.field protected static final READ_DATA_TIMEOUT:I = 0x7530

.field private static sInstance:Lcom/sec/internal/ims/gba/GbaBootstrapping;


# instance fields
.field private LOG_TAG:Ljava/lang/String;

.field private mBsfNonce:Lcom/sec/internal/ims/gba/Nonce;

.field private mBsfServer:Ljava/lang/String;

.field private mBtid:Ljava/lang/String;

.field private mCk:[B

.field mContext:Landroid/content/Context;

.field private mGba:Lcom/sec/internal/ims/gba/Gba;

.field private mGbaKey:Ljava/lang/String;

.field private mGbaServiceModule:Lcom/sec/internal/ims/gba/GbaServiceModule;

.field private mGbaType:Ljava/lang/String;

.field private mISimDomain:Ljava/lang/String;

.field private mIk:[B

.field private mImpi:Ljava/lang/String;

.field private mLifetime:Ljava/lang/String;

.field private mNafFqdn:Ljava/lang/String;

.field private mNafId:[B

.field private mRes:[B

.field private mResponseAuthHeader:Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;

.field mTrustAllCerts:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 50
    const/4 v0, 0x0

    sput-object v0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->sInstance:Lcom/sec/internal/ims/gba/GbaBootstrapping;

    return-void
.end method

.method private constructor <init>()V
    .locals 5

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    const-class v0, Lcom/sec/internal/ims/gba/GbaBootstrapping;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->LOG_TAG:Ljava/lang/String;

    .line 61
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mGbaServiceModule:Lcom/sec/internal/ims/gba/GbaServiceModule;

    .line 62
    iput-object v0, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mResponseAuthHeader:Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;

    .line 90
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mContext:Landroid/content/Context;

    .line 91
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getGbaService()Lcom/sec/internal/ims/gba/GbaServiceModule;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mGbaServiceModule:Lcom/sec/internal/ims/gba/GbaServiceModule;

    .line 92
    new-instance v0, Lcom/sec/internal/ims/gba/Gba;

    const/16 v1, 0x1e

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/gba/Gba;-><init>(I)V

    iput-object v0, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mGba:Lcom/sec/internal/ims/gba/Gba;

    .line 93
    iget-object v0, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mGbaServiceModule:Lcom/sec/internal/ims/gba/GbaServiceModule;

    invoke-virtual {v0}, Lcom/sec/internal/ims/gba/GbaServiceModule;->getIMPI()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mImpi:Ljava/lang/String;

    .line 94
    invoke-direct {p0}, Lcom/sec/internal/ims/gba/GbaBootstrapping;->loadBsfAddressAndISimDomain()V

    .line 96
    iget-object v0, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mGbaServiceModule:Lcom/sec/internal/ims/gba/GbaServiceModule;

    invoke-virtual {v0}, Lcom/sec/internal/ims/gba/GbaServiceModule;->isGbaUiccSupported()Z

    move-result v0

    .line 97
    .local v0, "gbaUiccSupported":Z
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    .line 98
    .local v1, "mno":Lcom/sec/internal/ims/util/Mno;
    if-eqz v0, :cond_0

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v1, :cond_0

    .line 99
    const-string v2, "gba-u"

    iput-object v2, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mGbaType:Ljava/lang/String;

    goto :goto_0

    .line 101
    :cond_0
    const-string v2, "gba-me"

    iput-object v2, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mGbaType:Ljava/lang/String;

    .line 104
    :goto_0
    iget-object v2, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "GbaBootstrapping() mBsfServer="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mBsfServer:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", mImpi="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mImpi:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", mGbaType="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mGbaType:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 107
    return-void
.end method

.method private getBsAssociationFromXml(Ljava/lang/String;)V
    .locals 18
    .param p1, "body"    # Ljava/lang/String;

    .line 314
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    iget-object v0, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "start to parser body : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 317
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayInputStream;

    const-string/jumbo v3, "utf-8"

    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    move-object v3, v0

    .line 318
    .local v3, "inputStream":Ljava/io/InputStream;
    invoke-static {}, Ljavax/xml/parsers/DocumentBuilderFactory;->newInstance()Ljavax/xml/parsers/DocumentBuilderFactory;

    move-result-object v0

    invoke-virtual {v0}, Ljavax/xml/parsers/DocumentBuilderFactory;->newDocumentBuilder()Ljavax/xml/parsers/DocumentBuilder;

    move-result-object v0

    move-object v4, v0

    .line 319
    .local v4, "parser":Ljavax/xml/parsers/DocumentBuilder;
    invoke-virtual {v4, v3}, Ljavax/xml/parsers/DocumentBuilder;->parse(Ljava/io/InputStream;)Lorg/w3c/dom/Document;

    move-result-object v0

    invoke-interface {v0}, Lorg/w3c/dom/Document;->getDocumentElement()Lorg/w3c/dom/Element;

    move-result-object v0

    move-object v5, v0

    .line 320
    .local v5, "root":Lorg/w3c/dom/Element;
    invoke-interface {v5}, Lorg/w3c/dom/Element;->getNodeName()Ljava/lang/String;

    move-result-object v0

    const-string v6, "BootstrappingInfo"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 321
    iget-object v0, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v6, "parse xml fail, no BootstrappingInfo"

    invoke-static {v0, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 322
    return-void

    .line 325
    :cond_0
    const-string v0, "btid"

    invoke-interface {v5, v0}, Lorg/w3c/dom/Element;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v0

    const/4 v6, 0x0

    invoke-interface {v0, v6}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v0

    invoke-interface {v0}, Lorg/w3c/dom/Node;->getFirstChild()Lorg/w3c/dom/Node;

    move-result-object v0

    invoke-interface {v0}, Lorg/w3c/dom/Node;->getNodeValue()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mBtid:Ljava/lang/String;

    .line 326
    const-string v0, "lifetime"

    invoke-interface {v5, v0}, Lorg/w3c/dom/Element;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v0

    invoke-interface {v0, v6}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v0

    invoke-interface {v0}, Lorg/w3c/dom/Node;->getFirstChild()Lorg/w3c/dom/Node;

    move-result-object v0

    invoke-interface {v0}, Lorg/w3c/dom/Node;->getNodeValue()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mLifetime:Ljava/lang/String;

    .line 327
    iget-object v0, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "mBtid : "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mBtid:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ", mLifetime : "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mLifetime:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lorg/xml/sax/SAXException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljavax/xml/parsers/ParserConfigurationException; {:try_start_0 .. :try_end_0} :catch_1

    .line 330
    :try_start_1
    iget-object v0, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mGbaType:Ljava/lang/String;

    const-string v7, "gba-u"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 331
    iget-object v0, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mGbaServiceModule:Lcom/sec/internal/ims/gba/GbaServiceModule;

    iget-object v6, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mBsfNonce:Lcom/sec/internal/ims/gba/Nonce;

    invoke-virtual {v6}, Lcom/sec/internal/ims/gba/Nonce;->getRand()[B

    move-result-object v6

    iget-object v7, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mBtid:Ljava/lang/String;

    iget-object v8, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mLifetime:Ljava/lang/String;

    invoke-virtual {v0, v6, v7, v8}, Lcom/sec/internal/ims/gba/GbaServiceModule;->storeGbaBootstrapParams([BLjava/lang/String;Ljava/lang/String;)V

    .line 332
    iget-object v0, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mGbaServiceModule:Lcom/sec/internal/ims/gba/GbaServiceModule;

    iget-object v6, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mGbaType:Ljava/lang/String;

    sget-object v7, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v6, v7}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v6

    iget-object v7, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mNafId:[B

    invoke-virtual {v0, v6, v7}, Lcom/sec/internal/ims/gba/GbaServiceModule;->getNafExternalKeyBase64Decoded([B[B)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mGbaKey:Ljava/lang/String;

    goto :goto_0

    .line 334
    :cond_1
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 335
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    const/4 v7, 0x0

    .line 336
    .local v7, "support_TLS":Z
    sget-object v8, Lcom/sec/internal/ims/util/Mno;->BELL:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v8, :cond_2

    .line 337
    iget-object v8, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mContext:Landroid/content/Context;

    const-string/jumbo v9, "ss_support_tls"

    .line 338
    invoke-static {v8, v6, v9, v6}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getBoolean(Landroid/content/Context;ILjava/lang/String;Z)Z

    move-result v6

    move v7, v6

    .line 342
    :cond_2
    iget-object v6, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mBsfNonce:Lcom/sec/internal/ims/gba/Nonce;

    invoke-virtual {v6}, Lcom/sec/internal/ims/gba/Nonce;->getRand()[B

    move-result-object v6

    const/4 v8, 0x1

    const/16 v9, 0x11

    invoke-static {v6, v8, v9}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v11

    .line 344
    .local v11, "bRand":[B
    iget-object v6, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mGbaType:Ljava/lang/String;

    sget-object v8, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v6, v8}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v8

    iget-object v9, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mCk:[B

    iget-object v10, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mIk:[B

    iget-object v6, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mImpi:Ljava/lang/String;

    sget-object v12, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 345
    invoke-virtual {v6, v12}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v12

    iget-object v6, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mNafFqdn:Ljava/lang/String;

    sget-object v13, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 346
    invoke-virtual {v6, v13}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v13

    iget-object v14, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mLifetime:Ljava/lang/String;

    iget-object v15, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mBtid:Ljava/lang/String;

    .line 344
    move/from16 v16, v7

    invoke-static/range {v8 .. v16}, Lcom/sec/internal/ims/gba/GbaUtility;->igenerateGbaMEKey([B[B[B[B[B[BLjava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mGbaKey:Ljava/lang/String;

    .line 351
    .end local v0    # "mno":Lcom/sec/internal/ims/util/Mno;
    .end local v7    # "support_TLS":Z
    .end local v11    # "bRand":[B
    :goto_0
    iget-object v12, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mGba:Lcom/sec/internal/ims/gba/Gba;

    iget-object v0, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mGbaType:Ljava/lang/String;

    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v6}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v13

    iget-object v14, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mNafId:[B

    iget-object v0, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mGbaKey:Ljava/lang/String;

    const/4 v6, 0x2

    .line 352
    invoke-static {v0, v6}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v15

    iget-object v0, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mLifetime:Ljava/lang/String;

    iget-object v6, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mBtid:Ljava/lang/String;

    .line 351
    move-object/from16 v16, v0

    move-object/from16 v17, v6

    invoke-virtual/range {v12 .. v17}, Lcom/sec/internal/ims/gba/Gba;->storeGbaKey([B[B[BLjava/lang/String;Ljava/lang/String;)V

    .line 353
    iget-object v0, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "gbaKey = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mGbaKey:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Lorg/xml/sax/SAXException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljavax/xml/parsers/ParserConfigurationException; {:try_start_1 .. :try_end_1} :catch_1

    .line 356
    goto :goto_1

    .line 354
    :catch_0
    move-exception v0

    .line 355
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Lorg/xml/sax/SAXException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljavax/xml/parsers/ParserConfigurationException; {:try_start_2 .. :try_end_2} :catch_1

    .line 361
    .end local v0    # "e":Ljava/lang/IllegalArgumentException;
    .end local v3    # "inputStream":Ljava/io/InputStream;
    .end local v4    # "parser":Ljavax/xml/parsers/DocumentBuilder;
    .end local v5    # "root":Lorg/w3c/dom/Element;
    :goto_1
    goto :goto_2

    .line 357
    :catch_1
    move-exception v0

    .line 358
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->getCause()Ljava/lang/Throwable;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 359
    invoke-virtual {v0}, Ljava/lang/Exception;->getCause()Ljava/lang/Throwable;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Throwable;->printStackTrace()V

    .line 362
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_3
    :goto_2
    return-void
.end method

.method private static getCnonce()Ljava/lang/String;
    .locals 2

    .line 448
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static declared-synchronized getInstance()Lcom/sec/internal/ims/gba/GbaBootstrapping;
    .locals 2

    const-class v0, Lcom/sec/internal/ims/gba/GbaBootstrapping;

    monitor-enter v0

    .line 82
    :try_start_0
    sget-object v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->sInstance:Lcom/sec/internal/ims/gba/GbaBootstrapping;

    if-nez v1, :cond_0

    .line 83
    new-instance v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;

    invoke-direct {v1}, Lcom/sec/internal/ims/gba/GbaBootstrapping;-><init>()V

    sput-object v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->sInstance:Lcom/sec/internal/ims/gba/GbaBootstrapping;

    .line 85
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->sInstance:Lcom/sec/internal/ims/gba/GbaBootstrapping;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    .line 81
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private getNafId(Ljava/lang/String;)[B
    .locals 10
    .param p1, "nafUri"    # Ljava/lang/String;

    .line 367
    const/4 v0, 0x5

    new-array v1, v0, [B

    .line 368
    .local v1, "protocolid":[B
    const/4 v2, 0x0

    .line 370
    .local v2, "bNafid":[B
    iput-object p1, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mNafFqdn:Ljava/lang/String;

    .line 372
    const/4 v3, 0x0

    :try_start_0
    new-instance v4, Ljava/net/URI;

    invoke-direct {v4, p1}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    .line 373
    .local v4, "naf":Ljava/net/URI;
    invoke-virtual {v4}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mNafFqdn:Ljava/lang/String;

    .line 374
    iget-object v5, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "mNafFqdn="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mNafFqdn:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 376
    iget-object v5, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "naf.getScheme()="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 378
    const-string v5, "https"

    invoke-virtual {v4}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const/4 v6, 0x4

    const/4 v7, 0x3

    const/4 v8, 0x2

    const/4 v9, 0x1

    if-eqz v5, :cond_0

    .line 381
    aput-byte v9, v1, v3

    .line 382
    aput-byte v3, v1, v9

    .line 383
    aput-byte v9, v1, v8

    .line 384
    aput-byte v3, v1, v7

    .line 385
    const/16 v5, 0x2f

    aput-byte v5, v1, v6

    goto :goto_0

    .line 388
    :cond_0
    aput-byte v9, v1, v3

    .line 389
    aput-byte v3, v1, v9

    .line 390
    aput-byte v3, v1, v8

    .line 391
    aput-byte v3, v1, v7

    .line 392
    aput-byte v8, v1, v6
    :try_end_0
    .catch Ljava/net/URISyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    .line 396
    .end local v4    # "naf":Ljava/net/URI;
    :goto_0
    goto :goto_1

    .line 394
    :catch_0
    move-exception v4

    .line 395
    .local v4, "e":Ljava/net/URISyntaxException;
    invoke-virtual {v4}, Ljava/net/URISyntaxException;->printStackTrace()V

    .line 398
    .end local v4    # "e":Ljava/net/URISyntaxException;
    :goto_1
    iget-object v4, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mNafFqdn:Ljava/lang/String;

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v4, v5}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v4

    array-length v4, v4

    .line 399
    .local v4, "len":I
    add-int/lit8 v5, v4, 0x5

    new-array v2, v5, [B

    .line 400
    iget-object v5, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mNafFqdn:Ljava/lang/String;

    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v5, v6}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v5

    invoke-static {v5, v3, v2, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 401
    invoke-static {v1, v3, v2, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 402
    return-object v2
.end method

.method private loadBsfAddressAndISimDomain()V
    .locals 7

    .line 110
    const-string v0, "@"

    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    .line 111
    .local v1, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    const-string v3, ""

    if-ne v1, v2, :cond_1

    .line 112
    iput-object v3, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mISimDomain:Ljava/lang/String;

    .line 113
    iput-object v3, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mBsfServer:Ljava/lang/String;

    .line 115
    :try_start_0
    iget-object v2, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mImpi:Ljava/lang/String;

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mImpi:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 116
    iget-object v2, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mImpi:Ljava/lang/String;

    iget-object v3, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mImpi:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mISimDomain:Ljava/lang/String;

    .line 117
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://bsf."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mISimDomain:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ":443/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mBsfServer:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 121
    :catch_0
    move-exception v0

    .line 122
    .local v0, "e":Ljava/lang/IndexOutOfBoundsException;
    invoke-virtual {v0}, Ljava/lang/IndexOutOfBoundsException;->printStackTrace()V

    .end local v0    # "e":Ljava/lang/IndexOutOfBoundsException;
    goto :goto_0

    .line 119
    :catch_1
    move-exception v0

    .line 120
    .local v0, "e":Ljava/lang/NullPointerException;
    invoke-virtual {v0}, Ljava/lang/NullPointerException;->printStackTrace()V

    .line 123
    .end local v0    # "e":Ljava/lang/NullPointerException;
    :cond_0
    :goto_0
    goto :goto_1

    .line 127
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mContext:Landroid/content/Context;

    .line 128
    const/4 v2, 0x0

    const-string v4, "bsf_ip"

    invoke-static {v0, v2, v4, v3}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 129
    .local v0, "bsfIp":Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mContext:Landroid/content/Context;

    .line 130
    const-string v4, "bsf_port"

    invoke-static {v3, v2, v4, v2}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getInt(Landroid/content/Context;ILjava/lang/String;I)I

    move-result v2

    .line 132
    .local v2, "bsfPort":I
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "https://"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "/"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mBsfServer:Ljava/lang/String;

    .line 133
    const/16 v3, 0x1bb

    if-eq v2, v3, :cond_2

    .line 134
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "http://"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mBsfServer:Ljava/lang/String;

    .line 138
    .end local v0    # "bsfIp":Ljava/lang/String;
    .end local v2    # "bsfPort":I
    :cond_2
    :goto_1
    return-void
.end method

.method private makeAuthenticateHeader(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "realm"    # Ljava/lang/String;
    .param p2, "nonce"    # Ljava/lang/String;
    .param p3, "response"    # Ljava/lang/String;

    .line 406
    iget-object v0, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mImpi:Ljava/lang/String;

    .line 407
    .local v0, "username":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Digest username=\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\", realm=\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\", uri=\"/\", nonce=\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\", response=\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 410
    .local v1, "auth":Ljava/lang/String;
    return-object v1
.end method

.method private parseIsimResponse([B)V
    .locals 8
    .param p1, "result"    # [B

    .line 414
    const/4 v0, 0x1

    new-array v1, v0, [B

    .line 415
    .local v1, "resultCode":[B
    const/4 v2, 0x0

    aget-byte v3, p1, v2

    aput-byte v3, v1, v2

    .line 417
    invoke-static {v1}, Lcom/sec/internal/ims/util/StrUtil;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v2

    const-string v3, "DB"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 418
    iget-object v0, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "result code of SimAuth is fails."

    invoke-static {v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 419
    return-void

    .line 422
    :cond_0
    aget-byte v2, p1, v0

    .line 423
    .local v2, "pwdLen":I
    aget-byte v3, p1, v0

    add-int/2addr v3, v0

    add-int/2addr v3, v0

    aget-byte v3, p1, v3

    .line 424
    .local v3, "ckLen":I
    aget-byte v4, p1, v0

    add-int/2addr v4, v0

    add-int/2addr v4, v0

    aget-byte v5, p1, v0

    add-int/2addr v5, v0

    add-int/2addr v5, v0

    aget-byte v5, p1, v5

    add-int/2addr v4, v5

    add-int/2addr v4, v0

    aget-byte v4, p1, v4

    .line 427
    .local v4, "ikLen":I
    new-array v5, v2, [B

    iput-object v5, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mRes:[B

    .line 428
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_0
    if-ge v5, v2, :cond_1

    .line 429
    iget-object v6, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mRes:[B

    add-int/lit8 v7, v5, 0x1

    add-int/2addr v7, v0

    aget-byte v7, p1, v7

    aput-byte v7, v6, v5

    .line 428
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 432
    .end local v5    # "i":I
    :cond_1
    new-array v5, v3, [B

    iput-object v5, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mCk:[B

    .line 433
    const/4 v5, 0x0

    .restart local v5    # "i":I
    :goto_1
    if-ge v5, v3, :cond_2

    .line 434
    iget-object v6, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mCk:[B

    aget-byte v7, p1, v0

    add-int/2addr v7, v0

    add-int/2addr v7, v0

    add-int/2addr v7, v0

    add-int/2addr v7, v5

    aget-byte v7, p1, v7

    aput-byte v7, v6, v5

    .line 433
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 437
    .end local v5    # "i":I
    :cond_2
    new-array v5, v4, [B

    iput-object v5, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mIk:[B

    .line 438
    const/4 v5, 0x0

    .restart local v5    # "i":I
    :goto_2
    if-ge v5, v4, :cond_3

    .line 439
    iget-object v6, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mIk:[B

    aget-byte v7, p1, v0

    add-int/2addr v7, v0

    add-int/2addr v7, v0

    add-int/2addr v7, v0

    add-int/2addr v7, v3

    add-int/2addr v7, v0

    add-int/2addr v7, v5

    aget-byte v7, p1, v7

    aput-byte v7, v6, v5

    .line 438
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 442
    .end local v5    # "i":I
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Aka Response RES:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mRes:[B

    invoke-static {v6}, Lcom/sec/internal/ims/util/StrUtil;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 443
    iget-object v0, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Aka Response CK :"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mCk:[B

    invoke-static {v6}, Lcom/sec/internal/ims/util/StrUtil;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 444
    iget-object v0, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Aka Response IK :"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mIk:[B

    invoke-static {v6}, Lcom/sec/internal/ims/util/StrUtil;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 445
    return-void
.end method

.method private startBootstrappingProc()I
    .locals 28

    .line 143
    move-object/from16 v1, p0

    const/4 v2, 0x0

    .line 144
    .local v2, "httpReq":Lcom/sec/internal/ims/util/HttpRequest;
    const/4 v3, 0x0

    .line 145
    .local v3, "code":I
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v4

    .line 148
    .local v4, "mno":Lcom/sec/internal/ims/util/Mno;
    const/4 v0, 0x0

    .line 149
    .local v0, "realm":Ljava/lang/String;
    const/4 v5, -0x1

    :try_start_0
    sget-object v6, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;
    :try_end_0
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_0 .. :try_end_0} :catch_4
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    const-string v7, ""

    const/4 v8, 0x0

    if-ne v4, v6, :cond_0

    .line 150
    :try_start_1
    iget-object v6, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mISimDomain:Ljava/lang/String;

    move-object v0, v6

    goto :goto_0

    .line 152
    :cond_0
    iget-object v6, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mContext:Landroid/content/Context;

    const-string/jumbo v9, "xdm_user_id_domain"

    .line 153
    invoke-static {v6, v8, v9, v7}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    move-object v0, v6

    .line 156
    :goto_0
    invoke-direct {v1, v0, v7, v7}, Lcom/sec/internal/ims/gba/GbaBootstrapping;->makeAuthenticateHeader(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 158
    .local v6, "auth":Ljava/lang/String;
    iget-object v7, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mBsfServer:Ljava/lang/String;

    invoke-static {v7}, Lcom/sec/internal/ims/util/HttpRequest;->get(Ljava/lang/CharSequence;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v7

    .line 160
    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/util/HttpRequest;->useCaches(Z)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v7

    .line 161
    const/16 v9, 0x2710

    invoke-virtual {v7, v9}, Lcom/sec/internal/ims/util/HttpRequest;->connectTimeout(I)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v7

    .line 162
    const/16 v10, 0x7530

    invoke-virtual {v7, v10}, Lcom/sec/internal/ims/util/HttpRequest;->readTimeout(I)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v7

    .line 163
    invoke-virtual {v7, v6}, Lcom/sec/internal/ims/util/HttpRequest;->authorization(Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v7
    :try_end_1
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_1 .. :try_end_1} :catch_4
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    move-object v2, v7

    .line 165
    :try_start_2
    sget-object v7, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;
    :try_end_2
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_2 .. :try_end_2} :catch_3
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    const-string v11, "X-TMUS-IMEI"

    const-string v12, "3gpp-gba"

    const-string v13, "3gpp-gba-tmpi"

    if-ne v4, v7, :cond_1

    .line 166
    :try_start_3
    invoke-virtual {v2, v12}, Lcom/sec/internal/ims/util/HttpRequest;->userAgent(Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;

    .line 167
    iget-object v7, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mGbaServiceModule:Lcom/sec/internal/ims/gba/GbaServiceModule;

    invoke-virtual {v7}, Lcom/sec/internal/ims/gba/GbaServiceModule;->getIMEI()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v11, v7}, Lcom/sec/internal/ims/util/HttpRequest;->header(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;
    :try_end_3
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_3 .. :try_end_3} :catch_4
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    goto :goto_1

    .line 169
    :cond_1
    :try_start_4
    invoke-virtual {v2, v13}, Lcom/sec/internal/ims/util/HttpRequest;->userAgent(Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;

    .line 172
    :goto_1
    iget-boolean v7, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mTrustAllCerts:Z
    :try_end_4
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_4 .. :try_end_4} :catch_3
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    if-eqz v7, :cond_2

    .line 173
    :try_start_5
    invoke-virtual {v2}, Lcom/sec/internal/ims/util/HttpRequest;->trustAllCerts()Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/internal/ims/util/HttpRequest;->trustAllHosts()Lcom/sec/internal/ims/util/HttpRequest;
    :try_end_5
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_5 .. :try_end_5} :catch_4
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 177
    :cond_2
    :try_start_6
    invoke-virtual {v2}, Lcom/sec/internal/ims/util/HttpRequest;->code()I

    move-result v7

    move v3, v7

    .line 179
    iget-object v7, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->LOG_TAG:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v15, "response: code="

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v15, ", message="

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/HttpRequest;->message()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v7, v14}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_6
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_6 .. :try_end_6} :catch_3
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 187
    .end local v0    # "realm":Ljava/lang/String;
    .end local v6    # "auth":Ljava/lang/String;
    nop

    .line 188
    invoke-virtual {v2}, Lcom/sec/internal/ims/util/HttpRequest;->disconnect()Lcom/sec/internal/ims/util/HttpRequest;

    .line 192
    const/16 v0, 0x191

    if-eq v3, v0, :cond_3

    .line 193
    return v5

    .line 196
    :cond_3
    invoke-virtual {v2}, Lcom/sec/internal/ims/util/HttpRequest;->wwwAuthenticate()Ljava/lang/String;

    move-result-object v5

    .line 197
    .local v5, "challenge":Ljava/lang/String;
    iget-object v0, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "challenge: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 200
    new-instance v0, Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;-><init>()V

    move-object v6, v0

    .line 201
    .local v6, "authHeaderParser":Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;
    invoke-virtual {v6, v5}, Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;->wwwAuthHeaderParse(Ljava/lang/String;)Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;

    move-result-object v0

    iput-object v0, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mResponseAuthHeader:Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;

    .line 204
    new-instance v0, Lcom/sec/internal/ims/gba/Nonce;

    invoke-direct {v0}, Lcom/sec/internal/ims/gba/Nonce;-><init>()V

    iput-object v0, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mBsfNonce:Lcom/sec/internal/ims/gba/Nonce;

    .line 205
    iget-object v0, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mBsfNonce:Lcom/sec/internal/ims/gba/Nonce;

    iget-object v7, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mResponseAuthHeader:Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;

    invoke-virtual {v7}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->getNonce()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Lcom/sec/internal/ims/gba/Nonce;->parseNonce(Ljava/lang/String;)V

    .line 207
    iget-object v0, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mBsfNonce:Lcom/sec/internal/ims/gba/Nonce;

    invoke-virtual {v0}, Lcom/sec/internal/ims/gba/Nonce;->getAutnRand()[B

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/util/StrUtil;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v7

    .line 208
    .local v7, "nonce":Ljava/lang/String;
    iget-object v0, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mGbaType:Ljava/lang/String;

    const-string v14, "gba-u"

    invoke-virtual {v0, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 210
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 211
    .local v0, "simManager":Lcom/sec/internal/ims/imsservice/SimManager;
    invoke-virtual {v0, v7}, Lcom/sec/internal/ims/imsservice/SimManager;->getIsimAuthentication(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 212
    .local v14, "response":Ljava/lang/String;
    invoke-static {v14}, Lcom/sec/internal/ims/gba/GbaUtility;->hexStringToBytes(Ljava/lang/String;)[B

    move-result-object v15

    invoke-direct {v1, v15}, Lcom/sec/internal/ims/gba/GbaBootstrapping;->parseIsimResponse([B)V

    .line 216
    .end local v0    # "simManager":Lcom/sec/internal/ims/imsservice/SimManager;
    .end local v14    # "response":Ljava/lang/String;
    :cond_4
    const-string v14, "00000001"

    .line 217
    .local v14, "nonceCount":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/gba/GbaBootstrapping;->getCnonce()Ljava/lang/String;

    move-result-object v15

    .line 219
    .local v15, "cnonce":Ljava/lang/String;
    new-instance v0, Lcom/sec/internal/ims/util/DigestCalculator;

    iget-object v10, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mImpi:Ljava/lang/String;

    iget-object v9, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mResponseAuthHeader:Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;

    .line 220
    invoke-virtual {v9}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->getAlgorithm()Ljava/lang/String;

    move-result-object v18

    iget-object v9, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mResponseAuthHeader:Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;

    .line 222
    invoke-virtual {v9}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->getNonce()Ljava/lang/String;

    move-result-object v20

    iget-object v9, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mResponseAuthHeader:Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;

    .line 224
    invoke-virtual {v9}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->getQop()Ljava/lang/String;

    move-result-object v22

    iget-object v9, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mResponseAuthHeader:Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;

    .line 225
    invoke-virtual {v9}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->getRealm()Ljava/lang/String;

    move-result-object v23

    iget-object v9, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mRes:[B

    const/16 v27, 0x0

    const-string v25, "GET"

    const-string v26, "/"

    move-object/from16 v16, v0

    move-object/from16 v17, v10

    move-object/from16 v19, v15

    move-object/from16 v21, v14

    move-object/from16 v24, v9

    invoke-direct/range {v16 .. v27}, Lcom/sec/internal/ims/util/DigestCalculator;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[BLjava/lang/String;Ljava/lang/String;[B)V

    move-object v9, v0

    .line 231
    .local v9, "digest":Lcom/sec/internal/ims/util/DigestCalculator;
    invoke-virtual {v9}, Lcom/sec/internal/ims/util/DigestCalculator;->calculateDigest()Ljava/lang/String;

    move-result-object v10

    .line 233
    .local v10, "response":Ljava/lang/String;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Digest username=\""

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mImpi:Ljava/lang/String;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "\", realm=\""

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mResponseAuthHeader:Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;

    .line 234
    invoke-virtual {v8}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->getRealm()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "\", nonce=\""

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mResponseAuthHeader:Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;

    .line 235
    invoke-virtual {v8}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->getNonce()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "\", uri=\"/\", qop=\""

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mResponseAuthHeader:Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;

    .line 237
    invoke-virtual {v8}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->getQop()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "\", nc="

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ", cnonce=\""

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "\", response=\""

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "\", opaque=\""

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mResponseAuthHeader:Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;

    .line 241
    invoke-virtual {v8}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->getOpaque()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "\", algorithm="

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mResponseAuthHeader:Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;

    .line 242
    invoke-virtual {v8}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->getAlgorithm()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 246
    .local v8, "authHeader":Ljava/lang/String;
    :try_start_7
    iget-object v0, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mBsfServer:Ljava/lang/String;

    invoke-static {v0}, Lcom/sec/internal/ims/util/HttpRequest;->get(Ljava/lang/CharSequence;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v0
    :try_end_7
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_7 .. :try_end_7} :catch_2
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 247
    move-object/from16 v17, v2

    const/4 v2, 0x0

    .end local v2    # "httpReq":Lcom/sec/internal/ims/util/HttpRequest;
    .local v17, "httpReq":Lcom/sec/internal/ims/util/HttpRequest;
    :try_start_8
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/util/HttpRequest;->useCaches(Z)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v0

    .line 248
    const/16 v2, 0x2710

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/util/HttpRequest;->connectTimeout(I)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v0

    .line 249
    const/16 v2, 0x7530

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/util/HttpRequest;->readTimeout(I)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v0

    const-string v2, "gzip;q=0,identity;q=1"

    .line 250
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/util/HttpRequest;->acceptEncoding(Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v0

    .line 251
    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/util/HttpRequest;->authorization(Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v0
    :try_end_8
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_8 .. :try_end_8} :catch_1
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    move-object v2, v0

    .line 253
    .end local v17    # "httpReq":Lcom/sec/internal/ims/util/HttpRequest;
    .restart local v2    # "httpReq":Lcom/sec/internal/ims/util/HttpRequest;
    :try_start_9
    sget-object v0, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v0, :cond_5

    .line 254
    invoke-virtual {v2, v12}, Lcom/sec/internal/ims/util/HttpRequest;->userAgent(Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;

    .line 255
    iget-object v0, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mGbaServiceModule:Lcom/sec/internal/ims/gba/GbaServiceModule;

    invoke-virtual {v0}, Lcom/sec/internal/ims/gba/GbaServiceModule;->getIMEI()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v11, v0}, Lcom/sec/internal/ims/util/HttpRequest;->header(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;

    goto :goto_2

    .line 257
    :cond_5
    invoke-virtual {v2, v13}, Lcom/sec/internal/ims/util/HttpRequest;->userAgent(Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;

    .line 260
    :goto_2
    iget-boolean v0, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mTrustAllCerts:Z

    if-eqz v0, :cond_6

    .line 261
    invoke-virtual {v2}, Lcom/sec/internal/ims/util/HttpRequest;->trustAllCerts()Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/HttpRequest;->trustAllHosts()Lcom/sec/internal/ims/util/HttpRequest;

    .line 264
    :cond_6
    invoke-virtual {v2}, Lcom/sec/internal/ims/util/HttpRequest;->ok()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 265
    iget-object v0, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->LOG_TAG:Ljava/lang/String;

    const-string v11, "BSF authenticate success"

    invoke-static {v0, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 266
    invoke-virtual {v2}, Lcom/sec/internal/ims/util/HttpRequest;->body()Ljava/lang/String;

    move-result-object v0

    .line 267
    .local v0, "body":Ljava/lang/String;
    iget-object v11, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->LOG_TAG:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "httpReq.body() :"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 270
    invoke-direct {v1, v0}, Lcom/sec/internal/ims/gba/GbaBootstrapping;->getBsAssociationFromXml(Ljava/lang/String;)V

    .line 271
    .end local v0    # "body":Ljava/lang/String;
    goto :goto_4

    .line 272
    :cond_7
    iget-object v0, v1, Lcom/sec/internal/ims/gba/GbaBootstrapping;->LOG_TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "BSF authenticate failed, "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/HttpRequest;->code()I

    move-result v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, " "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/HttpRequest;->message()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v0, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_9
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_9 .. :try_end_9} :catch_0
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    goto :goto_4

    .line 274
    :catch_0
    move-exception v0

    goto :goto_3

    .line 279
    .end local v2    # "httpReq":Lcom/sec/internal/ims/util/HttpRequest;
    .restart local v17    # "httpReq":Lcom/sec/internal/ims/util/HttpRequest;
    :catchall_0
    move-exception v0

    move-object/from16 v2, v17

    goto :goto_5

    .line 274
    :catch_1
    move-exception v0

    move-object/from16 v2, v17

    goto :goto_3

    .line 279
    .end local v17    # "httpReq":Lcom/sec/internal/ims/util/HttpRequest;
    .restart local v2    # "httpReq":Lcom/sec/internal/ims/util/HttpRequest;
    :catchall_1
    move-exception v0

    move-object/from16 v17, v2

    .end local v2    # "httpReq":Lcom/sec/internal/ims/util/HttpRequest;
    .restart local v17    # "httpReq":Lcom/sec/internal/ims/util/HttpRequest;
    goto :goto_5

    .line 274
    .end local v17    # "httpReq":Lcom/sec/internal/ims/util/HttpRequest;
    .restart local v2    # "httpReq":Lcom/sec/internal/ims/util/HttpRequest;
    :catch_2
    move-exception v0

    move-object/from16 v17, v2

    .line 275
    .local v0, "e":Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
    :goto_3
    :try_start_a
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;->getCause()Ljava/io/IOException;

    move-result-object v11

    if-eqz v11, :cond_8

    .line 276
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;->getCause()Ljava/io/IOException;

    move-result-object v11

    invoke-virtual {v11}, Ljava/io/IOException;->printStackTrace()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    .line 279
    .end local v0    # "e":Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
    :cond_8
    :goto_4
    invoke-virtual {v2}, Lcom/sec/internal/ims/util/HttpRequest;->disconnect()Lcom/sec/internal/ims/util/HttpRequest;

    .line 280
    nop

    .line 282
    const/4 v11, 0x0

    return v11

    .line 279
    :catchall_2
    move-exception v0

    :goto_5
    invoke-virtual {v2}, Lcom/sec/internal/ims/util/HttpRequest;->disconnect()Lcom/sec/internal/ims/util/HttpRequest;

    throw v0

    .line 187
    .end local v5    # "challenge":Ljava/lang/String;
    .end local v6    # "authHeaderParser":Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;
    .end local v7    # "nonce":Ljava/lang/String;
    .end local v8    # "authHeader":Ljava/lang/String;
    .end local v9    # "digest":Lcom/sec/internal/ims/util/DigestCalculator;
    .end local v10    # "response":Ljava/lang/String;
    .end local v14    # "nonceCount":Ljava/lang/String;
    .end local v15    # "cnonce":Ljava/lang/String;
    :catchall_3
    move-exception v0

    move-object/from16 v17, v2

    .end local v2    # "httpReq":Lcom/sec/internal/ims/util/HttpRequest;
    .restart local v17    # "httpReq":Lcom/sec/internal/ims/util/HttpRequest;
    goto :goto_7

    .line 180
    .end local v17    # "httpReq":Lcom/sec/internal/ims/util/HttpRequest;
    .restart local v2    # "httpReq":Lcom/sec/internal/ims/util/HttpRequest;
    :catch_3
    move-exception v0

    move-object/from16 v17, v2

    .end local v2    # "httpReq":Lcom/sec/internal/ims/util/HttpRequest;
    .restart local v17    # "httpReq":Lcom/sec/internal/ims/util/HttpRequest;
    goto :goto_6

    .line 187
    .end local v17    # "httpReq":Lcom/sec/internal/ims/util/HttpRequest;
    .restart local v2    # "httpReq":Lcom/sec/internal/ims/util/HttpRequest;
    :catchall_4
    move-exception v0

    goto :goto_7

    .line 180
    :catch_4
    move-exception v0

    .line 181
    .restart local v0    # "e":Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
    :goto_6
    :try_start_b
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;->getCause()Ljava/io/IOException;

    move-result-object v6

    if-eqz v6, :cond_9

    .line 182
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;->getCause()Ljava/io/IOException;

    move-result-object v6

    invoke-virtual {v6}, Ljava/io/IOException;->printStackTrace()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    .line 185
    :cond_9
    nop

    .line 187
    if-eqz v2, :cond_a

    .line 188
    invoke-virtual {v2}, Lcom/sec/internal/ims/util/HttpRequest;->disconnect()Lcom/sec/internal/ims/util/HttpRequest;

    .line 185
    :cond_a
    return v5

    .line 187
    .end local v0    # "e":Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
    :goto_7
    if-eqz v2, :cond_b

    .line 188
    invoke-virtual {v2}, Lcom/sec/internal/ims/util/HttpRequest;->disconnect()Lcom/sec/internal/ims/util/HttpRequest;

    :cond_b
    throw v0
.end method


# virtual methods
.method public declared-synchronized getBootstrappedSa(Ljava/lang/String;Z)Lcom/sec/internal/ims/gba/BootstrappedSa;
    .locals 4
    .param p1, "nafUri"    # Ljava/lang/String;
    .param p2, "trustAllCerts"    # Z

    monitor-enter p0

    .line 287
    :try_start_0
    iput-boolean p2, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mTrustAllCerts:Z

    .line 288
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/gba/GbaBootstrapping;->getNafId(Ljava/lang/String;)[B

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mNafId:[B

    .line 293
    iget-object v0, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mGba:Lcom/sec/internal/ims/gba/Gba;

    iget-object v1, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mNafId:[B

    iget-object v2, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mGbaType:Ljava/lang/String;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/gba/Gba;->getGbaValue([B[B)Lcom/sec/internal/ims/gba/GbaValue;

    move-result-object v0

    .line 294
    .local v0, "gbaValue":Lcom/sec/internal/ims/gba/GbaValue;
    if-nez v0, :cond_1

    .line 295
    iget-object v1, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->LOG_TAG:Ljava/lang/String;

    const-string v2, "no existing GBA key, start bootstrapping procedure"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 296
    invoke-direct {p0}, Lcom/sec/internal/ims/gba/GbaBootstrapping;->startBootstrappingProc()I

    .line 298
    iget-object v1, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mGbaKey:Ljava/lang/String;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mBtid:Ljava/lang/String;

    if-nez v1, :cond_2

    .line 299
    .end local p0    # "this":Lcom/sec/internal/ims/gba/GbaBootstrapping;
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->LOG_TAG:Ljava/lang/String;

    const-string v2, "bootstrapping procedure fail!"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 300
    const/4 v1, 0x0

    monitor-exit p0

    return-object v1

    .line 303
    :cond_1
    :try_start_1
    iget-object v1, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->LOG_TAG:Ljava/lang/String;

    const-string v2, "GBA key exist"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 304
    invoke-virtual {v0}, Lcom/sec/internal/ims/gba/GbaValue;->getBtid()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mBtid:Ljava/lang/String;

    .line 305
    invoke-virtual {v0}, Lcom/sec/internal/ims/gba/GbaValue;->getValue()[B

    move-result-object v1

    const/4 v2, 0x2

    invoke-static {v1, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mGbaKey:Ljava/lang/String;

    .line 308
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "return GBA key: mGbaKey="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mGbaKey:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", mBtid="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mBtid:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 309
    new-instance v1, Lcom/sec/internal/ims/gba/BootstrappedSa;

    iget-object v2, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mGbaKey:Ljava/lang/String;

    iget-object v3, p0, Lcom/sec/internal/ims/gba/GbaBootstrapping;->mBtid:Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Lcom/sec/internal/ims/gba/BootstrappedSa;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 310
    .local v1, "bsa":Lcom/sec/internal/ims/gba/BootstrappedSa;
    monitor-exit p0

    return-object v1

    .line 286
    .end local v0    # "gbaValue":Lcom/sec/internal/ims/gba/GbaValue;
    .end local v1    # "bsa":Lcom/sec/internal/ims/gba/BootstrappedSa;
    .end local p1    # "nafUri":Ljava/lang/String;
    .end local p2    # "trustAllCerts":Z
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
