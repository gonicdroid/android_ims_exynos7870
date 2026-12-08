.class public Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;
.super Landroid/os/Handler;
.source "FaxHandler.java"

# interfaces
.implements Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;
.implements Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler$Direction;
    }
.end annotation


# static fields
.field public static final CREDENTIAL_EXPIRED:I = 0x100

.field private static final FAX_MSG:Ljava/lang/String; = "fax-message"

.field private static final MIME_VERSION:Ljava/lang/String; = "1.0"

.field private static REPORT_REQUESTED:Ljava/lang/String; = null

.field public static final RETRIEVE_FAX:I = 0x309

.field private static final SCHEME_URI_TEL:Ljava/lang/String; = "tel"

.field public static final SEND_ERROR_NO_RETRY:I = 0x2

.field public static final SEND_FAX:I

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mBufferDbTranslation:Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;

.field public mFaxLine:Ljava/lang/String;

.field mFaxObject:Lcom/sec/internal/omanetapi/nms/data/Object;

.field public mFilePath:Ljava/lang/String;

.field private final mINetAPIEventListener:Lcom/sec/internal/ims/cmstore/interfaces/INetAPIEventListener;

.field private mIsimDomain:Ljava/lang/String;

.field public mToLine:Ljava/lang/String;

.field private final mUpdateFromCloudRegistrants:Lcom/sec/internal/ims/util/RegistrantList;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 55
    const-class v0, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->TAG:Ljava/lang/String;

    .line 57
    const-string/jumbo v0, "true"

    sput-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->REPORT_REQUESTED:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/cmstore/omanetapi/OMANetAPIHandler;)V
    .locals 1
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "netAPIHandler"    # Lcom/sec/internal/ims/cmstore/omanetapi/OMANetAPIHandler;

    .line 80
    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 65
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->mUpdateFromCloudRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 69
    const-string v0, ""

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->mFilePath:Ljava/lang/String;

    .line 70
    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->mFaxLine:Ljava/lang/String;

    .line 71
    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->mToLine:Ljava/lang/String;

    .line 72
    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->mIsimDomain:Ljava/lang/String;

    .line 73
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->mFaxObject:Lcom/sec/internal/omanetapi/nms/data/Object;

    .line 81
    new-instance v0, Lcom/sec/internal/omanetapi/nms/data/Object;

    invoke-direct {v0}, Lcom/sec/internal/omanetapi/nms/data/Object;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->mFaxObject:Lcom/sec/internal/omanetapi/nms/data/Object;

    .line 82
    new-instance v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;

    invoke-direct {v0, p2}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->mBufferDbTranslation:Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;

    .line 83
    iput-object p3, p0, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->mINetAPIEventListener:Lcom/sec/internal/ims/cmstore/interfaces/INetAPIEventListener;

    .line 84
    return-void
.end method

