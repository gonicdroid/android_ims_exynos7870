.class public Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;
.super Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;
.source "WSGGetTRN.java"


# static fields
.field private static final DEFAULT_ISIM_DOMAIN:Ljava/lang/String; = "msg.pc.t-mobile.com"

.field private static final DEVICE_ATTR_ID_NAME:Ljava/lang/String; = "id"

.field private static final FEATURE_INDENT_OUTPUT:Ljava/lang/String; = "http://xmlpull.org/v1/doc/features.html#indent-output"

.field private static final GET_TRN:I = 0x1

.field private static final GET_TRN_RESPONSE:I = 0x2

.field private static final HEADER_LOCATION:Ljava/lang/String; = "location"

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final NAMESPACE_CIVIC_ADDRESS:Ljava/lang/String; = "urn:ietf:params:xml:ns:pidf:geopriv10:civicAddr"

.field private static final NAMESPACE_DATA_MODEL:Ljava/lang/String; = "urn:ietf:params:xml:ns:pidf:data-model"

.field private static final NAMESPACE_GEOPRIV:Ljava/lang/String; = "urn:ietf:params:xml:ns:pidf:geopriv10"

.field private static final NAMESPACE_GML:Ljava/lang/String; = "http://www.opengis.net/gml"

.field private static final NAMESPACE_IMRN_TPC:Ljava/lang/String; = "urn:oma:xml:rest:netapi:thirdpartycall:1"

.field private static final PRESENCE_ATTR_ENTITY_NAME:Ljava/lang/String; = "entity"

.field private static final PRESENCE_ATTR_XMLNS_NAME:Ljava/lang/String; = "xmlns"

.field private static final PRESENCE_ATTR_XMLNS_VALUE:Ljava/lang/String; = "urn:ietf:params:xml:ns:pidf"

.field private static final SCHEME_URI:Ljava/lang/String; = "sip"

.field private static final TAG_NAME_ASSERTED_ADDRESS:Ljava/lang/String; = "assertedAddress"

.field private static final TAG_NAME_CALL_TYPE:Ljava/lang/String; = "callType"

.field private static final TAG_NAME_CIVIC_ADDRESS:Ljava/lang/String; = "civicAddress"

.field private static final TAG_NAME_CLIENT_CORRELATOR:Ljava/lang/String; = "clientCorrelator"

.field private static final TAG_NAME_COUNTRY:Ljava/lang/String; = "country"

.field private static final TAG_NAME_DEVICE:Ljava/lang/String; = "device"

.field private static final TAG_NAME_DEVICE_ID:Ljava/lang/String; = "deviceID"

.field private static final TAG_NAME_GEO_PRIV:Ljava/lang/String; = "geopriv"

.field private static final TAG_NAME_IMRN_INFO:Ljava/lang/String; = "imrnInformation"

.field private static final TAG_NAME_LOCATION_INFO:Ljava/lang/String; = "location-info"

.field private static final TAG_NAME_PARTICIPANT_ADDRESS:Ljava/lang/String; = "participantAddress"

.field private static final TAG_NAME_PRESENCE:Ljava/lang/String; = "presence"

.field private static final TAG_NAME_SIP_INSTANCE:Ljava/lang/String; = "sipInstance"

.field private static final TAG_NAME_TIMESTAMP:Ljava/lang/String; = "timestamp"


# instance fields
.field private mContext:Landroid/content/Context;

.field private mFromMsisdn:Ljava/lang/String;

.field private mIsimDomain:Ljava/lang/String;

.field private mNativeMsisdn:Ljava/lang/String;

.field private mSIT:Ljava/lang/String;

.field private mToMsisdns:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mTrnReceivedListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/TRNReceivedListener;

