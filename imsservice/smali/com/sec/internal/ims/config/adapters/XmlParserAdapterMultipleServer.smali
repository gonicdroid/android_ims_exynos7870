.class public Lcom/sec/internal/ims/config/adapters/XmlParserAdapterMultipleServer;
.super Lcom/sec/internal/ims/config/adapters/XmlParserAdapter;
.source "XmlParserAdapterMultipleServer.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;

.field private static final mAppIdMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final ATTR_VALUE_ACCESS_CONTROL_APPID:Ljava/lang/String;

.field private final ATTR_VALUE_APPID:Ljava/lang/String;

.field private final ATTR_VALUE_APPLICATION:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 46
    const-class v0, Lcom/sec/internal/ims/config/adapters/XmlParserAdapterMultipleServer;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/config/adapters/XmlParserAdapterMultipleServer;->LOG_TAG:Ljava/lang/String;

    .line 52
    new-instance v0, Lcom/sec/internal/ims/config/adapters/XmlParserAdapterMultipleServer$1;

    invoke-direct {v0}, Lcom/sec/internal/ims/config/adapters/XmlParserAdapterMultipleServer$1;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/config/adapters/XmlParserAdapterMultipleServer;->mAppIdMap:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    .line 62
    invoke-direct {p0}, Lcom/sec/internal/ims/config/adapters/XmlParserAdapter;-><init>()V

    .line 48
    const-string v0, "appid"

    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/XmlParserAdapterMultipleServer;->ATTR_VALUE_APPID:Ljava/lang/String;

    .line 49
    const-string v0, "application"

    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/XmlParserAdapterMultipleServer;->ATTR_VALUE_APPLICATION:Ljava/lang/String;

    .line 50
    const-string v0, "app-id"

    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/XmlParserAdapterMultipleServer;->ATTR_VALUE_ACCESS_CONTROL_APPID:Ljava/lang/String;

    .line 63
    sget-object v1, Lcom/sec/internal/ims/config/adapters/XmlParserAdapterMultipleServer;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Init XmlParser"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 64
    sget-object v1, Lcom/sec/internal/ims/config/adapters/XmlParserAdapterMultipleServer;->LIST_TAG_NAME:Ljava/util/Map;

    const/4 v2, 0x0

    const-string/jumbo v3, "server"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    sget-object v1, Lcom/sec/internal/ims/config/adapters/XmlParserAdapterMultipleServer;->LIST_TAG_NAME:Ljava/util/Map;

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    return-void
.end method


