.class public Lcom/sec/internal/ims/gls/GlsXmlParser;
.super Ljava/lang/Object;
.source "GlsXmlParser.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private mDatePath:Ljavax/xml/xpath/XPathExpression;

.field private mDocumentBuilder:Ljavax/xml/parsers/DocumentBuilder;

.field private mEntityPath:Ljavax/xml/xpath/XPathExpression;

.field private mIdPath:Ljavax/xml/xpath/XPathExpression;

.field private mLabelPath:Ljavax/xml/xpath/XPathExpression;

.field private mLocationPath:Ljavax/xml/xpath/XPathExpression;

.field private mPointLocationPath:Ljavax/xml/xpath/XPathExpression;

.field private mRadiusPath:Ljavax/xml/xpath/XPathExpression;

.field private mValidityDatePath:Ljavax/xml/xpath/XPathExpression;

.field private mValidityTimezonePath:Ljavax/xml/xpath/XPathExpression;

.field private mXpath:Ljavax/xml/xpath/XPath;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 31
    const-class v0, Lcom/sec/internal/ims/gls/GlsXmlParser;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/gls/GlsXmlParser;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    invoke-static {}, Ljavax/xml/parsers/DocumentBuilderFactory;->newInstance()Ljavax/xml/parsers/DocumentBuilderFactory;

    move-result-object v0

    .line 47
    .local v0, "dbFactory":Ljavax/xml/parsers/DocumentBuilderFactory;
    :try_start_0
    invoke-virtual {v0}, Ljavax/xml/parsers/DocumentBuilderFactory;->newDocumentBuilder()Ljavax/xml/parsers/DocumentBuilder;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/gls/GlsXmlParser;->mDocumentBuilder:Ljavax/xml/parsers/DocumentBuilder;
    :try_end_0
    .catch Ljavax/xml/parsers/ParserConfigurationException; {:try_start_0 .. :try_end_0} :catch_0

    .line 51
    goto :goto_0

    .line 48
    :catch_0
    move-exception v1

    .line 50
    .local v1, "e":Ljavax/xml/parsers/ParserConfigurationException;
    invoke-virtual {v1}, Ljavax/xml/parsers/ParserConfigurationException;->printStackTrace()V

    .line 53
    .end local v1    # "e":Ljavax/xml/parsers/ParserConfigurationException;
    :goto_0
    invoke-static {}, Ljavax/xml/xpath/XPathFactory;->newInstance()Ljavax/xml/xpath/XPathFactory;

    move-result-object v1

    .line 54
    .local v1, "xPathFactory":Ljavax/xml/xpath/XPathFactory;
    invoke-virtual {v1}, Ljavax/xml/xpath/XPathFactory;->newXPath()Ljavax/xml/xpath/XPath;

    move-result-object v2

    iput-object v2, p0, Lcom/sec/internal/ims/gls/GlsXmlParser;->mXpath:Ljavax/xml/xpath/XPath;

    .line 56
    const-string/jumbo v2, "rcsenvelope/@entity"

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/gls/GlsXmlParser;->createXpathLazy(Ljava/lang/String;)Ljavax/xml/xpath/XPathExpression;

    move-result-object v2

    iput-object v2, p0, Lcom/sec/internal/ims/gls/GlsXmlParser;->mEntityPath:Ljavax/xml/xpath/XPathExpression;

    .line 57
    const-string/jumbo v2, "rcsenvelope/rcspushlocation/@id"

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/gls/GlsXmlParser;->createXpathLazy(Ljava/lang/String;)Ljavax/xml/xpath/XPathExpression;

    move-result-object v2

    iput-object v2, p0, Lcom/sec/internal/ims/gls/GlsXmlParser;->mIdPath:Ljavax/xml/xpath/XPathExpression;

    .line 58
    const-string/jumbo v2, "rcsenvelope/rcspushlocation/@label"

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/gls/GlsXmlParser;->createXpathLazy(Ljava/lang/String;)Ljavax/xml/xpath/XPathExpression;

    move-result-object v2

    iput-object v2, p0, Lcom/sec/internal/ims/gls/GlsXmlParser;->mLabelPath:Ljavax/xml/xpath/XPathExpression;

    .line 59
    const-string/jumbo v2, "rcsenvelope/rcspushlocation/geopriv/location-info/Circle/pos"

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/gls/GlsXmlParser;->createXpathLazy(Ljava/lang/String;)Ljavax/xml/xpath/XPathExpression;

    move-result-object v2

    iput-object v2, p0, Lcom/sec/internal/ims/gls/GlsXmlParser;->mLocationPath:Ljavax/xml/xpath/XPathExpression;

    .line 61
    const-string/jumbo v2, "rcsenvelope/rcspushlocation/geopriv/location-info/Circle/radius"

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/gls/GlsXmlParser;->createXpathLazy(Ljava/lang/String;)Ljavax/xml/xpath/XPathExpression;

    move-result-object v2

    iput-object v2, p0, Lcom/sec/internal/ims/gls/GlsXmlParser;->mRadiusPath:Ljavax/xml/xpath/XPathExpression;

    .line 63
    const-string/jumbo v2, "rcsenvelope/rcspushlocation/geopriv/location-info/Point/pos"

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/gls/GlsXmlParser;->createXpathLazy(Ljava/lang/String;)Ljavax/xml/xpath/XPathExpression;

    move-result-object v2

    iput-object v2, p0, Lcom/sec/internal/ims/gls/GlsXmlParser;->mPointLocationPath:Ljavax/xml/xpath/XPathExpression;

    .line 65
    const-string/jumbo v2, "rcsenvelope/rcspushlocation/timestamp"

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/gls/GlsXmlParser;->createXpathLazy(Ljava/lang/String;)Ljavax/xml/xpath/XPathExpression;

    move-result-object v2

    iput-object v2, p0, Lcom/sec/internal/ims/gls/GlsXmlParser;->mDatePath:Ljavax/xml/xpath/XPathExpression;

    .line 66
    const-string/jumbo v2, "rcsenvelope/rcspushlocation/time-offset/@until"

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/gls/GlsXmlParser;->createXpathLazy(Ljava/lang/String;)Ljavax/xml/xpath/XPathExpression;

    move-result-object v2

    iput-object v2, p0, Lcom/sec/internal/ims/gls/GlsXmlParser;->mValidityDatePath:Ljavax/xml/xpath/XPathExpression;

    .line 67
    const-string/jumbo v2, "rcsenvelope/rcspushlocation/time-offset"

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/gls/GlsXmlParser;->createXpathLazy(Ljava/lang/String;)Ljavax/xml/xpath/XPathExpression;

    move-result-object v2

    iput-object v2, p0, Lcom/sec/internal/ims/gls/GlsXmlParser;->mValidityTimezonePath:Ljavax/xml/xpath/XPathExpression;

    .line 68
    return-void