.field private mWsgClient:Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 34
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/TRNReceivedListener;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;)V
    .locals 6
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "baseFlowImpl"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;
    .param p4, "trnReceivedListener"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/TRNReceivedListener;
    .param p5, "nsdsDatabaseHelper"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    .line 82
    invoke-direct {p0, p1, p2, p3, p5}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;)V

    .line 83
    iput-object p2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->mContext:Landroid/content/Context;

    .line 84
    iput-object p4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->mTrnReceivedListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/TRNReceivedListener;

    .line 87
    invoke-virtual {p3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v0

    .line 88
    .local v0, "slotId":I
    new-instance v1, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->mContext:Landroid/content/Context;

    invoke-virtual {p3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v3

    .line 89
    invoke-virtual {p3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->mContext:Landroid/content/Context;

    invoke-static {v5, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSHelper;->getImei(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->mWsgClient:Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;

    .line 91
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/sec/internal/ims/util/os/TelephonyManagerWrapper;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/util/os/ITelephonyManager;

    move-result-object v1

    .line 92
    .local v1, "telephonyManager":Lcom/sec/internal/ims/util/os/ITelephonyManager;
    invoke-virtual {p3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/SimManager;->getSubscriptionId()I

    move-result v2

    .line 93
    .local v2, "subscriptionId":I
    invoke-interface {v1, v2}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getIsimDomain(I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->mIsimDomain:Ljava/lang/String;

    .line 94
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->mIsimDomain:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 95
    const-string v3, "msg.pc.t-mobile.com"

    iput-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->mIsimDomain:Ljava/lang/String;

    .line 97
    :cond_0
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->LOG_TAG:Ljava/lang/String;

    const-string v4, "created."

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 98
    return-void
.end method

.method private buildAddressUri(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "scheme"    # Ljava/lang/String;
    .param p2, "msisdn"    # Ljava/lang/String;

    .line 246
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 247
    .local v0, "builder":Ljava/lang/StringBuilder;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 248
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 249
    const-string/jumbo v1, "sip"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 250
    const-string v1, "@"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 251
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->mIsimDomain:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 253
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private buildImrnInformation(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;
    .locals 16
    .param p1, "nativeMsisdn"    # Ljava/lang/String;
    .param p2, "fromMsisdn"    # Ljava/lang/String;
    .param p3, "callType"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 200
    .local p4, "toMsisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    move-object/from16 v1, p0

    const-string/jumbo v0, "sipInstance"

    const-string v2, "clientCorrelator"

    const-string v3, "assertedAddress"

    const-string v4, "callType"

    const-string v5, "imrnInformation"

    const-string/jumbo v6, "sip"

    const-string/jumbo v7, "urn:oma:xml:rest:netapi:thirdpartycall:1"

    const-string/jumbo v8, "participantAddress"

    const-string v9, ""

    invoke-static {}, Landroid/util/Xml;->newSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object v10

    .line 201
    .local v10, "serializer":Lorg/xmlpull/v1/XmlSerializer;
    new-instance v11, Ljava/io/StringWriter;

    invoke-direct {v11}, Ljava/io/StringWriter;-><init>()V

    .line 204
    .local v11, "writer":Ljava/io/StringWriter;
    :try_start_0
    invoke-interface {v10, v11}, Lorg/xmlpull/v1/XmlSerializer;->setOutput(Ljava/io/Writer;)V

    .line 205
    const-string v12, "UTF-8"

    const/4 v13, 0x0

    invoke-interface {v10, v12, v13}, Lorg/xmlpull/v1/XmlSerializer;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 206
    const-string v12, "http://xmlpull.org/v1/doc/features.html#indent-output"

    const/4 v13, 0x1

    invoke-interface {v10, v12, v13}, Lorg/xmlpull/v1/XmlSerializer;->setFeature(Ljava/lang/String;Z)V

    .line 207
    const-string/jumbo v12, "tpc"

    invoke-interface {v10, v12, v7}, Lorg/xmlpull/v1/XmlSerializer;->setPrefix(Ljava/lang/String;Ljava/lang/String;)V

    .line 208
    invoke-interface {v10, v7, v5}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 210
    invoke-interface {v10, v9, v8}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3

    .line 211
    move-object/from16 v12, p1

    :try_start_1
    invoke-direct {v1, v6, v12}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->buildAddressUri(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-interface {v10, v13}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 212
    invoke-interface {v10, v9, v8}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 214
    invoke-interface/range {p4 .. p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_0
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_0

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    .line 215
    .local v14, "toMsisdn":Ljava/lang/String;
    invoke-interface {v10, v9, v8}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 216
    invoke-direct {v1, v6, v14}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->buildAddressUri(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-interface {v10, v15}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 217
    invoke-interface {v10, v9, v8}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 218
    nop

    .end local v14    # "toMsisdn":Ljava/lang/String;
    goto :goto_0

    .line 220
    :cond_0
    invoke-interface {v10, v9, v4}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    .line 221
    move-object/from16 v8, p3

    :try_start_2
    invoke-interface {v10, v8}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 222
    invoke-interface {v10, v9, v4}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 224
    invoke-interface {v10, v9, v3}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 225
    move-object/from16 v4, p2

    :try_start_3
    invoke-direct {v1, v6, v4}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->buildAddressUri(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v10, v6}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 226
    invoke-interface {v10, v9, v3}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 228
    invoke-interface {v10, v9, v2}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 229
    const-string v3, "104567"

    invoke-interface {v10, v3}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 230
    invoke-interface {v10, v9, v2}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 232
    invoke-interface {v10, v9, v0}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 233
    iget-object v2, v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->mContext:Landroid/content/Context;

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/sec/internal/ims/entitlement/util/DeviceIdHelper;->getDeviceId(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v10, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 234
    invoke-interface {v10, v9, v0}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 236
    invoke-interface {v10, v7, v5}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 237
    invoke-interface {v10}, Lorg/xmlpull/v1/XmlSerializer;->endDocument()V

    .line 239
    invoke-virtual {v11}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    return-object v0

    .line 240
    :catch_0
    move-exception v0

    goto :goto_2

    :catch_1
    move-exception v0

    move-object/from16 v4, p2

    goto :goto_2

    :catch_2
    move-exception v0

    goto :goto_1

    :catch_3
    move-exception v0

    move-object/from16 v12, p1

    :goto_1
    move-object/from16 v4, p2

    move-object/from16 v8, p3

    .line 241
    .local v0, "e":Ljava/lang/Exception;
    :goto_2
    new-instance v2, Ljava/lang/RuntimeException;

    invoke-direct {v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v2
.end method

.method private buildPidfPart(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 18
    .param p1, "country"    # Ljava/lang/String;
    .param p2, "nativeMsisdn"    # Ljava/lang/String;

    .line 257
    move-object/from16 v1, p0

    const-string/jumbo v0, "timestamp"

    const-string v2, "deviceID"

    const-string v3, "country"

    const-string v4, "civicAddress"

    const-string v5, "location-info"

    const-string v6, "geopriv"

    const-string v7, "device"

    const-string/jumbo v8, "presence"

    const-string v9, ""

    const-string/jumbo v10, "urn:ietf:params:xml:ns:pidf:geopriv10:civicAddr"

    const-string/jumbo v11, "urn:ietf:params:xml:ns:pidf:geopriv10"

    const-string/jumbo v12, "urn:ietf:params:xml:ns:pidf:data-model"

    invoke-static {}, Landroid/util/Xml;->newSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object v13

    .line 258
    .local v13, "serializer":Lorg/xmlpull/v1/XmlSerializer;
    new-instance v14, Ljava/io/StringWriter;

    invoke-direct {v14}, Ljava/io/StringWriter;-><init>()V

    .line 260
    .local v14, "writer":Ljava/io/StringWriter;
    :try_start_0
    invoke-interface {v13, v14}, Lorg/xmlpull/v1/XmlSerializer;->setOutput(Ljava/io/Writer;)V

    .line 261
    const-string v15, "UTF-8"
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3

    move-object/from16 v16, v14

    .end local v14    # "writer":Ljava/io/StringWriter;
    .local v16, "writer":Ljava/io/StringWriter;
    const/4 v14, 0x0

    :try_start_1
    invoke-interface {v13, v15, v14}, Lorg/xmlpull/v1/XmlSerializer;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 262
    const-string v14, "http://xmlpull.org/v1/doc/features.html#indent-output"

    const/4 v15, 0x1

    invoke-interface {v13, v14, v15}, Lorg/xmlpull/v1/XmlSerializer;->setFeature(Ljava/lang/String;Z)V

    .line 263
    const-string v14, "dm"

    invoke-interface {v13, v14, v12}, Lorg/xmlpull/v1/XmlSerializer;->setPrefix(Ljava/lang/String;Ljava/lang/String;)V

    .line 264
    const-string v14, "gp"

    invoke-interface {v13, v14, v11}, Lorg/xmlpull/v1/XmlSerializer;->setPrefix(Ljava/lang/String;Ljava/lang/String;)V

    .line 265
    const-string v14, "gml"

    const-string v15, "http://www.opengis.net/gml"

    invoke-interface {v13, v14, v15}, Lorg/xmlpull/v1/XmlSerializer;->setPrefix(Ljava/lang/String;Ljava/lang/String;)V

    .line 266
    const-string v14, "cl"

    invoke-interface {v13, v14, v10}, Lorg/xmlpull/v1/XmlSerializer;->setPrefix(Ljava/lang/String;Ljava/lang/String;)V

    .line 267
    invoke-interface {v13, v9, v8}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 268
    const-string/jumbo v14, "xmlns"

    const-string/jumbo v15, "urn:ietf:params:xml:ns:pidf"

    invoke-interface {v13, v9, v14, v15}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 269
    const-string v14, "entity"
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    move-object/from16 v15, p2

    move-object/from16 v17, v8

    :try_start_2
    invoke-direct {v1, v15}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->getPresenceAttrEntityValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v13, v9, v14, v8}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 270
    invoke-interface {v13, v12, v7}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 271
    const-string v8, "id"

    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->getDeviceIdValue()Ljava/lang/String;

    move-result-object v14

    invoke-interface {v13, v9, v8, v14}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 272
    invoke-interface {v13, v11, v6}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 273
    invoke-interface {v13, v11, v5}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 274
    invoke-interface {v13, v10, v4}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 275
    invoke-interface {v13, v10, v3}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 276
    move-object/from16 v8, p1

    :try_start_3
    invoke-interface {v13, v8}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 277
    invoke-interface {v13, v10, v3}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 278
    invoke-interface {v13, v10, v4}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 279
    invoke-interface {v13, v11, v5}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 280
    invoke-interface {v13, v11, v6}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 282
    invoke-interface {v13, v12, v2}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 283
    iget-object v3, v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->mContext:Landroid/content/Context;

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lcom/sec/internal/ims/entitlement/util/DeviceIdHelper;->getDeviceId(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v13, v3}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 284
    invoke-interface {v13, v12, v2}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 285
    invoke-interface {v13, v12, v0}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 286
    invoke-static {}, Lcom/sec/internal/ims/entitlement/util/DateUtil;->getTimeStampForTrn()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v13, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 287
    invoke-interface {v13, v12, v0}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 289
    invoke-interface {v13, v12, v7}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 291
    move-object/from16 v0, v17

    invoke-interface {v13, v9, v0}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 292
    invoke-interface {v13}, Lorg/xmlpull/v1/XmlSerializer;->endDocument()V

    .line 293
    invoke-virtual/range {v16 .. v16}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    return-object v0

    .line 294
    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    move-object/from16 v8, p1

    goto :goto_0

    :catch_2
    move-exception v0

    move-object/from16 v8, p1

    move-object/from16 v15, p2

    goto :goto_0

    .end local v16    # "writer":Ljava/io/StringWriter;
    .restart local v14    # "writer":Ljava/io/StringWriter;
    :catch_3
    move-exception v0

    move-object/from16 v8, p1

    move-object/from16 v15, p2

    move-object/from16 v16, v14

    .line 295
    .end local v14    # "writer":Ljava/io/StringWriter;
    .local v0, "e":Ljava/lang/Exception;
    .restart local v16    # "writer":Ljava/io/StringWriter;
    :goto_0
    new-instance v2, Ljava/lang/RuntimeException;

    invoke-direct {v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v2
.end method

.method private getDeviceIdValue()Ljava/lang/String;
    .locals 2

    .line 301
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->mContext:Landroid/content/Context;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sec/internal/ims/entitlement/util/DeviceIdHelper;->getDeviceId(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getPresenceAttrEntityValue(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "nativeMsisdn"    # Ljava/lang/String;

    .line 306
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "pres:%s@"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->mIsimDomain:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private parseResponse(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)Ljava/lang/String;
    .locals 6
    .param p1, "responseParams"    # Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    .line 171
    const-string v0, ""

    .line 172
    .local v0, "imrn":Ljava/lang/String;
    if-eqz p1, :cond_2

    .line 173
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getStatusCode()I

    move-result v1

    .line 174
    .local v1, "statusCode":I
    const/16 v2, 0xc9

    if-eq v1, v2, :cond_0

    const/16 v2, 0xc8

    if-ne v1, v2, :cond_1

    .line 175
    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getHeaders()Ljava/util/Map;

    move-result-object v2

    const-string v3, "location"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 176
    .local v2, "locationUris":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-eqz v2, :cond_1

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_1

    .line 177
    const/4 v3, 0x0

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 178
    .local v3, "imrnUri":Ljava/lang/String;
    const-string/jumbo v4, "tel:"

    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    .line 179
    .local v4, "indexOfTelUri":I
    const/4 v5, -0x1

    if-eq v4, v5, :cond_1

    .line 180
    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 184
    .end local v1    # "statusCode":I
    .end local v2    # "locationUris":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v3    # "imrnUri":Ljava/lang/String;
    .end local v4    # "indexOfTelUri":I
    :cond_1
    goto :goto_0

    .line 185
    :cond_2
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "parse response TRN:HttpResponseParams is NULL"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 187
    :goto_0
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "parse response TRN:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 188
    return-object v0
.end method

.method private postTRNRequest(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    .locals 8
    .param p1, "nativeMsisdn"    # Ljava/lang/String;
    .param p2, "fromMsisdn"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 151
    .local p3, "toMsisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getTRN()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 152
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;

    invoke-direct {v0}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;-><init>()V

    .line 153
    .local v0, "getTrnRequest":Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;
    iput-object p2, v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;->msisdn:Ljava/lang/String;

    .line 154
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->mSIT:Ljava/lang/String;

    iput-object v1, v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;->mSIT:Ljava/lang/String;

    .line 155
    const-string v1, "getTRN"

    iput-object v1, v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;->method:Ljava/lang/String;

    .line 156
    iget-object v1, v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;->msisdn:Ljava/lang/String;

    const-string v2, "MOC"

    invoke-direct {p0, p1, v1, v2, p3}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->buildImrnInformation(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;

    move-result-object v1

    .line 157
    .local v1, "postBody":Ljava/lang/String;
    const-string v2, "US"

    invoke-direct {p0, v2, p1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->buildPidfPart(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 159
    .local v2, "pidfPart":Ljava/lang/String;
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 160
    .local v3, "multiParts":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;"
    new-instance v4, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;

    const-string v5, "form-data;name=\"attachments\""

    const-string v6, "application/xml"

    invoke-direct {v4, v5, v6, v1}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 162
    .local v4, "httpPostBody":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 164
    new-instance v6, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;

    const-string v7, "application/pidf+xml"

    invoke-direct {v6, v5, v7, v2}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    move-object v5, v6

    .line 166
    .local v5, "httpPidfBody":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 167
    iget-object v6, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->mWsgClient:Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;

    const/4 v7, 0x2

    invoke-virtual {p0, v7}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->obtainMessage(I)Landroid/os/Message;

    move-result-object v7

    invoke-virtual {v6, v0, v3, v7}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->executeMultipartRequest(Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;Ljava/util/List;Landroid/os/Message;)V

    .line 168
    return-void
.end method

.method private reportResult(Ljava/lang/String;)V
    .locals 3
    .param p1, "imrn"    # Ljava/lang/String;

    .line 133
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->mTrnReceivedListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/TRNReceivedListener;

    if-eqz v0, :cond_0

    .line 134
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->mFromMsisdn:Ljava/lang/String;

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->mToMsisdns:Ljava/util/List;

    invoke-interface {v0, v1, v2, p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/TRNReceivedListener;->onTRNReceived(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)V

    .line 136
    :cond_0
    return-void
.end method


# virtual methods
.method public getTRN(JLjava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)V
    .locals 1
    .param p1, "lineId"    # J
    .param p3, "nativeMsisdn"    # Ljava/lang/String;
    .param p4, "fromMsisdn"    # Ljava/lang/String;
    .param p6, "sit"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 142
    .local p5, "toMsisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iput-wide p1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->mLineId:J

    .line 143
    iput-object p3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->mNativeMsisdn:Ljava/lang/String;

    .line 144
    iput-object p4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->mFromMsisdn:Ljava/lang/String;

    .line 145
    iput-object p5, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->mToMsisdns:Ljava/util/List;

    .line 146
    iput-object p6, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->mSIT:Ljava/lang/String;

    .line 147
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->sendMessage(Landroid/os/Message;)Z

    .line 148
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 6
    .param p1, "msg"    # Landroid/os/Message;

    .line 103
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleMessage: evt "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v2, 0x2

    if-eq v0, v2, :cond_0

    .line 127
    invoke-super {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->handleMessage(Landroid/os/Message;)V

    goto :goto_0

    .line 116
    :cond_0
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    .line 117
    .local v0, "responseParams":Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->parseResponse(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)Ljava/lang/String;

    move-result-object v2

    .line 118
    .local v2, "imrn":Ljava/lang/String;
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "TRN: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 119
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getStatusCode()I

    move-result v3

    const/16 v4, 0x191

    if-ne v3, v4, :cond_1

    .line 120
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->mPendingRequestMsg:Landroid/os/Message;

    .line 121
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->mFromMsisdn:Ljava/lang/String;

    invoke-super {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->retryForAuthorizationFailed(Ljava/lang/String;)V

    goto :goto_0

    .line 123
    :cond_1
    invoke-direct {p0, v2}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->reportResult(Ljava/lang/String;)V

    .line 125
    goto :goto_0

    .line 107
    .end local v0    # "responseParams":Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;
    .end local v2    # "imrn":Ljava/lang/String;
    :cond_2
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 108
    .local v0, "arg1":I
    const/16 v1, 0xa

    if-ne v1, v0, :cond_3

    .line 109
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Retrieve new SIT failed. report back to caller"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 110
    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->reportResult(Ljava/lang/String;)V

    goto :goto_0

    .line 112
    :cond_3
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->mNativeMsisdn:Ljava/lang/String;

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->mFromMsisdn:Ljava/lang/String;

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->mToMsisdns:Ljava/util/List;

    invoke-direct {p0, v1, v2, v3}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGGetTRN;->postTRNRequest(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 114
    nop

    .line 130
    .end local v0    # "arg1":I
    :goto_0
    return-void
.end method
