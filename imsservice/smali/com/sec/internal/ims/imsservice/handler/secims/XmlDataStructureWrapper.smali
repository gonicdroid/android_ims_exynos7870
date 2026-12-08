.class public final Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;
.super Ljava/lang/Object;
.source "XmlDataStructureWrapper.java"


# static fields
.field private static final CAP_AVAILABLE:Ljava/lang/String; = "true"

.field private static final CAP_SUPPORTED:Ljava/lang/String; = "supported"

.field private static final CAP_UNAVAILABLE:Ljava/lang/String; = "false"

.field private static final DEVICE_CAP_MOBILITY:Ljava/lang/String; = "mobility"

.field private static final IDTYPE_ID:Ljava/lang/String; = "id"

.field private static final IDTYPE_INDEX:Ljava/lang/String; = "index"

.field private static final LANGUAGE:Ljava/lang/String; = "lang"

.field private static final LOG_TAG:Ljava/lang/String; = "XDM-WRAPPER"

.field private static final MEDIA_CAP_AUDIO:Ljava/lang/String; = "audio"

.field private static final MEDIA_CAP_DUPLEX:Ljava/lang/String; = "duplex"

.field private static final MEDIA_CAP_FULL_DUPLEX:Ljava/lang/String; = "full"

.field private static final MEDIA_CAP_VIDEO:Ljava/lang/String; = "video"

.field private static final RANDOM_ID_LEN:I = 0xa

.field private static final XML_NS:Ljava/lang/String; = "xml"

