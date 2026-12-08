.class public Lcom/sec/internal/ims/ss/UtXmlParse;
.super Ljava/lang/Object;
.source "UtXmlParse.java"


# static fields
.field public static final LOG_TAG:Ljava/lang/String; = "UtXmlParse"


# instance fields
.field private mDefaultBehavior:Ljavax/xml/xpath/XPathExpression;

.field private mDocumenetbuilder:Ljavax/xml/parsers/DocumentBuilder;

.field private mErrorPath:Ljavax/xml/xpath/XPathExpression;

.field private mReplyTimer:Ljavax/xml/xpath/XPathExpression;

.field private mRootActiviationPath:Ljavax/xml/xpath/XPathExpression;

.field private mRootBarringElement:Ljavax/xml/xpath/XPathExpression;

.field private mRulePath:Ljavax/xml/xpath/XPathExpression;

.field private mXpath:Ljavax/xml/xpath/XPath;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    invoke-static {}, Ljavax/xml/parsers/DocumentBuilderFactory;->newInstance()Ljavax/xml/parsers/DocumentBuilderFactory;

    move-result-object v0

    .line 54
    .local v0, "factory":Ljavax/xml/parsers/DocumentBuilderFactory;
    :try_start_0
    invoke-virtual {v0}, Ljavax/xml/parsers/DocumentBuilderFactory;->newDocumentBuilder()Ljavax/xml/parsers/DocumentBuilder;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/ss/UtXmlParse;->mDocumenetbuilder:Ljavax/xml/parsers/DocumentBuilder;
    :try_end_0
    .catch Ljavax/xml/parsers/ParserConfigurationException; {:try_start_0 .. :try_end_0} :catch_0

    .line 57
    goto :goto_0

    .line 55
    :catch_0
    move-exception v1

    .line 56
    .local v1, "e":Ljavax/xml/parsers/ParserConfigurationException;
    invoke-virtual {v1}, Ljavax/xml/parsers/ParserConfigurationException;->printStackTrace()V

    .line 59
    .end local v1    # "e":Ljavax/xml/parsers/ParserConfigurationException;
    :goto_0
    invoke-static {}, Ljavax/xml/xpath/XPathFactory;->newInstance()Ljavax/xml/xpath/XPathFactory;

    move-result-object v1

    .line 60
    .local v1, "xPathFactory":Ljavax/xml/xpath/XPathFactory;
    invoke-virtual {v1}, Ljavax/xml/xpath/XPathFactory;->newXPath()Ljavax/xml/xpath/XPath;

    move-result-object v2

    iput-object v2, p0, Lcom/sec/internal/ims/ss/UtXmlParse;->mXpath:Ljavax/xml/xpath/XPath;

    .line 62
    const-string v2, "//*[local-name()=\'NoReplyTimer\']"

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/ss/UtXmlParse;->createXPathNode(Ljava/lang/String;)Ljavax/xml/xpath/XPathExpression;

    move-result-object v2

    iput-object v2, p0, Lcom/sec/internal/ims/ss/UtXmlParse;->mReplyTimer:Ljavax/xml/xpath/XPathExpression;

    .line 63
    const-string v2, "//@active"

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/ss/UtXmlParse;->createXPathNode(Ljava/lang/String;)Ljavax/xml/xpath/XPathExpression;

    move-result-object v2

    iput-object v2, p0, Lcom/sec/internal/ims/ss/UtXmlParse;->mRootActiviationPath:Ljavax/xml/xpath/XPathExpression;

    .line 64
    const-string v2, "//*[local-name()=\'rule\']"

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/ss/UtXmlParse;->createXPathNode(Ljava/lang/String;)Ljavax/xml/xpath/XPathExpression;

    move-result-object v2

    iput-object v2, p0, Lcom/sec/internal/ims/ss/UtXmlParse;->mRulePath:Ljavax/xml/xpath/XPathExpression;

    .line 65
    const-string v2, "//*[contains(local-name(), \'barring\')]"

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/ss/UtXmlParse;->createXPathNode(Ljava/lang/String;)Ljavax/xml/xpath/XPathExpression;

    move-result-object v2

    iput-object v2, p0, Lcom/sec/internal/ims/ss/UtXmlParse;->mRootBarringElement:Ljavax/xml/xpath/XPathExpression;

    .line 66
    const-string v2, "//*[local-name()=\'constraint-failure\']"

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/ss/UtXmlParse;->createXPathNode(Ljava/lang/String;)Ljavax/xml/xpath/XPathExpression;

    move-result-object v2

    iput-object v2, p0, Lcom/sec/internal/ims/ss/UtXmlParse;->mErrorPath:Ljavax/xml/xpath/XPathExpression;

    .line 67
    const-string v2, "//*[contains(local-name(), \'default-behaviour\')]"

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/ss/UtXmlParse;->createXPathNode(Ljava/lang/String;)Ljavax/xml/xpath/XPathExpression;

    move-result-object v2

    iput-object v2, p0, Lcom/sec/internal/ims/ss/UtXmlParse;->mDefaultBehavior:Ljavax/xml/xpath/XPathExpression;

    .line 70
    return-void
.end method

.method private combineCbType(Lcom/sec/internal/ims/ss/CallBarringData$Rule;I)V
    .locals 3
    .param p1, "rules"    # Lcom/sec/internal/ims/ss/CallBarringData$Rule;
    .param p2, "cbType"    # I

    .line 190
    iget-object v0, p1, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget v0, v0, Lcom/sec/internal/ims/ss/Condition;->condition:I

    if-nez v0, :cond_1

    .line 191
    const/16 v0, 0x66

    if-ne p2, v0, :cond_0

    .line 192
    iget-object v0, p1, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    const/4 v1, 0x1

    iput v1, v0, Lcom/sec/internal/ims/ss/Condition;->condition:I

    goto :goto_0

    .line 194
    :cond_0
    iget-object v0, p1, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    const/4 v1, 0x2

    iput v1, v0, Lcom/sec/internal/ims/ss/Condition;->condition:I

    goto :goto_0

    .line 196
    :cond_1
    iget-object v0, p1, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget v0, v0, Lcom/sec/internal/ims/ss/Condition;->condition:I

    const/16 v1, 0xc

    if-ne v0, v1, :cond_2

    goto :goto_0

    .line 198
    :cond_2
    iget-object v0, p1, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget v0, v0, Lcom/sec/internal/ims/ss/Condition;->condition:I

    const/16 v1, 0xe

    if-ne v0, v1, :cond_3

    .line 199
    iget-object v0, p1, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    const/4 v1, 0x5

    iput v1, v0, Lcom/sec/internal/ims/ss/Condition;->condition:I

    goto :goto_0

    .line 200
    :cond_3
    iget-object v0, p1, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget v0, v0, Lcom/sec/internal/ims/ss/Condition;->condition:I

    const/16 v1, 0xa

    if-ne v0, v1, :cond_4

    .line 201
    iget-object v0, p1, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    const/4 v1, 0x3

    iput v1, v0, Lcom/sec/internal/ims/ss/Condition;->condition:I

    goto :goto_0

    .line 202
    :cond_4
    iget-object v0, p1, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget v0, v0, Lcom/sec/internal/ims/ss/Condition;->condition:I

    const/16 v2, 0xb

    if-ne v0, v2, :cond_5

    .line 203
    iget-object v0, p1, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    const/4 v1, 0x4

    iput v1, v0, Lcom/sec/internal/ims/ss/Condition;->condition:I

    goto :goto_0

    .line 204
    :cond_5
    iget-object v0, p1, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget v0, v0, Lcom/sec/internal/ims/ss/Condition;->condition:I

    const/16 v2, 0xd

    if-ne v0, v2, :cond_6

    goto :goto_0

    .line 206
    :cond_6
    iget-object v0, p1, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget v0, v0, Lcom/sec/internal/ims/ss/Condition;->condition:I

    const/16 v2, 0xf

    if-ne v0, v2, :cond_7

    .line 207
    iget-object v0, p1, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    const/4 v1, 0x6

    iput v1, v0, Lcom/sec/internal/ims/ss/Condition;->condition:I

    goto :goto_0

    .line 208
    :cond_7
    iget-object v0, p1, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget v0, v0, Lcom/sec/internal/ims/ss/Condition;->condition:I

    const/16 v2, 0x10

    if-ne v0, v2, :cond_8

    .line 209
    iget-object v0, p1, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iput v1, v0, Lcom/sec/internal/ims/ss/Condition;->condition:I

    .line 211
    :cond_8
    :goto_0
    return-void
.end method

