.class public Lcom/sec/internal/ims/options/UriGeneratorProvider;
.super Landroid/content/ContentProvider;
.source "UriGeneratorProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/options/UriGeneratorProvider$SimEventListener;,
        Lcom/sec/internal/ims/options/UriGeneratorProvider$DDSIntentReceiver;,
        Lcom/sec/internal/ims/options/UriGeneratorProvider$ImsIntentReceiver;,
        Lcom/sec/internal/ims/options/UriGeneratorProvider$SimIntentReceiver;
    }
.end annotation


# static fields
.field private static final AUTHORITY:Ljava/lang/String; = "com.samsung.rcs.urigenerator.provider"

.field private static final DEFAULT_COUNTRY_CODE:Ljava/lang/String; = "US"

.field private static final DEFAULT_MCC:Ljava/lang/String; = "310"

.field private static final IMS_REGISTERATION_INTENT_FILTER:Landroid/content/IntentFilter;

.field private static final INTENT_ACTION_DEFAULT_DATA_SUB_CHANGED:Landroid/content/IntentFilter;

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final N_IMS:I = 0x1

.field private static final PROJECTION:[Ljava/lang/String;

.field private static final SIM_STATE_CHANGED_INTENT_FILTER:Landroid/content/IntentFilter;

.field private static sMatcher:Landroid/content/UriMatcher;


# instance fields
.field private mCountryCode:Ljava/lang/String;

.field private mDDSIntentReceiver:Lcom/sec/internal/ims/options/UriGeneratorProvider$DDSIntentReceiver;

.field private mImsIntentReceiver:Lcom/sec/internal/ims/options/UriGeneratorProvider$ImsIntentReceiver;

.field private mMcc:Ljava/lang/String;

.field private mOwnAreaCode:Ljava/lang/String;

.field private mSimEventListener:Lcom/sec/internal/ims/options/UriGeneratorProvider$SimEventListener;

.field private mSimIntentReceiver:Lcom/sec/internal/ims/options/UriGeneratorProvider$SimIntentReceiver;

.field private mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 36
    const-class v0, Lcom/sec/internal/ims/options/UriGeneratorProvider;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/options/UriGeneratorProvider;->LOG_TAG:Ljava/lang/String;

    .line 40
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.SIM_STATE_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/options/UriGeneratorProvider;->SIM_STATE_CHANGED_INTENT_FILTER:Landroid/content/IntentFilter;

    .line 43
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "com.samsung.ims.action.IMS_REGISTRATION"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/options/UriGeneratorProvider;->IMS_REGISTERATION_INTENT_FILTER:Landroid/content/IntentFilter;

    .line 46
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.ACTION_DEFAULT_DATA_SUBSCRIPTION_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/options/UriGeneratorProvider;->INTENT_ACTION_DEFAULT_DATA_SUB_CHANGED:Landroid/content/IntentFilter;

    .line 55
    new-instance v0, Landroid/content/UriMatcher;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/content/UriMatcher;-><init>(I)V

    sput-object v0, Lcom/sec/internal/ims/options/UriGeneratorProvider;->sMatcher:Landroid/content/UriMatcher;

    .line 58
    sget-object v0, Lcom/sec/internal/ims/options/UriGeneratorProvider;->sMatcher:Landroid/content/UriMatcher;

    const-string v1, "com.samsung.rcs.urigenerator.provider"

    const-string v2, "ims/*"

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 64
    const-string v0, "_id"

    const-string v1, "generated_uri"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/options/UriGeneratorProvider;->PROJECTION:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 34
    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    .line 71
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/options/UriGeneratorProvider;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    .line 72
    new-instance v1, Lcom/sec/internal/ims/options/UriGeneratorProvider$SimEventListener;

    invoke-direct {v1, p0, v0}, Lcom/sec/internal/ims/options/UriGeneratorProvider$SimEventListener;-><init>(Lcom/sec/internal/ims/options/UriGeneratorProvider;Lcom/sec/internal/ims/options/UriGeneratorProvider$1;)V

    iput-object v1, p0, Lcom/sec/internal/ims/options/UriGeneratorProvider;->mSimEventListener:Lcom/sec/internal/ims/options/UriGeneratorProvider$SimEventListener;

    .line 74
    const-string v0, "310"

    iput-object v0, p0, Lcom/sec/internal/ims/options/UriGeneratorProvider;->mMcc:Ljava/lang/String;

    .line 75
    const-string v0, "US"

    iput-object v0, p0, Lcom/sec/internal/ims/options/UriGeneratorProvider;->mCountryCode:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$400()Ljava/lang/String;
    .locals 1

    .line 34
    sget-object v0, Lcom/sec/internal/ims/options/UriGeneratorProvider;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$500(Lcom/sec/internal/ims/options/UriGeneratorProvider;)Lcom/sec/internal/ims/imsservice/SimManager;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/UriGeneratorProvider;

    .line 34
    iget-object v0, p0, Lcom/sec/internal/ims/options/UriGeneratorProvider;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    return-object v0
.end method

.method static synthetic access$502(Lcom/sec/internal/ims/options/UriGeneratorProvider;Lcom/sec/internal/ims/imsservice/SimManager;)Lcom/sec/internal/ims/imsservice/SimManager;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/options/UriGeneratorProvider;
    .param p1, "x1"    # Lcom/sec/internal/ims/imsservice/SimManager;

    .line 34
    iput-object p1, p0, Lcom/sec/internal/ims/options/UriGeneratorProvider;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    return-object p1
.end method

.method static synthetic access$600(Lcom/sec/internal/ims/options/UriGeneratorProvider;)Lcom/sec/internal/ims/options/UriGeneratorProvider$SimEventListener;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/UriGeneratorProvider;

    .line 34
    iget-object v0, p0, Lcom/sec/internal/ims/options/UriGeneratorProvider;->mSimEventListener:Lcom/sec/internal/ims/options/UriGeneratorProvider$SimEventListener;

    return-object v0
.end method

.method static synthetic access$700(Lcom/sec/internal/ims/options/UriGeneratorProvider;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/options/UriGeneratorProvider;
    .param p1, "x1"    # Ljava/lang/String;
    .param p2, "x2"    # Ljava/lang/String;

    .line 34
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/options/UriGeneratorProvider;->extractOwnAreaCode(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private extractOwnAreaCode(Ljava/lang/String;Ljava/lang/String;)V
    .locals 7
    .param p1, "operator"    # Ljava/lang/String;
    .param p2, "phoneNumber"    # Ljava/lang/String;

    .line 260
    sget-object v0, Lcom/sec/internal/ims/options/UriGeneratorProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "extractOwnAreaCode phoneNumber"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 261
    const/4 v0, 0x0

    const/4 v1, 0x3

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-le v2, v1, :cond_1

    .line 262
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/sec/internal/ims/options/UriGeneratorProvider;->mMcc:Ljava/lang/String;

    .line 264
    const/4 v2, 0x0

    .line 266
    .local v2, "mccInt":I
    :try_start_0
    iget-object v3, p0, Lcom/sec/internal/ims/options/UriGeneratorProvider;->mMcc:Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    move v2, v3

    .line 269
    goto :goto_0

    .line 267
    :catch_0
    move-exception v3

    .line 268
    .local v3, "e":Ljava/lang/NumberFormatException;
    sget-object v4, Lcom/sec/internal/ims/options/UriGeneratorProvider;->LOG_TAG:Ljava/lang/String;

    const-string v5, "extractOwnAreaCode. mcc is not int"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 271
    .end local v3    # "e":Ljava/lang/NumberFormatException;
    :goto_0
    invoke-static {v2}, Lcom/sec/internal/ims/util/MccTable;->countryCodeForMcc(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v3

    .line 272
    .local v3, "tmpCountryCode":Ljava/lang/String;
    sget-object v4, Lcom/sec/internal/ims/options/UriGeneratorProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "extractOwnAreaCode tmpCountryCode "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " operator "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 274
    if-eqz v3, :cond_0

    .line 275
    iput-object v3, p0, Lcom/sec/internal/ims/options/UriGeneratorProvider;->mCountryCode:Ljava/lang/String;

    .line 278
    :cond_0
    sget-object v4, Lcom/sec/internal/ims/options/UriGeneratorProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "extractOwnAreaCode MCC "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/sec/internal/ims/options/UriGeneratorProvider;->mMcc:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " Country "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/sec/internal/ims/options/UriGeneratorProvider;->mCountryCode:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 281
    .end local v2    # "mccInt":I
    .end local v3    # "tmpCountryCode":Ljava/lang/String;
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/options/UriGeneratorProvider;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/Mno;->isUSA()Z

    move-result v2

    const-string v3, ""

    if-nez v2, :cond_2

    .line 282
    iput-object v3, p0, Lcom/sec/internal/ims/options/UriGeneratorProvider;->mOwnAreaCode:Ljava/lang/String;

    .line 283
    sget-object v0, Lcom/sec/internal/ims/options/UriGeneratorProvider;->LOG_TAG:Ljava/lang/String;

    const-string v1, "extractOwnAreaCode: KOR operator not use OwnAreaCode"

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 285
    :cond_2
    if-eqz p2, :cond_6

    .line 287
    :try_start_1
    const-string v2, "+1"

    invoke-virtual {p2, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 288
    const/4 v0, 0x2

    const/4 v1, 0x5

    invoke-virtual {p2, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/options/UriGeneratorProvider;->mOwnAreaCode:Ljava/lang/String;

    goto :goto_1

    .line 289
    :cond_3
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v4, 0xb

    if-ne v2, v4, :cond_4

    .line 290
    const/4 v0, 0x1

    const/4 v1, 0x4

    invoke-virtual {p2, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/options/UriGeneratorProvider;->mOwnAreaCode:Ljava/lang/String;

    goto :goto_1

    .line 291
    :cond_4
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v4, 0xa

    if-ne v2, v4, :cond_5

    .line 292
    invoke-virtual {p2, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/options/UriGeneratorProvider;->mOwnAreaCode:Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/StringIndexOutOfBoundsException; {:try_start_1 .. :try_end_1} :catch_1

    .line 296
    :cond_5
    :goto_1
    goto :goto_2

    .line 294
    :catch_1
    move-exception v0

    .line 295
    .local v0, "ex":Ljava/lang/StringIndexOutOfBoundsException;
    iput-object v3, p0, Lcom/sec/internal/ims/options/UriGeneratorProvider;->mOwnAreaCode:Ljava/lang/String;

    .line 299
    .end local v0    # "ex":Ljava/lang/StringIndexOutOfBoundsException;
    :cond_6
    :goto_2
    return-void
.end method


# virtual methods
.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 2
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;

    .line 175
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "delete not supported!"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .locals 2
    .param p1, "uri"    # Landroid/net/Uri;

    .line 180
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "getType not supported!"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .locals 2
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "values"    # Landroid/content/ContentValues;

    .line 185
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "insert not supported!"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public onCreate()Z
    .locals 3

    .line 80
    sget-object v0, Lcom/sec/internal/ims/options/UriGeneratorProvider;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onCreate()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    new-instance v0, Lcom/sec/internal/ims/options/UriGeneratorProvider$SimIntentReceiver;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/sec/internal/ims/options/UriGeneratorProvider$SimIntentReceiver;-><init>(Lcom/sec/internal/ims/options/UriGeneratorProvider;Lcom/sec/internal/ims/options/UriGeneratorProvider$1;)V

    iput-object v0, p0, Lcom/sec/internal/ims/options/UriGeneratorProvider;->mSimIntentReceiver:Lcom/sec/internal/ims/options/UriGeneratorProvider$SimIntentReceiver;

    .line 83
    new-instance v0, Lcom/sec/internal/ims/options/UriGeneratorProvider$ImsIntentReceiver;

    invoke-direct {v0, p0, v1}, Lcom/sec/internal/ims/options/UriGeneratorProvider$ImsIntentReceiver;-><init>(Lcom/sec/internal/ims/options/UriGeneratorProvider;Lcom/sec/internal/ims/options/UriGeneratorProvider$1;)V

    iput-object v0, p0, Lcom/sec/internal/ims/options/UriGeneratorProvider;->mImsIntentReceiver:Lcom/sec/internal/ims/options/UriGeneratorProvider$ImsIntentReceiver;

    .line 84
    new-instance v0, Lcom/sec/internal/ims/options/UriGeneratorProvider$DDSIntentReceiver;

    invoke-direct {v0, p0, v1}, Lcom/sec/internal/ims/options/UriGeneratorProvider$DDSIntentReceiver;-><init>(Lcom/sec/internal/ims/options/UriGeneratorProvider;Lcom/sec/internal/ims/options/UriGeneratorProvider$1;)V

    iput-object v0, p0, Lcom/sec/internal/ims/options/UriGeneratorProvider;->mDDSIntentReceiver:Lcom/sec/internal/ims/options/UriGeneratorProvider$DDSIntentReceiver;

    .line 86
    invoke-virtual {p0}, Lcom/sec/internal/ims/options/UriGeneratorProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/options/UriGeneratorProvider;->mSimIntentReceiver:Lcom/sec/internal/ims/options/UriGeneratorProvider$SimIntentReceiver;

    sget-object v2, Lcom/sec/internal/ims/options/UriGeneratorProvider;->SIM_STATE_CHANGED_INTENT_FILTER:Landroid/content/IntentFilter;

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 87
    invoke-virtual {p0}, Lcom/sec/internal/ims/options/UriGeneratorProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/options/UriGeneratorProvider;->mImsIntentReceiver:Lcom/sec/internal/ims/options/UriGeneratorProvider$ImsIntentReceiver;

    sget-object v2, Lcom/sec/internal/ims/options/UriGeneratorProvider;->IMS_REGISTERATION_INTENT_FILTER:Landroid/content/IntentFilter;

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 88
    invoke-virtual {p0}, Lcom/sec/internal/ims/options/UriGeneratorProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/options/UriGeneratorProvider;->mDDSIntentReceiver:Lcom/sec/internal/ims/options/UriGeneratorProvider$DDSIntentReceiver;

    sget-object v2, Lcom/sec/internal/ims/options/UriGeneratorProvider;->INTENT_ACTION_DEFAULT_DATA_SUB_CHANGED:Landroid/content/IntentFilter;

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 89
    const/4 v0, 0x1

    return v0
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 16
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "projection"    # [Ljava/lang/String;
    .param p3, "selection"    # Ljava/lang/String;
    .param p4, "selectionArgs"    # [Ljava/lang/String;
    .param p5, "sortOrder"    # Ljava/lang/String;

    .line 95
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v2

    .line 96
    .local v2, "pathList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x1

    sub-int/2addr v3, v4

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Landroid/net/Uri;->decode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 98
    .local v3, "telNumber":Ljava/lang/String;
    sget-object v5, Lcom/sec/internal/ims/options/UriGeneratorProvider;->LOG_TAG:Ljava/lang/String;

    const/4 v6, 0x2

    new-array v7, v6, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object v1, v7, v8

    aput-object v3, v7, v4

    const-string/jumbo v9, "query() - uri: %s, number: %s"

    invoke-static {v9, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v7}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 100
    sget-object v5, Lcom/sec/internal/ims/options/UriGeneratorProvider;->sMatcher:Landroid/content/UriMatcher;

    invoke-virtual {v5, v1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result v5

    .line 102
    .local v5, "cat":I
    if-ne v5, v4, :cond_6

    .line 104
    const/4 v7, 0x0

    .line 106
    .local v7, "ret":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimSlotPriority()I

    move-result v9

    .line 105
    invoke-static {v9}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v9

    .line 108
    .local v9, "mnoStrategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    if-eqz v3, :cond_0

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v10

    const/4 v11, 0x7

    if-ne v10, v11, :cond_0

    const-string v10, "+"

    invoke-virtual {v3, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_0

    .line 109
    iget-object v10, v0, Lcom/sec/internal/ims/options/UriGeneratorProvider;->mOwnAreaCode:Ljava/lang/String;

    if-eqz v10, :cond_0

    if-eqz v9, :cond_0

    .line 110
    const-string/jumbo v10, "support_7digit_msg"

    invoke-interface {v9, v10}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_0

    .line 111
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v11, v0, Lcom/sec/internal/ims/options/UriGeneratorProvider;->mOwnAreaCode:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 112
    sget-object v10, Lcom/sec/internal/ims/options/UriGeneratorProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "local number format, adding own area code "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 124
    :cond_0
    sget-object v10, Lcom/sec/internal/ims/options/UriGeneratorProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v12, "query()  mCountryCode "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v12, v0, Lcom/sec/internal/ims/options/UriGeneratorProvider;->mCountryCode:Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, " MCC "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v12, v0, Lcom/sec/internal/ims/options/UriGeneratorProvider;->mMcc:Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, " CountryCode "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v12, v0, Lcom/sec/internal/ims/options/UriGeneratorProvider;->mCountryCode:Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 125
    iget-object v10, v0, Lcom/sec/internal/ims/options/UriGeneratorProvider;->mCountryCode:Ljava/lang/String;

    invoke-static {v3, v10}, Lcom/sec/internal/ims/util/UriUtil;->parseNumber(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v10

    .line 128
    .local v10, "telUri":Lcom/sec/ims/util/ImsUri;
    iget-object v11, v0, Lcom/sec/internal/ims/options/UriGeneratorProvider;->mCountryCode:Ljava/lang/String;

    if-eqz v11, :cond_3

    const-string v12, "cn"

    invoke-virtual {v12, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_3

    .line 129
    invoke-interface {v9}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->getPolicyType()Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    move-result-object v11

    sget-object v12, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->CMCC:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    if-ne v11, v12, :cond_3

    .line 130
    if-eqz v3, :cond_3

    .line 131
    const-string v11, "+8612520"

    invoke-virtual {v3, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_1

    .line 132
    const-string v11, "12520"

    invoke-virtual {v3, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_1

    .line 133
    const-string/jumbo v11, "sip:12520"

    invoke-virtual {v3, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_1

    .line 134
    const-string v11, "+8610086"

    invoke-virtual {v3, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_1

    .line 135
    const-string v11, "10086"

    invoke-virtual {v3, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_3

    .line 136
    :cond_1
    const-string v11, "+86"

    invoke-virtual {v3, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_2

    .line 137
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 139
    :cond_2
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v12, "tel:"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v10

    .line 140
    sget-object v11, Lcom/sec/internal/ims/options/UriGeneratorProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "CMCC special number parsed result telUri:  "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v13, " telNumber: "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 147
    :cond_3
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/options/UriGeneratorProvider;->getContext()Landroid/content/Context;

    move-result-object v11

    invoke-static {v11}, Lcom/sec/internal/ims/util/Mno;->fromSim(Landroid/content/Context;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v11

    .line 148
    .local v11, "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-virtual {v11}, Lcom/sec/internal/ims/util/Mno;->isRjil()Z

    move-result v12

    if-eqz v12, :cond_4

    .line 149
    invoke-static {}, Lcom/sec/internal/ims/util/UriGeneratorFactory;->getInstance()Lcom/sec/internal/ims/util/UriGeneratorFactory;

    move-result-object v12

    sget-object v13, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->RCS_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    invoke-virtual {v12, v13}, Lcom/sec/internal/ims/util/UriGeneratorFactory;->get(Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;)Lcom/sec/internal/ims/util/UriGenerator;

    move-result-object v12

    .line 150
    .local v12, "uriGenerator":Lcom/sec/internal/ims/util/UriGenerator;
    invoke-virtual {v12, v3}, Lcom/sec/internal/ims/util/UriGenerator;->getNormalizedUri(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v13

    .line 151
    .local v13, "normalizedUri":Lcom/sec/ims/util/ImsUri;
    if-eqz v13, :cond_4

    .line 152
    sget-object v14, Lcom/sec/internal/ims/options/UriGeneratorProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "converting "

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v4, "to"

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v14, v4}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 153
    move-object v10, v13

    .line 157
    .end local v12    # "uriGenerator":Lcom/sec/internal/ims/util/UriGenerator;
    .end local v13    # "normalizedUri":Lcom/sec/ims/util/ImsUri;
    :cond_4
    if-eqz v10, :cond_5

    .line 158
    invoke-virtual {v10}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v7

    .line 160
    :cond_5
    sget-object v4, Lcom/sec/internal/ims/options/UriGeneratorProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v13, "query() - generated uri: "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v4, v12}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 162
    new-instance v4, Landroid/database/MatrixCursor;

    sget-object v12, Lcom/sec/internal/ims/options/UriGeneratorProvider;->PROJECTION:[Ljava/lang/String;

    invoke-direct {v4, v12}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 163
    .local v4, "mc":Landroid/database/MatrixCursor;
    new-array v6, v6, [Ljava/lang/Object;

    .line 164
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    aput-object v12, v6, v8

    const/4 v8, 0x1

    aput-object v7, v6, v8

    .line 163
    invoke-virtual {v4, v6}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 166
    return-object v4

    .line 169
    .end local v4    # "mc":Landroid/database/MatrixCursor;
    .end local v7    # "ret":Ljava/lang/String;
    .end local v9    # "mnoStrategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    .end local v10    # "telUri":Lcom/sec/ims/util/ImsUri;
    .end local v11    # "mno":Lcom/sec/internal/ims/util/Mno;
    :cond_6
    new-instance v4, Ljava/lang/UnsupportedOperationException;

    const-string v6, "Unsupported URI!"

    invoke-direct {v4, v6}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v4
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 2
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "values"    # Landroid/content/ContentValues;
    .param p3, "selection"    # Ljava/lang/String;
    .param p4, "selectionArgs"    # [Ljava/lang/String;

    .line 190
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string/jumbo v1, "update not supported!"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
