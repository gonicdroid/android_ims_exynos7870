.class public Lcom/sec/internal/ims/util/ImsSharedPrefHelper;
.super Ljava/lang/Object;
.source "ImsSharedPrefHelper.java"


# static fields
.field public static final CSC_INFO_PREF:Ljava/lang/String; = "CSC_INFO_PREF"

.field public static final DEBUG_CONFIG:Ljava/lang/String; = "Debug_config"

.field public static final DRPT:Ljava/lang/String; = "DRPT"

.field public static final EVENT_LOG:Ljava/lang/String; = "eventlog"

.field public static final GLOBAL_GC_SETTINGS:Ljava/lang/String; = "globalgcsettings"

.field public static final GLOBAL_SETTINGS:Ljava/lang/String; = "globalsettings"

.field public static final HASH_STORAGE:Ljava/lang/String; = "hash_storage"

.field public static final IMS_CONFIG:Ljava/lang/String; = "imsconfig"

.field public static final IMS_FEATURE:Ljava/lang/String; = "imsfeature"

.field public static final IMS_PROFILE:Ljava/lang/String; = "imsprofile"

.field public static final IMS_SWITCH:Ljava/lang/String; = "imsswitch"

.field public static final IMS_USER_DATA:Ljava/lang/String; = "ims_user_data"

.field public static final JANSKY_DATA:Ljava/lang/String; = "jansky_data"

.field private static final LOG_TAG:Ljava/lang/String;

.field public static final PREF:Ljava/lang/String; = "pref"

.field public static final PREFIX:Ljava/lang/String; = "_"

.field public static final PREF_SETTING_DB:Ljava/lang/String; = "pref_setting_db"

.field public static final PRE_COMMON_HEADER:Ljava/lang/String; = "previous_common_header"

.field public static final PROFILE:Ljava/lang/String; = "profile"

.field public static final SAVED_IMPU:Ljava/lang/String; = "saved_impu"

.field public static final USER_CONFIG:Ljava/lang/String; = "user_config"