.end method

.method private createXpathLazy(Ljava/lang/String;)Ljavax/xml/xpath/XPathExpression;
    .locals 2
    .param p1, "xpath"    # Ljava/lang/String;

    .line 189
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/gls/GlsXmlParser;->mXpath:Ljavax/xml/xpath/XPath;

    invoke-interface {v0, p1}, Ljavax/xml/xpath/XPath;->compile(Ljava/lang/String;)Ljavax/xml/xpath/XPathExpression;

    move-result-object v0
    :try_end_0
    .catch Ljavax/xml/xpath/XPathExpressionException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 190
    :catch_0
    move-exception v0

    .line 191
    .local v0, "e":Ljavax/xml/xpath/XPathExpressionException;
    new-instance v1, Ljava/lang/Error;

    invoke-direct {v1, v0}, Ljava/lang/Error;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method private static extractString(Ljavax/xml/xpath/XPathExpression;Lorg/w3c/dom/Document;)Ljava/lang/String;
    .locals 2
    .param p0, "expressionLazy"    # Ljavax/xml/xpath/XPathExpression;
    .param p1, "context"    # Lorg/w3c/dom/Document;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/xpath/XPathExpressionException;
        }
    .end annotation

    .line 198
    sget-object v0, Ljavax/xml/xpath/XPathConstants;->NODE:Ljavax/xml/namespace/QName;

    invoke-interface {p0, p1, v0}, Ljavax/xml/xpath/XPathExpression;->evaluate(Ljava/lang/Object;Ljavax/xml/namespace/QName;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/w3c/dom/Node;

    .line 200
    .local v0, "node":Lorg/w3c/dom/Node;
    if-eqz v0, :cond_0

    .line 201
    invoke-interface {v0}, Lorg/w3c/dom/Node;->getTextContent()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 204
    :cond_0
    const/4 v1, 0x0

    return-object v1
.end method

.method private static verifyNotEmpty(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p0, "toCheck"    # Ljava/lang/String;
    .param p1, "fieldName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 208
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 211
    return-void

    .line 209
    :cond_0
    new-instance v0, Ljava/lang/Exception;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " is empty!"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public getGeolocString(Ljava/lang/String;)Ljava/lang/String;
    .locals 8
    .param p1, "xml"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 168
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/gls/GlsXmlParser;->parse(Ljava/lang/String;)Lcom/sec/internal/ims/gls/GlsData;

    move-result-object v0

    .line 169
    .local v0, "data":Lcom/sec/internal/ims/gls/GlsData;
    invoke-virtual {v0}, Lcom/sec/internal/ims/gls/GlsData;->getValidityDate()Lcom/sec/internal/ims/gls/GlsValidityTime;

    move-result-object v1

    .line 170
    .local v1, "validityDate":Lcom/sec/internal/ims/gls/GlsValidityTime;
    invoke-virtual {v0}, Lcom/sec/internal/ims/gls/GlsData;->getLocation()Landroid/location/Location;

    move-result-object v2

    .line 171
    .local v2, "location":Landroid/location/Location;
    invoke-virtual {v0}, Lcom/sec/internal/ims/gls/GlsData;->getLabel()Ljava/lang/String;

    move-result-object v3

    .line 172
    .local v3, "label":Ljava/lang/String;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 173
    .local v4, "sb":Ljava/lang/StringBuilder;
    invoke-virtual {v2}, Landroid/location/Location;->getLatitude()D

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    .line 174
    const-string v5, "-"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 175
    invoke-virtual {v2}, Landroid/location/Location;->getLongitude()D

    move-result-wide v6

    invoke-virtual {v4, v6, v7}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    .line 176
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 177
    invoke-virtual {v2}, Landroid/location/Location;->getAccuracy()F

    move-result v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 178
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 179
    invoke-virtual {v1}, Lcom/sec/internal/ims/gls/GlsValidityTime;->getValidityDate()Ljava/util/Date;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/Date;->getTime()J

    move-result-wide v6

    invoke-virtual {v4, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 180
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 181
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 183
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    return-object v5
.end method

.method public parse(Ljava/lang/String;)Lcom/sec/internal/ims/gls/GlsData;
    .locals 30
    .param p1, "xml"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v1, p0

    .line 73
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayInputStream;

    const-string/jumbo v2, "utf-8"

    move-object/from16 v3, p1

    invoke-virtual {v3, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    move-object v2, v0

    .line 74
    .local v2, "inputStream":Ljava/io/InputStream;
    iget-object v0, v1, Lcom/sec/internal/ims/gls/GlsXmlParser;->mDocumentBuilder:Ljavax/xml/parsers/DocumentBuilder;

    invoke-virtual {v0, v2}, Ljavax/xml/parsers/DocumentBuilder;->parse(Ljava/io/InputStream;)Lorg/w3c/dom/Document;

    move-result-object v0

    move-object v4, v0

    .line 77
    .local v4, "document":Lorg/w3c/dom/Document;
    iget-object v0, v1, Lcom/sec/internal/ims/gls/GlsXmlParser;->mEntityPath:Ljavax/xml/xpath/XPathExpression;

    invoke-static {v0, v4}, Lcom/sec/internal/ims/gls/GlsXmlParser;->extractString(Ljavax/xml/xpath/XPathExpression;Lorg/w3c/dom/Document;)Ljava/lang/String;

    move-result-object v0

    move-object v5, v0

    .line 78
    .local v5, "entityStr":Ljava/lang/String;
    const-string v0, "entity"

    invoke-static {v5, v0}, Lcom/sec/internal/ims/gls/GlsXmlParser;->verifyNotEmpty(Ljava/lang/String;Ljava/lang/String;)V

    .line 80
    invoke-static {v5}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v8

    .line 83
    .local v8, "uri":Lcom/sec/ims/util/ImsUri;
    iget-object v0, v1, Lcom/sec/internal/ims/gls/GlsXmlParser;->mIdPath:Ljavax/xml/xpath/XPathExpression;

    invoke-static {v0, v4}, Lcom/sec/internal/ims/gls/GlsXmlParser;->extractString(Ljavax/xml/xpath/XPathExpression;Lorg/w3c/dom/Document;)Ljava/lang/String;

    move-result-object v0

    move-object v14, v0

    .line 84
    .local v14, "id":Ljava/lang/String;
    const-string v0, "id"

    invoke-static {v14, v0}, Lcom/sec/internal/ims/gls/GlsXmlParser;->verifyNotEmpty(Ljava/lang/String;Ljava/lang/String;)V

    .line 87
    iget-object v0, v1, Lcom/sec/internal/ims/gls/GlsXmlParser;->mLabelPath:Ljavax/xml/xpath/XPathExpression;

    invoke-static {v0, v4}, Lcom/sec/internal/ims/gls/GlsXmlParser;->extractString(Ljavax/xml/xpath/XPathExpression;Lorg/w3c/dom/Document;)Ljava/lang/String;

    move-result-object v0

    move-object v15, v0

    .line 90
    .local v15, "label":Ljava/lang/String;
    if-eqz v15, :cond_0

    sget-object v0, Lcom/sec/internal/ims/gls/LocationType;->OTHER_LOCATION:Lcom/sec/internal/ims/gls/LocationType;

    move-object v10, v0

    goto :goto_0

    .line 91
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/gls/LocationType;->OWN_LOCATION:Lcom/sec/internal/ims/gls/LocationType;

    move-object v10, v0

    :goto_0
    nop

    .line 93
    .local v10, "locationType":Lcom/sec/internal/ims/gls/LocationType;
    const-wide/16 v6, 0x0

    .line 94
    .local v6, "radius":D
    iget-object v0, v1, Lcom/sec/internal/ims/gls/GlsXmlParser;->mPointLocationPath:Ljavax/xml/xpath/XPathExpression;

    invoke-static {v0, v4}, Lcom/sec/internal/ims/gls/GlsXmlParser;->extractString(Ljavax/xml/xpath/XPathExpression;Lorg/w3c/dom/Document;)Ljava/lang/String;

    move-result-object v0

    move-object v13, v0

    .line 95
    .local v13, "fullPointLocation":Ljava/lang/String;
    iget-object v0, v1, Lcom/sec/internal/ims/gls/GlsXmlParser;->mLocationPath:Ljavax/xml/xpath/XPathExpression;

    invoke-static {v0, v4}, Lcom/sec/internal/ims/gls/GlsXmlParser;->extractString(Ljavax/xml/xpath/XPathExpression;Lorg/w3c/dom/Document;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_6
    .catch Lorg/xml/sax/SAXException; {:try_start_0 .. :try_end_0} :catch_5
    .catch Ljavax/xml/xpath/XPathExpressionException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/net/URISyntaxException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    move-object v12, v0

    .line 96
    .local v12, "fullLocation":Ljava/lang/String;
    const/4 v0, 0x0

    .line 97
    .local v0, "fullLocationParts":[Ljava/lang/String;
    const-string v9, " "

    if-eqz v13, :cond_1

    :try_start_1
    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_1

    .line 99
    sget-object v11, Lcom/sec/internal/ims/gls/GlsXmlParser;->LOG_TAG:Ljava/lang/String;

    move-object/from16 v16, v0

    .end local v0    # "fullLocationParts":[Ljava/lang/String;
    .local v16, "fullLocationParts":[Ljava/lang/String;
    const-string v0, "Point type location"

    invoke-static {v11, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    invoke-virtual {v13, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    move-object v9, v0

    .end local v16    # "fullLocationParts":[Ljava/lang/String;
    .restart local v0    # "fullLocationParts":[Ljava/lang/String;
    goto :goto_1

    .line 97
    :cond_1
    move-object/from16 v16, v0

    .line 101
    .end local v0    # "fullLocationParts":[Ljava/lang/String;
    .restart local v16    # "fullLocationParts":[Ljava/lang/String;
    if-eqz v12, :cond_2

    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 103
    sget-object v0, Lcom/sec/internal/ims/gls/GlsXmlParser;->LOG_TAG:Ljava/lang/String;

    const-string v11, "Circle type location"

    invoke-static {v0, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    invoke-virtual {v12, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 107
    .end local v16    # "fullLocationParts":[Ljava/lang/String;
    .restart local v0    # "fullLocationParts":[Ljava/lang/String;
    iget-object v9, v1, Lcom/sec/internal/ims/gls/GlsXmlParser;->mRadiusPath:Ljavax/xml/xpath/XPathExpression;

    invoke-static {v9, v4}, Lcom/sec/internal/ims/gls/GlsXmlParser;->extractString(Ljavax/xml/xpath/XPathExpression;Lorg/w3c/dom/Document;)Ljava/lang/String;

    move-result-object v9

    .line 108
    .local v9, "radiusStr":Ljava/lang/String;
    const-string/jumbo v11, "radiusStr"

    invoke-static {v9, v11}, Lcom/sec/internal/ims/gls/GlsXmlParser;->verifyNotEmpty(Ljava/lang/String;Ljava/lang/String;)V

    .line 109
    invoke-static {v9}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v16

    move-wide/from16 v6, v16

    .line 110
    .end local v9    # "radiusStr":Ljava/lang/String;
    move-object v9, v0

    goto :goto_1

    .line 111
    .end local v0    # "fullLocationParts":[Ljava/lang/String;
    .restart local v16    # "fullLocationParts":[Ljava/lang/String;
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/gls/GlsXmlParser;->LOG_TAG:Ljava/lang/String;

    const-string v9, "Other type location, error!"

    invoke-static {v0, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-object/from16 v9, v16

    .line 114
    .end local v16    # "fullLocationParts":[Ljava/lang/String;
    .local v9, "fullLocationParts":[Ljava/lang/String;
    :goto_1
    if-eqz v9, :cond_4

    array-length v0, v9

    const/4 v11, 0x2

    if-ne v0, v11, :cond_4

    .line 118
    const/4 v0, 0x0

    aget-object v0, v9, v0

    invoke-static {v0}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v16

    move-wide/from16 v18, v16

    .line 119
    .local v18, "lat":D
    const/4 v0, 0x1

    aget-object v0, v9, v0

    invoke-static {v0}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v16

    move-wide/from16 v20, v16

    .line 121
    .local v20, "lon":D
    new-instance v0, Landroid/location/Location;

    const-string/jumbo v11, "passive"

    invoke-direct {v0, v11}, Landroid/location/Location;-><init>(Ljava/lang/String;)V

    move-object v11, v0

    .line 123
    .local v11, "location":Landroid/location/Location;
    move-object/from16 v16, v2

    move-wide/from16 v2, v18

    .end local v18    # "lat":D
    .local v2, "lat":D
    .local v16, "inputStream":Ljava/io/InputStream;
    invoke-virtual {v11, v2, v3}, Landroid/location/Location;->setLatitude(D)V

    .line 124
    move-wide/from16 v17, v2

    move-wide/from16 v2, v20

    .end local v20    # "lon":D
    .local v2, "lon":D
    .local v17, "lat":D
    invoke-virtual {v11, v2, v3}, Landroid/location/Location;->setLongitude(D)V

    .line 125
    double-to-float v0, v6

    invoke-virtual {v11, v0}, Landroid/location/Location;->setAccuracy(F)V

    .line 128
    iget-object v0, v1, Lcom/sec/internal/ims/gls/GlsXmlParser;->mDatePath:Ljavax/xml/xpath/XPathExpression;

    invoke-static {v0, v4}, Lcom/sec/internal/ims/gls/GlsXmlParser;->extractString(Ljavax/xml/xpath/XPathExpression;Lorg/w3c/dom/Document;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v19, v0

    .line 129
    .local v19, "dateString":Ljava/lang/String;
    const-string v0, "dateString"

    move-wide/from16 v20, v2

    move-object/from16 v2, v19

    .end local v19    # "dateString":Ljava/lang/String;
    .local v2, "dateString":Ljava/lang/String;
    .restart local v20    # "lon":D
    invoke-static {v2, v0}, Lcom/sec/internal/ims/gls/GlsXmlParser;->verifyNotEmpty(Ljava/lang/String;Ljava/lang/String;)V

    .line 130
    invoke-static {v2}, Lcom/sec/internal/ims/util/Iso8601;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v0

    move-object v3, v11

    .end local v11    # "location":Landroid/location/Location;
    .local v3, "location":Landroid/location/Location;
    move-object v11, v0

    .line 134
    .local v11, "date":Ljava/util/Date;
    iget-object v0, v1, Lcom/sec/internal/ims/gls/GlsXmlParser;->mValidityDatePath:Ljavax/xml/xpath/XPathExpression;

    invoke-static {v0, v4}, Lcom/sec/internal/ims/gls/GlsXmlParser;->extractString(Ljavax/xml/xpath/XPathExpression;Lorg/w3c/dom/Document;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v19, v0

    .line 135
    .local v19, "validityDateString":Ljava/lang/String;
    iget-object v0, v1, Lcom/sec/internal/ims/gls/GlsXmlParser;->mValidityTimezonePath:Ljavax/xml/xpath/XPathExpression;

    invoke-static {v0, v4}, Lcom/sec/internal/ims/gls/GlsXmlParser;->extractString(Ljavax/xml/xpath/XPathExpression;Lorg/w3c/dom/Document;)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_6
    .catch Lorg/xml/sax/SAXException; {:try_start_1 .. :try_end_1} :catch_5
    .catch Ljavax/xml/xpath/XPathExpressionException; {:try_start_1 .. :try_end_1} :catch_4
    .catch Ljava/net/URISyntaxException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/text/ParseException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    move-object/from16 v22, v0

    .line 136
    .local v22, "validityTimezoneString":Ljava/lang/String;
    const/16 v23, 0x0

    .line 137
    .local v23, "valDate":Ljava/util/Date;
    const/16 v24, 0x0

    .line 138
    .local v24, "timezone":I
    if-nez v19, :cond_3

    .line 139
    const/4 v0, 0x0

    move-object/from16 v1, v23

    move-object/from16 v23, v2

    .local v0, "validityDate":Lcom/sec/internal/ims/gls/GlsValidityTime;
    goto :goto_3

    .line 142
    .end local v0    # "validityDate":Lcom/sec/internal/ims/gls/GlsValidityTime;
    :cond_3
    :try_start_2
    invoke-static/range {v19 .. v19}, Lcom/sec/internal/ims/util/Iso8601;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v0

    move-object/from16 v23, v0

    .line 143
    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_2
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_6
    .catch Lorg/xml/sax/SAXException; {:try_start_2 .. :try_end_2} :catch_5
    .catch Ljavax/xml/xpath/XPathExpressionException; {:try_start_2 .. :try_end_2} :catch_4
    .catch Ljava/net/URISyntaxException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/text/ParseException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    move/from16 v24, v0

    .line 146
    move-object/from16 v0, v23

    move/from16 v1, v24

    goto :goto_2

    .line 144
    :catch_0
    move-exception v0

    .line 145
    .local v0, "ex":Ljava/lang/NumberFormatException;
    :try_start_3
    invoke-virtual {v0}, Ljava/lang/NumberFormatException;->printStackTrace()V

    move-object/from16 v0, v23

    move/from16 v1, v24

    .line 147
    .end local v23    # "valDate":Ljava/util/Date;
    .end local v24    # "timezone":I
    .local v0, "valDate":Ljava/util/Date;
    .local v1, "timezone":I
    :goto_2
    move-object/from16 v23, v2

    .end local v2    # "dateString":Ljava/lang/String;
    .local v23, "dateString":Ljava/lang/String;
    new-instance v2, Lcom/sec/internal/ims/gls/GlsValidityTime;

    invoke-direct {v2, v0, v1}, Lcom/sec/internal/ims/gls/GlsValidityTime;-><init>(Ljava/util/Date;I)V

    move/from16 v24, v1

    move-object v1, v0

    move-object v0, v2

    .line 150
    .local v0, "validityDate":Lcom/sec/internal/ims/gls/GlsValidityTime;
    .local v1, "valDate":Ljava/util/Date;
    .restart local v24    # "timezone":I
    :goto_3
    new-instance v2, Lcom/sec/internal/ims/gls/GlsData;

    move-wide/from16 v25, v6

    .end local v6    # "radius":D
    .local v25, "radius":D
    move-object v6, v2

    move-object v7, v14

    move-object/from16 v27, v9

    .end local v9    # "fullLocationParts":[Ljava/lang/String;
    .local v27, "fullLocationParts":[Ljava/lang/String;
    move-object v9, v3

    move-object/from16 v28, v1

    move-object v1, v12

    .end local v12    # "fullLocation":Ljava/lang/String;
    .local v1, "fullLocation":Ljava/lang/String;
    .local v28, "valDate":Ljava/util/Date;
    move-object v12, v15

    move-object/from16 v29, v13

    .end local v13    # "fullPointLocation":Ljava/lang/String;
    .local v29, "fullPointLocation":Ljava/lang/String;
    move-object v13, v0

    invoke-direct/range {v6 .. v13}, Lcom/sec/internal/ims/gls/GlsData;-><init>(Ljava/lang/String;Lcom/sec/ims/util/ImsUri;Landroid/location/Location;Lcom/sec/internal/ims/gls/LocationType;Ljava/util/Date;Ljava/lang/String;Lcom/sec/internal/ims/gls/GlsValidityTime;)V

    return-object v2

    .line 114
    .end local v0    # "validityDate":Lcom/sec/internal/ims/gls/GlsValidityTime;
    .end local v1    # "fullLocation":Ljava/lang/String;
    .end local v3    # "location":Landroid/location/Location;
    .end local v11    # "date":Ljava/util/Date;
    .end local v16    # "inputStream":Ljava/io/InputStream;
    .end local v17    # "lat":D
    .end local v19    # "validityDateString":Ljava/lang/String;
    .end local v20    # "lon":D
    .end local v22    # "validityTimezoneString":Ljava/lang/String;
    .end local v23    # "dateString":Ljava/lang/String;
    .end local v24    # "timezone":I
    .end local v25    # "radius":D
    .end local v27    # "fullLocationParts":[Ljava/lang/String;
    .end local v28    # "valDate":Ljava/util/Date;
    .end local v29    # "fullPointLocation":Ljava/lang/String;
    .local v2, "inputStream":Ljava/io/InputStream;
    .restart local v6    # "radius":D
    .restart local v9    # "fullLocationParts":[Ljava/lang/String;
    .restart local v12    # "fullLocation":Ljava/lang/String;
    .restart local v13    # "fullPointLocation":Ljava/lang/String;
    :cond_4
    move-object/from16 v16, v2

    move-wide/from16 v25, v6

    move-object/from16 v27, v9

    move-object v1, v12

    move-object/from16 v29, v13

    .line 115
    .end local v2    # "inputStream":Ljava/io/InputStream;
    .end local v6    # "radius":D
    .end local v9    # "fullLocationParts":[Ljava/lang/String;
    .end local v12    # "fullLocation":Ljava/lang/String;
    .end local v13    # "fullPointLocation":Ljava/lang/String;
    .restart local v1    # "fullLocation":Ljava/lang/String;
    .restart local v16    # "inputStream":Ljava/io/InputStream;
    .restart local v25    # "radius":D
    .restart local v27    # "fullLocationParts":[Ljava/lang/String;
    .restart local v29    # "fullPointLocation":Ljava/lang/String;
    new-instance v0, Ljava/lang/Exception;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Could not parse location string: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lcom/sec/internal/ims/gls/GlsXmlParser;
    .end local p1    # "xml":Ljava/lang/String;
    throw v0
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_6
    .catch Lorg/xml/sax/SAXException; {:try_start_3 .. :try_end_3} :catch_5
    .catch Ljavax/xml/xpath/XPathExpressionException; {:try_start_3 .. :try_end_3} :catch_4
    .catch Ljava/net/URISyntaxException; {:try_start_3 .. :try_end_3} :catch_3
    .catch Ljava/text/ParseException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    .line 161
    .end local v1    # "fullLocation":Ljava/lang/String;
    .end local v4    # "document":Lorg/w3c/dom/Document;
    .end local v5    # "entityStr":Ljava/lang/String;
    .end local v8    # "uri":Lcom/sec/ims/util/ImsUri;
    .end local v10    # "locationType":Lcom/sec/internal/ims/gls/LocationType;
    .end local v14    # "id":Ljava/lang/String;
    .end local v15    # "label":Ljava/lang/String;
    .end local v16    # "inputStream":Ljava/io/InputStream;
    .end local v25    # "radius":D
    .end local v27    # "fullLocationParts":[Ljava/lang/String;
    .end local v29    # "fullPointLocation":Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/gls/GlsXmlParser;
    .restart local p1    # "xml":Ljava/lang/String;
    :catch_1
    move-exception v0

    .line 163
    .local v0, "e":Ljava/lang/Exception;
    throw v0

    .line 159
    .end local v0    # "e":Ljava/lang/Exception;
    :catch_2
    move-exception v0

    .line 160
    .local v0, "e":Ljava/text/ParseException;
    throw v0

    .line 157
    .end local v0    # "e":Ljava/text/ParseException;
    :catch_3
    move-exception v0

    .line 158
    .local v0, "e":Ljava/net/URISyntaxException;
    throw v0

    .line 155
    .end local v0    # "e":Ljava/net/URISyntaxException;
    :catch_4
    move-exception v0

    .line 156
    .local v0, "e":Ljavax/xml/xpath/XPathExpressionException;
    throw v0

    .line 153
    .end local v0    # "e":Ljavax/xml/xpath/XPathExpressionException;
    :catch_5
    move-exception v0

    .line 154
    .local v0, "e":Lorg/xml/sax/SAXException;
    throw v0

    .line 151
    .end local v0    # "e":Lorg/xml/sax/SAXException;
    :catch_6
    move-exception v0

    .line 152
    .local v0, "e":Ljava/io/IOException;
    throw v0
.end method
