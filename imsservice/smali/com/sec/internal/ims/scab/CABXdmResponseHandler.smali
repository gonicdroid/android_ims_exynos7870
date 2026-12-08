.class Lcom/sec/internal/ims/scab/CABXdmResponseHandler;
.super Landroid/os/Handler;
.source "CABXdmResponseHandler.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;

.field private static final PARSER_CREATOR:Lcom/stanfy/gsonxml/XmlParserCreator;

.field public static final PARSE_DEL_CTC:I = 0x5

.field public static final PARSE_GET_BAD:I = 0x1

.field public static final PARSE_GET_BAN:I = 0x0

.field public static final PARSE_GET_CAD:I = 0x2

.field public static final PARSE_PUT_CAD:I = 0x3

.field public static final PARSE_PUT_CTC:I = 0x4


# instance fields
.field private mNotifyRegistrants:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/sec/internal/ims/util/Registrant;",
            ">;"
        }
    .end annotation
.end field

.field private mRequestCallbacks:Landroid/util/SparseArray;

.field private mRequestId:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 36
    const-class v0, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->LOG_TAG:Ljava/lang/String;

    .line 416
    new-instance v0, Lcom/sec/internal/ims/scab/CABXdmResponseHandler$1;

    invoke-direct {v0}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler$1;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->PARSER_CREATOR:Lcom/stanfy/gsonxml/XmlParserCreator;

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;)V
    .locals 1
    .param p1, "looper"    # Landroid/os/Looper;

    .line 50
    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 45
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->mRequestId:I

    .line 46
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->mRequestCallbacks:Landroid/util/SparseArray;

    .line 47
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->mNotifyRegistrants:Landroid/util/SparseArray;

    .line 51
    return-void
.end method

.method private static createGsonXml(Z)Lcom/stanfy/gsonxml/GsonXml;
    .locals 2
    .param p0, "namespaces"    # Z

    .line 443
    new-instance v0, Lcom/stanfy/gsonxml/GsonXmlBuilder;

    invoke-direct {v0}, Lcom/stanfy/gsonxml/GsonXmlBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->PARSER_CREATOR:Lcom/stanfy/gsonxml/XmlParserCreator;

    invoke-virtual {v0, v1}, Lcom/stanfy/gsonxml/GsonXmlBuilder;->setXmlParserCreator(Lcom/stanfy/gsonxml/XmlParserCreator;)Lcom/stanfy/gsonxml/GsonXmlBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/stanfy/gsonxml/GsonXmlBuilder;->setTreatNamespaces(Z)Lcom/stanfy/gsonxml/GsonXmlBuilder;

    move-result-object v0

    .line 444
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/stanfy/gsonxml/GsonXmlBuilder;->setSameNameLists(Z)Lcom/stanfy/gsonxml/GsonXmlBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/stanfy/gsonxml/GsonXmlBuilder;->create()Lcom/stanfy/gsonxml/GsonXml;

    move-result-object v0

    .line 443
    return-object v0
.end method

.method private findAndRemoveCallback(I)Landroid/os/Message;
    .locals 2
    .param p1, "rid"    # I

    .line 62
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->mRequestCallbacks:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Message;

    .line 63
    .local v0, "onComplete":Landroid/os/Message;
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->mRequestCallbacks:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 64
    return-object v0
.end method

.method private getDownloadedContacts(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)Ljava/util/List;
    .locals 5
    .param p1, "httpResponse"    # Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;",
            ")",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/scab/Contact;",
            ">;"
        }
    .end annotation

    .line 184
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 185
    .local v0, "contactList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/scab/Contact;>;"
    const-class v1, Lcom/sec/internal/ims/scab/data/CABAddressBook;

    const/16 v2, 0xc8

    const/4 v3, 0x0

    invoke-static {p1, v1, v2, v3}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->parseXmlResponse(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;Ljava/lang/Class;IZ)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/scab/data/CABAddressBook;

    .line 189
    .local v1, "ab":Lcom/sec/internal/ims/scab/data/CABAddressBook;
    sget-object v2, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "downloaded ab: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 190
    if-eqz v1, :cond_1

    iget-object v2, v1, Lcom/sec/internal/ims/scab/data/CABAddressBook;->mAddressBook:Ljava/util/List;

    if-eqz v2, :cond_1

    .line 191
    iget-object v2, v1, Lcom/sec/internal/ims/scab/data/CABAddressBook;->mAddressBook:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/scab/data/CABContact;

    .line 192
    .local v3, "contact":Lcom/sec/internal/ims/scab/data/CABContact;
    invoke-direct {p0, v3}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->translateCABContact(Lcom/sec/internal/ims/scab/data/CABContact;)Lcom/sec/internal/ims/scab/Contact;

    move-result-object v4

    .line 193
    .local v4, "ctc":Lcom/sec/internal/ims/scab/Contact;
    if-eqz v4, :cond_0

    .line 194
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 196
    .end local v3    # "contact":Lcom/sec/internal/ims/scab/data/CABContact;
    .end local v4    # "ctc":Lcom/sec/internal/ims/scab/Contact;
    :cond_0
    goto :goto_0

    .line 199
    :cond_1
    return-object v0
.end method

