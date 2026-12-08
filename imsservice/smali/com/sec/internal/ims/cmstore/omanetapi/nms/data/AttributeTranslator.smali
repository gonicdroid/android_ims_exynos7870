.class public Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
.super Ljava/lang/Object;
.source "AttributeTranslator.java"

# interfaces
.implements Lcom/sec/internal/ims/cmstore/interfaces/IMessageAttributeInterface;


# instance fields
.field private mAttributeList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/internal/omanetapi/nms/data/Attribute;",
            ">;"
        }
    .end annotation
.end field

.field private mMessageAttributeRegistration:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    nop

    .line 16
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->getMessageAttributeRegistration()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    .line 17
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mAttributeList:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getAttributeList()Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .locals 2

    .line 20
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mAttributeList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Lcom/sec/internal/omanetapi/nms/data/Attribute;

    .line 21
    .local v0, "list":[Lcom/sec/internal/omanetapi/nms/data/Attribute;
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mAttributeList:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    move-object v0, v1

    check-cast v0, [Lcom/sec/internal/omanetapi/nms/data/Attribute;

    .line 22
    new-instance v1, Lcom/sec/internal/omanetapi/nms/data/AttributeList;

    invoke-direct {v1}, Lcom/sec/internal/omanetapi/nms/data/AttributeList;-><init>()V

    .line 23
    .local v1, "attrList":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    iput-object v0, v1, Lcom/sec/internal/omanetapi/nms/data/AttributeList;->attribute:[Lcom/sec/internal/omanetapi/nms/data/Attribute;

    .line 24
    return-object v1
.end method

.method public setBCC([Ljava/lang/String;)V
    .locals 3
    .param p1, "value"    # [Ljava/lang/String;

    .line 86
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    const-string v1, "$BCC"

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 92
    return-void

    .line 95
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 96
    .local v0, "key":Ljava/lang/String;
    new-instance v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;

    invoke-direct {v1}, Lcom/sec/internal/omanetapi/nms/data/Attribute;-><init>()V

    .line 97
    .local v1, "attr":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    iput-object v0, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->name:Ljava/lang/String;

    .line 98
    iput-object p1, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->value:[Ljava/lang/String;

    .line 100
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mAttributeList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 101
    return-void
.end method

.method public setCC([Ljava/lang/String;)V
    .locals 3
    .param p1, "value"    # [Ljava/lang/String;

    .line 105
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    const-string v1, "$CC"

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 111
    return-void

    .line 114
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 115
    .local v0, "key":Ljava/lang/String;
    new-instance v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;

    invoke-direct {v1}, Lcom/sec/internal/omanetapi/nms/data/Attribute;-><init>()V

    .line 116
    .local v1, "attr":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    iput-object v0, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->name:Ljava/lang/String;

    .line 117
    iput-object p1, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->value:[Ljava/lang/String;

    .line 119
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mAttributeList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 120
    return-void
.end method

.method public setClientCorrelator([Ljava/lang/String;)V
    .locals 3
    .param p1, "value"    # [Ljava/lang/String;

    .line 257
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    const-string v1, "$CLIENT$CORRELATOR"

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 263
    return-void

    .line 266
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 267
    .local v0, "key":Ljava/lang/String;
    new-instance v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;

    invoke-direct {v1}, Lcom/sec/internal/omanetapi/nms/data/Attribute;-><init>()V

    .line 268
    .local v1, "attr":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    iput-object v0, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->name:Ljava/lang/String;

    .line 269
    iput-object p1, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->value:[Ljava/lang/String;

    .line 271
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mAttributeList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 272
    return-void
.end method

.method public setContentDuration([Ljava/lang/String;)V
    .locals 3
    .param p1, "value"    # [Ljava/lang/String;

    .line 472
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    const-string v1, "$CONTENT$DURATION"

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 479
    return-void

    .line 482
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 483
    .local v0, "key":Ljava/lang/String;
    new-instance v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;

    invoke-direct {v1}, Lcom/sec/internal/omanetapi/nms/data/Attribute;-><init>()V

    .line 484
    .local v1, "attr":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    iput-object v0, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->name:Ljava/lang/String;

    .line 485
    iput-object p1, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->value:[Ljava/lang/String;

    .line 487
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mAttributeList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 488
    return-void
.end method

.method public setContentType([Ljava/lang/String;)V
    .locals 3
    .param p1, "value"    # [Ljava/lang/String;

    .line 276
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    const-string v1, "$CONTENT$TYPE"

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 281
    return-void

    .line 284
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 285
    .local v0, "key":Ljava/lang/String;
    new-instance v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;

    invoke-direct {v1}, Lcom/sec/internal/omanetapi/nms/data/Attribute;-><init>()V

    .line 286
    .local v1, "attr":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    iput-object v0, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->name:Ljava/lang/String;

    .line 287
    iput-object p1, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->value:[Ljava/lang/String;

    .line 289
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mAttributeList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 290
    return-void
.end method

.method public setConversationId([Ljava/lang/String;)V
    .locals 3
    .param p1, "value"    # [Ljava/lang/String;

    .line 294
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    const-string v1, "$CONVERSATION$ID"

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 300
    return-void

    .line 303
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 304
    .local v0, "key":Ljava/lang/String;
    new-instance v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;

    invoke-direct {v1}, Lcom/sec/internal/omanetapi/nms/data/Attribute;-><init>()V

    .line 305
    .local v1, "attr":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    iput-object v0, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->name:Ljava/lang/String;

    .line 306
    iput-object p1, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->value:[Ljava/lang/String;

    .line 308
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mAttributeList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 309
    return-void
.end method

.method public setCpmGroup([Ljava/lang/String;)V
    .locals 3
    .param p1, "value"    # [Ljava/lang/String;

    .line 238
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    const-string v1, "$IS$CPM$GROUP"

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 244
    return-void

    .line 247
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 248
    .local v0, "key":Ljava/lang/String;
    new-instance v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;

    invoke-direct {v1}, Lcom/sec/internal/omanetapi/nms/data/Attribute;-><init>()V

    .line 249
    .local v1, "attr":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    iput-object v0, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->name:Ljava/lang/String;

    .line 250
    iput-object p1, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->value:[Ljava/lang/String;

    .line 252
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mAttributeList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 253
    return-void
.end method

.method public setDate([Ljava/lang/String;)V
    .locals 3
    .param p1, "value"    # [Ljava/lang/String;

    .line 29
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    const-string v1, "$DATE"

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 35
    return-void

    .line 38
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 39
    .local v0, "key":Ljava/lang/String;
    new-instance v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;

    invoke-direct {v1}, Lcom/sec/internal/omanetapi/nms/data/Attribute;-><init>()V

    .line 40
    .local v1, "attr":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    iput-object v0, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->name:Ljava/lang/String;

    .line 41
    iput-object p1, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->value:[Ljava/lang/String;

    .line 43
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mAttributeList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 44
    return-void
.end method

.method public setDirection([Ljava/lang/String;)V
    .locals 3
    .param p1, "value"    # [Ljava/lang/String;

    .line 124
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    const-string v1, "$DIRECTION"

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 130
    return-void

    .line 133
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 134
    .local v0, "key":Ljava/lang/String;
    new-instance v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;

    invoke-direct {v1}, Lcom/sec/internal/omanetapi/nms/data/Attribute;-><init>()V

    .line 135
    .local v1, "attr":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    iput-object v0, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->name:Ljava/lang/String;

    .line 136
    iput-object p1, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->value:[Ljava/lang/String;

    .line 138
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mAttributeList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 139
    return-void
.end method

.method public setDispositionOriginalMessageID([Ljava/lang/String;)V
    .locals 3
    .param p1, "value"    # [Ljava/lang/String;

    .line 352
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    const-string v1, "$DISPOSITION$ORIGINAL$MESSAGEID"

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 359
    return-void

    .line 362
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 363
    .local v0, "key":Ljava/lang/String;
    new-instance v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;

    invoke-direct {v1}, Lcom/sec/internal/omanetapi/nms/data/Attribute;-><init>()V

    .line 364
    .local v1, "attr":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    iput-object v0, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->name:Ljava/lang/String;

    .line 365
    iput-object p1, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->value:[Ljava/lang/String;

    .line 367
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mAttributeList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 368
    return-void
.end method

.method public setDispositionOriginalTo([Ljava/lang/String;)V
    .locals 3
    .param p1, "value"    # [Ljava/lang/String;

    .line 372
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    const-string v1, "$DISPOSITION$ORIGINAL$TO"

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 379
    return-void

    .line 382
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 383
    .local v0, "key":Ljava/lang/String;
    new-instance v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;

    invoke-direct {v1}, Lcom/sec/internal/omanetapi/nms/data/Attribute;-><init>()V

    .line 384
    .local v1, "attr":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    iput-object v0, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->name:Ljava/lang/String;

    .line 385
    iput-object p1, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->value:[Ljava/lang/String;

    .line 387
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mAttributeList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 388
    return-void
.end method

.method public setDispositionStatus([Ljava/lang/String;)V
    .locals 3
    .param p1, "value"    # [Ljava/lang/String;

    .line 313
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    const-string v1, "$DISPOSITION$STATUS"

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 320
    return-void

    .line 323
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 324
    .local v0, "key":Ljava/lang/String;
    new-instance v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;

    invoke-direct {v1}, Lcom/sec/internal/omanetapi/nms/data/Attribute;-><init>()V

    .line 325
    .local v1, "attr":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    iput-object v0, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->name:Ljava/lang/String;

    .line 326
    iput-object p1, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->value:[Ljava/lang/String;

    .line 328
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mAttributeList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 329
    return-void
.end method

.method public setDispositionType([Ljava/lang/String;)V
    .locals 3
    .param p1, "value"    # [Ljava/lang/String;

    .line 333
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    const-string v1, "$DISPOSITION$TYPE"

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 339
    return-void

    .line 342
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 343
    .local v0, "key":Ljava/lang/String;
    new-instance v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;

    invoke-direct {v1}, Lcom/sec/internal/omanetapi/nms/data/Attribute;-><init>()V

    .line 344
    .local v1, "attr":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    iput-object v0, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->name:Ljava/lang/String;

    .line 345
    iput-object p1, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->value:[Ljava/lang/String;

    .line 347
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mAttributeList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 348
    return-void
.end method

.method public setEmailAddress([Ljava/lang/String;)V
    .locals 3
    .param p1, "value"    # [Ljava/lang/String;

    .line 492
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    const-string v1, "$EMAILADDRESS"

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 499
    return-void

    .line 502
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 503
    .local v0, "key":Ljava/lang/String;
    new-instance v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;

    invoke-direct {v1}, Lcom/sec/internal/omanetapi/nms/data/Attribute;-><init>()V

    .line 504
    .local v1, "attr":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    iput-object v0, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->name:Ljava/lang/String;

    .line 505
    iput-object p1, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->value:[Ljava/lang/String;

    .line 507
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mAttributeList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 508
    return-void
.end method

.method public setFrom([Ljava/lang/String;)V
    .locals 3
    .param p1, "value"    # [Ljava/lang/String;

    .line 48
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    const-string v1, "$FROM"

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 54
    return-void

    .line 57
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 58
    .local v0, "key":Ljava/lang/String;
    new-instance v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;

    invoke-direct {v1}, Lcom/sec/internal/omanetapi/nms/data/Attribute;-><init>()V

    .line 59
    .local v1, "attr":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    iput-object v0, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->name:Ljava/lang/String;

    .line 60
    iput-object p1, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->value:[Ljava/lang/String;

    .line 62
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mAttributeList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 63
    return-void
.end method

.method public setGreetingType([Ljava/lang/String;)V
    .locals 3
    .param p1, "value"    # [Ljava/lang/String;

    .line 452
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    const-string v1, "$X$CNS$GREETING$TYPE"

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 459
    return-void

    .line 462
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 463
    .local v0, "key":Ljava/lang/String;
    new-instance v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;

    invoke-direct {v1}, Lcom/sec/internal/omanetapi/nms/data/Attribute;-><init>()V

    .line 464
    .local v1, "attr":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    iput-object v0, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->name:Ljava/lang/String;

    .line 465
    iput-object p1, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->value:[Ljava/lang/String;

    .line 467
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mAttributeList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 468
    return-void
.end method

.method public setMessageContext([Ljava/lang/String;)V
    .locals 3
    .param p1, "value"    # [Ljava/lang/String;

    .line 143
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    const-string v1, "$MESSAGE$CONTEXT"

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 149
    return-void

    .line 152
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 153
    .local v0, "key":Ljava/lang/String;
    new-instance v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;

    invoke-direct {v1}, Lcom/sec/internal/omanetapi/nms/data/Attribute;-><init>()V

    .line 154
    .local v1, "attr":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    iput-object v0, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->name:Ljava/lang/String;

    .line 155
    iput-object p1, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->value:[Ljava/lang/String;

    .line 157
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mAttributeList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 158
    return-void
.end method

.method public setMessageId([Ljava/lang/String;)V
    .locals 3
    .param p1, "value"    # [Ljava/lang/String;

    .line 200
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    const-string v1, "$MESSAGE$ID"

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 206
    return-void

    .line 209
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 210
    .local v0, "key":Ljava/lang/String;
    new-instance v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;

    invoke-direct {v1}, Lcom/sec/internal/omanetapi/nms/data/Attribute;-><init>()V

    .line 211
    .local v1, "attr":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    iput-object v0, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->name:Ljava/lang/String;

    .line 212
    iput-object p1, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->value:[Ljava/lang/String;

    .line 214
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mAttributeList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 215
    return-void
.end method

.method public setMimeVersion([Ljava/lang/String;)V
    .locals 3
    .param p1, "value"    # [Ljava/lang/String;

    .line 219
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    const-string v1, "$MIME$VERSION"

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 225
    return-void

    .line 228
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 229
    .local v0, "key":Ljava/lang/String;
    new-instance v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;

    invoke-direct {v1}, Lcom/sec/internal/omanetapi/nms/data/Attribute;-><init>()V

    .line 230
    .local v1, "attr":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    iput-object v0, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->name:Ljava/lang/String;

    .line 231
    iput-object p1, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->value:[Ljava/lang/String;

    .line 233
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mAttributeList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 234
    return-void
.end method

.method public setOldPwd([Ljava/lang/String;)V
    .locals 3
    .param p1, "value"    # [Ljava/lang/String;

    .line 432
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    const-string v1, "$OLD$PWD"

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 439
    return-void

    .line 442
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 443
    .local v0, "key":Ljava/lang/String;
    new-instance v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;

    invoke-direct {v1}, Lcom/sec/internal/omanetapi/nms/data/Attribute;-><init>()V

    .line 444
    .local v1, "attr":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    iput-object v0, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->name:Ljava/lang/String;

    .line 445
    iput-object p1, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->value:[Ljava/lang/String;

    .line 447
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mAttributeList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 448
    return-void
.end method

.method public setOpenGroup([Ljava/lang/String;)V
    .locals 3
    .param p1, "value"    # [Ljava/lang/String;

    .line 181
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    const-string v1, "$IS$OPEN$GROUP"

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 187
    return-void

    .line 190
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 191
    .local v0, "key":Ljava/lang/String;
    new-instance v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;

    invoke-direct {v1}, Lcom/sec/internal/omanetapi/nms/data/Attribute;-><init>()V

    .line 192
    .local v1, "attr":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    iput-object v0, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->name:Ljava/lang/String;

    .line 193
    iput-object p1, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->value:[Ljava/lang/String;

    .line 195
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mAttributeList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 196
    return-void
.end method

.method public setPwd([Ljava/lang/String;)V
    .locals 3
    .param p1, "value"    # [Ljava/lang/String;

    .line 412
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    const-string v1, "$PWD"

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 419
    return-void

    .line 422
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 423
    .local v0, "key":Ljava/lang/String;
    new-instance v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;

    invoke-direct {v1}, Lcom/sec/internal/omanetapi/nms/data/Attribute;-><init>()V

    .line 424
    .local v1, "attr":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    iput-object v0, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->name:Ljava/lang/String;

    .line 425
    iput-object p1, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->value:[Ljava/lang/String;

    .line 427
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mAttributeList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 428
    return-void
.end method

.method public setReportRequested([Ljava/lang/String;)V
    .locals 3
    .param p1, "value"    # [Ljava/lang/String;

    .line 392
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    const-string v1, "$REPORT$REQUESTED"

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 399
    return-void

    .line 402
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 403
    .local v0, "key":Ljava/lang/String;
    new-instance v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;

    invoke-direct {v1}, Lcom/sec/internal/omanetapi/nms/data/Attribute;-><init>()V

    .line 404
    .local v1, "attr":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    iput-object v0, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->name:Ljava/lang/String;

    .line 405
    iput-object p1, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->value:[Ljava/lang/String;

    .line 407
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mAttributeList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 408
    return-void
.end method

.method public setSubject([Ljava/lang/String;)V
    .locals 3
    .param p1, "value"    # [Ljava/lang/String;

    .line 162
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    const-string v1, "$SUBJECT"

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 168
    return-void

    .line 171
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 172
    .local v0, "key":Ljava/lang/String;
    new-instance v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;

    invoke-direct {v1}, Lcom/sec/internal/omanetapi/nms/data/Attribute;-><init>()V

    .line 173
    .local v1, "attr":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    iput-object v0, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->name:Ljava/lang/String;

    .line 174
    iput-object p1, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->value:[Ljava/lang/String;

    .line 176
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mAttributeList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 177
    return-void
.end method

.method public setTo([Ljava/lang/String;)V
    .locals 3
    .param p1, "value"    # [Ljava/lang/String;

    .line 67
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    const-string v1, "$TO"

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 73
    return-void

    .line 76
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 77
    .local v0, "key":Ljava/lang/String;
    new-instance v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;

    invoke-direct {v1}, Lcom/sec/internal/omanetapi/nms/data/Attribute;-><init>()V

    .line 78
    .local v1, "attr":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    iput-object v0, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->name:Ljava/lang/String;

    .line 79
    iput-object p1, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->value:[Ljava/lang/String;

    .line 81
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mAttributeList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 82
    return-void
.end method

.method public setVVMOn([Ljava/lang/String;)V
    .locals 3
    .param p1, "value"    # [Ljava/lang/String;

    .line 512
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    const-string v1, "$VVMOn"

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 518
    return-void

    .line 521
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mMessageAttributeRegistration:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 522
    .local v0, "key":Ljava/lang/String;
    new-instance v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;

    invoke-direct {v1}, Lcom/sec/internal/omanetapi/nms/data/Attribute;-><init>()V

    .line 523
    .local v1, "attr":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    iput-object v0, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->name:Ljava/lang/String;

    .line 524
    iput-object p1, v1, Lcom/sec/internal/omanetapi/nms/data/Attribute;->value:[Ljava/lang/String;

    .line 526
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->mAttributeList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 527
    return-void
.end method
