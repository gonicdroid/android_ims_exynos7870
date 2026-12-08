.class public Lcom/sec/internal/ims/gls/GlsModule;
.super Lcom/sec/internal/ims/ServiceModuleBase;
.source "GlsModule.java"


# static fields
.field private static final AUTO_ACCEPT_FT_GLS:I = 0x0

.field private static final AUTO_SEND_FT_GLS:I = 0x1

.field public static final DEFAULT_CONTENT_TYPE:Ljava/lang/String; = "text/plain"

.field public static final GEO_PUSH_CONTENT_TYPE:Ljava/lang/String; = "application/vnd.gsma.rcspushlocation+xml"

.field private static final LOG_TAG:Ljava/lang/String;

.field public static final NAME:Ljava/lang/String;


# instance fields
.field private final mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sec/internal/ims/util/PhoneIdKeyMap<",
            "Lcom/sec/internal/ims/im/ImConfig;",
            ">;"
        }
    .end annotation
.end field

.field private final mContext:Landroid/content/Context;

.field private final mImModule:Lcom/sec/internal/ims/im/ImModule;

.field private mPushEnabled:[Z

.field private final mRegistrationIds:Lcom/sec/internal/ims/util/PhoneIdKeyMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sec/internal/ims/util/PhoneIdKeyMap<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final mTranslation:Lcom/sec/internal/ims/gls/GlsTranslation;

.field private phoneCount:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 58
    const-class v0, Lcom/sec/internal/ims/gls/GlsModule;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/gls/GlsModule;->LOG_TAG:Ljava/lang/String;

    .line 62
    const-class v0, Lcom/sec/internal/ims/gls/GlsModule;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/gls/GlsModule;->NAME:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;)V
    .locals 4
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;

    .line 98
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/ServiceModuleBase;-><init>(Landroid/os/Looper;)V

    .line 74
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/gls/GlsModule;->phoneCount:I

    .line 76
    const/4 v0, 0x2

    new-array v0, v0, [Z

    fill-array-data v0, :array_0

    iput-object v0, p0, Lcom/sec/internal/ims/gls/GlsModule;->mPushEnabled:[Z

    .line 99
    iput-object p2, p0, Lcom/sec/internal/ims/gls/GlsModule;->mContext:Landroid/content/Context;

    .line 101
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getAllSimManagers()Ljava/util/List;

    move-result-object v0

    .line 102
    .local v0, "simManagers":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/SimManager;>;"
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    iput v1, p0, Lcom/sec/internal/ims/gls/GlsModule;->phoneCount:I

    .line 103
    new-instance v1, Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    iget v2, p0, Lcom/sec/internal/ims/gls/GlsModule;->phoneCount:I

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;-><init>(ILjava/lang/Object;)V

    iput-object v1, p0, Lcom/sec/internal/ims/gls/GlsModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    .line 104
    new-instance v1, Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    iget v2, p0, Lcom/sec/internal/ims/gls/GlsModule;->phoneCount:I

    invoke-direct {v1, v2, v3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;-><init>(ILjava/lang/Object;)V

    iput-object v1, p0, Lcom/sec/internal/ims/gls/GlsModule;->mRegistrationIds:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    .line 106
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    const-class v2, Lcom/sec/internal/ims/im/ImModule;

    .line 107
    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    .line 106
    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/ImModule;

    iput-object v1, p0, Lcom/sec/internal/ims/gls/GlsModule;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 108
    new-instance v1, Lcom/sec/internal/ims/gls/GlsTranslation;

    iget-object v2, p0, Lcom/sec/internal/ims/gls/GlsModule;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2, p0}, Lcom/sec/internal/ims/gls/GlsTranslation;-><init>(Landroid/content/Context;Lcom/sec/internal/ims/gls/GlsModule;)V

    iput-object v1, p0, Lcom/sec/internal/ims/gls/GlsModule;->mTranslation:Lcom/sec/internal/ims/gls/GlsTranslation;

    .line 110
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget v2, p0, Lcom/sec/internal/ims/gls/GlsModule;->phoneCount:I

    if-ge v1, v2, :cond_0

    .line 111
    iget-object v2, p0, Lcom/sec/internal/ims/gls/GlsModule;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/im/ImModule;->getImConfig(I)Lcom/sec/internal/ims/im/ImConfig;

    move-result-object v2

    .line 112
    .local v2, "imConfig":Lcom/sec/internal/ims/im/ImConfig;
    iget-object v3, p0, Lcom/sec/internal/ims/gls/GlsModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v3, v1, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->put(ILjava/lang/Object;)V

    .line 110
    .end local v2    # "imConfig":Lcom/sec/internal/ims/im/ImConfig;
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 114
    .end local v1    # "i":I
    :cond_0
    return-void

    :array_0
    .array-data 1
        0x0t
        0x0t
    .end array-data
.end method

.method private generateXML(Ljava/lang/String;Lcom/sec/ims/util/ImsUri;Landroid/location/Location;Ljava/lang/String;)Ljava/lang/String;
    .locals 9
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p3, "loc"    # Landroid/location/Location;
    .param p4, "label"    # Ljava/lang/String;

    .line 376
    const-string v0, "&"

    const-string v1, "&amp;"

    invoke-virtual {p4, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ">"

    const-string v2, "&gt;"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 377
    const-string v1, "<"

    const-string v2, "&lt;"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\""

    const-string v2, "&quot;"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 378
    const-string v1, "\'"

    const-string v2, "&apos;"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    .line 379
    nop

    .line 380
    if-nez p4, :cond_0

    sget-object v0, Lcom/sec/internal/ims/gls/LocationType;->OWN_LOCATION:Lcom/sec/internal/ims/gls/LocationType;

    move-object v8, v0

    goto :goto_0

    .line 381
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/gls/LocationType;->OTHER_LOCATION:Lcom/sec/internal/ims/gls/LocationType;

    move-object v8, v0

    .line 379
    :goto_0
    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object v7, p4

    invoke-direct/range {v3 .. v8}, Lcom/sec/internal/ims/gls/GlsModule;->makeGlsData(Ljava/lang/String;Lcom/sec/ims/util/ImsUri;Landroid/location/Location;Ljava/lang/String;Lcom/sec/internal/ims/gls/LocationType;)Lcom/sec/internal/ims/gls/GlsData;

    move-result-object v0

    .line 382
    .local v0, "glsData":Lcom/sec/internal/ims/gls/GlsData;
    new-instance v1, Lcom/sec/internal/ims/gls/GlsXmlComposer;

    invoke-direct {v1}, Lcom/sec/internal/ims/gls/GlsXmlComposer;-><init>()V

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/gls/GlsXmlComposer;->compose(Lcom/sec/internal/ims/gls/GlsData;)Ljava/lang/String;

    move-result-object v1

    .line 383
    .local v1, "xmlData":Ljava/lang/String;
    return-object v1
.end method

.method private getGlsExtInfo(Ljava/lang/String;)Ljava/lang/String;
    .locals 11
    .param p1, "body"    # Ljava/lang/String;

    .line 498
    const-string v0, ","

    :try_start_0
    new-instance v1, Lcom/sec/internal/ims/gls/GlsXmlParser;

    invoke-direct {v1}, Lcom/sec/internal/ims/gls/GlsXmlParser;-><init>()V

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/gls/GlsXmlParser;->parse(Ljava/lang/String;)Lcom/sec/internal/ims/gls/GlsData;

    move-result-object v1

    .line 499
    .local v1, "data":Lcom/sec/internal/ims/gls/GlsData;
    invoke-virtual {v1}, Lcom/sec/internal/ims/gls/GlsData;->getValidityDate()Lcom/sec/internal/ims/gls/GlsValidityTime;

    move-result-object v2

    .line 500
    .local v2, "validityDate":Lcom/sec/internal/ims/gls/GlsValidityTime;
    invoke-virtual {v1}, Lcom/sec/internal/ims/gls/GlsData;->getLocation()Landroid/location/Location;

    move-result-object v3

    .line 501
    .local v3, "location":Landroid/location/Location;
    invoke-virtual {v1}, Lcom/sec/internal/ims/gls/GlsData;->getLocationType()Lcom/sec/internal/ims/gls/LocationType;

    move-result-object v4

    .line 502
    .local v4, "type":Lcom/sec/internal/ims/gls/LocationType;
    sget-object v5, Lcom/sec/internal/ims/gls/LocationType;->OWN_LOCATION:Lcom/sec/internal/ims/gls/LocationType;

    if-ne v4, v5, :cond_0

    const-string v5, ""

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Lcom/sec/internal/ims/gls/GlsData;->getLabel()Ljava/lang/String;

    move-result-object v5

    .line 503
    .local v5, "label":Ljava/lang/String;
    :goto_0
    const-wide/16 v6, 0x0

    .line 504
    .local v6, "validitytime":J
    if-eqz v2, :cond_2

    invoke-virtual {v2}, Lcom/sec/internal/ims/gls/GlsValidityTime;->getValidityDate()Ljava/util/Date;

    move-result-object v8

    if-nez v8, :cond_1

    goto :goto_1

    .line 507
    :cond_1
    invoke-virtual {v2}, Lcom/sec/internal/ims/gls/GlsValidityTime;->getValidityDate()Ljava/util/Date;

    move-result-object v8

    invoke-virtual {v8}, Ljava/util/Date;->getTime()J

    move-result-wide v8

    move-wide v6, v8

    goto :goto_2

    .line 505
    :cond_2
    :goto_1
    invoke-virtual {v1}, Lcom/sec/internal/ims/gls/GlsData;->getDate()Ljava/util/Date;

    move-result-object v8

    invoke-virtual {v8}, Ljava/util/Date;->getTime()J

    move-result-wide v8

    move-wide v6, v8

    .line 509
    :goto_2
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    .line 510
    .local v8, "sb":Ljava/lang/StringBuilder;
    invoke-virtual {v3}, Landroid/location/Location;->getLatitude()D

    move-result-wide v9

    invoke-virtual {v8, v9, v10}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    .line 511
    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 512
    invoke-virtual {v3}, Landroid/location/Location;->getLongitude()D

    move-result-wide v9

    invoke-virtual {v8, v9, v10}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    .line 513
    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 514
    invoke-virtual {v3}, Landroid/location/Location;->getAccuracy()F

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 515
    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 516
    invoke-virtual {v8, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 517
    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 518
    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 519
    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 520
    invoke-virtual {v4}, Lcom/sec/internal/ims/gls/LocationType;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 521
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 522
    .end local v1    # "data":Lcom/sec/internal/ims/gls/GlsData;
    .end local v2    # "validityDate":Lcom/sec/internal/ims/gls/GlsValidityTime;
    .end local v3    # "location":Landroid/location/Location;
    .end local v4    # "type":Lcom/sec/internal/ims/gls/LocationType;
    .end local v5    # "label":Ljava/lang/String;
    .end local v6    # "validitytime":J
    .end local v8    # "sb":Ljava/lang/StringBuilder;
    :catch_0
    move-exception v0

    .line 523
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 524
    const/4 v1, 0x0

    return-object v1
.end method

.method private isPushServiceAvailable()Z
    .locals 1

    .line 387
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/gls/GlsModule;->isPushServiceAvailable(I)Z

    move-result v0

    return v0
.end method

.method private isPushServiceAvailable(I)Z
    .locals 5
    .param p1, "phoneId"    # I

    .line 391
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/gls/GlsModule;->getImsRegistration(I)Lcom/sec/ims/ImsRegistration;

    move-result-object v0

    .line 392
    .local v0, "imsRegistration":Lcom/sec/ims/ImsRegistration;
    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/sec/ims/ImsRegistration;->hasRcsService()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 393
    invoke-virtual {v0}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v2

    if-ne v2, p1, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/gls/GlsModule;->mPushEnabled:[Z

    invoke-virtual {v0}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v3

    aget-boolean v2, v2, v3

    if-eqz v2, :cond_0

    .line 394
    sget-object v2, Lcom/sec/internal/ims/gls/GlsModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "imsRegistration:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ", mPushEnabled: true"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 395
    return v1

    .line 398
    :cond_0
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v2

    .line 399
    .local v2, "mno":Lcom/sec/internal/ims/util/Mno;
    if-eqz v0, :cond_1

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v3, :cond_1

    .line 400
    const-string v3, "chatbot-communication"

    invoke-virtual {v0, v3}, Lcom/sec/ims/ImsRegistration;->hasService(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 401
    sget-object v3, Lcom/sec/internal/ims/gls/GlsModule;->LOG_TAG:Ljava/lang/String;

    const-string v4, "force allow geolocation push as per AT&T MaaP requirement"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 402
    return v1

    .line 405
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/gls/GlsModule;->LOG_TAG:Ljava/lang/String;

    const-string v3, "geolocation push is disabled."

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 406
    const/4 v1, 0x0

    return v1
.end method

.method private makeGlsData(Ljava/lang/String;Lcom/sec/ims/util/ImsUri;Landroid/location/Location;Ljava/lang/String;Lcom/sec/internal/ims/gls/LocationType;)Lcom/sec/internal/ims/gls/GlsData;
    .locals 10
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p3, "loc"    # Landroid/location/Location;
    .param p4, "label"    # Ljava/lang/String;
    .param p5, "type"    # Lcom/sec/internal/ims/gls/LocationType;

    .line 368
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    .line 370
    .local v0, "date":Ljava/util/Date;
    new-instance v8, Lcom/sec/internal/ims/gls/GlsValidityTime;

    invoke-virtual {v0}, Ljava/util/Date;->getTimezoneOffset()I

    move-result v1

    invoke-direct {v8, v0, v1}, Lcom/sec/internal/ims/gls/GlsValidityTime;-><init>(Ljava/util/Date;I)V

    .line 371
    .local v8, "validityDate":Lcom/sec/internal/ims/gls/GlsValidityTime;
    new-instance v9, Lcom/sec/internal/ims/gls/GlsData;

    move-object v1, v9

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p5

    move-object v6, v0

    move-object v7, p4

    invoke-direct/range {v1 .. v8}, Lcom/sec/internal/ims/gls/GlsData;-><init>(Ljava/lang/String;Lcom/sec/ims/util/ImsUri;Landroid/location/Location;Lcom/sec/internal/ims/gls/LocationType;Ljava/util/Date;Ljava/lang/String;Lcom/sec/internal/ims/gls/GlsValidityTime;)V

    .line 372
    .local v1, "glsData":Lcom/sec/internal/ims/gls/GlsData;
    return-object v1
.end method

.method private save2FileSystem(Ljava/lang/String;)Ljava/lang/String;
    .locals 8
    .param p1, "xmlData"    # Ljava/lang/String;

    .line 336
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 337
    .local v0, "curmils":J
    iget-object v2, p0, Lcom/sec/internal/ims/gls/GlsModule;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getExternalCacheDir()Ljava/io/File;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_3

    .line 338
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/sec/internal/ims/gls/GlsModule;->mContext:Landroid/content/Context;

    .line 339
    invoke-virtual {v4}, Landroid/content/Context;->getExternalCacheDir()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "/gls"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, ".xml"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 340
    .local v2, "path":Ljava/lang/String;
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 341
    .local v4, "outFile":Ljava/io/File;
    const/4 v5, 0x0

    .line 343
    .local v5, "fo":Ljava/io/FileOutputStream;
    :try_start_0
    new-instance v6, Ljava/io/FileOutputStream;

    invoke-direct {v6, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    move-object v5, v6

    .line 344
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 352
    nop

    .line 354
    :try_start_1
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 357
    :goto_0
    goto :goto_1

    .line 355
    :catch_0
    move-exception v3

    .line 356
    .local v3, "e":Ljava/io/IOException;
    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V

    .end local v3    # "e":Ljava/io/IOException;
    goto :goto_0

    .line 360
    :goto_1
    return-object v2

    .line 352
    :catchall_0
    move-exception v3

    goto :goto_4

    .line 348
    :catch_1
    move-exception v6

    .line 349
    .local v6, "e":Ljava/io/IOException;
    :try_start_2
    invoke-virtual {v6}, Ljava/io/IOException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 350
    nop

    .line 352
    if-eqz v5, :cond_0

    .line 354
    :try_start_3
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2

    .line 357
    goto :goto_2

    .line 355
    :catch_2
    move-exception v7

    .line 356
    .local v7, "e":Ljava/io/IOException;
    invoke-virtual {v7}, Ljava/io/IOException;->printStackTrace()V

    .line 350
    .end local v7    # "e":Ljava/io/IOException;
    :cond_0
    :goto_2
    return-object v3

    .line 345
    .end local v6    # "e":Ljava/io/IOException;
    :catch_3
    move-exception v6

    .line 346
    .local v6, "e":Ljava/io/FileNotFoundException;
    :try_start_4
    invoke-virtual {v6}, Ljava/io/FileNotFoundException;->printStackTrace()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 347
    nop

    .line 352
    if-eqz v5, :cond_1

    .line 354
    :try_start_5
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_4

    .line 357
    goto :goto_3

    .line 355
    :catch_4
    move-exception v7

    .line 356
    .restart local v7    # "e":Ljava/io/IOException;
    invoke-virtual {v7}, Ljava/io/IOException;->printStackTrace()V

    .line 347
    .end local v7    # "e":Ljava/io/IOException;
    :cond_1
    :goto_3
    return-object v3

    .line 352
    .end local v6    # "e":Ljava/io/FileNotFoundException;
    :goto_4
    if-eqz v5, :cond_2

    .line 354
    :try_start_6
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_5

    .line 357
    goto :goto_5

    .line 355
    :catch_5
    move-exception v6

    .line 356
    .local v6, "e":Ljava/io/IOException;
    invoke-virtual {v6}, Ljava/io/IOException;->printStackTrace()V

    .line 357
    .end local v6    # "e":Ljava/io/IOException;
    :cond_2
    :goto_5
    throw v3

    .line 362
    .end local v2    # "path":Ljava/lang/String;
    .end local v4    # "outFile":Ljava/io/File;
    .end local v5    # "fo":Ljava/io/FileOutputStream;
    :cond_3
    return-object v3
.end method

.method private updateFeatures(I)V
    .locals 5
    .param p1, "phoneId"    # I

    .line 529
    sget-object v0, Lcom/sec/internal/ims/gls/GlsModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updateFeatures phoneId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 530
    iget-object v0, p0, Lcom/sec/internal/ims/gls/GlsModule;->mContext:Landroid/content/Context;

    const-string/jumbo v1, "rcs"

    invoke-static {v0, v1, p1}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    move v0, v2

    .line 532
    .local v0, "isRcsEnabled":Z
    if-nez v0, :cond_1

    .line 533
    sget-object v2, Lcom/sec/internal/ims/gls/GlsModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "updateFeatures: RCS is disabled"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 534
    iget-object v2, p0, Lcom/sec/internal/ims/gls/GlsModule;->mPushEnabled:[Z

    aput-boolean v1, v2, p1

    .line 535
    return-void

    .line 537
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/gls/GlsModule;->mPushEnabled:[Z

    iget-object v3, p0, Lcom/sec/internal/ims/gls/GlsModule;->mContext:Landroid/content/Context;

    .line 538
    const-string v4, "geolocPushAuth"

    invoke-static {v4, p1}, Lcom/sec/internal/ims/config/ImsUtil;->getPathWithPhoneId(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    .line 537
    invoke-static {v3, v4, v1}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->readBoolParam(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    aput-boolean v1, v2, p1

    .line 539
    sget-object v1, Lcom/sec/internal/ims/gls/GlsModule;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "updateFeatures mPushEnabled: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/gls/GlsModule;->mPushEnabled:[Z

    aget-boolean v3, v3, p1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 541
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    iget v2, p0, Lcom/sec/internal/ims/gls/GlsModule;->phoneCount:I

    if-ge v1, v2, :cond_2

    .line 542
    iget-object v2, p0, Lcom/sec/internal/ims/gls/GlsModule;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/im/ImModule;->getImConfig(I)Lcom/sec/internal/ims/im/ImConfig;

    move-result-object v2

    .line 543
    .local v2, "imConfig":Lcom/sec/internal/ims/im/ImConfig;
    iget-object v3, p0, Lcom/sec/internal/ims/gls/GlsModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v3, v1, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->put(ILjava/lang/Object;)V

    .line 541
    .end local v2    # "imConfig":Lcom/sec/internal/ims/im/ImConfig;
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 548
    .end local v1    # "i":I
    :cond_2
    return-void
.end method


# virtual methods
.method public acceptLocationShare(J)V
    .locals 2
    .param p1, "sessionId"    # J

    .line 295
    invoke-direct {p0}, Lcom/sec/internal/ims/gls/GlsModule;->isPushServiceAvailable()Z

    move-result v0

    if-nez v0, :cond_0

    .line 296
    iget-object v0, p0, Lcom/sec/internal/ims/gls/GlsModule;->mTranslation:Lcom/sec/internal/ims/gls/GlsTranslation;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, p2, v1}, Lcom/sec/internal/ims/gls/GlsTranslation;->onAcceptLocationShareInCallResponse(JZ)V

    .line 297
    return-void

    .line 300
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/gls/GlsModule;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    long-to-int v1, p1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImModule;->acceptFileTransfer(I)V

    .line 301
    return-void
.end method

.method public cancelLocationShare(J)V
    .locals 2
    .param p1, "sessionId"    # J

    .line 307
    invoke-direct {p0}, Lcom/sec/internal/ims/gls/GlsModule;->isPushServiceAvailable()Z

    move-result v0

    if-nez v0, :cond_0

    .line 308
    iget-object v0, p0, Lcom/sec/internal/ims/gls/GlsModule;->mTranslation:Lcom/sec/internal/ims/gls/GlsTranslation;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, p2, v1}, Lcom/sec/internal/ims/gls/GlsTranslation;->onCancelLocationShareInCallResponse(JZ)V

    .line 309
    return-void

    .line 312
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/gls/GlsModule;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    long-to-int v1, p1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImModule;->cancelFileTransfer(I)V

    .line 313
    return-void
.end method

.method public createInCallLocationShare(Ljava/lang/String;Lcom/sec/ims/util/ImsUri;Ljava/util/Set;Landroid/location/Location;Ljava/lang/String;Ljava/lang/String;ZZ)Ljava/util/concurrent/Future;
    .locals 28
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "contactUri"    # Lcom/sec/ims/util/ImsUri;
    .param p4, "location"    # Landroid/location/Location;
    .param p5, "label"    # Ljava/lang/String;
    .param p6, "requestAppId"    # Ljava/lang/String;
    .param p7, "isPublicAccountMsg"    # Z
    .param p8, "isGroupChat"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/sec/ims/util/ImsUri;",
            "Ljava/util/Set<",
            "Lcom/sec/internal/ims/im/NotificationStatus;",
            ">;",
            "Landroid/location/Location;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "ZZ)",
            "Ljava/util/concurrent/Future<",
            "Lcom/sec/internal/ims/im/FtMessage;",
            ">;"
        }
    .end annotation

    .line 259
    .local p3, "disposition":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/NotificationStatus;>;"
    move-object/from16 v0, p0

    sget-object v1, Lcom/sec/internal/ims/gls/GlsModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "createInCallLocationShare()"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 260
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/gls/GlsModule;->isPushServiceAvailable()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 261
    iget-object v3, v0, Lcom/sec/internal/ims/gls/GlsModule;->mTranslation:Lcom/sec/internal/ims/gls/GlsTranslation;

    const/4 v4, 0x0

    const-wide/16 v5, -0x1

    const/4 v8, 0x0

    move-object/from16 v7, p6

    invoke-virtual/range {v3 .. v8}, Lcom/sec/internal/ims/gls/GlsTranslation;->onCreateInCallLocationShareResponse(Ljava/lang/String;JLjava/lang/String;Z)V

    .line 262
    return-object v2

    .line 265
    :cond_0
    const-string v1, "0"

    .line 266
    .local v1, "cid":Ljava/lang/String;
    move-object/from16 v15, p2

    move-object/from16 v14, p4

    move-object/from16 v13, p5

    invoke-direct {v0, v1, v15, v14, v13}, Lcom/sec/internal/ims/gls/GlsModule;->generateXML(Ljava/lang/String;Lcom/sec/ims/util/ImsUri;Landroid/location/Location;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 267
    .local v12, "body":Ljava/lang/String;
    invoke-direct {v0, v12}, Lcom/sec/internal/ims/gls/GlsModule;->save2FileSystem(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v25

    .line 268
    .local v25, "filePath":Ljava/lang/String;
    invoke-direct {v0, v12}, Lcom/sec/internal/ims/gls/GlsModule;->getGlsExtInfo(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v26

    .line 269
    .local v26, "extinfo":Ljava/lang/String;
    if-eqz v25, :cond_2

    .line 270
    if-nez p8, :cond_1

    .line 271
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v2

    .line 272
    .local v2, "phoneId":I
    iget-object v3, v0, Lcom/sec/internal/ims/gls/GlsModule;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    const/4 v11, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    sget-object v19, Lcom/sec/internal/ims/im/FileDisposition;->ATTACH:Lcom/sec/internal/ims/im/FileDisposition;

    const-string v9, "application/vnd.gsma.rcspushlocation+xml"

    move v4, v2

    move-object/from16 v5, v25

    move-object/from16 v6, p2

    move-object/from16 v7, p3

    move-object/from16 v8, p6

    move/from16 v10, p7

    move-object/from16 v27, v12

    .end local v12    # "body":Ljava/lang/String;
    .local v27, "body":Ljava/lang/String;
    move-object/from16 v12, v16

    move/from16 v13, v17

    move/from16 v14, v18

    move-object/from16 v15, v26

    move-object/from16 v16, v19

    invoke-virtual/range {v3 .. v16}, Lcom/sec/internal/ims/im/ImModule;->attachFileToSingleChat(ILjava/lang/String;Lcom/sec/ims/util/ImsUri;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;ZZLjava/lang/String;Lcom/sec/internal/ims/im/FileDisposition;)Ljava/util/concurrent/Future;

    move-result-object v3

    return-object v3

    .line 277
    .end local v2    # "phoneId":I
    .end local v27    # "body":Ljava/lang/String;
    .restart local v12    # "body":Ljava/lang/String;
    :cond_1
    iget-object v13, v0, Lcom/sec/internal/ims/gls/GlsModule;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    sget-object v24, Lcom/sec/internal/ims/im/FileDisposition;->ATTACH:Lcom/sec/internal/ims/im/FileDisposition;

    const-string v18, "application/vnd.gsma.rcspushlocation+xml"

    move-object/from16 v14, p1

    move-object/from16 v15, v25

    move-object/from16 v16, p3

    move-object/from16 v17, p6

    move-object/from16 v23, v26

    invoke-virtual/range {v13 .. v24}, Lcom/sec/internal/ims/im/ImModule;->attachFileToGroupChat(Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;ZZZZLjava/lang/String;Lcom/sec/internal/ims/im/FileDisposition;)Ljava/util/concurrent/Future;

    move-result-object v2

    return-object v2

    .line 283
    :cond_2
    return-object v2
.end method

.method public deleteGeolocSharings(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 319
    .local p1, "msg":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-direct {p0}, Lcom/sec/internal/ims/gls/GlsModule;->isPushServiceAvailable()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 320
    iget-object v0, p0, Lcom/sec/internal/ims/gls/GlsModule;->mTranslation:Lcom/sec/internal/ims/gls/GlsTranslation;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/gls/GlsTranslation;->onDeleteAllLocationShareResponse(Z)V

    .line 321
    return-void

    .line 324
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/gls/GlsModule;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v0, p1, v1}, Lcom/sec/internal/ims/im/ImModule;->deleteMessages(Ljava/util/List;Z)Ljava/util/concurrent/FutureTask;

    .line 325
    return-void
.end method

.method public getImsRegistration()Lcom/sec/ims/ImsRegistration;
    .locals 1

    .line 181
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/gls/GlsModule;->getImsRegistration(I)Lcom/sec/ims/ImsRegistration;

    move-result-object v0

    return-object v0
.end method

.method public getImsRegistration(I)Lcom/sec/ims/ImsRegistration;
    .locals 2
    .param p1, "phoneId"    # I

    .line 185
    iget-object v0, p0, Lcom/sec/internal/ims/gls/GlsModule;->mRegistrationIds:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 186
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/gls/GlsModule;->mRegistrationIds:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    .line 187
    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getRegistrationInfo(I)Lcom/sec/ims/ImsRegistration;

    move-result-object v0

    .line 186
    return-object v0

    .line 189
    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getServicesRequiring()[Ljava/lang/String;
    .locals 2

    .line 136
    const-string v0, "im"

    const-string v1, "gls"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public handleIntent(Landroid/content/Intent;)V
    .locals 1
    .param p1, "intent"    # Landroid/content/Intent;

    .line 168
    iget-object v0, p0, Lcom/sec/internal/ims/gls/GlsModule;->mTranslation:Lcom/sec/internal/ims/gls/GlsTranslation;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/gls/GlsTranslation;->handleIntent(Landroid/content/Intent;)V

    .line 169
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 2
    .param p1, "msg"    # Landroid/os/Message;

    .line 81
    iget v0, p1, Landroid/os/Message;->what:I

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    .line 91
    invoke-super {p0, p1}, Lcom/sec/internal/ims/ServiceModuleBase;->handleMessage(Landroid/os/Message;)V

    goto :goto_0

    .line 83
    :cond_0
    iget v0, p1, Landroid/os/Message;->arg1:I

    int-to-long v0, v0

    .line 84
    .local v0, "outSessionId":J
    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/gls/GlsModule;->startLocationShareInCall(J)V

    .line 85
    goto :goto_0

    .line 87
    .end local v0    # "outSessionId":J
    :cond_1
    iget v0, p1, Landroid/os/Message;->arg1:I

    int-to-long v0, v0

    .line 88
    .local v0, "inSessionId":J
    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/gls/GlsModule;->acceptLocationShare(J)V

    .line 89
    nop

    .line 95
    .end local v0    # "inSessionId":J
    :goto_0
    return-void
.end method

.method public onConfigured(I)V
    .locals 3
    .param p1, "phoneId"    # I

    .line 162
    sget-object v0, Lcom/sec/internal/ims/gls/GlsModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onConfigured : phoneId = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 163
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/gls/GlsModule;->updateFeatures(I)V

    .line 164
    return-void
.end method

.method public onDeregistered(Lcom/sec/ims/ImsRegistration;I)V
    .locals 2
    .param p1, "regiInfo"    # Lcom/sec/ims/ImsRegistration;
    .param p2, "errorCode"    # I

    .line 153
    sget-object v0, Lcom/sec/internal/ims/gls/GlsModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onDeregistered"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 154
    invoke-super {p0, p1, p2}, Lcom/sec/internal/ims/ServiceModuleBase;->onDeregistered(Lcom/sec/ims/ImsRegistration;I)V

    .line 155
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->hasRcsService()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 156
    iget-object v0, p0, Lcom/sec/internal/ims/gls/GlsModule;->mRegistrationIds:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->remove(I)Ljava/lang/Object;

    .line 158
    :cond_0
    return-void
.end method

.method public onIncomingTransferUndecided(Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 3
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 445
    iget-object v0, p0, Lcom/sec/internal/ims/gls/GlsModule;->mTranslation:Lcom/sec/internal/ims/gls/GlsTranslation;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/gls/GlsTranslation;->onIncomingLoactionShareInCall(Lcom/sec/internal/ims/im/FtMessage;)V

    .line 446
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimSlotPriority()I

    move-result v0

    invoke-static {v0}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    .line 447
    .local v0, "mnoStrategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    if-eqz v0, :cond_0

    const-string v1, "auto_accept_gls"

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 448
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1, v2}, Lcom/sec/internal/ims/gls/GlsModule;->obtainMessage(III)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    .line 450
    :cond_0
    return-void
.end method

.method public onOutgoingTransferAttached(Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 6
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 439
    iget-object v0, p0, Lcom/sec/internal/ims/gls/GlsModule;->mTranslation:Lcom/sec/internal/ims/gls/GlsTranslation;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getChatId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v2

    int-to-long v2, v2

    .line 440
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getRequestMessageId()Ljava/lang/String;

    move-result-object v4

    .line 439
    const/4 v5, 0x1

    invoke-virtual/range {v0 .. v5}, Lcom/sec/internal/ims/gls/GlsTranslation;->onCreateInCallLocationShareResponse(Ljava/lang/String;JLjava/lang/String;Z)V

    .line 441
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/sec/internal/ims/gls/GlsModule;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 442
    return-void
.end method

.method public onRegistered(Lcom/sec/ims/ImsRegistration;)V
    .locals 3
    .param p1, "regiInfo"    # Lcom/sec/ims/ImsRegistration;

    .line 144
    invoke-super {p0, p1}, Lcom/sec/internal/ims/ServiceModuleBase;->onRegistered(Lcom/sec/ims/ImsRegistration;)V

    .line 145
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->hasRcsService()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 146
    sget-object v0, Lcom/sec/internal/ims/gls/GlsModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onRegistered() phoneId = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", services : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getServices()Ljava/util/Set;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 147
    iget-object v0, p0, Lcom/sec/internal/ims/gls/GlsModule;->mRegistrationIds:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v1

    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/gls/GlsModule;->getRegistrationInfoId(Lcom/sec/ims/ImsRegistration;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->put(ILjava/lang/Object;)V

    .line 149
    :cond_0
    return-void
.end method

.method public onServiceSwitched(ILandroid/content/ContentValues;)V
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "switchStatus"    # Landroid/content/ContentValues;

    .line 118
    sget-object v0, Lcom/sec/internal/ims/gls/GlsModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onServiceSwitched: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 119
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/gls/GlsModule;->updateFeatures(I)V

    .line 120
    return-void
.end method

.method public onTransferCanceled(Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 8
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 430
    sget-object v0, Lcom/sec/internal/ims/gls/GlsModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onTransferCanceled: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getStateId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 431
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimSlotPriority()I

    move-result v0

    invoke-static {v0}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    .line 432
    .local v0, "mnoStrategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    if-eqz v0, :cond_0

    instance-of v1, v0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;

    if-eqz v1, :cond_0

    .line 433
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/gls/GlsModule;->updateExtInfo(Lcom/sec/internal/ims/im/MessageBase;)V

    .line 434
    iget-object v2, p0, Lcom/sec/internal/ims/gls/GlsModule;->mTranslation:Lcom/sec/internal/ims/gls/GlsTranslation;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v1

    int-to-long v3, v1

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getDirection()Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v5

    const/4 v6, 0x0

    move-object v7, p1

    invoke-virtual/range {v2 .. v7}, Lcom/sec/internal/ims/gls/GlsTranslation;->onLocationShareInCallCompleted(JLcom/sec/internal/ims/im/ImDirection;ZLcom/sec/internal/ims/im/MessageBase;)V

    .line 436
    :cond_0
    return-void
.end method

.method public onTransferCompleted(Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 8
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 419
    sget-object v0, Lcom/sec/internal/ims/gls/GlsModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onTransferCompleted: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getStateId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 420
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/gls/GlsModule;->updateExtInfo(Lcom/sec/internal/ims/im/MessageBase;)V

    .line 421
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimSlotPriority()I

    move-result v0

    invoke-static {v0}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    .line 422
    .local v0, "mnoStrategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    if-eqz v0, :cond_0

    instance-of v1, v0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;

    if-eqz v1, :cond_0

    .line 423
    iget-object v2, p0, Lcom/sec/internal/ims/gls/GlsModule;->mTranslation:Lcom/sec/internal/ims/gls/GlsTranslation;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v1

    int-to-long v3, v1

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getDirection()Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v5

    const/4 v6, 0x1

    move-object v7, p1

    invoke-virtual/range {v2 .. v7}, Lcom/sec/internal/ims/gls/GlsTranslation;->onLocationShareInCallCompleted(JLcom/sec/internal/ims/im/ImDirection;ZLcom/sec/internal/ims/im/MessageBase;)V

    goto :goto_0

    .line 425
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/gls/GlsModule;->mTranslation:Lcom/sec/internal/ims/gls/GlsTranslation;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getDirection()Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v4

    const/4 v5, 0x1

    invoke-virtual {v1, v2, v3, v4, v5}, Lcom/sec/internal/ims/gls/GlsTranslation;->onLocationShareInCallCompleted(JLcom/sec/internal/ims/im/ImDirection;Z)V

    .line 427
    :goto_0
    return-void
.end method

.method public registerFtEventListener(Lcom/sec/internal/ims/im/MessageBase$Type;Lcom/sec/internal/ims/im/IFtEventListener;)V
    .locals 1
    .param p1, "type"    # Lcom/sec/internal/ims/im/MessageBase$Type;
    .param p2, "listener"    # Lcom/sec/internal/ims/im/IFtEventListener;

    .line 177
    iget-object v0, p0, Lcom/sec/internal/ims/gls/GlsModule;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/im/ImModule;->registerFtEventListener(Lcom/sec/internal/ims/im/MessageBase$Type;Lcom/sec/internal/ims/im/IFtEventListener;)V

    .line 178
    return-void
.end method

.method public registerMessageEventListener(Lcom/sec/internal/ims/im/MessageBase$Type;Lcom/sec/internal/ims/im/IMessageEventListener;)V
    .locals 1
    .param p1, "type"    # Lcom/sec/internal/ims/im/MessageBase$Type;
    .param p2, "listener"    # Lcom/sec/internal/ims/im/IMessageEventListener;

    .line 173
    iget-object v0, p0, Lcom/sec/internal/ims/gls/GlsModule;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/im/ImModule;->registerMessageEventListener(Lcom/sec/internal/ims/im/MessageBase$Type;Lcom/sec/internal/ims/im/IMessageEventListener;)V

    .line 174
    return-void
.end method

.method public rejectLocationShare(J)V
    .locals 2
    .param p1, "sessionId"    # J

    .line 328
    invoke-direct {p0}, Lcom/sec/internal/ims/gls/GlsModule;->isPushServiceAvailable()Z

    move-result v0

    if-nez v0, :cond_0

    .line 329
    iget-object v0, p0, Lcom/sec/internal/ims/gls/GlsModule;->mTranslation:Lcom/sec/internal/ims/gls/GlsTranslation;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, p2, v1}, Lcom/sec/internal/ims/gls/GlsTranslation;->onRejectLocationShareInCallResponse(JZ)V

    .line 330
    return-void

    .line 332
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/gls/GlsModule;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    long-to-int v1, p1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImModule;->rejectFileTransfer(I)V

    .line 333
    return-void
.end method

.method public shareLocationInChat(ILjava/lang/String;Ljava/util/Set;Landroid/location/Location;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sec/ims/util/ImsUri;ZLjava/lang/String;)Ljava/util/concurrent/Future;
    .locals 29
    .param p1, "phoneId"    # I
    .param p2, "cid"    # Ljava/lang/String;
    .param p4, "location"    # Landroid/location/Location;
    .param p5, "label"    # Ljava/lang/String;
    .param p6, "requestAppId"    # Ljava/lang/String;
    .param p7, "locationLink"    # Ljava/lang/String;
    .param p8, "contactUri"    # Lcom/sec/ims/util/ImsUri;
    .param p9, "isGroupChat"    # Z
    .param p10, "maapTrafficType"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Lcom/sec/internal/ims/im/NotificationStatus;",
            ">;",
            "Landroid/location/Location;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/sec/ims/util/ImsUri;",
            "Z",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/concurrent/Future<",
            "Lcom/sec/internal/ims/im/ImMessage;",
            ">;"
        }
    .end annotation

    .line 204
    .local p3, "disposition":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/NotificationStatus;>;"
    move-object/from16 v0, p0

    move-object/from16 v15, p2

    move-object/from16 v14, p4

    move-object/from16 v13, p5

    sget-object v1, Lcom/sec/internal/ims/gls/GlsModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "shareLocationInChat()"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 205
    const/4 v1, -0x1

    move/from16 v2, p1

    if-ne v2, v1, :cond_0

    .line 206
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v2

    move v12, v2

    .end local p1    # "phoneId":I
    .local v2, "phoneId":I
    goto :goto_0

    .line 205
    .end local v2    # "phoneId":I
    .restart local p1    # "phoneId":I
    :cond_0
    move v12, v2

    .line 209
    .end local p1    # "phoneId":I
    .local v12, "phoneId":I
    :goto_0
    invoke-direct {v0, v12}, Lcom/sec/internal/ims/gls/GlsModule;->isPushServiceAvailable(I)Z

    move-result v2

    const/4 v9, 0x0

    if-nez v2, :cond_1

    .line 210
    iget-object v2, v0, Lcom/sec/internal/ims/gls/GlsModule;->mTranslation:Lcom/sec/internal/ims/gls/GlsTranslation;

    const/4 v3, 0x0

    move-object/from16 v11, p6

    invoke-virtual {v2, v15, v11, v1, v3}, Lcom/sec/internal/ims/gls/GlsTranslation;->onShareLocationInChatResponse(Ljava/lang/String;Ljava/lang/String;IZ)V

    .line 211
    return-object v9

    .line 214
    :cond_1
    move-object/from16 v11, p6

    iget-object v1, v0, Lcom/sec/internal/ims/gls/GlsModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v1, v12}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v17, v1

    check-cast v17, Lcom/sec/internal/ims/im/ImConfig;

    .line 215
    .local v17, "imConfig":Lcom/sec/internal/ims/im/ImConfig;
    invoke-virtual/range {v17 .. v17}, Lcom/sec/internal/ims/im/ImConfig;->isImCapAlwaysOn()Z

    move-result v18

    .line 216
    .local v18, "isImCapAlwaysOn":Z
    const-string/jumbo v1, "sip:anonymous@anonymous.invalid"

    if-nez p9, :cond_8

    .line 218
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v2

    sget-object v3, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->NAME:Ljava/lang/String;

    .line 219
    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v2

    move-object v10, v2

    check-cast v10, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 221
    .local v10, "discoveryModule":Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    sget-object v2, Lcom/sec/ims/options/CapabilityRefreshType;->DISABLED:Lcom/sec/ims/options/CapabilityRefreshType;

    move-object/from16 v8, p8

    invoke-virtual {v10, v8, v2, v12}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilities(Lcom/sec/ims/util/ImsUri;Lcom/sec/ims/options/CapabilityRefreshType;I)Lcom/sec/ims/options/Capabilities;

    move-result-object v7

    .line 224
    .local v7, "capx":Lcom/sec/ims/options/Capabilities;
    if-eqz v7, :cond_2

    sget v2, Lcom/sec/ims/options/Capabilities;->FEATURE_GEOLOCATION_PUSH:I

    invoke-virtual {v7, v2}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v2

    if-nez v2, :cond_3

    :cond_2
    if-eqz v18, :cond_4

    .line 225
    :cond_3
    invoke-static {v1}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v9

    .line 226
    .local v9, "anonymousContactUri":Lcom/sec/ims/util/ImsUri;
    invoke-direct {v0, v15, v9, v14, v13}, Lcom/sec/internal/ims/gls/GlsModule;->generateXML(Ljava/lang/String;Lcom/sec/ims/util/ImsUri;Landroid/location/Location;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    .line 228
    .local v19, "body":Ljava/lang/String;
    iget-object v1, v0, Lcom/sec/internal/ims/gls/GlsModule;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    const/16 v16, -0x1

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x1

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const-string v5, "application/vnd.gsma.rcspushlocation+xml"

    move-object/from16 v2, p2

    move-object/from16 v3, v19

    move-object/from16 v4, p3

    move-object/from16 v6, p6

    move-object/from16 v28, v7

    .end local v7    # "capx":Lcom/sec/ims/options/Capabilities;
    .local v28, "capx":Lcom/sec/ims/options/Capabilities;
    move/from16 v7, v16

    move/from16 v8, v20

    move-object/from16 v20, v9

    .end local v9    # "anonymousContactUri":Lcom/sec/ims/util/ImsUri;
    .local v20, "anonymousContactUri":Lcom/sec/ims/util/ImsUri;
    move/from16 v9, v21

    move-object/from16 v21, v10

    .end local v10    # "discoveryModule":Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    .local v21, "discoveryModule":Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    move/from16 v10, v22

    move-object/from16 v11, v23

    move/from16 v22, v12

    .end local v12    # "phoneId":I
    .local v22, "phoneId":I
    move-object/from16 v12, v24

    move-object/from16 v13, v25

    move-object/from16 v14, v26

    move/from16 v15, v27

    move-object/from16 v16, p10

    invoke-virtual/range {v1 .. v16}, Lcom/sec/internal/ims/im/ImModule;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;IZZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ZLjava/lang/String;)Ljava/util/concurrent/Future;

    move-result-object v1

    return-object v1

    .line 231
    .end local v19    # "body":Ljava/lang/String;
    .end local v20    # "anonymousContactUri":Lcom/sec/ims/util/ImsUri;
    .end local v21    # "discoveryModule":Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    .end local v22    # "phoneId":I
    .end local v28    # "capx":Lcom/sec/ims/options/Capabilities;
    .restart local v7    # "capx":Lcom/sec/ims/options/Capabilities;
    .restart local v10    # "discoveryModule":Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    .restart local v12    # "phoneId":I
    :cond_4
    move-object/from16 v28, v7

    move-object/from16 v21, v10

    move/from16 v22, v12

    .end local v7    # "capx":Lcom/sec/ims/options/Capabilities;
    .end local v10    # "discoveryModule":Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    .end local v12    # "phoneId":I
    .restart local v21    # "discoveryModule":Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    .restart local v22    # "phoneId":I
    .restart local v28    # "capx":Lcom/sec/ims/options/Capabilities;
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-eq v1, v2, :cond_6

    move-object/from16 v15, v28

    .end local v28    # "capx":Lcom/sec/ims/options/Capabilities;
    .local v15, "capx":Lcom/sec/ims/options/Capabilities;
    if-eqz v15, :cond_5

    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_CHAT_CPM:I

    .line 232
    invoke-virtual {v15, v1}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v1

    if-nez v1, :cond_7

    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_CHAT_SIMPLE_IM:I

    .line 233
    invoke-virtual {v15, v1}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v1

    if-eqz v1, :cond_5

    goto :goto_1

    .line 240
    :cond_5
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimSlotPriority()I

    move-result v1

    invoke-static {v1}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v10

    .line 241
    .local v10, "mnoStrategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    iget-object v1, v0, Lcom/sec/internal/ims/gls/GlsModule;->mTranslation:Lcom/sec/internal/ims/gls/GlsTranslation;

    const/4 v4, -0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x0

    move-object/from16 v2, p2

    move-object/from16 v3, p6

    move-object v7, v10

    invoke-virtual/range {v1 .. v8}, Lcom/sec/internal/ims/gls/GlsTranslation;->onReceiveShareLocationInChatResponse(Ljava/lang/String;Ljava/lang/String;IZLcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;Lcom/sec/internal/ims/im/strategy/IMnoStrategy;Lcom/sec/internal/ims/im/event/Result;)V

    .line 243
    .end local v10    # "mnoStrategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    .end local v15    # "capx":Lcom/sec/ims/options/Capabilities;
    .end local v21    # "discoveryModule":Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    nop

    .line 252
    return-object v9

    .line 231
    .restart local v21    # "discoveryModule":Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    .restart local v28    # "capx":Lcom/sec/ims/options/Capabilities;
    :cond_6
    move-object/from16 v15, v28

    .line 234
    .end local v28    # "capx":Lcom/sec/ims/options/Capabilities;
    .restart local v15    # "capx":Lcom/sec/ims/options/Capabilities;
    :cond_7
    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v14, p5

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v13, p7

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v19

    .line 236
    .restart local v19    # "body":Ljava/lang/String;
    iget-object v1, v0, Lcom/sec/internal/ims/gls/GlsModule;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    const/4 v7, -0x1

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x1

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/16 v16, 0x0

    const/16 v20, 0x0

    const/16 v23, 0x0

    const-string/jumbo v5, "text/plain"

    move-object/from16 v2, p2

    move-object/from16 v3, v19

    move-object/from16 v4, p3

    move-object/from16 v6, p6

    move-object/from16 v13, v16

    move-object/from16 v14, v20

    move-object/from16 v20, v15

    .end local v15    # "capx":Lcom/sec/ims/options/Capabilities;
    .local v20, "capx":Lcom/sec/ims/options/Capabilities;
    move/from16 v15, v23

    move-object/from16 v16, p10

    invoke-virtual/range {v1 .. v16}, Lcom/sec/internal/ims/im/ImModule;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;IZZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ZLjava/lang/String;)Ljava/util/concurrent/Future;

    move-result-object v1

    return-object v1

    .line 244
    .end local v19    # "body":Ljava/lang/String;
    .end local v20    # "capx":Lcom/sec/ims/options/Capabilities;
    .end local v21    # "discoveryModule":Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    .end local v22    # "phoneId":I
    .restart local v12    # "phoneId":I
    :cond_8
    move/from16 v22, v12

    .end local v12    # "phoneId":I
    .restart local v22    # "phoneId":I
    invoke-static {v1}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v15

    .line 245
    .local v15, "anonymousContactUri":Lcom/sec/ims/util/ImsUri;
    move-object/from16 v14, p2

    move-object/from16 v13, p4

    move-object/from16 v12, p5

    invoke-direct {v0, v14, v15, v13, v12}, Lcom/sec/internal/ims/gls/GlsModule;->generateXML(Ljava/lang/String;Lcom/sec/ims/util/ImsUri;Landroid/location/Location;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    .line 247
    .restart local v19    # "body":Ljava/lang/String;
    iget-object v1, v0, Lcom/sec/internal/ims/gls/GlsModule;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    const/4 v7, -0x1

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x1

    const/4 v11, 0x0

    const/16 v16, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const-string v5, "application/vnd.gsma.rcspushlocation+xml"

    move-object/from16 v2, p2

    move-object/from16 v3, v19

    move-object/from16 v4, p3

    move-object/from16 v6, p6

    move-object/from16 v12, v16

    move-object/from16 v13, v20

    move-object/from16 v14, v21

    move-object/from16 v20, v15

    .end local v15    # "anonymousContactUri":Lcom/sec/ims/util/ImsUri;
    .local v20, "anonymousContactUri":Lcom/sec/ims/util/ImsUri;
    move/from16 v15, v23

    move-object/from16 v16, v24

    invoke-virtual/range {v1 .. v16}, Lcom/sec/internal/ims/im/ImModule;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;IZZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ZLjava/lang/String;)Ljava/util/concurrent/Future;

    move-result-object v1

    return-object v1
.end method

.method public shareLocationInChat(Ljava/lang/String;Ljava/util/Set;Landroid/location/Location;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sec/ims/util/ImsUri;ZLjava/lang/String;)Ljava/util/concurrent/Future;
    .locals 13
    .param p1, "cid"    # Ljava/lang/String;
    .param p3, "location"    # Landroid/location/Location;
    .param p4, "label"    # Ljava/lang/String;
    .param p5, "requestAppId"    # Ljava/lang/String;
    .param p6, "locationLink"    # Ljava/lang/String;
    .param p7, "contactUri"    # Lcom/sec/ims/util/ImsUri;
    .param p8, "isGroupChat"    # Z
    .param p9, "maapTrafficType"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Lcom/sec/internal/ims/im/NotificationStatus;",
            ">;",
            "Landroid/location/Location;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/sec/ims/util/ImsUri;",
            "Z",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/concurrent/Future<",
            "Lcom/sec/internal/ims/im/ImMessage;",
            ">;"
        }
    .end annotation

    .line 195
    .local p2, "disposition":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/NotificationStatus;>;"
    sget-object v0, Lcom/sec/internal/ims/gls/GlsModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "shareLocationInChat()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 196
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v0

    .line 197
    .local v0, "phoneId":I
    move-object v2, p0

    move v3, v0

    move-object v4, p1

    move-object v5, p2

    move-object/from16 v6, p3

    move-object/from16 v7, p4

    move-object/from16 v8, p5

    move-object/from16 v9, p6

    move-object/from16 v10, p7

    move/from16 v11, p8

    move-object/from16 v12, p9

    invoke-virtual/range {v2 .. v12}, Lcom/sec/internal/ims/gls/GlsModule;->shareLocationInChat(ILjava/lang/String;Ljava/util/Set;Landroid/location/Location;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sec/ims/util/ImsUri;ZLjava/lang/String;)Ljava/util/concurrent/Future;

    move-result-object v1

    return-object v1
.end method

.method public start()V
    .locals 2

    .line 124
    invoke-super {p0}, Lcom/sec/internal/ims/ServiceModuleBase;->start()V

    .line 125
    sget-object v0, Lcom/sec/internal/ims/gls/GlsModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 126
    return-void
.end method

.method public startLocationShareInCall(J)V
    .locals 2
    .param p1, "sessionId"    # J

    .line 287
    invoke-direct {p0}, Lcom/sec/internal/ims/gls/GlsModule;->isPushServiceAvailable()Z

    move-result v0

    if-nez v0, :cond_0

    .line 288
    iget-object v0, p0, Lcom/sec/internal/ims/gls/GlsModule;->mTranslation:Lcom/sec/internal/ims/gls/GlsTranslation;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, p2, v1}, Lcom/sec/internal/ims/gls/GlsTranslation;->onStartLocationShareInCallResponse(JZ)V

    .line 289
    return-void

    .line 291
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/gls/GlsModule;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/im/ImModule;->sendFile(J)V

    .line 292
    return-void
.end method

.method public stop()V
    .locals 2

    .line 130
    invoke-super {p0}, Lcom/sec/internal/ims/ServiceModuleBase;->stop()V

    .line 131
    sget-object v0, Lcom/sec/internal/ims/gls/GlsModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "stop"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    return-void
.end method

.method public updateExtInfo(Lcom/sec/internal/ims/im/MessageBase;)V
    .locals 8
    .param p1, "message"    # Lcom/sec/internal/ims/im/MessageBase;

    .line 453
    const/4 v0, 0x0

    .line 454
    .local v0, "body":Ljava/lang/String;
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getExtInfo()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 455
    sget-object v1, Lcom/sec/internal/ims/gls/GlsModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Already has ext info, no need update!!!"

    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 456
    return-void

    .line 459
    :cond_0
    instance-of v1, p1, Lcom/sec/internal/ims/im/ImMessage;

    if-eqz v1, :cond_1

    .line 460
    move-object v1, p1

    check-cast v1, Lcom/sec/internal/ims/im/ImMessage;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImMessage;->getBody()Ljava/lang/String;

    move-result-object v0

    goto :goto_5

    .line 461
    :cond_1
    instance-of v1, p1, Lcom/sec/internal/ims/im/FtMessage;

    if-eqz v1, :cond_5

    .line 462
    const/4 v1, 0x0

    .line 463
    .local v1, "br":Ljava/io/BufferedReader;
    move-object v2, p1

    check-cast v2, Lcom/sec/internal/ims/im/FtMessage;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/FtMessage;->getFilePath()Ljava/lang/String;

    move-result-object v2

    .line 464
    .local v2, "filePath":Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 466
    .local v3, "builder":Ljava/lang/StringBuilder;
    :try_start_0
    new-instance v4, Ljava/io/BufferedReader;

    new-instance v5, Ljava/io/InputStreamReader;

    new-instance v6, Ljava/io/FileInputStream;

    invoke-direct {v6, v2}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    const-string v7, "UTF-8"

    invoke-direct {v5, v6, v7}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v4, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    move-object v1, v4

    .line 468
    :goto_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v4

    move-object v5, v4

    .local v5, "line":Ljava/lang/String;
    if-eqz v4, :cond_2

    .line 469
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 476
    .end local v5    # "line":Ljava/lang/String;
    :cond_2
    nop

    .line 478
    :try_start_1
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 480
    :goto_1
    goto :goto_2

    .line 479
    :catch_0
    move-exception v4

    goto :goto_1

    .line 476
    :catchall_0
    move-exception v4

    goto :goto_3

    .line 473
    :catch_1
    move-exception v4

    .line 474
    .local v4, "e":Ljava/io/IOException;
    :try_start_2
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 476
    .end local v4    # "e":Ljava/io/IOException;
    if-eqz v1, :cond_3

    .line 478
    :try_start_3
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_1

    .line 471
    :catch_2
    move-exception v4

    .line 472
    .local v4, "e":Ljava/io/FileNotFoundException;
    :try_start_4
    invoke-virtual {v4}, Ljava/io/FileNotFoundException;->printStackTrace()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 476
    .end local v4    # "e":Ljava/io/FileNotFoundException;
    if-eqz v1, :cond_3

    .line 478
    :try_start_5
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0

    goto :goto_1

    .line 483
    :cond_3
    :goto_2
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_5

    .line 476
    :goto_3
    if-eqz v1, :cond_4

    .line 478
    :try_start_6
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_3

    .line 480
    goto :goto_4

    .line 479
    :catch_3
    move-exception v5

    .line 480
    :cond_4
    :goto_4
    throw v4

    .line 486
    .end local v1    # "br":Ljava/io/BufferedReader;
    .end local v2    # "filePath":Ljava/lang/String;
    .end local v3    # "builder":Ljava/lang/StringBuilder;
    :cond_5
    :goto_5
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 487
    sget-object v1, Lcom/sec/internal/ims/gls/GlsModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Error!!! no gls data in message"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 488
    return-void

    .line 490
    :cond_6
    sget-object v1, Lcom/sec/internal/ims/gls/GlsModule;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "XML BODY IS "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 491
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/gls/GlsModule;->getGlsExtInfo(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 492
    .local v1, "extinfo":Ljava/lang/String;
    sget-object v2, Lcom/sec/internal/ims/gls/GlsModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "THE EXTINFO IS "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 493
    invoke-virtual {p1, v1}, Lcom/sec/internal/ims/im/MessageBase;->updateExtInfo(Ljava/lang/String;)V

    .line 494
    return-void
.end method
