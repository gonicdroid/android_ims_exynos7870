.class public Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;
.super Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;
.source "GlobalSettingsRepoBase.java"


# instance fields
.field private final LOG_TAG:Ljava/lang/String;

.field protected mCscChanged:Z

.field protected mVersionUpdated:Z


# direct methods
.method private static synthetic $closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    .locals 1
    .param p0, "x0"    # Ljava/lang/Throwable;
    .param p1, "x1"    # Ljava/lang/AutoCloseable;

    .line 236
    if-eqz p0, :cond_0

    :try_start_0
    invoke-interface {p1}, Ljava/lang/AutoCloseable;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Ljava/lang/AutoCloseable;->close()V

    :goto_0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "phoneId"    # I

    .line 68
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;-><init>()V

    .line 63
    const-class v0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    .line 65
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mCscChanged:Z

    .line 66
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mVersionUpdated:Z

    .line 69
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    .line 70
    iput p2, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    .line 71
    new-instance v0, Lcom/sec/internal/ims/util/SimpleEventLog;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    const/16 v2, 0x12c

    invoke-direct {v0, p1, v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;-><init>(Landroid/content/Context;Ljava/lang/String;I)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    .line 72
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/settings/ImsAutoUpdate;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mAutoUpdate:Lcom/sec/internal/ims/settings/ImsAutoUpdate;

    .line 73
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mMobilityUpdate:Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;

    .line 74
    return-void
.end method

.method private readSettings(Ljava/lang/String;[Ljava/lang/String;)Ljava/util/Map;
    .locals 10
    .param p1, "spname"    # Ljava/lang/String;
    .param p2, "projection"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 132
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 134
    .local v0, "cv":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    iget v1, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    const/4 v3, 0x0

    invoke-static {v1, v2, p1, v3, v3}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 137
    .local v1, "sp":Landroid/content/SharedPreferences;
    if-eqz p2, :cond_1

    .line 138
    array-length v2, p2

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_2

    aget-object v5, p2, v4

    .line 139
    .local v5, "key":Ljava/lang/String;
    invoke-interface {v1, v5}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v6

    const/4 v7, 0x0

    if-nez v6, :cond_0

    .line 141
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " No matched key : "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v6, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 142
    invoke-interface {v0, v5, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 145
    :cond_0
    :try_start_0
    invoke-interface {v1, v5, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    .line 153
    goto :goto_1

    .line 146
    :catch_0
    move-exception v6

    .line 148
    .local v6, "exception":Ljava/lang/ClassCastException;
    :try_start_1
    invoke-interface {v1, v5, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v0, v5, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/ClassCastException; {:try_start_1 .. :try_end_1} :catch_1

    .line 152
    nop

    .line 138
    .end local v5    # "key":Ljava/lang/String;
    .end local v6    # "exception":Ljava/lang/ClassCastException;
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 149
    .restart local v5    # "key":Ljava/lang/String;
    .restart local v6    # "exception":Ljava/lang/ClassCastException;
    :catch_1
    move-exception v2

    .line 150
    .local v2, "e":Ljava/lang/ClassCastException;
    invoke-virtual {v2}, Ljava/lang/ClassCastException;->printStackTrace()V

    .line 151
    new-instance v3, Ljava/lang/IllegalArgumentException;

    const-string v4, "Boolean type is not supported in globalSettings"

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 156
    .end local v2    # "e":Ljava/lang/ClassCastException;
    .end local v5    # "key":Ljava/lang/String;
    .end local v6    # "exception":Ljava/lang/ClassCastException;
    :cond_1
    invoke-interface {v1}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 158
    :cond_2
    return-object v0
.end method


# virtual methods
.method public dump(Lcom/sec/internal/ims/util/IndentingPrintWriter;)V
    .locals 6
    .param p1, "pw"    # Lcom/sec/internal/ims/util/IndentingPrintWriter;

    .line 1093
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/SimpleEventLog;->dump(Lcom/sec/internal/ims/util/IndentingPrintWriter;)V

    .line 1095
    iget v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    const-string v3, "globalsettings"

    invoke-static {v0, v1, v3, v2, v2}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 1098
    .local v0, "sp":Landroid/content/SharedPreferences;
    if-eqz v0, :cond_1

    const-string v1, "loaded"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1099
    invoke-interface {v0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v1

    .line 1101
    .local v1, "settings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;*>;"
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/IndentingPrintWriter;->increaseIndent()V

    .line 1102
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\nLast values of GlobalSettings<"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ">:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/sec/internal/ims/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 1103
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/IndentingPrintWriter;->increaseIndent()V

    .line 1104
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 1105
    .local v3, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;*>;"
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " = ["

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, "]"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Lcom/sec/internal/ims/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 1106
    .end local v3    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;*>;"
    goto :goto_0

    .line 1107
    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/IndentingPrintWriter;->decreaseIndent()V

    .line 1108
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/IndentingPrintWriter;->decreaseIndent()V

    .line 1110
    .end local v1    # "settings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;*>;"
    :cond_1
    return-void
.end method

.method public getGlobalGcEnabled()Z
    .locals 5

    .line 1030
    iget v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    const-string v2, "globalsettings"

    const-string v3, "globalgcenabled"

    const/4 v4, 0x0

    invoke-static {v0, v1, v2, v3, v4}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getBoolean(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public getIpmeSpKeyName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p1, "simMno"    # Ljava/lang/String;

    .line 535
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ipme_status_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getIpmeStatus(Ljava/lang/String;)I
    .locals 6
    .param p1, "simMno"    # Ljava/lang/String;

    .line 526
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->getIpmeSpKeyName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 527
    .local v0, "spKey":Ljava/lang/String;
    iget v1, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    const-string v3, "imsswitch"

    const/4 v4, -0x1

    invoke-static {v1, v2, v3, v0, v4}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getInt(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    .line 529
    .local v1, "spVal":I
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getIpmeStatus: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " = ["

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 531
    return v1
.end method

.method protected getPrevGcEnabled()Z
    .locals 4

    .line 859
    iget v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    const-string v3, "imsswitch"

    invoke-static {v0, v1, v3, v2, v2}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 861
    .local v0, "sp":Landroid/content/SharedPreferences;
    const-string/jumbo v1, "prevGcEnabled"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    .line 862
    .local v1, "prevGcEnabled":Z
    return v1
.end method

.method protected getPreviousCscImsSettingType(Landroid/content/SharedPreferences;)I
    .locals 2
    .param p1, "sp"    # Landroid/content/SharedPreferences;

    .line 999
    const-string v0, "cscimssettingtype"

    const/4 v1, -0x1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method protected getPreviousGcfMode(Landroid/content/SharedPreferences;)Z
    .locals 2
    .param p1, "sp"    # Landroid/content/SharedPreferences;

    .line 1003
    const-string v0, "gcfmode"

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method protected getPreviousHasSim(Landroid/content/SharedPreferences;)Z
    .locals 2
    .param p1, "sp"    # Landroid/content/SharedPreferences;

    .line 995
    const-string v0, "hassim"

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method protected getPreviousImsi(Landroid/content/SharedPreferences;)Ljava/lang/String;
    .locals 2
    .param p1, "sp"    # Landroid/content/SharedPreferences;

    .line 1019
    const-string v0, "imsi"

    const-string v1, ""

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPreviousMno()Ljava/lang/String;
    .locals 5

    .line 1024
    iget v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    const-string v2, "globalsettings"

    const-string v3, "mnoname"

    const-string v4, ""

    invoke-static {v0, v1, v2, v3, v4}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getString(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected getPreviousMno(Landroid/content/SharedPreferences;)Ljava/lang/String;
    .locals 2
    .param p1, "sp"    # Landroid/content/SharedPreferences;

    .line 1007
    const-string v0, "mnoname"

    const-string v1, ""

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected getPreviousMvno(Landroid/content/SharedPreferences;)Ljava/lang/String;
    .locals 2
    .param p1, "sp"    # Landroid/content/SharedPreferences;

    .line 1011
    const-string v0, "mvnoname"

    const-string v1, ""

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected getPreviousNwCode(Landroid/content/SharedPreferences;)Ljava/lang/String;
    .locals 2
    .param p1, "sp"    # Landroid/content/SharedPreferences;

    .line 991
    iget v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-static {v0}, Lcom/sec/internal/ims/util/OmcCode;->getNWCode(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "nwcode"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected getPreviousNwName(Landroid/content/SharedPreferences;)Ljava/lang/String;
    .locals 2
    .param p1, "sp"    # Landroid/content/SharedPreferences;

    .line 1015
    const-string v0, "NetworkName"

    const-string v1, ""

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public isLoaded()Z
    .locals 5

    .line 324
    iget v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    const-string v2, "globalsettings"

    const-string v3, "loaded"

    const/4 v4, 0x0

    invoke-static {v0, v1, v2, v3, v4}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getBoolean(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public isRcsUserSettingSpChanged()I
    .locals 12

    .line 548
    iget v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    const-string v3, "imsswitch"

    invoke-static {v0, v1, v3, v2, v2}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 551
    .local v0, "sp":Landroid/content/SharedPreferences;
    invoke-interface {v0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v1

    .line 552
    .local v1, "values":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;*>;"
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 553
    .local v4, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;*>;"
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    const-string/jumbo v6, "rcs_user_setting"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 554
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    const-string v5, "Exist rcs_user_setting means it\'s already migrated."

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 555
    return v2

    .line 557
    .end local v4    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;*>;"
    :cond_0
    goto :goto_0

    .line 559
    :cond_1
    const/4 v3, 0x0

    .line 561
    .local v3, "ret":I
    const-string/jumbo v4, "userinputrcs"

    invoke-interface {v0, v4}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v4

    const-string/jumbo v5, "simSlot<"

    if-eqz v4, :cond_2

    .line 562
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "> Migrate rcs_user_setting by userinputrcs"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 563
    const/4 v3, 0x1

    goto/16 :goto_3

    .line 565
    :cond_2
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mMnoinfo:Landroid/content/ContentValues;

    const-string v6, "imsi"

    invoke-virtual {v4, v6}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 566
    .local v4, "imsi":Ljava/lang/String;
    const/4 v6, 0x0

    if-eqz v4, :cond_3

    .line 567
    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "IMSI_"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const-string/jumbo v9, "regi_from_app"

    invoke-static {v7, v9, v8}, Lcom/sec/internal/ims/config/ImsUtil;->getSharedPref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    goto :goto_1

    :cond_3
    move-object v7, v6

    .line 568
    .local v7, "sp1":Ljava/lang/String;
    :goto_1
    iget v8, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    iget-object v9, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    const-string/jumbo v10, "user_config"

    const-string v11, "REGIFROMAPP"

    invoke-static {v8, v9, v10, v11, v6}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getString(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 571
    .local v6, "sp2":Ljava/lang/String;
    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v10, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, "> isRcsUserSettingSpChanged, sp1:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, ", sp2:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 572
    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    invoke-static {v8}, Lcom/sec/internal/ims/util/Mno;->fromSim(Landroid/content/Context;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v8

    invoke-virtual {v8}, Lcom/sec/internal/ims/util/Mno;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p0, v8}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->getIpmeStatus(Ljava/lang/String;)I

    move-result v8

    if-nez v8, :cond_6

    .line 573
    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    iget v9, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    const-string v10, "defaultmsgappinuse"

    invoke-static {v8, v10, v9}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v8

    const/4 v9, 0x1

    if-ne v8, v9, :cond_4

    move v2, v9

    .line 575
    .local v2, "isDefaultMsgApp":Z
    :cond_4
    if-nez v2, :cond_5

    .line 576
    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v10, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, "> Migrate rcs_user_setting by ipme : DEFAULTMSGAPPINUSE is false. Force to enable"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 578
    const/4 v3, 0x4

    goto :goto_2

    .line 580
    :cond_5
    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v10, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, "> Migrate rcs_user_setting by ipme : Turned off by user"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 582
    const/4 v3, 0x2

    goto :goto_2

    .line 584
    .end local v2    # "isDefaultMsgApp":Z
    :cond_6
    if-eqz v7, :cond_7

    const-string v2, "1"

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8

    :cond_7
    if-eqz v6, :cond_9

    .line 585
    :cond_8
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v9, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, "> Migrate rcs_user_setting by regi_from_app SP"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 587
    const/4 v3, 0x3

    goto :goto_3

    .line 584
    :cond_9
    :goto_2
    nop

    .line 591
    .end local v4    # "imsi":Ljava/lang/String;
    .end local v6    # "sp2":Ljava/lang/String;
    .end local v7    # "sp1":Ljava/lang/String;
    :goto_3
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "> isRcsUserSettingSpChanged, ret="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 592
    return v3
.end method

.method protected isVersionUpdated()Z
    .locals 7

    .line 1035
    const-string v0, ""

    const-string/jumbo v1, "ro.build.PDA"

    invoke-static {v1, v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1036
    .local v1, "pdaVer":Ljava/lang/String;
    const-string/jumbo v2, "ril.official_cscver"

    invoke-static {v2, v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1037
    .local v2, "cscVer":Ljava/lang/String;
    iget v3, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    const-string v5, "globalsettings"

    const-string v6, "buildinfo"

    invoke-static {v3, v4, v5, v6, v0}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getString(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1040
    .local v0, "prevVer":Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1042
    .local v3, "currVer":Ljava/lang/String;
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 1043
    const/4 v4, 0x1

    return v4

    .line 1045
    :cond_0
    const/4 v4, 0x0

    return v4
.end method

.method public load()V
    .locals 8

    .line 197
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 199
    :try_start_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->isLoaded()Z

    move-result v1

    if-nez v1, :cond_1

    .line 200
    const/4 v1, 0x0

    .line 201
    .local v1, "hassim":Z
    iget v2, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-static {v2}, Lcom/sec/internal/ims/util/OmcCode;->getNWCode(I)Ljava/lang/String;

    move-result-object v2

    .line 202
    .local v2, "omcnwCode":Ljava/lang/String;
    invoke-static {v2}, Lcom/sec/internal/ims/util/Mno;->fromSalesCode(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v3

    .line 203
    .local v3, "mno":Lcom/sec/internal/ims/util/Mno;
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "load: initial with OMCNW_CODE("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ") Mno="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 204
    invoke-virtual {v3}, Lcom/sec/internal/ims/util/Mno;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 203
    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 205
    const-string v4, "Softphone"

    invoke-static {}, Lcom/sec/internal/ims/util/os/ImsCscFeature;->getInstance()Lcom/sec/internal/ims/util/os/ImsCscFeature;

    move-result-object v5

    iget v6, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    const-string v7, "CscFeature_IMS_ConfigMdmnType"

    invoke-virtual {v5, v6, v7}, Lcom/sec/internal/ims/util/os/ImsCscFeature;->getString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 207
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    const-string v5, "load: Softphone"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 208
    const/4 v1, 0x1

    .line 210
    :cond_0
    invoke-virtual {v3}, Lcom/sec/internal/ims/util/Mno;->getName()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    new-instance v6, Landroid/content/ContentValues;

    invoke-direct {v6}, Landroid/content/ContentValues;-><init>()V

    invoke-virtual {p0, v1, v4, v5, v6}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->loadGlobalSettingsFromJson(ZLjava/lang/String;ILandroid/content/ContentValues;)V

    .line 213
    .end local v1    # "hassim":Z
    .end local v2    # "omcnwCode":Ljava/lang/String;
    .end local v3    # "mno":Lcom/sec/internal/ims/util/Mno;
    :cond_1
    monitor-exit v0

    .line 214
    return-void

    .line 213
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public loadBySmk()V
    .locals 12

    .line 299
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 300
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mMnoinfo:Landroid/content/ContentValues;

    if-eqz v1, :cond_3

    .line 301
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mMnoinfo:Landroid/content/ContentValues;

    const-string v2, "hassim"

    invoke-virtual {v1, v2}, Landroid/content/ContentValues;->getAsBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v1

    .line 302
    .local v1, "hasSIM":Ljava/lang/Boolean;
    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 303
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    move-object v1, v3

    .line 305
    :cond_0
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mMnoinfo:Landroid/content/ContentValues;

    const-string v4, "globalgcenabled"

    invoke-virtual {v3, v4}, Landroid/content/ContentValues;->getAsBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v3

    .line 306
    .local v3, "isGlobalGcEnabled":Ljava/lang/Boolean;
    if-nez v3, :cond_1

    .line 307
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    move-object v3, v4

    .line 309
    :cond_1
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mMnoinfo:Landroid/content/ContentValues;

    const-string v5, "mnoname"

    invoke-virtual {v4, v5}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 310
    .local v8, "newMnoname":Ljava/lang/String;
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mMnoinfo:Landroid/content/ContentValues;

    const-string v5, "mvnoname"

    invoke-virtual {v4, v5}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 311
    .local v9, "newMvnoname":Ljava/lang/String;
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mMnoinfo:Landroid/content/ContentValues;

    const-string v5, "CscImsSettings"

    invoke-virtual {v4, v5}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    .line 312
    .local v4, "cscImsSettings":Ljava/lang/Integer;
    if-nez v4, :cond_2

    .line 313
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object v4, v2

    .line 316
    :cond_2
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    .line 317
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v10

    iget-object v11, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mMnoinfo:Landroid/content/ContentValues;

    .line 316
    move-object v6, p0

    invoke-virtual/range {v6 .. v11}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->loadGlobalSettingsFromJson(ZLjava/lang/String;Ljava/lang/String;ILandroid/content/ContentValues;)V

    .line 318
    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->loadGlobalGcSettings(Z)V

    .line 320
    .end local v1    # "hasSIM":Ljava/lang/Boolean;
    .end local v3    # "isGlobalGcEnabled":Ljava/lang/Boolean;
    .end local v4    # "cscImsSettings":Ljava/lang/Integer;
    .end local v8    # "newMnoname":Ljava/lang/String;
    .end local v9    # "newMvnoname":Ljava/lang/String;
    :cond_3
    monitor-exit v0

    .line 321
    return-void

    .line 320
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method protected loadGlobalGcSettings(Z)V
    .locals 17
    .param p1, "isGlobalGcEnabled"    # Z

    .line 218
    move-object/from16 v1, p0

    move/from16 v2, p1

    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    iget v3, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "loadGlobalGcSettings isGlobalGcEnabled="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 220
    iget v0, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    iget-object v3, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    const/4 v4, 0x0

    const-string v5, "globalgcsettings"

    invoke-static {v0, v3, v5, v4, v4}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v3

    .line 222
    .local v3, "sp":Landroid/content/SharedPreferences;
    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    .line 223
    .local v4, "editor":Landroid/content/SharedPreferences$Editor;
    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    .line 225
    if-eqz v2, :cond_c

    .line 227
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    iget v5, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    const-string v6, " getResources : globalsettings.json"

    invoke-static {v0, v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 231
    :try_start_0
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/high16 v5, 0x7f050000

    invoke-virtual {v0, v5}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v5, v0

    .line 232
    .local v5, "inputStream":Ljava/io/InputStream;
    :try_start_1
    new-instance v0, Lcom/google/gson/stream/JsonReader;

    new-instance v6, Ljava/io/BufferedReader;

    new-instance v7, Ljava/io/InputStreamReader;

    invoke-direct {v7, v5}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v6, v7}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    invoke-direct {v0, v6}, Lcom/google/gson/stream/JsonReader;-><init>(Ljava/io/Reader;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    move-object v6, v0

    .line 231
    .local v6, "reader":Lcom/google/gson/stream/JsonReader;
    nop

    .line 233
    :try_start_2
    new-instance v0, Lcom/google/gson/JsonParser;

    invoke-direct {v0}, Lcom/google/gson/JsonParser;-><init>()V

    .line 234
    .local v0, "parser":Lcom/google/gson/JsonParser;
    invoke-virtual {v0, v6}, Lcom/google/gson/JsonParser;->parse(Lcom/google/gson/stream/JsonReader;)Lcom/google/gson/JsonElement;

    move-result-object v7

    .line 235
    .local v7, "element":Lcom/google/gson/JsonElement;
    invoke-virtual {v6}, Lcom/google/gson/stream/JsonReader;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 236
    const/4 v8, 0x0

    :try_start_3
    invoke-static {v8, v6}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .end local v6    # "reader":Lcom/google/gson/stream/JsonReader;
    if-eqz v5, :cond_0

    :try_start_4
    invoke-static {v8, v5}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    .line 239
    .end local v5    # "inputStream":Ljava/io/InputStream;
    :cond_0
    nop

    .line 241
    invoke-virtual {v7}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v5

    .line 242
    .local v5, "object":Lcom/google/gson/JsonObject;
    const-string v6, "globalsetting"

    invoke-virtual {v5, v6}, Lcom/google/gson/JsonObject;->getAsJsonArray(Ljava/lang/String;)Lcom/google/gson/JsonArray;

    move-result-object v6

    .line 243
    .local v6, "globalSettingsArray":Lcom/google/gson/JsonArray;
    invoke-static {v6}, Lcom/sec/internal/ims/config/ImsUtil;->isValidJsonElement(Lcom/google/gson/JsonElement;)Z

    move-result v8

    if-nez v8, :cond_1

    .line 244
    iget-object v8, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    iget v9, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    const-string v10, "load: parse failed."

    invoke-static {v8, v9, v10}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 245
    return-void

    .line 248
    :cond_1
    sget-object v8, Lcom/google/gson/JsonNull;->INSTANCE:Lcom/google/gson/JsonNull;

    .line 249
    .local v8, "gcElement":Lcom/google/gson/JsonElement;
    invoke-virtual {v6}, Lcom/google/gson/JsonArray;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_0
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_3

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/google/gson/JsonElement;

    .line 250
    .local v10, "elem":Lcom/google/gson/JsonElement;
    invoke-virtual {v10}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v11

    .line 251
    .local v11, "obj":Lcom/google/gson/JsonObject;
    invoke-virtual {v10}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v12

    const-string v13, "mnoname"

    invoke-virtual {v12, v13}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v12

    invoke-virtual {v12}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v12

    .line 252
    .local v12, "name":Ljava/lang/String;
    const-string v13, "GoogleGC_ALL"

    invoke-virtual {v12, v13}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_2

    .line 254
    move-object v8, v11

    .line 255
    iget-object v9, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    iget v13, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    const-string v14, "loadGlobalGcSettings GoogleGC_ALL found"

    invoke-static {v9, v13, v14}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 256
    goto :goto_1

    .line 258
    .end local v10    # "elem":Lcom/google/gson/JsonElement;
    .end local v11    # "obj":Lcom/google/gson/JsonObject;
    .end local v12    # "name":Ljava/lang/String;
    :cond_2
    goto :goto_0

    .line 260
    :cond_3
    :goto_1
    invoke-virtual {v8}, Lcom/google/gson/JsonElement;->isJsonNull()Z

    move-result v9

    if-eqz v9, :cond_4

    .line 261
    iget-object v9, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    iget v10, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    const-string v11, "loadGlobalGcSettings GoogleGC_ALL is not exist"

    invoke-static {v9, v10, v11}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 262
    return-void

    .line 265
    :cond_4
    iget-object v9, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mAutoUpdate:Lcom/sec/internal/ims/settings/ImsAutoUpdate;

    if-eqz v9, :cond_5

    .line 266
    iget-object v9, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mAutoUpdate:Lcom/sec/internal/ims/settings/ImsAutoUpdate;

    invoke-virtual {v9, v8}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->getUpdatedGlobalSetting(Lcom/google/gson/JsonElement;)Lcom/google/gson/JsonElement;

    move-result-object v8

    .line 269
    :cond_5
    invoke-virtual {v8}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v9

    .line 271
    .local v9, "gcObject":Lcom/google/gson/JsonObject;
    invoke-virtual {v9}, Lcom/google/gson/JsonObject;->entrySet()Ljava/util/Set;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_2
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_a

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/Map$Entry;

    .line 272
    .local v11, "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Lcom/google/gson/JsonElement;>;"
    invoke-interface {v11}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    .line 273
    .local v12, "key":Ljava/lang/String;
    invoke-interface {v11}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/google/gson/JsonElement;

    .line 275
    .local v13, "value":Lcom/google/gson/JsonElement;
    iget-object v14, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v16, v0

    .end local v0    # "parser":Lcom/google/gson/JsonParser;
    .local v16, "parser":Lcom/google/gson/JsonParser;
    const-string/jumbo v0, "save : "

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "="

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 276
    if-eqz v13, :cond_9

    .line 277
    invoke-virtual {v13}, Lcom/google/gson/JsonElement;->isJsonArray()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 278
    invoke-virtual {v13}, Lcom/google/gson/JsonElement;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v4, v12, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_3

    .line 280
    :cond_6
    invoke-virtual {v13}, Lcom/google/gson/JsonElement;->getAsJsonPrimitive()Lcom/google/gson/JsonPrimitive;

    move-result-object v0

    .line 281
    .local v0, "primitive":Lcom/google/gson/JsonPrimitive;
    invoke-virtual {v0}, Lcom/google/gson/JsonPrimitive;->isBoolean()Z

    move-result v14

    if-eqz v14, :cond_8

    .line 282
    invoke-virtual {v0}, Lcom/google/gson/JsonPrimitive;->getAsBoolean()Z

    move-result v14

    if-eqz v14, :cond_7

    .line 283
    const-string v14, "1"

    invoke-interface {v4, v12, v14}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_3

    .line 285
    :cond_7
    const-string v14, "0"

    invoke-interface {v4, v12, v14}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_3

    .line 288
    :cond_8
    invoke-virtual {v13}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v14

    invoke-interface {v4, v12, v14}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 292
    .end local v0    # "primitive":Lcom/google/gson/JsonPrimitive;
    .end local v11    # "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Lcom/google/gson/JsonElement;>;"
    .end local v12    # "key":Ljava/lang/String;
    .end local v13    # "value":Lcom/google/gson/JsonElement;
    :cond_9
    :goto_3
    move-object/from16 v0, v16

    goto :goto_2

    .line 271
    .end local v16    # "parser":Lcom/google/gson/JsonParser;
    .local v0, "parser":Lcom/google/gson/JsonParser;
    :cond_a
    move-object/from16 v16, v0

    .end local v0    # "parser":Lcom/google/gson/JsonParser;
    .restart local v16    # "parser":Lcom/google/gson/JsonParser;
    goto :goto_4

    .line 231
    .end local v7    # "element":Lcom/google/gson/JsonElement;
    .end local v8    # "gcElement":Lcom/google/gson/JsonElement;
    .end local v9    # "gcObject":Lcom/google/gson/JsonObject;
    .end local v16    # "parser":Lcom/google/gson/JsonParser;
    .local v5, "inputStream":Ljava/io/InputStream;
    .local v6, "reader":Lcom/google/gson/stream/JsonReader;
    :catchall_0
    move-exception v0

    move-object v7, v0

    .end local v3    # "sp":Landroid/content/SharedPreferences;
    .end local v4    # "editor":Landroid/content/SharedPreferences$Editor;
    .end local v5    # "inputStream":Ljava/io/InputStream;
    .end local v6    # "reader":Lcom/google/gson/stream/JsonReader;
    .end local p0    # "this":Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;
    .end local p1    # "isGlobalGcEnabled":Z
    :try_start_5
    throw v7
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 236
    .restart local v3    # "sp":Landroid/content/SharedPreferences;
    .restart local v4    # "editor":Landroid/content/SharedPreferences$Editor;
    .restart local v5    # "inputStream":Ljava/io/InputStream;
    .restart local v6    # "reader":Lcom/google/gson/stream/JsonReader;
    .restart local p0    # "this":Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;
    .restart local p1    # "isGlobalGcEnabled":Z
    :catchall_1
    move-exception v0

    move-object v8, v0

    :try_start_6
    invoke-static {v7, v6}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v3    # "sp":Landroid/content/SharedPreferences;
    .end local v4    # "editor":Landroid/content/SharedPreferences$Editor;
    .end local v5    # "inputStream":Ljava/io/InputStream;
    .end local p0    # "this":Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;
    .end local p1    # "isGlobalGcEnabled":Z
    throw v8
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 231
    .end local v6    # "reader":Lcom/google/gson/stream/JsonReader;
    .restart local v3    # "sp":Landroid/content/SharedPreferences;
    .restart local v4    # "editor":Landroid/content/SharedPreferences$Editor;
    .restart local v5    # "inputStream":Ljava/io/InputStream;
    .restart local p0    # "this":Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;
    .restart local p1    # "isGlobalGcEnabled":Z
    :catchall_2
    move-exception v0

    move-object v6, v0

    .end local v3    # "sp":Landroid/content/SharedPreferences;
    .end local v4    # "editor":Landroid/content/SharedPreferences$Editor;
    .end local v5    # "inputStream":Ljava/io/InputStream;
    .end local p0    # "this":Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;
    .end local p1    # "isGlobalGcEnabled":Z
    :try_start_7
    throw v6
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 236
    .restart local v3    # "sp":Landroid/content/SharedPreferences;
    .restart local v4    # "editor":Landroid/content/SharedPreferences$Editor;
    .restart local v5    # "inputStream":Ljava/io/InputStream;
    .restart local p0    # "this":Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;
    .restart local p1    # "isGlobalGcEnabled":Z
    :catchall_3
    move-exception v0

    move-object v7, v0

    if-eqz v5, :cond_b

    :try_start_8
    invoke-static {v6, v5}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v3    # "sp":Landroid/content/SharedPreferences;
    .end local v4    # "editor":Landroid/content/SharedPreferences$Editor;
    .end local p0    # "this":Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;
    .end local p1    # "isGlobalGcEnabled":Z
    :cond_b
    throw v7
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_0

    .end local v5    # "inputStream":Ljava/io/InputStream;
    .restart local v3    # "sp":Landroid/content/SharedPreferences;
    .restart local v4    # "editor":Landroid/content/SharedPreferences$Editor;
    .restart local p0    # "this":Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;
    .restart local p1    # "isGlobalGcEnabled":Z
    :catch_0
    move-exception v0

    .line 237
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 238
    return-void

    .line 294
    .end local v0    # "e":Ljava/io/IOException;
    :cond_c
    :goto_4
    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 295
    return-void
.end method

.method public loadGlobalSettingsFromJson(ZLjava/lang/String;ILandroid/content/ContentValues;)V
    .locals 6
    .param p1, "hasSIM"    # Z
    .param p2, "mnoname"    # Ljava/lang/String;
    .param p3, "cscImsSettings"    # I
    .param p4, "mnoinfo"    # Landroid/content/ContentValues;

    .line 330
    const-string v3, ""

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move v4, p3

    move-object v5, p4

    invoke-virtual/range {v0 .. v5}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->loadGlobalSettingsFromJson(ZLjava/lang/String;Ljava/lang/String;ILandroid/content/ContentValues;)V

    .line 331
    return-void
.end method

.method protected loadGlobalSettingsFromJson(ZLjava/lang/String;Ljava/lang/String;ILandroid/content/ContentValues;)V
    .locals 26
    .param p1, "hasSIM"    # Z
    .param p2, "mnoname"    # Ljava/lang/String;
    .param p3, "mvnoname"    # Ljava/lang/String;
    .param p4, "cscImsSettings"    # I
    .param p5, "mnoinfo"    # Landroid/content/ContentValues;

    .line 335
    move-object/from16 v1, p0

    move/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move/from16 v5, p4

    move-object/from16 v6, p5

    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    iget v7, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "loadGlobalSettings: mnoname="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ",  mvnoname="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v7, v8}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 337
    if-eqz v3, :cond_12

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_b

    .line 341
    :cond_0
    invoke-static/range {p2 .. p2}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v7

    .line 343
    .local v7, "mno":Lcom/sec/internal/ims/util/Mno;
    const/4 v0, 0x3

    if-ne v5, v0, :cond_1

    .line 344
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mMobilityUpdate:Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;

    invoke-virtual {v0}, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->loadMobilityGlobalSettings()Z

    .line 349
    :cond_1
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    iget v8, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    const-string v9, " getResources : globalsettings.json"

    invoke-static {v0, v8, v9}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 350
    const/4 v8, 0x0

    .line 356
    .local v8, "inputStream":Ljava/io/InputStream;
    :try_start_0
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/high16 v9, 0x7f050000

    invoke-virtual {v0, v9}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-object v8, v0

    .line 357
    :try_start_1
    new-instance v0, Lcom/google/gson/JsonParser;

    invoke-direct {v0}, Lcom/google/gson/JsonParser;-><init>()V

    move-object v9, v0

    .line 358
    .local v9, "parser":Lcom/google/gson/JsonParser;
    new-instance v0, Lcom/google/gson/stream/JsonReader;

    new-instance v10, Ljava/io/BufferedReader;

    new-instance v11, Ljava/io/InputStreamReader;

    invoke-direct {v11, v8}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v10, v11}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    invoke-direct {v0, v10}, Lcom/google/gson/stream/JsonReader;-><init>(Ljava/io/Reader;)V

    move-object v10, v0

    .line 359
    .local v10, "reader":Lcom/google/gson/stream/JsonReader;
    invoke-virtual {v9, v10}, Lcom/google/gson/JsonParser;->parse(Lcom/google/gson/stream/JsonReader;)Lcom/google/gson/JsonElement;

    move-result-object v0

    move-object v11, v0

    .line 360
    .local v11, "element":Lcom/google/gson/JsonElement;
    invoke-virtual {v10}, Lcom/google/gson/stream/JsonReader;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 365
    if-eqz v8, :cond_2

    .line 367
    :try_start_2
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 370
    :goto_0
    goto :goto_1

    .line 368
    :catch_0
    move-exception v0

    move-object v12, v0

    move-object v0, v12

    .line 369
    .local v0, "e1":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .end local v0    # "e1":Ljava/io/IOException;
    goto :goto_0

    .line 374
    :cond_2
    :goto_1
    invoke-virtual {v11}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v0

    .line 376
    .local v0, "object":Lcom/google/gson/JsonObject;
    const-string v12, "defaultsetting"

    invoke-virtual {v0, v12}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v12

    .line 377
    .local v12, "defaultElement":Lcom/google/gson/JsonElement;
    invoke-virtual {v12}, Lcom/google/gson/JsonElement;->isJsonNull()Z

    move-result v13

    if-eqz v13, :cond_3

    .line 378
    iget-object v13, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    iget v14, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    const-string v15, "load: No default setting."

    invoke-static {v13, v14, v15}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 379
    return-void

    .line 382
    :cond_3
    const-string v13, "nohitsetting"

    invoke-virtual {v0, v13}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v13

    .line 383
    .local v13, "nohitElement":Lcom/google/gson/JsonElement;
    iget-object v14, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mAutoUpdate:Lcom/sec/internal/ims/settings/ImsAutoUpdate;

    if-eqz v14, :cond_4

    .line 384
    iget-object v14, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mAutoUpdate:Lcom/sec/internal/ims/settings/ImsAutoUpdate;

    invoke-virtual {v14, v13}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->applyNohitSettingUpdate(Lcom/google/gson/JsonElement;)Lcom/google/gson/JsonElement;

    move-result-object v13

    .line 385
    iget-object v14, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mAutoUpdate:Lcom/sec/internal/ims/settings/ImsAutoUpdate;

    invoke-virtual {v14, v12}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->applyDefaultSettingUpdate(Lcom/google/gson/JsonElement;)Lcom/google/gson/JsonElement;

    move-result-object v12

    .line 388
    :cond_4
    sget-object v14, Lcom/google/gson/JsonNull;->INSTANCE:Lcom/google/gson/JsonNull;

    .line 389
    .local v14, "matchElement":Lcom/google/gson/JsonElement;
    sget-object v15, Lcom/sec/internal/ims/util/Mno;->DEFAULT:Lcom/sec/internal/ims/util/Mno;

    move-object/from16 v16, v8

    .end local v8    # "inputStream":Ljava/io/InputStream;
    .local v16, "inputStream":Ljava/io/InputStream;
    const-string v8, "mnoname"

    if-eq v7, v15, :cond_c

    .line 390
    const-string v15, "globalsetting"

    invoke-virtual {v0, v15}, Lcom/google/gson/JsonObject;->getAsJsonArray(Ljava/lang/String;)Lcom/google/gson/JsonArray;

    move-result-object v15

    .line 391
    .local v15, "globalSettingsArray":Lcom/google/gson/JsonArray;
    invoke-static {v15}, Lcom/sec/internal/ims/config/ImsUtil;->isValidJsonElement(Lcom/google/gson/JsonElement;)Z

    move-result v17

    if-nez v17, :cond_5

    .line 392
    iget-object v8, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    move-object/from16 v17, v0

    .end local v0    # "object":Lcom/google/gson/JsonObject;
    .local v17, "object":Lcom/google/gson/JsonObject;
    iget v0, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    move-object/from16 v18, v9

    .end local v9    # "parser":Lcom/google/gson/JsonParser;
    .local v18, "parser":Lcom/google/gson/JsonParser;
    const-string v9, "load: parse failed."

    invoke-static {v8, v0, v9}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 393
    return-void

    .line 396
    .end local v17    # "object":Lcom/google/gson/JsonObject;
    .end local v18    # "parser":Lcom/google/gson/JsonParser;
    .restart local v0    # "object":Lcom/google/gson/JsonObject;
    .restart local v9    # "parser":Lcom/google/gson/JsonParser;
    :cond_5
    move-object/from16 v17, v0

    move-object/from16 v18, v9

    .end local v0    # "object":Lcom/google/gson/JsonObject;
    .end local v9    # "parser":Lcom/google/gson/JsonParser;
    .restart local v17    # "object":Lcom/google/gson/JsonObject;
    .restart local v18    # "parser":Lcom/google/gson/JsonParser;
    invoke-virtual {v15}, Lcom/google/gson/JsonArray;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/google/gson/JsonElement;

    .line 397
    .local v9, "elem":Lcom/google/gson/JsonElement;
    invoke-virtual {v9}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v19

    .line 398
    .local v19, "obj":Lcom/google/gson/JsonObject;
    move-object/from16 v20, v0

    invoke-virtual {v9}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v0

    invoke-virtual {v0, v8}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v0

    .line 399
    .local v0, "name":Ljava/lang/String;
    invoke-static/range {p3 .. p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v21

    move-object/from16 v22, v9

    .end local v9    # "elem":Lcom/google/gson/JsonElement;
    .local v22, "elem":Lcom/google/gson/JsonElement;
    const-string v9, " found"

    if-nez v21, :cond_7

    .line 400
    move-object/from16 v21, v10

    .end local v10    # "reader":Lcom/google/gson/stream/JsonReader;
    .local v21, "reader":Lcom/google/gson/stream/JsonReader;
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v23, v11

    .end local v11    # "element":Lcom/google/gson/JsonElement;
    .local v23, "element":Lcom/google/gson/JsonElement;
    sget-char v11, Lcom/sec/internal/ims/util/Mno;->MVNO_DELIMITER:C

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 401
    .local v10, "fullMnoName":Ljava/lang/String;
    invoke-virtual {v0, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_6

    .line 403
    move-object/from16 v14, v19

    .line 404
    iget-object v11, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    iget v4, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    move-object/from16 v24, v10

    .end local v10    # "fullMnoName":Ljava/lang/String;
    .local v24, "fullMnoName":Ljava/lang/String;
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v20, v14

    .end local v14    # "matchElement":Lcom/google/gson/JsonElement;
    .local v20, "matchElement":Lcom/google/gson/JsonElement;
    const-string v14, "loadGlobalSettings - mvnoname on json:"

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v11, v4, v9}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 405
    move-object/from16 v14, v20

    goto :goto_4

    .line 406
    .end local v20    # "matchElement":Lcom/google/gson/JsonElement;
    .end local v24    # "fullMnoName":Ljava/lang/String;
    .restart local v10    # "fullMnoName":Ljava/lang/String;
    .restart local v14    # "matchElement":Lcom/google/gson/JsonElement;
    :cond_6
    move-object/from16 v24, v10

    .end local v10    # "fullMnoName":Ljava/lang/String;
    .restart local v24    # "fullMnoName":Ljava/lang/String;
    invoke-virtual {v0, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_8

    .line 408
    move-object/from16 v14, v19

    .line 409
    iget-object v4, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    iget v10, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v25, v14

    .end local v14    # "matchElement":Lcom/google/gson/JsonElement;
    .local v25, "matchElement":Lcom/google/gson/JsonElement;
    const-string v14, "loadGlobalSettings - primary mnoname on json:"

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v4, v10, v9}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    move-object/from16 v14, v25

    goto :goto_3

    .line 412
    .end local v21    # "reader":Lcom/google/gson/stream/JsonReader;
    .end local v23    # "element":Lcom/google/gson/JsonElement;
    .end local v24    # "fullMnoName":Ljava/lang/String;
    .end local v25    # "matchElement":Lcom/google/gson/JsonElement;
    .local v10, "reader":Lcom/google/gson/stream/JsonReader;
    .restart local v11    # "element":Lcom/google/gson/JsonElement;
    .restart local v14    # "matchElement":Lcom/google/gson/JsonElement;
    :cond_7
    move-object/from16 v21, v10

    move-object/from16 v23, v11

    .end local v10    # "reader":Lcom/google/gson/stream/JsonReader;
    .end local v11    # "element":Lcom/google/gson/JsonElement;
    .restart local v21    # "reader":Lcom/google/gson/stream/JsonReader;
    .restart local v23    # "element":Lcom/google/gson/JsonElement;
    invoke-virtual {v0, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_8

    .line 414
    move-object/from16 v14, v19

    .line 415
    iget-object v4, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    iget v10, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v20, v14

    .end local v14    # "matchElement":Lcom/google/gson/JsonElement;
    .restart local v20    # "matchElement":Lcom/google/gson/JsonElement;
    const-string v14, "loadGlobalSettings - mnoname on json:"

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v4, v10, v9}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 416
    move-object/from16 v14, v20

    goto :goto_4

    .line 412
    .end local v20    # "matchElement":Lcom/google/gson/JsonElement;
    .restart local v14    # "matchElement":Lcom/google/gson/JsonElement;
    :cond_8
    :goto_3
    nop

    .line 418
    .end local v0    # "name":Ljava/lang/String;
    .end local v19    # "obj":Lcom/google/gson/JsonObject;
    .end local v22    # "elem":Lcom/google/gson/JsonElement;
    move-object/from16 v4, p3

    move-object/from16 v0, v20

    move-object/from16 v10, v21

    move-object/from16 v11, v23

    goto/16 :goto_2

    .line 396
    .end local v21    # "reader":Lcom/google/gson/stream/JsonReader;
    .end local v23    # "element":Lcom/google/gson/JsonElement;
    .restart local v10    # "reader":Lcom/google/gson/stream/JsonReader;
    .restart local v11    # "element":Lcom/google/gson/JsonElement;
    :cond_9
    move-object/from16 v21, v10

    move-object/from16 v23, v11

    .line 420
    .end local v10    # "reader":Lcom/google/gson/stream/JsonReader;
    .end local v11    # "element":Lcom/google/gson/JsonElement;
    .restart local v21    # "reader":Lcom/google/gson/stream/JsonReader;
    .restart local v23    # "element":Lcom/google/gson/JsonElement;
    :goto_4
    invoke-virtual {v14}, Lcom/google/gson/JsonElement;->isJsonNull()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 422
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    iget v4, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    const-string v9, "load: No matched setting load default setting"

    invoke-static {v0, v4, v9}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 423
    move-object v14, v13

    goto :goto_5

    .line 425
    :cond_a
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mAutoUpdate:Lcom/sec/internal/ims/settings/ImsAutoUpdate;

    if-eqz v0, :cond_b

    .line 426
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mAutoUpdate:Lcom/sec/internal/ims/settings/ImsAutoUpdate;

    invoke-virtual {v0, v14}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->getUpdatedGlobalSetting(Lcom/google/gson/JsonElement;)Lcom/google/gson/JsonElement;

    move-result-object v14

    .line 430
    :cond_b
    :goto_5
    invoke-static {v12, v14}, Lcom/sec/internal/ims/config/ImsUtil;->merge(Lcom/google/gson/JsonElement;Lcom/google/gson/JsonElement;)Lcom/google/gson/JsonElement;

    move-result-object v0

    .line 431
    .end local v14    # "matchElement":Lcom/google/gson/JsonElement;
    .end local v15    # "globalSettingsArray":Lcom/google/gson/JsonArray;
    .local v0, "matchElement":Lcom/google/gson/JsonElement;
    goto :goto_6

    .line 433
    .end local v17    # "object":Lcom/google/gson/JsonObject;
    .end local v18    # "parser":Lcom/google/gson/JsonParser;
    .end local v21    # "reader":Lcom/google/gson/stream/JsonReader;
    .end local v23    # "element":Lcom/google/gson/JsonElement;
    .local v0, "object":Lcom/google/gson/JsonObject;
    .local v9, "parser":Lcom/google/gson/JsonParser;
    .restart local v10    # "reader":Lcom/google/gson/stream/JsonReader;
    .restart local v11    # "element":Lcom/google/gson/JsonElement;
    .restart local v14    # "matchElement":Lcom/google/gson/JsonElement;
    :cond_c
    move-object/from16 v17, v0

    move-object/from16 v18, v9

    move-object/from16 v21, v10

    move-object/from16 v23, v11

    .end local v0    # "object":Lcom/google/gson/JsonObject;
    .end local v9    # "parser":Lcom/google/gson/JsonParser;
    .end local v10    # "reader":Lcom/google/gson/stream/JsonReader;
    .end local v11    # "element":Lcom/google/gson/JsonElement;
    .restart local v17    # "object":Lcom/google/gson/JsonObject;
    .restart local v18    # "parser":Lcom/google/gson/JsonParser;
    .restart local v21    # "reader":Lcom/google/gson/stream/JsonReader;
    .restart local v23    # "element":Lcom/google/gson/JsonElement;
    invoke-static {v12, v13}, Lcom/sec/internal/ims/config/ImsUtil;->merge(Lcom/google/gson/JsonElement;Lcom/google/gson/JsonElement;)Lcom/google/gson/JsonElement;

    move-result-object v0

    .line 435
    .end local v14    # "matchElement":Lcom/google/gson/JsonElement;
    .local v0, "matchElement":Lcom/google/gson/JsonElement;
    :goto_6
    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v4

    .line 438
    .local v4, "matchObject":Lcom/google/gson/JsonObject;
    if-eqz v2, :cond_d

    if-eqz v5, :cond_d

    .line 439
    invoke-virtual {v1, v7, v6, v4}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->overwriteCscImsSettings(Lcom/sec/internal/ims/util/Mno;Landroid/content/ContentValues;Lcom/google/gson/JsonObject;)V

    .line 443
    :cond_d
    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->save(Lcom/google/gson/JsonObject;)V

    .line 446
    sget-object v9, Lcom/sec/internal/ims/util/Mno;->DEFAULT:Lcom/sec/internal/ims/util/Mno;

    if-eq v7, v9, :cond_e

    if-eqz v2, :cond_e

    .line 447
    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->setInitialSettings(Lcom/google/gson/JsonObject;)V

    .line 450
    :cond_e
    iget v9, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    iget-object v10, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    const/4 v11, 0x0

    const-string v14, "globalsettings"

    invoke-static {v9, v10, v14, v11, v11}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v9

    .line 452
    .local v9, "sp":Landroid/content/SharedPreferences;
    invoke-interface {v9}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v10

    .line 453
    .local v10, "editor":Landroid/content/SharedPreferences$Editor;
    const/4 v11, 0x1

    const-string v14, "loaded"

    invoke-interface {v10, v14, v11}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 454
    iget v11, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-static {v11}, Lcom/sec/internal/ims/util/OmcCode;->getNWCode(I)Ljava/lang/String;

    move-result-object v11

    const-string v14, "nwcode"

    invoke-interface {v10, v14, v11}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 455
    invoke-interface {v10, v8, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 456
    const-string v8, "cscimssettingtype"

    invoke-interface {v10, v8, v5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 457
    const-string v8, "hassim"

    invoke-interface {v10, v8, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 459
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getGcfPref()Ljava/lang/Boolean;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    const-string v11, "gcfmode"

    invoke-interface {v10, v11, v8}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 460
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->saveBuildInfo()Ljava/lang/String;

    move-result-object v8

    const-string v11, "buildinfo"

    invoke-interface {v10, v11, v8}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 461
    const-string v8, "imsi"

    invoke-virtual {v6, v8}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 462
    .local v11, "imsi":Ljava/lang/String;
    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v14

    if-nez v14, :cond_f

    .line 463
    invoke-interface {v10, v8, v11}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 465
    :cond_f
    invoke-interface {v10}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 466
    return-void

    .line 365
    .end local v0    # "matchElement":Lcom/google/gson/JsonElement;
    .end local v4    # "matchObject":Lcom/google/gson/JsonObject;
    .end local v9    # "sp":Landroid/content/SharedPreferences;
    .end local v10    # "editor":Landroid/content/SharedPreferences$Editor;
    .end local v11    # "imsi":Ljava/lang/String;
    .end local v12    # "defaultElement":Lcom/google/gson/JsonElement;
    .end local v13    # "nohitElement":Lcom/google/gson/JsonElement;
    .end local v16    # "inputStream":Ljava/io/InputStream;
    .end local v17    # "object":Lcom/google/gson/JsonObject;
    .end local v18    # "parser":Lcom/google/gson/JsonParser;
    .end local v21    # "reader":Lcom/google/gson/stream/JsonReader;
    .end local v23    # "element":Lcom/google/gson/JsonElement;
    .restart local v8    # "inputStream":Ljava/io/InputStream;
    :catchall_0
    move-exception v0

    move-object/from16 v16, v8

    move-object v4, v0

    .end local v8    # "inputStream":Ljava/io/InputStream;
    .restart local v16    # "inputStream":Ljava/io/InputStream;
    goto :goto_9

    .line 361
    .end local v16    # "inputStream":Ljava/io/InputStream;
    .restart local v8    # "inputStream":Ljava/io/InputStream;
    :catch_1
    move-exception v0

    move-object/from16 v16, v8

    .end local v8    # "inputStream":Ljava/io/InputStream;
    .restart local v16    # "inputStream":Ljava/io/InputStream;
    goto :goto_7

    .line 365
    .end local v16    # "inputStream":Ljava/io/InputStream;
    .restart local v8    # "inputStream":Ljava/io/InputStream;
    :catchall_1
    move-exception v0

    move-object v4, v0

    move-object/from16 v16, v8

    goto :goto_9

    .line 361
    :catch_2
    move-exception v0

    :goto_7
    move-object v4, v0

    .line 362
    .local v4, "e":Ljava/io/IOException;
    :try_start_3
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 365
    if-eqz v8, :cond_10

    .line 367
    :try_start_4
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_3

    .line 370
    goto :goto_8

    .line 368
    :catch_3
    move-exception v0

    move-object v9, v0

    move-object v0, v9

    .line 369
    .local v0, "e1":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 363
    .end local v0    # "e1":Ljava/io/IOException;
    :cond_10
    :goto_8
    return-void

    .line 365
    .end local v4    # "e":Ljava/io/IOException;
    .end local v8    # "inputStream":Ljava/io/InputStream;
    .restart local v16    # "inputStream":Ljava/io/InputStream;
    :goto_9
    if-eqz v16, :cond_11

    .line 367
    :try_start_5
    invoke-virtual/range {v16 .. v16}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_4

    .line 370
    goto :goto_a

    .line 368
    :catch_4
    move-exception v0

    move-object v8, v0

    move-object v0, v8

    .line 369
    .restart local v0    # "e1":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 370
    .end local v0    # "e1":Ljava/io/IOException;
    :cond_11
    :goto_a
    throw v4

    .line 338
    .end local v7    # "mno":Lcom/sec/internal/ims/util/Mno;
    .end local v16    # "inputStream":Ljava/io/InputStream;
    :cond_12
    :goto_b
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    iget v4, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    const-string v7, "load: globalSettings is not identified."

    invoke-static {v0, v4, v7}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 339
    return-void
.end method

.method protected logMnoInfo(Landroid/content/ContentValues;)V
    .locals 4
    .param p1, "mnoinfo"    # Landroid/content/ContentValues;

    .line 624
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0, p1}, Landroid/content/ContentValues;-><init>(Landroid/content/ContentValues;)V

    .line 626
    .local v0, "cv":Landroid/content/ContentValues;
    const-string v1, "imsi"

    invoke-virtual {v0, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 627
    invoke-virtual {v0, v1}, Landroid/content/ContentValues;->remove(Ljava/lang/String;)V

    .line 629
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "simSlot["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "] updateMno: mnoInfo:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 630
    return-void
.end method

.method public migrationRcsUserSetting(I)V
    .locals 7
    .param p1, "reason"    # I

    .line 596
    const/4 v0, 0x1

    .line 598
    .local v0, "enableRcsByUser":Z
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne p1, v2, :cond_0

    .line 599
    iget v3, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    const-string v5, "imsswitch"

    invoke-static {v3, v4, v5, v1, v1}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v3

    .line 601
    .local v3, "oldSp":Landroid/content/SharedPreferences;
    const-string/jumbo v4, "userinputrcs"

    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 602
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "migrationRcsUserSetting- oldinputrcs: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 605
    .end local v3    # "oldSp":Landroid/content/SharedPreferences;
    goto :goto_0

    :cond_0
    const/4 v3, 0x2

    if-ne p1, v3, :cond_1

    .line 607
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    const-string v4, "migrationRcsUserSetting- turn off by ipme"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 608
    const/4 v0, 0x0

    goto :goto_0

    .line 609
    :cond_1
    const/4 v3, 0x3

    if-ne p1, v3, :cond_2

    .line 612
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    const-string v4, "migrationRcsUserSetting- turn on by regi_from_app"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 613
    :cond_2
    const/4 v3, 0x4

    if-ne p1, v3, :cond_3

    .line 616
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    const-string v4, "migrationRcsUserSetting- force to turn on."

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 619
    :cond_3
    :goto_0
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_4

    .line 620
    move v1, v2

    goto :goto_1

    :cond_4
    nop

    :goto_1
    iget v2, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    .line 619
    invoke-static {v3, v1, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->setRcsUserSetting(Landroid/content/Context;II)V

    .line 621
    return-void
.end method

.method protected overwriteCscImsSettings(Lcom/sec/internal/ims/util/Mno;Landroid/content/ContentValues;Lcom/google/gson/JsonObject;)V
    .locals 10
    .param p1, "mno"    # Lcom/sec/internal/ims/util/Mno;
    .param p2, "mnoinfo"    # Landroid/content/ContentValues;
    .param p3, "target"    # Lcom/google/gson/JsonObject;

    .line 471
    invoke-static {}, Lcom/sec/internal/ims/util/CscParser$CustomerSettingTable;->getGlobalSettingsMappingTable()Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 473
    .local v1, "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 474
    .local v2, "globalSettingId":Ljava/lang/String;
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {p2, v3}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 475
    .local v3, "cscValue":Ljava/lang/String;
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    const-string v5, "["

    const-string v6, "CSC field: "

    if-nez v4, :cond_1

    .line 476
    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/CscParser;->convertCscValues(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 477
    .local v4, "convertedVal":Ljava/lang/String;
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_0

    .line 478
    goto :goto_0

    .line 480
    :cond_0
    invoke-virtual {p3, v2, v4}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 481
    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    iget v8, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "] is overwritten onto globalsettings: "

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v8, v5}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 483
    const v5, 0x10020002

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget v7, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ",CSC:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ":"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 485
    .end local v4    # "convertedVal":Ljava/lang/String;
    goto :goto_1

    .line 486
    :cond_1
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    iget v7, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 487
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "] is empty"

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 486
    invoke-virtual {v4, v7, v5}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 489
    .end local v1    # "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v2    # "globalSettingId":Ljava/lang/String;
    .end local v3    # "cscValue":Ljava/lang/String;
    :goto_1
    goto/16 :goto_0

    .line 490
    :cond_2
    return-void
.end method

.method public query([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;
    .locals 7
    .param p1, "projection"    # [Ljava/lang/String;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "args"    # [Ljava/lang/String;

    .line 165
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->isLoaded()Z

    move-result v0

    if-nez v0, :cond_0

    .line 166
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "query: globalsettings not loaded. loading now."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 167
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->load()V

    .line 170
    :cond_0
    const-string v0, "globalsettings"

    invoke-direct {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->readSettings(Ljava/lang/String;[Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    .line 171
    .local v0, "fromGlobalSettings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1, v0}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 172
    .local v1, "cv":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->getGlobalGcEnabled()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 173
    const-string v2, "globalgcsettings"

    invoke-direct {p0, v2, p1}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->readSettings(Ljava/lang/String;[Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    .line 175
    .local v2, "fromGcSettings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 176
    .local v4, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Object;>;"
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_3

    .line 177
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    const-string v6, "block_regi_on_invalid_isim"

    invoke-static {v5, v6}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_2

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    const-string/jumbo v6, "voice_domain_pref_eutran"

    invoke-static {v5, v6}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_2

    .line 178
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    const-string/jumbo v6, "show_regi_info_in_sec_settings"

    invoke-static {v5, v6}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_1

    .line 182
    :cond_1
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v1, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 179
    :cond_2
    :goto_1
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v6, "query: Don\'t override block_regi_on_invalid_isim and voice_domain_pref_eutran value"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 180
    goto :goto_0

    .line 184
    .end local v4    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Object;>;"
    :cond_3
    :goto_2
    goto :goto_0

    .line 187
    .end local v2    # "fromGcSettings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    :cond_4
    new-instance v2, Landroid/database/MatrixCursor;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v3

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/String;

    invoke-interface {v3, v4}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    invoke-direct {v2, v3}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 188
    .local v2, "cursor":Landroid/database/MatrixCursor;
    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/database/MatrixCursor;->addRow(Ljava/lang/Iterable;)V

    .line 190
    return-object v2
.end method

.method protected readRcsDefaultEnabled()I
    .locals 5

    .line 1113
    iget v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    const-string v2, "globalsettings"

    const-string/jumbo v3, "rcs_default_enabled"

    const-string v4, "-1"

    invoke-static {v0, v1, v2, v3, v4}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getString(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public reset()V
    .locals 5

    .line 972
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 973
    :try_start_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->isLoaded()Z

    move-result v1

    if-nez v1, :cond_0

    .line 975
    monitor-exit v0

    return-void

    .line 977
    :cond_0
    iget v1, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    const-string v3, "globalsettings"

    const/4 v4, 0x0

    invoke-static {v1, v2, v3, v4, v4}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 979
    .local v1, "sp":Landroid/content/SharedPreferences;
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    .line 980
    .local v2, "editor":Landroid/content/SharedPreferences$Editor;
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    .line 981
    const-string v3, "loaded"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 982
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 983
    .end local v1    # "sp":Landroid/content/SharedPreferences;
    .end local v2    # "editor":Landroid/content/SharedPreferences$Editor;
    monitor-exit v0

    .line 984
    return-void

    .line 983
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method protected save(Landroid/content/ContentValues;)V
    .locals 7
    .param p1, "cv"    # Landroid/content/ContentValues;

    .line 116
    iget v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    const-string v3, "globalsettings"

    invoke-static {v0, v1, v3, v2, v2}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 118
    .local v0, "sp":Landroid/content/SharedPreferences;
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 119
    .local v1, "editor":Landroid/content/SharedPreferences$Editor;
    invoke-virtual {p1}, Landroid/content/ContentValues;->valueSet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 120
    .local v3, "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Object;>;"
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "   "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 121
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_0

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_1

    :cond_0
    const-string v6, "null"

    :goto_1
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 120
    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 123
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 124
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v4, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 126
    .end local v3    # "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Object;>;"
    :cond_1
    goto :goto_0

    .line 128
    :cond_2
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 129
    return-void
.end method

.method protected save(Lcom/google/gson/JsonObject;)V
    .locals 9
    .param p1, "valuesObj"    # Lcom/google/gson/JsonObject;

    .line 85
    iget v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    const-string v3, "globalsettings"

    invoke-static {v0, v1, v3, v2, v2}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 87
    .local v0, "sp":Landroid/content/SharedPreferences;
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 89
    .local v1, "editor":Landroid/content/SharedPreferences$Editor;
    invoke-virtual {p1}, Lcom/google/gson/JsonObject;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 90
    .local v3, "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Lcom/google/gson/JsonElement;>;"
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 91
    .local v4, "key":Ljava/lang/String;
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/google/gson/JsonElement;

    .line 93
    .local v5, "value":Lcom/google/gson/JsonElement;
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "save : "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v5, :cond_0

    invoke-virtual {v5}, Lcom/google/gson/JsonElement;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_1

    :cond_0
    const-string v8, "null"

    :goto_1
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 94
    if-eqz v5, :cond_4

    .line 95
    invoke-virtual {v5}, Lcom/google/gson/JsonElement;->isJsonArray()Z

    move-result v6

    if-eqz v6, :cond_1

    .line 96
    invoke-virtual {v5}, Lcom/google/gson/JsonElement;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v1, v4, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_2

    .line 98
    :cond_1
    invoke-virtual {v5}, Lcom/google/gson/JsonElement;->getAsJsonPrimitive()Lcom/google/gson/JsonPrimitive;

    move-result-object v6

    .line 99
    .local v6, "primitive":Lcom/google/gson/JsonPrimitive;
    invoke-virtual {v6}, Lcom/google/gson/JsonPrimitive;->isBoolean()Z

    move-result v7

    if-eqz v7, :cond_3

    .line 100
    invoke-virtual {v6}, Lcom/google/gson/JsonPrimitive;->getAsBoolean()Z

    move-result v7

    if-eqz v7, :cond_2

    .line 101
    const-string v7, "1"

    invoke-interface {v1, v4, v7}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_2

    .line 103
    :cond_2
    const-string v7, "0"

    invoke-interface {v1, v4, v7}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_2

    .line 106
    :cond_3
    invoke-virtual {v5}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v1, v4, v7}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 110
    .end local v3    # "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Lcom/google/gson/JsonElement;>;"
    .end local v4    # "key":Ljava/lang/String;
    .end local v5    # "value":Lcom/google/gson/JsonElement;
    .end local v6    # "primitive":Lcom/google/gson/JsonPrimitive;
    :cond_4
    :goto_2
    goto :goto_0

    .line 112
    :cond_5
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 113
    return-void
.end method

.method protected saveBuildInfo()Ljava/lang/String;
    .locals 4

    .line 1049
    const-string v0, ""

    const-string/jumbo v1, "ro.build.PDA"

    invoke-static {v1, v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1050
    .local v1, "pdaVer":Ljava/lang/String;
    const-string/jumbo v2, "ril.official_cscver"

    invoke-static {v2, v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1051
    .local v0, "cscVer":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1052
    .local v2, "currVer":Ljava/lang/String;
    return-object v2
.end method

.method protected setInitialSettings(Lcom/google/gson/JsonObject;)V
    .locals 10
    .param p1, "mergedGlobalSettings"    # Lcom/google/gson/JsonObject;

    .line 497
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    const/4 v2, -0x1

    invoke-static {v0, v2, v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->getVoiceCallType(Landroid/content/Context;II)I

    move-result v0

    const-string v1, ",INITIAL:"

    const/4 v3, 0x0

    const/4 v4, 0x1

    const-string v5, "] from global settings as initial"

    if-ne v0, v2, :cond_1

    .line 499
    nop

    .line 498
    const-string/jumbo v0, "volte_domestic_default_enabled"

    invoke-virtual {p1, v0}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v0

    .line 499
    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsBoolean()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 500
    move v0, v3

    goto :goto_0

    :cond_0
    move v0, v4

    .line 501
    .local v0, "voiceCallType":I
    :goto_0
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    iget v7, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-static {v6, v0, v7}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->setVoiceCallType(Landroid/content/Context;II)V

    .line 502
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    iget v7, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Set voicecall_type to ["

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 504
    const v6, 0x10020003

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget v8, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 507
    .end local v0    # "voiceCallType":I
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    iget v6, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-static {v0, v2, v6}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->getVideoCallType(Landroid/content/Context;II)I

    move-result v0

    if-ne v0, v2, :cond_3

    .line 508
    const-string/jumbo v0, "vt_default_enabled"

    invoke-virtual {p1, v0}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsBoolean()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 509
    goto :goto_1

    :cond_2
    move v3, v4

    :goto_1
    move v0, v3

    .line 510
    .local v0, "videoCallType":I
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    iget v4, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-static {v3, v0, v4}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->setVideoCallType(Landroid/content/Context;II)V

    .line 511
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    iget v4, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Set videocall_type to ["

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v4, v6}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 513
    const v3, 0x10020004

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget v6, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 516
    .end local v0    # "videoCallType":I
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-static {v0, v2, v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->getRcsUserSetting(Landroid/content/Context;II)I

    move-result v0

    if-ne v0, v2, :cond_4

    .line 517
    const-string/jumbo v0, "rcs_default_enabled"

    invoke-virtual {p1, v0}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsInt()I

    move-result v0

    .line 518
    .local v0, "rcsUserSetting":I
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-static {v1, v0, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->setRcsUserSetting(Landroid/content/Context;II)V

    .line 519
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Set rcs_user_setting to ["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 521
    const v1, 0x10020006

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget v3, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ",SET INITIAL RCS SETTING:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 523
    .end local v0    # "rcsUserSetting":I
    :cond_4
    return-void
.end method

.method protected setIsGcEnabledChange(Z)V
    .locals 4
    .param p1, "isGcEnabledChange"    # Z

    .line 866
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "setIsGcEnabledChange: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 867
    iget v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    const-string v3, "imsswitch"

    invoke-static {v0, v1, v3, v2, v2}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 869
    .local v0, "sp":Landroid/content/SharedPreferences;
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 870
    .local v1, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v2, "isGcEnabledChange"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 871
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 872
    return-void
.end method

.method protected setPrevGcEnabled(Z)V
    .locals 4
    .param p1, "isGcEnabled"    # Z

    .line 850
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "setPrevGcEnabled: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 851
    iget v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    const-string v3, "imsswitch"

    invoke-static {v0, v1, v3, v2, v2}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 853
    .local v0, "sp":Landroid/content/SharedPreferences;
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 854
    .local v1, "editor":Landroid/content/SharedPreferences$Editor;
    const-string/jumbo v2, "prevGcEnabled"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 855
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 856
    return-void
.end method

.method protected setSettingsFromSp(ZIZIZI)V
    .locals 4
    .param p1, "isNeedToSetVoice"    # Z
    .param p2, "spValueVoice"    # I
    .param p3, "isNeedToSetVideo"    # Z
    .param p4, "spValueVideo"    # I
    .param p5, "isNeedToSetRcs"    # Z
    .param p6, "spValueRcs"    # I

    .line 876
    const-string v0, ",SET:"

    if-eqz p1, :cond_0

    .line 877
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-static {v1, p2, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->setVoiceCallType(Landroid/content/Context;II)V

    .line 878
    const/high16 v1, 0x10020000

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget v3, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 881
    :cond_0
    if-eqz p3, :cond_1

    .line 882
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-static {v1, p4, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->setVideoCallType(Landroid/content/Context;II)V

    .line 883
    const v1, 0x10020001

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget v3, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 886
    :cond_1
    if-eqz p5, :cond_2

    .line 887
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-static {v0, p6, v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->setRcsUserSetting(Landroid/content/Context;II)V

    .line 888
    const v0, 0x10020005

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ",SET RCS DB:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 890
    :cond_2
    return-void
.end method

.method protected supportFeatureFromMnoInfo(Landroid/content/ContentValues;Ljava/lang/String;)Z
    .locals 9
    .param p1, "mnoinfo"    # Landroid/content/ContentValues;
    .param p2, "feature"    # Ljava/lang/String;

    .line 1057
    const-string v0, "CscImsSettings"

    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    .line 1059
    .local v0, "cscImsSettingType":Ljava/lang/Integer;
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 1060
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1063
    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v3, 0x1

    const-string v4, "]"

    const-string v5, "["

    if-nez v2, :cond_1

    .line 1064
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "supportFeatureFromMnoInfo - IMSCSCSETTINGS_NONE"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1065
    return v3

    .line 1068
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "supportFeatureFromMnoInfo - cscImsSettingType : "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1070
    const-string v2, "EnableIMS"

    invoke-static {p1, v2, v1}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v2

    .line 1072
    .local v2, "isEnableIms":Z
    const-string v6, "EnableVoLTE"

    invoke-static {p1, v6, v1}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v6

    .line 1074
    .local v6, "isEnableVoLTE":Z
    const-string v7, "EnableVideocall"

    invoke-static {p1, v7, v1}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v7

    .line 1077
    .local v7, "isEnableViLTE":Z
    if-nez v2, :cond_2

    .line 1078
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string/jumbo v4, "supportFeatureFromMnoInfo - isEnableIms (false) "

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1079
    return v1

    .line 1081
    :cond_2
    const-string v8, "mmtel"

    invoke-static {p2, v8}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_3

    if-nez v6, :cond_3

    .line 1082
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string/jumbo v4, "supportFeatureFromMnoInfo - isEnableVoLTE (false) "

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1083
    return v1

    .line 1085
    :cond_3
    const-string v8, "mmtel-video"

    invoke-static {p2, v8}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_4

    if-nez v7, :cond_4

    .line 1086
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string/jumbo v4, "supportFeatureFromMnoInfo - isEnableViLTE (false) "

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1087
    return v1

    .line 1089
    :cond_4
    return v3
.end method

.method public unregisterIntentReceiver()V
    .locals 0

    .line 988
    return-void
.end method

.method public update(Landroid/content/ContentValues;)V
    .locals 3
    .param p1, "values"    # Landroid/content/ContentValues;

    .line 77
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "update: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 79
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 80
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->save(Landroid/content/ContentValues;)V

    .line 81
    monitor-exit v0

    .line 82
    return-void

    .line 81
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public updateMno(Landroid/content/ContentValues;)Z
    .locals 41
    .param p1, "mnoinfo"    # Landroid/content/ContentValues;

    .line 640
    move-object/from16 v8, p0

    move-object/from16 v9, p1

    iget-object v1, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 642
    :try_start_0
    const-string v0, "hassim"

    invoke-virtual {v9, v0}, Landroid/content/ContentValues;->getAsBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    .line 643
    .local v0, "hasSIM":Ljava/lang/Boolean;
    const/4 v10, 0x0

    if-nez v0, :cond_0

    .line 644
    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    move-object v0, v2

    move-object v11, v0

    goto :goto_0

    .line 643
    :cond_0
    move-object v11, v0

    .line 646
    .end local v0    # "hasSIM":Ljava/lang/Boolean;
    .local v11, "hasSIM":Ljava/lang/Boolean;
    :goto_0
    const-string v0, "mnoname"

    invoke-virtual {v9, v0}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v12, v0

    .line 647
    .local v12, "newMnoname":Ljava/lang/String;
    const-string v0, "mvnoname"

    invoke-virtual {v9, v0}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v13, v0

    .line 648
    .local v13, "newMvnoname":Ljava/lang/String;
    const-string v0, "CscImsSettings"

    invoke-virtual {v9, v0}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    .line 649
    .local v0, "cscImsSettings":Ljava/lang/Integer;
    if-nez v0, :cond_1

    .line 650
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object v0, v2

    move-object v14, v0

    goto :goto_1

    .line 649
    :cond_1
    move-object v14, v0

    .line 652
    .end local v0    # "cscImsSettings":Ljava/lang/Integer;
    .local v14, "cscImsSettings":Ljava/lang/Integer;
    :goto_1
    const-string v0, "imsi"

    invoke-virtual {v9, v0}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v15, v0

    .line 653
    .local v15, "curImsi":Ljava/lang/String;
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 655
    iget-object v0, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "simSlot["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "] updateMno: hasSIM:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", cscImsSettings:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 656
    invoke-virtual/range {p0 .. p1}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->logMnoInfo(Landroid/content/ContentValues;)V

    .line 658
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->getPrevGcEnabled()Z

    move-result v7

    .line 659
    .local v7, "prevGcEnabled":Z
    const-string v0, "globalgcenabled"

    invoke-static {v9, v0, v10}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v6

    .line 660
    .local v6, "newGcEnabled":Z
    if-eq v7, v6, :cond_2

    const/4 v1, 0x1

    goto :goto_2

    :cond_2
    move v1, v10

    :goto_2
    move v5, v1

    .line 661
    .local v5, "isGcEnabledChange":Z
    invoke-virtual {v8, v5}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->setIsGcEnabledChange(Z)V

    .line 663
    if-eqz v5, :cond_3

    .line 664
    iget-object v1, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    iget v2, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "updateMno: prevGcEnabled: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, ", newGcEnabled: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 665
    const/4 v2, 0x0

    const/4 v3, -0x1

    const/4 v4, 0x0

    const/16 v16, -0x1

    const/16 v17, 0x1

    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->readRcsDefaultEnabled()I

    move-result v18

    move-object/from16 v1, p0

    move/from16 v19, v5

    .end local v5    # "isGcEnabledChange":Z
    .local v19, "isGcEnabledChange":Z
    move/from16 v5, v16

    move v10, v6

    .end local v6    # "newGcEnabled":Z
    .local v10, "newGcEnabled":Z
    move/from16 v6, v17

    move/from16 v17, v7

    .end local v7    # "prevGcEnabled":Z
    .local v17, "prevGcEnabled":Z
    move/from16 v7, v18

    invoke-virtual/range {v1 .. v7}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->setSettingsFromSp(ZIZIZI)V

    goto :goto_3

    .line 663
    .end local v10    # "newGcEnabled":Z
    .end local v17    # "prevGcEnabled":Z
    .end local v19    # "isGcEnabledChange":Z
    .restart local v5    # "isGcEnabledChange":Z
    .restart local v6    # "newGcEnabled":Z
    .restart local v7    # "prevGcEnabled":Z
    :cond_3
    move/from16 v19, v5

    move v10, v6

    move/from16 v17, v7

    .line 667
    .end local v5    # "isGcEnabledChange":Z
    .end local v6    # "newGcEnabled":Z
    .end local v7    # "prevGcEnabled":Z
    .restart local v10    # "newGcEnabled":Z
    .restart local v17    # "prevGcEnabled":Z
    .restart local v19    # "isGcEnabledChange":Z
    :goto_3
    invoke-virtual {v8, v10}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->setPrevGcEnabled(Z)V

    .line 669
    invoke-static {v12}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v7

    .line 671
    .local v7, "mno":Lcom/sec/internal/ims/util/Mno;
    iget v1, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    iget-object v2, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    const-string v3, "globalsettings"

    const/4 v4, 0x0

    invoke-static {v1, v2, v3, v4, v4}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v6

    .line 674
    .local v6, "sp":Landroid/content/SharedPreferences;
    invoke-virtual {v8, v6}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->getPreviousImsi(Landroid/content/SharedPreferences;)Ljava/lang/String;

    move-result-object v5

    .line 675
    .local v5, "prevImsi":Ljava/lang/String;
    iget-object v1, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    sget-object v2, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->RCS_USER_SETTING1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getName()Ljava/lang/String;

    move-result-object v2

    iget v3, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsUserSetting(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v4

    .line 676
    .local v4, "spValueRcs":I
    invoke-static {v15}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    invoke-static {v15, v5}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    const/4 v1, 0x1

    goto :goto_4

    :cond_4
    const/4 v1, 0x0

    :goto_4
    move/from16 v18, v1

    .line 677
    .local v18, "changeImsi":Z
    const/4 v3, -0x1

    if-eqz v18, :cond_5

    if-eq v4, v3, :cond_5

    .line 678
    iget-object v1, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "simSlot["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "] rcs_user_switch_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ": ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 679
    const/4 v2, 0x0

    const/4 v3, -0x1

    const/16 v21, 0x0

    const/16 v22, -0x1

    const/16 v23, 0x1

    move-object/from16 v1, p0

    const/4 v0, -0x1

    move/from16 v20, v4

    .end local v4    # "spValueRcs":I
    .local v20, "spValueRcs":I
    move/from16 v4, v21

    move-object/from16 v21, v5

    .end local v5    # "prevImsi":Ljava/lang/String;
    .local v21, "prevImsi":Ljava/lang/String;
    move/from16 v5, v22

    move-object/from16 v24, v6

    .end local v6    # "sp":Landroid/content/SharedPreferences;
    .local v24, "sp":Landroid/content/SharedPreferences;
    move/from16 v6, v23

    move-object/from16 v22, v7

    .end local v7    # "mno":Lcom/sec/internal/ims/util/Mno;
    .local v22, "mno":Lcom/sec/internal/ims/util/Mno;
    move/from16 v7, v20

    invoke-virtual/range {v1 .. v7}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->setSettingsFromSp(ZIZIZI)V

    goto :goto_5

    .line 677
    .end local v20    # "spValueRcs":I
    .end local v21    # "prevImsi":Ljava/lang/String;
    .end local v22    # "mno":Lcom/sec/internal/ims/util/Mno;
    .end local v24    # "sp":Landroid/content/SharedPreferences;
    .restart local v4    # "spValueRcs":I
    .restart local v5    # "prevImsi":Ljava/lang/String;
    .restart local v6    # "sp":Landroid/content/SharedPreferences;
    .restart local v7    # "mno":Lcom/sec/internal/ims/util/Mno;
    :cond_5
    move v0, v3

    move/from16 v20, v4

    move-object/from16 v21, v5

    move-object/from16 v24, v6

    move-object/from16 v22, v7

    .line 682
    .end local v4    # "spValueRcs":I
    .end local v5    # "prevImsi":Ljava/lang/String;
    .end local v6    # "sp":Landroid/content/SharedPreferences;
    .end local v7    # "mno":Lcom/sec/internal/ims/util/Mno;
    .restart local v20    # "spValueRcs":I
    .restart local v21    # "prevImsi":Ljava/lang/String;
    .restart local v22    # "mno":Lcom/sec/internal/ims/util/Mno;
    .restart local v24    # "sp":Landroid/content/SharedPreferences;
    :goto_5
    iput-object v9, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mMnoinfo:Landroid/content/ContentValues;

    .line 683
    iget-object v1, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    iget v2, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    const-string/jumbo v3, "rcs_default_enabled"

    invoke-static {v1, v2, v3, v0}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getInt(Landroid/content/Context;ILjava/lang/String;I)I

    move-result v7

    .line 684
    .local v7, "rcsDefaultEnabled":I
    invoke-virtual/range {p0 .. p1}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->updateRequires(Landroid/content/ContentValues;)Z

    move-result v1

    if-nez v1, :cond_7

    .line 685
    iget-object v1, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "simSlot["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "] updateMno: update not requires"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 686
    move/from16 v6, v20

    .end local v20    # "spValueRcs":I
    .local v6, "spValueRcs":I
    if-ne v6, v0, :cond_6

    .line 687
    iget-object v0, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "simSlot["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "] updateMno: Set rcs_user_switch from globalsettings:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 688
    const v0, 0x10020006

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "GLB:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 689
    iget-object v0, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    iget v1, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-static {v0, v7, v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->setRcsUserSetting(Landroid/content/Context;II)V

    .line 691
    :cond_6
    const/4 v0, 0x0

    return v0

    .line 694
    .end local v6    # "spValueRcs":I
    .restart local v20    # "spValueRcs":I
    :cond_7
    move/from16 v6, v20

    .end local v20    # "spValueRcs":I
    .restart local v6    # "spValueRcs":I
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->isRcsUserSettingSpChanged()I

    move-result v5

    .line 695
    .local v5, "rcsUserSettingChanged":I
    if-lez v5, :cond_8

    .line 696
    invoke-virtual {v8, v5}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->migrationRcsUserSetting(I)V

    .line 699
    :cond_8
    iget-object v1, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "simSlot["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "] updateMno: update requires"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 701
    iget-object v1, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    iget v2, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    const/4 v4, -0x2

    const-string/jumbo v3, "rcs_default_enabled"

    invoke-static {v1, v2, v3, v4}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getInt(Landroid/content/Context;ILjava/lang/String;I)I

    move-result v3

    .line 703
    .local v3, "prevRcsDefaultEnabled":I
    move-object/from16 v2, v24

    .end local v24    # "sp":Landroid/content/SharedPreferences;
    .local v2, "sp":Landroid/content/SharedPreferences;
    invoke-virtual {v8, v2}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->getPreviousMno(Landroid/content/SharedPreferences;)Ljava/lang/String;

    move-result-object v1

    .line 704
    .local v1, "prevMnoname":Ljava/lang/String;
    const-string v4, "globalgcenabled"

    const/4 v0, 0x0

    invoke-interface {v2, v4, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    .line 706
    .local v4, "prevGlobalGcEnabled":Z
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->reset()V

    .line 707
    move/from16 v24, v10

    .end local v10    # "newGcEnabled":Z
    .local v24, "newGcEnabled":Z
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v10

    .line 708
    .local v10, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v0, "globalgcenabled"

    invoke-interface {v10, v0, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 709
    invoke-interface {v10}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 711
    iget-object v0, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    move/from16 v25, v3

    .end local v3    # "prevRcsDefaultEnabled":I
    .local v25, "prevRcsDefaultEnabled":I
    iget v3, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    move/from16 v26, v4

    .end local v4    # "prevGlobalGcEnabled":Z
    .local v26, "prevGlobalGcEnabled":Z
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v27, v7

    .end local v7    # "rcsDefaultEnabled":I
    .local v27, "rcsDefaultEnabled":I
    const-string/jumbo v7, "updateMno: ["

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "] => ["

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "]"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 713
    iget-object v0, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    sget-object v3, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_SLOT1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 714
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getName()Ljava/lang/String;

    move-result-object v3

    iget v4, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    .line 713
    invoke-static {v0, v3, v4}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsUserSetting(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    .line 715
    .local v0, "spValueVolte":I
    iget-object v3, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "simSlot["

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, "] voicecall_type_"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {v22 .. v22}, Lcom/sec/internal/ims/util/Mno;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ": ["

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, "]"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 718
    const/4 v3, 0x0

    .line 719
    .local v3, "isNeedToSetVoLTE":Z
    const/4 v4, 0x0

    .line 720
    .local v4, "isNeedToSetViLTE":Z
    const/4 v7, 0x0

    .line 722
    .local v7, "isNeedToSetRcs":Z
    move/from16 v28, v3

    const/4 v3, -0x1

    .end local v3    # "isNeedToSetVoLTE":Z
    .local v28, "isNeedToSetVoLTE":Z
    if-eq v0, v3, :cond_9

    .line 723
    const/4 v3, 0x1

    move/from16 v29, v0

    move-object/from16 v31, v1

    move-object/from16 v32, v2

    .end local v28    # "isNeedToSetVoLTE":Z
    .restart local v3    # "isNeedToSetVoLTE":Z
    goto/16 :goto_6

    .line 724
    .end local v3    # "isNeedToSetVoLTE":Z
    .restart local v28    # "isNeedToSetVoLTE":Z
    :cond_9
    iget v3, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-virtual {v8, v3}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->needResetCallSettingBySim(I)Z

    move-result v3

    if-eqz v3, :cond_a

    .line 726
    iget-object v3, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    move/from16 v29, v0

    .end local v0    # "spValueVolte":I
    .local v29, "spValueVolte":I
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v30, v4

    .end local v4    # "isNeedToSetViLTE":Z
    .local v30, "isNeedToSetViLTE":Z
    const-string/jumbo v4, "simSlot["

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "] reset voice and vt call settings db by simcard change"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 727
    const/4 v3, 0x1

    .line 728
    .end local v28    # "isNeedToSetVoLTE":Z
    .restart local v3    # "isNeedToSetVoLTE":Z
    const/4 v4, 0x1

    move-object/from16 v31, v1

    move-object/from16 v32, v2

    .end local v30    # "isNeedToSetViLTE":Z
    .restart local v4    # "isNeedToSetViLTE":Z
    goto :goto_6

    .line 729
    .end local v3    # "isNeedToSetVoLTE":Z
    .end local v29    # "spValueVolte":I
    .restart local v0    # "spValueVolte":I
    .restart local v28    # "isNeedToSetVoLTE":Z
    :cond_a
    move/from16 v29, v0

    move/from16 v30, v4

    .end local v0    # "spValueVolte":I
    .end local v4    # "isNeedToSetViLTE":Z
    .restart local v29    # "spValueVolte":I
    .restart local v30    # "isNeedToSetViLTE":Z
    invoke-static {v12, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c

    .line 730
    iget-object v0, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "simSlot["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "] reset voice and video call settings db by simcard change"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 731
    const/4 v3, 0x1

    .line 732
    .end local v28    # "isNeedToSetVoLTE":Z
    .restart local v3    # "isNeedToSetVoLTE":Z
    const/4 v4, 0x1

    .line 733
    .end local v30    # "isNeedToSetViLTE":Z
    .restart local v4    # "isNeedToSetViLTE":Z
    invoke-virtual {v8, v2}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->getPreviousGcfMode(Landroid/content/SharedPreferences;)Z

    move-result v0

    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getGcfPref()Ljava/lang/Boolean;

    move-result-object v28

    move-object/from16 v31, v1

    .end local v1    # "prevMnoname":Ljava/lang/String;
    .local v31, "prevMnoname":Ljava/lang/String;
    invoke-virtual/range {v28 .. v28}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eq v0, v1, :cond_b

    .line 738
    iget-object v0, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v32, v2

    .end local v2    # "sp":Landroid/content/SharedPreferences;
    .local v32, "sp":Landroid/content/SharedPreferences;
    const-string/jumbo v2, "simSlot["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "] reset voice and video call settings db by GCF ON"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    goto :goto_6

    .line 733
    .end local v32    # "sp":Landroid/content/SharedPreferences;
    .restart local v2    # "sp":Landroid/content/SharedPreferences;
    :cond_b
    move-object/from16 v32, v2

    .end local v2    # "sp":Landroid/content/SharedPreferences;
    .restart local v32    # "sp":Landroid/content/SharedPreferences;
    goto :goto_6

    .line 729
    .end local v3    # "isNeedToSetVoLTE":Z
    .end local v4    # "isNeedToSetViLTE":Z
    .end local v31    # "prevMnoname":Ljava/lang/String;
    .end local v32    # "sp":Landroid/content/SharedPreferences;
    .restart local v1    # "prevMnoname":Ljava/lang/String;
    .restart local v2    # "sp":Landroid/content/SharedPreferences;
    .restart local v28    # "isNeedToSetVoLTE":Z
    .restart local v30    # "isNeedToSetViLTE":Z
    :cond_c
    move-object/from16 v31, v1

    move-object/from16 v32, v2

    .line 742
    .end local v1    # "prevMnoname":Ljava/lang/String;
    .end local v2    # "sp":Landroid/content/SharedPreferences;
    .restart local v31    # "prevMnoname":Ljava/lang/String;
    .restart local v32    # "sp":Landroid/content/SharedPreferences;
    move/from16 v3, v28

    move/from16 v4, v30

    .end local v28    # "isNeedToSetVoLTE":Z
    .end local v30    # "isNeedToSetViLTE":Z
    .restart local v3    # "isNeedToSetVoLTE":Z
    .restart local v4    # "isNeedToSetViLTE":Z
    :goto_6
    iget-object v0, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VILTE_SLOT1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 743
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getName()Ljava/lang/String;

    move-result-object v1

    iget v2, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    .line 742
    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsUserSetting(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    .line 744
    .local v0, "spValueVideo":I
    iget-object v1, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v28, v4

    .end local v4    # "isNeedToSetViLTE":Z
    .local v28, "isNeedToSetViLTE":Z
    const-string/jumbo v4, "simSlot["

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "] videocall_type_"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {v22 .. v22}, Lcom/sec/internal/ims/util/Mno;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ": ["

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "]"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 746
    iget v1, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-static {v1}, Lcom/sec/internal/ims/util/OmcCode;->isOutsideOmcCode(I)Z

    move-result v1

    if-nez v1, :cond_d

    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getGcfPref()Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_d

    .line 747
    iget-object v1, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "simSlot["

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "] NOT Temporal SIM swapped: Set Video DB - "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 749
    const/4 v1, -0x1

    if-eq v0, v1, :cond_d

    .line 750
    const/4 v1, 0x1

    move/from16 v28, v1

    .line 755
    :cond_d
    if-eqz v3, :cond_e

    invoke-virtual {v11}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_e

    const-string v1, "mmtel"

    invoke-virtual {v8, v9, v1}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->supportFeatureFromMnoInfo(Landroid/content/ContentValues;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_e

    .line 758
    const/4 v1, -0x1

    move/from16 v29, v1

    .line 761
    :cond_e
    if-eqz v28, :cond_f

    invoke-virtual {v11}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_f

    const-string v1, "mmtel-video"

    invoke-virtual {v8, v9, v1}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->supportFeatureFromMnoInfo(Landroid/content/ContentValues;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_f

    .line 764
    const/4 v0, -0x1

    move/from16 v30, v0

    goto :goto_7

    .line 767
    :cond_f
    move/from16 v30, v0

    .end local v0    # "spValueVideo":I
    .local v30, "spValueVideo":I
    :goto_7
    iget-boolean v0, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mCscChanged:Z

    if-eqz v0, :cond_10

    sget-object v0, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    move-object/from16 v4, v22

    .end local v22    # "mno":Lcom/sec/internal/ims/util/Mno;
    .local v4, "mno":Lcom/sec/internal/ims/util/Mno;
    if-ne v4, v0, :cond_11

    .line 768
    const/4 v0, 0x0

    iput-boolean v0, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mCscChanged:Z

    .line 769
    iget-object v0, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string v1, "TMO requires forced enable voicecall_type after FOTA."

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 770
    const/4 v0, 0x1

    .line 771
    .end local v3    # "isNeedToSetVoLTE":Z
    .local v0, "isNeedToSetVoLTE":Z
    const/4 v1, 0x0

    move/from16 v22, v0

    move/from16 v29, v1

    .end local v29    # "spValueVolte":I
    .local v1, "spValueVolte":I
    goto :goto_8

    .line 767
    .end local v0    # "isNeedToSetVoLTE":Z
    .end local v1    # "spValueVolte":I
    .end local v4    # "mno":Lcom/sec/internal/ims/util/Mno;
    .restart local v3    # "isNeedToSetVoLTE":Z
    .restart local v22    # "mno":Lcom/sec/internal/ims/util/Mno;
    .restart local v29    # "spValueVolte":I
    :cond_10
    move-object/from16 v4, v22

    .line 774
    .end local v22    # "mno":Lcom/sec/internal/ims/util/Mno;
    .restart local v4    # "mno":Lcom/sec/internal/ims/util/Mno;
    :cond_11
    move/from16 v22, v3

    .end local v3    # "isNeedToSetVoLTE":Z
    .local v22, "isNeedToSetVoLTE":Z
    :goto_8
    const-string v0, "PCL_IL"

    invoke-virtual {v0, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 775
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "_CONF_UPDATE"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 776
    .local v0, "oneTimeResetSp":Ljava/lang/String;
    iget-object v1, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 778
    .local v1, "sp1":Landroid/content/SharedPreferences;
    invoke-interface {v1, v12, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    .line 779
    .local v3, "isConfUpdate":Z
    if-nez v3, :cond_12

    .line 780
    iget-object v2, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    move-object/from16 v33, v0

    .end local v0    # "oneTimeResetSp":Ljava/lang/String;
    .local v33, "oneTimeResetSp":Ljava/lang/String;
    const-string v0, " PCL_IL :  volte_domestic_default_enabled - force Reset "

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 781
    iget-object v0, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    iget v2, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    move/from16 v34, v3

    const/4 v3, -0x1

    .end local v3    # "isConfUpdate":Z
    .local v34, "isConfUpdate":Z
    invoke-static {v0, v3, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->setVoiceCallType(Landroid/content/Context;II)V

    .line 782
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 783
    .local v0, "editor1":Landroid/content/SharedPreferences$Editor;
    const/4 v2, 0x1

    invoke-interface {v0, v12, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 784
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto :goto_9

    .line 779
    .end local v33    # "oneTimeResetSp":Ljava/lang/String;
    .end local v34    # "isConfUpdate":Z
    .local v0, "oneTimeResetSp":Ljava/lang/String;
    .restart local v3    # "isConfUpdate":Z
    :cond_12
    move-object/from16 v33, v0

    move/from16 v34, v3

    .line 788
    .end local v0    # "oneTimeResetSp":Ljava/lang/String;
    .end local v1    # "sp1":Landroid/content/SharedPreferences;
    .end local v3    # "isConfUpdate":Z
    :cond_13
    :goto_9
    const/4 v0, -0x1

    if-ne v6, v0, :cond_14

    if-nez v5, :cond_14

    .line 789
    iget-object v0, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string/jumbo v1, "rcs_user_setting is not decided yet. Get it from globalsettings.json"

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 790
    const/4 v0, 0x1

    move/from16 v33, v0

    .end local v7    # "isNeedToSetRcs":Z
    .local v0, "isNeedToSetRcs":Z
    goto :goto_a

    .line 793
    .end local v0    # "isNeedToSetRcs":Z
    .restart local v7    # "isNeedToSetRcs":Z
    :cond_14
    move/from16 v33, v7

    .end local v7    # "isNeedToSetRcs":Z
    .local v33, "isNeedToSetRcs":Z
    :goto_a
    move-object/from16 v1, p0

    move/from16 v2, v22

    move/from16 v7, v25

    .end local v25    # "prevRcsDefaultEnabled":I
    .local v7, "prevRcsDefaultEnabled":I
    move/from16 v3, v29

    move-object/from16 v20, v4

    move/from16 v25, v26

    const/4 v0, -0x2

    .end local v4    # "mno":Lcom/sec/internal/ims/util/Mno;
    .end local v26    # "prevGlobalGcEnabled":Z
    .local v20, "mno":Lcom/sec/internal/ims/util/Mno;
    .local v25, "prevGlobalGcEnabled":Z
    move/from16 v4, v28

    move/from16 v26, v5

    .end local v5    # "rcsUserSettingChanged":I
    .local v26, "rcsUserSettingChanged":I
    move/from16 v5, v30

    move/from16 v34, v6

    .end local v6    # "spValueRcs":I
    .local v34, "spValueRcs":I
    move/from16 v6, v33

    move v9, v7

    .end local v7    # "prevRcsDefaultEnabled":I
    .local v9, "prevRcsDefaultEnabled":I
    move/from16 v7, v34

    invoke-virtual/range {v1 .. v7}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->setSettingsFromSp(ZIZIZI)V

    .line 795
    const-string v1, "ESK_CA"

    invoke-virtual {v1, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_15

    .line 796
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "_CONF_UPDATE"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 797
    .local v1, "oneTimeResetSp":Ljava/lang/String;
    iget-object v2, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 799
    .local v2, "sp1":Landroid/content/SharedPreferences;
    invoke-interface {v2, v12, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    .line 800
    .local v4, "isConfUpdate":Z
    if-nez v4, :cond_15

    .line 801
    iget-object v3, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ": volte_domestic_default_enabled - force Reset "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 802
    iget-object v3, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    iget v5, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    const/4 v6, -0x1

    invoke-static {v3, v6, v5}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->setVoiceCallType(Landroid/content/Context;II)V

    .line 803
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    .line 804
    .local v3, "editor1":Landroid/content/SharedPreferences$Editor;
    const/4 v5, 0x1

    invoke-interface {v3, v12, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 805
    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 809
    .end local v1    # "oneTimeResetSp":Ljava/lang/String;
    .end local v2    # "sp1":Landroid/content/SharedPreferences;
    .end local v3    # "editor1":Landroid/content/SharedPreferences$Editor;
    .end local v4    # "isConfUpdate":Z
    :cond_15
    iget-object v7, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mLock:Ljava/lang/Object;

    monitor-enter v7

    .line 811
    :try_start_1
    invoke-virtual {v11}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v13, :cond_16

    move-object v4, v13

    goto :goto_b

    :cond_16
    const-string v1, ""

    move-object v4, v1

    :goto_b
    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    move-result v5

    move-object/from16 v1, p0

    move-object v3, v12

    move-object/from16 v6, p1

    invoke-virtual/range {v1 .. v6}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->loadGlobalSettingsFromJson(ZLjava/lang/String;Ljava/lang/String;ILandroid/content/ContentValues;)V

    .line 812
    monitor-exit v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 814
    iget-object v1, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    iget v2, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    const-string/jumbo v3, "rcs_default_enabled"

    const/4 v4, -0x1

    invoke-static {v1, v2, v3, v4}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getInt(Landroid/content/Context;ILjava/lang/String;I)I

    move-result v7

    .line 816
    .local v7, "newRcsDefaultEnabled":I
    iget-boolean v1, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mVersionUpdated:Z

    if-eqz v1, :cond_1b

    .line 817
    if-ne v9, v0, :cond_19

    .line 819
    iget v0, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    iget-object v1, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    const-string v2, "imsswitch"

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3, v3}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 822
    .local v0, "spSwitch":Landroid/content/SharedPreferences;
    const-string v6, "EnableIMS"

    .line 823
    .local v6, "enableIms":Ljava/lang/String;
    const-string v5, "EnableRCS"

    .line 824
    .local v5, "enableRcs":Ljava/lang/String;
    const-string v4, "EnableRCSchat"

    .line 826
    .local v4, "enableRcsChat":Ljava/lang/String;
    iget-object v1, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mMnoinfo:Landroid/content/ContentValues;

    invoke-static {v1, v6, v3}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v23

    .line 827
    .local v23, "isEnableIms":Z
    iget-object v1, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mMnoinfo:Landroid/content/ContentValues;

    invoke-static {v1, v5, v3}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v35

    .line 828
    .local v35, "isEnableRcs":Z
    if-eqz v23, :cond_17

    if-eqz v35, :cond_17

    iget-object v1, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mMnoinfo:Landroid/content/ContentValues;

    .line 829
    invoke-static {v1, v4, v3}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_17

    const/4 v1, 0x1

    goto :goto_c

    :cond_17
    const/4 v1, 0x0

    :goto_c
    move/from16 v36, v1

    .line 831
    .local v36, "isEnableRcsChat":Z
    const-string v1, "im"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_18

    if-eqz v36, :cond_18

    .line 832
    iget-object v1, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Reset rcs_user_setting because RcsChat turned on newly from this version."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 833
    const/4 v2, 0x0

    const/4 v3, -0x1

    const/16 v37, 0x0

    const/16 v38, -0x1

    const/16 v39, 0x1

    move-object/from16 v1, p0

    move-object/from16 v40, v4

    .end local v4    # "enableRcsChat":Ljava/lang/String;
    .local v40, "enableRcsChat":Ljava/lang/String;
    move/from16 v4, v37

    move-object/from16 v37, v5

    .end local v5    # "enableRcs":Ljava/lang/String;
    .local v37, "enableRcs":Ljava/lang/String;
    move/from16 v5, v38

    move-object/from16 v38, v6

    .end local v6    # "enableIms":Ljava/lang/String;
    .local v38, "enableIms":Ljava/lang/String;
    move/from16 v6, v39

    move/from16 v39, v7

    .end local v7    # "newRcsDefaultEnabled":I
    .local v39, "newRcsDefaultEnabled":I
    invoke-virtual/range {v1 .. v7}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->setSettingsFromSp(ZIZIZI)V

    goto :goto_d

    .line 831
    .end local v37    # "enableRcs":Ljava/lang/String;
    .end local v38    # "enableIms":Ljava/lang/String;
    .end local v39    # "newRcsDefaultEnabled":I
    .end local v40    # "enableRcsChat":Ljava/lang/String;
    .restart local v4    # "enableRcsChat":Ljava/lang/String;
    .restart local v5    # "enableRcs":Ljava/lang/String;
    .restart local v6    # "enableIms":Ljava/lang/String;
    .restart local v7    # "newRcsDefaultEnabled":I
    :cond_18
    move-object/from16 v40, v4

    move-object/from16 v37, v5

    move-object/from16 v38, v6

    move/from16 v39, v7

    .line 835
    .end local v0    # "spSwitch":Landroid/content/SharedPreferences;
    .end local v4    # "enableRcsChat":Ljava/lang/String;
    .end local v5    # "enableRcs":Ljava/lang/String;
    .end local v6    # "enableIms":Ljava/lang/String;
    .end local v7    # "newRcsDefaultEnabled":I
    .end local v23    # "isEnableIms":Z
    .end local v35    # "isEnableRcs":Z
    .end local v36    # "isEnableRcsChat":Z
    .restart local v39    # "newRcsDefaultEnabled":I
    :goto_d
    move/from16 v0, v39

    goto :goto_e

    .line 837
    .end local v39    # "newRcsDefaultEnabled":I
    .restart local v7    # "newRcsDefaultEnabled":I
    :cond_19
    move/from16 v39, v7

    .end local v7    # "newRcsDefaultEnabled":I
    .restart local v39    # "newRcsDefaultEnabled":I
    iget-object v0, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updateMno : rcs_default_enabled: ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "] => ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .end local v39    # "newRcsDefaultEnabled":I
    .restart local v7    # "newRcsDefaultEnabled":I
    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 838
    if-eq v9, v7, :cond_1a

    .line 839
    iget-object v0, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string v1, "Reset rcs_user_setting because rcs_default_enabled is changed about same SIM"

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 840
    const/4 v2, 0x0

    const/4 v3, -0x1

    const/4 v4, 0x0

    const/4 v5, -0x1

    const/4 v6, 0x1

    move-object/from16 v1, p0

    move v0, v7

    .end local v7    # "newRcsDefaultEnabled":I
    .local v0, "newRcsDefaultEnabled":I
    invoke-virtual/range {v1 .. v7}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->setSettingsFromSp(ZIZIZI)V

    goto :goto_e

    .line 838
    .end local v0    # "newRcsDefaultEnabled":I
    .restart local v7    # "newRcsDefaultEnabled":I
    :cond_1a
    move v0, v7

    .line 843
    .end local v7    # "newRcsDefaultEnabled":I
    .restart local v0    # "newRcsDefaultEnabled":I
    :goto_e
    const/4 v1, 0x0

    iput-boolean v1, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mVersionUpdated:Z

    goto :goto_f

    .line 816
    .end local v0    # "newRcsDefaultEnabled":I
    .restart local v7    # "newRcsDefaultEnabled":I
    :cond_1b
    move v0, v7

    .line 846
    .end local v7    # "newRcsDefaultEnabled":I
    .restart local v0    # "newRcsDefaultEnabled":I
    :goto_f
    const/4 v1, 0x1

    return v1

    .line 812
    .end local v0    # "newRcsDefaultEnabled":I
    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0

    .line 653
    .end local v9    # "prevRcsDefaultEnabled":I
    .end local v10    # "editor":Landroid/content/SharedPreferences$Editor;
    .end local v11    # "hasSIM":Ljava/lang/Boolean;
    .end local v12    # "newMnoname":Ljava/lang/String;
    .end local v13    # "newMvnoname":Ljava/lang/String;
    .end local v14    # "cscImsSettings":Ljava/lang/Integer;
    .end local v15    # "curImsi":Ljava/lang/String;
    .end local v17    # "prevGcEnabled":Z
    .end local v18    # "changeImsi":Z
    .end local v19    # "isGcEnabledChange":Z
    .end local v20    # "mno":Lcom/sec/internal/ims/util/Mno;
    .end local v21    # "prevImsi":Ljava/lang/String;
    .end local v22    # "isNeedToSetVoLTE":Z
    .end local v24    # "newGcEnabled":Z
    .end local v25    # "prevGlobalGcEnabled":Z
    .end local v26    # "rcsUserSettingChanged":I
    .end local v27    # "rcsDefaultEnabled":I
    .end local v28    # "isNeedToSetViLTE":Z
    .end local v29    # "spValueVolte":I
    .end local v30    # "spValueVideo":I
    .end local v31    # "prevMnoname":Ljava/lang/String;
    .end local v32    # "sp":Landroid/content/SharedPreferences;
    .end local v33    # "isNeedToSetRcs":Z
    .end local v34    # "spValueRcs":I
    :catchall_1
    move-exception v0

    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0
.end method

.method protected updateRequires(Landroid/content/ContentValues;)Z
    .locals 11
    .param p1, "mnoinfo"    # Landroid/content/ContentValues;

    .line 899
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 901
    :try_start_0
    const-string v1, "hassim"

    invoke-virtual {p1, v1}, Landroid/content/ContentValues;->getAsBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v1

    .line 902
    .local v1, "hasSim":Ljava/lang/Boolean;
    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 903
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    move-object v1, v3

    .line 905
    :cond_0
    const-string v3, "mnoname"

    invoke-virtual {p1, v3}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 906
    .local v3, "newMnoname":Ljava/lang/String;
    const-string v4, "mvnoname"

    invoke-virtual {p1, v4}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 907
    .local v4, "newMvnoname":Ljava/lang/String;
    const-string v5, "NetworkName"

    invoke-virtual {p1, v5}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 908
    .local v5, "newNwName":Ljava/lang/String;
    if-nez v5, :cond_1

    .line 909
    const-string v6, ""

    move-object v5, v6

    .line 911
    :cond_1
    const-string v6, "CscImsSettings"

    invoke-virtual {p1, v6}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v6

    .line 912
    .local v6, "cscImsSettingType":Ljava/lang/Integer;
    if-nez v6, :cond_2

    .line 913
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    move-object v6, v7

    .line 915
    :cond_2
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 917
    iget v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    const-string v8, "globalsettings"

    invoke-static {v0, v7, v8, v2, v2}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 920
    .local v0, "sp":Landroid/content/SharedPreferences;
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->isVersionUpdated()Z

    move-result v7

    const/4 v8, 0x1

    if-eqz v7, :cond_3

    .line 921
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    const-string v7, "PDA or CSC version changed"

    invoke-static {v2, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 922
    iput-boolean v8, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mVersionUpdated:Z

    .line 923
    return v8

    .line 926
    :cond_3
    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mContext:Landroid/content/Context;

    iget v9, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-static {v7, v9}, Lcom/sec/internal/ims/util/CscParser;->isCscChanged(Landroid/content/Context;I)Z

    move-result v7

    if-eqz v7, :cond_4

    .line 927
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string/jumbo v7, "update Requires: CSC Info Changed"

    invoke-virtual {v2, v7}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 928
    iput-boolean v8, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mCscChanged:Z

    .line 929
    return v8

    .line 932
    :cond_4
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->getPreviousNwCode(Landroid/content/SharedPreferences;)Ljava/lang/String;

    move-result-object v7

    iget v9, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mPhoneId:I

    invoke-static {v9}, Lcom/sec/internal/ims/util/OmcCode;->getNWCode(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_5

    .line 933
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v7, "update Requires: different omc_nw code"

    invoke-static {v2, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 934
    return v8

    .line 937
    :cond_5
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->getPreviousMno(Landroid/content/SharedPreferences;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_6

    .line 938
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v7, "update Requires: different mnoname"

    invoke-static {v2, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 939
    return v8

    .line 940
    :cond_6
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->getPreviousMvno(Landroid/content/SharedPreferences;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_7

    .line 941
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v7, "update Requires: different MVNO name"

    invoke-static {v2, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 942
    return v8

    .line 945
    :cond_7
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->getPreviousNwName(Landroid/content/SharedPreferences;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_8

    .line 946
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v7, "update Requires: different network name"

    invoke-static {v2, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 947
    return v8

    .line 950
    :cond_8
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->getPreviousHasSim(Landroid/content/SharedPreferences;)Z

    move-result v7

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    if-eq v7, v9, :cond_9

    .line 951
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v9, "update Requires: hasSim Changed "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v2, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 952
    return v8

    .line 955
    :cond_9
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->getPreviousCscImsSettingType(Landroid/content/SharedPreferences;)I

    move-result v7

    .line 956
    .local v7, "prevCscImsSetting":I
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v9

    if-eq v7, v9, :cond_a

    .line 957
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v10, "update Requires: cscImsSettingType changed "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " => "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v2, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 959
    return v8

    .line 962
    :cond_a
    iget-object v9, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mAutoUpdate:Lcom/sec/internal/ims/settings/ImsAutoUpdate;

    if-eqz v9, :cond_b

    iget-object v9, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->mAutoUpdate:Lcom/sec/internal/ims/settings/ImsAutoUpdate;

    invoke-virtual {v9}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->isUpdateNeeded()Z

    move-result v9

    if-eqz v9, :cond_b

    .line 963
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    const-string v9, "imsupdate changed."

    invoke-static {v2, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 964
    return v8

    .line 967
    :cond_b
    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v9, "update not requires: same mno, same version"

    invoke-static {v8, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 968
    return v2

    .line 915
    .end local v0    # "sp":Landroid/content/SharedPreferences;
    .end local v1    # "hasSim":Ljava/lang/Boolean;
    .end local v3    # "newMnoname":Ljava/lang/String;
    .end local v4    # "newMvnoname":Ljava/lang/String;
    .end local v5    # "newNwName":Ljava/lang/String;
    .end local v6    # "cscImsSettingType":Ljava/lang/Integer;
    .end local v7    # "prevCscImsSetting":I
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method