.method private handleParseGetBad(ILcom/sec/internal/ims/util/httpclient/HttpResponseParams;)V
    .locals 5
    .param p1, "rid"    # I
    .param p2, "httpResponse"    # Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    .line 166
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->mNotifyRegistrants:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/util/Registrant;

    .line 167
    .local v0, "registrant":Lcom/sec/internal/ims/util/Registrant;
    if-eqz v0, :cond_1

    .line 168
    invoke-direct {p0, p2}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->getDownloadedContacts(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)Ljava/util/List;

    move-result-object v1

    .line 169
    .local v1, "contacts":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/scab/Contact;>;"
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    .line 170
    new-instance v2, Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsProgressEvent;

    sget-object v3, Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsProgressEvent$State;->COMPLETED:Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsProgressEvent$State;

    .line 173
    invoke-direct {p0, p2}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->getDownloadedContacts(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)Ljava/util/List;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsProgressEvent;-><init>(Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsProgressEvent$State;Ljava/util/List;)V

    .line 170
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/util/Registrant;->notifyResult(Ljava/lang/Object;)V

    goto :goto_0

    .line 176
    :cond_0
    sget-object v2, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->LOG_TAG:Ljava/lang/String;

    const-string v3, "No contacts in the download."

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 178
    .end local v1    # "contacts":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/scab/Contact;>;"
    :goto_0
    goto :goto_1

    .line 179
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "No NotifyRegistrant for rid = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 181
    :goto_1
    return-void
.end method

.method private static parseJsonArrayResponse(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;Ljava/lang/Class;I)Ljava/util/List;
    .locals 3
    .param p0, "httpResponse"    # Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;
    .param p2, "successCode"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;",
            "Ljava/lang/Class<",
            "TT;>;I)",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    .line 346
    .local p1, "genericType":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    const/4 v0, 0x0

    if-eqz p0, :cond_1

    .line 347
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getDataString()Ljava/lang/String;

    move-result-object v1

    .line 348
    .local v1, "json":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getStatusCode()I

    move-result v2

    if-ne v2, p2, :cond_0

    .line 349
    invoke-static {v1, p1}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->parseJsonArrayResponse(Ljava/lang/String;Ljava/lang/Class;)Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 351
    :cond_0
    return-object v0

    .line 354
    .end local v1    # "json":Ljava/lang/String;
    :cond_1
    return-object v0
.end method