# virtual methods
.method public parse(Ljava/lang/String;)Ljava/util/Map;
    .locals 26
    .param p1, "xml"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 70
    move-object/from16 v1, p0

    const-string v0, "application/"

    new-instance v2, Ljava/util/TreeMap;

    invoke-direct {v2}, Ljava/util/TreeMap;-><init>()V

    .line 71
    .local v2, "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v3, Ljava/util/TreeMap;

    invoke-direct {v3}, Ljava/util/TreeMap;-><init>()V

    .line 72
    .local v3, "tempMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    const/4 v4, 0x0

    .line 76
    .local v4, "isParsingApplicationCharacterisitic":Z
    :try_start_0
    invoke-static {}, Lorg/xmlpull/v1/XmlPullParserFactory;->newInstance()Lorg/xmlpull/v1/XmlPullParserFactory;

    move-result-object v5

    .line 79
    .local v5, "factory":Lorg/xmlpull/v1/XmlPullParserFactory;
    invoke-virtual {v5}, Lorg/xmlpull/v1/XmlPullParserFactory;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v6

    .line 81
    .local v6, "xpp":Lorg/xmlpull/v1/XmlPullParser;
    new-instance v7, Ljava/io/StringReader;

    move-object/from16 v8, p1

    invoke-direct {v7, v8}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-interface {v6, v7}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/Reader;)V

    .line 82
    invoke-interface {v6}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v7

    .line 84
    .local v7, "eventType":I
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 85
    .local v9, "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 86
    .local v10, "unknownTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v11, Ljava/util/TreeMap;

    invoke-direct {v11}, Ljava/util/TreeMap;-><init>()V

    .line 87
    .local v11, "listTagCount":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    const-string/jumbo v12, "root"

    invoke-interface {v9, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_1b
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1a

    .line 89
    const/4 v12, -0x1

    .line 90
    .local v12, "position":I
    :goto_0
    const/4 v13, 0x1

    if-eq v7, v13, :cond_14

    .line 91
    if-nez v7, :cond_0

    .line 92
    :try_start_1
    sget-object v13, Lcom/sec/internal/ims/config/adapters/XmlParserAdapterMultipleServer;->LOG_TAG:Ljava/lang/String;

    const-string v14, "Start document"

    invoke-static {v13, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    move-object/from16 v23, v0

    move/from16 v18, v4

    move-object/from16 v19, v5

    move-object/from16 v24, v6

    move-object v0, v10

    move-object v6, v2

    goto/16 :goto_f

    .line 199
    .end local v5    # "factory":Lorg/xmlpull/v1/XmlPullParserFactory;
    .end local v6    # "xpp":Lorg/xmlpull/v1/XmlPullParser;
    .end local v7    # "eventType":I
    .end local v9    # "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v10    # "unknownTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v11    # "listTagCount":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v12    # "position":I
    :catch_0
    move-exception v0

    move-object v6, v2

    goto/16 :goto_11

    .line 197
    :catch_1
    move-exception v0

    move-object v6, v2

    goto/16 :goto_12

    .line 93
    .restart local v5    # "factory":Lorg/xmlpull/v1/XmlPullParserFactory;
    .restart local v6    # "xpp":Lorg/xmlpull/v1/XmlPullParser;
    .restart local v7    # "eventType":I
    .restart local v9    # "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v10    # "unknownTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v11    # "listTagCount":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .restart local v12    # "position":I
    :cond_0
    const/4 v14, 0x2

    if-ne v7, v14, :cond_11

    .line 94
    :try_start_2
    invoke-interface {v6}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v15

    sget-object v14, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v15, v14}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v14

    .line 95
    .local v14, "tagName":Ljava/lang/String;
    invoke-interface {v6}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v15

    .line 97
    .local v15, "attrCount":I
    const-string/jumbo v13, "wap-provisioningdoc"

    invoke-virtual {v14, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13
    :try_end_2
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_2 .. :try_end_2} :catch_15
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_14

    move/from16 v18, v4

    .end local v4    # "isParsingApplicationCharacterisitic":Z
    .local v18, "isParsingApplicationCharacterisitic":Z
    const-string v4, "\' attr name:"

    move-object/from16 v19, v5

    .end local v5    # "factory":Lorg/xmlpull/v1/XmlPullParserFactory;
    .local v19, "factory":Lorg/xmlpull/v1/XmlPullParserFactory;
    const-string/jumbo v5, "unknown \'"

    const/4 v8, 0x0

    if-eqz v13, :cond_2

    const/4 v13, 0x1

    if-ne v15, v13, :cond_2

    .line 99
    :try_start_3
    invoke-interface {v6, v8}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v13

    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v13, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    .line 100
    .local v8, "attrName":Ljava/lang/String;
    const/4 v13, 0x0

    invoke-interface {v6, v13}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v13

    move/from16 v21, v7

    .end local v7    # "eventType":I
    .local v21, "eventType":I
    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v13, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    .line 102
    .local v7, "attrValue":Ljava/lang/String;
    const-string/jumbo v13, "version"

    invoke-virtual {v8, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_1

    .line 103
    sget-object v4, Lcom/sec/internal/ims/config/adapters/XmlParserAdapterMultipleServer;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, " "

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, ":"

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 105
    :cond_1
    sget-object v13, Lcom/sec/internal/ims/config/adapters/XmlParserAdapterMultipleServer;->LOG_TAG:Ljava/lang/String;

    move-object/from16 v16, v7

    .end local v7    # "attrValue":Ljava/lang/String;
    .local v16, "attrValue":Ljava/lang/String;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v13, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_3 .. :try_end_3} :catch_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2

    .line 107
    .end local v8    # "attrName":Ljava/lang/String;
    .end local v16    # "attrValue":Ljava/lang/String;
    :goto_1
    move-object/from16 v23, v0

    move-object/from16 v24, v6

    move-object v0, v10

    move-object v6, v2

    goto/16 :goto_c

    .line 199
    .end local v6    # "xpp":Lorg/xmlpull/v1/XmlPullParser;
    .end local v9    # "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v10    # "unknownTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v11    # "listTagCount":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v12    # "position":I
    .end local v14    # "tagName":Ljava/lang/String;
    .end local v15    # "attrCount":I
    .end local v19    # "factory":Lorg/xmlpull/v1/XmlPullParserFactory;
    .end local v21    # "eventType":I
    :catch_2
    move-exception v0

    move-object v6, v2

    move/from16 v4, v18

    goto/16 :goto_11

    .line 197
    :catch_3
    move-exception v0

    move-object v6, v2

    move/from16 v4, v18

    goto/16 :goto_12

    .line 97
    .restart local v6    # "xpp":Lorg/xmlpull/v1/XmlPullParser;
    .local v7, "eventType":I
    .restart local v9    # "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v10    # "unknownTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v11    # "listTagCount":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .restart local v12    # "position":I
    .restart local v14    # "tagName":Ljava/lang/String;
    .restart local v15    # "attrCount":I
    .restart local v19    # "factory":Lorg/xmlpull/v1/XmlPullParserFactory;
    :cond_2
    move/from16 v21, v7

    .line 107
    .end local v7    # "eventType":I
    .restart local v21    # "eventType":I
    :try_start_4
    const-string v7, "characteristic"

    invoke-virtual {v14, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7
    :try_end_4
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_4 .. :try_end_4} :catch_13
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_12

    const-string v8, "application"

    const-string v13, "/"

    if-eqz v7, :cond_6

    const/4 v7, 0x1

    if-ne v15, v7, :cond_6

    .line 109
    move-object/from16 v22, v10

    const/4 v7, 0x0

    .end local v10    # "unknownTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v22, "unknownTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :try_start_5
    invoke-interface {v6, v7}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v10

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v10, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    .line 110
    .local v7, "attrName":Ljava/lang/String;
    const/4 v10, 0x0

    invoke-interface {v6, v10}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v10
    :try_end_5
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_5 .. :try_end_5} :catch_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_4

    move-object/from16 v23, v2

    .end local v2    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .local v23, "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    :try_start_6
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v10, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    .line 112
    .local v2, "attrValue":Ljava/lang/String;
    const-string/jumbo v10, "type"

    invoke-virtual {v7, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_4

    .line 113
    invoke-interface {v9, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 115
    sget-object v4, Lcom/sec/internal/ims/config/adapters/XmlParserAdapterMultipleServer;->LIST_TAG_NAME:Ljava/util/Map;

    invoke-virtual {v1, v9, v2, v4}, Lcom/sec/internal/ims/config/adapters/XmlParserAdapterMultipleServer;->checkListTag(Ljava/util/List;Ljava/lang/String;Ljava/util/Map;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 116
    nop

    .line 117
    invoke-virtual {v1, v9, v13}, Lcom/sec/internal/ims/config/adapters/XmlParserAdapterMultipleServer;->convertList(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 116
    invoke-virtual {v1, v11, v4}, Lcom/sec/internal/ims/config/adapters/XmlParserAdapterMultipleServer;->increaseListTagCount(Ljava/util/Map;Ljava/lang/String;)I

    move-result v4

    .line 118
    .local v4, "count":I
    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 119
    invoke-virtual {v5, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 120
    .local v5, "temp":Ljava/lang/StringBuffer;
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v10

    const/4 v13, 0x1

    sub-int/2addr v10, v13

    invoke-virtual {v5}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-interface {v9, v10, v13}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 122
    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_3

    .line 123
    move v12, v4

    .line 124
    const/4 v8, 0x1

    move v4, v8

    .end local v18    # "isParsingApplicationCharacterisitic":Z
    .local v8, "isParsingApplicationCharacterisitic":Z
    goto :goto_2

    .line 122
    .end local v8    # "isParsingApplicationCharacterisitic":Z
    .restart local v18    # "isParsingApplicationCharacterisitic":Z
    :cond_3
    move/from16 v4, v18

    .line 126
    .end local v5    # "temp":Ljava/lang/StringBuffer;
    .end local v18    # "isParsingApplicationCharacterisitic":Z
    .local v4, "isParsingApplicationCharacterisitic":Z
    :goto_2
    goto :goto_3

    .line 128
    .end local v4    # "isParsingApplicationCharacterisitic":Z
    .restart local v18    # "isParsingApplicationCharacterisitic":Z
    :cond_4
    sget-object v8, Lcom/sec/internal/ims/config/adapters/XmlParserAdapterMultipleServer;->LOG_TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v8, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_6 .. :try_end_6} :catch_7
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_6

    .line 130
    .end local v2    # "attrValue":Ljava/lang/String;
    .end local v7    # "attrName":Ljava/lang/String;
    :cond_5
    move/from16 v4, v18

    .end local v18    # "isParsingApplicationCharacterisitic":Z
    .restart local v4    # "isParsingApplicationCharacterisitic":Z
    :goto_3
    move-object/from16 v24, v6

    move-object/from16 v6, v23

    move-object/from16 v23, v0

    move-object/from16 v0, v22

    goto/16 :goto_d

    .line 199
    .end local v4    # "isParsingApplicationCharacterisitic":Z
    .end local v6    # "xpp":Lorg/xmlpull/v1/XmlPullParser;
    .end local v9    # "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v11    # "listTagCount":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v12    # "position":I
    .end local v14    # "tagName":Ljava/lang/String;
    .end local v15    # "attrCount":I
    .end local v19    # "factory":Lorg/xmlpull/v1/XmlPullParserFactory;
    .end local v21    # "eventType":I
    .end local v22    # "unknownTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v23    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .local v2, "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v18    # "isParsingApplicationCharacterisitic":Z
    :catch_4
    move-exception v0

    move-object v6, v2

    move/from16 v4, v18

    .end local v2    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v23    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    goto/16 :goto_11

    .line 197
    .end local v23    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v2    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    :catch_5
    move-exception v0

    move-object v6, v2

    move/from16 v4, v18

    .end local v2    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v23    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    goto/16 :goto_12

    .line 107
    .end local v23    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v2    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v6    # "xpp":Lorg/xmlpull/v1/XmlPullParser;
    .restart local v9    # "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v10    # "unknownTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v11    # "listTagCount":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .restart local v12    # "position":I
    .restart local v14    # "tagName":Ljava/lang/String;
    .restart local v15    # "attrCount":I
    .restart local v19    # "factory":Lorg/xmlpull/v1/XmlPullParserFactory;
    .restart local v21    # "eventType":I
    :cond_6
    move-object/from16 v23, v2

    move-object/from16 v22, v10

    .line 130
    .end local v2    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v10    # "unknownTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v22    # "unknownTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v23    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    :try_start_7
    const-string/jumbo v2, "parm"

    invoke-virtual {v14, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_7
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_7 .. :try_end_7} :catch_11
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_10

    const-string v7, ","

    if-nez v2, :cond_8

    :try_start_8
    const-string/jumbo v2, "param"

    invoke-virtual {v14, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_8
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_8 .. :try_end_8} :catch_7
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_6

    if-eqz v2, :cond_7

    goto :goto_4

    :cond_7
    move-object/from16 v24, v6

    move-object v4, v7

    move/from16 v16, v15

    move-object/from16 v6, v23

    move-object/from16 v23, v0

    goto/16 :goto_b

    .line 199
    .end local v6    # "xpp":Lorg/xmlpull/v1/XmlPullParser;
    .end local v9    # "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v11    # "listTagCount":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v12    # "position":I
    .end local v14    # "tagName":Ljava/lang/String;
    .end local v15    # "attrCount":I
    .end local v19    # "factory":Lorg/xmlpull/v1/XmlPullParserFactory;
    .end local v21    # "eventType":I
    .end local v22    # "unknownTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :catch_6
    move-exception v0

    move/from16 v4, v18

    move-object/from16 v6, v23

    goto/16 :goto_11

    .line 197
    :catch_7
    move-exception v0

    move/from16 v4, v18

    move-object/from16 v6, v23

    goto/16 :goto_12

    .line 130
    .restart local v6    # "xpp":Lorg/xmlpull/v1/XmlPullParser;
    .restart local v9    # "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v11    # "listTagCount":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .restart local v12    # "position":I
    .restart local v14    # "tagName":Ljava/lang/String;
    .restart local v15    # "attrCount":I
    .restart local v19    # "factory":Lorg/xmlpull/v1/XmlPullParserFactory;
    .restart local v21    # "eventType":I
    .restart local v22    # "unknownTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_8
    :goto_4
    const/4 v2, 0x2

    if-ne v15, v2, :cond_10

    .line 132
    const/4 v2, 0x0

    :try_start_9
    invoke-interface {v6, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v10

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v10, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    .line 133
    .local v2, "attrName0":Ljava/lang/String;
    const/4 v10, 0x0

    invoke-interface {v6, v10}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v10

    move/from16 v16, v15

    .end local v15    # "attrCount":I
    .local v16, "attrCount":I
    sget-object v15, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v10, v15}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    .line 134
    .local v10, "attrValue0":Ljava/lang/String;
    move-object/from16 v20, v7

    const/4 v15, 0x1

    invoke-interface {v6, v15}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v7

    sget-object v15, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v7, v15}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    .line 135
    .local v7, "attrName1":Ljava/lang/String;
    const/4 v15, 0x1

    invoke-interface {v6, v15}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v24

    move-object/from16 v15, v24

    .line 137
    .local v15, "attrValue1":Ljava/lang/String;
    move-object/from16 v24, v6

    .end local v6    # "xpp":Lorg/xmlpull/v1/XmlPullParser;
    .local v24, "xpp":Lorg/xmlpull/v1/XmlPullParser;
    const-string v6, "name"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_f

    const-string/jumbo v6, "value"

    .line 138
    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6
    :try_end_9
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_9 .. :try_end_9} :catch_11
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_10

    if-eqz v6, :cond_e

    .line 139
    :try_start_a
    const-string v4, "appid"

    invoke-virtual {v10, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_a
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_a .. :try_end_a} :catch_f
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_e

    if-eqz v4, :cond_b

    .line 140
    const/4 v4, 0x0

    .line 141
    .end local v18    # "isParsingApplicationCharacterisitic":Z
    .restart local v4    # "isParsingApplicationCharacterisitic":Z
    :try_start_b
    sget-object v5, Lcom/sec/internal/ims/config/adapters/XmlParserAdapterMultipleServer;->mAppIdMap:Ljava/util/Map;

    invoke-interface {v5, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 142
    .local v5, "count":Ljava/lang/String;
    sget-object v6, Lcom/sec/internal/ims/config/adapters/XmlParserAdapterMultipleServer;->LOG_TAG:Ljava/lang/String;
    :try_end_b
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_b .. :try_end_b} :catch_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_a

    move/from16 v18, v4

    .end local v4    # "isParsingApplicationCharacterisitic":Z
    .restart local v18    # "isParsingApplicationCharacterisitic":Z
    :try_start_c
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v25, v7

    .end local v7    # "attrName1":Ljava/lang/String;
    .local v25, "attrName1":Ljava/lang/String;
    const-string/jumbo v7, "position: "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " appid: "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v7, "replacement: "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v6, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 143
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v4, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 144
    invoke-virtual {v4, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 145
    .local v4, "temp":Ljava/lang/StringBuffer;
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v6

    const/4 v7, 0x1

    sub-int/2addr v6, v7

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v9, v6, v7}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 146
    invoke-interface {v3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_5
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_a

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 147
    .local v7, "key":Ljava/lang/String;
    invoke-interface {v3, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 148
    .local v8, "value":Ljava/lang/String;
    move-object/from16 v20, v5

    .end local v5    # "count":Ljava/lang/String;
    .local v20, "count":Ljava/lang/String;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5
    :try_end_c
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_c .. :try_end_c} :catch_f
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_e

    if-eqz v5, :cond_9

    .line 149
    :try_start_d
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5
    :try_end_d
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_d .. :try_end_d} :catch_7
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_d} :catch_6

    move-object v7, v5

    .line 151
    :cond_9
    move-object/from16 v5, v23

    .end local v23    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .local v5, "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    :try_start_e
    invoke-interface {v5, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 152
    move-object/from16 v23, v5

    move-object/from16 v5, v20

    .end local v7    # "key":Ljava/lang/String;
    .end local v8    # "value":Ljava/lang/String;
    goto :goto_5

    .line 153
    .end local v20    # "count":Ljava/lang/String;
    .local v5, "count":Ljava/lang/String;
    .restart local v23    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    :cond_a
    move-object/from16 v20, v5

    move-object/from16 v5, v23

    .end local v23    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .local v5, "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v20    # "count":Ljava/lang/String;
    invoke-interface {v3}, Ljava/util/Map;->clear()V
    :try_end_e
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_e .. :try_end_e} :catch_9
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_e} :catch_8

    move/from16 v4, v18

    goto :goto_6

    .line 199
    .end local v2    # "attrName0":Ljava/lang/String;
    .end local v4    # "temp":Ljava/lang/StringBuffer;
    .end local v9    # "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v10    # "attrValue0":Ljava/lang/String;
    .end local v11    # "listTagCount":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v12    # "position":I
    .end local v14    # "tagName":Ljava/lang/String;
    .end local v15    # "attrValue1":Ljava/lang/String;
    .end local v16    # "attrCount":I
    .end local v19    # "factory":Lorg/xmlpull/v1/XmlPullParserFactory;
    .end local v20    # "count":Ljava/lang/String;
    .end local v21    # "eventType":I
    .end local v22    # "unknownTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v24    # "xpp":Lorg/xmlpull/v1/XmlPullParser;
    .end local v25    # "attrName1":Ljava/lang/String;
    :catch_8
    move-exception v0

    move-object v6, v5

    move/from16 v4, v18

    goto/16 :goto_11

    .line 197
    :catch_9
    move-exception v0

    move-object v6, v5

    move/from16 v4, v18

    goto/16 :goto_12

    .line 199
    .end local v5    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v18    # "isParsingApplicationCharacterisitic":Z
    .local v4, "isParsingApplicationCharacterisitic":Z
    .restart local v23    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    :catch_a
    move-exception v0

    move/from16 v18, v4

    move-object/from16 v6, v23

    .end local v4    # "isParsingApplicationCharacterisitic":Z
    .end local v23    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v5    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v18    # "isParsingApplicationCharacterisitic":Z
    goto/16 :goto_11

    .line 197
    .end local v5    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v18    # "isParsingApplicationCharacterisitic":Z
    .restart local v4    # "isParsingApplicationCharacterisitic":Z
    .restart local v23    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    :catch_b
    move-exception v0

    move/from16 v18, v4

    move-object/from16 v6, v23

    .end local v4    # "isParsingApplicationCharacterisitic":Z
    .end local v23    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v5    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v18    # "isParsingApplicationCharacterisitic":Z
    goto/16 :goto_12

    .line 139
    .end local v5    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v2    # "attrName0":Ljava/lang/String;
    .local v7, "attrName1":Ljava/lang/String;
    .restart local v9    # "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v10    # "attrValue0":Ljava/lang/String;
    .restart local v11    # "listTagCount":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .restart local v12    # "position":I
    .restart local v14    # "tagName":Ljava/lang/String;
    .restart local v15    # "attrValue1":Ljava/lang/String;
    .restart local v16    # "attrCount":I
    .restart local v19    # "factory":Lorg/xmlpull/v1/XmlPullParserFactory;
    .restart local v21    # "eventType":I
    .restart local v22    # "unknownTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v23    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v24    # "xpp":Lorg/xmlpull/v1/XmlPullParser;
    :cond_b
    move-object/from16 v25, v7

    move-object/from16 v5, v23

    .end local v7    # "attrName1":Ljava/lang/String;
    .end local v23    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v5    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v25    # "attrName1":Ljava/lang/String;
    move/from16 v4, v18

    .line 156
    .end local v18    # "isParsingApplicationCharacterisitic":Z
    .restart local v4    # "isParsingApplicationCharacterisitic":Z
    :goto_6
    :try_start_f
    invoke-interface {v9, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 157
    invoke-virtual {v1, v9, v13}, Lcom/sec/internal/ims/config/adapters/XmlParserAdapterMultipleServer;->convertList(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 159
    .local v6, "pathFull":Ljava/lang/String;
    sget-object v7, Lcom/sec/internal/ims/config/adapters/XmlParserAdapterMultipleServer;->LIST_TAG_NAME:Ljava/util/Map;

    invoke-virtual {v1, v9, v10, v7}, Lcom/sec/internal/ims/config/adapters/XmlParserAdapterMultipleServer;->checkListTag(Ljava/util/List;Ljava/lang/String;Ljava/util/Map;)Z

    move-result v7

    if-eqz v7, :cond_c

    .line 160
    invoke-virtual {v1, v11, v6}, Lcom/sec/internal/ims/config/adapters/XmlParserAdapterMultipleServer;->increaseListTagCount(Ljava/util/Map;Ljava/lang/String;)I

    move-result v7

    .line 161
    .local v7, "count":I
    new-instance v8, Ljava/lang/StringBuffer;

    invoke-direct {v8}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v8, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 162
    invoke-virtual {v8, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 163
    .local v8, "temp":Ljava/lang/StringBuffer;
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v18

    move-object/from16 v23, v0

    const/16 v17, 0x1

    add-int/lit8 v0, v18, -0x1

    move-object/from16 v17, v6

    .end local v6    # "pathFull":Ljava/lang/String;
    .local v17, "pathFull":Ljava/lang/String;
    invoke-virtual {v8}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v9, v0, v6}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 164
    invoke-virtual {v1, v9, v13}, Lcom/sec/internal/ims/config/adapters/XmlParserAdapterMultipleServer;->convertList(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v6, v0

    .end local v17    # "pathFull":Ljava/lang/String;
    .restart local v6    # "pathFull":Ljava/lang/String;
    goto :goto_7

    .line 159
    .end local v7    # "count":I
    .end local v8    # "temp":Ljava/lang/StringBuffer;
    :cond_c
    move-object/from16 v23, v0

    move-object/from16 v17, v6

    .line 167
    :goto_7
    if-nez v4, :cond_d

    .line 168
    invoke-interface {v5, v6, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_8

    .line 170
    :cond_d
    invoke-interface {v3, v6, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_f
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_f .. :try_end_f} :catch_d
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_f} :catch_c

    .line 172
    .end local v6    # "pathFull":Ljava/lang/String;
    :goto_8
    move-object v6, v5

    goto :goto_a

    .line 199
    .end local v2    # "attrName0":Ljava/lang/String;
    .end local v9    # "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v10    # "attrValue0":Ljava/lang/String;
    .end local v11    # "listTagCount":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v12    # "position":I
    .end local v14    # "tagName":Ljava/lang/String;
    .end local v15    # "attrValue1":Ljava/lang/String;
    .end local v16    # "attrCount":I
    .end local v19    # "factory":Lorg/xmlpull/v1/XmlPullParserFactory;
    .end local v21    # "eventType":I
    .end local v22    # "unknownTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v24    # "xpp":Lorg/xmlpull/v1/XmlPullParser;
    .end local v25    # "attrName1":Ljava/lang/String;
    :catch_c
    move-exception v0

    move-object v6, v5

    goto/16 :goto_11

    .line 197
    :catch_d
    move-exception v0

    move-object v6, v5

    goto/16 :goto_12

    .line 199
    .end local v4    # "isParsingApplicationCharacterisitic":Z
    .end local v5    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v18    # "isParsingApplicationCharacterisitic":Z
    .restart local v23    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    :catch_e
    move-exception v0

    move/from16 v4, v18

    move-object/from16 v6, v23

    .end local v23    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v5    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    goto/16 :goto_11

    .line 197
    .end local v5    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v23    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    :catch_f
    move-exception v0

    move/from16 v4, v18

    move-object/from16 v6, v23

    .end local v23    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v5    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    goto/16 :goto_12

    .line 138
    .end local v5    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v2    # "attrName0":Ljava/lang/String;
    .local v7, "attrName1":Ljava/lang/String;
    .restart local v9    # "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v10    # "attrValue0":Ljava/lang/String;
    .restart local v11    # "listTagCount":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .restart local v12    # "position":I
    .restart local v14    # "tagName":Ljava/lang/String;
    .restart local v15    # "attrValue1":Ljava/lang/String;
    .restart local v16    # "attrCount":I
    .restart local v19    # "factory":Lorg/xmlpull/v1/XmlPullParserFactory;
    .restart local v21    # "eventType":I
    .restart local v22    # "unknownTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v23    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v24    # "xpp":Lorg/xmlpull/v1/XmlPullParser;
    :cond_e
    move-object/from16 v25, v7

    move-object/from16 v6, v23

    move-object/from16 v23, v0

    .end local v7    # "attrName1":Ljava/lang/String;
    .end local v23    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .local v6, "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v25    # "attrName1":Ljava/lang/String;
    goto :goto_9

    .line 137
    .end local v6    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v25    # "attrName1":Ljava/lang/String;
    .restart local v7    # "attrName1":Ljava/lang/String;
    .restart local v23    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    :cond_f
    move-object/from16 v25, v7

    move-object/from16 v6, v23

    move-object/from16 v23, v0

    .line 173
    .end local v7    # "attrName1":Ljava/lang/String;
    .end local v23    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v6    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v25    # "attrName1":Ljava/lang/String;
    :goto_9
    :try_start_10
    sget-object v0, Lcom/sec/internal/ims/config/adapters/XmlParserAdapterMultipleServer;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v4, v20

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v4, v25

    .end local v25    # "attrName1":Ljava/lang/String;
    .local v4, "attrName1":Ljava/lang/String;
    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move/from16 v4, v18

    .line 177
    .end local v2    # "attrName0":Ljava/lang/String;
    .end local v10    # "attrValue0":Ljava/lang/String;
    .end local v15    # "attrValue1":Ljava/lang/String;
    .end local v18    # "isParsingApplicationCharacterisitic":Z
    .local v4, "isParsingApplicationCharacterisitic":Z
    :goto_a
    move-object/from16 v0, v22

    goto :goto_d

    .line 130
    .end local v4    # "isParsingApplicationCharacterisitic":Z
    .end local v16    # "attrCount":I
    .end local v24    # "xpp":Lorg/xmlpull/v1/XmlPullParser;
    .local v6, "xpp":Lorg/xmlpull/v1/XmlPullParser;
    .local v15, "attrCount":I
    .restart local v18    # "isParsingApplicationCharacterisitic":Z
    .restart local v23    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    :cond_10
    move-object/from16 v24, v6

    move-object v4, v7

    move/from16 v16, v15

    move-object/from16 v6, v23

    move-object/from16 v23, v0

    .line 178
    .end local v15    # "attrCount":I
    .end local v23    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .local v6, "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v16    # "attrCount":I
    .restart local v24    # "xpp":Lorg/xmlpull/v1/XmlPullParser;
    :goto_b
    sget-object v0, Lcom/sec/internal/ims/config/adapters/XmlParserAdapterMultipleServer;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "unknown tag or count:"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v4, v16

    .end local v16    # "attrCount":I
    .local v4, "attrCount":I
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 179
    move-object/from16 v0, v22

    .end local v22    # "unknownTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v0, "unknownTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v0, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 180
    sget-object v2, Lcom/sec/internal/ims/config/adapters/XmlParserAdapterMultipleServer;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "unknownTags size:"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 182
    .end local v0    # "unknownTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v4    # "attrCount":I
    .end local v14    # "tagName":Ljava/lang/String;
    .end local v24    # "xpp":Lorg/xmlpull/v1/XmlPullParser;
    .local v2, "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .local v6, "xpp":Lorg/xmlpull/v1/XmlPullParser;
    .local v10, "unknownTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :goto_c
    move/from16 v4, v18

    .end local v2    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v10    # "unknownTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v18    # "isParsingApplicationCharacterisitic":Z
    .restart local v0    # "unknownTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v4, "isParsingApplicationCharacterisitic":Z
    .local v6, "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v24    # "xpp":Lorg/xmlpull/v1/XmlPullParser;
    :goto_d
    move/from16 v7, v21

    goto/16 :goto_10

    .line 199
    .end local v0    # "unknownTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v4    # "isParsingApplicationCharacterisitic":Z
    .end local v6    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v9    # "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v11    # "listTagCount":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v12    # "position":I
    .end local v19    # "factory":Lorg/xmlpull/v1/XmlPullParserFactory;
    .end local v21    # "eventType":I
    .end local v24    # "xpp":Lorg/xmlpull/v1/XmlPullParser;
    .restart local v18    # "isParsingApplicationCharacterisitic":Z
    .restart local v23    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    :catch_10
    move-exception v0

    move-object/from16 v6, v23

    move/from16 v4, v18

    .end local v23    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v6    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    goto/16 :goto_11

    .line 197
    .end local v6    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v23    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    :catch_11
    move-exception v0

    move-object/from16 v6, v23

    move/from16 v4, v18

    .end local v23    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v6    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    goto/16 :goto_12

    .line 199
    .end local v6    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v2    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    :catch_12
    move-exception v0

    move-object v6, v2

    move/from16 v4, v18

    .end local v2    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v6    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    goto/16 :goto_11

    .line 197
    .end local v6    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v2    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    :catch_13
    move-exception v0

    move-object v6, v2

    move/from16 v4, v18

    .end local v2    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v6    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    goto/16 :goto_12

    .line 199
    .end local v6    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v18    # "isParsingApplicationCharacterisitic":Z
    .restart local v2    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v4    # "isParsingApplicationCharacterisitic":Z
    :catch_14
    move-exception v0

    move-object v6, v2

    move/from16 v18, v4

    .end local v2    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v4    # "isParsingApplicationCharacterisitic":Z
    .restart local v6    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v18    # "isParsingApplicationCharacterisitic":Z
    goto/16 :goto_11

    .line 197
    .end local v6    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v18    # "isParsingApplicationCharacterisitic":Z
    .restart local v2    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v4    # "isParsingApplicationCharacterisitic":Z
    :catch_15
    move-exception v0

    move-object v6, v2

    move/from16 v18, v4

    .end local v2    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v4    # "isParsingApplicationCharacterisitic":Z
    .restart local v6    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v18    # "isParsingApplicationCharacterisitic":Z
    goto/16 :goto_12

    .line 182
    .end local v18    # "isParsingApplicationCharacterisitic":Z
    .restart local v2    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v4    # "isParsingApplicationCharacterisitic":Z
    .local v5, "factory":Lorg/xmlpull/v1/XmlPullParserFactory;
    .local v6, "xpp":Lorg/xmlpull/v1/XmlPullParser;
    .local v7, "eventType":I
    .restart local v9    # "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v10    # "unknownTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v11    # "listTagCount":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .restart local v12    # "position":I
    :cond_11
    move-object/from16 v23, v0

    move/from16 v18, v4

    move-object/from16 v19, v5

    move-object/from16 v24, v6

    move/from16 v21, v7

    move-object v0, v10

    move-object v6, v2

    .end local v2    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v4    # "isParsingApplicationCharacterisitic":Z
    .end local v5    # "factory":Lorg/xmlpull/v1/XmlPullParserFactory;
    .end local v7    # "eventType":I
    .end local v10    # "unknownTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v0    # "unknownTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v6, "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v18    # "isParsingApplicationCharacterisitic":Z
    .restart local v19    # "factory":Lorg/xmlpull/v1/XmlPullParserFactory;
    .restart local v21    # "eventType":I
    .restart local v24    # "xpp":Lorg/xmlpull/v1/XmlPullParser;
    const/4 v2, 0x3

    .end local v21    # "eventType":I
    .restart local v7    # "eventType":I
    if-ne v7, v2, :cond_13

    .line 183
    invoke-interface/range {v24 .. v24}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v2, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    .line 184
    .local v2, "tagName":Ljava/lang/String;
    invoke-interface {v0, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_12

    .line 185
    sget-object v4, Lcom/sec/internal/ims/config/adapters/XmlParserAdapterMultipleServer;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "size of Unknown Tags "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 186
    invoke-interface {v0, v2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    goto :goto_e

    .line 188
    :cond_12
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x1

    sub-int/2addr v4, v5

    invoke-interface {v9, v4}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 191
    :goto_e
    const-string v4, "app-id"

    invoke-interface {v11, v4}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_10
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_10 .. :try_end_10} :catch_19
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_10} :catch_18

    .line 194
    .end local v2    # "tagName":Ljava/lang/String;
    :cond_13
    :goto_f
    move/from16 v4, v18

    .end local v18    # "isParsingApplicationCharacterisitic":Z
    .restart local v4    # "isParsingApplicationCharacterisitic":Z
    :goto_10
    :try_start_11
    invoke-interface/range {v24 .. v24}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v2
    :try_end_11
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_11 .. :try_end_11} :catch_17
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_11} :catch_16

    move v7, v2

    move-object/from16 v8, p1

    move-object v10, v0

    move-object v2, v6

    move-object/from16 v5, v19

    move-object/from16 v0, v23

    move-object/from16 v6, v24

    goto/16 :goto_0

    .line 199
    .end local v0    # "unknownTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v7    # "eventType":I
    .end local v9    # "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v11    # "listTagCount":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v12    # "position":I
    .end local v19    # "factory":Lorg/xmlpull/v1/XmlPullParserFactory;
    .end local v24    # "xpp":Lorg/xmlpull/v1/XmlPullParser;
    :catch_16
    move-exception v0

    goto :goto_11

    .line 197
    :catch_17
    move-exception v0

    goto :goto_12

    .line 196
    .local v2, "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v5    # "factory":Lorg/xmlpull/v1/XmlPullParserFactory;
    .local v6, "xpp":Lorg/xmlpull/v1/XmlPullParser;
    .restart local v7    # "eventType":I
    .restart local v9    # "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v10    # "unknownTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v11    # "listTagCount":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .restart local v12    # "position":I
    :cond_14
    move/from16 v18, v4

    move-object/from16 v19, v5

    move-object/from16 v24, v6

    move-object v0, v10

    move-object v6, v2

    .end local v2    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v4    # "isParsingApplicationCharacterisitic":Z
    .end local v5    # "factory":Lorg/xmlpull/v1/XmlPullParserFactory;
    .end local v10    # "unknownTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v0    # "unknownTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v6, "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v18    # "isParsingApplicationCharacterisitic":Z
    .restart local v19    # "factory":Lorg/xmlpull/v1/XmlPullParserFactory;
    .restart local v24    # "xpp":Lorg/xmlpull/v1/XmlPullParser;
    :try_start_12
    sget-object v2, Lcom/sec/internal/ims/config/adapters/XmlParserAdapterMultipleServer;->LOG_TAG:Ljava/lang/String;

    const-string v4, "End document"

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_12
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_12 .. :try_end_12} :catch_19
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_12} :catch_18

    .line 201
    move/from16 v4, v18

    .end local v0    # "unknownTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v7    # "eventType":I
    .end local v9    # "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v11    # "listTagCount":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v12    # "position":I
    .end local v24    # "xpp":Lorg/xmlpull/v1/XmlPullParser;
    goto :goto_13

    .line 199
    .end local v19    # "factory":Lorg/xmlpull/v1/XmlPullParserFactory;
    :catch_18
    move-exception v0

    move/from16 v4, v18

    goto :goto_11

    .line 197
    :catch_19
    move-exception v0

    move/from16 v4, v18

    goto :goto_12

    .line 199
    .end local v6    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v18    # "isParsingApplicationCharacterisitic":Z
    .restart local v2    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v4    # "isParsingApplicationCharacterisitic":Z
    :catch_1a
    move-exception v0

    move-object v6, v2

    .line 200
    .end local v2    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .local v0, "e":Ljava/io/IOException;
    .restart local v6    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    :goto_11
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_13

    .line 197
    .end local v0    # "e":Ljava/io/IOException;
    .end local v6    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v2    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    :catch_1b
    move-exception v0

    move-object v6, v2

    .line 198
    .end local v2    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .local v0, "e":Lorg/xmlpull/v1/XmlPullParserException;
    .restart local v6    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    :goto_12
    invoke-virtual {v0}, Lorg/xmlpull/v1/XmlPullParserException;->printStackTrace()V

    .line 201
    .end local v0    # "e":Lorg/xmlpull/v1/XmlPullParserException;
    nop

    .line 203
    :goto_13
    nop

    .line 204
    sget-object v0, Lcom/sec/internal/ims/config/adapters/XmlParserAdapterMultipleServer;->LOG_TAG:Ljava/lang/String;

    const-string v2, "+++ parsed data"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 205
    invoke-interface {v6}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_14
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_15

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 206
    .local v2, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    sget-object v5, Lcom/sec/internal/ims/config/adapters/XmlParserAdapterMultipleServer;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "path:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ",value:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v7}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 207
    .end local v2    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    goto :goto_14

    .line 208
    :cond_15
    sget-object v0, Lcom/sec/internal/ims/config/adapters/XmlParserAdapterMultipleServer;->LOG_TAG:Ljava/lang/String;

    const-string v2, "--- parsed data"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 210
    return-object v6
.end method
