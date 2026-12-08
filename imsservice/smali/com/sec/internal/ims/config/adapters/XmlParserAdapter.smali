.class public Lcom/sec/internal/ims/config/adapters/XmlParserAdapter;
.super Ljava/lang/Object;
.source "XmlParserAdapter.java"

# interfaces
.implements Lcom/sec/internal/ims/config/interfaces/IXmlParserAdapter;


# static fields
.field protected static final LIST_TAG_NAME:Ljava/util/Map;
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

.field private static final LOG_TAG:Ljava/lang/String;

.field protected static final PATH_DEVIDER:Ljava/lang/String; = "/"

.field protected static final PATH_ROOT:Ljava/lang/String; = "root"

.field protected static final TAG_CHARACTERISTIC:Ljava/lang/String; = "characteristic"

.field protected static final TAG_CHARACTERISTIC_ATTR_COUNT:I = 0x1

.field protected static final TAG_CHARACTERISTIC_ATTR_TYPE:Ljava/lang/String; = "type"

.field protected static final TAG_PARAM:Ljava/lang/String; = "param"

.field protected static final TAG_PARM:Ljava/lang/String; = "parm"

.field protected static final TAG_PARM_ATTR_COUNT:I = 0x2

.field protected static final TAG_PARM_ATTR_NAME:Ljava/lang/String; = "name"

.field protected static final TAG_PARM_ATTR_VALUE:Ljava/lang/String; = "value"

.field protected static final TAG_WAPPROVISIONINGDOC:Ljava/lang/String; = "wap-provisioningdoc"

.field protected static final TAG_WAPPROVISIONINGDOC_ATTR_COUNT:I = 0x1

.field protected static final TAG_WAPPROVISIONINGDOC_ATTR_VERISON:Ljava/lang/String; = "version"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 33
    const-class v0, Lcom/sec/internal/ims/config/adapters/XmlParserAdapter;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/config/adapters/XmlParserAdapter;->LOG_TAG:Ljava/lang/String;

    .line 54
    new-instance v0, Lcom/sec/internal/ims/config/adapters/XmlParserAdapter$1;

    invoke-direct {v0}, Lcom/sec/internal/ims/config/adapters/XmlParserAdapter$1;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/config/adapters/XmlParserAdapter;->LIST_TAG_NAME:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    sget-object v0, Lcom/sec/internal/ims/config/adapters/XmlParserAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Init XmlParser"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 71
    return-void
.end method