.field private static mMigrationsharedpreftolist:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final migrationlist:[Ljava/lang/String;

.field private static final migrationlistforCe:[Ljava/lang/String;

.field private static final saveWithPhoneIdList:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 16
    const-class v0, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->LOG_TAG:Ljava/lang/String;

    .line 42
    const-string v0, "hash_storage"

    const-string/jumbo v1, "pref_setting_db"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->migrationlist:[Ljava/lang/String;

    .line 47
    const-string v0, "ims_user_data"

    const-string/jumbo v1, "profile"

    const-string/jumbo v2, "pref"

    const-string/jumbo v3, "saved_impu"

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->migrationlistforCe:[Ljava/lang/String;

    .line 54
    const-string/jumbo v1, "user_config"

    const-string v2, "ims_user_data"

    const-string v3, "CSC_INFO_PREF"

    const-string v4, "globalsettings"

    const-string v5, "imsfeature"

    const-string v6, "imsprofile"

    const-string v7, "imsswitch"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->saveWithPhoneIdList:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static clear(ILandroid/content/Context;Ljava/lang/String;)V
    .locals 2
    .param p0, "phoneId"    # I
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "prefName"    # Ljava/lang/String;

    .line 165
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0, v0}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 166
    .local v0, "pref":Landroid/content/SharedPreferences;
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 167
    .local v1, "editor":Landroid/content/SharedPreferences$Editor;
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    .line 168
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 169
    return-void
.end method

.method public static getBoolean(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z
    .locals 2
    .param p0, "phoneId"    # I
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "prefName"    # Ljava/lang/String;
    .param p3, "key"    # Ljava/lang/String;
    .param p4, "defaultvalue"    # Z

    .line 140
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0, v0}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 141
    .local v0, "pref":Landroid/content/SharedPreferences;
    invoke-interface {v0, p3, p4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    .line 142
    .local v1, "prefValue":Z
    return v1
.end method

.method public static getInt(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I
    .locals 2
    .param p0, "phoneId"    # I
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "prefName"    # Ljava/lang/String;
    .param p3, "key"    # Ljava/lang/String;
    .param p4, "defaultvalue"    # I

    .line 146
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0, v0}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 147
    .local v0, "pref":Landroid/content/SharedPreferences;
    invoke-interface {v0, p3, p4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 148
    .local v1, "prefValue":I
    return v1
.end method

.method public static getLong(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)J
    .locals 3
    .param p0, "phoneId"    # I
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "prefName"    # Ljava/lang/String;
    .param p3, "key"    # Ljava/lang/String;
    .param p4, "defaultvalue"    # J

    .line 152
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0, v0}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 153
    .local v0, "pref":Landroid/content/SharedPreferences;
    invoke-interface {v0, p3, p4, p5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    .line 154
    .local v1, "prefValue":J
    return-wide v1
.end method

.method public static getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;
    .locals 5
    .param p0, "phoneId"    # I
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "prefName"    # Ljava/lang/String;
    .param p3, "mode"    # I
    .param p4, "storeCe"    # Z

    .line 66
    const/4 v0, 0x0

    .line 68
    .local v0, "pref":Landroid/content/SharedPreferences;
    if-nez p1, :cond_0

    .line 69
    sget-object v1, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->LOG_TAG:Ljava/lang/String;

    const-string v2, "context is null "

    invoke-static {v1, p0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 70
    const/4 v1, 0x0

    return-object v1

    .line 73
    :cond_0
    const-string v1, "_"

    if-nez p4, :cond_1

    invoke-static {p1}, Lcom/sec/internal/ims/config/ImsUtil;->isUserUnlocked(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_3

    :cond_1
    sget-object v2, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->migrationlistforCe:[Ljava/lang/String;

    invoke-static {v2, p2}, Lcom/sec/internal/ims/config/ImsUtil;->contains([Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 74
    invoke-virtual {p1}, Landroid/content/Context;->createCredentialProtectedStorageContext()Landroid/content/Context;

    move-result-object v2

    .line 75
    .local v2, "ceContext":Landroid/content/Context;
    if-gez p0, :cond_2

    .line 76
    invoke-virtual {v2, p2, p3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    goto :goto_0

    .line 78
    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1, p3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 80
    :goto_0
    sget-object v1, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getSharedPref for CE : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, p0, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 81
    return-object v0

    .line 84
    .end local v2    # "ceContext":Landroid/content/Context;
    :cond_3
    if-gez p0, :cond_4

    .line 85
    invoke-virtual {p1, p2, p3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    goto :goto_1

    .line 87
    :cond_4
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1, p3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 89
    :goto_1
    return-object v0
.end method

.method public static getString(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p0, "phoneId"    # I
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "prefName"    # Ljava/lang/String;
    .param p3, "key"    # Ljava/lang/String;
    .param p4, "defaultvalue"    # Ljava/lang/String;

    .line 128
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0, v0}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 129
    .local v0, "pref":Landroid/content/SharedPreferences;
    invoke-interface {v0, p3, p4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 130
    .local v1, "prefValue":Ljava/lang/String;
    return-object v1
.end method

.method public static getStringArray(ILandroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)Ljava/util/Map;
    .locals 6
    .param p0, "phoneId"    # I
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "preferenceName"    # Ljava/lang/String;
    .param p3, "keys"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 172
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 173
    .local v0, "values":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v1, v1}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 174
    .local v2, "pref":Landroid/content/SharedPreferences;
    array-length v3, p3

    :goto_0
    if-ge v1, v3, :cond_0

    aget-object v4, p3, v1

    .line 175
    .local v4, "key":Ljava/lang/String;
    const-string v5, ""

    invoke-interface {v2, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 174
    .end local v4    # "key":Ljava/lang/String;
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 177
    :cond_0
    return-object v0
.end method

.method public static getStringSet(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;
    .locals 2
    .param p0, "phoneId"    # I
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "prefName"    # Ljava/lang/String;
    .param p3, "key"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 134
    .local p4, "defaultvalue":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0, v0}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 135
    .local v0, "pref":Landroid/content/SharedPreferences;
    invoke-interface {v0, p3, p4}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    .line 136
    .local v1, "prefValue":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    return-object v1
.end method

.method private static initMigrationList()V
    .locals 6

    .line 273
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->mMigrationsharedpreftolist:Ljava/util/Map;

    .line 274
    sget-object v0, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->migrationlist:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 275
    .local v3, "prefName":Ljava/lang/String;
    sget-object v4, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->mMigrationsharedpreftolist:Ljava/util/Map;

    const-string v5, "imsconfig"

    invoke-interface {v4, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 274
    .end local v3    # "prefName":Ljava/lang/String;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 277
    :cond_0
    return-void
.end method

.method public static migrateSharedpref(Landroid/content/Context;)Z
    .locals 15
    .param p0, "context"    # Landroid/content/Context;

    .line 229
    invoke-static {}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->initMigrationList()V

    .line 230
    sget-object v0, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->mMigrationsharedpreftolist:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 231
    return v1

    .line 234
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->migrationlist:[Ljava/lang/String;

    array-length v2, v0

    move v3, v1

    :goto_0
    const/4 v4, -0x1

    if-ge v3, v2, :cond_6

    aget-object v5, v0, v3

    .line 235
    .local v5, "prefName":Ljava/lang/String;
    invoke-static {v4, p0, v5, v1, v1}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v6

    .line 237
    .local v6, "oldSp":Landroid/content/SharedPreferences;
    sget-object v7, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->mMigrationsharedpreftolist:Ljava/util/Map;

    .line 238
    invoke-interface {v7, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 237
    invoke-static {v4, p0, v7, v1, v1}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v4

    .line 239
    .local v4, "nwSp":Landroid/content/SharedPreferences;
    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    .line 241
    .local v7, "editor":Landroid/content/SharedPreferences$Editor;
    sget-object v8, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "migrationSharedpref : "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 243
    invoke-interface {v6}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v8

    .line 244
    .local v8, "old":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;*>;"
    invoke-interface {v8}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_1
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_5

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/Map$Entry;

    .line 245
    .local v10, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;*>;"
    invoke-interface {v10}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v11

    .line 246
    .local v11, "obj":Ljava/lang/Object;
    instance-of v12, v11, Ljava/lang/Integer;

    if-eqz v12, :cond_1

    .line 247
    invoke-interface {v10}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    move-object v13, v11

    check-cast v13, Ljava/lang/Integer;

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v13

    invoke-interface {v7, v12, v13}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :goto_2

    .line 248
    :cond_1
    instance-of v12, v11, Ljava/lang/Boolean;

    if-eqz v12, :cond_2

    .line 249
    invoke-interface {v10}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    move-object v13, v11

    check-cast v13, Ljava/lang/Boolean;

    invoke-virtual {v13}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v13

    invoke-interface {v7, v12, v13}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    goto :goto_2

    .line 250
    :cond_2
    instance-of v12, v11, Ljava/lang/String;

    if-eqz v12, :cond_3

    .line 251
    invoke-interface {v10}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    move-object v13, v11

    check-cast v13, Ljava/lang/String;

    invoke-interface {v7, v12, v13}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_2

    .line 252
    :cond_3
    instance-of v12, v11, Ljava/lang/Long;

    if-eqz v12, :cond_4

    .line 253
    invoke-interface {v10}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    move-object v13, v11

    check-cast v13, Ljava/lang/Long;

    invoke-virtual {v13}, Ljava/lang/Long;->longValue()J

    move-result-wide v13

    invoke-interface {v7, v12, v13, v14}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 255
    .end local v10    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;*>;"
    .end local v11    # "obj":Ljava/lang/Object;
    :cond_4
    :goto_2
    goto :goto_1

    .line 256
    :cond_5
    invoke-interface {v7}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 258
    invoke-interface {v6}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v9

    .line 259
    .local v9, "oldEditor":Landroid/content/SharedPreferences$Editor;
    invoke-interface {v9}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v10

    invoke-interface {v10}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 260
    invoke-virtual {p0, v5}, Landroid/content/Context;->deleteSharedPreferences(Ljava/lang/String;)Z

    .line 234
    .end local v4    # "nwSp":Landroid/content/SharedPreferences;
    .end local v5    # "prefName":Ljava/lang/String;
    .end local v6    # "oldSp":Landroid/content/SharedPreferences;
    .end local v7    # "editor":Landroid/content/SharedPreferences$Editor;
    .end local v8    # "old":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;*>;"
    .end local v9    # "oldEditor":Landroid/content/SharedPreferences$Editor;
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    .line 263
    :cond_6
    const-string/jumbo v0, "pref"

    invoke-static {v4, p0, v0, v1, v1}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 265
    .local v1, "deleteSp":Landroid/content/SharedPreferences;
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    .line 266
    .local v2, "deleteEditor":Landroid/content/SharedPreferences$Editor;
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 267
    invoke-virtual {p0, v0}, Landroid/content/Context;->deleteSharedPreferences(Ljava/lang/String;)Z

    .line 269
    const/4 v0, 0x1

    return v0
.end method

.method public static migrateToCeStorage(Landroid/content/Context;)Z
    .locals 13
    .param p0, "context"    # Landroid/content/Context;

    .line 191
    sget-object v0, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->LOG_TAG:Ljava/lang/String;

    const-string v1, "migrate shared preferences to CE storage"

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 193
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 194
    sget-object v1, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->LOG_TAG:Ljava/lang/String;

    const-string v2, "context is null "

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 195
    return v0

    .line 198
    :cond_0
    nop

    .line 199
    const-string/jumbo v1, "phone"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/TelephonyManager;

    .line 200
    .local v1, "telephonyManager":Landroid/telephony/TelephonyManager;
    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getPhoneCount()I

    move-result v2

    .line 201
    .local v2, "phoneCount":I
    invoke-virtual {p0}, Landroid/content/Context;->createCredentialProtectedStorageContext()Landroid/content/Context;

    move-result-object v3

    .line 202
    .local v3, "ceContext":Landroid/content/Context;
    sget-object v4, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->migrationlistforCe:[Ljava/lang/String;

    array-length v5, v4

    move v6, v0

    :goto_0
    if-ge v6, v5, :cond_7

    aget-object v7, v4, v6

    .line 203
    .local v7, "prefName":Ljava/lang/String;
    sget-object v8, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->saveWithPhoneIdList:[Ljava/lang/String;

    invoke-static {v8, v7}, Lcom/sec/internal/ims/config/ImsUtil;->contains([Ljava/lang/String;Ljava/lang/String;)Z

    move-result v8

    const-string v9, "Failed delete shared preferences on DE."

    const-string v10, "Failed to maigrate shared preferences."

    if-eqz v8, :cond_4

    .line 204
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_1
    if-ge v8, v2, :cond_3

    .line 205
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "_"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v3, p0, v11}, Landroid/content/Context;->moveSharedPreferencesFrom(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_1

    .line 206
    sget-object v4, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->LOG_TAG:Ljava/lang/String;

    invoke-static {v4, v10}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 207
    return v0

    .line 209
    :cond_1
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {p0, v11}, Landroid/content/Context;->deleteSharedPreferences(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_2

    .line 210
    sget-object v4, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->LOG_TAG:Ljava/lang/String;

    invoke-static {v4, v9}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 211
    return v0

    .line 204
    :cond_2
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .end local v8    # "i":I
    :cond_3
    goto :goto_2

    .line 215
    :cond_4
    invoke-virtual {v3, p0, v7}, Landroid/content/Context;->moveSharedPreferencesFrom(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_5

    .line 216
    sget-object v4, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->LOG_TAG:Ljava/lang/String;

    invoke-static {v4, v10}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 217
    return v0

    .line 219
    :cond_5
    invoke-virtual {p0, v7}, Landroid/content/Context;->deleteSharedPreferences(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_6

    .line 220
    sget-object v4, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->LOG_TAG:Ljava/lang/String;

    invoke-static {v4, v9}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 221
    return v0

    .line 202
    .end local v7    # "prefName":Ljava/lang/String;
    :cond_6
    :goto_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 225
    :cond_7
    const/4 v0, 0x1

    return v0
.end method

.method public static put(ILandroid/content/Context;Ljava/lang/String;Landroid/content/ContentValues;)V
    .locals 6
    .param p0, "phoneId"    # I
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "preferenceName"    # Ljava/lang/String;
    .param p3, "values"    # Landroid/content/ContentValues;

    .line 181
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0, v0}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 182
    .local v0, "pref":Landroid/content/SharedPreferences;
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 183
    .local v1, "editor":Landroid/content/SharedPreferences$Editor;
    invoke-virtual {p3}, Landroid/content/ContentValues;->keySet()Ljava/util/Set;

    move-result-object v2

    .line 184
    .local v2, "keys":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 185
    .local v4, "key":Ljava/lang/String;
    invoke-virtual {p3, v4}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v4, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 186
    .end local v4    # "key":Ljava/lang/String;
    goto :goto_0

    .line 187
    :cond_0
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 188
    return-void
.end method

.method public static remove(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p0, "phoneId"    # I
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "prefName"    # Ljava/lang/String;
    .param p3, "key"    # Ljava/lang/String;

    .line 158
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0, v0}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 159
    .local v0, "pref":Landroid/content/SharedPreferences;
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 160
    .local v1, "editor":Landroid/content/SharedPreferences$Editor;
    invoke-interface {v1, p3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 161
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 162
    return-void
.end method

.method public static save(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 2
    .param p0, "phoneId"    # I
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "prefName"    # Ljava/lang/String;
    .param p3, "key"    # Ljava/lang/String;
    .param p4, "value"    # I

    .line 107
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0, v0}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 108
    .local v0, "pref":Landroid/content/SharedPreferences;
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 109
    .local v1, "editor":Landroid/content/SharedPreferences$Editor;
    invoke-interface {v1, p3, p4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 110
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 111
    return-void
.end method

.method public static save(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)V
    .locals 2
    .param p0, "phoneId"    # I
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "prefName"    # Ljava/lang/String;
    .param p3, "key"    # Ljava/lang/String;
    .param p4, "value"    # J

    .line 114
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0, v0}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 115
    .local v0, "pref":Landroid/content/SharedPreferences;
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 116
    .local v1, "editor":Landroid/content/SharedPreferences$Editor;
    invoke-interface {v1, p3, p4, p5}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 117
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 118
    return-void
.end method

.method public static save(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p0, "phoneId"    # I
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "prefName"    # Ljava/lang/String;
    .param p3, "key"    # Ljava/lang/String;
    .param p4, "value"    # Ljava/lang/String;

    .line 93
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0, v0}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 94
    .local v0, "pref":Landroid/content/SharedPreferences;
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 95
    .local v1, "editor":Landroid/content/SharedPreferences$Editor;
    invoke-interface {v1, p3, p4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 96
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 97
    return-void
.end method

.method public static save(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)V
    .locals 2
    .param p0, "phoneId"    # I
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "prefName"    # Ljava/lang/String;
    .param p3, "key"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 121
    .local p4, "value":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0, v0}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 122
    .local v0, "pref":Landroid/content/SharedPreferences;
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 123
    .local v1, "editor":Landroid/content/SharedPreferences$Editor;
    invoke-interface {v1, p3, p4}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    .line 124
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 125
    return-void
.end method

.method public static save(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 2
    .param p0, "phoneId"    # I
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "prefName"    # Ljava/lang/String;
    .param p3, "key"    # Ljava/lang/String;
    .param p4, "value"    # Z

    .line 100
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0, v0}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 101
    .local v0, "pref":Landroid/content/SharedPreferences;
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 102
    .local v1, "editor":Landroid/content/SharedPreferences$Editor;
    invoke-interface {v1, p3, p4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 103
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 104
    return-void
.end method