.method private createXPathNode(Ljava/lang/String;)Ljavax/xml/xpath/XPathExpression;
    .locals 1
    .param p1, "xpath"    # Ljava/lang/String;

    .line 296
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtXmlParse;->mXpath:Ljavax/xml/xpath/XPath;

    invoke-interface {v0, p1}, Ljavax/xml/xpath/XPath;->compile(Ljava/lang/String;)Ljavax/xml/xpath/XPathExpression;

    move-result-object v0
    :try_end_0
    .catch Ljavax/xml/xpath/XPathExpressionException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 297
    :catch_0
    move-exception v0

    .line 298
    .local v0, "e":Ljavax/xml/xpath/XPathExpressionException;
    invoke-virtual {v0}, Ljavax/xml/xpath/XPathExpressionException;->printStackTrace()V

    .line 301
    .end local v0    # "e":Ljavax/xml/xpath/XPathExpressionException;
    const/4 v0, 0x0

    return-object v0
.end method

.method private static extractBoolean(Ljavax/xml/xpath/XPathExpression;Lorg/w3c/dom/Document;)Z
    .locals 3
    .param p0, "expression"    # Ljavax/xml/xpath/XPathExpression;
    .param p1, "context"    # Lorg/w3c/dom/Document;

    .line 333
    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Ljavax/xml/xpath/XPathConstants;->STRING:Ljavax/xml/namespace/QName;

    invoke-interface {p0, p1, v1}, Ljavax/xml/xpath/XPathExpression;->evaluate(Ljava/lang/Object;Ljavax/xml/namespace/QName;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 334
    .local v1, "result":Ljava/lang/String;
    const-string/jumbo v2, "true"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2
    :try_end_0
    .catch Ljavax/xml/xpath/XPathExpressionException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v2, :cond_0

    .line 335
    const/4 v0, 0x1

    return v0

    .line 337
    :cond_0
    return v0

    .line 338
    .end local v1    # "result":Ljava/lang/String;
    :catch_0
    move-exception v1

    .line 339
    .local v1, "e":Ljavax/xml/xpath/XPathExpressionException;
    invoke-virtual {v1}, Ljavax/xml/xpath/XPathExpressionException;->printStackTrace()V

    .line 341
    .end local v1    # "e":Ljavax/xml/xpath/XPathExpressionException;
    return v0
.end method

.method private extractCbType(Lorg/w3c/dom/Document;)I
    .locals 3
    .param p1, "document"    # Lorg/w3c/dom/Document;

    .line 489
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtXmlParse;->mRootBarringElement:Ljavax/xml/xpath/XPathExpression;

    invoke-static {v0, p1}, Lcom/sec/internal/ims/ss/UtXmlParse;->extractNodeName(Ljavax/xml/xpath/XPathExpression;Lorg/w3c/dom/Document;)Ljava/lang/String;

    move-result-object v0

    .line 490
    .local v0, "extractedNode":Ljava/lang/String;
    const/4 v1, 0x0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 494
    :cond_0
    const-string v2, "incoming-communication-barring"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 495
    const/16 v1, 0x66

    return v1

    .line 496
    :cond_1
    const-string/jumbo v2, "outgoing-communication-barring"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 497
    const/16 v1, 0x68

    return v1

    .line 499
    :cond_2
    return v1

    .line 491
    :cond_3
    :goto_0
    return v1
.end method

.method private static extractInt(Ljavax/xml/xpath/XPathExpression;Lorg/w3c/dom/Document;)I
    .locals 3
    .param p0, "expression"    # Ljavax/xml/xpath/XPathExpression;
    .param p1, "context"    # Lorg/w3c/dom/Document;

    .line 346
    :try_start_0
    sget-object v0, Ljavax/xml/xpath/XPathConstants;->STRING:Ljavax/xml/namespace/QName;

    invoke-interface {p0, p1, v0}, Ljavax/xml/xpath/XPathExpression;->evaluate(Ljava/lang/Object;Ljavax/xml/namespace/QName;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 347
    .local v0, "value":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 348
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    move-object v0, v1

    .line 349
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_0
    .catch Ljavax/xml/xpath/XPathExpressionException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return v1

    .line 347
    .end local v0    # "value":Ljava/lang/String;
    :cond_0
    goto :goto_0

    .line 353
    :catch_0
    move-exception v0

    .line 354
    .local v0, "e":Ljava/lang/NumberFormatException;
    const-string v1, "UtXmlParse"

    const-string v2, "Invalid integer"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 351
    .end local v0    # "e":Ljava/lang/NumberFormatException;
    :catch_1
    move-exception v0

    .line 352
    .local v0, "e":Ljavax/xml/xpath/XPathExpressionException;
    invoke-virtual {v0}, Ljavax/xml/xpath/XPathExpressionException;->printStackTrace()V

    .line 355
    .end local v0    # "e":Ljavax/xml/xpath/XPathExpressionException;
    :goto_0
    nop

    .line 357
    :goto_1
    const/16 v0, 0x14

    return v0
.end method

.method private static extractNodeList(Ljavax/xml/xpath/XPathExpression;Lorg/w3c/dom/Document;)Lorg/w3c/dom/NodeList;
    .locals 2
    .param p0, "expression"    # Ljavax/xml/xpath/XPathExpression;
    .param p1, "context"    # Lorg/w3c/dom/Document;

    .line 362
    const/4 v0, 0x0

    .line 364
    .local v0, "nodeList":Lorg/w3c/dom/NodeList;
    :try_start_0
    sget-object v1, Ljavax/xml/xpath/XPathConstants;->NODESET:Ljavax/xml/namespace/QName;

    invoke-interface {p0, p1, v1}, Ljavax/xml/xpath/XPathExpression;->evaluate(Ljava/lang/Object;Ljavax/xml/namespace/QName;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/w3c/dom/NodeList;
    :try_end_0
    .catch Ljavax/xml/xpath/XPathExpressionException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v1

    .line 365
    return-object v0

    .line 366
    :catch_0
    move-exception v1

    .line 367
    .local v1, "e":Ljavax/xml/xpath/XPathExpressionException;
    invoke-virtual {v1}, Ljavax/xml/xpath/XPathExpressionException;->printStackTrace()V

    .line 370
    .end local v1    # "e":Ljavax/xml/xpath/XPathExpressionException;
    const/4 v1, 0x0

    return-object v1
.end method

.method private static extractNodeName(Ljavax/xml/xpath/XPathExpression;Lorg/w3c/dom/Document;)Ljava/lang/String;
    .locals 2
    .param p0, "expression"    # Ljavax/xml/xpath/XPathExpression;
    .param p1, "context"    # Lorg/w3c/dom/Document;

    .line 306
    :try_start_0
    sget-object v0, Ljavax/xml/xpath/XPathConstants;->NODE:Ljavax/xml/namespace/QName;

    invoke-interface {p0, p1, v0}, Ljavax/xml/xpath/XPathExpression;->evaluate(Ljava/lang/Object;Ljavax/xml/namespace/QName;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/w3c/dom/Node;

    .line 308
    .local v0, "node":Lorg/w3c/dom/Node;
    if-eqz v0, :cond_0

    .line 309
    invoke-interface {v0}, Lorg/w3c/dom/Node;->getNodeName()Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Ljavax/xml/xpath/XPathExpressionException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    .line 313
    .end local v0    # "node":Lorg/w3c/dom/Node;
    :cond_0
    goto :goto_0

    .line 311
    :catch_0
    move-exception v0

    .line 312
    .local v0, "e":Ljavax/xml/xpath/XPathExpressionException;
    invoke-virtual {v0}, Ljavax/xml/xpath/XPathExpressionException;->printStackTrace()V

    .line 314
    .end local v0    # "e":Ljavax/xml/xpath/XPathExpressionException;
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private static extractString(Ljavax/xml/xpath/XPathExpression;Lorg/w3c/dom/Document;)Ljava/lang/String;
    .locals 2
    .param p0, "expression"    # Ljavax/xml/xpath/XPathExpression;
    .param p1, "context"    # Lorg/w3c/dom/Document;

    .line 319
    :try_start_0
    sget-object v0, Ljavax/xml/xpath/XPathConstants;->NODE:Ljavax/xml/namespace/QName;

    invoke-interface {p0, p1, v0}, Ljavax/xml/xpath/XPathExpression;->evaluate(Ljava/lang/Object;Ljavax/xml/namespace/QName;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/w3c/dom/Node;

    .line 321
    .local v0, "node":Lorg/w3c/dom/Node;
    if-eqz v0, :cond_0

    .line 322
    invoke-interface {v0}, Lorg/w3c/dom/Node;->getTextContent()Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Ljavax/xml/xpath/XPathExpressionException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    .line 326
    .end local v0    # "node":Lorg/w3c/dom/Node;
    :cond_0
    goto :goto_0

    .line 324
    :catch_0
    move-exception v0

    .line 325
    .local v0, "e":Ljavax/xml/xpath/XPathExpressionException;
    invoke-virtual {v0}, Ljavax/xml/xpath/XPathExpressionException;->printStackTrace()V

    .line 328
    .end local v0    # "e":Ljavax/xml/xpath/XPathExpressionException;
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private getConditions(Lorg/w3c/dom/NodeList;)Lcom/sec/internal/ims/ss/Condition;
    .locals 6
    .param p1, "nodes"    # Lorg/w3c/dom/NodeList;

    .line 433
    invoke-interface {p1}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v0

    .line 434
    .local v0, "size":I
    new-instance v1, Lcom/sec/internal/ims/ss/Condition;

    invoke-direct {v1}, Lcom/sec/internal/ims/ss/Condition;-><init>()V

    .line 435
    .local v1, "condition":Lcom/sec/internal/ims/ss/Condition;
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v1, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    .line 436
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    const/4 v3, 0x0

    if-ge v2, v0, :cond_10

    .line 437
    invoke-interface {p1, v2}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v4

    invoke-interface {v4}, Lorg/w3c/dom/Node;->getNodeName()Ljava/lang/String;

    move-result-object v4

    .line 438
    .local v4, "name":Ljava/lang/String;
    const-string/jumbo v5, "text"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 439
    goto/16 :goto_2

    .line 441
    :cond_0
    const-string/jumbo v5, "rule-deactivated"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 442
    iput-boolean v3, v1, Lcom/sec/internal/ims/ss/Condition;->state:Z

    .line 443
    iput v3, v1, Lcom/sec/internal/ims/ss/Condition;->action:I

    .line 444
    goto/16 :goto_2

    .line 447
    :cond_1
    const-string v5, "busy"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 448
    const/4 v3, 0x1

    iput v3, v1, Lcom/sec/internal/ims/ss/Condition;->condition:I

    goto/16 :goto_2

    .line 449
    :cond_2
    const-string v5, "no-answer"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 450
    const/4 v3, 0x2

    iput v3, v1, Lcom/sec/internal/ims/ss/Condition;->condition:I

    goto/16 :goto_2

    .line 451
    :cond_3
    const-string v5, "not-reachable"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 452
    const/4 v3, 0x3

    iput v3, v1, Lcom/sec/internal/ims/ss/Condition;->condition:I

    goto/16 :goto_2

    .line 453
    :cond_4
    const-string v5, "not-logged"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_e

    const-string v5, "not-registered"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_5

    goto/16 :goto_1

    .line 455
    :cond_5
    const-string v5, "international-exHC"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 456
    const/16 v3, 0xb

    iput v3, v1, Lcom/sec/internal/ims/ss/Condition;->condition:I

    goto/16 :goto_2

    .line 457
    :cond_6
    const-string v5, "international"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_7

    .line 458
    const/16 v3, 0xa

    iput v3, v1, Lcom/sec/internal/ims/ss/Condition;->condition:I

    goto/16 :goto_2

    .line 459
    :cond_7
    const-string/jumbo v5, "roaming"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_8

    .line 460
    const/16 v3, 0xe

    iput v3, v1, Lcom/sec/internal/ims/ss/Condition;->condition:I

    goto :goto_2

    .line 461
    :cond_8
    const-string v5, "external-list"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_9

    .line 462
    const/16 v3, 0xc

    iput v3, v1, Lcom/sec/internal/ims/ss/Condition;->condition:I

    goto :goto_2

    .line 463
    :cond_9
    const-string/jumbo v5, "other-identity"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_a

    .line 464
    const/16 v3, 0xd

    iput v3, v1, Lcom/sec/internal/ims/ss/Condition;->condition:I

    goto :goto_2

    .line 465
    :cond_a
    const-string v5, "anonymous"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_b

    .line 466
    const/16 v3, 0xf

    iput v3, v1, Lcom/sec/internal/ims/ss/Condition;->condition:I

    goto :goto_2

    .line 467
    :cond_b
    const-string v5, "cp:identity"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_c

    .line 468
    const/16 v3, 0x10

    iput v3, v1, Lcom/sec/internal/ims/ss/Condition;->condition:I

    goto :goto_2

    .line 469
    :cond_c
    const-string v5, "media"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_d

    .line 470
    invoke-interface {p1, v2}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v3

    invoke-interface {v3}, Lorg/w3c/dom/Node;->getChildNodes()Lorg/w3c/dom/NodeList;

    move-result-object v3

    invoke-interface {v3}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v3

    if-lez v3, :cond_f

    iget-object v3, v1, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-nez v3, :cond_f

    .line 471
    invoke-interface {p1, v2}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v3

    invoke-interface {v3}, Lorg/w3c/dom/Node;->getChildNodes()Lorg/w3c/dom/NodeList;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/sec/internal/ims/ss/UtXmlParse;->getMediaTypes(Lorg/w3c/dom/NodeList;)Ljava/util/List;

    move-result-object v3

    iput-object v3, v1, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    goto :goto_2

    .line 474
    :cond_d
    iput v3, v1, Lcom/sec/internal/ims/ss/Condition;->condition:I

    goto :goto_2

    .line 454
    :cond_e
    :goto_1
    const/4 v3, 0x6

    iput v3, v1, Lcom/sec/internal/ims/ss/Condition;->condition:I

    .line 436
    .end local v4    # "name":Ljava/lang/String;
    :cond_f
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 478
    .end local v2    # "i":I
    :cond_10
    if-eqz v0, :cond_11

    iget v2, v1, Lcom/sec/internal/ims/ss/Condition;->condition:I

    const/4 v4, -0x1

    if-ne v2, v4, :cond_12

    .line 479
    :cond_11
    iput v3, v1, Lcom/sec/internal/ims/ss/Condition;->condition:I

    .line 482
    :cond_12
    iget-object v2, v1, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_13

    .line 483
    iget-object v2, v1, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    sget-object v3, Lcom/sec/internal/ims/ss/MEDIA;->ALL:Lcom/sec/internal/ims/ss/MEDIA;

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 485
    :cond_13
    return-object v1
.end method

.method private getForwardData(Lorg/w3c/dom/NodeList;)Lcom/sec/internal/ims/ss/ForwardTo;
    .locals 8
    .param p1, "nodes"    # Lorg/w3c/dom/NodeList;

    .line 390
    new-instance v0, Lcom/sec/internal/ims/ss/ForwardTo;

    invoke-direct {v0}, Lcom/sec/internal/ims/ss/ForwardTo;-><init>()V

    .line 391
    .local v0, "fwtList":Lcom/sec/internal/ims/ss/ForwardTo;
    invoke-interface {p1}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v1

    .line 392
    .local v1, "size":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v1, :cond_4

    .line 393
    const/4 v3, 0x0

    .local v3, "j":I
    :goto_1
    invoke-interface {p1, v2}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v4

    invoke-interface {v4}, Lorg/w3c/dom/Node;->getChildNodes()Lorg/w3c/dom/NodeList;

    move-result-object v4

    invoke-interface {v4}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v4

    if-ge v3, v4, :cond_3

    .line 394
    invoke-interface {p1, v2}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v4

    invoke-interface {v4}, Lorg/w3c/dom/Node;->getChildNodes()Lorg/w3c/dom/NodeList;

    move-result-object v4

    invoke-interface {v4, v3}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v4

    invoke-interface {v4}, Lorg/w3c/dom/Node;->getNodeName()Ljava/lang/String;

    move-result-object v4

    .line 395
    .local v4, "name":Ljava/lang/String;
    invoke-interface {p1, v2}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v5

    invoke-interface {v5}, Lorg/w3c/dom/Node;->getChildNodes()Lorg/w3c/dom/NodeList;

    move-result-object v5

    invoke-interface {v5, v3}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v5

    invoke-interface {v5}, Lorg/w3c/dom/Node;->getTextContent()Ljava/lang/String;

    move-result-object v5

    .line 396
    .local v5, "value":Ljava/lang/String;
    const-string v6, "#text"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 397
    goto :goto_3

    .line 399
    :cond_0
    const-string/jumbo v6, "to-target"

    invoke-virtual {v4, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_2

    const-string/jumbo v6, "target"

    invoke-virtual {v4, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_1

    goto :goto_2

    .line 405
    :cond_1
    iput-object v5, v0, Lcom/sec/internal/ims/ss/ForwardTo;->target:Ljava/lang/String;

    goto :goto_3

    .line 400
    :cond_2
    :goto_2
    new-instance v6, Lcom/sec/internal/ims/ss/ForwardElm;

    invoke-direct {v6}, Lcom/sec/internal/ims/ss/ForwardElm;-><init>()V

    .line 401
    .local v6, "fwd":Lcom/sec/internal/ims/ss/ForwardElm;
    iput-object v4, v6, Lcom/sec/internal/ims/ss/ForwardElm;->id:Ljava/lang/String;

    .line 402
    invoke-static {v5}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v7

    iput-boolean v7, v6, Lcom/sec/internal/ims/ss/ForwardElm;->status:Z

    .line 403
    iget-object v7, v0, Lcom/sec/internal/ims/ss/ForwardTo;->fwdElm:Ljava/util/List;

    invoke-interface {v7, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 404
    .end local v6    # "fwd":Lcom/sec/internal/ims/ss/ForwardElm;
    nop

    .line 393
    .end local v4    # "name":Ljava/lang/String;
    .end local v5    # "value":Ljava/lang/String;
    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 392
    .end local v3    # "j":I
    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 410
    .end local v2    # "i":I
    :cond_4
    return-object v0
.end method

.method private getMediaTypes(Lorg/w3c/dom/NodeList;)Ljava/util/List;
    .locals 5
    .param p1, "nodes"    # Lorg/w3c/dom/NodeList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/w3c/dom/NodeList;",
            ")",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/ss/MEDIA;",
            ">;"
        }
    .end annotation

    .line 414
    invoke-interface {p1}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v0

    .line 415
    .local v0, "size":I
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 417
    .local v1, "media":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/ss/MEDIA;>;"
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v0, :cond_2

    .line 418
    invoke-interface {p1, v2}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v3

    invoke-interface {v3}, Lorg/w3c/dom/Node;->getTextContent()Ljava/lang/String;

    move-result-object v3

    const-string v4, "audio"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 419
    sget-object v3, Lcom/sec/internal/ims/ss/MEDIA;->AUDIO:Lcom/sec/internal/ims/ss/MEDIA;

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 420
    :cond_0
    invoke-interface {p1, v2}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v3

    invoke-interface {v3}, Lorg/w3c/dom/Node;->getTextContent()Ljava/lang/String;

    move-result-object v3

    const-string/jumbo v4, "video"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 421
    sget-object v3, Lcom/sec/internal/ims/ss/MEDIA;->VIDEO:Lcom/sec/internal/ims/ss/MEDIA;

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 417
    :cond_1
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 425
    .end local v2    # "i":I
    :cond_2
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 426
    sget-object v2, Lcom/sec/internal/ims/ss/MEDIA;->ALL:Lcom/sec/internal/ims/ss/MEDIA;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 429
    :cond_3
    return-object v1
.end method


# virtual methods
.method public parseCallBarring(Ljava/lang/String;)Lcom/sec/internal/ims/ss/CallBarringData;
    .locals 18
    .param p1, "xml"    # Ljava/lang/String;

    .line 90
    move-object/from16 v1, p0

    const-string v0, "id"

    const/4 v2, 0x0

    .line 91
    .local v2, "inputStream":Ljava/io/InputStream;
    new-instance v3, Lcom/sec/internal/ims/ss/CallBarringData;

    invoke-direct {v3}, Lcom/sec/internal/ims/ss/CallBarringData;-><init>()V

    .line 92
    .local v3, "cbData":Lcom/sec/internal/ims/ss/CallBarringData;
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, v3, Lcom/sec/internal/ims/ss/CallBarringData;->rules:Ljava/util/List;

    .line 94
    :try_start_0
    new-instance v4, Ljava/io/ByteArrayInputStream;

    const-string/jumbo v5, "utf-8"
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_b
    .catch Lorg/xml/sax/SAXException; {:try_start_0 .. :try_end_0} :catch_a
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_9

    move-object/from16 v6, p1

    :try_start_1
    invoke-virtual {v6, v5}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/ByteArrayInputStream;-><init>([B)V
    :try_end_1
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_1 .. :try_end_1} :catch_8
    .catch Lorg/xml/sax/SAXException; {:try_start_1 .. :try_end_1} :catch_7
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_6

    move-object v2, v4

    .line 95
    :try_start_2
    iget-object v4, v1, Lcom/sec/internal/ims/ss/UtXmlParse;->mDocumenetbuilder:Ljavax/xml/parsers/DocumentBuilder;

    invoke-virtual {v4, v2}, Ljavax/xml/parsers/DocumentBuilder;->parse(Ljava/io/InputStream;)Lorg/w3c/dom/Document;

    move-result-object v4

    .line 96
    .local v4, "document":Lorg/w3c/dom/Document;
    invoke-direct {v1, v4}, Lcom/sec/internal/ims/ss/UtXmlParse;->extractCbType(Lorg/w3c/dom/Document;)I

    move-result v5

    .line 97
    .local v5, "cbType":I
    iget-object v7, v1, Lcom/sec/internal/ims/ss/UtXmlParse;->mRootActiviationPath:Ljavax/xml/xpath/XPathExpression;

    invoke-static {v7, v4}, Lcom/sec/internal/ims/ss/UtXmlParse;->extractBoolean(Ljavax/xml/xpath/XPathExpression;Lorg/w3c/dom/Document;)Z

    move-result v7

    iput-boolean v7, v3, Lcom/sec/internal/ims/ss/CallBarringData;->active:Z

    .line 98
    iget-object v7, v1, Lcom/sec/internal/ims/ss/UtXmlParse;->mRulePath:Ljavax/xml/xpath/XPathExpression;

    invoke-static {v7, v4}, Lcom/sec/internal/ims/ss/UtXmlParse;->extractNodeList(Ljavax/xml/xpath/XPathExpression;Lorg/w3c/dom/Document;)Lorg/w3c/dom/NodeList;

    move-result-object v7

    .line 99
    .local v7, "nodes":Lorg/w3c/dom/NodeList;
    if-eqz v7, :cond_d

    .line 100
    const/4 v8, 0x0

    move v9, v8

    .local v9, "i":I
    :goto_0
    invoke-interface {v7}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v10

    if-ge v9, v10, :cond_c

    .line 101
    new-instance v10, Lcom/sec/internal/ims/ss/CallBarringData$Rule;

    invoke-direct {v10}, Lcom/sec/internal/ims/ss/CallBarringData$Rule;-><init>()V

    .line 102
    .local v10, "rules":Lcom/sec/internal/ims/ss/CallBarringData$Rule;
    invoke-interface {v7, v9}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v11

    invoke-interface {v11}, Lorg/w3c/dom/Node;->getAttributes()Lorg/w3c/dom/NamedNodeMap;

    move-result-object v11

    invoke-interface {v11, v0}, Lorg/w3c/dom/NamedNodeMap;->getNamedItem(Ljava/lang/String;)Lorg/w3c/dom/Node;

    move-result-object v11

    invoke-interface {v11}, Lorg/w3c/dom/Node;->getTextContent()Ljava/lang/String;

    move-result-object v11

    iput-object v11, v10, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->ruleId:Ljava/lang/String;

    .line 103
    move v11, v8

    .local v11, "j":I
    :goto_1
    invoke-interface {v7, v9}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v12

    invoke-interface {v12}, Lorg/w3c/dom/Node;->getChildNodes()Lorg/w3c/dom/NodeList;

    move-result-object v12

    invoke-interface {v12}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v12

    if-ge v11, v12, :cond_a

    .line 104
    invoke-interface {v7, v9}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v12

    invoke-interface {v12}, Lorg/w3c/dom/Node;->getChildNodes()Lorg/w3c/dom/NodeList;

    move-result-object v12

    .line 105
    .local v12, "child":Lorg/w3c/dom/NodeList;
    invoke-interface {v12, v11}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v13

    invoke-interface {v13}, Lorg/w3c/dom/Node;->getNodeName()Ljava/lang/String;

    move-result-object v13

    const-string v14, "conditions"

    invoke-virtual {v13, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v13

    if-eqz v13, :cond_5

    .line 106
    invoke-interface {v12, v11}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v13

    invoke-interface {v13}, Lorg/w3c/dom/Node;->getChildNodes()Lorg/w3c/dom/NodeList;

    move-result-object v13

    invoke-direct {v1, v13}, Lcom/sec/internal/ims/ss/UtXmlParse;->getConditions(Lorg/w3c/dom/NodeList;)Lcom/sec/internal/ims/ss/Condition;

    move-result-object v13

    iput-object v13, v10, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    .line 107
    iget-object v13, v10, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget v13, v13, Lcom/sec/internal/ims/ss/Condition;->condition:I

    const/16 v14, 0x10

    if-ne v13, v14, :cond_4

    .line 108
    invoke-interface {v12, v11}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v13

    invoke-interface {v13}, Lorg/w3c/dom/Node;->getChildNodes()Lorg/w3c/dom/NodeList;

    move-result-object v13

    .line 109
    .local v13, "child_identity":Lorg/w3c/dom/NodeList;
    move v14, v8

    .local v14, "k":I
    :goto_2
    invoke-interface {v13}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v15

    if-ge v14, v15, :cond_3

    .line 110
    invoke-interface {v13, v14}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v15

    invoke-interface {v15}, Lorg/w3c/dom/Node;->getNodeName()Ljava/lang/String;

    move-result-object v15

    const-string v8, "cp:identity"

    invoke-virtual {v15, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_2

    .line 111
    invoke-interface {v13, v14}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v8

    invoke-interface {v8}, Lorg/w3c/dom/Node;->getChildNodes()Lorg/w3c/dom/NodeList;

    move-result-object v8
    :try_end_2
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_2 .. :try_end_2} :catch_5
    .catch Lorg/xml/sax/SAXException; {:try_start_2 .. :try_end_2} :catch_4
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_3

    .line 112
    .local v8, "child_one_id":Lorg/w3c/dom/NodeList;
    const/4 v15, 0x0

    move/from16 v16, v15

    .local v15, "l":I
    :goto_3
    move-object/from16 v16, v2

    .end local v2    # "inputStream":Ljava/io/InputStream;
    .local v16, "inputStream":Ljava/io/InputStream;
    :try_start_3
    invoke-interface {v8}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v2

    if-ge v15, v2, :cond_1

    .line 113
    invoke-interface {v8, v15}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v2

    invoke-interface {v2}, Lorg/w3c/dom/Node;->getNodeName()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v17, v4

    .end local v4    # "document":Lorg/w3c/dom/Document;
    .local v17, "document":Lorg/w3c/dom/Document;
    const-string/jumbo v4, "one"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 114
    iget-object v2, v10, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->target:Ljava/util/List;

    invoke-interface {v8, v15}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v4

    invoke-interface {v4}, Lorg/w3c/dom/Node;->getAttributes()Lorg/w3c/dom/NamedNodeMap;

    move-result-object v4

    invoke-interface {v4, v0}, Lorg/w3c/dom/NamedNodeMap;->getNamedItem(Ljava/lang/String;)Lorg/w3c/dom/Node;

    move-result-object v4

    invoke-interface {v4}, Lorg/w3c/dom/Node;->getTextContent()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 112
    :cond_0
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v2, v16

    move-object/from16 v4, v17

    goto :goto_3

    .end local v17    # "document":Lorg/w3c/dom/Document;
    .restart local v4    # "document":Lorg/w3c/dom/Document;
    :cond_1
    move-object/from16 v17, v4

    .end local v4    # "document":Lorg/w3c/dom/Document;
    .restart local v17    # "document":Lorg/w3c/dom/Document;
    goto :goto_4

    .line 110
    .end local v8    # "child_one_id":Lorg/w3c/dom/NodeList;
    .end local v15    # "l":I
    .end local v16    # "inputStream":Ljava/io/InputStream;
    .end local v17    # "document":Lorg/w3c/dom/Document;
    .restart local v2    # "inputStream":Ljava/io/InputStream;
    .restart local v4    # "document":Lorg/w3c/dom/Document;
    :cond_2
    move-object/from16 v16, v2

    move-object/from16 v17, v4

    .line 109
    .end local v2    # "inputStream":Ljava/io/InputStream;
    .end local v4    # "document":Lorg/w3c/dom/Document;
    .restart local v16    # "inputStream":Ljava/io/InputStream;
    .restart local v17    # "document":Lorg/w3c/dom/Document;
    :goto_4
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v2, v16

    move-object/from16 v4, v17

    const/4 v8, 0x0

    goto :goto_2

    .end local v16    # "inputStream":Ljava/io/InputStream;
    .end local v17    # "document":Lorg/w3c/dom/Document;
    .restart local v2    # "inputStream":Ljava/io/InputStream;
    .restart local v4    # "document":Lorg/w3c/dom/Document;
    :cond_3
    move-object/from16 v16, v2

    move-object/from16 v17, v4

    .line 119
    .end local v2    # "inputStream":Ljava/io/InputStream;
    .end local v4    # "document":Lorg/w3c/dom/Document;
    .end local v13    # "child_identity":Lorg/w3c/dom/NodeList;
    .end local v14    # "k":I
    .restart local v16    # "inputStream":Ljava/io/InputStream;
    .restart local v17    # "document":Lorg/w3c/dom/Document;
    const/4 v2, 0x0

    goto/16 :goto_7

    .line 107
    .end local v16    # "inputStream":Ljava/io/InputStream;
    .end local v17    # "document":Lorg/w3c/dom/Document;
    .restart local v2    # "inputStream":Ljava/io/InputStream;
    .restart local v4    # "document":Lorg/w3c/dom/Document;
    :cond_4
    move-object/from16 v16, v2

    move-object/from16 v17, v4

    .end local v2    # "inputStream":Ljava/io/InputStream;
    .end local v4    # "document":Lorg/w3c/dom/Document;
    .restart local v16    # "inputStream":Ljava/io/InputStream;
    .restart local v17    # "document":Lorg/w3c/dom/Document;
    const/4 v2, 0x0

    goto/16 :goto_7

    .line 120
    .end local v16    # "inputStream":Ljava/io/InputStream;
    .end local v17    # "document":Lorg/w3c/dom/Document;
    .restart local v2    # "inputStream":Ljava/io/InputStream;
    .restart local v4    # "document":Lorg/w3c/dom/Document;
    :cond_5
    move-object/from16 v16, v2

    move-object/from16 v17, v4

    .end local v2    # "inputStream":Ljava/io/InputStream;
    .end local v4    # "document":Lorg/w3c/dom/Document;
    .restart local v16    # "inputStream":Ljava/io/InputStream;
    .restart local v17    # "document":Lorg/w3c/dom/Document;
    invoke-interface {v12, v11}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v2

    invoke-interface {v2}, Lorg/w3c/dom/Node;->getNodeName()Ljava/lang/String;

    move-result-object v2

    const-string v4, "actions"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 121
    const/4 v2, 0x0

    move v4, v2

    .local v4, "k":I
    :goto_5
    invoke-interface {v12, v11}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v8

    invoke-interface {v8}, Lorg/w3c/dom/Node;->getChildNodes()Lorg/w3c/dom/NodeList;

    move-result-object v8

    invoke-interface {v8}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v8

    if-ge v4, v8, :cond_9

    .line 122
    invoke-interface {v12, v11}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v8

    invoke-interface {v8}, Lorg/w3c/dom/Node;->getChildNodes()Lorg/w3c/dom/NodeList;

    move-result-object v8

    .line 123
    .local v8, "actionChild":Lorg/w3c/dom/NodeList;
    invoke-interface {v8, v4}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v13

    invoke-interface {v13}, Lorg/w3c/dom/Node;->getNodeName()Ljava/lang/String;

    move-result-object v13

    const-string v14, "allow"

    invoke-virtual {v13, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v13

    if-eqz v13, :cond_6

    .line 124
    invoke-interface {v12, v11}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v13

    invoke-interface {v13}, Lorg/w3c/dom/Node;->getTextContent()Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v13

    iput-boolean v13, v10, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->allow:Z

    goto :goto_6

    .line 126
    :cond_6
    invoke-interface {v8, v4}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v13

    invoke-interface {v13}, Lorg/w3c/dom/Node;->getNodeType()S

    move-result v13

    const/4 v14, 0x1

    if-ne v13, v14, :cond_7

    .line 127
    new-instance v13, Lcom/sec/internal/ims/ss/ActionElm;

    invoke-direct {v13}, Lcom/sec/internal/ims/ss/ActionElm;-><init>()V

    .line 128
    .local v13, "elm":Lcom/sec/internal/ims/ss/ActionElm;
    invoke-interface {v8, v4}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v14

    invoke-interface {v14}, Lorg/w3c/dom/Node;->getNodeName()Ljava/lang/String;

    move-result-object v14

    iput-object v14, v13, Lcom/sec/internal/ims/ss/ActionElm;->name:Ljava/lang/String;

    .line 129
    invoke-interface {v8, v4}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v14

    invoke-interface {v14}, Lorg/w3c/dom/Node;->getTextContent()Ljava/lang/String;

    move-result-object v14

    iput-object v14, v13, Lcom/sec/internal/ims/ss/ActionElm;->value:Ljava/lang/String;

    .line 130
    iget-object v14, v10, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->actions:Ljava/util/List;

    invoke-interface {v14, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 121
    .end local v8    # "actionChild":Lorg/w3c/dom/NodeList;
    .end local v13    # "elm":Lcom/sec/internal/ims/ss/ActionElm;
    :cond_7
    :goto_6
    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    .line 120
    .end local v4    # "k":I
    :cond_8
    const/4 v2, 0x0

    .line 103
    .end local v12    # "child":Lorg/w3c/dom/NodeList;
    :cond_9
    :goto_7
    add-int/lit8 v11, v11, 0x1

    move v8, v2

    move-object/from16 v2, v16

    move-object/from16 v4, v17

    goto/16 :goto_1

    .end local v16    # "inputStream":Ljava/io/InputStream;
    .end local v17    # "document":Lorg/w3c/dom/Document;
    .restart local v2    # "inputStream":Ljava/io/InputStream;
    .local v4, "document":Lorg/w3c/dom/Document;
    :cond_a
    move-object/from16 v16, v2

    move-object/from16 v17, v4

    move v2, v8

    .line 137
    .end local v2    # "inputStream":Ljava/io/InputStream;
    .end local v4    # "document":Lorg/w3c/dom/Document;
    .end local v11    # "j":I
    .restart local v16    # "inputStream":Ljava/io/InputStream;
    .restart local v17    # "document":Lorg/w3c/dom/Document;
    iget-object v4, v10, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget v4, v4, Lcom/sec/internal/ims/ss/Condition;->condition:I

    const/4 v8, -0x1

    if-ne v4, v8, :cond_b

    .line 138
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 139
    .local v4, "media":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/ss/MEDIA;>;"
    sget-object v8, Lcom/sec/internal/ims/ss/MEDIA;->ALL:Lcom/sec/internal/ims/ss/MEDIA;

    invoke-interface {v4, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 140
    iget-object v8, v10, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iput-object v4, v8, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    .line 142
    .end local v4    # "media":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/ss/MEDIA;>;"
    :cond_b
    invoke-direct {v1, v10, v5}, Lcom/sec/internal/ims/ss/UtXmlParse;->combineCbType(Lcom/sec/internal/ims/ss/CallBarringData$Rule;I)V

    .line 143
    iget-object v4, v3, Lcom/sec/internal/ims/ss/CallBarringData;->rules:Ljava/util/List;

    invoke-interface {v4, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 144
    const-string v4, "UtXmlParse"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v11, "ruleId = "

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v11, v10, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->ruleId:Ljava/lang/String;

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, " conditions = "

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v11, v10, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v11, " allow = "

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v11, v10, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->allow:Z

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v4, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Lorg/xml/sax/SAXException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    .line 100
    nop

    .end local v10    # "rules":Lcom/sec/internal/ims/ss/CallBarringData$Rule;
    add-int/lit8 v9, v9, 0x1

    move v8, v2

    move-object/from16 v2, v16

    move-object/from16 v4, v17

    goto/16 :goto_0

    .line 152
    .end local v5    # "cbType":I
    .end local v7    # "nodes":Lorg/w3c/dom/NodeList;
    .end local v9    # "i":I
    .end local v17    # "document":Lorg/w3c/dom/Document;
    :catch_0
    move-exception v0

    move-object/from16 v2, v16

    goto :goto_9

    .line 150
    :catch_1
    move-exception v0

    move-object/from16 v2, v16

    goto :goto_a

    .line 148
    :catch_2
    move-exception v0

    move-object/from16 v2, v16

    goto :goto_b

    .line 100
    .end local v16    # "inputStream":Ljava/io/InputStream;
    .restart local v2    # "inputStream":Ljava/io/InputStream;
    .local v4, "document":Lorg/w3c/dom/Document;
    .restart local v5    # "cbType":I
    .restart local v7    # "nodes":Lorg/w3c/dom/NodeList;
    .restart local v9    # "i":I
    :cond_c
    move-object/from16 v16, v2

    move-object/from16 v17, v4

    .end local v2    # "inputStream":Ljava/io/InputStream;
    .end local v4    # "document":Lorg/w3c/dom/Document;
    .restart local v16    # "inputStream":Ljava/io/InputStream;
    .restart local v17    # "document":Lorg/w3c/dom/Document;
    goto :goto_8

    .line 99
    .end local v9    # "i":I
    .end local v16    # "inputStream":Ljava/io/InputStream;
    .end local v17    # "document":Lorg/w3c/dom/Document;
    .restart local v2    # "inputStream":Ljava/io/InputStream;
    .restart local v4    # "document":Lorg/w3c/dom/Document;
    :cond_d
    move-object/from16 v16, v2

    move-object/from16 v17, v4

    .line 154
    .end local v2    # "inputStream":Ljava/io/InputStream;
    .end local v4    # "document":Lorg/w3c/dom/Document;
    .end local v5    # "cbType":I
    .end local v7    # "nodes":Lorg/w3c/dom/NodeList;
    .restart local v16    # "inputStream":Ljava/io/InputStream;
    :goto_8
    move-object/from16 v2, v16

    goto :goto_d

    .line 152
    .end local v16    # "inputStream":Ljava/io/InputStream;
    .restart local v2    # "inputStream":Ljava/io/InputStream;
    :catch_3
    move-exception v0

    move-object/from16 v16, v2

    .end local v2    # "inputStream":Ljava/io/InputStream;
    .restart local v16    # "inputStream":Ljava/io/InputStream;
    goto :goto_9

    .line 150
    .end local v16    # "inputStream":Ljava/io/InputStream;
    .restart local v2    # "inputStream":Ljava/io/InputStream;
    :catch_4
    move-exception v0

    move-object/from16 v16, v2

    .end local v2    # "inputStream":Ljava/io/InputStream;
    .restart local v16    # "inputStream":Ljava/io/InputStream;
    goto :goto_a

    .line 148
    .end local v16    # "inputStream":Ljava/io/InputStream;
    .restart local v2    # "inputStream":Ljava/io/InputStream;
    :catch_5
    move-exception v0

    move-object/from16 v16, v2

    .end local v2    # "inputStream":Ljava/io/InputStream;
    .restart local v16    # "inputStream":Ljava/io/InputStream;
    goto :goto_b

    .line 152
    .end local v16    # "inputStream":Ljava/io/InputStream;
    .restart local v2    # "inputStream":Ljava/io/InputStream;
    :catch_6
    move-exception v0

    goto :goto_9

    .line 150
    :catch_7
    move-exception v0

    goto :goto_a

    .line 148
    :catch_8
    move-exception v0

    goto :goto_b

    .line 152
    :catch_9
    move-exception v0

    move-object/from16 v6, p1

    .line 153
    .local v0, "e":Ljava/io/IOException;
    :goto_9
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_d

    .line 150
    .end local v0    # "e":Ljava/io/IOException;
    :catch_a
    move-exception v0

    move-object/from16 v6, p1

    .line 151
    .local v0, "e":Lorg/xml/sax/SAXException;
    :goto_a
    invoke-virtual {v0}, Lorg/xml/sax/SAXException;->printStackTrace()V

    .end local v0    # "e":Lorg/xml/sax/SAXException;
    goto :goto_c

    .line 148
    :catch_b
    move-exception v0

    move-object/from16 v6, p1

    .line 149
    .local v0, "e":Ljava/io/UnsupportedEncodingException;
    :goto_b
    invoke-virtual {v0}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    .line 154
    .end local v0    # "e":Ljava/io/UnsupportedEncodingException;
    :goto_c
    nop

    .line 156
    :goto_d
    return-object v3
.end method

.method public parseCallForwarding(Ljava/lang/String;)Lcom/sec/internal/ims/ss/CallForwardingData;
    .locals 12
    .param p1, "xml"    # Ljava/lang/String;

    .line 215
    const/4 v0, 0x0

    .line 216
    .local v0, "inputStream":Ljava/io/InputStream;
    new-instance v1, Lcom/sec/internal/ims/ss/CallForwardingData;

    invoke-direct {v1}, Lcom/sec/internal/ims/ss/CallForwardingData;-><init>()V

    .line 218
    .local v1, "cfData":Lcom/sec/internal/ims/ss/CallForwardingData;
    :try_start_0
    new-instance v2, Ljava/io/ByteArrayInputStream;

    const-string/jumbo v3, "utf-8"

    invoke-virtual {p1, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    move-object v0, v2

    .line 219
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtXmlParse;->mDocumenetbuilder:Ljavax/xml/parsers/DocumentBuilder;

    invoke-virtual {v2, v0}, Ljavax/xml/parsers/DocumentBuilder;->parse(Ljava/io/InputStream;)Lorg/w3c/dom/Document;

    move-result-object v2

    .line 221
    .local v2, "document":Lorg/w3c/dom/Document;
    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtXmlParse;->mRootActiviationPath:Ljavax/xml/xpath/XPathExpression;

    invoke-static {v3, v2}, Lcom/sec/internal/ims/ss/UtXmlParse;->extractBoolean(Ljavax/xml/xpath/XPathExpression;Lorg/w3c/dom/Document;)Z

    move-result v3

    iput-boolean v3, v1, Lcom/sec/internal/ims/ss/CallForwardingData;->active:Z

    .line 222
    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtXmlParse;->mReplyTimer:Ljavax/xml/xpath/XPathExpression;

    invoke-static {v3, v2}, Lcom/sec/internal/ims/ss/UtXmlParse;->extractInt(Ljavax/xml/xpath/XPathExpression;Lorg/w3c/dom/Document;)I

    move-result v3

    iput v3, v1, Lcom/sec/internal/ims/ss/CallForwardingData;->replyTimer:I

    .line 223
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v1, Lcom/sec/internal/ims/ss/CallForwardingData;->rules:Ljava/util/List;

    .line 224
    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtXmlParse;->mRulePath:Ljavax/xml/xpath/XPathExpression;

    invoke-static {v3, v2}, Lcom/sec/internal/ims/ss/UtXmlParse;->extractNodeList(Ljavax/xml/xpath/XPathExpression;Lorg/w3c/dom/Document;)Lorg/w3c/dom/NodeList;

    move-result-object v3

    .line 225
    .local v3, "nodes":Lorg/w3c/dom/NodeList;
    if-eqz v3, :cond_6

    .line 226
    const/4 v4, 0x0

    move v5, v4

    .local v5, "i":I
    :goto_0
    invoke-interface {v3}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v6

    if-ge v5, v6, :cond_6

    .line 227
    invoke-interface {v3, v5}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v6

    invoke-interface {v6}, Lorg/w3c/dom/Node;->getAttributes()Lorg/w3c/dom/NamedNodeMap;

    move-result-object v6

    const-string v7, "id"

    invoke-interface {v6, v7}, Lorg/w3c/dom/NamedNodeMap;->getNamedItem(Ljava/lang/String;)Lorg/w3c/dom/Node;

    move-result-object v6

    invoke-interface {v6}, Lorg/w3c/dom/Node;->getTextContent()Ljava/lang/String;

    move-result-object v6

    .line 228
    .local v6, "ruleid":Ljava/lang/String;
    const-string/jumbo v7, "rule2"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_5

    const-string/jumbo v7, "rule3"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_5

    const-string v7, "-vm"

    .line 229
    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_5

    const-string v7, "-default"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_0

    .line 230
    goto/16 :goto_3

    .line 233
    :cond_0
    new-instance v7, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;

    invoke-direct {v7}, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;-><init>()V

    .line 234
    .local v7, "rules":Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    iput-object v6, v7, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->ruleId:Ljava/lang/String;

    .line 236
    move v8, v4

    .local v8, "j":I
    :goto_1
    invoke-interface {v3, v5}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v9

    invoke-interface {v9}, Lorg/w3c/dom/Node;->getChildNodes()Lorg/w3c/dom/NodeList;

    move-result-object v9

    invoke-interface {v9}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v9

    if-ge v8, v9, :cond_3

    .line 237
    invoke-interface {v3, v5}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v9

    invoke-interface {v9}, Lorg/w3c/dom/Node;->getChildNodes()Lorg/w3c/dom/NodeList;

    move-result-object v9

    .line 238
    .local v9, "child":Lorg/w3c/dom/NodeList;
    invoke-interface {v9, v8}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v10

    invoke-interface {v10}, Lorg/w3c/dom/Node;->getNodeName()Ljava/lang/String;

    move-result-object v10

    const-string v11, "conditions"

    invoke-virtual {v10, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_1

    .line 239
    invoke-interface {v9, v8}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v10

    invoke-interface {v10}, Lorg/w3c/dom/Node;->getChildNodes()Lorg/w3c/dom/NodeList;

    move-result-object v10

    invoke-direct {p0, v10}, Lcom/sec/internal/ims/ss/UtXmlParse;->getConditions(Lorg/w3c/dom/NodeList;)Lcom/sec/internal/ims/ss/Condition;

    move-result-object v10

    iput-object v10, v7, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    goto :goto_2

    .line 240
    :cond_1
    invoke-interface {v9, v8}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v10

    invoke-interface {v10}, Lorg/w3c/dom/Node;->getNodeName()Ljava/lang/String;

    move-result-object v10

    const-string v11, "actions"

    invoke-virtual {v10, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_2

    .line 241
    invoke-interface {v9, v8}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v10

    invoke-interface {v10}, Lorg/w3c/dom/Node;->getChildNodes()Lorg/w3c/dom/NodeList;

    move-result-object v10

    invoke-direct {p0, v10}, Lcom/sec/internal/ims/ss/UtXmlParse;->getForwardData(Lorg/w3c/dom/NodeList;)Lcom/sec/internal/ims/ss/ForwardTo;

    move-result-object v10

    iput-object v10, v7, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    .line 236
    .end local v9    # "child":Lorg/w3c/dom/NodeList;
    :cond_2
    :goto_2
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 244
    .end local v8    # "j":I
    :cond_3
    iget-object v8, v7, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget v8, v8, Lcom/sec/internal/ims/ss/Condition;->condition:I

    const/4 v9, -0x1

    if-ne v8, v9, :cond_4

    .line 245
    new-instance v8, Lcom/sec/internal/ims/ss/Condition;

    invoke-direct {v8}, Lcom/sec/internal/ims/ss/Condition;-><init>()V

    iput-object v8, v7, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    .line 246
    iget-object v8, v7, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iput v4, v8, Lcom/sec/internal/ims/ss/Condition;->condition:I

    .line 247
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 248
    .local v8, "media":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/ss/MEDIA;>;"
    sget-object v9, Lcom/sec/internal/ims/ss/MEDIA;->ALL:Lcom/sec/internal/ims/ss/MEDIA;

    invoke-interface {v8, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 249
    iget-object v9, v7, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iput-object v8, v9, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    .line 251
    .end local v8    # "media":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/ss/MEDIA;>;"
    :cond_4
    iget-object v8, v1, Lcom/sec/internal/ims/ss/CallForwardingData;->rules:Ljava/util/List;

    invoke-interface {v8, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Lorg/xml/sax/SAXException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 226
    .end local v6    # "ruleid":Ljava/lang/String;
    .end local v7    # "rules":Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    :cond_5
    :goto_3
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    .line 259
    .end local v2    # "document":Lorg/w3c/dom/Document;
    .end local v3    # "nodes":Lorg/w3c/dom/NodeList;
    .end local v5    # "i":I
    :catch_0
    move-exception v2

    .line 260
    .local v2, "e":Ljava/io/IOException;
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_5

    .line 257
    .end local v2    # "e":Ljava/io/IOException;
    :catch_1
    move-exception v2

    .line 258
    .local v2, "e":Lorg/xml/sax/SAXException;
    invoke-virtual {v2}, Lorg/xml/sax/SAXException;->printStackTrace()V

    .end local v2    # "e":Lorg/xml/sax/SAXException;
    goto :goto_4

    .line 255
    :catch_2
    move-exception v2

    .line 256
    .local v2, "e":Ljava/io/UnsupportedEncodingException;
    invoke-virtual {v2}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    .line 261
    .end local v2    # "e":Ljava/io/UnsupportedEncodingException;
    :cond_6
    :goto_4
    nop

    .line 263
    :goto_5
    return-object v1
.end method

.method public parseCallWaitingOrClip(Ljava/lang/String;)Z
    .locals 4
    .param p1, "xml"    # Ljava/lang/String;

    .line 73
    const/4 v0, 0x0

    .line 74
    .local v0, "inputStream":Ljava/io/InputStream;
    const/4 v1, 0x0

    .line 76
    .local v1, "activation":Z
    :try_start_0
    new-instance v2, Ljava/io/ByteArrayInputStream;

    const-string/jumbo v3, "utf-8"

    invoke-virtual {p1, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    move-object v0, v2

    .line 77
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtXmlParse;->mDocumenetbuilder:Ljavax/xml/parsers/DocumentBuilder;

    invoke-virtual {v2, v0}, Ljavax/xml/parsers/DocumentBuilder;->parse(Ljava/io/InputStream;)Lorg/w3c/dom/Document;

    move-result-object v2

    .line 78
    .local v2, "document":Lorg/w3c/dom/Document;
    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtXmlParse;->mRootActiviationPath:Ljavax/xml/xpath/XPathExpression;

    invoke-static {v3, v2}, Lcom/sec/internal/ims/ss/UtXmlParse;->extractBoolean(Ljavax/xml/xpath/XPathExpression;Lorg/w3c/dom/Document;)Z

    move-result v3
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Lorg/xml/sax/SAXException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move v1, v3

    .end local v2    # "document":Lorg/w3c/dom/Document;
    goto :goto_0

    .line 83
    :catch_0
    move-exception v2

    .line 84
    .local v2, "e":Ljava/io/IOException;
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_1

    .line 81
    .end local v2    # "e":Ljava/io/IOException;
    :catch_1
    move-exception v2

    .line 82
    .local v2, "e":Lorg/xml/sax/SAXException;
    invoke-virtual {v2}, Lorg/xml/sax/SAXException;->printStackTrace()V

    .end local v2    # "e":Lorg/xml/sax/SAXException;
    goto :goto_0

    .line 79
    :catch_2
    move-exception v2

    .line 80
    .local v2, "e":Ljava/io/UnsupportedEncodingException;
    invoke-virtual {v2}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    .line 85
    .end local v2    # "e":Ljava/io/UnsupportedEncodingException;
    :goto_0
    nop

    .line 86
    :goto_1
    return v1
.end method

.method public parseClir(Ljava/lang/String;)I
    .locals 6
    .param p1, "xml"    # Ljava/lang/String;

    .line 161
    const/4 v0, 0x0

    .line 163
    .local v0, "inputStream":Ljava/io/InputStream;
    const/4 v1, 0x2

    :try_start_0
    new-instance v2, Ljava/io/ByteArrayInputStream;

    const-string/jumbo v3, "utf-8"

    invoke-virtual {p1, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    move-object v0, v2

    .line 164
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtXmlParse;->mDocumenetbuilder:Ljavax/xml/parsers/DocumentBuilder;

    invoke-virtual {v2, v0}, Ljavax/xml/parsers/DocumentBuilder;->parse(Ljava/io/InputStream;)Lorg/w3c/dom/Document;

    move-result-object v2

    .line 165
    .local v2, "document":Lorg/w3c/dom/Document;
    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtXmlParse;->mRootActiviationPath:Ljavax/xml/xpath/XPathExpression;

    invoke-static {v3, v2}, Lcom/sec/internal/ims/ss/UtXmlParse;->extractBoolean(Ljavax/xml/xpath/XPathExpression;Lorg/w3c/dom/Document;)Z

    move-result v3

    .line 166
    .local v3, "active":Z
    if-nez v3, :cond_0

    .line 167
    const/4 v1, 0x0

    return v1

    .line 169
    :cond_0
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtXmlParse;->mDefaultBehavior:Ljavax/xml/xpath/XPathExpression;

    invoke-static {v4, v2}, Lcom/sec/internal/ims/ss/UtXmlParse;->extractString(Ljavax/xml/xpath/XPathExpression;Lorg/w3c/dom/Document;)Ljava/lang/String;

    move-result-object v4

    .line 170
    .local v4, "extractStr":Ljava/lang/String;
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 171
    return v1

    .line 174
    :cond_1
    const-string/jumbo v5, "presentation-restricted"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 175
    const/4 v1, 0x1

    return v1

    .line 176
    :cond_2
    const-string/jumbo v5, "presentation-not-restricted"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Lorg/xml/sax/SAXException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v5, :cond_3

    .line 177
    return v1

    .line 176
    .end local v2    # "document":Lorg/w3c/dom/Document;
    .end local v3    # "active":Z
    .end local v4    # "extractStr":Ljava/lang/String;
    :cond_3
    goto :goto_0

    .line 183
    :catch_0
    move-exception v2

    .line 184
    .local v2, "e":Ljava/io/IOException;
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_1

    .line 181
    .end local v2    # "e":Ljava/io/IOException;
    :catch_1
    move-exception v2

    .line 182
    .local v2, "e":Lorg/xml/sax/SAXException;
    invoke-virtual {v2}, Lorg/xml/sax/SAXException;->printStackTrace()V

    .end local v2    # "e":Lorg/xml/sax/SAXException;
    goto :goto_0

    .line 179
    :catch_2
    move-exception v2

    .line 180
    .local v2, "e":Ljava/io/UnsupportedEncodingException;
    invoke-virtual {v2}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    .line 185
    .end local v2    # "e":Ljava/io/UnsupportedEncodingException;
    :goto_0
    nop

    .line 186
    :goto_1
    return v1
.end method

.method public parseError(Ljava/lang/String;)Ljava/lang/String;
    .locals 8
    .param p1, "xml"    # Ljava/lang/String;

    .line 267
    const-string/jumbo v0, "phrase"

    const/4 v1, 0x0

    .line 268
    .local v1, "inputStream":Ljava/io/InputStream;
    const/4 v2, 0x0

    .line 270
    .local v2, "errorMsg":Ljava/lang/String;
    :try_start_0
    new-instance v3, Ljava/io/ByteArrayInputStream;

    const-string/jumbo v4, "utf-8"

    invoke-virtual {p1, v4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    move-object v1, v3

    .line 271
    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtXmlParse;->mDocumenetbuilder:Ljavax/xml/parsers/DocumentBuilder;

    invoke-virtual {v3, v1}, Ljavax/xml/parsers/DocumentBuilder;->parse(Ljava/io/InputStream;)Lorg/w3c/dom/Document;

    move-result-object v3

    .line 272
    .local v3, "document":Lorg/w3c/dom/Document;
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtXmlParse;->mErrorPath:Ljavax/xml/xpath/XPathExpression;

    invoke-static {v4, v3}, Lcom/sec/internal/ims/ss/UtXmlParse;->extractNodeList(Ljavax/xml/xpath/XPathExpression;Lorg/w3c/dom/Document;)Lorg/w3c/dom/NodeList;

    move-result-object v4

    .line 273
    .local v4, "nodes":Lorg/w3c/dom/NodeList;
    if-eqz v4, :cond_2

    .line 274
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_0
    invoke-interface {v4}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v6

    if-ge v5, v6, :cond_2

    .line 275
    invoke-interface {v4, v5}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v6

    invoke-interface {v6}, Lorg/w3c/dom/Node;->getNodeName()Ljava/lang/String;

    move-result-object v6

    .line 276
    .local v6, "name":Ljava/lang/String;
    const-string v7, "constraint-failure"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_0

    .line 277
    goto :goto_1

    .line 279
    :cond_0
    invoke-interface {v4, v5}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v7

    invoke-interface {v7}, Lorg/w3c/dom/Node;->getAttributes()Lorg/w3c/dom/NamedNodeMap;

    move-result-object v7

    invoke-interface {v7, v0}, Lorg/w3c/dom/NamedNodeMap;->getNamedItem(Ljava/lang/String;)Lorg/w3c/dom/Node;

    move-result-object v7

    if-eqz v7, :cond_1

    .line 280
    invoke-interface {v4, v5}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v7

    invoke-interface {v7}, Lorg/w3c/dom/Node;->getAttributes()Lorg/w3c/dom/NamedNodeMap;

    move-result-object v7

    invoke-interface {v7, v0}, Lorg/w3c/dom/NamedNodeMap;->getNamedItem(Ljava/lang/String;)Lorg/w3c/dom/Node;

    move-result-object v7

    invoke-interface {v7}, Lorg/w3c/dom/Node;->getTextContent()Ljava/lang/String;

    move-result-object v7
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Lorg/xml/sax/SAXException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v2, v7

    .line 274
    .end local v6    # "name":Ljava/lang/String;
    :cond_1
    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 288
    .end local v3    # "document":Lorg/w3c/dom/Document;
    .end local v4    # "nodes":Lorg/w3c/dom/NodeList;
    .end local v5    # "i":I
    :catch_0
    move-exception v0

    .line 289
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_3

    .line 286
    .end local v0    # "e":Ljava/io/IOException;
    :catch_1
    move-exception v0

    .line 287
    .local v0, "e":Lorg/xml/sax/SAXException;
    invoke-virtual {v0}, Lorg/xml/sax/SAXException;->printStackTrace()V

    .end local v0    # "e":Lorg/xml/sax/SAXException;
    goto :goto_2

    .line 284
    :catch_2
    move-exception v0

    .line 285
    .local v0, "e":Ljava/io/UnsupportedEncodingException;
    invoke-virtual {v0}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    .line 290
    .end local v0    # "e":Ljava/io/UnsupportedEncodingException;
    :cond_2
    :goto_2
    nop

    .line 291
    :goto_3
    return-object v2
.end method