.field private static mMediaCapabilities:Landroid/util/LongSparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LongSparseArray<",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 16

    .line 98
    new-instance v0, Landroid/util/LongSparseArray;

    invoke-direct {v0}, Landroid/util/LongSparseArray;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;->mMediaCapabilities:Landroid/util/LongSparseArray;

    .line 102
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;->mMediaCapabilities:Landroid/util/LongSparseArray;

    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_MMTEL:I

    int-to-long v1, v1

    const/4 v3, 0x3

    new-array v4, v3, [Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    new-instance v5, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string v6, "audio"

    const-string/jumbo v7, "true"

    invoke-direct {v5, v6, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v8, 0x0

    aput-object v5, v4, v8

    new-instance v5, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string v9, "false"

    const-string/jumbo v10, "video"

    invoke-direct {v5, v10, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v11, 0x1

    aput-object v5, v4, v11

    new-instance v5, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string v12, "full"

    invoke-direct {v5, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    new-instance v13, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string/jumbo v14, "supported"

    invoke-direct {v13, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 107
    invoke-virtual {v5, v13}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setParent(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v5

    new-instance v13, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string v15, "duplex"

    invoke-direct {v13, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 108
    invoke-virtual {v5, v13}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setParent(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v5

    const/4 v13, 0x2

    aput-object v5, v4, v13

    .line 104
    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    .line 102
    invoke-virtual {v0, v1, v2, v4}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    .line 112
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;->mMediaCapabilities:Landroid/util/LongSparseArray;

    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_MMTEL_VIDEO:I

    int-to-long v1, v1

    new-array v4, v3, [Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    new-instance v5, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    invoke-direct {v5, v6, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v5, v4, v8

    new-instance v5, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    invoke-direct {v5, v10, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v5, v4, v11

    new-instance v5, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    invoke-direct {v5, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    new-instance v11, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    invoke-direct {v11, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 117
    invoke-virtual {v5, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setParent(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v5

    new-instance v11, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    invoke-direct {v11, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 118
    invoke-virtual {v5, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setParent(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v5

    aput-object v5, v4, v13

    .line 114
    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    .line 112
    invoke-virtual {v0, v1, v2, v4}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    .line 122
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;->mMediaCapabilities:Landroid/util/LongSparseArray;

    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_IPCALL:I

    int-to-long v1, v1

    new-array v4, v3, [Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    new-instance v5, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    invoke-direct {v5, v6, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v5, v4, v8

    new-instance v5, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    invoke-direct {v5, v10, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v9, 0x1

    aput-object v5, v4, v9

    new-instance v5, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    invoke-direct {v5, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    new-instance v9, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    invoke-direct {v9, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 127
    invoke-virtual {v5, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setParent(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v5

    new-instance v9, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    invoke-direct {v9, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 128
    invoke-virtual {v5, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setParent(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v5

    aput-object v5, v4, v13

    .line 124
    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    .line 122
    invoke-virtual {v0, v1, v2, v4}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    .line 132
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;->mMediaCapabilities:Landroid/util/LongSparseArray;

    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_IPCALL_VIDEO:I

    int-to-long v1, v1

    new-array v4, v3, [Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    new-instance v5, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    invoke-direct {v5, v6, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v5, v4, v8

    new-instance v5, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    invoke-direct {v5, v10, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v9, 0x1

    aput-object v5, v4, v9

    new-instance v5, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    invoke-direct {v5, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    new-instance v9, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    invoke-direct {v9, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 137
    invoke-virtual {v5, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setParent(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v5

    new-instance v9, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    invoke-direct {v9, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 138
    invoke-virtual {v5, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setParent(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v5

    aput-object v5, v4, v13

    .line 134
    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    .line 132
    invoke-virtual {v0, v1, v2, v4}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    .line 142
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;->mMediaCapabilities:Landroid/util/LongSparseArray;

    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_IPCALL_VIDEO_ONLY:I

    int-to-long v1, v1

    new-array v3, v3, [Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    new-instance v4, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    invoke-direct {v4, v6, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v4, v3, v8

    new-instance v4, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    invoke-direct {v4, v10, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v5, 0x1

    aput-object v4, v3, v5

    new-instance v4, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    invoke-direct {v4, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    new-instance v5, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    invoke-direct {v5, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 147
    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setParent(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v4

    new-instance v5, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    invoke-direct {v5, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 148
    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setParent(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v4

    aput-object v4, v3, v13

    .line 144
    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    .line 142
    invoke-virtual {v0, v1, v2, v3}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    .line 151
    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    return-void
.end method

.method public static getAddressBookElement(Ljava/util/List;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/scab/Contact;",
            ">;)",
            "Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;"
        }
    .end annotation

    .line 169
    .local p0, "contacts":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/scab/Contact;>;"
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string v1, "address-book"

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 170
    const-string/jumbo v1, "xmlns:xsi"

    const-string v2, "http://www.w3.org/2001/XMLSchema-instance"

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v0

    .line 171
    const-string/jumbo v1, "xmlns"

    const-string/jumbo v2, "urn:oma:xml:cab:ab"

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v0

    .line 172
    const-string/jumbo v1, "xmlns:pcc"

    const-string/jumbo v2, "urn:oma:xml:cab:pcc"

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v0

    .line 173
    .local v0, "parent":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    invoke-static {p0}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;->getContactsElement(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElements(Ljava/util/List;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 174
    return-object v0
.end method

.method public static getCommunicateAddressElement(Lcom/sec/internal/ims/scab/Contact;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    .locals 2
    .param p0, "contact"    # Lcom/sec/internal/ims/scab/Contact;

    .line 340
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string v1, "comm-addr"

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 341
    .local v0, "parent":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    invoke-static {p0}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;->getContactEmailElements(Lcom/sec/internal/ims/scab/Contact;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElements(Ljava/util/List;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 342
    invoke-static {p0}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;->getContactPhoneNumberElements(Lcom/sec/internal/ims/scab/Contact;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElements(Ljava/util/List;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 343
    return-object v0
.end method

.method public static getContactAddressElement(Lcom/sec/internal/ims/scab/Contact;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    .locals 10
    .param p0, "contact"    # Lcom/sec/internal/ims/scab/Contact;

    .line 276
    const/4 v0, 0x0

    .line 277
    .local v0, "contactAddr":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    iget-object v1, p0, Lcom/sec/internal/ims/scab/Contact;->mAddresses:Ljava/util/List;

    if-eqz v1, :cond_9

    iget-object v1, p0, Lcom/sec/internal/ims/scab/Contact;->mAddresses:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_9

    .line 278
    new-instance v1, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string v2, "address"

    invoke-direct {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    move-object v0, v1

    .line 279
    iget-object v1, p0, Lcom/sec/internal/ims/scab/Contact;->mAddresses:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/scab/Contact$Address;

    .line 280
    .local v2, "address":Lcom/sec/internal/ims/scab/Contact$Address;
    new-instance v3, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string v4, "address-entry"

    invoke-direct {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 282
    const/16 v4, 0xa

    invoke-static {v4, v4}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateString(II)Ljava/lang/String;

    move-result-object v4

    .line 281
    const-string v5, "index"

    invoke-virtual {v3, v5, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v3

    .line 283
    .local v3, "addressEntry":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    iget-object v4, v2, Lcom/sec/internal/ims/scab/Contact$Address;->mType:Ljava/lang/String;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;->validString(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 284
    iget-object v4, v2, Lcom/sec/internal/ims/scab/Contact$Address;->mType:Ljava/lang/String;

    const-string v5, "addr-type"

    invoke-virtual {v3, v5, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 286
    :cond_0
    iget-object v4, v2, Lcom/sec/internal/ims/scab/Contact$Address;->mLabel:Ljava/lang/String;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;->validString(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 287
    new-instance v4, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    iget-object v5, v2, Lcom/sec/internal/ims/scab/Contact$Address;->mLabel:Ljava/lang/String;

    const-string v6, "label"

    invoke-direct {v4, v6, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 289
    :cond_1
    iget-object v4, v2, Lcom/sec/internal/ims/scab/Contact$Address;->mFormattedAddress:Ljava/lang/String;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;->validString(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 290
    new-instance v4, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    iget-object v5, v2, Lcom/sec/internal/ims/scab/Contact$Address;->mFormattedAddress:Ljava/lang/String;

    .line 292
    const-string v6, "\\r\\n|\\r|\\n"

    const-string v7, " "

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "addr-string"

    invoke-direct {v4, v6, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 290
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 293
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "dekst "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v2, Lcom/sec/internal/ims/scab/Contact$Address;->mFormattedAddress:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "XDM-WRAPPER"

    invoke-static {v5, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 295
    :cond_2
    const/4 v4, 0x1

    .line 296
    .local v4, "empty":Z
    new-instance v5, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string v6, "addr-details"

    invoke-direct {v5, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 297
    .local v5, "addressDetails":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    iget-object v6, v2, Lcom/sec/internal/ims/scab/Contact$Address;->mCountry:Ljava/lang/String;

    invoke-static {v6}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;->validString(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 298
    new-instance v6, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    iget-object v7, v2, Lcom/sec/internal/ims/scab/Contact$Address;->mCountry:Ljava/lang/String;

    const-string v8, "country"

    invoke-direct {v6, v8, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 299
    const/4 v4, 0x0

    .line 301
    :cond_3
    iget-object v6, v2, Lcom/sec/internal/ims/scab/Contact$Address;->mRegion:Ljava/lang/String;

    invoke-static {v6}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;->validString(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 302
    new-instance v6, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string/jumbo v7, "region"

    invoke-direct {v6, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    new-instance v7, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    iget-object v8, v2, Lcom/sec/internal/ims/scab/Contact$Address;->mRegion:Ljava/lang/String;

    const-string/jumbo v9, "region-name"

    invoke-direct {v7, v9, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 304
    const-string/jumbo v8, "region-type"

    const-string v9, "State"

    invoke-virtual {v7, v8, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v7

    .line 303
    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v6

    .line 302
    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 307
    const/4 v4, 0x0

    .line 309
    :cond_4
    iget-object v6, v2, Lcom/sec/internal/ims/scab/Contact$Address;->mCity:Ljava/lang/String;

    invoke-static {v6}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;->validString(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 310
    new-instance v6, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string v7, "locality"

    invoke-direct {v6, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    new-instance v7, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    iget-object v8, v2, Lcom/sec/internal/ims/scab/Contact$Address;->mCity:Ljava/lang/String;

    const-string v9, "locality-name"

    invoke-direct {v7, v9, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 312
    const-string v8, "locality-type"

    const-string v9, "City"

    invoke-virtual {v7, v8, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v7

    .line 311
    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v6

    .line 310
    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 315
    const/4 v4, 0x0

    .line 317
    :cond_5
    iget-object v6, v2, Lcom/sec/internal/ims/scab/Contact$Address;->mStreet:Ljava/lang/String;

    invoke-static {v6}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;->validString(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_6

    .line 318
    new-instance v6, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string/jumbo v7, "street"

    invoke-direct {v6, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    new-instance v7, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    iget-object v8, v2, Lcom/sec/internal/ims/scab/Contact$Address;->mStreet:Ljava/lang/String;

    const-string/jumbo v9, "str-name"

    invoke-direct {v7, v9, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 319
    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v6

    .line 318
    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 321
    const/4 v4, 0x0

    .line 323
    :cond_6
    iget-object v6, v2, Lcom/sec/internal/ims/scab/Contact$Address;->mPostcode:Ljava/lang/String;

    invoke-static {v6}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;->validString(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_7

    .line 324
    new-instance v6, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string/jumbo v7, "post-code"

    invoke-direct {v6, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    new-instance v7, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    iget-object v8, v2, Lcom/sec/internal/ims/scab/Contact$Address;->mPostcode:Ljava/lang/String;

    const-string/jumbo v9, "post-code-main"

    invoke-direct {v7, v9, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 325
    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v6

    .line 324
    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 327
    const/4 v4, 0x0

    .line 329
    :cond_7
    if-nez v4, :cond_8

    .line 330
    invoke-virtual {v3, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 332
    :cond_8
    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 333
    .end local v2    # "address":Lcom/sec/internal/ims/scab/Contact$Address;
    .end local v3    # "addressEntry":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    .end local v4    # "empty":Z
    .end local v5    # "addressDetails":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    goto/16 :goto_0

    .line 336
    :cond_9
    return-object v0
.end method

.method public static getContactElement(Lcom/sec/internal/ims/scab/Contact;Z)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    .locals 3
    .param p0, "contact"    # Lcom/sec/internal/ims/scab/Contact;
    .param p1, "namespace"    # Z

    .line 191
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string v1, "contact"

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 192
    .local v0, "parent":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    if-eqz p1, :cond_0

    .line 193
    const-string/jumbo v1, "xmlns:pcc"

    const-string/jumbo v2, "urn:oma:xml:cab:pcc"

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 194
    const-string/jumbo v1, "xmlns"

    const-string/jumbo v2, "urn:oma:xml:cab:ab"

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 196
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/scab/Contact;->mRawContactId:Ljava/lang/String;

    const-string v2, "id"

    invoke-virtual {v0, v2, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 197
    invoke-static {p0}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;->getPersonDetailsElement(Lcom/sec/internal/ims/scab/Contact;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 198
    return-object v0
.end method

.method public static getContactEmailElements(Lcom/sec/internal/ims/scab/Contact;)Ljava/util/List;
    .locals 7
    .param p0, "contact"    # Lcom/sec/internal/ims/scab/Contact;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/scab/Contact;",
            ")",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;",
            ">;"
        }
    .end annotation

    .line 347
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 348
    .local v0, "contactEmailElements":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;>;"
    iget-object v1, p0, Lcom/sec/internal/ims/scab/Contact;->mContactEmails:Ljava/util/List;

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/sec/internal/ims/scab/Contact;->mContactEmails:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_3

    .line 349
    iget-object v1, p0, Lcom/sec/internal/ims/scab/Contact;->mContactEmails:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/scab/Contact$ContactEmail;

    .line 350
    .local v2, "email":Lcom/sec/internal/ims/scab/Contact$ContactEmail;
    new-instance v3, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string/jumbo v4, "uri-entry"

    invoke-direct {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 352
    const/16 v4, 0xa

    invoke-static {v4, v4}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateString(II)Ljava/lang/String;

    move-result-object v4

    .line 351
    const-string v5, "index"

    invoke-virtual {v3, v5, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v3

    .line 353
    .local v3, "uriEntry":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    iget-object v4, v2, Lcom/sec/internal/ims/scab/Contact$ContactEmail;->mType:Ljava/lang/String;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;->validString(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 354
    iget-object v4, v2, Lcom/sec/internal/ims/scab/Contact$ContactEmail;->mType:Ljava/lang/String;

    const-string v5, "addr-uri-type"

    invoke-virtual {v3, v5, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 356
    :cond_0
    iget-object v4, v2, Lcom/sec/internal/ims/scab/Contact$ContactEmail;->mLabel:Ljava/lang/String;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;->validString(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 357
    new-instance v4, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    iget-object v5, v2, Lcom/sec/internal/ims/scab/Contact$ContactEmail;->mLabel:Ljava/lang/String;

    const-string v6, "label"

    invoke-direct {v4, v6, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 359
    :cond_1
    iget-object v4, v2, Lcom/sec/internal/ims/scab/Contact$ContactEmail;->mUri:Ljava/lang/String;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;->validString(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 360
    new-instance v4, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    iget-object v5, v2, Lcom/sec/internal/ims/scab/Contact$ContactEmail;->mUri:Ljava/lang/String;

    const-string v6, "addr-uri"

    invoke-direct {v4, v6, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 362
    :cond_2
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 363
    .end local v2    # "email":Lcom/sec/internal/ims/scab/Contact$ContactEmail;
    .end local v3    # "uriEntry":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    goto :goto_0

    .line 366
    :cond_3
    return-object v0
.end method

.method public static getContactNameElement(Lcom/sec/internal/ims/scab/Contact;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    .locals 7
    .param p0, "contact"    # Lcom/sec/internal/ims/scab/Contact;

    .line 236
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string v1, "name-entry"

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 238
    const/16 v1, 0xa

    invoke-static {v1, v1}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateString(II)Ljava/lang/String;

    move-result-object v2

    .line 237
    const-string v3, "index"

    invoke-virtual {v0, v3, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v0

    .line 239
    .local v0, "nameEntry":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    const/4 v2, 0x1

    .line 240
    .local v2, "empty":Z
    iget-object v4, p0, Lcom/sec/internal/ims/scab/Contact;->mTitle:Ljava/lang/String;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;->validString(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 241
    new-instance v4, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    iget-object v5, p0, Lcom/sec/internal/ims/scab/Contact;->mTitle:Ljava/lang/String;

    const-string/jumbo v6, "title"

    invoke-direct {v4, v6, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 242
    const/4 v2, 0x0

    .line 244
    :cond_0
    iget-object v4, p0, Lcom/sec/internal/ims/scab/Contact;->mGivenName:Ljava/lang/String;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;->validString(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 245
    new-instance v4, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    iget-object v5, p0, Lcom/sec/internal/ims/scab/Contact;->mGivenName:Ljava/lang/String;

    const-string v6, "given"

    invoke-direct {v4, v6, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 246
    const/4 v2, 0x0

    .line 248
    :cond_1
    iget-object v4, p0, Lcom/sec/internal/ims/scab/Contact;->mMiddleName:Ljava/lang/String;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;->validString(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 249
    new-instance v4, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    iget-object v5, p0, Lcom/sec/internal/ims/scab/Contact;->mMiddleName:Ljava/lang/String;

    const-string v6, "middle"

    invoke-direct {v4, v6, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 250
    const/4 v2, 0x0

    .line 252
    :cond_2
    iget-object v4, p0, Lcom/sec/internal/ims/scab/Contact;->mFamilyName:Ljava/lang/String;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;->validString(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 253
    new-instance v4, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    iget-object v5, p0, Lcom/sec/internal/ims/scab/Contact;->mFamilyName:Ljava/lang/String;

    const-string v6, "family"

    invoke-direct {v4, v6, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 254
    const/4 v2, 0x0

    .line 256
    :cond_3
    iget-object v4, p0, Lcom/sec/internal/ims/scab/Contact;->mGenerationId:Ljava/lang/String;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;->validString(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 257
    new-instance v4, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    iget-object v5, p0, Lcom/sec/internal/ims/scab/Contact;->mGenerationId:Ljava/lang/String;

    const-string v6, "gen-id"

    invoke-direct {v4, v6, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 258
    const/4 v2, 0x0

    .line 260
    :cond_4
    iget-object v4, p0, Lcom/sec/internal/ims/scab/Contact;->mDisplayName:Ljava/lang/String;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;->validString(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 261
    new-instance v4, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    iget-object v5, p0, Lcom/sec/internal/ims/scab/Contact;->mDisplayName:Ljava/lang/String;

    const-string v6, "display-name"

    invoke-direct {v4, v6, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 262
    const/4 v2, 0x0

    .line 264
    :cond_5
    if-eqz v2, :cond_6

    .line 265
    const/4 v1, 0x0

    return-object v1

    .line 267
    :cond_6
    new-instance v4, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string v5, "name"

    invoke-direct {v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 269
    invoke-static {v1, v1}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateString(II)Ljava/lang/String;

    move-result-object v1

    .line 268
    invoke-virtual {v4, v3, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v1

    .line 270
    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v1

    .line 271
    .local v1, "name":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    return-object v1
.end method

.method public static getContactOrgnizationElement(Lcom/sec/internal/ims/scab/Contact;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    .locals 7
    .param p0, "contact"    # Lcom/sec/internal/ims/scab/Contact;

    .line 395
    const/4 v0, 0x0

    .line 397
    .local v0, "contactOrg":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    iget-object v1, p0, Lcom/sec/internal/ims/scab/Contact;->mContactOrgDetails:Ljava/util/List;

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/sec/internal/ims/scab/Contact;->mContactOrgDetails:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-eqz v1, :cond_4

    .line 398
    new-instance v1, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string/jumbo v2, "organization-list"

    invoke-direct {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    move-object v0, v1

    .line 399
    iget-object v1, p0, Lcom/sec/internal/ims/scab/Contact;->mContactOrgDetails:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/scab/Contact$ContactOrg;

    .line 400
    .local v2, "org":Lcom/sec/internal/ims/scab/Contact$ContactOrg;
    new-instance v3, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string/jumbo v4, "organization-entry"

    invoke-direct {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 402
    const/16 v4, 0xa

    invoke-static {v4, v4}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateString(II)Ljava/lang/String;

    move-result-object v4

    .line 401
    const-string v5, "index"

    invoke-virtual {v3, v5, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v3

    .line 403
    .local v3, "parent":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    iget-object v4, v2, Lcom/sec/internal/ims/scab/Contact$ContactOrg;->mDisplayName:Ljava/lang/String;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;->validString(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 404
    new-instance v4, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    iget-object v5, v2, Lcom/sec/internal/ims/scab/Contact$ContactOrg;->mDisplayName:Ljava/lang/String;

    const-string v6, "display-name"

    invoke-direct {v4, v6, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 406
    :cond_0
    iget-object v4, v2, Lcom/sec/internal/ims/scab/Contact$ContactOrg;->mCompany:Ljava/lang/String;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;->validString(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 407
    new-instance v4, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    iget-object v5, v2, Lcom/sec/internal/ims/scab/Contact$ContactOrg;->mCompany:Ljava/lang/String;

    const-string v6, "entity"

    invoke-direct {v4, v6, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 409
    :cond_1
    iget-object v4, v2, Lcom/sec/internal/ims/scab/Contact$ContactOrg;->mDepartment:Ljava/lang/String;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;->validString(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 410
    new-instance v4, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    iget-object v5, v2, Lcom/sec/internal/ims/scab/Contact$ContactOrg;->mDepartment:Ljava/lang/String;

    const-string/jumbo v6, "unit"

    invoke-direct {v4, v6, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 412
    :cond_2
    iget-object v4, v2, Lcom/sec/internal/ims/scab/Contact$ContactOrg;->mTitle:Ljava/lang/String;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;->validString(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 413
    new-instance v4, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    iget-object v5, v2, Lcom/sec/internal/ims/scab/Contact$ContactOrg;->mTitle:Ljava/lang/String;

    const-string/jumbo v6, "role"

    invoke-direct {v4, v6, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 415
    :cond_3
    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 416
    .end local v2    # "org":Lcom/sec/internal/ims/scab/Contact$ContactOrg;
    .end local v3    # "parent":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    goto :goto_0

    .line 419
    :cond_4
    return-object v0
.end method

.method public static getContactPhoneNumberElements(Lcom/sec/internal/ims/scab/Contact;)Ljava/util/List;
    .locals 8
    .param p0, "contact"    # Lcom/sec/internal/ims/scab/Contact;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/scab/Contact;",
            ")",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;",
            ">;"
        }
    .end annotation

    .line 370
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 371
    .local v0, "contactPhoneNumberElements":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;>;"
    iget-object v1, p0, Lcom/sec/internal/ims/scab/Contact;->mContactNumbers:Ljava/util/List;

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/sec/internal/ims/scab/Contact;->mContactNumbers:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-eqz v1, :cond_3

    .line 372
    iget-object v1, p0, Lcom/sec/internal/ims/scab/Contact;->mContactNumbers:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/scab/Contact$ContactNumber;

    .line 373
    .local v2, "number":Lcom/sec/internal/ims/scab/Contact$ContactNumber;
    new-instance v3, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string/jumbo v4, "tel"

    invoke-direct {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 375
    const/16 v4, 0xa

    invoke-static {v4, v4}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateString(II)Ljava/lang/String;

    move-result-object v4

    .line 374
    const-string v5, "index"

    invoke-virtual {v3, v5, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v3

    .line 376
    .local v3, "parent":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    iget-object v4, v2, Lcom/sec/internal/ims/scab/Contact$ContactNumber;->mType:Ljava/lang/String;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;->validString(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 377
    iget-object v4, v2, Lcom/sec/internal/ims/scab/Contact$ContactNumber;->mType:Ljava/lang/String;

    const-string/jumbo v5, "tel-type"

    invoke-virtual {v3, v5, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 379
    :cond_0
    iget-object v4, v2, Lcom/sec/internal/ims/scab/Contact$ContactNumber;->mLabel:Ljava/lang/String;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;->validString(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 380
    new-instance v4, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    iget-object v5, v2, Lcom/sec/internal/ims/scab/Contact$ContactNumber;->mLabel:Ljava/lang/String;

    const-string v6, "label"

    invoke-direct {v4, v6, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 382
    :cond_1
    iget-object v4, v2, Lcom/sec/internal/ims/scab/Contact$ContactNumber;->mNumber:Ljava/lang/String;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;->validString(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 383
    new-instance v4, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string/jumbo v5, "tel-nb"

    invoke-direct {v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    new-instance v5, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    iget-object v6, v2, Lcom/sec/internal/ims/scab/Contact$ContactNumber;->mNumber:Ljava/lang/String;

    const-string/jumbo v7, "tel-str"

    invoke-direct {v5, v7, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 384
    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v4

    .line 383
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 387
    :cond_2
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 388
    .end local v2    # "number":Lcom/sec/internal/ims/scab/Contact$ContactNumber;
    .end local v3    # "parent":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    goto :goto_0

    .line 391
    :cond_3
    return-object v0
.end method

.method public static getContactsElement(Ljava/util/List;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/scab/Contact;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;",
            ">;"
        }
    .end annotation

    .line 178
    .local p0, "contacts":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/scab/Contact;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 180
    .local v0, "contactList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;>;"
    if-eqz p0, :cond_0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_0

    .line 181
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/scab/Contact;

    .line 182
    .local v2, "contact":Lcom/sec/internal/ims/scab/Contact;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "contact: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/internal/ims/scab/Contact;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "XDM-WRAPPER"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 183
    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;->getContactElement(Lcom/sec/internal/ims/scab/Contact;Z)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 184
    .end local v2    # "contact":Lcom/sec/internal/ims/scab/Contact;
    goto :goto_0

    .line 187
    :cond_0
    return-object v0
.end method

.method public static getDeviceCapabilityElements(Ljava/util/List;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;",
            ">;"
        }
    .end annotation

    .line 157
    .local p0, "capabilities":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 158
    .local v0, "deviceCapabilities":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;>;"
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 159
    .local v2, "cap":Ljava/lang/String;
    new-instance v3, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    invoke-direct {v3, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    new-instance v4, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string/jumbo v5, "supported"

    invoke-direct {v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setParent(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v3

    new-instance v4, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string v5, "mobility"

    invoke-direct {v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 160
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setParent(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v3

    .line 159
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 161
    .end local v2    # "cap":Ljava/lang/String;
    goto :goto_0

    .line 162
    :cond_0
    return-object v0
.end method

.method public static getMediaCapabilityElements(J)Ljava/util/List;
    .locals 3
    .param p0, "feature"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;",
            ">;"
        }
    .end annotation

    .line 94
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;->mMediaCapabilities:Landroid/util/LongSparseArray;

    long-to-int v1, p0

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Landroid/util/LongSparseArray;->get(J)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    goto :goto_0

    .line 95
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;->mMediaCapabilities:Landroid/util/LongSparseArray;

    long-to-int v1, p0

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Landroid/util/LongSparseArray;->get(J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 94
    :goto_0
    return-object v0
.end method

.method public static getPersonDetailsElement(Lcom/sec/internal/ims/scab/Contact;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    .locals 5
    .param p0, "contact"    # Lcom/sec/internal/ims/scab/Contact;

    .line 202
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    const-string/jumbo v1, "person-details"

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    const-string/jumbo v1, "pcc"

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->setNamespace(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v0

    .line 204
    const/16 v1, 0xa

    invoke-static {v1, v1}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateString(II)Ljava/lang/String;

    move-result-object v1

    .line 203
    const-string v2, "index"

    invoke-virtual {v0, v2, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v0

    .line 205
    .local v0, "parent":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    invoke-static {p0}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;->getContactNameElement(Lcom/sec/internal/ims/scab/Contact;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v1

    .line 206
    .local v1, "contactName":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    if-eqz v1, :cond_0

    .line 207
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 209
    :cond_0
    invoke-static {p0}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;->getContactAddressElement(Lcom/sec/internal/ims/scab/Contact;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v2

    .line 210
    .local v2, "contactAddr":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    if-eqz v2, :cond_1

    .line 211
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 213
    :cond_1
    invoke-static {p0}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;->getCommunicateAddressElement(Lcom/sec/internal/ims/scab/Contact;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v3

    .line 214
    .local v3, "commAddr":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    if-eqz v3, :cond_2

    .line 215
    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 217
    :cond_2
    invoke-static {p0}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;->getContactOrgnizationElement(Lcom/sec/internal/ims/scab/Contact;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v4

    .line 218
    .local v4, "contactOrg":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    if-eqz v4, :cond_3

    .line 219
    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 221
    :cond_3
    return-object v0
.end method

.method public static getTextElements(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;
    .locals 7
    .param p0, "elementName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;)",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;",
            ">;"
        }
    .end annotation

    .line 81
    .local p1, "content":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/lang/String;>;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 82
    .local v0, "textElements":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;>;"
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/Pair;

    .line 83
    .local v2, "txt":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v3, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    if-eqz v3, :cond_0

    .line 84
    new-instance v3, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    iget-object v4, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    invoke-direct {v3, p0, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v4, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    const-string v5, "lang"

    const-string/jumbo v6, "xml"

    invoke-virtual {v3, v5, v4, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 87
    :cond_0
    new-instance v3, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    iget-object v4, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    invoke-direct {v3, p0, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 89
    .end local v2    # "txt":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Ljava/lang/String;>;"
    :goto_1
    goto :goto_0

    .line 90
    :cond_1
    return-object v0
.end method

.method public static validString(Ljava/lang/String;)Z
    .locals 1
    .param p0, "str"    # Ljava/lang/String;

    .line 225
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 226
    const/4 v0, 0x1

    return v0

    .line 228
    :cond_0
    const/4 v0, 0x0

    return v0
.end method
