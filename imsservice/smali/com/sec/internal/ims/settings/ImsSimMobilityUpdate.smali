.class public Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;
.super Ljava/lang/Object;
.source "ImsSimMobilityUpdate.java"


# static fields
.field private static final TAG:Ljava/lang/String;

.field private static mInstance:Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;


# instance fields
.field private mContext:Landroid/content/Context;

.field private mMobilityGlobalSettings:Lcom/google/gson/JsonElement;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 44
    const-class v0, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->TAG:Ljava/lang/String;

    .line 54
    const/4 v0, 0x0

    sput-object v0, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->mInstance:Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "ctx"    # Landroid/content/Context;

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->mContext:Landroid/content/Context;

    .line 47
    sget-object v0, Lcom/google/gson/JsonNull;->INSTANCE:Lcom/google/gson/JsonNull;

    iput-object v0, p0, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->mMobilityGlobalSettings:Lcom/google/gson/JsonElement;

    .line 50
    iput-object p1, p0, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->mContext:Landroid/content/Context;

    .line 51
    return-void
.end method

.method private static checkProfileWithNames(Lcom/google/gson/JsonElement;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 4
    .param p0, "element"    # Lcom/google/gson/JsonElement;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "mnoname"    # Ljava/lang/String;

    .line 285
    :try_start_0
    invoke-virtual {p0}, Lcom/google/gson/JsonElement;->isJsonNull()Z

    move-result v0

    if-nez v0, :cond_0

    .line 286
    invoke-virtual {p0}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v0

    .line 287
    .local v0, "obj":Lcom/google/gson/JsonObject;
    const-string v1, "name"

    invoke-virtual {v0, v1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v1

    .line 288
    .local v1, "nameVal":Lcom/google/gson/JsonElement;
    const-string v2, "mnoname"

    invoke-virtual {v0, v2}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v2

    .line 289
    .local v2, "mnonameVal":Lcom/google/gson/JsonElement;
    if-eqz v1, :cond_0

    if-eqz v2, :cond_0

    invoke-virtual {v0}, Lcom/google/gson/JsonObject;->isJsonNull()Z

    move-result v3

    if-nez v3, :cond_0

    .line 290
    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 291
    invoke-virtual {v2}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v3, :cond_0

    .line 292
    const/4 v3, 0x1

    return v3

    .line 297
    .end local v0    # "obj":Lcom/google/gson/JsonObject;
    .end local v1    # "nameVal":Lcom/google/gson/JsonElement;
    .end local v2    # "mnonameVal":Lcom/google/gson/JsonElement;
    :cond_0
    goto :goto_0

    .line 295
    :catch_0
    move-exception v0

    .line 296
    .local v0, "e":Ljava/lang/IllegalStateException;
    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->printStackTrace()V

    .line 298
    .end local v0    # "e":Ljava/lang/IllegalStateException;
    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;
    .locals 2
    .param p0, "ctx"    # Landroid/content/Context;

    .line 57
    sget-object v0, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->mInstance:Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;

    if-nez v0, :cond_1

    .line 58
    const-class v0, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;

    monitor-enter v0

    .line 59
    :try_start_0
    sget-object v1, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->mInstance:Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;

    if-nez v1, :cond_0

    .line 60
    new-instance v1, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->mInstance:Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;

    .line 62
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 65
    :cond_1
    :goto_0
    sget-object v0, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->mInstance:Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;

    return-object v0
.end method

.method private makeUpdatedProfile(Lcom/sec/ims/settings/ImsProfile;Lcom/google/gson/JsonObject;)Lcom/sec/ims/settings/ImsProfile;
    .locals 13
    .param p1, "orgProfile"    # Lcom/sec/ims/settings/ImsProfile;
    .param p2, "configJson"    # Lcom/google/gson/JsonObject;

    .line 69
    sget-object v0, Lcom/google/gson/JsonNull;->INSTANCE:Lcom/google/gson/JsonNull;

    .line 70
    .local v0, "orgProfileElement":Lcom/google/gson/JsonElement;
    new-instance v1, Lcom/google/gson/JsonParser;

    invoke-direct {v1}, Lcom/google/gson/JsonParser;-><init>()V

    .line 74
    .local v1, "parser":Lcom/google/gson/JsonParser;
    :try_start_0
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->toJson()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/google/gson/JsonParser;->parse(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v2
    :try_end_0
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v2

    .line 78
    goto :goto_0

    .line 75
    :catch_0
    move-exception v2

    .line 76
    .local v2, "e":Lcom/google/gson/JsonSyntaxException;
    sget-object v3, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->TAG:Ljava/lang/String;

    const-string/jumbo v4, "profile cannot parse result"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    invoke-virtual {v2}, Lcom/google/gson/JsonSyntaxException;->printStackTrace()V

    .line 80
    .end local v2    # "e":Lcom/google/gson/JsonSyntaxException;
    :goto_0
    const-class v2, Lcom/google/gson/JsonElement;

    invoke-static {v0, v2}, Lcom/sec/internal/ims/config/ImsUtil;->deepCopy(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/gson/JsonElement;

    .line 82
    .local v2, "copyOrgProfile":Lcom/google/gson/JsonElement;
    if-nez p2, :cond_0

    .line 83
    sget-object v3, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->TAG:Ljava/lang/String;

    const-string v4, "object profiles is null."

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    return-object p1

    .line 87
    :cond_0
    const-string/jumbo v3, "profile"

    invoke-virtual {p2, v3}, Lcom/google/gson/JsonObject;->getAsJsonArray(Ljava/lang/String;)Lcom/google/gson/JsonArray;

    move-result-object v3

    .line 89
    .local v3, "update":Lcom/google/gson/JsonArray;
    if-nez v3, :cond_1

    .line 90
    sget-object v4, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->TAG:Ljava/lang/String;

    const-string/jumbo v5, "updates is null."

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 91
    return-object p1

    .line 94
    :cond_1
    sget-object v4, Lcom/google/gson/JsonNull;->INSTANCE:Lcom/google/gson/JsonNull;

    .line 96
    .local v4, "updatedProf":Lcom/google/gson/JsonElement;
    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->isJsonNull()Z

    move-result v5

    if-nez v5, :cond_3

    invoke-virtual {v3}, Lcom/google/gson/JsonArray;->isJsonNull()Z

    move-result v5

    if-nez v5, :cond_3

    .line 97
    invoke-virtual {v3}, Lcom/google/gson/JsonArray;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/google/gson/JsonElement;

    .line 98
    .local v6, "p":Lcom/google/gson/JsonElement;
    invoke-virtual {v6}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v7

    .line 99
    .local v7, "prof":Lcom/google/gson/JsonObject;
    const-string v8, "name"

    invoke-virtual {v7, v8}, Lcom/google/gson/JsonObject;->has(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_2

    const-string v9, "mnoname"

    invoke-virtual {v7, v9}, Lcom/google/gson/JsonObject;->has(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_2

    .line 100
    invoke-virtual {v7, v8}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v8

    invoke-virtual {v8}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v8

    .line 101
    .local v8, "name":Ljava/lang/String;
    invoke-virtual {v7, v9}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v9

    invoke-virtual {v9}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v9

    .line 102
    .local v9, "mnoname":Ljava/lang/String;
    invoke-static {v2, v8, v9}, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->checkProfileWithNames(Lcom/google/gson/JsonElement;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_2

    .line 103
    sget-object v10, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v12, "sim mobility imsprofile update : "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    invoke-static {v2, v6}, Lcom/sec/internal/ims/config/ImsUtil;->merge(Lcom/google/gson/JsonElement;Lcom/google/gson/JsonElement;)Lcom/google/gson/JsonElement;

    move-result-object v4

    .line 107
    .end local v6    # "p":Lcom/google/gson/JsonElement;
    .end local v7    # "prof":Lcom/google/gson/JsonObject;
    .end local v8    # "name":Ljava/lang/String;
    .end local v9    # "mnoname":Ljava/lang/String;
    :cond_2
    goto :goto_1

    .line 110
    :cond_3
    invoke-virtual {v4}, Lcom/google/gson/JsonElement;->isJsonNull()Z

    move-result v5

    if-eqz v5, :cond_4

    .line 111
    sget-object v5, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->TAG:Ljava/lang/String;

    const-string/jumbo v6, "updatedProf is null"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 112
    return-object p1

    .line 114
    :cond_4
    new-instance v5, Lcom/sec/ims/settings/ImsProfile;

    invoke-virtual {v4}, Lcom/google/gson/JsonElement;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Lcom/sec/ims/settings/ImsProfile;-><init>(Ljava/lang/String;)V

    return-object v5
.end method

.method private mergeProfiles(Lcom/google/gson/JsonObject;Lcom/sec/ims/settings/ImsProfile;)Lcom/sec/ims/settings/ImsProfile;
    .locals 5
    .param p1, "diffJson"    # Lcom/google/gson/JsonObject;
    .param p2, "profile"    # Lcom/sec/ims/settings/ImsProfile;

    .line 268
    if-eqz p1, :cond_0

    .line 269
    invoke-virtual {p1}, Lcom/google/gson/JsonObject;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v0

    .line 270
    .local v0, "object":Lcom/google/gson/JsonObject;
    if-eqz v0, :cond_0

    .line 272
    :try_start_0
    invoke-direct {p0, p2, v0}, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->makeUpdatedProfile(Lcom/sec/ims/settings/ImsProfile;Lcom/google/gson/JsonObject;)Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 273
    .local v1, "updatedProfile":Lcom/sec/ims/settings/ImsProfile;
    return-object v1

    .line 274
    .end local v1    # "updatedProfile":Lcom/sec/ims/settings/ImsProfile;
    :catch_0
    move-exception v1

    .line 275
    .local v1, "e":Ljava/lang/Exception;
    sget-object v2, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Updating mobility profile failed.return original profile "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 276
    invoke-virtual {v1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 275
    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 280
    .end local v0    # "object":Lcom/google/gson/JsonObject;
    .end local v1    # "e":Ljava/lang/Exception;
    :cond_0
    return-object p2
.end method


# virtual methods
.method public applySimMobilityProfileUpdate(Lcom/sec/ims/settings/ImsProfile;I)Lcom/sec/ims/settings/ImsProfile;
    .locals 11
    .param p1, "profile"    # Lcom/sec/ims/settings/ImsProfile;
    .param p2, "phoneId"    # I

    .line 188
    if-nez p1, :cond_0

    .line 189
    sget-object v0, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->TAG:Ljava/lang/String;

    const-string v1, "Profile is null. Return null.."

    invoke-static {v0, p2, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 190
    return-object p1

    .line 193
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->isSimMobilityAvailable(Lcom/sec/ims/settings/ImsProfile;I)Z

    move-result v0

    .line 194
    .local v0, "isSimMobility":Z
    invoke-virtual {p1, v0}, Lcom/sec/ims/settings/ImsProfile;->setSimMobility(Z)V

    .line 195
    invoke-static {p2}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getInstance(I)Lcom/sec/internal/ims/imsservice/SlotBasedConfig;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->activeSimMobility(Z)V

    .line 197
    if-nez v0, :cond_1

    .line 198
    sget-object v1, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Not support SimMobility for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 199
    return-object p1

    .line 202
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/settings/ImsAutoUpdate;

    move-result-object v1

    .line 207
    .local v1, "imsAutoUpdate":Lcom/sec/internal/ims/settings/ImsAutoUpdate;
    invoke-virtual {v1}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->getDownloadConfig()Lcom/google/gson/JsonObject;

    move-result-object v2

    .line 208
    .local v2, "downloadConfigObject":Lcom/google/gson/JsonObject;
    if-eqz v2, :cond_2

    .line 209
    const-string v3, "mobilityprofile_update"

    invoke-virtual {v2, v3}, Lcom/google/gson/JsonObject;->getAsJsonObject(Ljava/lang/String;)Lcom/google/gson/JsonObject;

    move-result-object v4

    if-eqz v4, :cond_2

    .line 210
    sget-object v4, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->TAG:Ljava/lang/String;

    const-string v5, "has download mobilityprofile_update"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 211
    invoke-virtual {v2, v3}, Lcom/google/gson/JsonObject;->getAsJsonObject(Ljava/lang/String;)Lcom/google/gson/JsonObject;

    move-result-object v2

    .line 216
    :cond_2
    iget-object v3, p0, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f050004

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    move-result-object v3

    .line 217
    .local v3, "mobilityInputStream":Ljava/io/InputStream;
    const/4 v4, 0x0

    .line 219
    .local v4, "mobilityProfileElement":Lcom/google/gson/JsonElement;
    const-string v5, "imsprofile_update"

    if-eqz v3, :cond_3

    .line 220
    new-instance v6, Lcom/google/gson/JsonParser;

    invoke-direct {v6}, Lcom/google/gson/JsonParser;-><init>()V

    .line 221
    .local v6, "mobilityParser":Lcom/google/gson/JsonParser;
    new-instance v7, Lcom/google/gson/stream/JsonReader;

    new-instance v8, Ljava/io/BufferedReader;

    new-instance v9, Ljava/io/InputStreamReader;

    invoke-direct {v9, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v8, v9}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    invoke-direct {v7, v8}, Lcom/google/gson/stream/JsonReader;-><init>(Ljava/io/Reader;)V

    .line 223
    .local v7, "mobilityReader":Lcom/google/gson/stream/JsonReader;
    :try_start_0
    invoke-virtual {v6, v7}, Lcom/google/gson/JsonParser;->parse(Lcom/google/gson/stream/JsonReader;)Lcom/google/gson/JsonElement;

    move-result-object v8

    invoke-virtual {v8}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v8

    .line 224
    invoke-virtual {v8, v5}, Lcom/google/gson/JsonObject;->getAsJsonObject(Ljava/lang/String;)Lcom/google/gson/JsonObject;

    move-result-object v8

    move-object v4, v8

    .line 225
    invoke-virtual {v7}, Lcom/google/gson/stream/JsonReader;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 228
    goto :goto_0

    .line 226
    :catch_0
    move-exception v8

    .line 227
    .local v8, "e":Ljava/lang/Exception;
    sget-object v9, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->TAG:Ljava/lang/String;

    const-string v10, "mobilityupdate cannot parse result"

    invoke-static {v9, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 229
    .end local v6    # "mobilityParser":Lcom/google/gson/JsonParser;
    .end local v7    # "mobilityReader":Lcom/google/gson/stream/JsonReader;
    .end local v8    # "e":Ljava/lang/Exception;
    :goto_0
    goto :goto_1

    .line 230
    :cond_3
    if-nez v2, :cond_4

    .line 231
    sget-object v5, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->TAG:Ljava/lang/String;

    const-string v6, "mobilityupdate / downloadmobilityprofile were not found"

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 232
    return-object p1

    .line 237
    :cond_4
    :goto_1
    invoke-virtual {v4}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v6

    invoke-direct {p0, v6, p1}, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->mergeProfiles(Lcom/google/gson/JsonObject;Lcom/sec/ims/settings/ImsProfile;)Lcom/sec/ims/settings/ImsProfile;

    move-result-object v6

    .line 240
    .local v6, "updatedProfile":Lcom/sec/ims/settings/ImsProfile;
    const/4 v7, 0x0

    .line 242
    .local v7, "imsUpdate":Lcom/google/gson/JsonObject;
    const/4 v8, 0x1

    :try_start_1
    invoke-virtual {v1, v8}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->selectResource(I)Lcom/google/gson/JsonElement;

    move-result-object v8

    .line 243
    invoke-virtual {v8}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v8

    invoke-virtual {v8, v5}, Lcom/google/gson/JsonObject;->getAsJsonObject(Ljava/lang/String;)Lcom/google/gson/JsonObject;

    move-result-object v5
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_1

    move-object v7, v5

    .line 246
    goto :goto_2

    .line 244
    :catch_1
    move-exception v5

    .line 245
    .local v5, "e":Ljava/lang/RuntimeException;
    sget-object v8, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->TAG:Ljava/lang/String;

    const-string v9, "imsupdate cannot parse result"

    invoke-static {v8, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 248
    .end local v5    # "e":Ljava/lang/RuntimeException;
    :goto_2
    invoke-virtual {v1}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->isForceSMKUpdate()Ljava/lang/Boolean;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-eqz v5, :cond_5

    .line 249
    sget-object v5, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->TAG:Ljava/lang/String;

    const-string v8, "SMK ForceMode - SimMobilityProfile"

    invoke-static {v5, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 250
    invoke-direct {p0, v7, v6}, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->mergeProfiles(Lcom/google/gson/JsonObject;Lcom/sec/ims/settings/ImsProfile;)Lcom/sec/ims/settings/ImsProfile;

    move-result-object v5

    .line 251
    .end local v6    # "updatedProfile":Lcom/sec/ims/settings/ImsProfile;
    .local v5, "updatedProfile":Lcom/sec/ims/settings/ImsProfile;
    invoke-direct {p0, v2, v5}, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->mergeProfiles(Lcom/google/gson/JsonObject;Lcom/sec/ims/settings/ImsProfile;)Lcom/sec/ims/settings/ImsProfile;

    move-result-object v5

    goto :goto_3

    .line 255
    .end local v5    # "updatedProfile":Lcom/sec/ims/settings/ImsProfile;
    .restart local v6    # "updatedProfile":Lcom/sec/ims/settings/ImsProfile;
    :cond_5
    invoke-direct {p0, v2, v6}, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->mergeProfiles(Lcom/google/gson/JsonObject;Lcom/sec/ims/settings/ImsProfile;)Lcom/sec/ims/settings/ImsProfile;

    move-result-object v5

    .line 256
    .end local v6    # "updatedProfile":Lcom/sec/ims/settings/ImsProfile;
    .restart local v5    # "updatedProfile":Lcom/sec/ims/settings/ImsProfile;
    invoke-direct {p0, v7, v5}, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->mergeProfiles(Lcom/google/gson/JsonObject;Lcom/sec/ims/settings/ImsProfile;)Lcom/sec/ims/settings/ImsProfile;

    move-result-object v5

    .line 259
    :goto_3
    return-object v5
.end method

.method public getMobilityGlobalSettings()Lcom/google/gson/JsonElement;
    .locals 1

    .line 141
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->mMobilityGlobalSettings:Lcom/google/gson/JsonElement;

    return-object v0
.end method

.method public isSimMobilityAllowedByCarrier(Lcom/sec/ims/settings/ImsProfile;)Z
    .locals 8
    .param p1, "profile"    # Lcom/sec/ims/settings/ImsProfile;

    .line 150
    const/4 v0, 0x0

    .line 151
    .local v0, "isAvailable":Z
    if-nez p1, :cond_0

    .line 152
    sget-object v1, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->TAG:Ljava/lang/String;

    const-string/jumbo v2, "profile is not exist. return false."

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 153
    return v0

    .line 155
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->get()Ljava/lang/String;

    move-result-object v1

    .line 156
    .local v1, "OMC_CODE":Ljava/lang/String;
    const-string/jumbo v2, "simmobility_whitelist"

    invoke-virtual {p1, v2}, Lcom/sec/ims/settings/ImsProfile;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 157
    .local v2, "whiteList":Ljava/lang/String;
    const-string/jumbo v3, "simmobility_blacklist"

    invoke-virtual {p1, v3}, Lcom/sec/ims/settings/ImsProfile;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 159
    .local v3, "blackList":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_1

    .line 161
    return v5

    .line 167
    :cond_1
    const/4 v4, -0x1

    const-string/jumbo v6, "persist.ims.simmobility"

    invoke-static {v6, v4}, Landroid/os/SemSystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v4

    .line 169
    .local v4, "isSimMoEnabledByProperty":I
    if-ne v4, v5, :cond_2

    .line 170
    sget-object v6, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->TAG:Ljava/lang/String;

    const-string v7, "SimMobility Feature is Enabled"

    invoke-static {v6, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 171
    return v5

    .line 174
    :cond_2
    const-string v5, "*"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_5

    invoke-virtual {v3, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_3

    goto :goto_0

    .line 177
    :cond_3
    invoke-virtual {v2, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_4

    invoke-virtual {v2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 180
    :cond_4
    sget-object v5, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->TAG:Ljava/lang/String;

    const-string v6, "SimMobility enabled by whitelist"

    invoke-static {v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 181
    const/4 v0, 0x1

    goto :goto_1

    .line 175
    :cond_5
    :goto_0
    sget-object v5, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->TAG:Ljava/lang/String;

    const-string v6, "No mobility condition"

    invoke-static {v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 184
    :cond_6
    :goto_1
    return v0
.end method

.method public isSimMobilityAvailable(Lcom/sec/ims/settings/ImsProfile;I)Z
    .locals 5
    .param p1, "profile"    # Lcom/sec/ims/settings/ImsProfile;
    .param p2, "phoneId"    # I

    .line 309
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->isTablet()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 310
    sget-object v0, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->TAG:Ljava/lang/String;

    const-string v2, "disable SIM mobility in tablet"

    invoke-static {v0, p2, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 311
    return v1

    .line 314
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->isSimMobilityFeatureEnabled()Z

    move-result v0

    if-nez v0, :cond_1

    .line 315
    sget-object v0, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->TAG:Ljava/lang/String;

    const-string v2, "SIM Mobility Feature disabled"

    invoke-static {v0, p2, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 316
    return v1

    .line 319
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->mContext:Landroid/content/Context;

    invoke-static {v0, p2}, Lcom/sec/internal/ims/config/ImsUtil;->isOutboundSim(Landroid/content/Context;I)Z

    move-result v0

    if-nez v0, :cond_2

    .line 320
    sget-object v0, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->TAG:Ljava/lang/String;

    const-string v2, "Not outbound Sim - SimMobility should be disabled"

    invoke-static {v0, p2, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 321
    return v1

    .line 324
    :cond_2
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getMnoName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 325
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isAus()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 326
    sget-object v2, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Au operator return original emergency profile :"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 327
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getMnoName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 326
    invoke-static {v2, p2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 328
    return v1

    .line 331
    :cond_3
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->isSimMobilityAllowedByCarrier(Lcom/sec/ims/settings/ImsProfile;)Z

    move-result v1

    return v1
.end method

.method public loadMobilityGlobalSettings()Z
    .locals 6

    .line 119
    const/4 v0, 0x0

    .line 120
    .local v0, "mobilityGlobalElement":Lcom/google/gson/JsonElement;
    sget-object v1, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->TAG:Ljava/lang/String;

    const-string v2, "loadMobilityGlobalSettings"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 121
    :try_start_0
    new-instance v1, Lcom/google/gson/stream/JsonReader;

    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    iget-object v4, p0, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->mContext:Landroid/content/Context;

    .line 122
    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f050004

    .line 123
    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    invoke-direct {v1, v2}, Lcom/google/gson/stream/JsonReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lcom/google/gson/JsonParseException; {:try_start_0 .. :try_end_0} :catch_0

    .line 121
    .local v1, "reader":Lcom/google/gson/stream/JsonReader;
    nop

    .line 124
    :try_start_1
    new-instance v2, Lcom/google/gson/JsonParser;

    invoke-direct {v2}, Lcom/google/gson/JsonParser;-><init>()V

    .line 125
    .local v2, "parser":Lcom/google/gson/JsonParser;
    invoke-virtual {v2, v1}, Lcom/google/gson/JsonParser;->parse(Lcom/google/gson/stream/JsonReader;)Lcom/google/gson/JsonElement;

    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v0, v3

    .line 126
    .end local v2    # "parser":Lcom/google/gson/JsonParser;
    :try_start_2
    invoke-virtual {v1}, Lcom/google/gson/stream/JsonReader;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Lcom/google/gson/JsonParseException; {:try_start_2 .. :try_end_2} :catch_0

    .line 128
    .end local v1    # "reader":Lcom/google/gson/stream/JsonReader;
    goto :goto_1

    .line 121
    .restart local v1    # "reader":Lcom/google/gson/stream/JsonReader;
    :catchall_0
    move-exception v2

    .end local v0    # "mobilityGlobalElement":Lcom/google/gson/JsonElement;
    .end local v1    # "reader":Lcom/google/gson/stream/JsonReader;
    .end local p0    # "this":Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;
    :try_start_3
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 126
    .restart local v0    # "mobilityGlobalElement":Lcom/google/gson/JsonElement;
    .restart local v1    # "reader":Lcom/google/gson/stream/JsonReader;
    .restart local p0    # "this":Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;
    :catchall_1
    move-exception v3

    :try_start_4
    invoke-virtual {v1}, Lcom/google/gson/stream/JsonReader;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_0

    :catchall_2
    move-exception v4

    :try_start_5
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "mobilityGlobalElement":Lcom/google/gson/JsonElement;
    .end local p0    # "this":Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;
    :goto_0
    throw v3
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0
    .catch Lcom/google/gson/JsonParseException; {:try_start_5 .. :try_end_5} :catch_0

    .end local v1    # "reader":Lcom/google/gson/stream/JsonReader;
    .restart local v0    # "mobilityGlobalElement":Lcom/google/gson/JsonElement;
    .restart local p0    # "this":Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;
    :catch_0
    move-exception v1

    .line 127
    .local v1, "e":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 130
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_1
    if-eqz v0, :cond_1

    .line 131
    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v1

    const-string v2, "globalsettings_update"

    invoke-virtual {v1, v2}, Lcom/google/gson/JsonObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 132
    iput-object v0, p0, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->mMobilityGlobalSettings:Lcom/google/gson/JsonElement;

    .line 134
    :cond_0
    const/4 v1, 0x1

    return v1

    .line 136
    :cond_1
    const/4 v1, 0x0

    return v1
.end method