.method private buildAddressUri(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "scheme"    # Ljava/lang/String;
    .param p2, "msisdn"    # Ljava/lang/String;

    .line 242
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 243
    .local v0, "builder":Ljava/lang/StringBuilder;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ":+"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 244
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 245
    const-string/jumbo v1, "sip"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 246
    const-string v1, "@"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 247
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->mIsimDomain:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 249
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private buildNMSObjectJson(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 17
    .param p1, "toMsisdn"    # Ljava/lang/String;
    .param p2, "fromMsisdn"    # Ljava/lang/String;
    .param p3, "messageId"    # Ljava/lang/String;

    .line 193
    move-object/from16 v0, p0

    new-instance v1, Ljava/text/SimpleDateFormat;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    const-string/jumbo v3, "yyyy-MM-dd\'T\'HH:mm:ssZ"

    invoke-direct {v1, v3, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 194
    .local v1, "sFormatOfName":Ljava/text/SimpleDateFormat;
    const-string v2, "UTC"

    invoke-static {v2}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 196
    new-instance v2, Ljava/util/Date;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-direct {v2, v3, v4}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    .line 198
    .local v2, "date":Ljava/lang/String;
    new-instance v3, Lcom/sec/internal/omanetapi/nms/data/AttributeContent;

    sget-object v4, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler$Direction;->Out:Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler$Direction;

    .line 199
    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler$Direction;->toString()Ljava/lang/String;

    move-result-object v10

    const-string/jumbo v4, "tel"

    move-object/from16 v15, p2

    invoke-direct {v0, v4, v15}, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->buildAddressUri(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const/4 v5, 0x1

    new-array v13, v5, [Ljava/lang/String;

    .line 200
    move-object/from16 v14, p1

    invoke-direct {v0, v4, v14}, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->buildAddressUri(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v13, v5

    sget-object v4, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->REPORT_REQUESTED:Ljava/lang/String;

    const-string v7, "fax-message"

    const-string v9, "1.0"

    const-string v11, "12345"

    const-string v16, "Multipart/fax-message"

    move-object v5, v3

    move-object v6, v2

    move-object/from16 v8, p3

    move-object/from16 v14, v16

    move-object v15, v4

    invoke-direct/range {v5 .. v15}, Lcom/sec/internal/omanetapi/nms/data/AttributeContent;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 202
    .local v3, "attributeContent":Lcom/sec/internal/omanetapi/nms/data/AttributeContent;
    new-instance v4, Lcom/sec/internal/omanetapi/nms/data/AttributeList;

    invoke-direct {v4}, Lcom/sec/internal/omanetapi/nms/data/AttributeList;-><init>()V

    .line 203
    .local v4, "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    new-instance v5, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;

    invoke-direct {v5}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;-><init>()V

    .line 205
    .local v5, "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    iget-object v6, v0, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->mFaxObject:Lcom/sec/internal/omanetapi/nms/data/Object;

    const-string v7, "/Media Folder/FAX Media"

    iput-object v7, v6, Lcom/sec/internal/omanetapi/nms/data/Object;->parentFolderPath:Ljava/lang/String;

    .line 206
    iput-object v4, v6, Lcom/sec/internal/omanetapi/nms/data/Object;->attributes:Lcom/sec/internal/omanetapi/nms/data/AttributeList;

    .line 208
    iget-object v6, v3, Lcom/sec/internal/omanetapi/nms/data/AttributeContent;->date:Ljava/lang/String;

    invoke-direct {v0, v6}, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->createStringArr(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setDate([Ljava/lang/String;)V

    .line 209
    iget-object v6, v3, Lcom/sec/internal/omanetapi/nms/data/AttributeContent;->messageContext:Ljava/lang/String;

    invoke-direct {v0, v6}, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->createStringArr(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setMessageContext([Ljava/lang/String;)V

    .line 210
    iget-object v6, v3, Lcom/sec/internal/omanetapi/nms/data/AttributeContent;->messageId:Ljava/lang/String;

    invoke-direct {v0, v6}, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->createStringArr(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setMessageId([Ljava/lang/String;)V

    .line 211
    iget-object v6, v3, Lcom/sec/internal/omanetapi/nms/data/AttributeContent;->miMeVersion:Ljava/lang/String;

    invoke-direct {v0, v6}, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->createStringArr(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setMimeVersion([Ljava/lang/String;)V

    .line 212
    iget-object v6, v3, Lcom/sec/internal/omanetapi/nms/data/AttributeContent;->direction:Ljava/lang/String;

    invoke-direct {v0, v6}, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->createStringArr(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setDirection([Ljava/lang/String;)V

    .line 213
    iget-object v6, v3, Lcom/sec/internal/omanetapi/nms/data/AttributeContent;->clientCorrelator:Ljava/lang/String;

    invoke-direct {v0, v6}, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->createStringArr(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setClientCorrelator([Ljava/lang/String;)V

    .line 214
    iget-object v6, v3, Lcom/sec/internal/omanetapi/nms/data/AttributeContent;->from:Ljava/lang/String;

    invoke-direct {v0, v6}, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->createStringArr(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setFrom([Ljava/lang/String;)V

    .line 215
    iget-object v6, v3, Lcom/sec/internal/omanetapi/nms/data/AttributeContent;->to:[Ljava/lang/String;

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setTo([Ljava/lang/String;)V

    .line 216
    iget-object v6, v3, Lcom/sec/internal/omanetapi/nms/data/AttributeContent;->contentType:Ljava/lang/String;

    invoke-direct {v0, v6}, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->createStringArr(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setContentType([Ljava/lang/String;)V

    .line 217
    iget-object v6, v3, Lcom/sec/internal/omanetapi/nms/data/AttributeContent;->reportRequested:Ljava/lang/String;

    invoke-direct {v0, v6}, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->createStringArr(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setReportRequested([Ljava/lang/String;)V

    .line 219
    iget-object v6, v0, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->mFaxObject:Lcom/sec/internal/omanetapi/nms/data/Object;

    invoke-virtual {v5}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->getAttributeList()Lcom/sec/internal/omanetapi/nms/data/AttributeList;

    move-result-object v7

    iput-object v7, v6, Lcom/sec/internal/omanetapi/nms/data/Object;->attributes:Lcom/sec/internal/omanetapi/nms/data/AttributeList;

    .line 221
    new-instance v6, Lcom/google/gson/GsonBuilder;

    invoke-direct {v6}, Lcom/google/gson/GsonBuilder;-><init>()V

    .line 222
    .local v6, "gsonBuilder":Lcom/google/gson/GsonBuilder;
    const-class v7, Lcom/sec/internal/omanetapi/nms/data/Object;

    new-instance v8, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/FaxSerializer;

    invoke-direct {v8}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/FaxSerializer;-><init>()V

    invoke-virtual {v6, v7, v8}, Lcom/google/gson/GsonBuilder;->registerTypeAdapter(Ljava/lang/reflect/Type;Ljava/lang/Object;)Lcom/google/gson/GsonBuilder;

    .line 224
    invoke-virtual {v6}, Lcom/google/gson/GsonBuilder;->setPrettyPrinting()Lcom/google/gson/GsonBuilder;

    .line 225
    invoke-virtual {v6}, Lcom/google/gson/GsonBuilder;->create()Lcom/google/gson/Gson;

    move-result-object v7

    .line 227
    .local v7, "gson":Lcom/google/gson/Gson;
    iget-object v8, v0, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->mFaxObject:Lcom/sec/internal/omanetapi/nms/data/Object;

    const-class v9, Lcom/sec/internal/omanetapi/nms/data/Object;

    invoke-virtual {v7, v8, v9}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;Ljava/lang/reflect/Type;)Ljava/lang/String;

    move-result-object v8

    .line 230
    .local v8, "json":Ljava/lang/String;
    return-object v8
.end method

.method private createStringArr(Ljava/lang/String;)[Ljava/lang/String;
    .locals 2
    .param p1, "str"    # Ljava/lang/String;

    .line 235
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 236
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    return-object v0

    .line 238
    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private getFileContentInBytes(Ljava/lang/String;)[B
    .locals 8
    .param p1, "filePath"    # Ljava/lang/String;

    .line 253
    const-string v0, "getRcsFilePayloadFromPath :: "

    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->TAG:Ljava/lang/String;

    const-string v2, "getRcsFilePayloadFromPath"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 254
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 255
    .local v1, "baos":Ljava/io/ByteArrayOutputStream;
    const/4 v2, 0x0

    .line 257
    .local v2, "is":Ljava/io/FileInputStream;
    :try_start_0
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    move-object v2, v3

    .line 258
    const/16 v3, 0x100

    new-array v3, v3, [B

    .line 261
    .local v3, "buffer":[B
    invoke-virtual {v2, v3}, Ljava/io/FileInputStream;->read([B)I

    move-result v4

    .line 262
    .local v4, "read":I
    sget-object v5, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "getRcsFilePayloadFromPath, bytes "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 263
    :goto_0
    if-ltz v4, :cond_0

    .line 264
    const/4 v5, 0x0

    invoke-virtual {v1, v3, v5, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 265
    invoke-virtual {v2, v3}, Ljava/io/FileInputStream;->read([B)I

    move-result v5
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move v4, v5

    goto :goto_0

    .line 274
    .end local v3    # "buffer":[B
    .end local v4    # "read":I
    :cond_0
    nop

    .line 276
    :try_start_1
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 279
    goto :goto_1

    .line 277
    :catch_0
    move-exception v0

    .line 278
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 282
    .end local v0    # "e":Ljava/io/IOException;
    :goto_1
    nop

    .line 284
    :try_start_2
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    .line 287
    :goto_2
    goto :goto_5

    .line 285
    :catch_1
    move-exception v0

    .line 286
    .restart local v0    # "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .end local v0    # "e":Ljava/io/IOException;
    goto :goto_2

    .line 274
    :catchall_0
    move-exception v0

    goto/16 :goto_6

    .line 270
    :catch_2
    move-exception v3

    .line 271
    .local v3, "e":Ljava/io/IOException;
    :try_start_3
    sget-object v4, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 272
    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 274
    .end local v3    # "e":Ljava/io/IOException;
    nop

    .line 276
    :try_start_4
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_3

    .line 279
    goto :goto_3

    .line 277
    :catch_3
    move-exception v0

    .line 278
    .restart local v0    # "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 282
    .end local v0    # "e":Ljava/io/IOException;
    :goto_3
    if-eqz v2, :cond_1

    .line 284
    :try_start_5
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1

    goto :goto_2

    .line 267
    :catch_4
    move-exception v3

    .line 268
    .local v3, "e":Ljava/io/FileNotFoundException;
    :try_start_6
    sget-object v4, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/io/FileNotFoundException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 269
    invoke-virtual {v3}, Ljava/io/FileNotFoundException;->printStackTrace()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 274
    .end local v3    # "e":Ljava/io/FileNotFoundException;
    nop

    .line 276
    :try_start_7
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_5

    .line 279
    goto :goto_4

    .line 277
    :catch_5
    move-exception v0

    .line 278
    .restart local v0    # "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 282
    .end local v0    # "e":Ljava/io/IOException;
    :goto_4
    if-eqz v2, :cond_1

    .line 284
    :try_start_8
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_1

    goto :goto_2

    .line 290
    :cond_1
    :goto_5
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getRcsFilePayloadFromPath, all bytes: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 291
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    const/4 v3, 0x2

    invoke-static {v0, v3}, Landroid/util/Base64;->encode([BI)[B

    move-result-object v0

    return-object v0

    .line 276
    :goto_6
    :try_start_9
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_6

    .line 279
    goto :goto_7

    .line 277
    :catch_6
    move-exception v3

    .line 278
    .local v3, "e":Ljava/io/IOException;
    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V

    .line 282
    .end local v3    # "e":Ljava/io/IOException;
    :goto_7
    if-eqz v2, :cond_2

    .line 284
    :try_start_a
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_7

    .line 287
    goto :goto_8

    .line 285
    :catch_7
    move-exception v3

    .line 286
    .restart local v3    # "e":Ljava/io/IOException;
    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V

    .line 287
    .end local v3    # "e":Ljava/io/IOException;
    :cond_2
    :goto_8
    throw v0
.end method

.method private notifyBufferDB(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;)V
    .locals 2
    .param p1, "param"    # Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;

    .line 92
    if-nez p1, :cond_0

    .line 93
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->TAG:Ljava/lang/String;

    const-string v1, "notifyBufferDB ParamOMAresponseforBufDB is null"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 95
    :cond_0
    new-instance v0, Lcom/sec/internal/ims/util/AsyncResult;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p1, v1}, Lcom/sec/internal/ims/util/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 96
    .local v0, "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->mUpdateFromCloudRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/util/RegistrantList;->notifyRegistrants(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 98
    return-void
.end method


# virtual methods
.method public generateHash()Ljava/lang/String;
    .locals 10

    .line 296
    new-instance v0, Ljava/sql/Timestamp;

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1}, Ljava/util/Date;->getTime()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Ljava/sql/Timestamp;-><init>(J)V

    invoke-virtual {v0}, Ljava/sql/Timestamp;->toString()Ljava/lang/String;

    move-result-object v0

    .line 298
    .local v0, "source":Ljava/lang/String;
    :try_start_0
    const-string v1, "SHA1"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    .line 299
    .local v1, "md":Ljava/security/MessageDigest;
    invoke-virtual {v1}, Ljava/security/MessageDigest;->reset()V

    .line 300
    const/4 v2, 0x0

    new-array v3, v2, [B
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_1

    .line 302
    .local v3, "buffer":[B
    :try_start_1
    const-string v4, "UTF-8"

    invoke-virtual {v0, v4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v4
    :try_end_1
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_1 .. :try_end_1} :catch_1

    move-object v3, v4

    .line 305
    goto :goto_0

    .line 303
    :catch_0
    move-exception v4

    .line 304
    .local v4, "e":Ljava/io/UnsupportedEncodingException;
    :try_start_2
    invoke-virtual {v4}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    .line 306
    .end local v4    # "e":Ljava/io/UnsupportedEncodingException;
    :goto_0
    invoke-virtual {v1, v3}, Ljava/security/MessageDigest;->update([B)V

    .line 307
    invoke-virtual {v1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v4

    .line 309
    .local v4, "digest":[B
    new-instance v5, Ljava/lang/StringBuilder;

    array-length v6, v4

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 310
    .local v5, "hashBuilder":Ljava/lang/StringBuilder;
    array-length v6, v4

    :goto_1
    if-ge v2, v6, :cond_0

    aget-byte v7, v4, v2

    .line 311
    .local v7, "aDigest":B
    and-int/lit16 v8, v7, 0xff

    add-int/lit16 v8, v8, 0x100

    const/16 v9, 0x10

    invoke-static {v8, v9}, Ljava/lang/Integer;->toString(II)Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x1

    invoke-virtual {v8, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 310
    nop

    .end local v7    # "aDigest":B
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 313
    :cond_0
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2
    :try_end_2
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_2 .. :try_end_2} :catch_1

    return-object v2

    .line 314
    .end local v1    # "md":Ljava/security/MessageDigest;
    .end local v3    # "buffer":[B
    .end local v4    # "digest":[B
    .end local v5    # "hashBuilder":Ljava/lang/StringBuilder;
    :catch_1
    move-exception v1

    .line 315
    .local v1, "e":Ljava/security/NoSuchAlgorithmException;
    invoke-virtual {v1}, Ljava/security/NoSuchAlgorithmException;->printStackTrace()V

    .line 317
    .end local v1    # "e":Ljava/security/NoSuchAlgorithmException;
    const/4 v1, 0x0

    return-object v1
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 4
    .param p1, "msg"    # Landroid/os/Message;

    .line 102
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 103
    iget v0, p1, Landroid/os/Message;->what:I

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->removeMessages(I)V

    .line 105
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "message: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 106
    iget v0, p1, Landroid/os/Message;->what:I

    if-eqz v0, :cond_3

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2

    const/16 v1, 0x100

    if-eq v0, v1, :cond_1

    const/16 v1, 0x309

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 112
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->TAG:Ljava/lang/String;

    const-string v1, "RETRIEVE_FAX"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 113
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->notifyBufferDB(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;)V

    .line 114
    goto :goto_0

    .line 127
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->TAG:Ljava/lang/String;

    const-string v1, "CREDENTIAL_EXPIRED"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 128
    new-instance v0, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;

    invoke-direct {v0}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;-><init>()V

    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->mFaxLine:Ljava/lang/String;

    .line 129
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;->setLine(Ljava/lang/String;)Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;->build()Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;

    move-result-object v0

    .line 130
    .local v0, "paramCredExpired":Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->mINetAPIEventListener:Lcom/sec/internal/ims/cmstore/interfaces/INetAPIEventListener;

    const-wide/16 v2, 0x0

    invoke-interface {v1, v0, v2, v3}, Lcom/sec/internal/ims/cmstore/interfaces/INetAPIEventListener;->onOmaAuthenticationFailed(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;J)V

    .line 131
    goto :goto_0

    .line 116
    .end local v0    # "paramCredExpired":Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->TAG:Ljava/lang/String;

    const-string v1, "SEND_ERROR_NO_RETRY"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 117
    new-instance v0, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;

    invoke-direct {v0}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$ActionType;->VVM_FAX_ERROR_WITH_NO_RETRY:Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$ActionType;

    .line 118
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;->setActionType(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$ActionType;)Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;

    move-result-object v0

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    .line 120
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;->setBufferDBChangeParam(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;

    move-result-object v0

    .line 122
    .local v0, "builder":Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->DOWNLOAD_RETRIVED:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v1

    .line 123
    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;->build()Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;

    move-result-object v2

    .line 122
    invoke-virtual {p0, v1, v2}, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 124
    .local v1, "errMsg":Landroid/os/Message;
    iget-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->notifyBufferDB(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;)V

    .line 125
    goto :goto_0

    .line 108
    .end local v0    # "builder":Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;
    .end local v1    # "errMsg":Landroid/os/Message;
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->TAG:Ljava/lang/String;

    const-string v1, "SEND_FAX"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 109
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->mToLine:Ljava/lang/String;

    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->mFaxLine:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->generateHash()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->mFilePath:Ljava/lang/String;

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->postFaxJsonRequest(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 110
    nop

    .line 136
    :goto_0
    return-void
.end method

.method public onFailedCall(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;)V
    .locals 0
    .param p1, "request"    # Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;

    .line 365
    return-void
.end method

.method public onFailedCall(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)V
    .locals 2
    .param p1, "request"    # Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    .param p2, "bufferDBInfo"    # Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    .line 357
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->TAG:Ljava/lang/String;

    const-string v1, "onFailedCall: request, bufferDBInfo"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 358
    const/4 v0, 0x2

    invoke-virtual {p0, v0, p2}, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 359
    .local v0, "msg":Landroid/os/Message;
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->sendMessage(Landroid/os/Message;)Z

    .line 360
    return-void
.end method

.method public onFailedCall(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Ljava/lang/String;)V
    .locals 3
    .param p1, "request"    # Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    .param p2, "errorCode"    # Ljava/lang/String;

    .line 347
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onFailedCall: errorCode: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 348
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0x191

    if-ne v0, v1, :cond_0

    .line 349
    invoke-static {p0, p1, p2}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRuleHandling;->handleErrorCode(Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Ljava/lang/String;)V

    goto :goto_0

    .line 351
    :cond_0
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->update(I)Z

    .line 353
    :goto_0
    return-void
.end method

.method public onFailedEvent(ILjava/lang/Object;)V
    .locals 0
    .param p1, "event"    # I
    .param p2, "param"    # Ljava/lang/Object;

    .line 371
    return-void
.end method

.method public onFixedFlow(I)V
    .locals 1
    .param p1, "event"    # I

    .line 382
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->sendMessage(Landroid/os/Message;)Z

    .line 383
    return-void
.end method

.method public onFixedFlowWithMessage(Landroid/os/Message;)V
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 387
    if-eqz p1, :cond_1

    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-nez v0, :cond_0

    goto :goto_0

    .line 390
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onFixedFlowWithMessage message is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;

    .line 391
    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getActionType()Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$ActionType;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 390
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 388
    :cond_1
    :goto_0
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->TAG:Ljava/lang/String;

    const-string v1, "onFixedFlowWithMessage message is null"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 393
    :goto_1
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->sendMessage(Landroid/os/Message;)Z

    .line 394
    return-void
.end method

.method public onGoToEvent(ILjava/lang/Object;)V
    .locals 0
    .param p1, "event"    # I
    .param p2, "param"    # Ljava/lang/Object;

    .line 322
    return-void
.end method

.method public onMoveOnToNext(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Ljava/lang/Object;)V
    .locals 0
    .param p1, "request"    # Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    .param p2, "param"    # Ljava/lang/Object;

    .line 326
    return-void
.end method

.method public onOverRequest(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Ljava/lang/String;I)V
    .locals 2
    .param p1, "request"    # Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    .param p2, "errorCode"    # Ljava/lang/String;
    .param p3, "retryAfter"    # I

    .line 376
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->SELF_RETRY:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v0

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->sendMessage(Landroid/os/Message;)Z

    .line 377
    return-void
.end method

.method public onSuccessfulCall(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;)V
    .locals 0
    .param p1, "request"    # Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;

    .line 336
    return-void
.end method

.method public onSuccessfulCall(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Ljava/lang/String;)V
    .locals 0
    .param p1, "request"    # Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    .param p2, "callFlow"    # Ljava/lang/String;

    .line 331
    return-void
.end method

.method public onSuccessfulEvent(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;ILjava/lang/Object;)V
    .locals 0
    .param p1, "request"    # Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    .param p2, "event"    # I
    .param p3, "param"    # Ljava/lang/Object;

    .line 342
    return-void
.end method

.method public pause()V
    .locals 0

    .line 404
    return-void
.end method

.method public postFaxJsonRequest(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 15
    .param p1, "toMsisdn"    # Ljava/lang/String;
    .param p2, "fromMsisdn"    # Ljava/lang/String;
    .param p3, "messageId"    # Ljava/lang/String;
    .param p4, "filePath"    # Ljava/lang/String;

    .line 160
    move-object v0, p0

    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "postFaxJsonRequest(): toMsisdn: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {p1 .. p1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " fromMsisdn: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 161
    invoke-static/range {p2 .. p2}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 160
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 163
    invoke-direct/range {p0 .. p3}, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->buildNMSObjectJson(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 164
    .local v1, "jsonBody":Ljava/lang/String;
    sget-object v2, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "jsonBody:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 166
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 168
    .local v2, "multiParts":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;"
    new-instance v3, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;

    const-string v4, "form-data"

    const-string v5, "application/json"

    invoke-direct {v3, v4, v5, v1}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 171
    .local v3, "jsonPostBody":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    new-instance v4, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;

    .line 172
    move-object/from16 v5, p4

    invoke-direct {p0, v5}, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->getFileContentInBytes(Ljava/lang/String;)[B

    move-result-object v6

    const-string v7, "attachment;filename = \"fax.pdf\""

    const-string v8, "application/pdf"

    invoke-direct {v4, v7, v8, v6}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;-><init>(Ljava/lang/String;Ljava/lang/String;[B)V

    .line 173
    .local v4, "httpPdfBody":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 174
    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 176
    new-instance v6, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;

    const-string v7, "form-data;name=attachments"

    const-string v8, "multipart/mixed"

    invoke-direct {v6, v7, v8, v2}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 179
    .local v6, "rel":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    new-instance v7, Landroid/util/Pair;

    iget-object v8, v0, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->mFaxObject:Lcom/sec/internal/omanetapi/nms/data/Object;

    invoke-direct {v7, v8, v6}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 182
    .local v7, "objectInfo":Landroid/util/Pair;, "Landroid/util/Pair<Lcom/sec/internal/omanetapi/nms/data/Object;Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;"
    new-instance v14, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    const/16 v9, 0x15

    const-wide/16 v10, -0x1

    const/4 v12, 0x0

    move-object v8, v14

    move-object/from16 v13, p2

    invoke-direct/range {v8 .. v13}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;-><init>(IJZLjava/lang/String;)V

    .line 184
    .local v8, "changeParam":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    new-instance v9, Lcom/sec/internal/ims/cmstore/params/ParamObjectUpload;

    invoke-direct {v9, v7, v8}, Lcom/sec/internal/ims/cmstore/params/ParamObjectUpload;-><init>(Landroid/util/Pair;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)V

    .line 186
    .local v9, "uploadParam":Lcom/sec/internal/ims/cmstore/params/ParamObjectUpload;
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/HttpController;->getInstance()Lcom/sec/internal/ims/util/httpclient/HttpController;

    move-result-object v10

    new-instance v11, Lcom/sec/internal/ims/cmstore/omanetapi/tmoappapi/CloudMessageSendFax;

    invoke-direct {v11, p0, v9}, Lcom/sec/internal/ims/cmstore/omanetapi/tmoappapi/CloudMessageSendFax;-><init>(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;Lcom/sec/internal/ims/cmstore/params/ParamObjectUpload;)V

    invoke-virtual {v10, v11}, Lcom/sec/internal/ims/util/httpclient/HttpController;->execute(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V

    .line 187
    return-void
.end method

.method public registerForUpdateFromCloud(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 87
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->mUpdateFromCloudRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v1, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v1, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V

    .line 88
    return-void
.end method

.method public resume()V
    .locals 0

    .line 409
    return-void
.end method

.method public sendFaxUsingBufferDBTranslation(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)V
    .locals 6
    .param p1, "param"    # Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    .line 139
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "sendFaxUsingBufferDBTranslation"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 140
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->mBufferDbTranslation:Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;

    .line 142
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getFaxObjectPairFromCursor(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Landroid/util/Pair;

    move-result-object v0

    .line 143
    .local v0, "objectInfo":Landroid/util/Pair;, "Landroid/util/Pair<Lcom/sec/internal/omanetapi/nms/data/Object;Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;"
    new-instance v1, Lcom/sec/internal/ims/cmstore/params/ParamObjectUpload;

    invoke-direct {v1, v0, p1}, Lcom/sec/internal/ims/cmstore/params/ParamObjectUpload;-><init>(Landroid/util/Pair;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)V

    .line 145
    .local v1, "uploadParam":Lcom/sec/internal/ims/cmstore/params/ParamObjectUpload;
    :try_start_0
    iget-object v2, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mLine:Ljava/lang/String;

    invoke-static {v2}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    .line 146
    .local v2, "imsuri":Lcom/sec/ims/util/ImsUri;
    iget-object v3, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mLine:Ljava/lang/String;

    iput-object v3, p0, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->mFaxLine:Ljava/lang/String;

    .line 147
    invoke-virtual {v2}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v3

    const-string v4, "+"

    const-string v5, ""

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mLine:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    .line 150
    .end local v2    # "imsuri":Lcom/sec/ims/util/ImsUri;
    goto :goto_0

    .line 148
    :catch_0
    move-exception v2

    .line 149
    .local v2, "e":Ljava/lang/NullPointerException;
    sget-object v3, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "null pointer: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/NullPointerException;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 151
    .end local v2    # "e":Ljava/lang/NullPointerException;
    :goto_0
    iget-object v2, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mLine:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 152
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/HttpController;->getInstance()Lcom/sec/internal/ims/util/httpclient/HttpController;

    move-result-object v2

    new-instance v3, Lcom/sec/internal/ims/cmstore/omanetapi/tmoappapi/CloudMessageSendFax;

    invoke-direct {v3, p0, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/tmoappapi/CloudMessageSendFax;-><init>(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;Lcom/sec/internal/ims/cmstore/params/ParamObjectUpload;)V

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/util/httpclient/HttpController;->execute(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V

    goto :goto_1

    .line 154
    :cond_0
    sget-object v2, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->TAG:Ljava/lang/String;

    const-string v3, "bufferDBParam is not read"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 156
    :goto_1
    return-void
.end method

.method public setOnApiSucceedOnceListener(Lcom/sec/internal/ims/cmstore/omanetapi/OMANetAPIHandler$OnApiSucceedOnceListener;)V
    .locals 0
    .param p1, "listener"    # Lcom/sec/internal/ims/cmstore/omanetapi/OMANetAPIHandler$OnApiSucceedOnceListener;

    .line 443
    return-void
.end method

.method public start()V
    .locals 0

    .line 399
    return-void
.end method

.method public stop()V
    .locals 0

    .line 414
    return-void
.end method

.method public update(I)Z
    .locals 1
    .param p1, "eventType"    # I

    .line 419
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->sendMessage(Landroid/os/Message;)Z

    .line 420
    const/4 v0, 0x0

    return v0
.end method

.method public updateDelay(IJ)Z
    .locals 3
    .param p1, "eventType"    # I
    .param p2, "delay"    # J

    .line 430
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updateDelay: eventType: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " delay: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 431
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0, p2, p3}, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->sendMessageDelayed(Landroid/os/Message;J)Z

    move-result v0

    return v0
.end method

.method public updateDelayRetry(IJ)Z
    .locals 1
    .param p1, "eventType"    # I
    .param p2, "delay"    # J

    .line 437
    const/4 v0, 0x0

    return v0
.end method

.method public updateMessage(Landroid/os/Message;)Z
    .locals 1
    .param p1, "msg"    # Landroid/os/Message;

    .line 425
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;->sendMessage(Landroid/os/Message;)Z

    move-result v0

    return v0
.end method