.method private static parseJsonArrayResponse(Ljava/lang/String;Ljava/lang/Class;)Ljava/util/List;
    .locals 9
    .param p0, "json"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    .line 464
    .local p1, "genericType":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 465
    return-object v0

    .line 468
    :cond_0
    new-instance v1, Lcom/google/gson/JsonParser;

    invoke-direct {v1}, Lcom/google/gson/JsonParser;-><init>()V

    .line 469
    .local v1, "parser":Lcom/google/gson/JsonParser;
    new-instance v2, Lcom/google/gson/Gson;

    invoke-direct {v2}, Lcom/google/gson/Gson;-><init>()V

    .line 472
    .local v2, "gson":Lcom/google/gson/Gson;
    :try_start_0
    invoke-virtual {v1, p0}, Lcom/google/gson/JsonParser;->parse(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v3

    invoke-virtual {v3}, Lcom/google/gson/JsonElement;->getAsJsonArray()Lcom/google/gson/JsonArray;

    move-result-object v3
    :try_end_0
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_0 .. :try_end_0} :catch_1

    .line 477
    .local v3, "array":Lcom/google/gson/JsonArray;
    nop

    .line 479
    if-eqz v3, :cond_3

    invoke-virtual {v3}, Lcom/google/gson/JsonArray;->size()I

    move-result v4

    if-nez v4, :cond_1

    goto :goto_1

    .line 484
    :cond_1
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 485
    .local v4, "response":Ljava/util/List;, "Ljava/util/List<TT;>;"
    invoke-virtual {v3}, Lcom/google/gson/JsonArray;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/google/gson/JsonElement;

    .line 487
    .local v6, "element":Lcom/google/gson/JsonElement;
    :try_start_1
    invoke-virtual {v2, v6, p1}, Lcom/google/gson/Gson;->fromJson(Lcom/google/gson/JsonElement;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v7

    .line 488
    .local v7, "rsp":Ljava/lang/Object;, "TT;"
    invoke-interface {v4, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_1 .. :try_end_1} :catch_0

    .line 493
    nop

    .line 494
    .end local v6    # "element":Lcom/google/gson/JsonElement;
    .end local v7    # "rsp":Ljava/lang/Object;, "TT;"
    goto :goto_0

    .line 489
    .restart local v6    # "element":Lcom/google/gson/JsonElement;
    :catch_0
    move-exception v5

    .line 490
    .local v5, "e":Lcom/google/gson/JsonSyntaxException;
    sget-object v7, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->LOG_TAG:Ljava/lang/String;

    const-string v8, "Syntax error while parsing generic response"

    invoke-static {v7, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 491
    invoke-virtual {v5}, Lcom/google/gson/JsonSyntaxException;->printStackTrace()V

    .line 492
    return-object v0

    .line 496
    .end local v5    # "e":Lcom/google/gson/JsonSyntaxException;
    .end local v6    # "element":Lcom/google/gson/JsonElement;
    :cond_2
    return-object v4

    .line 480
    .end local v4    # "response":Ljava/util/List;, "Ljava/util/List<TT;>;"
    :cond_3
    :goto_1
    sget-object v4, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->LOG_TAG:Ljava/lang/String;

    const-string v5, "empty result"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 481
    return-object v0

    .line 473
    .end local v3    # "array":Lcom/google/gson/JsonArray;
    :catch_1
    move-exception v3

    .line 474
    .local v3, "e":Lcom/google/gson/JsonSyntaxException;
    sget-object v4, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->LOG_TAG:Ljava/lang/String;

    const-string v5, "cannot parse result"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 475
    invoke-virtual {v3}, Lcom/google/gson/JsonSyntaxException;->printStackTrace()V

    .line 476
    return-object v0
.end method

.method private static parseJsonResponse(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 6
    .param p0, "json"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 448
    .local p1, "genericType":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 449
    return-object v0

    .line 451
    :cond_0
    new-instance v1, Lcom/google/gson/JsonParser;

    invoke-direct {v1}, Lcom/google/gson/JsonParser;-><init>()V

    .line 452
    .local v1, "parser":Lcom/google/gson/JsonParser;
    new-instance v2, Lcom/google/gson/Gson;

    invoke-direct {v2}, Lcom/google/gson/Gson;-><init>()V

    .line 454
    .local v2, "gson":Lcom/google/gson/Gson;
    :try_start_0
    invoke-virtual {v1, p0}, Lcom/google/gson/JsonParser;->parse(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v3

    .line 455
    .local v3, "element":Lcom/google/gson/JsonElement;
    invoke-virtual {v2, v3, p1}, Lcom/google/gson/Gson;->fromJson(Lcom/google/gson/JsonElement;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 456
    .end local v3    # "element":Lcom/google/gson/JsonElement;
    :catch_0
    move-exception v3

    .line 457
    .local v3, "e":Lcom/google/gson/JsonSyntaxException;
    sget-object v4, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->LOG_TAG:Ljava/lang/String;

    const-string v5, "cannot parse result"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 458
    invoke-virtual {v3}, Lcom/google/gson/JsonSyntaxException;->printStackTrace()V

    .line 460
    .end local v3    # "e":Lcom/google/gson/JsonSyntaxException;
    return-object v0
.end method

.method private static parseXmlResponse(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;Ljava/lang/Class;IZ)Ljava/lang/Object;
    .locals 4
    .param p0, "httpResponse"    # Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;
    .param p2, "successCode"    # I
    .param p3, "namespaces"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;",
            "Ljava/lang/Class<",
            "TT;>;IZ)TT;"
        }
    .end annotation

    .line 376
    .local p1, "genericType":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    const/4 v0, 0x0

    if-eqz p0, :cond_1

    .line 377
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getStatusCode()I

    move-result v1

    if-ne v1, p2, :cond_0

    .line 378
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getDataString()Ljava/lang/String;

    move-result-object v0

    .line 406
    .local v0, "xml":Ljava/lang/String;
    sget-object v1, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "parsing: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 407
    invoke-static {v0, p1, p3}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->parseXmlResponse(Ljava/lang/String;Ljava/lang/Class;Z)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 409
    .end local v0    # "xml":Ljava/lang/String;
    :cond_0
    return-object v0

    .line 412
    :cond_1
    return-object v0
.end method

.method private static parseXmlResponse(Ljava/lang/String;Ljava/lang/Class;Z)Ljava/lang/Object;
    .locals 4
    .param p0, "xml"    # Ljava/lang/String;
    .param p2, "namespaces"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TT;>;Z)TT;"
        }
    .end annotation

    .line 502
    .local p1, "genericType":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 503
    return-object v0

    .line 506
    :cond_0
    :try_start_0
    invoke-static {p2}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->createGsonXml(Z)Lcom/stanfy/gsonxml/GsonXml;

    move-result-object v1

    .line 507
    .local v1, "gsonXml":Lcom/stanfy/gsonxml/GsonXml;
    invoke-virtual {v1, p0, p1}, Lcom/stanfy/gsonxml/GsonXml;->fromXml(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 508
    .end local v1    # "gsonXml":Lcom/stanfy/gsonxml/GsonXml;
    :catch_0
    move-exception v1

    .line 509
    .local v1, "e":Ljava/lang/Exception;
    sget-object v2, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->LOG_TAG:Ljava/lang/String;

    const-string v3, "cannot parse result"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 510
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 512
    .end local v1    # "e":Ljava/lang/Exception;
    return-object v0
.end method

.method private translateCABAddress(Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry;)Lcom/sec/internal/ims/scab/Contact$Address;
    .locals 3
    .param p1, "addressEntry"    # Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry;

    .line 217
    new-instance v0, Lcom/sec/internal/ims/scab/Contact$Address;

    invoke-direct {v0}, Lcom/sec/internal/ims/scab/Contact$Address;-><init>()V

    .line 218
    .local v0, "addr":Lcom/sec/internal/ims/scab/Contact$Address;
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry;->mType:Ljava/lang/String;

    invoke-static {v1}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->validString(Ljava/lang/String;)Z

    move-result v1

    const-string v2, ""

    if-eqz v1, :cond_0

    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry;->mType:Ljava/lang/String;

    goto :goto_0

    :cond_0
    move-object v1, v2

    :goto_0
    iput-object v1, v0, Lcom/sec/internal/ims/scab/Contact$Address;->mType:Ljava/lang/String;

    .line 219
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry;->mPref:Ljava/lang/String;

    invoke-static {v1}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->validString(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry;->mPref:Ljava/lang/String;

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    iput-object v1, v0, Lcom/sec/internal/ims/scab/Contact$Address;->mPref:Ljava/lang/String;

    .line 220
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry;->mLabel:Ljava/lang/String;

    invoke-static {v1}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->validString(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry;->mLabel:Ljava/lang/String;

    goto :goto_2

    :cond_2
    move-object v1, v2

    :goto_2
    iput-object v1, v0, Lcom/sec/internal/ims/scab/Contact$Address;->mLabel:Ljava/lang/String;

    .line 221
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry;->mFormattedAddress:Ljava/lang/String;

    invoke-static {v1}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->validString(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 222
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry;->mFormattedAddress:Ljava/lang/String;

    goto :goto_3

    :cond_3
    move-object v1, v2

    :goto_3
    iput-object v1, v0, Lcom/sec/internal/ims/scab/Contact$Address;->mFormattedAddress:Ljava/lang/String;

    .line 223
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry;->mAddressDetail:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail;

    if-eqz v1, :cond_c

    .line 224
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry;->mAddressDetail:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail;->mCountry:Ljava/lang/String;

    invoke-static {v1}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->validString(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 225
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry;->mAddressDetail:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail;->mCountry:Ljava/lang/String;

    goto :goto_4

    :cond_4
    move-object v1, v2

    :goto_4
    iput-object v1, v0, Lcom/sec/internal/ims/scab/Contact$Address;->mCountry:Ljava/lang/String;

    .line 226
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry;->mAddressDetail:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail;->mRegion:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail$Region;

    if-eqz v1, :cond_6

    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry;->mAddressDetail:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail;->mRegion:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail$Region;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail$Region;->mRegionName:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail$Region$RegionName;

    if-eqz v1, :cond_6

    .line 228
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry;->mAddressDetail:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail;->mRegion:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail$Region;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail$Region;->mRegionName:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail$Region$RegionName;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail$Region$RegionName;->mName:Ljava/lang/String;

    invoke-static {v1}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->validString(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 229
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry;->mAddressDetail:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail;->mRegion:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail$Region;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail$Region;->mRegionName:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail$Region$RegionName;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail$Region$RegionName;->mName:Ljava/lang/String;

    goto :goto_5

    :cond_5
    move-object v1, v2

    :goto_5
    iput-object v1, v0, Lcom/sec/internal/ims/scab/Contact$Address;->mRegion:Ljava/lang/String;

    .line 231
    :cond_6
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry;->mAddressDetail:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail;->mLocality:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail$Locality;

    if-eqz v1, :cond_8

    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry;->mAddressDetail:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail;->mLocality:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail$Locality;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail$Locality;->mLocalityName:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail$Locality$LocalityName;

    if-eqz v1, :cond_8

    .line 233
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry;->mAddressDetail:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail;->mLocality:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail$Locality;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail$Locality;->mLocalityName:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail$Locality$LocalityName;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail$Locality$LocalityName;->mName:Ljava/lang/String;

    invoke-static {v1}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->validString(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 235
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry;->mAddressDetail:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail;->mLocality:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail$Locality;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail$Locality;->mLocalityName:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail$Locality$LocalityName;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail$Locality$LocalityName;->mName:Ljava/lang/String;

    goto :goto_6

    :cond_7
    move-object v1, v2

    :goto_6
    iput-object v1, v0, Lcom/sec/internal/ims/scab/Contact$Address;->mCity:Ljava/lang/String;

    .line 237
    :cond_8
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry;->mAddressDetail:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail;->mStreet:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail$Street;

    if-eqz v1, :cond_a

    .line 238
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry;->mAddressDetail:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail;->mStreet:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail$Street;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail$Street;->mStreetName:Ljava/lang/String;

    invoke-static {v1}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->validString(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 239
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry;->mAddressDetail:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail;->mStreet:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail$Street;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail$Street;->mStreetName:Ljava/lang/String;

    goto :goto_7

    :cond_9
    move-object v1, v2

    :goto_7
    iput-object v1, v0, Lcom/sec/internal/ims/scab/Contact$Address;->mStreet:Ljava/lang/String;

    .line 241
    :cond_a
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry;->mAddressDetail:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail;->mPostCode:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail$PostCode;

    if-eqz v1, :cond_c

    .line 242
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry;->mAddressDetail:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail;->mPostCode:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail$PostCode;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail$PostCode;->mPostCodeMain:Ljava/lang/String;

    invoke-static {v1}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->validString(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 243
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry;->mAddressDetail:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail;->mPostCode:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail$PostCode;

    iget-object v2, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail$PostCode;->mPostCodeMain:Ljava/lang/String;

    goto :goto_8

    :cond_b
    nop

    :goto_8
    iput-object v2, v0, Lcom/sec/internal/ims/scab/Contact$Address;->mPostcode:Ljava/lang/String;

    .line 246
    :cond_c
    return-object v0
.end method

.method private translateCABContact(Lcom/sec/internal/ims/scab/data/CABContact;)Lcom/sec/internal/ims/scab/Contact;
    .locals 5
    .param p1, "contact"    # Lcom/sec/internal/ims/scab/data/CABContact;

    .line 283
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 284
    return-object v0

    .line 286
    :cond_0
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact;->mContactId:Ljava/lang/String;

    invoke-static {v1}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->validString(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 287
    return-object v0

    .line 289
    :cond_1
    new-instance v0, Lcom/sec/internal/ims/scab/Contact;

    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact;->mContactId:Ljava/lang/String;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/scab/Contact;-><init>(Ljava/lang/String;)V

    .line 291
    .local v0, "ctc":Lcom/sec/internal/ims/scab/Contact;
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact;->mPersonDetails:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails;

    if-eqz v1, :cond_c

    .line 292
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact;->mPersonDetails:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails;->mName:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Name;

    if-eqz v1, :cond_8

    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact;->mPersonDetails:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails;->mName:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Name;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Name;->mNameEntry:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Name$NameEntry;

    if-eqz v1, :cond_8

    .line 294
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact;->mPersonDetails:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails;->mName:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Name;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Name;->mNameEntry:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Name$NameEntry;

    .line 296
    .local v1, "nameEntry":Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Name$NameEntry;
    iget-object v2, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Name$NameEntry;->mTitle:Ljava/lang/String;

    invoke-static {v2}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->validString(Ljava/lang/String;)Z

    move-result v2

    const-string v3, ""

    if-eqz v2, :cond_2

    iget-object v2, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Name$NameEntry;->mTitle:Ljava/lang/String;

    goto :goto_0

    :cond_2
    move-object v2, v3

    :goto_0
    iput-object v2, v0, Lcom/sec/internal/ims/scab/Contact;->mTitle:Ljava/lang/String;

    .line 297
    iget-object v2, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Name$NameEntry;->mGivenName:Ljava/lang/String;

    invoke-static {v2}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->validString(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    iget-object v2, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Name$NameEntry;->mGivenName:Ljava/lang/String;

    goto :goto_1

    :cond_3
    move-object v2, v3

    :goto_1
    iput-object v2, v0, Lcom/sec/internal/ims/scab/Contact;->mGivenName:Ljava/lang/String;

    .line 298
    iget-object v2, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Name$NameEntry;->mMiddleName:Ljava/lang/String;

    invoke-static {v2}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->validString(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    iget-object v2, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Name$NameEntry;->mMiddleName:Ljava/lang/String;

    goto :goto_2

    :cond_4
    move-object v2, v3

    :goto_2
    iput-object v2, v0, Lcom/sec/internal/ims/scab/Contact;->mMiddleName:Ljava/lang/String;

    .line 299
    iget-object v2, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Name$NameEntry;->mFamilyName:Ljava/lang/String;

    invoke-static {v2}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->validString(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    iget-object v2, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Name$NameEntry;->mFamilyName:Ljava/lang/String;

    goto :goto_3

    :cond_5
    move-object v2, v3

    :goto_3
    iput-object v2, v0, Lcom/sec/internal/ims/scab/Contact;->mFamilyName:Ljava/lang/String;

    .line 300
    iget-object v2, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Name$NameEntry;->mGenerationId:Ljava/lang/String;

    invoke-static {v2}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->validString(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    iget-object v2, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Name$NameEntry;->mGenerationId:Ljava/lang/String;

    goto :goto_4

    .line 301
    :cond_6
    move-object v2, v3

    :goto_4
    iput-object v2, v0, Lcom/sec/internal/ims/scab/Contact;->mGenerationId:Ljava/lang/String;

    .line 302
    iget-object v2, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Name$NameEntry;->mDisplayName:Ljava/lang/String;

    invoke-static {v2}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->validString(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_7

    iget-object v3, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Name$NameEntry;->mDisplayName:Ljava/lang/String;

    goto :goto_5

    .line 303
    :cond_7
    nop

    :goto_5
    iput-object v3, v0, Lcom/sec/internal/ims/scab/Contact;->mDisplayName:Ljava/lang/String;

    .line 306
    .end local v1    # "nameEntry":Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Name$NameEntry;
    :cond_8
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact;->mPersonDetails:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails;->mAddress:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address;

    if-eqz v1, :cond_9

    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact;->mPersonDetails:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails;->mAddress:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address;->mAddressEntry:Ljava/util/List;

    if-eqz v1, :cond_9

    .line 309
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact;->mPersonDetails:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails;->mAddress:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address;->mAddressEntry:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry;

    .line 310
    .local v2, "addressEntry":Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry;
    iget-object v3, v0, Lcom/sec/internal/ims/scab/Contact;->mAddresses:Ljava/util/List;

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->translateCABAddress(Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry;)Lcom/sec/internal/ims/scab/Contact$Address;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 311
    .end local v2    # "addressEntry":Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry;
    goto :goto_6

    .line 314
    :cond_9
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact;->mPersonDetails:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails;->mCommAddr:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$CommAddr;

    if-eqz v1, :cond_a

    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact;->mPersonDetails:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails;->mCommAddr:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$CommAddr;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$CommAddr;->mUriEntry:Ljava/util/List;

    if-eqz v1, :cond_a

    .line 317
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact;->mPersonDetails:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails;->mCommAddr:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$CommAddr;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$CommAddr;->mUriEntry:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$CommAddr$UriEntry;

    .line 318
    .local v2, "uriEntry":Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$CommAddr$UriEntry;
    iget-object v3, v0, Lcom/sec/internal/ims/scab/Contact;->mContactEmails:Ljava/util/List;

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->translateCABEmail(Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$CommAddr$UriEntry;)Lcom/sec/internal/ims/scab/Contact$ContactEmail;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 319
    .end local v2    # "uriEntry":Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$CommAddr$UriEntry;
    goto :goto_7

    .line 322
    :cond_a
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact;->mPersonDetails:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails;->mCommAddr:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$CommAddr;

    if-eqz v1, :cond_b

    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact;->mPersonDetails:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails;->mCommAddr:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$CommAddr;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$CommAddr;->mTelEntry:Ljava/util/List;

    if-eqz v1, :cond_b

    .line 325
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact;->mPersonDetails:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails;->mCommAddr:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$CommAddr;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$CommAddr;->mTelEntry:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_8
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$CommAddr$TelEntry;

    .line 326
    .local v2, "telEntry":Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$CommAddr$TelEntry;
    iget-object v3, v0, Lcom/sec/internal/ims/scab/Contact;->mContactNumbers:Ljava/util/List;

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->translateCABTel(Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$CommAddr$TelEntry;)Lcom/sec/internal/ims/scab/Contact$ContactNumber;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 327
    .end local v2    # "telEntry":Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$CommAddr$TelEntry;
    goto :goto_8

    .line 330
    :cond_b
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact;->mPersonDetails:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails;->mOrganList:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$OrganList;

    if-eqz v1, :cond_c

    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact;->mPersonDetails:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails;->mOrganList:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$OrganList;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$OrganList;->mOrganEntry:Ljava/util/List;

    if-eqz v1, :cond_c

    .line 333
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact;->mPersonDetails:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails;->mOrganList:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$OrganList;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$OrganList;->mOrganEntry:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$OrganList$OrganEntry;

    .line 334
    .local v2, "organEntry":Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$OrganList$OrganEntry;
    iget-object v3, v0, Lcom/sec/internal/ims/scab/Contact;->mContactOrgDetails:Ljava/util/List;

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->translateCABOrgan(Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$OrganList$OrganEntry;)Lcom/sec/internal/ims/scab/Contact$ContactOrg;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 335
    .end local v2    # "organEntry":Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$OrganList$OrganEntry;
    goto :goto_9

    .line 338
    :cond_c
    return-object v0
.end method

.method private translateCABEmail(Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$CommAddr$UriEntry;)Lcom/sec/internal/ims/scab/Contact$ContactEmail;
    .locals 3
    .param p1, "uriEntry"    # Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$CommAddr$UriEntry;

    .line 251
    new-instance v0, Lcom/sec/internal/ims/scab/Contact$ContactEmail;

    invoke-direct {v0}, Lcom/sec/internal/ims/scab/Contact$ContactEmail;-><init>()V

    .line 252
    .local v0, "email":Lcom/sec/internal/ims/scab/Contact$ContactEmail;
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$CommAddr$UriEntry;->mUri:Ljava/lang/String;

    invoke-static {v1}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->validString(Ljava/lang/String;)Z

    move-result v1

    const-string v2, ""

    if-eqz v1, :cond_0

    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$CommAddr$UriEntry;->mUri:Ljava/lang/String;

    goto :goto_0

    :cond_0
    move-object v1, v2

    :goto_0
    iput-object v1, v0, Lcom/sec/internal/ims/scab/Contact$ContactEmail;->mUri:Ljava/lang/String;

    .line 253
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$CommAddr$UriEntry;->mType:Ljava/lang/String;

    invoke-static {v1}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->validString(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$CommAddr$UriEntry;->mType:Ljava/lang/String;

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    iput-object v1, v0, Lcom/sec/internal/ims/scab/Contact$ContactEmail;->mType:Ljava/lang/String;

    .line 254
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$CommAddr$UriEntry;->mLabel:Ljava/lang/String;

    invoke-static {v1}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->validString(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$CommAddr$UriEntry;->mLabel:Ljava/lang/String;

    goto :goto_2

    :cond_2
    move-object v1, v2

    :goto_2
    iput-object v1, v0, Lcom/sec/internal/ims/scab/Contact$ContactEmail;->mLabel:Ljava/lang/String;

    .line 255
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$CommAddr$UriEntry;->mPref:Ljava/lang/String;

    invoke-static {v1}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->validString(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v2, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$CommAddr$UriEntry;->mPref:Ljava/lang/String;

    :cond_3
    iput-object v2, v0, Lcom/sec/internal/ims/scab/Contact$ContactEmail;->mPref:Ljava/lang/String;

    .line 256
    return-object v0
.end method

.method private translateCABOrgan(Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$OrganList$OrganEntry;)Lcom/sec/internal/ims/scab/Contact$ContactOrg;
    .locals 3
    .param p1, "organEntry"    # Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$OrganList$OrganEntry;

    .line 274
    new-instance v0, Lcom/sec/internal/ims/scab/Contact$ContactOrg;

    invoke-direct {v0}, Lcom/sec/internal/ims/scab/Contact$ContactOrg;-><init>()V

    .line 275
    .local v0, "org":Lcom/sec/internal/ims/scab/Contact$ContactOrg;
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$OrganList$OrganEntry;->mDisplayName:Ljava/lang/String;

    invoke-static {v1}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->validString(Ljava/lang/String;)Z

    move-result v1

    const-string v2, ""

    if-eqz v1, :cond_0

    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$OrganList$OrganEntry;->mDisplayName:Ljava/lang/String;

    goto :goto_0

    :cond_0
    move-object v1, v2

    :goto_0
    iput-object v1, v0, Lcom/sec/internal/ims/scab/Contact$ContactOrg;->mDisplayName:Ljava/lang/String;

    .line 276
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$OrganList$OrganEntry;->mCompany:Ljava/lang/String;

    invoke-static {v1}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->validString(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$OrganList$OrganEntry;->mCompany:Ljava/lang/String;

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    iput-object v1, v0, Lcom/sec/internal/ims/scab/Contact$ContactOrg;->mCompany:Ljava/lang/String;

    .line 277
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$OrganList$OrganEntry;->mDepartment:Ljava/lang/String;

    invoke-static {v1}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->validString(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$OrganList$OrganEntry;->mDepartment:Ljava/lang/String;

    goto :goto_2

    :cond_2
    move-object v1, v2

    :goto_2
    iput-object v1, v0, Lcom/sec/internal/ims/scab/Contact$ContactOrg;->mDepartment:Ljava/lang/String;

    .line 278
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$OrganList$OrganEntry;->mTitle:Ljava/lang/String;

    invoke-static {v1}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->validString(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v2, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$OrganList$OrganEntry;->mTitle:Ljava/lang/String;

    :cond_3
    iput-object v2, v0, Lcom/sec/internal/ims/scab/Contact$ContactOrg;->mTitle:Ljava/lang/String;

    .line 279
    return-object v0
.end method

.method private translateCABTel(Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$CommAddr$TelEntry;)Lcom/sec/internal/ims/scab/Contact$ContactNumber;
    .locals 3
    .param p1, "telEntry"    # Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$CommAddr$TelEntry;

    .line 261
    new-instance v0, Lcom/sec/internal/ims/scab/Contact$ContactNumber;

    invoke-direct {v0}, Lcom/sec/internal/ims/scab/Contact$ContactNumber;-><init>()V

    .line 262
    .local v0, "tel":Lcom/sec/internal/ims/scab/Contact$ContactNumber;
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$CommAddr$TelEntry;->mTelNumber:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$CommAddr$TelEntry$TelNumber;

    const-string v2, ""

    if-eqz v1, :cond_1

    .line 263
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$CommAddr$TelEntry;->mTelNumber:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$CommAddr$TelEntry$TelNumber;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$CommAddr$TelEntry$TelNumber;->mNumber:Ljava/lang/String;

    invoke-static {v1}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->validString(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 264
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$CommAddr$TelEntry;->mTelNumber:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$CommAddr$TelEntry$TelNumber;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$CommAddr$TelEntry$TelNumber;->mNumber:Ljava/lang/String;

    goto :goto_0

    :cond_0
    move-object v1, v2

    :goto_0
    iput-object v1, v0, Lcom/sec/internal/ims/scab/Contact$ContactNumber;->mNumber:Ljava/lang/String;

    .line 266
    :cond_1
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$CommAddr$TelEntry;->mType:Ljava/lang/String;

    invoke-static {v1}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->validString(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$CommAddr$TelEntry;->mType:Ljava/lang/String;

    goto :goto_1

    :cond_2
    move-object v1, v2

    :goto_1
    iput-object v1, v0, Lcom/sec/internal/ims/scab/Contact$ContactNumber;->mType:Ljava/lang/String;

    .line 267
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$CommAddr$TelEntry;->mLabel:Ljava/lang/String;

    invoke-static {v1}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->validString(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$CommAddr$TelEntry;->mLabel:Ljava/lang/String;

    goto :goto_2

    :cond_3
    move-object v1, v2

    :goto_2
    iput-object v1, v0, Lcom/sec/internal/ims/scab/Contact$ContactNumber;->mLabel:Ljava/lang/String;

    .line 268
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$CommAddr$TelEntry;->mPref:Ljava/lang/String;

    invoke-static {v1}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->validString(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v2, p1, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$CommAddr$TelEntry;->mPref:Ljava/lang/String;

    :cond_4
    iput-object v2, v0, Lcom/sec/internal/ims/scab/Contact$ContactNumber;->mPref:Ljava/lang/String;

    .line 269
    return-object v0
.end method

.method private translateToXdmResponse(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;I)Lcom/sec/internal/ims/xdm/event/XdmResponse;
    .locals 16
    .param p1, "httpResponse"    # Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;
    .param p2, "successCode"    # I

    .line 123
    sget-object v0, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "translateToXdmResponse()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 124
    if-eqz p1, :cond_5

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getStatusCode()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_5

    .line 125
    sget-object v0, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "translateToXdmResponse() :  httpResponse: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 126
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getHeaders()Ljava/util/Map;

    move-result-object v0

    .line 128
    .local v0, "headers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    const/4 v1, 0x0

    .line 129
    .local v1, "etag":Ljava/lang/String;
    const-string v2, "etag"

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 130
    .local v2, "headerList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v3, 0x0

    if-eqz v2, :cond_0

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    if-lez v4, :cond_0

    .line 131
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    move-object v1, v4

    check-cast v1, Ljava/lang/String;

    .line 134
    :cond_0
    const/4 v4, 0x0

    .line 135
    .local v4, "retryAfter":Ljava/lang/String;
    const-string/jumbo v5, "retry-after"

    invoke-interface {v0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    move-object v2, v5

    check-cast v2, Ljava/util/List;

    .line 136
    if-eqz v2, :cond_1

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    if-lez v5, :cond_1

    .line 137
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    move-object v4, v5

    check-cast v4, Ljava/lang/String;

    move-object v11, v4

    goto :goto_0

    .line 140
    :cond_1
    move-object v11, v4

    .end local v4    # "retryAfter":Ljava/lang/String;
    .local v11, "retryAfter":Ljava/lang/String;
    :goto_0
    const/4 v4, 0x0

    .line 141
    .local v4, "uuid":Ljava/lang/String;
    const-string v5, "X-Client-UID"

    invoke-interface {v0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    move-object v2, v5

    check-cast v2, Ljava/util/List;

    .line 142
    if-eqz v2, :cond_2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    if-lez v5, :cond_2

    .line 143
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    move-object v4, v5

    check-cast v4, Ljava/lang/String;

    move-object v12, v4

    goto :goto_1

    .line 146
    :cond_2
    move-object v12, v4

    .end local v4    # "uuid":Ljava/lang/String;
    .local v12, "uuid":Ljava/lang/String;
    :goto_1
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getStatusCode()I

    move-result v4

    move/from16 v13, p2

    if-ne v4, v13, :cond_3

    const/4 v3, 0x1

    .line 147
    .local v3, "success":Z
    :cond_3
    const/4 v4, 0x0

    .line 148
    .local v4, "errorReason":Ljava/lang/String;
    if-nez v3, :cond_4

    .line 149
    sget-object v5, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "translateToXdmResponse() :  httpResponse false statusCode = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getStatusCode()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 150
    nop

    .line 151
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getDataString()Ljava/lang/String;

    move-result-object v5

    const-class v6, Lcom/sec/internal/ims/scab/data/GeneralErrorResponse;

    .line 150
    invoke-static {v5, v6}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->parseJsonResponse(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/scab/data/GeneralErrorResponse;

    .line 152
    .local v5, "response":Lcom/sec/internal/ims/scab/data/GeneralErrorResponse;
    if-eqz v5, :cond_4

    iget-object v6, v5, Lcom/sec/internal/ims/scab/data/GeneralErrorResponse;->mError:Ljava/lang/String;

    if-eqz v6, :cond_4

    .line 153
    iget-object v4, v5, Lcom/sec/internal/ims/scab/data/GeneralErrorResponse;->mError:Ljava/lang/String;

    move-object v14, v4

    goto :goto_2

    .line 157
    .end local v5    # "response":Lcom/sec/internal/ims/scab/data/GeneralErrorResponse;
    :cond_4
    move-object v14, v4

    .end local v4    # "errorReason":Ljava/lang/String;
    .local v14, "errorReason":Ljava/lang/String;
    :goto_2
    new-instance v15, Lcom/sec/internal/ims/xdm/event/XdmResponse;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getStatusCode()I

    move-result v6

    move-object v4, v15

    move v5, v3

    move-object v7, v14

    move-object v8, v1

    move-object v9, v11

    move-object v10, v12

    invoke-direct/range {v4 .. v10}, Lcom/sec/internal/ims/xdm/event/XdmResponse;-><init>(ZILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v15

    .line 124
    .end local v0    # "headers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    .end local v1    # "etag":Ljava/lang/String;
    .end local v2    # "headerList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v3    # "success":Z
    .end local v11    # "retryAfter":Ljava/lang/String;
    .end local v12    # "uuid":Ljava/lang/String;
    .end local v14    # "errorReason":Ljava/lang/String;
    :cond_5
    move/from16 v13, p2

    .line 160
    sget-object v0, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "translateToXdmResponse() :  httpResponse is null or httpResponse.getStatusCode()is -1 "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 161
    new-instance v0, Lcom/sec/internal/ims/xdm/event/XdmResponse;

    const/4 v3, 0x0

    const/4 v4, -0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-string/jumbo v5, "response null"

    move-object v2, v0

    invoke-direct/range {v2 .. v8}, Lcom/sec/internal/ims/xdm/event/XdmResponse;-><init>(ZILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method private static validString(Ljava/lang/String;)Z
    .locals 1
    .param p0, "str"    # Ljava/lang/String;

    .line 212
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method


# virtual methods
.method public addCallback(Landroid/os/Message;)I
    .locals 2
    .param p1, "onComplete"    # Landroid/os/Message;

    .line 55
    iget v0, p0, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->mRequestId:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->mRequestId:I

    .line 56
    .local v0, "requestId":I
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->mRequestCallbacks:Landroid/util/SparseArray;

    invoke-virtual {v1, v0, p1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 57
    return v0
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 5
    .param p1, "msg"    # Landroid/os/Message;

    .line 86
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 87
    .local v0, "rid":I
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->findAndRemoveCallback(I)Landroid/os/Message;

    move-result-object v1

    .line 88
    .local v1, "callback":Landroid/os/Message;
    if-nez v1, :cond_0

    .line 89
    sget-object v2, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "handleMessage()- Callback is null for rid: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    return-void

    .line 92
    :cond_0
    sget-object v2, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "handle message: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p1, Landroid/os/Message;->what:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 93
    iget v2, p1, Landroid/os/Message;->what:I

    const/16 v3, 0xc8

    if-eqz v2, :cond_3

    const/4 v4, 0x1

    if-eq v2, v4, :cond_2

    const/4 v4, 0x2

    if-eq v2, v4, :cond_1

    const/4 v4, 0x3

    if-eq v2, v4, :cond_1

    const/4 v4, 0x4

    if-eq v2, v4, :cond_1

    const/4 v4, 0x5

    if-eq v2, v4, :cond_1

    .line 117
    sget-object v2, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "handleMessage(): unhandled event - "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 111
    :cond_1
    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    invoke-direct {p0, v2, v3}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->translateToXdmResponse(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;I)Lcom/sec/internal/ims/xdm/event/XdmResponse;

    move-result-object v2

    iput-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 113
    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    .line 114
    goto :goto_0

    .line 100
    :cond_2
    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    invoke-direct {p0, v2, v3}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->translateToXdmResponse(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;I)Lcom/sec/internal/ims/xdm/event/XdmResponse;

    move-result-object v2

    iput-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 102
    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    .line 104
    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    invoke-direct {p0, v0, v2}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->handleParseGetBad(ILcom/sec/internal/ims/util/httpclient/HttpResponseParams;)V

    .line 105
    goto :goto_0

    .line 95
    :cond_3
    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    const-class v4, Lcom/sec/internal/ims/scab/data/BanResponse;

    invoke-static {v2, v4, v3}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->parseJsonArrayResponse(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;Ljava/lang/Class;I)Ljava/util/List;

    move-result-object v2

    iput-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 97
    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    .line 98
    nop

    .line 120
    :goto_0
    return-void
.end method

.method public registerNotifyListener(ILandroid/os/Handler;ILjava/lang/Object;)V
    .locals 3
    .param p1, "rid"    # I
    .param p2, "h"    # Landroid/os/Handler;
    .param p3, "what"    # I
    .param p4, "userObj"    # Ljava/lang/Object;

    .line 69
    sget-object v0, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "registerNotifyListener(): rid = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", handler = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 70
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", what = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 69
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 72
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->mNotifyRegistrants:Landroid/util/SparseArray;

    new-instance v1, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v1, p2, p3, p4}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {v0, p1, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 73
    return-void
.end method