# virtual methods
.method protected checkListTag(Ljava/util/List;Ljava/lang/String;Ljava/util/Map;)Z
    .locals 7
    .param p2, "currentTag"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;)Z"
        }
    .end annotation

    .line 208
    .local p1, "currentPaths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local p3, "listTag":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    invoke-interface {p3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_3

    .line 209
    const-string v0, "/"

    invoke-virtual {p0, p1, v0}, Lcom/sec/internal/ims/config/adapters/XmlParserAdapter;->convertList(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 211
    .local v0, "pathFull":Ljava/lang/String;
    const/4 v3, 0x0

    .line 212
    .local v3, "conditions":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {p3, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    move-object v3, v4

    check-cast v3, Ljava/util/List;

    .line 214
    if-eqz v3, :cond_2

    .line 215
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 216
    .local v5, "condition":Ljava/lang/String;
    invoke-virtual {v0, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v6

    if-ne v6, v2, :cond_0

    .line 217
    return v2

    .line 219
    .end local v5    # "condition":Ljava/lang/String;
    :cond_0
    goto :goto_0

    .line 220
    :cond_1
    return v1

    .line 222
    :cond_2
    return v2

    .line 224
    .end local v0    # "pathFull":Ljava/lang/String;
    .end local v3    # "conditions":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_3
    return v1
.end method

.method protected convertList(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p2, "devider"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 196
    .local p1, "datas":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 197
    .local v0, "result":Ljava/lang/StringBuffer;
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 198
    .local v2, "data":Ljava/lang/String;
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 199
    invoke-virtual {v0, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 200
    .end local v2    # "data":Ljava/lang/String;
    goto :goto_0

    .line 201
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->deleteCharAt(I)Ljava/lang/StringBuffer;

    .line 203
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method protected increaseListTagCount(Ljava/util/Map;Ljava/lang/String;)I
    .locals 2
    .param p2, "key"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/lang/String;",
            ")I"
        }
    .end annotation

    .line 229
    .local p1, "listTagCount":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    const/4 v0, 0x0

    .line 230
    .local v0, "value":I
    invoke-interface {p1, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 231
    const/4 v0, 0x0

    goto :goto_0

    .line 233
    :cond_0
    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    add-int/lit8 v0, v1, 0x1

    .line 235
    :goto_0
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, p2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 237
    return v0
.end method

.method public parse(Ljava/lang/String;)Ljava/util/Map;
    .locals 20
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

    .line 75
    move-object/from16 v1, p0

    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    move-object v2, v0

    .line 79
    .local v2, "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    :try_start_0
    invoke-static {}, Lorg/xmlpull/v1/XmlPullParserFactory;->newInstance()Lorg/xmlpull/v1/XmlPullParserFactory;

    move-result-object v0

    .line 82
    .local v0, "factory":Lorg/xmlpull/v1/XmlPullParserFactory;
    invoke-virtual {v0}, Lorg/xmlpull/v1/XmlPullParserFactory;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v3

    .line 84
    .local v3, "xpp":Lorg/xmlpull/v1/XmlPullParser;
    new-instance v4, Ljava/io/StringReader;

    move-object/from16 v5, p1

    invoke-direct {v4, v5}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-interface {v3, v4}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/Reader;)V

    .line 85
    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v4

    .line 87
    .local v4, "eventType":I
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 88
    .local v6, "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 89
    .local v7, "unknownTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v8, Ljava/util/TreeMap;

    invoke-direct {v8}, Ljava/util/TreeMap;-><init>()V

    .line 90
    .local v8, "listTagCount":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    const-string/jumbo v9, "root"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 92
    :goto_0
    const/4 v9, 0x1

    if-eq v4, v9, :cond_e

    .line 93
    if-nez v4, :cond_0

    .line 94
    sget-object v9, Lcom/sec/internal/ims/config/adapters/XmlParserAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v10, "Start document"

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-object/from16 v17, v0

    move-object/from16 v18, v3

    move-object v0, v7

    goto/16 :goto_8

    .line 95
    :cond_0
    const/4 v10, 0x2

    if-ne v4, v10, :cond_b

    .line 96
    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v11

    sget-object v12, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v11, v12}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v11

    .line 97
    .local v11, "tagName":Ljava/lang/String;
    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v12

    .line 99
    .local v12, "attrCount":I
    const-string/jumbo v13, "wap-provisioningdoc"

    invoke-virtual {v11, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13
    :try_end_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v14, "\' attr name:"

    const-string/jumbo v15, "unknown \'"

    const/4 v10, 0x0

    if-ne v13, v9, :cond_2

    if-ne v12, v9, :cond_2

    .line 101
    :try_start_1
    invoke-interface {v3, v10}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v13

    sget-object v9, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v13, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    .line 102
    .local v9, "attrName":Ljava/lang/String;
    invoke-interface {v3, v10}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v10

    sget-object v13, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v10, v13}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    .line 104
    .local v10, "attrValue":Ljava/lang/String;
    const-string/jumbo v13, "version"

    invoke-virtual {v9, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    move-object/from16 v17, v0

    const/4 v0, 0x1

    .end local v0    # "factory":Lorg/xmlpull/v1/XmlPullParserFactory;
    .local v17, "factory":Lorg/xmlpull/v1/XmlPullParserFactory;
    if-ne v13, v0, :cond_1

    .line 105
    sget-object v0, Lcom/sec/internal/ims/config/adapters/XmlParserAdapter;->LOG_TAG:Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, " "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, ":"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v0, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 107
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/config/adapters/XmlParserAdapter;->LOG_TAG:Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v0, v13}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 109
    .end local v9    # "attrName":Ljava/lang/String;
    .end local v10    # "attrValue":Ljava/lang/String;
    :goto_1
    move-object/from16 v18, v3

    move/from16 v16, v4

    move-object v0, v7

    goto/16 :goto_6

    .line 99
    .end local v17    # "factory":Lorg/xmlpull/v1/XmlPullParserFactory;
    .restart local v0    # "factory":Lorg/xmlpull/v1/XmlPullParserFactory;
    :cond_2
    move-object/from16 v17, v0

    .line 109
    .end local v0    # "factory":Lorg/xmlpull/v1/XmlPullParserFactory;
    .restart local v17    # "factory":Lorg/xmlpull/v1/XmlPullParserFactory;
    const-string v0, "characteristic"

    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_1
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    const-string v9, "/"

    const/4 v13, 0x1

    if-ne v0, v13, :cond_5

    if-ne v12, v13, :cond_5

    .line 111
    :try_start_2
    invoke-interface {v3, v10}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v0

    sget-object v13, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v13}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 112
    .local v0, "attrName":Ljava/lang/String;
    invoke-interface {v3, v10}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v10

    sget-object v13, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v10, v13}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    .line 114
    .restart local v10    # "attrValue":Ljava/lang/String;
    const-string/jumbo v13, "type"

    invoke-virtual {v0, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    const/4 v5, 0x1

    if-ne v13, v5, :cond_3

    .line 115
    invoke-interface {v6, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 117
    sget-object v13, Lcom/sec/internal/ims/config/adapters/XmlParserAdapter;->LIST_TAG_NAME:Ljava/util/Map;

    invoke-virtual {v1, v6, v10, v13}, Lcom/sec/internal/ims/config/adapters/XmlParserAdapter;->checkListTag(Ljava/util/List;Ljava/lang/String;Ljava/util/Map;)Z

    move-result v13

    if-ne v13, v5, :cond_4

    .line 118
    nop

    .line 119
    invoke-virtual {v1, v6, v9}, Lcom/sec/internal/ims/config/adapters/XmlParserAdapter;->convertList(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 118
    invoke-virtual {v1, v8, v5}, Lcom/sec/internal/ims/config/adapters/XmlParserAdapter;->increaseListTagCount(Ljava/util/Map;Ljava/lang/String;)I

    move-result v5

    .line 120
    .local v5, "count":I
    new-instance v13, Ljava/lang/StringBuffer;

    invoke-direct {v13}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v13, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 121
    invoke-virtual {v13, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v13, v5}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-object v9, v13

    .line 122
    .local v9, "temp":Ljava/lang/StringBuffer;
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v13

    const/4 v14, 0x1

    sub-int/2addr v13, v14

    invoke-virtual {v9}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-interface {v6, v13, v14}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 123
    nop

    .end local v5    # "count":I
    .end local v9    # "temp":Ljava/lang/StringBuffer;
    goto :goto_2

    .line 128
    :cond_3
    sget-object v5, Lcom/sec/internal/ims/config/adapters/XmlParserAdapter;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v5, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 130
    .end local v0    # "attrName":Ljava/lang/String;
    .end local v10    # "attrValue":Ljava/lang/String;
    :cond_4
    :goto_2
    move-object/from16 v18, v3

    move/from16 v16, v4

    move-object v0, v7

    goto/16 :goto_6

    :cond_5
    const-string/jumbo v0, "parm"

    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_2
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    const-string v5, ","

    const/4 v13, 0x1

    if-eq v0, v13, :cond_7

    :try_start_3
    const-string/jumbo v0, "param"

    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-ne v0, v13, :cond_6

    goto :goto_3

    :cond_6
    move-object/from16 v18, v3

    move/from16 v16, v4

    move-object/from16 v19, v7

    goto/16 :goto_5

    :cond_7
    :goto_3
    const/4 v0, 0x2

    if-ne v12, v0, :cond_a

    .line 133
    invoke-interface {v3, v10}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v0

    sget-object v13, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v13}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 134
    .local v0, "attrName0":Ljava/lang/String;
    invoke-interface {v3, v10}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v10

    sget-object v13, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v10, v13}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    .line 135
    .local v10, "attrValue0":Ljava/lang/String;
    move/from16 v16, v4

    const/4 v13, 0x1

    .end local v4    # "eventType":I
    .local v16, "eventType":I
    invoke-interface {v3, v13}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v4

    sget-object v13, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v4, v13}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    .line 136
    .local v4, "attrName1":Ljava/lang/String;
    const/4 v13, 0x1

    invoke-interface {v3, v13}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v18

    move-object/from16 v13, v18

    .line 138
    .local v13, "attrValue1":Ljava/lang/String;
    move-object/from16 v18, v3

    .end local v3    # "xpp":Lorg/xmlpull/v1/XmlPullParser;
    .local v18, "xpp":Lorg/xmlpull/v1/XmlPullParser;
    const-string v3, "name"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    move-object/from16 v19, v7

    const/4 v7, 0x1

    .end local v7    # "unknownTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v19, "unknownTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-ne v3, v7, :cond_9

    const-string/jumbo v3, "value"

    .line 139
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-ne v3, v7, :cond_9

    .line 140
    invoke-interface {v6, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 141
    invoke-virtual {v1, v6, v9}, Lcom/sec/internal/ims/config/adapters/XmlParserAdapter;->convertList(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 143
    .local v3, "pathFull":Ljava/lang/String;
    sget-object v5, Lcom/sec/internal/ims/config/adapters/XmlParserAdapter;->LIST_TAG_NAME:Ljava/util/Map;

    invoke-virtual {v1, v6, v10, v5}, Lcom/sec/internal/ims/config/adapters/XmlParserAdapter;->checkListTag(Ljava/util/List;Ljava/lang/String;Ljava/util/Map;)Z

    move-result v5

    const/4 v7, 0x1

    if-ne v5, v7, :cond_8

    .line 144
    invoke-virtual {v1, v8, v3}, Lcom/sec/internal/ims/config/adapters/XmlParserAdapter;->increaseListTagCount(Ljava/util/Map;Ljava/lang/String;)I

    move-result v5

    .line 145
    .restart local v5    # "count":I
    new-instance v7, Ljava/lang/StringBuffer;

    invoke-direct {v7}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v7, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 146
    invoke-virtual {v7, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 147
    .local v7, "temp":Ljava/lang/StringBuffer;
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v14

    const/4 v15, 0x1

    sub-int/2addr v14, v15

    invoke-virtual {v7}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-interface {v6, v14, v15}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 148
    invoke-virtual {v1, v6, v9}, Lcom/sec/internal/ims/config/adapters/XmlParserAdapter;->convertList(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    move-object v3, v9

    .line 152
    .end local v5    # "count":I
    .end local v7    # "temp":Ljava/lang/StringBuffer;
    :cond_8
    invoke-interface {v2, v3, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 153
    nop

    .end local v3    # "pathFull":Ljava/lang/String;
    goto :goto_4

    .line 154
    :cond_9
    sget-object v3, Lcom/sec/internal/ims/config/adapters/XmlParserAdapter;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 158
    .end local v0    # "attrName0":Ljava/lang/String;
    .end local v4    # "attrName1":Ljava/lang/String;
    .end local v10    # "attrValue0":Ljava/lang/String;
    .end local v13    # "attrValue1":Ljava/lang/String;
    :goto_4
    move-object/from16 v0, v19

    goto :goto_6

    .line 130
    .end local v16    # "eventType":I
    .end local v18    # "xpp":Lorg/xmlpull/v1/XmlPullParser;
    .end local v19    # "unknownTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v3, "xpp":Lorg/xmlpull/v1/XmlPullParser;
    .local v4, "eventType":I
    .local v7, "unknownTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_a
    move-object/from16 v18, v3

    move/from16 v16, v4

    move-object/from16 v19, v7

    .line 159
    .end local v3    # "xpp":Lorg/xmlpull/v1/XmlPullParser;
    .end local v4    # "eventType":I
    .end local v7    # "unknownTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v16    # "eventType":I
    .restart local v18    # "xpp":Lorg/xmlpull/v1/XmlPullParser;
    .restart local v19    # "unknownTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :goto_5
    sget-object v0, Lcom/sec/internal/ims/config/adapters/XmlParserAdapter;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "unknown tag or count:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 160
    move-object/from16 v0, v19

    .end local v19    # "unknownTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v0, "unknownTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v0, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 161
    sget-object v3, Lcom/sec/internal/ims/config/adapters/XmlParserAdapter;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "unknownTags size:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 163
    .end local v11    # "tagName":Ljava/lang/String;
    .end local v12    # "attrCount":I
    :goto_6
    move/from16 v4, v16

    goto :goto_8

    .end local v16    # "eventType":I
    .end local v17    # "factory":Lorg/xmlpull/v1/XmlPullParserFactory;
    .end local v18    # "xpp":Lorg/xmlpull/v1/XmlPullParser;
    .local v0, "factory":Lorg/xmlpull/v1/XmlPullParserFactory;
    .restart local v3    # "xpp":Lorg/xmlpull/v1/XmlPullParser;
    .restart local v4    # "eventType":I
    .restart local v7    # "unknownTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_b
    move-object/from16 v17, v0

    move-object/from16 v18, v3

    move/from16 v16, v4

    move-object v0, v7

    .end local v3    # "xpp":Lorg/xmlpull/v1/XmlPullParser;
    .end local v4    # "eventType":I
    .end local v7    # "unknownTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v0, "unknownTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v16    # "eventType":I
    .restart local v17    # "factory":Lorg/xmlpull/v1/XmlPullParserFactory;
    .restart local v18    # "xpp":Lorg/xmlpull/v1/XmlPullParser;
    const/4 v3, 0x3

    .end local v16    # "eventType":I
    .restart local v4    # "eventType":I
    if-ne v4, v3, :cond_d

    .line 166
    invoke-interface/range {v18 .. v18}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v3

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v3, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    .line 167
    .local v3, "tagName":Ljava/lang/String;
    invoke-interface {v0, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_c

    .line 168
    sget-object v5, Lcom/sec/internal/ims/config/adapters/XmlParserAdapter;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v9, "size of Unknown Tags "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 169
    invoke-interface {v0, v3}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    goto :goto_7

    .line 171
    :cond_c
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v5

    const/4 v7, 0x1

    sub-int/2addr v5, v7

    invoke-interface {v6, v5}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 173
    .end local v3    # "tagName":Ljava/lang/String;
    :cond_d
    :goto_7
    nop

    .line 176
    :goto_8
    invoke-interface/range {v18 .. v18}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v3

    move v4, v3

    move-object/from16 v5, p1

    move-object v7, v0

    move-object/from16 v0, v17

    move-object/from16 v3, v18

    goto/16 :goto_0

    .line 178
    .end local v17    # "factory":Lorg/xmlpull/v1/XmlPullParserFactory;
    .end local v18    # "xpp":Lorg/xmlpull/v1/XmlPullParser;
    .local v0, "factory":Lorg/xmlpull/v1/XmlPullParserFactory;
    .local v3, "xpp":Lorg/xmlpull/v1/XmlPullParser;
    .restart local v7    # "unknownTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_e
    move-object/from16 v17, v0

    move-object/from16 v18, v3

    move-object v0, v7

    .end local v3    # "xpp":Lorg/xmlpull/v1/XmlPullParser;
    .end local v7    # "unknownTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v0, "unknownTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v17    # "factory":Lorg/xmlpull/v1/XmlPullParserFactory;
    .restart local v18    # "xpp":Lorg/xmlpull/v1/XmlPullParser;
    sget-object v3, Lcom/sec/internal/ims/config/adapters/XmlParserAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v5, "End document"

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    .line 183
    nop

    .end local v0    # "unknownTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v4    # "eventType":I
    .end local v6    # "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v8    # "listTagCount":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v18    # "xpp":Lorg/xmlpull/v1/XmlPullParser;
    goto :goto_9

    .line 181
    .end local v17    # "factory":Lorg/xmlpull/v1/XmlPullParserFactory;
    :catch_0
    move-exception v0

    .line 182
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_9

    .line 179
    .end local v0    # "e":Ljava/io/IOException;
    :catch_1
    move-exception v0

    .line 180
    .local v0, "e":Lorg/xmlpull/v1/XmlPullParserException;
    invoke-virtual {v0}, Lorg/xmlpull/v1/XmlPullParserException;->printStackTrace()V

    .line 183
    .end local v0    # "e":Lorg/xmlpull/v1/XmlPullParserException;
    nop

    .line 185
    :goto_9
    nop

    .line 186
    sget-object v0, Lcom/sec/internal/ims/config/adapters/XmlParserAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v3, "+++ parsed data"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 187
    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 188
    .local v3, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    sget-object v4, Lcom/sec/internal/ims/config/adapters/XmlParserAdapter;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "path:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ",value:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 189
    .end local v3    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    goto :goto_a

    .line 190
    :cond_f
    sget-object v0, Lcom/sec/internal/ims/config/adapters/XmlParserAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v3, "--- parsed data"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 192
    return-object v2
.end method
